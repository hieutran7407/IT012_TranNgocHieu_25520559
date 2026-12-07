# IT012 - Lab 05 - TN1 (Buoc 1.2)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: thu tuc tier xac dinh bac gia dien theo Bang 2

.data

prompt: .asciiz "Nhap dien nang (kWh): "

msg:    .asciiz "Bac: "

.text

.globl main

main:

  li   $v0, 4

  la   $a0, prompt

  syscall

  li   $v0, 5           # doc kWh, ket qua o $v0

  syscall

  add $a0, $v0, $zero     # tham số = kWh
  jal tier
  add $t0, $v0, $zero     # cất bậc trước khi syscall ghi đè $v0
  li  $v0, 4
  la  $a0, msg
  syscall
  li  $v0, 1
  add $a0, $t0, $zero
  syscall

  li   $v0, 10

  syscall

# tier: xac dinh bac gia dien
# Tham so : $a0 = dien nang trong thang (kWh)
# Tra ve  : $v0 = bac gia (1: 0-100, 2: 101-150, 3: 151-200, 4: >=201)
# Thanh ghi su dung: $a0 (doc), $t0 (tam), $v0 (ket qua), $ra (jr)
# La thu tuc la, khong dung ngan xep

tier:

  li   $v0, 1
  slti $t0, $a0, 101      # kWh <= 100 ?
  bne  $t0, $zero, tier_end
  li   $v0, 2
  slti $t0, $a0, 151      # kWh <= 150 ?
  bne  $t0, $zero, tier_end
  li   $v0, 3
  slti $t0, $a0, 201      # kWh <= 200 ?
  bne  $t0, $zero, tier_end
  li   $v0, 4
tier_end:

  jr   $ra

