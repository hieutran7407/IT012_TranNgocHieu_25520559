# IT012 - Lab 05 - TN2 (Buoc 2.2)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: thu tuc triple bao toan $s0 bang ngan xep

.data

msg: .asciiz "Tong ca nam: "

nl:  .asciiz "\n"

.text

.globl main

main:

  li   $s0, 1995        # tong dien nang ca nam

  li   $a0, 95          # dien nang thang 1

  jal  triple

  add  $a0, $v0, $zero  # in 3 lan dien nang thang 1

  li   $v0, 1

  syscall

  li   $v0, 4

  la   $a0, nl

  syscall

  la   $a0, msg

  syscall

  li   $v0, 1

  add  $a0, $s0, $zero  # in tong ca nam

  syscall

  li   $v0, 10

  syscall

# triple: tinh 3x
# Tham so : $a0 = x
# Tra ve  : $v0 = 3x
# Thanh ghi su dung: $a0 (doc), $s0 (ghi, da cat/khoi phuc), $v0, $sp, $ra
# Khung ngan xep: 4 byte  [0($sp)] = $s0 cua thu tuc goi

triple:
    addi $sp, $sp, -4
    sw   $s0, 0($sp)        # cất $s0 cũ (1995)
    add  $s0, $a0, $a0
    add  $v0, $s0, $a0
    lw   $s0, 0($sp)        # khôi phục
    addi $sp, $sp, 4
    jr   $ra






#triple: (old)

#  add  $s0, $a0, $a0    # $s0 = 2x

#  add  $v0, $s0, $a0    # $v0 = 3x

#  jr   $ra

