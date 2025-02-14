; RUN: llc -mtriple=riscv32 -mattr=+v -verify-machineinstrs < %s | FileCheck %s --check-prefixes=CHECK
; RUN: llc -mtriple=riscv64 -mattr=+v -verify-machineinstrs < %s | FileCheck %s --check-prefixes=CHECK

define <vscale x 1 x i8> @vdivu_vi_nxv1i8_0(<vscale x 1 x i8> %va) minsize {
; CHECK-LABEL: vdivu_vi_nxv1i8_0:
; CHECK:       # %bb.0:
; CHECK-NEXT:    li a0, 33
; CHECK-NEXT:    vsetvli a1, zero, e8, mf8, ta, ma
; CHECK-NEXT:    vmulhu.vx v8, v8, a0
; CHECK-NEXT:    vsrl.vi v8, v8, 5
; CHECK-NEXT:    ret
  %vc = udiv <vscale x 1 x i8> %va, splat (i8 -7)
  ret <vscale x 1 x i8> %vc
}

define <vscale x 1 x i8> @vdiv_vi_nxv1i8_0(<vscale x 1 x i8> %va) minsize {
; CHECK-LABEL: vdiv_vi_nxv1i8_0:
; CHECK:       # %bb.0:
; CHECK-NEXT:    li a0, 109
; CHECK-NEXT:    vsetvli a1, zero, e8, mf8, ta, ma
; CHECK-NEXT:    vmulh.vx v9, v8, a0
; CHECK-NEXT:    vsub.vv v8, v9, v8
; CHECK-NEXT:    vsra.vi v8, v8, 2
; CHECK-NEXT:    vsrl.vi v9, v8, 7
; CHECK-NEXT:    vadd.vv v8, v8, v9
; CHECK-NEXT:    ret
  %vc = sdiv <vscale x 1 x i8> %va, splat (i8 -7)
  ret <vscale x 1 x i8> %vc
}

define <vscale x 1 x i8> @vremu_vi_nxv1i8_0(<vscale x 1 x i8> %va) minsize {
; CHECK-LABEL: vremu_vi_nxv1i8_0:
; CHECK:       # %bb.0:
; CHECK-NEXT:    li a0, 33
; CHECK-NEXT:    vsetvli a1, zero, e8, mf8, ta, ma
; CHECK-NEXT:    vmulhu.vx v9, v8, a0
; CHECK-NEXT:    vsrl.vi v9, v9, 5
; CHECK-NEXT:    li a0, -7
; CHECK-NEXT:    vnmsac.vx v8, a0, v9
; CHECK-NEXT:    ret
  %vc = urem <vscale x 1 x i8> %va, splat (i8 -7)
  ret <vscale x 1 x i8> %vc
}

define <vscale x 1 x i8> @vrem_vi_nxv1i8_0(<vscale x 1 x i8> %va) minsize {
; CHECK-LABEL: vrem_vi_nxv1i8_0:
; CHECK:       # %bb.0:
; CHECK-NEXT:    li a0, 109
; CHECK-NEXT:    vsetvli a1, zero, e8, mf8, ta, ma
; CHECK-NEXT:    vmulh.vx v9, v8, a0
; CHECK-NEXT:    vsub.vv v9, v9, v8
; CHECK-NEXT:    vsra.vi v9, v9, 2
; CHECK-NEXT:    vsrl.vi v10, v9, 7
; CHECK-NEXT:    vadd.vv v9, v9, v10
; CHECK-NEXT:    li a0, -7
; CHECK-NEXT:    vnmsac.vx v8, a0, v9
; CHECK-NEXT:    ret
  %vc = srem <vscale x 1 x i8> %va, splat (i8 -7)
  ret <vscale x 1 x i8> %vc
}
