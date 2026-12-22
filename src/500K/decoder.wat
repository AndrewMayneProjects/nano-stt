(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param f64) (result f64)))
  (type (;2;) (func (param f64 f64) (result f64)))
  (type (;3;) (func (param i32 i32) (result i32)))
  (type (;4;) (func (param i32)))
  (type (;5;) (func (param i32 i32)))
  (type (;6;) (func (result i32)))
  (type (;7;) (func (param i32 i32 i32)))
  (type (;8;) (func (param i32 i32 i32 f32)))
  (type (;9;) (func (param i32 i32 i32 i32 i32 i32)))
  (type (;10;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;11;) (func (param i32 i32) (result f64)))
  (type (;12;) (func (param i32 i32 i32 i32 i32 i32) (result i32)))
  (type (;13;) (func (param i32 i32 i32 i32 i32) (result i32)))
  (import "env" "pow" (func (;0;) (type 2)))
  (import "env" "cos" (func (;1;) (type 1)))
  (import "env" "sin" (func (;2;) (type 1)))
  (import "env" "log" (func (;3;) (type 1)))
  (import "env" "exp" (func (;4;) (type 1)))
  (func (;5;) (type 6) (result i32)
    i32.const 21790)
  (func (;6;) (type 0) (param i32) (result i32)
    (local i32)
    i32.const 2987808
    local.set 1
    local.get 0
    i32.const 5
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 66784
      i32.add
      i32.load
    else
      local.get 1
    end)
  (func (;7;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 f64 f64 f64)
    local.get 0
    i32.const 330016
    i32.eq
    if  ;; label = @1
      i32.const 2987872
      i32.const 0
      i32.store8
      i32.const 2987888
      local.set 0
      loop  ;; label = @2
        local.get 1
        i32.const 174320
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const 112
              i32.eq
              if  ;; label = @6
                i32.const -1236480
                local.set 1
                br 1 (;@5;)
              end
              f64.const 0x0p+0 (;=0;)
              local.set 6
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 1
                i32.const 40
                i32.eq
                if  ;; label = @7
                  local.get 2
                  i32.const 40
                  i32.add
                  local.set 2
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 5
                  f64.const 0x1p+0 (;=1;)
                  f64.add
                  local.set 5
                  br 3 (;@4;)
                else
                  local.get 1
                  local.get 2
                  i32.add
                  local.tee 3
                  i32.const 3022768
                  i32.add
                  f64.const 0x1.f4p+9 (;=1000;)
                  local.get 6
                  f64.const -0x1.4p+3 (;=-10;)
                  f64.div
                  call 0
                  local.get 5
                  f64.mul
                  local.tee 7
                  call 1
                  f32.demote_f64
                  f32.store
                  local.get 3
                  i32.const 3027248
                  i32.add
                  local.get 7
                  call 2
                  f32.demote_f64
                  f32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 6
                  f64.const 0x1p+0 (;=1;)
                  f64.add
                  local.set 6
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
          end
          loop  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 1
              i32.const 1385856
              i32.add
              i32.const 80
              i32.const 240
              call 8
              local.get 1
              i32.const 1462656
              i32.add
              i32.const 80
              i32.const 80
              call 8
              local.get 1
              i32.const 1488896
              i32.add
              i32.const 80
              i32.const 160
              call 8
              local.get 1
              i32.const 1540096
              i32.add
              i32.const 160
              i32.const 80
              call 8
              local.get 1
              i32.const 206080
              i32.add
              local.set 1
              br 1 (;@4;)
            end
          end
          i32.const -81920
          local.set 1
          loop  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 1
              i32.const 3113648
              i32.add
              local.get 1
              i32.const 148736
              i32.add
              f32.load
              f32.store
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              br 1 (;@4;)
            else
              i32.const 3031728
              i32.const 80
              i32.const 256
              call 8
              i32.const 1
              local.set 1
            end
          end
        else
          local.get 1
          i32.const 3
          i32.shr_u
          local.tee 3
          i32.const 1390992
          i32.add
          i32.load8_u
          local.set 4
          local.get 0
          local.get 1
          i32.const 174315
          i32.ne
          if (result i32)  ;; label = @4
            local.get 3
            i32.const 1390993
            i32.add
            i32.load8_u
            i32.const 8
            i32.shl
          else
            local.get 2
          end
          local.get 4
          i32.or
          local.get 1
          i32.const 7
          i32.and
          i32.shr_u
          i32.const 31
          i32.and
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          i32.const 5
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
    end
    local.get 1)
  (func (;8;) (type 7) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.set 12
    local.get 1
    i32.const 2
    i32.shl
    local.set 13
    local.get 1
    i32.const 6
    i32.shl
    local.set 11
    i32.const 18239824
    local.set 6
    local.get 0
    local.set 7
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 8
            local.get 7
            local.set 9
            local.get 6
            local.set 10
            loop  ;; label = @5
              local.get 8
              local.get 12
              i32.eq
              br_if 2 (;@3;)
              i32.const 0
              local.set 3
              local.get 9
              local.set 4
              loop  ;; label = @6
                local.get 3
                i32.const 64
                i32.eq
                if  ;; label = @7
                  local.get 9
                  i32.const 4
                  i32.add
                  local.set 9
                  local.get 10
                  i32.const -64
                  i32.sub
                  local.set 10
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 8
                  br 2 (;@5;)
                else
                  local.get 3
                  local.get 10
                  i32.add
                  local.get 4
                  f32.load
                  f32.store
                  local.get 4
                  local.get 13
                  i32.add
                  local.set 4
                  local.get 3
                  i32.const 4
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            unreachable
          end
          i32.const 0
          local.set 3
          local.get 1
          local.get 2
          i32.mul
          local.tee 1
          i32.const 0
          local.get 1
          i32.const 0
          i32.gt_s
          select
          local.set 4
          loop  ;; label = @4
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            local.get 3
            i32.add
            local.get 3
            i32.const 18239824
            i32.add
            f32.load
            f32.store
            local.get 3
            i32.const 4
            i32.add
            local.set 3
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 7
        local.get 11
        i32.add
        local.set 7
        local.get 6
        local.get 11
        i32.add
        local.set 6
        local.get 5
        i32.const 16
        i32.add
        local.set 5
        br 1 (;@1;)
      end
    end)
  (func (;9;) (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1023
    i32.gt_u
    local.get 1
    i32.const 255
    i32.gt_u
    i32.or
    if (result i32)  ;; label = @1
      local.get 2
    else
      local.get 0
      i32.const 65535
      i32.and
      i32.const 112
      i32.rem_u
      i32.const 1
      i32.shl
      i32.const 3113648
      i32.add
      i32.const 0
      i32.store16
      local.get 1
      i32.const 320
      i32.mul
      i32.const 66816
      i32.add
      local.set 1
      loop (result i32)  ;; label = @2
        local.get 2
        i32.const 320
        i32.eq
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 1
          i32.const 0
          f32.const 0x1p+0 (;=1;)
          call 10
          i32.const 3359408
        else
          local.get 2
          i32.const 3257008
          i32.add
          local.get 1
          local.get 2
          i32.add
          f32.load
          f32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
    end)
  (func (;10;) (type 8) (param i32 i32 i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 v128 v128 v128 v128)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 18
    global.set 0
    local.get 0
    i32.const 111
    i32.sub
    i32.const 0
    local.get 0
    i32.const 111
    i32.gt_s
    select
    local.set 11
    i32.const -35840
    local.set 4
    loop  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 19189072
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        br 1 (;@1;)
      else
        local.get 1
        i32.const 0
        local.get 1
        i32.const 0
        i32.gt_s
        select
        local.set 12
        local.get 11
        local.get 0
        local.get 0
        local.get 11
        i32.lt_s
        select
        local.set 13
        local.get 2
        i32.const 71680
        i32.mul
        local.set 8
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 11
              local.set 4
              local.get 6
              local.get 12
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 112
                i32.rem_s
                local.set 22
                i32.const 0
                local.set 4
                local.get 2
                i32.const 71680
                i32.mul
                local.set 5
                loop  ;; label = @7
                  local.get 7
                  local.get 12
                  i32.eq
                  br_if 2 (;@5;)
                  i32.const 35840
                  local.get 4
                  local.get 4
                  i32.const 35840
                  i32.le_u
                  select
                  local.set 13
                  loop  ;; label = @8
                    local.get 4
                    local.get 13
                    i32.eq
                    br_if 5 (;@3;)
                    local.get 4
                    i32.const 19153232
                    i32.add
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    i32.load8_u
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  local.get 7
                  i32.const 224
                  i32.mul
                  i32.add
                  local.get 22
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 3113648
                  i32.add
                  local.get 4
                  i32.const 1
                  i32.sub
                  i32.store16
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  br 0 (;@7;)
                end
                unreachable
              else
                loop  ;; label = @7
                  local.get 4
                  local.get 13
                  i32.eq
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 6
                    i32.const 224
                    i32.mul
                    i32.add
                    local.get 4
                    i32.const 112
                    i32.rem_s
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 3113648
                    i32.add
                    i32.load16_u
                    i32.const 19153232
                    i32.add
                    i32.const 1
                    i32.store8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 2 (;@4;)
              end
              unreachable
            end
          end
          i32.const 3687088
          i32.load
          local.get 4
          i32.const 15
          i32.add
          i32.const 16777200
          i32.and
          i32.const 3840
          i32.mul
          i32.const 19189072
          i32.add
          i32.add
          call 11
          i32.const 148736
          local.set 10
          i32.const 149376
          local.set 13
          loop  ;; label = @4
            local.get 1
            local.get 10
            call 12
            local.get 15
            i32.const 6
            i32.eq
            if  ;; label = @5
              i32.const 3359408
              local.set 6
              local.get 1
              i32.const 80
              i32.const 256
              i32.const 18436432
              i32.const 3031728
              i32.const 3359408
              call 13
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 7
                local.get 12
                i32.ne
                if  ;; label = @7
                  f32.const -0x1.93e594p+99 (;=-1e+30;)
                  local.set 29
                  i32.const 0
                  local.set 4
                  local.get 13
                  local.set 8
                  loop  ;; label = @8
                    local.get 4
                    i32.const 1024
                    i32.eq
                    if  ;; label = @9
                      f32.const 0x0p+0 (;=0;)
                      local.set 31
                      i32.const 0
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        i32.const 1024
                        i32.eq
                        if  ;; label = @11
                          local.get 29
                          local.get 31
                          f64.promote_f32
                          call 3
                          f32.demote_f64
                          f32.add
                          local.set 30
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            local.get 4
                            i32.const 1024
                            i32.eq
                            if  ;; label = @13
                              local.get 6
                              i32.const 1024
                              i32.add
                              local.set 6
                              local.get 7
                              i32.const 1
                              i32.add
                              local.set 7
                              br 7 (;@6;)
                            else
                              local.get 4
                              local.get 6
                              i32.add
                              local.tee 0
                              local.get 0
                              f32.load
                              local.get 30
                              f32.sub
                              f32.store
                              local.get 4
                              i32.const 4
                              i32.add
                              local.set 4
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          unreachable
                        else
                          local.get 31
                          local.get 4
                          local.get 6
                          i32.add
                          f32.load
                          local.get 29
                          f32.sub
                          f64.promote_f32
                          call 4
                          f32.demote_f64
                          f32.add
                          local.set 31
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                        unreachable
                      end
                      unreachable
                    else
                      local.get 4
                      local.get 6
                      i32.add
                      local.tee 0
                      local.get 0
                      f32.load
                      local.get 8
                      f32.load
                      f32.add
                      local.get 3
                      f32.div
                      local.tee 30
                      f32.store
                      local.get 30
                      local.get 29
                      local.get 29
                      local.get 30
                      f32.lt
                      select
                      local.set 29
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 8
                      local.get 4
                      i32.const 4
                      i32.add
                      local.set 4
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                end
              end
              local.get 18
              i32.const 448
              i32.add
              global.set 0
              return
            end
            i32.const 18436432
            local.set 8
            local.get 1
            i32.const 80
            i32.const 240
            i32.const 18436432
            local.get 10
            i32.const 640
            i32.add
            i32.const 18538832
            call 13
            i32.const 0
            local.set 14
            i32.const 18539152
            local.set 19
            loop  ;; label = @5
              local.get 12
              local.get 14
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 80
                i32.const 80
                i32.const 18436432
                local.get 10
                i32.const 77440
                i32.add
                i32.const 18846032
                call 13
                i32.const 0
                local.set 9
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 7
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 320
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        i32.const 320
                        i32.add
                        local.set 9
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br 3 (;@7;)
                      else
                        local.get 4
                        local.get 9
                        i32.add
                        local.tee 5
                        i32.const 3257008
                        i32.add
                        local.tee 8
                        local.get 5
                        i32.const 18846032
                        i32.add
                        f32.load
                        local.get 8
                        f32.load
                        f32.add
                        f32.store
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  end
                end
                local.get 1
                local.get 10
                i32.const 103040
                i32.add
                call 12
                i32.const 18948432
                local.set 8
                local.get 1
                i32.const 80
                i32.const 160
                i32.const 18436432
                local.get 10
                i32.const 103680
                i32.add
                i32.const 18948432
                call 13
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 9
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 640
                      i32.eq
                      if  ;; label = @10
                        local.get 8
                        i32.const 640
                        i32.add
                        local.set 8
                        local.get 9
                        i32.const 1
                        i32.add
                        local.set 9
                        br 3 (;@7;)
                      else
                        local.get 4
                        local.get 8
                        i32.add
                        local.tee 5
                        f32.load
                        local.set 30
                        local.get 5
                        local.get 30
                        local.get 30
                        f32.neg
                        f64.promote_f32
                        call 4
                        f32.demote_f64
                        f32.const 0x1p+0 (;=1;)
                        f32.add
                        f32.div
                        f32.store
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  end
                end
                local.get 1
                i32.const 160
                i32.const 80
                i32.const 18948432
                local.get 10
                i32.const 154880
                i32.add
                i32.const 18846032
                call 13
                i32.const 0
                local.set 9
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 7
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 320
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        i32.const 320
                        i32.add
                        local.set 9
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br 3 (;@7;)
                      else
                        local.get 4
                        local.get 9
                        i32.add
                        local.tee 5
                        i32.const 3257008
                        i32.add
                        local.tee 8
                        local.get 5
                        i32.const 18846032
                        i32.add
                        f32.load
                        local.get 8
                        f32.load
                        f32.add
                        f32.store
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  end
                end
                local.get 13
                i32.const 206080
                i32.add
                local.set 13
                local.get 15
                i32.const 1
                i32.add
                local.set 15
                local.get 10
                i32.const 206080
                i32.add
                local.set 10
                br 2 (;@4;)
              end
              i32.const 0
              local.set 4
              local.get 15
              local.get 22
              local.get 14
              local.get 2
              call 14
              local.set 5
              loop  ;; label = @6
                local.get 4
                i32.const 640
                i32.eq
                if  ;; label = @7
                  local.get 14
                  i32.const 960
                  i32.mul
                  i32.const 18538832
                  i32.add
                  local.set 23
                  i32.const 0
                  local.set 17
                  i32.const 320
                  local.set 20
                  local.get 8
                  local.set 9
                  loop  ;; label = @8
                    local.get 17
                    i32.const 4
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      i32.const 320
                      i32.add
                      local.set 8
                      local.get 19
                      i32.const 960
                      i32.add
                      local.set 19
                      local.get 14
                      i32.const 1
                      i32.add
                      local.set 14
                      br 4 (;@5;)
                    else
                      local.get 23
                      local.get 17
                      i32.const 80
                      i32.mul
                      local.tee 24
                      i32.add
                      local.tee 25
                      i32.const 40
                      i32.add
                      local.set 26
                      f32.const -0x1.93e594p+99 (;=-1e+30;)
                      local.set 31
                      local.get 11
                      local.set 4
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 4
                          i32.lt_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 15
                          local.get 4
                          i32.const 112
                          i32.rem_u
                          local.get 14
                          local.get 2
                          call 14
                          local.get 24
                          i32.add
                          local.tee 27
                          i32.const 40
                          i32.add
                          local.set 28
                          local.get 0
                          local.get 4
                          i32.sub
                          i32.const 40
                          i32.mul
                          local.tee 5
                          i32.const 3027248
                          i32.add
                          local.set 21
                          local.get 5
                          i32.const 3022768
                          i32.add
                          local.set 7
                          f32.const 0x0p+0 (;=0;)
                          local.set 29
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 6
                            i32.const 10
                            i32.ge_u
                            if  ;; label = @13
                              local.get 18
                              local.get 4
                              local.get 11
                              i32.sub
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 29
                              f32.const 0x1.c9f25cp-3 (;=0.223607;)
                              f32.mul
                              local.tee 30
                              f32.store
                              local.get 30
                              local.get 31
                              local.get 30
                              local.get 31
                              f32.gt
                              select
                              local.set 31
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              br 3 (;@10;)
                            else
                              local.get 7
                              i32.const 6
                              local.get 6
                              local.get 6
                              i32.const 8
                              i32.eq
                              local.tee 5
                              select
                              i32.const 2
                              i32.shl
                              local.tee 16
                              i32.add
                              v128.load align=8
                              local.get 16
                              local.get 25
                              i32.add
                              v128.load align=8
                              local.tee 33
                              local.get 16
                              local.get 27
                              i32.add
                              v128.load align=1
                              local.tee 34
                              f32x4.mul
                              local.get 16
                              local.get 26
                              i32.add
                              v128.load align=8
                              local.tee 35
                              local.get 16
                              local.get 28
                              i32.add
                              v128.load align=1
                              local.tee 32
                              f32x4.mul
                              f32x4.add
                              f32x4.mul
                              local.get 33
                              local.get 32
                              f32x4.mul
                              local.get 35
                              local.get 34
                              f32x4.mul
                              f32x4.sub
                              local.get 16
                              local.get 21
                              i32.add
                              v128.load align=8
                              f32x4.mul
                              f32x4.add
                              local.tee 32
                              f32x4.extract_lane 3
                              local.get 32
                              f32x4.extract_lane 2
                              local.get 29
                              local.get 32
                              f32x4.extract_lane 1
                              local.get 29
                              local.get 32
                              f32x4.extract_lane 0
                              f32.add
                              f32.add
                              local.get 5
                              select
                              f32.add
                              f32.add
                              local.set 29
                              local.get 6
                              i32.const 4
                              i32.add
                              local.set 6
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          unreachable
                        end
                      end
                      loop  ;; label = @10
                        local.get 4
                        i32.const 80
                        i32.eq
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.add
                          i32.const 0
                          i32.store
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                      end
                      f32.const 0x0p+0 (;=0;)
                      local.set 29
                      local.get 11
                      local.set 5
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.lt_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 15
                          local.get 5
                          i32.const 112
                          i32.rem_u
                          local.get 14
                          local.get 2
                          call 14
                          local.get 20
                          i32.add
                          local.set 21
                          local.get 18
                          local.get 5
                          local.get 11
                          i32.sub
                          i32.const 2
                          i32.shl
                          i32.add
                          f32.load
                          local.get 31
                          f32.sub
                          f64.promote_f32
                          call 4
                          f32.demote_f64
                          local.tee 30
                          f32x4.splat
                          local.set 32
                          i32.const 0
                          local.set 4
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 6
                            i32.const 20
                            i32.ge_u
                            if  ;; label = @13
                              local.get 5
                              i32.const 1
                              i32.add
                              local.set 5
                              local.get 29
                              local.get 30
                              f32.add
                              local.set 29
                              br 3 (;@10;)
                            else
                              local.get 4
                              local.get 9
                              i32.add
                              local.tee 7
                              local.get 7
                              v128.load
                              local.get 32
                              local.get 4
                              local.get 21
                              i32.add
                              v128.load align=1
                              f32x4.mul
                              f32x4.add
                              v128.store
                              local.get 4
                              i32.const 16
                              i32.add
                              local.set 4
                              local.get 6
                              i32.const 4
                              i32.add
                              local.set 6
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          unreachable
                        end
                      end
                      loop  ;; label = @10
                        local.get 4
                        i32.const 80
                        i32.eq
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.add
                          local.tee 5
                          local.get 5
                          f32.load
                          local.get 29
                          f32.div
                          f32.store
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                      end
                      local.get 20
                      i32.const 80
                      i32.add
                      local.set 20
                      local.get 9
                      i32.const 80
                      i32.add
                      local.set 9
                      local.get 17
                      i32.const 1
                      i32.add
                      local.set 17
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                else
                  local.get 4
                  local.get 5
                  i32.add
                  local.get 4
                  local.get 19
                  i32.add
                  f32.load
                  f32.store
                  local.get 4
                  i32.const 4
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            unreachable
          end
          unreachable
        end
        unreachable
      end
      unreachable
    end
    unreachable)
  (func (;11;) (type 4) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 65535
      i32.add
      i32.const 16
      i32.shr_u
      local.tee 0
      memory.size
      local.tee 1
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.sub
      memory.grow
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      unreachable
    end)
  (func (;12;) (type 5) (param i32 i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.set 8
    i32.const 3257008
    local.set 5
    i32.const 18436432
    local.set 7
    loop  ;; label = @1
      local.get 6
      local.get 8
      i32.ne
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.set 2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 320
          i32.eq
          if  ;; label = @4
            local.get 2
            f32.const 0x1.4p+6 (;=80;)
            f32.div
            local.set 3
            f32.const 0x0p+0 (;=0;)
            local.set 2
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 0
              i32.const 320
              i32.eq
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 2
                f32.const 0x1.4p+6 (;=80;)
                f32.div
                f32.const 0x1.4f8b58p-17 (;=1e-05;)
                f32.add
                f32.sqrt
                f32.div
                local.set 2
                i32.const 0
                local.set 0
                loop  ;; label = @7
                  local.get 0
                  i32.const 320
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    i32.const 320
                    i32.add
                    local.set 7
                    local.get 5
                    i32.const 320
                    i32.add
                    local.set 5
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br 7 (;@1;)
                  else
                    local.get 0
                    local.get 7
                    i32.add
                    local.get 2
                    local.get 0
                    local.get 5
                    i32.add
                    f32.load
                    local.get 3
                    f32.sub
                    f32.mul
                    local.get 0
                    local.get 1
                    i32.add
                    local.tee 9
                    f32.load
                    f32.mul
                    local.get 9
                    i32.const 320
                    i32.add
                    f32.load
                    f32.add
                    f32.store
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              else
                local.get 0
                local.get 5
                i32.add
                f32.load
                local.get 3
                f32.sub
                local.tee 4
                local.get 4
                f32.mul
                local.get 2
                f32.add
                local.set 2
                local.get 0
                i32.const 4
                i32.add
                local.set 0
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          else
            local.get 2
            local.get 0
            local.get 5
            i32.add
            f32.load
            f32.add
            local.set 2
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
    end)
  (func (;13;) (type 9) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.set 17
    local.get 1
    i32.const 12
    i32.mul
    local.set 18
    local.get 1
    i32.const 6
    i32.shl
    local.set 19
    loop  ;; label = @1
      local.get 2
      local.get 8
      i32.gt_s
      if  ;; label = @2
        local.get 5
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 9
        i32.const 0
        local.set 7
        local.get 3
        local.set 10
        loop  ;; label = @3
          local.get 0
          local.get 7
          i32.le_s
          if  ;; label = @4
            local.get 4
            local.get 19
            i32.add
            local.set 4
            local.get 8
            i32.const 16
            i32.add
            local.set 8
            br 3 (;@1;)
          end
          local.get 3
          local.get 7
          i32.const 2
          i32.add
          local.tee 11
          local.get 7
          local.get 0
          local.get 11
          i32.gt_s
          select
          local.get 1
          i32.mul
          i32.const 2
          i32.shl
          i32.add
          local.set 12
          local.get 3
          local.get 7
          i32.const 1
          i32.add
          local.tee 13
          local.get 7
          local.get 0
          local.get 13
          i32.gt_s
          select
          local.get 1
          i32.mul
          i32.const 2
          i32.shl
          i32.add
          local.set 14
          local.get 10
          local.set 15
          local.get 4
          local.set 6
          local.get 17
          local.set 16
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.tee 20
          local.set 22
          local.get 20
          local.set 23
          local.get 20
          local.set 24
          local.get 20
          local.set 25
          local.get 20
          local.set 26
          local.get 20
          local.set 27
          local.get 20
          local.set 28
          local.get 20
          local.set 29
          local.get 20
          local.set 30
          local.get 20
          local.set 31
          local.get 20
          local.set 32
          loop  ;; label = @4
            local.get 16
            if  ;; label = @5
              local.get 16
              i32.const 1
              i32.sub
              local.set 16
              local.get 25
              local.get 6
              v128.load align=1
              local.tee 21
              local.get 12
              v128.load32_splat
              local.tee 33
              f32x4.mul
              f32x4.add
              local.set 25
              local.get 24
              local.get 21
              local.get 14
              v128.load32_splat
              local.tee 34
              f32x4.mul
              f32x4.add
              local.set 24
              local.get 32
              local.get 15
              v128.load32_splat
              local.tee 35
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 32
              local.get 28
              local.get 33
              local.get 6
              i32.const 48
              i32.add
              v128.load align=1
              local.tee 21
              f32x4.mul
              f32x4.add
              local.set 28
              local.get 23
              local.get 34
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 23
              local.get 29
              local.get 35
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 29
              local.get 27
              local.get 33
              local.get 6
              i32.const 32
              i32.add
              v128.load align=1
              local.tee 21
              f32x4.mul
              f32x4.add
              local.set 27
              local.get 22
              local.get 34
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 22
              local.get 30
              local.get 35
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 30
              local.get 26
              local.get 6
              i32.const 16
              i32.add
              v128.load align=1
              local.tee 21
              local.get 33
              f32x4.mul
              f32x4.add
              local.set 26
              local.get 20
              local.get 34
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 20
              local.get 31
              local.get 35
              local.get 21
              f32x4.mul
              f32x4.add
              local.set 31
              local.get 12
              i32.const 4
              i32.add
              local.set 12
              local.get 14
              i32.const 4
              i32.add
              local.set 14
              local.get 15
              i32.const 4
              i32.add
              local.set 15
              local.get 6
              i32.const -64
              i32.sub
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 9
          local.get 2
          local.get 7
          i32.mul
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          local.get 29
          v128.store offset=48 align=1
          local.get 6
          local.get 30
          v128.store offset=32 align=1
          local.get 6
          local.get 31
          v128.store offset=16 align=1
          local.get 6
          local.get 32
          v128.store align=1
          local.get 0
          local.get 13
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.get 2
            local.get 13
            i32.mul
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 23
            v128.store offset=48 align=1
            local.get 6
            local.get 22
            v128.store offset=32 align=1
            local.get 6
            local.get 20
            v128.store offset=16 align=1
            local.get 6
            local.get 24
            v128.store align=1
          end
          local.get 0
          local.get 11
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.get 2
            local.get 11
            i32.mul
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 28
            v128.store offset=48 align=1
            local.get 6
            local.get 27
            v128.store offset=32 align=1
            local.get 6
            local.get 26
            v128.store offset=16 align=1
            local.get 6
            local.get 25
            v128.store align=1
          end
          local.get 10
          local.get 18
          i32.add
          local.set 10
          local.get 7
          i32.const 3
          i32.add
          local.set 7
          br 0 (;@3;)
        end
        unreachable
      end
    end)
  (func (;14;) (type 10) (param i32 i32 i32 i32) (result i32)
    i32.const 3687088
    i32.load
    i32.const 19189072
    i32.add
    local.get 0
    local.get 3
    i32.const 71680
    i32.mul
    local.get 2
    i32.const 224
    i32.mul
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    i32.const 3113648
    i32.add
    i32.load16_u
    local.tee 0
    i32.const 4
    i32.shr_u
    i32.const 6
    i32.mul
    i32.add
    i32.const 4
    i32.shl
    local.get 0
    i32.const 15
    i32.and
    i32.or
    i32.const 640
    i32.mul
    i32.add)
  (func (;15;) (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 39584
    i32.sub
    local.tee 8
    global.set 0
    i32.const -1
    local.set 19
    block  ;; label = @1
      local.get 0
      i32.const 1025
      i32.sub
      i32.const -1024
      i32.lt_u
      local.get 1
      i32.const 9
      i32.sub
      i32.const -8
      i32.lt_u
      i32.or
      block (result i32)  ;; label = @2
        i32.const 2985648
        f32.load
        local.tee 78
        f32.abs
        f32.const 0x1p+31 (;=2.14748e+09;)
        f32.lt
        if  ;; label = @3
          local.get 78
          i32.trunc_f32_s
          br 1 (;@2;)
        end
        i32.const -2147483648
      end
      local.tee 46
      i32.const 321
      i32.sub
      i32.const -320
      i32.lt_u
      i32.or
      br_if 0 (;@1;)
      i32.const 2985676
      f32.load
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      i32.const 2985684
      f32.load
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      i32.const 3687088
      local.get 0
      local.get 1
      i32.mul
      local.tee 15
      i32.const 12296
      i32.mul
      i32.const 63
      i32.add
      i32.const -64
      i32.and
      local.tee 3
      i32.store
      local.get 3
      i32.const 19189072
      i32.add
      call 11
      local.get 15
      i32.const 2056
      i32.mul
      i32.const 19189072
      i32.add
      local.tee 42
      local.get 15
      i32.const 5120
      i32.mul
      i32.add
      local.set 23
      local.get 15
      i32.const 320
      i32.mul
      local.tee 47
      i32.const 3
      i32.shl
      block  ;; label = @2
        i32.const 2985692
        f32.load
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        i32.const 2987872
        i32.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 66816
        local.set 6
        i32.const 5593872
        local.set 9
        i32.const 256
        local.set 10
        loop  ;; label = @3
          local.get 7
          i32.const 255
          i32.le_u
          if  ;; label = @4
            i32.const 0
            local.set 4
            i32.const 3257008
            local.set 3
            local.get 6
            local.set 5
            loop  ;; label = @5
              local.get 4
              local.get 10
              i32.eq
              if  ;; label = @6
                i32.const 0
                local.set 4
                i32.const 0
                i32.const 256
                local.get 7
                i32.sub
                i32.const 0
                f32.const 0x1p+0 (;=1;)
                call 10
                i32.const 3359408
                local.set 3
                local.get 9
                local.set 5
                loop  ;; label = @7
                  local.get 4
                  local.get 10
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      i32.const 1024
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        i32.const 1024
                        i32.add
                        local.set 3
                        local.get 5
                        i32.const 1024
                        i32.add
                        local.set 5
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 3 (;@7;)
                      else
                        local.get 2
                        local.get 5
                        i32.add
                        local.get 2
                        local.get 3
                        i32.add
                        f32.load
                        f32.neg
                        f32.store
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  end
                end
                local.get 9
                i32.const 327680
                i32.add
                local.set 9
                local.get 6
                i32.const 102400
                i32.add
                local.set 6
                local.get 10
                i32.const 320
                i32.sub
                local.set 10
                local.get 7
                i32.const 320
                i32.add
                local.set 7
                br 3 (;@3;)
              end
              local.get 4
              i32.const 224
              i32.mul
              i32.const 3113648
              i32.add
              local.get 4
              i32.const 255
              i32.and
              i32.store16
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                i32.const 320
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.const 320
                  i32.add
                  local.set 5
                  local.get 3
                  i32.const 320
                  i32.add
                  local.set 3
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 2 (;@5;)
                else
                  local.get 2
                  local.get 3
                  i32.add
                  local.get 2
                  local.get 5
                  i32.add
                  f32.load
                  f32.store
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            unreachable
          end
        end
        i32.const 2987872
        i32.const 1
        i32.store8
      end
      local.get 23
      i32.add
      local.set 43
      local.get 0
      local.get 1
      i32.mul
      local.tee 44
      i32.const 3
      i32.shl
      local.set 10
      f64.const 0x1.5fd7fe1796495p-37 (;=1e-11;)
      call 3
      local.set 74
      i32.const 2985680
      f32.load
      f64.promote_f32
      local.set 75
      i32.const 2985660
      f32.load
      f64.promote_f32
      local.set 76
      i32.const 2985664
      f32.load
      local.tee 78
      f64.promote_f32
      local.set 73
      i32.const 3687104
      local.set 4
      i32.const 1412784
      local.set 9
      i32.const 19189072
      local.set 7
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 6
        local.get 15
        i32.ne
        if  ;; label = @3
          local.get 6
          i32.const 3
          i32.shl
          i32.const 19189072
          i32.add
          local.set 11
          i32.const 257
          local.set 2
          local.get 7
          local.set 3
          loop  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 3
              i64.const 0
              i64.store
              local.get 3
              local.get 10
              i32.add
              local.set 3
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              br 1 (;@4;)
            else
              f64.const 0x0p+0 (;=0;)
              local.set 57
              i32.const 0
              local.set 3
              local.get 9
              local.set 5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 48
                  i32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      i32.const 48
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 11
                      local.get 15
                      local.get 2
                      local.get 4
                      i32.add
                      i32.load16_u
                      i32.mul
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      local.get 3
                      f64.load
                      local.get 57
                      f64.div
                      f64.store
                      local.get 2
                      i32.const 2
                      i32.add
                      local.set 2
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  block (result i32)  ;; label = @8
                    local.get 5
                    f32.load
                    local.tee 77
                    f32.abs
                    f32.const 0x1p+31 (;=2.14748e+09;)
                    f32.lt
                    if  ;; label = @9
                      local.get 77
                      i32.trunc_f32_s
                      br 1 (;@8;)
                    end
                    i32.const -2147483648
                  end
                  local.tee 2
                  i32.const 256
                  i32.gt_u
                  if  ;; label = @8
                    i32.const -2
                    local.set 19
                    br 7 (;@1;)
                  else
                    local.get 3
                    local.get 4
                    i32.add
                    local.get 2
                    i32.store16
                    local.get 11
                    local.get 2
                    local.get 15
                    i32.mul
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.const 0x0p+0 (;=0;)
                    i32.const 2985672
                    f32.load
                    f64.promote_f32
                    local.get 2
                    select
                    local.get 5
                    i32.const 96
                    i32.add
                    f32.load
                    f64.promote_f32
                    f64.add
                    i32.const 2985676
                    f32.load
                    f64.promote_f32
                    f64.div
                    call 4
                    f32.demote_f64
                    f64.promote_f32
                    local.tee 58
                    f64.store
                    local.get 57
                    local.get 58
                    f64.add
                    local.set 57
                    local.get 5
                    i32.const 4
                    i32.add
                    local.set 5
                    local.get 3
                    i32.const 2
                    i32.add
                    local.set 3
                    br 2 (;@6;)
                  end
                  unreachable
                end
              end
              local.get 9
              i32.const 192
              i32.add
              local.set 9
              local.get 4
              i32.const 48
              i32.add
              local.set 4
              local.get 7
              i32.const 8
              i32.add
              local.set 7
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 3 (;@2;)
            end
            unreachable
          end
          unreachable
        end
      end
      i32.const 4080488
      i32.const 0
      i32.const 64
      memory.fill
      i32.const 4080328
      i64.const 0
      i64.store
      i32.const 4080320
      i32.const 0
      i32.store
      i32.const 4080344
      i32.const 0
      i32.const 144
      memory.fill
      i32.const 4080336
      i32.const 42
      i32.store
      i32.const 4080552
      i32.const 32
      call 16
      local.get 42
      local.set 3
      local.get 15
      local.set 2
      loop  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 3
          i64.const 0
          i64.store
          local.get 3
          i32.const 8
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br 1 (;@2;)
        else
          block  ;; label = @4
            local.get 0
            i32.const 3
            i32.shl
            local.set 24
            local.get 0
            i32.const 48
            i32.mul
            local.set 48
            local.get 44
            i32.const 3
            i32.shl
            local.set 25
            local.get 8
            i32.const 6088
            i32.add
            local.set 49
            local.get 1
            f64.convert_i32_s
            local.set 67
            f64.const -0x1.7e43c8800759cp+996 (;=-1e+300;)
            local.set 70
            i32.const 3687104
            local.set 26
            i32.const 19189072
            local.set 21
            i32.const 1
            local.set 28
            i32.const 0
            local.set 11
            i32.const 0
            local.set 19
            i32.const 1
            local.set 14
            loop  ;; label = @5
              local.get 0
              local.get 11
              i32.eq
              br_if 1 (;@4;)
              i32.const 1
              local.get 11
              local.get 11
              select
              i32.const -48
              i32.mul
              local.get 29
              i32.const 1
              i32.and
              local.tee 7
              i32.const 747520
              i32.mul
              local.set 31
              local.get 28
              i32.const 1
              i32.and
              local.tee 3
              i32.const 747520
              i32.mul
              local.set 9
              local.get 3
              i32.const 71680
              i32.mul
              local.set 10
              local.get 44
              local.get 3
              i32.const 2560
              i32.mul
              i32.const 2056
              i32.add
              i32.mul
              local.set 13
              local.get 11
              i32.const 1
              i32.and
              local.set 18
              block  ;; label = @6
                local.get 78
                f32.const 0x0p+0 (;=0;)
                f32.eq
                if  ;; label = @7
                  local.get 14
                  i32.const 0
                  local.get 14
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 32
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 4
                local.get 14
                i32.const 0
                local.get 14
                i32.const 0
                i32.gt_s
                select
                local.set 32
                i32.const 3257008
                local.set 3
                local.get 11
                i32.const 112
                i32.rem_u
                i32.const 1
                i32.shl
                local.set 16
                loop  ;; label = @7
                  local.get 4
                  local.get 32
                  i32.eq
                  if  ;; label = @8
                    local.get 11
                    local.get 14
                    local.get 18
                    i32.const 2985684
                    f32.load
                    call 10
                    local.get 14
                    local.get 30
                    i32.add
                    local.set 30
                    br 2 (;@6;)
                  end
                  local.get 18
                  i32.const 71680
                  i32.mul
                  local.get 4
                  i32.const 224
                  i32.mul
                  i32.add
                  local.get 16
                  i32.add
                  i32.const 3113648
                  i32.add
                  local.get 4
                  i32.const 255
                  i32.and
                  i32.store16
                  i32.const 0
                  local.set 2
                  i32.const 0
                  local.set 5
                  local.get 11
                  if (result i32)  ;; label = @8
                    local.get 18
                    i32.const 747520
                    i32.mul
                    local.get 4
                    i32.const 2336
                    i32.mul
                    i32.add
                    i32.const 4080320
                    i32.add
                    i32.load
                    i32.const 1
                    i32.sub
                  else
                    local.get 5
                  end
                  i32.const 320
                  i32.mul
                  i32.const 66816
                  i32.add
                  local.set 5
                  loop  ;; label = @8
                    local.get 2
                    i32.const 320
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      i32.const 320
                      i32.add
                      local.set 3
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br 2 (;@7;)
                    else
                      local.get 2
                      local.get 3
                      i32.add
                      local.get 2
                      local.get 5
                      i32.add
                      f32.load
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                end
                unreachable
              end
              local.get 7
              i32.const 71680
              i32.mul
              local.set 50
              local.get 26
              i32.add
              local.set 33
              local.get 31
              i32.const 4080608
              i32.add
              local.set 34
              local.get 31
              i32.const 4080416
              i32.add
              local.set 14
              local.get 9
              i32.const 4080608
              i32.add
              local.set 35
              local.get 10
              i32.const 3113648
              i32.add
              local.set 36
              local.get 13
              local.get 21
              i32.add
              local.set 37
              local.get 18
              i32.eqz
              local.set 51
              f64.const 0x0p+0 (;=0;)
              f64.const 0x1p+0 (;=1;)
              local.get 11
              select
              local.set 69
              i32.const 0
              local.set 17
              local.get 11
              i32.const 1
              i32.sub
              local.tee 3
              i32.const 0
              local.get 3
              local.get 11
              i32.le_u
              select
              local.set 52
              local.get 42
              local.get 18
              local.get 47
              i32.mul
              i32.const 3
              i32.shl
              i32.add
              local.set 53
              i32.const 3359408
              local.set 38
              i32.const 3359412
              local.set 16
              i32.const 0
              local.set 13
              loop  ;; label = @6
                local.get 17
                local.get 32
                i32.eq
                if  ;; label = @7
                  local.get 13
                  i32.eqz
                  br_if 3 (;@4;)
                  i32.const 0
                  local.set 16
                  local.get 13
                  i32.const 0
                  local.get 13
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 14
                  local.get 50
                  i32.const 3113648
                  i32.add
                  local.set 33
                  local.get 31
                  i32.const 4080608
                  i32.add
                  local.set 12
                  local.get 8
                  f64.load offset=6200
                  local.get 75
                  f64.sub
                  local.set 62
                  local.get 51
                  i32.const 747520
                  i32.mul
                  local.set 17
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 14
                      local.get 16
                      i32.ne
                      if  ;; label = @10
                        local.get 8
                        i32.const 6192
                        i32.add
                        local.get 16
                        i32.const 104
                        i32.mul
                        i32.add
                        local.tee 2
                        f64.load offset=8
                        local.tee 57
                        local.get 62
                        f64.lt
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 16
                        local.set 14
                      end
                      local.get 21
                      i32.const 8
                      i32.add
                      local.set 21
                      local.get 27
                      i32.const 8
                      i32.add
                      local.set 27
                      local.get 28
                      i32.const 1
                      i32.add
                      local.set 28
                      local.get 29
                      i32.const 1
                      i32.add
                      local.set 29
                      local.get 26
                      i32.const 48
                      i32.add
                      local.set 26
                      local.get 11
                      i32.const 1
                      i32.add
                      local.set 11
                      br 4 (;@5;)
                    end
                    local.get 2
                    f64.load offset=24
                    local.set 64
                    local.get 2
                    f64.load offset=16
                    local.set 58
                    local.get 2
                    i32.load offset=4
                    local.set 7
                    local.get 17
                    local.get 16
                    i32.const 2336
                    i32.mul
                    i32.add
                    local.tee 5
                    i32.const 4080416
                    i32.add
                    local.get 2
                    i32.load
                    local.tee 9
                    i32.const 2336
                    i32.mul
                    local.tee 4
                    local.get 18
                    i32.const 747520
                    i32.mul
                    i32.add
                    local.tee 3
                    i32.const 4080344
                    i32.add
                    i32.const 72
                    memory.copy
                    local.get 5
                    i32.const 4080344
                    i32.add
                    local.get 2
                    i32.const 32
                    i32.add
                    i32.const 72
                    memory.copy
                    local.get 5
                    i32.const 4080320
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.store
                    local.get 5
                    i32.const 4080328
                    i32.add
                    local.get 57
                    f64.store
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.const 4
                    i32.sub
                    local.tee 2
                    local.get 3
                    i32.const 4080320
                    i32.add
                    local.tee 10
                    i32.load
                    local.tee 5
                    i32.const 1
                    i32.sub
                    local.tee 13
                    i32.const 0
                    local.get 5
                    local.get 13
                    i32.ge_u
                    select
                    i32.const 10
                    i32.shl
                    i32.add
                    i32.const 5593872
                    i32.add
                    f32.load
                    f64.promote_f32
                    local.set 65
                    local.get 9
                    i32.const 10
                    i32.shl
                    local.get 2
                    i32.add
                    i32.const 3359408
                    i32.add
                    f32.load
                    f64.promote_f32
                    local.set 57
                    local.get 6
                    block (result f64)  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const 4
                        i32.shl
                        i32.const 1386880
                        i32.add
                        local.tee 2
                        i32.load8_u
                        i32.const 32
                        i32.eq
                        if  ;; label = @11
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          local.set 81
                          f64.const 0x0p+0 (;=0;)
                          local.set 66
                          f64.const 0x0p+0 (;=0;)
                          local.set 60
                          f64.const 0x0p+0 (;=0;)
                          local.set 69
                          f64.const 0x0p+0 (;=0;)
                          local.set 61
                          f64.const 0x0p+0 (;=0;)
                          local.set 63
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.const 4080544
                        i32.add
                        f64.load
                        local.set 63
                        local.get 3
                        i32.const 4080536
                        i32.add
                        f64.load
                        local.set 61
                        local.get 3
                        i32.const 4080528
                        i32.add
                        f64.load
                        local.set 69
                        local.get 3
                        i32.const 4080512
                        i32.add
                        f64.load
                        local.set 60
                        local.get 3
                        i32.const 4080504
                        i32.add
                        f64.load
                        local.set 66
                        local.get 3
                        i32.const 4080488
                        i32.add
                        v128.load align=8
                        local.tee 81
                        f64x2.extract_lane 0
                        f64.const 0x0p+0 (;=0;)
                        f64.eq
                        br_if 0 (;@10;)
                        local.get 10
                        f64.load offset=200
                        br 1 (;@9;)
                      end
                      local.get 57
                    end
                    f64.store offset=200
                    local.get 6
                    local.get 69
                    local.get 57
                    f64.add
                    f64.store offset=208
                    local.get 6
                    local.get 64
                    local.get 66
                    f64.add
                    f64.store offset=184
                    local.get 6
                    local.get 57
                    local.get 65
                    f64.add
                    local.get 63
                    f64.add
                    f64.store offset=224
                    local.get 6
                    local.get 57
                    local.get 61
                    local.get 57
                    local.get 61
                    f64.lt
                    select
                    f64.store offset=216
                    local.get 6
                    local.get 58
                    local.get 60
                    local.get 58
                    local.get 60
                    f64.lt
                    select
                    f64.store offset=192
                    local.get 6
                    v128.const i32x4 0x00000000 0x3ff00000 0x00000000 0x00000000
                    local.get 58
                    f64x2.replace_lane 1
                    local.get 81
                    f64x2.add
                    v128.store offset=168 align=8
                    local.get 6
                    i32.const 288
                    i32.add
                    local.set 13
                    local.get 4
                    local.get 12
                    i32.add
                    local.set 5
                    local.get 35
                    local.set 4
                    local.get 11
                    local.set 3
                    loop  ;; label = @9
                      local.get 3
                      if  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.load16_u
                        i32.store16
                        local.get 4
                        i32.const 2
                        i32.add
                        local.set 4
                        local.get 5
                        i32.const 2
                        i32.add
                        local.set 5
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.set 3
                        br 1 (;@9;)
                      else
                        local.get 13
                        local.get 11
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 7
                        i32.store16
                        local.get 6
                        i32.const 232
                        i32.add
                        local.tee 3
                        local.get 10
                        i32.const 232
                        i32.add
                        i32.const 56
                        memory.copy
                        loop  ;; label = @11
                          local.get 2
                          i32.load8_u
                          local.tee 5
                          if  ;; label = @12
                            local.get 3
                            local.get 5
                            call 16
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            br 1 (;@11;)
                          else
                            local.get 6
                            local.get 6
                            i32.load offset=264
                            i32.store offset=16
                            block  ;; label = @13
                              local.get 78
                              f32.const 0x0p+0 (;=0;)
                              f32.eq
                              br_if 0 (;@13;)
                              local.get 33
                              local.get 9
                              i32.const 224
                              i32.mul
                              i32.add
                              local.set 3
                              i32.const 0
                              local.set 2
                              loop  ;; label = @14
                                local.get 2
                                i32.const 224
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 36
                                i32.add
                                local.get 2
                                local.get 3
                                i32.add
                                i32.load16_u
                                i32.store16
                                local.get 2
                                i32.const 2
                                i32.add
                                local.set 2
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            local.get 43
                            local.get 23
                            local.get 7
                            local.get 10
                            i32.load
                            i32.eq
                            select
                            local.get 27
                            i32.add
                            local.get 9
                            local.get 25
                            i32.mul
                            i32.add
                            local.set 9
                            local.get 21
                            local.get 7
                            local.get 25
                            i32.mul
                            i32.add
                            local.set 7
                            i32.const 0
                            local.set 2
                            local.get 37
                            local.set 6
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                local.get 15
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  i32.add
                                  local.set 13
                                  f64.const 0x0p+0 (;=0;)
                                  local.set 57
                                  local.get 6
                                  local.set 5
                                  local.get 7
                                  local.set 4
                                  local.get 9
                                  local.set 10
                                  local.get 2
                                  local.get 11
                                  i32.add
                                  local.tee 3
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 2
                                    local.get 13
                                    i32.ge_s
                                    if  ;; label = @17
                                      local.get 57
                                      f64.const 0x0p+0 (;=0;)
                                      f64.ne
                                      if  ;; label = @18
                                        local.get 6
                                        local.set 2
                                        loop  ;; label = @19
                                          local.get 3
                                          local.get 13
                                          i32.ge_s
                                          br_if 5 (;@14;)
                                          local.get 2
                                          local.get 2
                                          f64.load
                                          local.get 57
                                          f64.div
                                          f64.store
                                          local.get 2
                                          i32.const 8
                                          i32.add
                                          local.set 2
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          local.set 3
                                          br 0 (;@19;)
                                        end
                                        unreachable
                                      end
                                      i32.const 0
                                      local.set 2
                                      loop  ;; label = @18
                                        local.get 3
                                        local.get 13
                                        i32.ge_s
                                        br_if 4 (;@14;)
                                        local.get 2
                                        local.get 6
                                        i32.add
                                        local.get 2
                                        local.get 9
                                        i32.add
                                        f64.load
                                        f64.const 0x1.b7cdfd9d7bdbbp-34 (;=1e-10;)
                                        f64.mul
                                        f64.store
                                        local.get 2
                                        i32.const 8
                                        i32.add
                                        local.set 2
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        br 0 (;@18;)
                                      end
                                      unreachable
                                    else
                                      local.get 5
                                      local.get 10
                                      f64.load
                                      local.get 4
                                      f64.load
                                      local.tee 58
                                      f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                                      local.get 58
                                      f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                                      f64.gt
                                      select
                                      f64.mul
                                      local.tee 58
                                      f64.store
                                      local.get 5
                                      i32.const 8
                                      i32.add
                                      local.set 5
                                      local.get 4
                                      i32.const 8
                                      i32.add
                                      local.set 4
                                      local.get 10
                                      i32.const 8
                                      i32.add
                                      local.set 10
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.set 2
                                      local.get 57
                                      local.get 58
                                      f64.add
                                      local.set 57
                                      br 1 (;@16;)
                                    end
                                    unreachable
                                  end
                                  unreachable
                                end
                                local.get 25
                                local.get 37
                                i32.add
                                local.set 37
                                local.get 36
                                i32.const 224
                                i32.add
                                local.set 36
                                local.get 35
                                i32.const 2336
                                i32.add
                                local.set 35
                                local.get 16
                                i32.const 1
                                i32.add
                                local.set 16
                                br 6 (;@8;)
                              end
                              local.get 6
                              local.get 24
                              i32.add
                              local.set 6
                              local.get 7
                              local.get 24
                              i32.add
                              local.set 7
                              local.get 9
                              local.get 24
                              i32.add
                              local.set 9
                              local.get 13
                              local.set 2
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          unreachable
                        end
                        unreachable
                      end
                      unreachable
                    end
                    unreachable
                  end
                  unreachable
                end
                local.get 18
                i32.const 747520
                i32.mul
                local.get 17
                i32.const 2336
                i32.mul
                i32.add
                i32.const 4080320
                i32.add
                local.tee 12
                i32.load
                local.set 10
                local.get 17
                i32.const 10
                i32.shl
                local.tee 45
                i32.const 3359408
                i32.add
                local.set 22
                i32.const 0
                local.set 2
                f64.const 0x0p+0 (;=0;)
                local.set 63
                f64.const 0x0p+0 (;=0;)
                local.set 62
                loop  ;; label = @7
                  local.get 38
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 3
                  local.get 2
                  i32.const 4
                  i32.shl
                  i32.const 1386896
                  i32.add
                  local.set 5
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 2
                      i32.const 256
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 62
                      local.get 3
                      f32.load
                      f64.promote_f32
                      local.tee 57
                      call 4
                      local.tee 58
                      local.get 57
                      f64.mul
                      f64.sub
                      local.set 62
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        local.get 5
                        i32.load8_u
                        local.get 5
                        i32.const 16
                        i32.add
                        local.set 5
                        i32.const 32
                        i32.ne
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 63
                    local.get 58
                    f64.add
                    local.set 63
                    br 1 (;@7;)
                  end
                end
                local.get 12
                f64.load offset=8
                local.set 59
                i32.const 0
                local.set 7
                local.get 8
                i32.const 4128
                i32.add
                i32.const 0
                i32.const 2056
                memory.fill
                local.get 8
                i32.const 2064
                i32.add
                i32.const 0
                i32.const 2056
                memory.fill
                local.get 53
                local.get 15
                local.get 17
                i32.mul
                i32.const 3
                i32.shl
                local.tee 3
                i32.add
                local.set 39
                local.get 10
                local.get 15
                i32.mul
                i32.const 3
                i32.shl
                i32.const 19189072
                i32.add
                local.set 40
                local.get 3
                local.get 43
                i32.add
                local.set 41
                local.get 3
                local.get 23
                i32.add
                local.set 54
                f64.const 0x0p+0 (;=0;)
                local.set 64
                local.get 33
                local.set 5
                f64.const 0x0p+0 (;=0;)
                local.set 66
                loop  ;; label = @7
                  local.get 7
                  local.get 15
                  i32.ge_s
                  if  ;; label = @8
                    i32.const 2985712
                    f32.load
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    if  ;; label = @9
                      local.get 59
                      local.get 66
                      local.get 64
                      call 17
                      f64.add
                      local.set 59
                    end
                    f64.const 0x0p+0 (;=0;)
                    local.set 64
                    f64.const 0x0p+0 (;=0;)
                    local.set 61
                    block  ;; label = @9
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 2985656
                      f32.load
                      f32.const 0x0p+0 (;=0;)
                      i32.const 2985652
                      f32.load
                      local.get 12
                      i32.load offset=16
                      local.tee 5
                      call 18
                      select
                      f32.sub
                      f64.promote_f32
                      local.set 61
                      i32.const 2985732
                      f32.load
                      local.tee 79
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.const 2985736
                      f32.load
                      local.tee 80
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      i32.or
                      i32.eqz
                      i32.const 2985740
                      f32.load
                      local.tee 77
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      i32.and
                      br_if 0 (;@9;)
                      local.get 12
                      i32.const 288
                      i32.add
                      local.set 6
                      i32.const 0
                      local.set 3
                      local.get 11
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        i32.const 0
                        i32.le_s
                        local.get 3
                        i32.const 8
                        i32.gt_s
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.tee 4
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.const 4
                          i32.shl
                          i32.const 1386880
                          i32.add
                          local.tee 7
                          local.set 2
                          loop  ;; label = @12
                            local.get 2
                            i32.load8_u
                            local.tee 9
                            if  ;; label = @13
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              local.get 3
                              local.get 9
                              i32.const 32
                              i32.ne
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            end
                          end
                          local.get 7
                          i32.load8_u
                          i32.const 32
                          i32.ne
                          br_if 1 (;@10;)
                        end
                      end
                      block (result f64)  ;; label = @10
                        f64.const 0x1p+0 (;=1;)
                        local.get 3
                        i32.const 8
                        i32.gt_s
                        br_if 0 (;@10;)
                        drop
                        f64.const -0x1p+0 (;=-1;)
                        local.get 3
                        i32.const 4
                        i32.lt_s
                        br_if 0 (;@10;)
                        drop
                        local.get 3
                        i32.const 6
                        i32.sub
                        f64.convert_i32_s
                        f64.const 0x1.8p+1 (;=3;)
                        f64.div
                      end
                      local.set 57
                      local.get 5
                      call 18
                      if (result f64)  ;; label = @10
                        local.get 79
                        f64.promote_f32
                        local.get 57
                        f64.mul
                        local.get 57
                        local.get 57
                        f64.neg
                        local.get 57
                        f64.const 0x0p+0 (;=0;)
                        f64.gt
                        select
                        local.get 77
                        f64.promote_f32
                        f64.mul
                        f64.add
                      else
                        local.get 57
                        local.get 80
                        f64.promote_f32
                        f64.mul
                      end
                      local.get 61
                      f64.add
                      local.set 61
                    end
                    block (result f64)  ;; label = @9
                      f64.const 0x0p+0 (;=0;)
                      local.get 78
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      local.tee 9
                      br_if 0 (;@9;)
                      drop
                      f64.const 0x0p+0 (;=0;)
                      i32.const 2985728
                      f32.load
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      br_if 0 (;@9;)
                      drop
                      f64.const 0x0p+0 (;=0;)
                      local.set 57
                      i32.const 32
                      local.set 2
                      local.get 22
                      f32.load
                      f64.promote_f32
                      call 4
                      local.set 58
                      local.get 16
                      local.set 3
                      loop (result f64)  ;; label = @10
                        local.get 2
                        i32.const 4112
                        i32.eq
                        if (result f64)  ;; label = @11
                          i32.const 2985728
                          f32.load
                          local.set 77
                          local.get 58
                          local.get 58
                          local.get 57
                          f64.add
                          local.tee 58
                          f64.div
                          local.tee 60
                          f64.const 0x1.ad7f29abcaf48p-24 (;=1e-07;)
                          local.get 60
                          f64.const 0x1.ad7f29abcaf48p-24 (;=1e-07;)
                          f64.gt
                          select
                          call 3
                          f64.const 0x1p-2 (;=0.25;)
                          f64.add
                          local.get 77
                          f64.promote_f32
                          f64.mul
                          local.set 64
                          i32.const 2985728
                          f32.load
                          local.set 77
                          local.get 57
                          local.get 58
                          f64.div
                          local.tee 57
                          f64.const 0x1.ad7f29abcaf48p-24 (;=1e-07;)
                          local.get 57
                          f64.const 0x1.ad7f29abcaf48p-24 (;=1e-07;)
                          f64.gt
                          select
                          call 3
                          f64.const 0x1p-2 (;=0.25;)
                          f64.add
                          local.get 77
                          f64.promote_f32
                          f64.mul
                        else
                          local.get 2
                          i32.const 1386880
                          i32.add
                          i32.load8_u
                          local.set 5
                          local.get 57
                          local.get 57
                          local.get 3
                          f32.load
                          f64.promote_f32
                          call 4
                          local.tee 60
                          f64.add
                          local.get 5
                          i32.const 32
                          i32.eq
                          local.tee 5
                          select
                          local.set 57
                          local.get 58
                          local.get 60
                          f64.add
                          local.get 58
                          local.get 5
                          select
                          local.set 58
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          local.get 2
                          i32.const 16
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                      end
                    end
                    local.set 66
                    f64.const 0x0p+0 (;=0;)
                    local.set 58
                    local.get 70
                    local.get 59
                    local.get 61
                    f64.add
                    block (result f64)  ;; label = @9
                      local.get 11
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 2
                        f64.const 0x0p+0 (;=0;)
                        br 1 (;@9;)
                      end
                      local.get 12
                      i32.load offset=16
                      call 18
                      i32.const 0
                      i32.ne
                      local.set 2
                      local.get 12
                      i32.load offset=280
                      local.get 12
                      i32.load offset=284
                      i32.const 14
                      i32.mul
                      i32.const 65792
                      i32.add
                      i32.load8_u
                      i32.const 15
                      i32.and
                      i32.add
                      i32.const 7
                      i32.sub
                      f64.convert_i32_s
                      f64.const 0x1.144eaea048c52p-4 (;=0.0674578;)
                      f64.mul
                    end
                    local.get 12
                    f64.load offset=168
                    local.tee 57
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    if (result f64)  ;; label = @9
                      local.get 12
                      f64.load offset=216
                      local.set 71
                      local.get 12
                      f64.load offset=208
                      local.set 58
                      local.get 12
                      v128.load64_splat offset=192
                      local.set 81
                      local.get 12
                      f64.load offset=200
                      local.set 65
                      local.get 12
                      i32.load offset=268
                      local.set 3
                      local.get 12
                      f64.load offset=224
                      local.set 68
                      local.get 8
                      local.get 2
                      f64.convert_i32_u
                      f64.store offset=16
                      local.get 8
                      local.get 57
                      f64.const -0x1p+1 (;=-2;)
                      f64.add
                      f64.store
                      local.get 8
                      local.get 68
                      f64.const 0x1.3333333333333p-2 (;=0.3;)
                      f64.mul
                      f64.store offset=72
                      local.get 8
                      local.get 3
                      f64.convert_i32_s
                      local.tee 68
                      f64.const -0x1.4p+2 (;=-5;)
                      f64.add
                      f64.const 0x1.999999999999ap-2 (;=0.4;)
                      f64.mul
                      f64.store offset=8
                      local.get 8
                      local.get 81
                      local.get 65
                      f64.const 0x1.8p+1 (;=3;)
                      f64.add
                      f64x2.replace_lane 1
                      v128.const i32x4 0x00000000 0x3fe00000 0x66666666 0x3fd66666
                      f64x2.mul
                      v128.store offset=40 align=8
                      local.get 8
                      local.get 12
                      v128.load offset=176
                      local.tee 81
                      v128.const i32x4 0x33333333 0x3fd33333 0x00000000 0x3fe80000
                      f64x2.mul
                      v128.store offset=24 align=8
                      local.get 8
                      local.get 57
                      f64.const -0x1p+0 (;=-1;)
                      f64.add
                      local.tee 72
                      local.get 72
                      f64.add
                      local.get 58
                      local.get 65
                      f64.sub
                      f64.add
                      f64x2.splat
                      local.get 71
                      f64.const 0x1p+2 (;=4;)
                      f64.add
                      f64x2.replace_lane 1
                      v128.const i32x4 0x66666666 0x3fd66666 0x66666666 0x3fd66666
                      f64x2.mul
                      v128.store offset=56 align=8
                      f64.const 0x1.89374bc6a7efap-9 (;=0.003;)
                      local.get 63
                      local.get 63
                      f64.const 0x1.89374bc6a7efap-9 (;=0.003;)
                      f64.lt
                      select
                      call 3
                      local.set 65
                      local.get 8
                      i64.const 4607182418800017408
                      i64.store offset=120
                      local.get 8
                      local.get 62
                      f64.const -0x1.4p+1 (;=-2.5;)
                      f64.add
                      f64.store offset=112
                      local.get 8
                      local.get 58
                      local.get 57
                      f64.div
                      f64.const 0x1.4p+1 (;=2.5;)
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f64.store offset=104
                      local.get 8
                      local.get 68
                      local.get 57
                      f64.div
                      f64.const -0x1p+1 (;=-2;)
                      f64.add
                      f64.store offset=96
                      local.get 8
                      local.get 81
                      f64x2.extract_lane 0
                      local.get 57
                      f64.div
                      f64.store offset=88
                      local.get 8
                      local.get 65
                      f64.store offset=80
                      i32.const 0
                      local.set 4
                      f64.const 0x0p+0 (;=0;)
                      local.set 58
                      i32.const 66192
                      local.set 5
                      loop  ;; label = @10
                        local.get 4
                        i32.const 37
                        i32.eq
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 2
                          f64.const 0x0p+0 (;=0;)
                          local.set 57
                          local.get 8
                          local.set 3
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 2
                              i32.const 16
                              i32.eq
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 4
                                  br_if 0 (;@15;)
                                  local.get 57
                                  local.set 58
                                  br 3 (;@12;)
                                end
                              else
                                local.get 3
                                f64.load
                                local.get 2
                                local.get 5
                                i32.add
                                i32.load8_s
                                f64.convert_i32_s
                                f64.mul
                                local.get 57
                                f64.add
                                local.set 57
                                local.get 3
                                i32.const 8
                                i32.add
                                local.set 3
                                local.get 2
                                i32.const 1
                                i32.add
                                local.set 2
                                br 1 (;@13;)
                              end
                            end
                            local.get 57
                            f64.const 0x0p+0 (;=0;)
                            f64.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 58
                            local.get 57
                            local.get 57
                            f64.neg
                            local.get 4
                            i32.const 23
                            i32.lt_u
                            select
                            f64.add
                            local.set 58
                          end
                          local.get 5
                          i32.const 16
                          i32.add
                          local.set 5
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                      end
                      local.get 58
                      f64.const 0x1.a884501b24c47p-9 (;=0.00323881;)
                      f64.mul
                    else
                      local.get 58
                    end
                    f64.add
                    local.tee 58
                    f64.add
                    local.get 9
                    if (result f64)  ;; label = @9
                      f64.const 0x0p+0 (;=0;)
                    else
                      local.get 73
                      i32.const 2985668
                      f32.load
                      f64.promote_f32
                      f64.mul
                      local.get 22
                      f32.load
                      f64.promote_f32
                      f64.mul
                    end
                    f64.add
                    local.tee 57
                    f64.lt
                    if  ;; label = @9
                      i32.const 0
                      local.set 2
                      local.get 11
                      local.set 3
                      loop (result i32)  ;; label = @10
                        local.get 3
                        if (result i32)  ;; label = @11
                          local.get 2
                          i32.const 2985744
                          i32.add
                          local.get 2
                          local.get 34
                          i32.add
                          i32.load16_u
                          i32.store16
                          local.get 2
                          i32.const 2
                          i32.add
                          local.set 2
                          local.get 3
                          i32.const 1
                          i32.sub
                          local.set 3
                          br 1 (;@10;)
                        else
                          local.get 57
                          local.set 70
                          local.get 11
                        end
                      end
                      local.set 19
                    end
                    local.get 10
                    i32.const 1
                    i32.sub
                    local.tee 3
                    i32.const 0
                    local.get 3
                    local.get 10
                    i32.le_u
                    select
                    local.set 20
                    local.get 70
                    f64.const -0x1.8p+3 (;=-12;)
                    f64.add
                    local.set 65
                    f64.const 0x1p+0 (;=1;)
                    local.get 63
                    f64.sub
                    local.set 71
                    local.get 61
                    local.get 58
                    f64.add
                    local.set 68
                    local.get 12
                    i32.const 96
                    i32.add
                    local.set 22
                    local.get 12
                    i32.const 24
                    i32.add
                    local.set 39
                    i32.const 2
                    local.set 4
                    i32.const 5575504
                    local.set 10
                    i32.const 1386912
                    local.set 7
                    local.get 62
                    f64.const -0x1.4p+1 (;=-2.5;)
                    f64.add
                    f64.const 0x1.fe154434e336ap-5 (;=0.062266;)
                    f64.mul
                    local.set 72
                    loop  ;; label = @9
                      local.get 4
                      i32.const 257
                      i32.eq
                      if  ;; label = @10
                        local.get 14
                        i32.const 2336
                        i32.add
                        local.set 14
                        local.get 34
                        i32.const 2336
                        i32.add
                        local.set 34
                        local.get 16
                        i32.const 1024
                        i32.add
                        local.set 16
                        local.get 38
                        i32.const 1024
                        i32.add
                        local.set 38
                        local.get 17
                        i32.const 1
                        i32.add
                        local.set 17
                        br 4 (;@6;)
                      else
                        block  ;; label = @11
                          local.get 4
                          i32.const 3
                          i32.shl
                          local.tee 40
                          local.get 8
                          i32.const 4128
                          i32.add
                          i32.add
                          local.tee 41
                          f64.load
                          local.tee 59
                          f64.const -0x1.8p+3 (;=-12;)
                          f64.gt
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 72
                          i32.mul
                          i32.const 5575360
                          i32.add
                          local.set 6
                          f64.const 0x0p+0 (;=0;)
                          local.set 60
                          local.get 1
                          local.set 5
                          local.get 10
                          local.set 2
                          local.get 14
                          local.set 3
                          f64.const 0x0p+0 (;=0;)
                          local.set 61
                          f64.const 0x0p+0 (;=0;)
                          local.set 58
                          loop (result i32)  ;; label = @12
                            local.get 5
                            if (result i32)  ;; label = @13
                              local.get 2
                              local.get 2
                              f64.load
                              local.get 59
                              f64.sub
                              local.tee 57
                              f64.store
                              local.get 3
                              i32.const 72
                              i32.sub
                              f64.load
                              local.get 57
                              f64.mul
                              local.get 60
                              f64.add
                              local.set 60
                              local.get 5
                              i32.const 1
                              i32.sub
                              local.set 5
                              local.get 2
                              i32.const 8
                              i32.add
                              local.set 2
                              local.get 3
                              f64.load
                              local.get 57
                              f64.mul
                              local.get 61
                              f64.add
                              local.set 61
                              local.get 57
                              local.get 57
                              f64.mul
                              local.get 58
                              f64.add
                              local.set 58
                              local.get 3
                              i32.const 8
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            else
                              local.get 6
                              local.get 58
                              local.get 67
                              f64.div
                              f64.sqrt
                              local.tee 58
                              f64.store offset=64
                              f64.const 0x0p+0 (;=0;)
                              local.set 62
                              f64.const 0x0p+0 (;=0;)
                              local.set 57
                              local.get 1
                              i32.const 8
                              i32.eq
                              if  ;; label = @14
                                local.get 60
                                f64.const 0x1.999999999999ap-3 (;=0.2;)
                                f64.mul
                                local.get 6
                                local.get 39
                                call 19
                                f64.const 0x1.7d566cf41f213p-5 (;=0.04655;)
                                f64.mul
                                f64.add
                                local.get 12
                                f64.load offset=88
                                local.get 58
                                f64.mul
                                f64.const 0x1p-2 (;=0.25;)
                                f64.add
                                f64.div
                                local.get 61
                                f64.const 0x1.999999999999ap-2 (;=0.4;)
                                f64.mul
                                local.get 6
                                local.get 22
                                call 19
                                f64.const 0x1.127b2cc70867bp-6 (;=0.016753;)
                                f64.mul
                                f64.add
                                local.get 12
                                f64.load offset=160
                                local.get 58
                                f64.mul
                                f64.const 0x1p-2 (;=0.25;)
                                f64.add
                                f64.div
                                f64.add
                                local.get 67
                                f64.div
                                local.set 57
                              end
                              i32.const 2985712
                              f32.load
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              if  ;; label = @14
                                local.get 59
                                local.get 8
                                i32.const 2064
                                i32.add
                                local.get 40
                                i32.add
                                f64.load
                                call 17
                                local.set 62
                              end
                              local.get 41
                              local.get 59
                              local.get 62
                              f64.add
                              local.tee 58
                              f64.store
                              local.get 57
                              local.get 58
                              f64.add
                              local.get 12
                              f64.load offset=8
                              f64.add
                              local.get 76
                              f64.add
                              local.get 68
                              f64.const 0x0p+0 (;=0;)
                              local.get 4
                              i32.const 4
                              i32.shl
                              i32.const 1386880
                              i32.add
                              i32.load8_u
                              i32.const 32
                              i32.eq
                              local.tee 3
                              select
                              f64.add
                              local.set 57
                              local.get 9
                              i32.eqz
                              if  ;; label = @14
                                local.get 73
                                local.get 4
                                i32.const 2
                                i32.shl
                                local.get 45
                                i32.add
                                i32.const 3359404
                                i32.add
                                f32.load
                                f64.promote_f32
                                f64.mul
                                local.get 57
                                f64.add
                                local.set 57
                              end
                              local.get 64
                              local.get 66
                              local.get 3
                              select
                              local.get 57
                              f64.add
                              local.get 57
                              i32.const 2985728
                              f32.load
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              select
                              local.set 57
                              i32.const 2985692
                              f32.load
                              local.tee 77
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              if  ;; label = @14
                                local.get 57
                                local.get 77
                                i32.const 2985696
                                f32.load
                                local.tee 77
                                local.get 4
                                i32.const 2
                                i32.shl
                                local.get 20
                                i32.const 10
                                i32.shl
                                i32.add
                                i32.const 5593868
                                i32.add
                                f32.load
                                local.tee 79
                                local.get 77
                                local.get 79
                                f32.lt
                                select
                                local.get 79
                                local.get 77
                                f32.const 0x0p+0 (;=0;)
                                f32.gt
                                select
                                i32.const 2985700
                                f32.load
                                f32.sub
                                f32.mul
                                f64.promote_f32
                                f64.add
                                local.set 57
                              end
                              i32.const 2985704
                              f32.load
                              local.tee 77
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              if  ;; label = @14
                                local.get 77
                                f64.promote_f32
                                local.get 4
                                i32.const 65535
                                i32.add
                                i32.load8_s
                                f64.convert_i32_s
                                f64.const 0x1p-4 (;=0.0625;)
                                f64.mul
                                i32.const 2985708
                                f32.load
                                f32.const 0x0p+0 (;=0;)
                                f32.mul
                                f64.promote_f32
                                f64.add
                                f64.mul
                                local.get 57
                                f64.add
                                local.set 57
                              end
                              block  ;; label = @14
                                i32.const 2985688
                                f32.load
                                local.tee 77
                                f32.const 0x0p+0 (;=0;)
                                f32.eq
                                br_if 0 (;@14;)
                                local.get 77
                                f64.promote_f32
                                local.set 59
                                local.get 7
                                local.set 2
                                loop  ;; label = @15
                                  local.get 2
                                  i32.load8_u
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.set 2
                                  local.get 57
                                  local.get 59
                                  f64.add
                                  local.set 57
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              f64.const -0x1p+3 (;=-8;)
                              local.get 45
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.const 4
                              i32.sub
                              local.tee 2
                              i32.add
                              i32.const 3359408
                              i32.add
                              f32.load
                              f64.promote_f32
                              local.tee 59
                              local.get 59
                              f64.const -0x1p+3 (;=-8;)
                              f64.lt
                              select
                              f64.const 0x1.4p+1 (;=2.5;)
                              f64.add
                              f64.const 0x1p+0 (;=1;)
                              f64.const 0x0p+0 (;=0;)
                              local.get 3
                              select
                              local.tee 60
                              f64.mul
                              f64.const 0x1.44039abf33871p-4 (;=0.079105;)
                              f64.mul
                              f64.const -0x1.4p+2 (;=-5;)
                              f64.const 0x1.4p+2 (;=5;)
                              local.get 59
                              local.get 20
                              i32.const 10
                              i32.shl
                              local.get 2
                              i32.add
                              i32.const 5593872
                              i32.add
                              f32.load
                              f64.promote_f32
                              f64.add
                              local.tee 59
                              local.get 59
                              f64.const 0x1.4p+2 (;=5;)
                              f64.gt
                              select
                              local.get 59
                              f64.const -0x1.4p+2 (;=-5;)
                              f64.lt
                              select
                              local.tee 61
                              local.get 60
                              f64.mul
                              f64.const 0x1.7ee2c98e53eb4p-5 (;=0.046739;)
                              f64.mul
                              f64.const 0x1.89374bc6a7efap-9 (;=0.003;)
                              f64.const 0x1p+0 (;=1;)
                              local.get 63
                              local.get 71
                              local.get 3
                              select
                              local.tee 59
                              local.get 59
                              f64.const 0x1p+0 (;=1;)
                              f64.gt
                              select
                              local.get 59
                              f64.const 0x1.89374bc6a7efap-9 (;=0.003;)
                              f64.lt
                              select
                              call 3
                              f64.const 0x1p-2 (;=0.25;)
                              f64.add
                              f64.const 0x1.5d2bf5515054bp-3 (;=0.170494;)
                              f64.mul
                              local.get 61
                              f64.const 0x1.4f9c1f85d744fp-8 (;=0.005121;)
                              f64.mul
                              local.get 72
                              local.get 57
                              f64.add
                              f64.add
                              f64.add
                              f64.add
                              f64.add
                              local.tee 57
                              local.get 65
                              f64.le
                              br_if 2 (;@11;)
                              local.get 13
                              local.get 46
                              i32.lt_s
                              local.tee 5
                              i32.eqz
                              if  ;; label = @14
                                local.get 57
                                local.get 13
                                i32.const 104
                                i32.mul
                                local.get 8
                                i32.add
                                i32.const 6096
                                i32.add
                                f64.load
                                f64.le
                                br_if 3 (;@11;)
                              end
                              local.get 49
                              local.get 13
                              i32.const 104
                              i32.mul
                              i32.add
                              local.set 2
                              local.get 13
                              local.set 3
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 3
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  local.get 57
                                  local.get 2
                                  i32.const 8
                                  i32.add
                                  f64.load
                                  f64.gt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 2
                                  i32.const 104
                                  i32.add
                                  local.get 2
                                  i32.const 104
                                  memory.copy
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.set 3
                                  local.get 2
                                  i32.const 104
                                  i32.sub
                                  local.set 2
                                  br 1 (;@14;)
                                end
                              end
                              local.get 2
                              i32.const 128
                              i32.add
                              local.get 62
                              f64.store
                              local.get 2
                              i32.const 120
                              i32.add
                              local.get 58
                              f64.store
                              local.get 2
                              i32.const 112
                              i32.add
                              local.get 57
                              f64.store
                              local.get 2
                              i32.const 108
                              i32.add
                              local.get 4
                              i32.store
                              local.get 2
                              i32.const 104
                              i32.add
                              local.get 17
                              i32.store
                              local.get 2
                              i32.const 136
                              i32.add
                              local.get 6
                              i32.const 72
                              memory.copy
                              local.get 5
                              local.get 13
                              i32.add
                            end
                          end
                          local.set 13
                        end
                        local.get 7
                        i32.const 16
                        i32.add
                        local.set 7
                        local.get 10
                        i32.const 72
                        i32.add
                        local.set 10
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  end
                  local.get 8
                  i32.const 0
                  i32.const 2056
                  memory.fill
                  local.get 0
                  local.get 7
                  i32.add
                  local.set 6
                  local.get 7
                  local.get 52
                  i32.add
                  local.set 9
                  f64.const 0x0p+0 (;=0;)
                  local.set 60
                  local.get 5
                  local.set 4
                  local.get 69
                  local.set 57
                  loop  ;; label = @8
                    local.get 6
                    local.get 9
                    i32.le_s
                    if  ;; label = @9
                      i32.const 2
                      local.set 3
                      i32.const 16
                      local.set 2
                      loop  ;; label = @10
                        local.get 2
                        i32.const 2056
                        i32.eq
                        if  ;; label = @11
                          local.get 66
                          local.get 57
                          local.get 60
                          f64.add
                          local.tee 57
                          f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                          local.get 57
                          f64.const 0x1.56e1fc2f8f359p-997 (;=1e-300;)
                          f64.gt
                          select
                          call 3
                          local.tee 57
                          local.get 67
                          f64.div
                          local.tee 58
                          f64.add
                          local.set 66
                          local.get 59
                          local.get 58
                          f64.add
                          local.set 59
                          local.get 64
                          local.get 57
                          local.get 57
                          f64.mul
                          local.get 67
                          f64.div
                          f64.add
                          local.set 64
                          local.get 5
                          local.get 48
                          i32.add
                          local.set 5
                          local.get 6
                          local.set 7
                          br 4 (;@7;)
                        end
                        local.get 74
                        local.set 58
                        local.get 2
                        local.get 8
                        i32.add
                        f64.load
                        local.tee 61
                        f64.const 0x1.5fd7fe1796495p-37 (;=1e-11;)
                        f64.gt
                        if  ;; label = @11
                          local.get 61
                          call 3
                          local.set 58
                        end
                        local.get 8
                        i32.const 4128
                        i32.add
                        local.get 2
                        i32.add
                        local.tee 4
                        local.get 58
                        local.get 67
                        f64.div
                        local.get 4
                        f64.load
                        f64.add
                        f64.store
                        local.get 3
                        i32.const 72
                        i32.mul
                        local.get 7
                        local.get 0
                        i32.div_u
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.const 5575360
                        i32.add
                        local.get 58
                        f64.store
                        i32.const 2985712
                        f32.load
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        if  ;; label = @11
                          local.get 8
                          i32.const 2064
                          i32.add
                          local.get 2
                          i32.add
                          local.tee 4
                          local.get 58
                          local.get 58
                          f64.mul
                          local.get 67
                          f64.div
                          local.get 4
                          f64.load
                          f64.add
                          f64.store
                        end
                        local.get 2
                        i32.const 8
                        i32.add
                        local.set 2
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 0 (;@10;)
                      end
                      unreachable
                    else
                      local.get 54
                      local.get 9
                      i32.const 3
                      i32.shl
                      local.tee 3
                      i32.add
                      local.get 57
                      local.get 60
                      f64.add
                      local.tee 58
                      f64.store
                      local.get 3
                      local.get 41
                      i32.add
                      local.get 57
                      f64.store
                      block  ;; label = @10
                        local.get 58
                        f64.const 0x1.c25c268497682p-44 (;=1e-13;)
                        f64.gt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 19189072
                        i32.add
                        local.set 55
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          i32.const 48
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 2
                          local.get 4
                          i32.add
                          i32.load16_u
                          local.tee 20
                          if  ;; label = @12
                            local.get 8
                            local.get 20
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 56
                            local.get 55
                            local.get 15
                            local.get 20
                            i32.mul
                            i32.const 3
                            i32.shl
                            i32.add
                            f64.load
                            local.get 57
                            local.get 58
                            local.get 10
                            local.get 20
                            i32.eq
                            select
                            f64.mul
                            local.get 56
                            f64.load
                            f64.add
                            f64.store
                          end
                          local.get 2
                          i32.const 2
                          i32.add
                          local.set 2
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 3
                      i32.const 19189072
                      i32.add
                      f64.load
                      local.tee 57
                      f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                      local.get 57
                      f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                      f64.gt
                      select
                      local.set 57
                      local.get 10
                      if (result f64)  ;; label = @10
                        local.get 60
                        local.get 3
                        local.get 40
                        i32.add
                        f64.load
                        local.tee 60
                        f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                        local.get 60
                        f64.const 0x1.12e0be826d695p-30 (;=1e-09;)
                        f64.gt
                        select
                        f64.mul
                        local.get 3
                        local.get 39
                        i32.add
                        f64.load
                        f64.add
                      else
                        f64.const 0x0p+0 (;=0;)
                      end
                      local.set 60
                      local.get 58
                      local.get 57
                      f64.mul
                      local.set 57
                      local.get 4
                      i32.const 48
                      i32.add
                      local.set 4
                      local.get 9
                      i32.const 1
                      i32.add
                      local.set 9
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                end
                unreachable
              end
              unreachable
            end
            unreachable
          end
        end
      end
      i32.const 2987808
      local.get 30
      i32.store
      local.get 19
      i32.const 1
      i32.shl
      i32.const 2985744
      i32.add
      i32.const 0
      i32.store16
    end
    local.get 8
    i32.const 39584
    i32.add
    global.set 0
    local.get 19)
  (func (;16;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.const 32
    i32.eq
    if  ;; label = @1
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 42
      i32.store
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=36 align=4
      local.get 0
      i32.const 12
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 28
      i32.add
      i64.const 180388626432
      i64.store align=4
      local.get 0
      i32.const 52
      i32.add
      i32.const 0
      i32.store
      return
    end
    local.get 0
    i32.load offset=52
    local.set 3
    local.get 0
    i32.const 27
    local.get 1
    i32.const 96
    i32.sub
    local.get 1
    i32.const 39
    i32.eq
    select
    local.tee 2
    i32.store offset=52
    local.get 0
    local.get 0
    i32.load offset=48
    local.get 3
    i32.const 28
    i32.mul
    local.get 2
    i32.add
    i32.const 2
    i32.div_s
    i32.const 65792
    i32.add
    i32.load8_u
    local.get 2
    i32.const 2
    i32.shl
    i32.const 4
    i32.and
    i32.shr_u
    i32.const 15
    i32.and
    i32.const 7
    i32.sub
    i32.add
    i32.store offset=48
    local.get 0
    i32.const 24
    i32.add
    local.set 3
    local.get 0
    i32.const 40
    i32.add
    local.set 4
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 2
      i32.const -7
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store8 offset=40
        local.get 0
        local.get 0
        i32.load offset=36
        i32.const 1
        i32.add
        local.tee 3
        i32.store offset=36
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 1
        i32.xor
        i32.const 16777619
        i32.mul
        i32.store
        block  ;; label = @3
          local.get 1
          i32.const 115
          i32.eq
          local.get 3
          i32.const 4
          i32.gt_s
          i32.and
          local.tee 5
          if  ;; label = @4
            i32.const 2
            local.set 2
            local.get 0
            i32.load8_u offset=41
            i32.const 39
            i32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.const 115
            i32.ne
            local.get 1
            i32.const 100
            i32.ne
            i32.and
            local.get 3
            i32.const 6
            i32.lt_s
            i32.or
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=41
            i32.const 101
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=42
            i32.const 105
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=12
            i32.const 121
            i32.xor
            i32.const 16777619
            i32.mul
            i32.store offset=32
            return
          end
          i32.const 0
          local.set 2
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=41
              local.tee 1
              i32.const 115
              i32.sub
              br_table 2 (;@3;) 1 (;@4;) 2 (;@3;) 0 (;@5;)
            end
            local.get 1
            i32.const 105
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 2
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 2
              i32.sub
              local.tee 1
              i32.const 6
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.get 4
                i32.add
                local.tee 1
                i32.load8_u
                local.tee 3
                i32.const 103
                i32.ne
                br_if 1 (;@5;)
                local.get 1
                i32.load8_u offset=1
                i32.const 110
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                i32.const 2
                i32.add
                local.set 3
                i32.const 3
                local.set 1
                i32.const 105
                br 2 (;@4;)
              end
              local.get 1
              i32.const 5
              i32.ne
              br_if 2 (;@3;)
              local.get 2
              local.get 4
              i32.add
              i32.load8_u
              local.set 3
            end
            local.get 3
            i32.const 255
            i32.and
            i32.const 100
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            local.get 4
            i32.add
            i32.const 1
            i32.add
            local.set 3
            i32.const 2
            local.set 1
            i32.const 101
          end
          local.set 4
          local.get 2
          local.get 1
          i32.const 0
          local.get 3
          i32.load8_u
          local.get 4
          i32.eq
          select
          i32.add
          local.set 2
        end
        local.get 0
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store offset=32
      else
        local.get 3
        i32.const 4
        i32.add
        local.get 3
        i32.load
        i32.store
        local.get 0
        local.get 2
        i32.add
        local.tee 5
        i32.const 47
        i32.add
        local.get 5
        i32.const 46
        i32.add
        i32.load8_u
        i32.store8
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        local.get 3
        i32.const 4
        i32.sub
        local.set 3
        br 1 (;@1;)
      end
    end)
  (func (;17;) (type 2) (param f64 f64) (result f64)
    (local f64 f32)
    block  ;; label = @1
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.ge
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 0
      f64.mul
      f64.sub
      local.tee 1
      f64.const 0x1.b7cdfd9d7bdbbp-34 (;=1e-10;)
      f64.le
      br_if 0 (;@1;)
      local.get 1
      f64.sqrt
      i32.const 2985712
      f32.load
      f64.promote_f32
      f64.mul
      local.set 2
      block  ;; label = @2
        i32.const 2985716
        f32.load
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        f64.promote_f32
        local.tee 1
        f64.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.set 2
      end
      i32.const 2985720
      f32.load
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      f32.neg
      f64.promote_f32
      local.get 0
      f64.mul
      local.tee 0
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.set 2
    end
    local.get 2)
  (func (;18;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    call 20
    i32.const 34800
    i32.rem_u
    local.set 3
    local.get 0
    i32.const 3
    i32.add
    call 20
    i32.const 31
    i32.and
    local.set 4
    i32.const 1
    local.set 1
    loop  ;; label = @1
      local.get 1
      i32.const 3
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        call 20
        local.get 1
        i32.const 1
        i32.eq
        i32.or
        local.set 2
        loop  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.ctz
            local.get 3
            i32.add
            i32.const 2987888
            i32.add
            i32.load8_u
            i32.xor
            local.set 4
            local.get 2
            i32.const 1
            i32.sub
            local.get 2
            i32.and
            local.set 2
            br 1 (;@3;)
          else
            local.get 3
            i32.const 32
            i32.add
            local.set 3
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 3 (;@1;)
          end
          unreachable
        end
        unreachable
      end
    end
    local.get 4
    i32.eqz)
  (func (;19;) (type 11) (param i32 i32) (result f64)
    (local f64)
    local.get 0
    f64.load
    local.get 0
    f64.load offset=8
    f64.add
    local.get 1
    f64.load
    local.get 1
    f64.load offset=8
    f64.add
    f64.mul
    local.get 0
    f64.load offset=16
    local.get 0
    f64.load offset=24
    f64.add
    local.get 1
    f64.load offset=16
    local.get 1
    f64.load offset=24
    f64.add
    f64.mul
    f64.add
    local.tee 2
    local.get 2
    f64.add
    local.get 0
    f64.load offset=32
    local.get 0
    f64.load offset=40
    f64.add
    local.get 0
    f64.load offset=48
    f64.sub
    local.get 0
    f64.load offset=56
    f64.sub
    local.get 1
    f64.load offset=32
    local.get 1
    f64.load offset=40
    f64.add
    local.get 1
    f64.load offset=48
    f64.sub
    local.get 1
    f64.load offset=56
    f64.sub
    f64.mul
    f64.add)
  (func (;20;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor
    i32.const 2146121005
    i32.mul
    local.tee 0
    i32.const 15
    i32.shr_u
    local.get 0
    i32.xor
    i32.const -2073254261
    i32.mul
    local.tee 0
    i32.const 16
    i32.shr_u
    local.get 0
    i32.xor)
  (func (;21;) (type 0) (param i32) (result i32)
    i32.const 13120848
    i32.const 14431568
    local.get 0
    i32.const 1
    i32.eq
    select
    i32.const 5856016
    local.get 0
    select)
  (func (;22;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128 v128 f64 f64 f64)
    global.get 0
    i32.const 4096
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 1024
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          i32.const 1024
          i32.eq
          br_if 1 (;@2;)
          f64.const 0x0p+0 (;=0;)
          local.set 27
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 64
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const -64
              i32.sub
              local.set 5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 26
              f64.const 0x1p+0 (;=1;)
              f64.add
              local.set 26
              br 2 (;@3;)
            else
              local.get 1
              local.get 5
              i32.add
              local.tee 2
              i32.const 16004432
              i32.add
              f64.const 0x1.388p+13 (;=10000;)
              local.get 27
              f64.const -0x1p-4 (;=-0.0625;)
              f64.mul
              call 0
              local.get 26
              f64.mul
              local.tee 28
              call 1
              f32.demote_f64
              f32.store
              local.get 2
              i32.const 16069968
              i32.add
              local.get 28
              call 2
              f32.demote_f64
              f32.store
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 27
              f64.const 0x1p+0 (;=1;)
              f64.add
              local.set 27
              br 1 (;@4;)
            end
            unreachable
          end
          unreachable
        end
        unreachable
      end
      local.get 0
      i32.const 384
      i32.mul
      local.set 16
      local.get 0
      i32.const 7
      i32.shl
      local.set 17
      local.get 0
      i32.const 9
      i32.shl
      i32.const 17711952
      i32.add
      local.set 18
      i32.const 5856016
      local.get 0
      i32.const 320
      i32.const 128
      i32.const 13120848
      i32.const 16135504
      call 23
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.const 16135504
        i32.const 16659792
        i32.const 0
        call 24
        local.set 1
        local.get 11
        i32.const 8
        i32.eq
        if  ;; label = @3
          i32.const 1
          local.get 0
          local.get 0
          i32.const 1
          i32.le_s
          select
          local.set 4
          i32.const 14432656
          local.set 2
          i32.const 14432596
          local.set 5
          local.get 1
          local.get 0
          i32.const 128
          i32.const 272
          i32.const 16659792
          i32.const 14431568
          call 23
          i32.const 1
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.ne
            if  ;; label = @5
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 1
                i32.const 1028
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.const 1028
                  i32.add
                  local.set 5
                  local.get 2
                  i32.const 1088
                  i32.add
                  local.set 2
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 3 (;@4;)
                else
                  local.get 1
                  local.get 5
                  i32.add
                  local.get 1
                  local.get 2
                  i32.add
                  f32.load
                  f32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
          end
          i32.const 5856016
          i32.sub
          i32.const 2
          i32.shr_s
          local.set 1
          br 2 (;@1;)
        end
        i32.const 0
        local.set 4
        i32.const 14431568
        local.set 7
        local.get 1
        local.get 0
        i32.const 128
        i32.const 384
        i32.const 16659792
        i32.const 14431568
        call 23
        local.set 19
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 0
          local.get 9
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 12
            i32.const 14432080
            local.set 8
            i32.const 14431568
            local.set 13
            i32.const 16659792
            local.set 14
            i32.const 14432592
            local.set 15
            loop  ;; label = @5
              local.get 12
              i32.const 127
              i32.le_u
              if  ;; label = @6
                i32.const 0
                local.set 7
                local.get 14
                local.set 4
                local.get 13
                local.set 9
                loop  ;; label = @7
                  local.get 0
                  local.get 7
                  i32.eq
                  if  ;; label = @8
                    local.get 15
                    i32.const 128
                    i32.add
                    local.set 15
                    local.get 14
                    i32.const 128
                    i32.add
                    local.set 14
                    local.get 13
                    i32.const 128
                    i32.add
                    local.set 13
                    local.get 8
                    i32.const 128
                    i32.add
                    local.set 8
                    local.get 12
                    i32.const 32
                    i32.add
                    local.set 12
                    br 3 (;@5;)
                  end
                  i32.const 0
                  local.set 3
                  f32.const -0x1.93e594p+99 (;=-1e+30;)
                  local.set 20
                  local.get 8
                  local.set 6
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      local.get 3
                      i32.eq
                      if  ;; label = @10
                        f32.const 0x0p+0 (;=0;)
                        local.set 21
                        local.get 10
                        local.set 1
                        local.get 0
                        local.set 2
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 5
                      local.get 9
                      local.set 1
                      local.get 6
                      local.set 2
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      local.tee 24
                      local.set 25
                      loop  ;; label = @10
                        local.get 5
                        i32.const 32
                        i32.ge_u
                        if  ;; label = @11
                          local.get 10
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 24
                          local.get 25
                          f32x4.add
                          local.tee 24
                          f32x4.extract_lane 3
                          local.get 24
                          f32x4.extract_lane 2
                          local.get 24
                          f32x4.extract_lane 0
                          local.get 24
                          f32x4.extract_lane 1
                          f32.add
                          f32.add
                          f32.add
                          f32.const 0x1.6a09e6p-3 (;=0.176777;)
                          f32.mul
                          local.tee 21
                          f32.store
                          local.get 21
                          local.get 20
                          local.get 20
                          local.get 21
                          f32.lt
                          select
                          local.set 20
                          local.get 6
                          i32.const 1536
                          i32.add
                          local.set 6
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          br 3 (;@8;)
                        else
                          local.get 25
                          local.get 1
                          i32.const 16
                          i32.add
                          v128.load
                          local.get 2
                          i32.const 16
                          i32.add
                          v128.load
                          f32x4.mul
                          f32x4.add
                          local.set 25
                          local.get 5
                          i32.const 8
                          i32.add
                          local.set 5
                          local.get 24
                          local.get 1
                          v128.load
                          local.get 2
                          v128.load
                          f32x4.mul
                          f32x4.add
                          local.set 24
                          local.get 1
                          i32.const 32
                          i32.add
                          local.set 1
                          local.get 2
                          i32.const 32
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        unreachable
                      end
                      unreachable
                    end
                  end
                  loop  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      f32.load
                      local.get 20
                      f32.sub
                      f64.promote_f32
                      call 4
                      f32.demote_f64
                      local.tee 22
                      f32.store
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.set 2
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      local.get 21
                      local.get 22
                      f32.add
                      local.set 21
                      br 1 (;@8;)
                    end
                  end
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 1
                    i32.const 128
                    i32.eq
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      local.get 15
                      local.set 3
                      loop  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.eq
                        if  ;; label = @11
                          local.get 4
                          i32.const 512
                          i32.add
                          local.set 4
                          local.get 9
                          i32.const 1536
                          i32.add
                          local.set 9
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                          br 4 (;@7;)
                        end
                        local.get 10
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.add
                        f32.load
                        local.get 21
                        f32.div
                        f32x4.splat
                        local.set 24
                        i32.const 0
                        local.set 1
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          i32.const 32
                          i32.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.const 1536
                            i32.add
                            local.set 3
                            local.get 6
                            i32.const 1
                            i32.add
                            local.set 6
                            br 2 (;@10;)
                          else
                            local.get 1
                            local.get 4
                            i32.add
                            local.tee 5
                            local.get 5
                            v128.load
                            local.get 24
                            local.get 1
                            local.get 3
                            i32.add
                            v128.load
                            f32x4.mul
                            f32x4.add
                            v128.store
                            local.get 1
                            i32.const 16
                            i32.add
                            local.set 1
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                            br 1 (;@11;)
                          end
                          unreachable
                        end
                        unreachable
                      end
                      unreachable
                    else
                      local.get 1
                      local.get 4
                      i32.add
                      i32.const 0
                      i32.store
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                end
                unreachable
              end
            end
            local.get 19
            local.get 0
            i32.const 128
            i32.const 128
            i32.const 16659792
            i32.const 17184080
            call 23
            local.get 0
            call 25
            i32.const 0
            local.set 1
            local.get 0
            i32.const 16135504
            i32.const 16659792
            i32.const 0
            call 24
            local.get 0
            i32.const 128
            i32.const 256
            i32.const 16659792
            i32.const 14431568
            call 23
            local.set 6
            loop  ;; label = @5
              local.get 1
              i32.const 3584
              i32.eq
              if  ;; label = @6
                i32.const 0
                local.set 4
                i32.const 17711952
                local.set 5
                i32.const 14431568
                local.set 3
                loop  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 7
                    i32.const 17708368
                    local.set 8
                    loop  ;; label = @9
                      local.get 0
                      local.get 7
                      i32.ne
                      if  ;; label = @10
                        local.get 7
                        i32.const 7
                        i32.shl
                        local.set 9
                        i32.const 0
                        local.set 3
                        local.get 8
                        local.set 4
                        local.get 6
                        local.set 5
                        loop  ;; label = @11
                          local.get 3
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 8
                            i32.const 512
                            i32.add
                            local.set 8
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 3 (;@9;)
                          end
                          local.get 6
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const 7680
                          i32.add
                          f32.load
                          local.set 20
                          i32.const 0
                          local.set 1
                          local.get 4
                          local.set 2
                          loop  ;; label = @12
                            local.get 1
                            i32.const 60
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              local.get 9
                              i32.or
                              i32.const 2
                              i32.shl
                              i32.const 16659792
                              i32.add
                              local.get 20
                              f32.store
                              local.get 4
                              i32.const 4
                              i32.add
                              local.set 4
                              local.get 5
                              i32.const 60
                              i32.add
                              local.set 5
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 2 (;@11;)
                            else
                              local.get 1
                              local.get 5
                              i32.add
                              f32.load
                              local.get 2
                              f32.load
                              f32.mul
                              local.get 20
                              f32.add
                              local.set 20
                              local.get 2
                              i32.const 512
                              i32.add
                              local.set 2
                              local.get 1
                              i32.const 4
                              i32.add
                              local.set 1
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          unreachable
                        end
                        unreachable
                      end
                    end
                    i32.const 0
                    local.set 1
                    local.get 6
                    i32.const -8192
                    i32.sub
                    local.get 0
                    i32.const 16659792
                    i32.const 17184080
                    i32.const 1
                    call 24
                    local.get 0
                    i32.const 128
                    i32.const 128
                    i32.const 17184080
                    i32.const 16659792
                    call 23
                    local.set 4
                    local.get 17
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 1
                        i32.const 16135504
                        i32.add
                        local.tee 3
                        local.get 1
                        i32.const 16659792
                        i32.add
                        f32.load
                        local.get 3
                        f32.load
                        f32.add
                        f32.store
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 2
                        br 1 (;@9;)
                      else
                        i32.const 14431568
                        local.set 1
                        local.get 4
                        local.get 0
                        i32.const 16135504
                        i32.const 16659792
                        i32.const 0
                        call 24
                        local.get 0
                        i32.const 128
                        i32.const 384
                        i32.const 16659792
                        i32.const 14431568
                        call 23
                        local.set 4
                        local.get 16
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          if  ;; label = @12
                            local.get 1
                            f32.load
                            f32.neg
                            f64.promote_f32
                            call 4
                            local.set 26
                            local.get 1
                            local.get 1
                            f32.load
                            local.get 26
                            f32.demote_f64
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            f32.div
                            f32.store
                            local.get 1
                            i32.const 4
                            i32.add
                            local.set 1
                            local.get 2
                            i32.const 1
                            i32.sub
                            local.set 2
                            br 1 (;@11;)
                          else
                            local.get 4
                            local.get 0
                            i32.const 384
                            i32.const 128
                            i32.const 14431568
                            i32.const 17184080
                            call 23
                            local.set 1
                            local.get 0
                            call 25
                            local.get 11
                            i32.const 1
                            i32.add
                            local.set 11
                            br 10 (;@2;)
                          end
                          unreachable
                        end
                        unreachable
                      end
                      unreachable
                    end
                    unreachable
                  end
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 1
                    i32.const 512
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      i32.const 1024
                      i32.add
                      local.set 3
                      local.get 5
                      i32.const 512
                      i32.add
                      local.set 5
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br 2 (;@7;)
                    else
                      local.get 1
                      local.get 5
                      i32.add
                      local.get 1
                      local.get 3
                      i32.add
                      local.tee 2
                      f32.load
                      local.get 2
                      i32.const 512
                      i32.add
                      f32.load
                      f32.neg
                      f64.promote_f32
                      call 4
                      f32.demote_f64
                      f32.const 0x1p+0 (;=1;)
                      f32.add
                      f32.div
                      f32.store
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  unreachable
                end
                unreachable
              else
                local.get 1
                local.get 18
                i32.add
                i32.const 0
                i32.store
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          else
            i32.const 0
            local.set 6
            local.get 7
            local.set 3
            loop  ;; label = @5
              local.get 6
              i32.const 255
              i32.le_u
              if  ;; label = @6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  i32.const 64
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 128
                    i32.add
                    local.set 3
                    local.get 6
                    i32.const 32
                    i32.add
                    local.set 6
                    br 3 (;@5;)
                  else
                    local.get 1
                    local.get 3
                    i32.add
                    local.tee 2
                    i32.const -64
                    i32.sub
                    local.tee 8
                    local.get 8
                    f32.load
                    local.tee 20
                    local.get 1
                    local.get 4
                    i32.add
                    local.tee 8
                    i32.const 16004432
                    i32.add
                    f32.load
                    local.tee 21
                    f32.mul
                    local.get 2
                    f32.load
                    local.tee 22
                    local.get 8
                    i32.const 16069968
                    i32.add
                    f32.load
                    local.tee 23
                    f32.mul
                    f32.add
                    f32.store
                    local.get 2
                    local.get 22
                    local.get 21
                    f32.mul
                    local.get 23
                    local.get 20
                    f32.mul
                    f32.sub
                    f32.store
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              end
            end
            local.get 7
            i32.const 1536
            i32.add
            local.set 7
            local.get 4
            i32.const -64
            i32.sub
            local.set 4
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      unreachable
    end
    local.get 10
    i32.const 4096
    i32.add
    global.set 0
    local.get 1)
  (func (;23;) (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        local.get 5
        call 13
        local.get 1
        i32.const 0
        local.get 1
        i32.const 0
        i32.gt_s
        select
        local.set 8
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 9
        local.get 3
        i32.const 2
        i32.shl
        local.set 10
        local.get 0
        local.get 2
        local.get 3
        i32.mul
        i32.const 2
        i32.shl
        i32.add
        local.set 11
        loop  ;; label = @3
          local.get 6
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          local.get 11
          local.set 7
          local.get 5
          local.set 1
          local.get 9
          local.set 4
          loop  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 1
              local.get 7
              f32.load
              local.get 1
              f32.load
              f32.add
              f32.store
              local.get 7
              i32.const 4
              i32.add
              local.set 7
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.sub
              local.set 4
              br 1 (;@4;)
            else
              local.get 5
              local.get 10
              i32.add
              local.set 5
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 2 (;@3;)
            end
            unreachable
          end
          unreachable
        end
        unreachable
      end
      local.get 0
      local.get 2
      local.get 3
      call 8
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    local.get 3
    i32.mul
    i32.const 2
    i32.shl
    i32.add)
  (func (;24;) (type 13) (param i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32)
    local.get 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.set 9
    loop  ;; label = @1
      local.get 8
      local.get 9
      i32.ne
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 512
          i32.eq
          if  ;; label = @4
            local.get 5
            f32.const 0x1p-7 (;=0.0078125;)
            f32.mul
            local.set 7
            f32.const 0x0p+0 (;=0;)
            local.set 5
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 1
              i32.const 512
              i32.eq
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 5
                f32.const 0x1p-7 (;=0.0078125;)
                f32.mul
                f32.const 0x1.4f8b58p-17 (;=1e-05;)
                f32.add
                f32.sqrt
                f32.div
                local.set 6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  i32.const 512
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 512
                    i32.add
                    local.set 3
                    local.get 2
                    i32.const 512
                    i32.add
                    local.set 2
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 8
                    br 7 (;@1;)
                  else
                    local.get 6
                    local.get 1
                    local.get 2
                    i32.add
                    f32.load
                    local.get 7
                    f32.sub
                    f32.mul
                    local.get 0
                    local.get 1
                    i32.add
                    local.tee 10
                    f32.load
                    f32.mul
                    local.get 10
                    i32.const 512
                    i32.add
                    f32.load
                    f32.add
                    local.set 5
                    local.get 1
                    local.get 3
                    i32.add
                    local.get 4
                    if (result f32)  ;; label = @9
                      local.get 5
                      local.get 5
                      f32.neg
                      f64.promote_f32
                      call 4
                      f32.demote_f64
                      f32.const 0x1p+0 (;=1;)
                      f32.add
                      f32.div
                    else
                      local.get 5
                    end
                    f32.store
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              else
                local.get 1
                local.get 2
                i32.add
                f32.load
                local.get 7
                f32.sub
                local.tee 6
                local.get 6
                f32.mul
                local.get 5
                f32.add
                local.set 5
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          else
            local.get 5
            local.get 1
            local.get 2
            i32.add
            f32.load
            f32.add
            local.set 5
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
    end
    local.get 0
    i32.const 1024
    i32.add)
  (func (;25;) (type 4) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 7
    i32.shl
    local.set 1
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.const 16135504
        i32.add
        local.tee 2
        local.get 0
        i32.const 17184080
        i32.add
        f32.load
        local.get 2
        f32.load
        f32.add
        f32.store
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
    end)
  (memory (;0;) 293)
  (global (;0;) (mut i32) (i32.const 65536))
  (export "memory" (memory 0))
  (export "filter_bytes" (func 5))
  (export "memory_at" (func 6))
  (export "initialize" (func 7))
  (export "debug_step" (func 9))
  (export "decode" (func 15))
  (export "audio_at" (func 21))
  (export "listen" (func 22))
  (data (;0;) (i32.const 65536) "\f3\fe\0e\ef\e8\00\f5\00\01\f8\06\fe\00\f8\f5\fb\09\f5\fb\fe\f1\f1\fc\f2\f2\03\05\fa\f4\02\f4\fa\ff\fb\fc\f8\07\01\fc\07\fc\0a\fd\0c\ff\11\02\02\0b\18\11\02\06\19\00\0c\0d\01\01\01\08\05\07\08*\02\03\03\0f\04\0b\0b\0b\05\05\05\05\0d\057\05\0b\06\06\06\07\07\1b\08\09\09\09\09\09\0a\0a\14\0a\14\0b\14\0b\16\0c\1e\0d\1f\0d\0d\17\0d\0d\0d\0e\0e\0e\0f\0f\0f\0f\0f\0f\10\10\10\10!\10;\11\11\11\11\12\12\12\12\12\12\12\12\13\13\13\13\13\13\13\13\13\14\14\14\14\14\14\14\14\14\15\15\15\15\15\15\15\15\16\16\16\16\16\16\17,\17\17\17\17\17\17\17\17\17\17\17\18\18\18\18\18\18\18\18\18\18\18\19\19\19\19\19\19\19\19\1a\1a\1a\1a\1a\1a\1a\1a\1a\1b\1b\1b\1b\1b\1b\1b\1b\1b\1b\1c\1c\1c\1c\06\ed\f2\f3\f0\f9\f5\ff\e9\fa\fc\f4\f9\f9\f8\fd\fd\fc\f3\f7\02\03\fd\05\1b$q\1c\975\a5f\a5wd\98r8\a6YVw\b7\8biZ\9e\a8\8b\a9w\c9\da\a6\88\b8\89v\a8xwvwhw\9d\97w\c7g{g\97w\a8Gxw\88yxwww\a6\a8g\87XxH\b7x\88\9a\86\a7h\a6\d6\93\a5\b9x\9c\bby\8c\b8\98\99\b8ew\97vWww\a7w\b7\86\97\87w\83x\97g\85\87\98\a8x\98G\87wx\a4w\97\88\88w\88\96xI\a3\97\b7w\84\aa\c8\9aww\8ch\89\bb\9a\86xExwWwwwwww\87\87www\a3xww\c7gx\88w\87\88Wgw\96x\a8\87\a9\87\a7\97v\97\c6\aa\c7w\8a\89\b7whw\95\89x\97\99w\87W\97\97\99GW\86w\b9x\89\8a\aa\97H\bcw\ba\87\97\a8\9b\89x\8cx\8a\97x\95xwwkw\88\97tj\89gw\87wwwwwwwwww\97www\d7K\ab\a6\b7\97\8a\a8y\b3\99i\97\a8\c6w\98w\8bw\a9\a6h\97zxwW\96\87h\86\98wh\8axk\9bW\97w\86\9b\97\a7ww\cb\8az\9az\87wg\88wwx\87wx\97w\89gxwg\a5x\98www\88\a8xxww\a7g\8ag\a7w\87wvwx7xwww\c7\88w\88\96\97\8c\9ax\aawww\97\98wgwwww\97xw\87w\87xxw{wwwuwwZurww\00\00\00\00\00\00\00\00\f2\e8\b0\c4\ee%\e2\fd\03\f7\f0\f8\fe\dc\0f+\19\17\97\c3\0e#\05\f6\11\f4\e8\e5\00\e6\1d\e7\fe\0c\fc\bc7\0f\f2 \08\eb\09\fd\00\0f\ec\e4\19\04\ce\be\e2\0a\e4\e5\00\f2\f4\e7\fc\12\fa\0e\13\0e\f0 \9f\03\de\fa\0d\e5\e8\e8\f8\02\01 \f5\0c\081\c8C\e60\f8\05\f9'\f2\18\f4\19\17\0e\fcE\c4<\ea\0c\05\f6\fd\15\fa\fd\f5#\10\18\bb\ed\ff\fa\fd\ea\fd\f9\f7\05\04\ea\ff\fa\f2\f0&\fd\08\10\f6\19\06\fc\04\fe\05\0b\01\14\11\13\e5\03\d5\0e\02\f1\fb\0d\fb\01\15\ee\1b\12\08\fa\d6\f0\00\0d\f8\09\05\00\01\fb\fe\02\11\0f\fc\14\f4\17\dd\0b\05\eb\f7\d8\03\02\fd\f3\fa\f5\e6\f3\01\ec\00\15\ff\19\15\12\08\f7\fd\01\04\fa\f1\f1\0f\f1\ff\16\fe\1f\ff\03\fe\fb\08\02\fd\15\f5\fd\05\e1\13\fe\f2\fb\00\f0\ff\f6\06\f2\fd\01\01\f0\0a\0e\ec\0d\ff#\0c\fd\01\00\f8\ff\0b\08\f1\fb\03\f8\06\04\f8\06\0b\fc\06\00\f5\ff\04\fb\0d\ff\f4\f7\fa\fe\f8\f6\fb\fa\fb\05\0b\ff\fa\06\f1\ff\fc\fc\03\08\00\14\04\fe\05\04\03\0a\0f\0a\fb\0b\0c\0d\f2\01\f8\fd\fe\00\fb\02\0b\fe\f1\02\ef\f2\fe\ff\07\fe\05\0a\fb\fd\05\09\02\05\0d\fb\f3\f4\07\f5\06\00\09\0c\04\fb\04\03\00\06\04\fa\fc\f9\01\f5\0a\03\f9\01\06\0b\07\fa\f6\04\fe\fa\03\ff\fe\ff\00\fe\ff\03\fd\01\01\fd\02\fe\fe\fc\00\ff\07\01\04\f8\03\fc\f7\03\ff\ff\04\04\ff\ff\fc\04\09\0e\06\f6\fd\fd\fb\05\ff\ff\fb\05\04\fb\ff\f9\14\0a\f9\f8\fe\0d\08\03\01\f9\01\fb\0b\04\ff\03\19\11\0c\f1\09\00\ef\ff\05\03\f9\0e\06\05\f7\fa\f9\0b\0b\fa \fb\0d\f7\ed\f3\fd\0e\f7\f8\fb\04\12\15\f8\e3\f6\16\15\00\f4\0c\0f\0e\16\12\07\ec\1a#\04\e1\03\1b\06\fb\f5\fc\ff\f1\09\0e\fc\0b\1c\0c\f2\f3\f2\1b\ea\064$\f9\04\01\0e\ff\12\22\17\f0\e4\eb!\09\fb\f9#\00\fb\07\13\16\03\0e\05\0f%\fc\e8\e3\07\05\1a\03\1d\e5\f3\ec\e7\05-\e8\d3\11\02\11\0d\ea\ea\e6\e9\0e\fe\08\fe\0d\0a%\eb\04\dd\e6\e6-\e2\16\f0\e2\de\124\e8\e8\10\09\04\9b\22\fd\0a\025X\b1\81\00\05\01\00\80)\15\00\909\15\00\b0\8e\15\00\b0\8e-\00\10\8f-"))
