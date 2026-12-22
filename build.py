"""Reconstruct the two frozen releases and the offline comparison from local inputs."""
import argparse
import base64
import gzip
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MANIFEST = json.loads((ROOT / 'manifest.json').read_bytes())
SITE = ROOT / 'site'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def require(ok, label):
    if not ok:
        raise ValueError(label)


def field(data):
    return len(data).to_bytes(4, 'little') + data


def radix255(data, block):
    """Convert each little-endian block into base 255, avoiding carriage returns."""
    out = bytearray()
    for i in range(0, len(data), block):
        part = data[i:i+block]
        number = int.from_bytes(part, 'little')
        chars = bytearray(len(part)+1)
        for j in reversed(range(len(chars))):
            number, digit = divmod(number, 255)
            chars[j] = digit + (digit >= 13)
        require(not number, 'Block too large')
        out.extend(chars)
    require(b'</script' not in out.lower(), 'HTML delimiter in payload')
    return bytes(out)


def build(tag, spec):
    from zopfli.gzip import compress
    src = ROOT / 'src' / tag
    weights = ROOT / 'models' / tag
    worker = (src / 'worker.js').read_bytes()
    require(sha(worker) == spec['worker_sha256'], tag+' worker')
    ui = b'\0'.join([(src/'screen.html').read_bytes(), (src/'main.js').read_bytes(), worker])
    app = compress(ui, numiterations=12)
    voice = b''.join(map(field, [
        (src/'settings.json').read_bytes(), (weights/'acoustic.bin').read_bytes(), b'',
        (weights/'language.bin').read_bytes(), (weights/'spelling.bin').read_bytes(),
        compress((src/'decoder.wasm').read_bytes(), numiterations=12)
    ]))
    require(sha(voice) == spec['voice_sha256'], tag+' model payload')
    license_text = (ROOT/'LICENSE').read_bytes()
    payload = app + voice + compress(license_text, numiterations=spec['license_iterations'])
    require(sha(payload) == spec['payload'], tag+' compressed payload')
    require(len(app) == spec['app'] and len(voice) == spec['voice'], tag+' framing')
    shell = (src/'shell.html').read_bytes()
    encoded = radix255(payload, spec['block'])
    return shell.replace(b'@@PAYLOAD@@', encoded)


def b64(b):
    return base64.b64encode(b).decode('ascii')


def website(blobs):
    models = []
    for tag in ['500K','1M']:
        m = MANIFEST[tag]
        models.append(dict(tag=m['build'],html=b64(blobs[tag]),payload=m['payload'],
                           limit=m['limit'],block=m['block'],start=m['start'],size=m['bytes'],
                           length=m['length'],app=m['app'],voice=m['voice'],parts=m['parts']))
    clips = json.loads(gzip.decompress((SITE/'examples.json.gz').read_bytes()))
    charts = json.loads((SITE/'results.json').read_bytes())
    for tag,row in zip(['1M','500K'], charts['apps'], strict=True):
        require(row['sha256'] == sha(blobs[tag]), 'Stale benchmark for '+tag)
    licenses = [(ROOT/'LICENSE').read_text()] + [p.read_text() for p in sorted((SITE/'fonts').glob('*.txt'))]
    data = dict(clips=clips,models=models,charts=charts,licenses='\n\n'.join(licenses))
    css = (SITE/'style.css').read_text()
    for family in ['space','inter']:
        css = css.replace('@@'+family+'@@',b64((SITE/'fonts'/(family+'.woff2')).read_bytes()))
    js = '\n'.join((SITE/file).read_text() for file in ['page.js','audio.js'])
    packed = json.dumps(data,separators=(',',':')).replace('<',r'\u003c')
    page = (SITE/'page.html').read_text().replace('@@style@@',css)
    return page.replace('@@js@@',js).replace('@@data@@',packed).encode()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',action='store_true',help='Compare in memory without replacing files')
    parser.add_argument('--site-only',action='store_true',help='Use the existing verified apps. No dependencies.')
    args = parser.parse_args()
    blobs = {}
    for tag,m in MANIFEST.items():
        target = ROOT / 'apps' / ('Nano-STT-'+tag+'.html')
        data = target.read_bytes() if args.site_only else build(tag,m)
        require(len(data) == m['bytes'] < {'500K':500000,'1M':1000000}[tag], tag+' size')
        require(sha(data) == m['sha256'], tag+' digest')
        if args.check:
            require(target.read_bytes() == data, tag+' differs')
        elif not args.site_only:
            target.parent.mkdir(exist_ok=True)
            target.write_bytes(data)
        blobs[tag] = data
        print(tag, len(data), sha(data))
    page = website(blobs)
    path = ROOT/'docs/index.html'
    if args.check:
        require(path.read_bytes() == page, 'Stale comparison page')
    else:
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(page)
    print('Comparison',len(page),sha(page))


if __name__ == '__main__':
    main()
