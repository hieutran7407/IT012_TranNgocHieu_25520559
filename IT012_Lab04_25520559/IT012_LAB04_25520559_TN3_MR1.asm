#Ho va Ten: Tran Ngoc Hieu - MSSV: 25520559
#Muc dich: Tinh tich a x b chi bang add, re nhanh va vong lap, dem so lan lap (Cau MR.1).
.data
pa:   .asciiz "Nhap a (dien nang kWh, >= 0): "
pb:   .asciiz "Nhap b (don gia): "
res:  .asciiz "Tich a x b = "
itr:  .asciiz "So lan lap: "
nl:   .asciiz "\n"

.text
.globl main
main:
  # doc a
  li   $v0, 4
  la   $a0, pa
  syscall
  li   $v0, 5
  syscall
  add  $s0, $v0, $zero     # $s0 = a

  # doc b
  li   $v0, 4
  la   $a0, pb
  syscall
  li   $v0, 5
  syscall
  add  $s1, $v0, $zero     # $s1 = b

  add  $s2, $zero, $zero   # $s2 = tich = 0
  add  $s3, $zero, $zero   # $s3 = so lan lap = 0
  add  $t0, $s0, $zero     # $t0 = bien dem, bat dau bang a

Loop:
  beq  $t0, $zero, Done    # het a lan thi thoat
  add  $s2, $s2, $s1       # tich = tich + b
  addi $t0, $t0, -1        # giam bien dem
  addi $s3, $s3, 1         # tang so lan lap
  j    Loop

Done:
  # in ket qua
  li   $v0, 4
  la   $a0, res
  syscall
  li   $v0, 1
  add  $a0, $s2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  # in so lan lap
  li   $v0, 4
  la   $a0, itr
  syscall
  li   $v0, 1
  add  $a0, $s3, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall