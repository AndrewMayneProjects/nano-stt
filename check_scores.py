"""Recalculate the two development scores and pool published per-speaker results."""
import csv
import gzip
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent / 'results'


def distance(a, b):
    prev = list(range(len(b)+1))
    for i, x in enumerate(a, 1):
        row = [i]
        for j, y in enumerate(b, 1):
            row.append(min(row[-1]+1, prev[j]+1, prev[j-1]+int(x != y)))
        prev = row
    return prev[-1]


def main():
    with (HERE/'scores.csv').open() as f:
        rows = list(csv.DictReader(f))
    with (HERE/'speakers.csv').open() as f:
        people = list(csv.DictReader(f))
    clean = json.loads(gzip.decompress((HERE/'dev-clean.json.gz').read_bytes()))
    names = {'Nano STT 1 MB': 'Nano STT 1M', 'Nano STT 500 KB': 'Nano STT 500K',
             'Moonshine Tiny Streaming': 'Moonshine Tiny Streaming', 'AuroraASR-1M INT8': 'Aurora INT8'}
    assert len(rows)==20 and len(clean)==len({r[0] for r in clean})==2703
    for r in rows:
        dataset, metric, name = r['Dataset'], r['Scoring'], r['System']
        col = names[name]
        if dataset == 'LibriSpeech dev-clean':
            pos = ['english','literal'].index(metric)+1
            system = list(names).index(name)+1
            edits = sum(distance(x[pos][0].split(),x[pos][system].split()) for x in clean)
            words = sum(len(x[pos][0].split()) for x in clean)
            speakers = len({x[0].split('-')[0] for x in clean})
            clips = len(clean)
        else:
            group = [s for s in people if s['Dataset']==dataset and s['Scoring']==metric]
            edits = sum(int(s[col]) for s in group)
            words = sum(int(s['Words']) for s in group)
            speakers = len({s['Speaker'] for s in group})
            clips = sum(int(s['Clips']) for s in group)
        assert [speakers, clips, words, edits] == [int(r[k]) for k in
            ['Speakers', 'Clips', 'Reference words','Word errors']], r
        assert f'{100*edits/words:.6f}'==r['Word error rate (%)']
        print(dataset, metric, name, edits, '/', words, f'{100*edits/words:.4f}%')


if __name__ == '__main__':
    main()
