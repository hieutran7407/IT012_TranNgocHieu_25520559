# IT012 - Lab 05 - TN3 (Buoc 3.1)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: thu tuc long nhau, report cat $ra truoc khi goi usage

.data

m1: .asciiz "Dien nang: "

nl: .asciiz "\n"

.text

.globl main

main:

  li   $a0, 1000

  li   $a1, 1095

  jal  report

  li   $v0, 10

  syscall

# report: in dien nang cua mot thang
# Tham so : $a0 = chi so dau, $a1 = chi so cuoi
# Tra ve  : khong co
# Thanh ghi su dung: $a0, $a1, $v0, $t0, $ra (cat), $sp
# Khung ngan xep: 4 byte  [0($sp)] = $ra
# La thu tuc khong la (goi usage) nen phai cat $ra

report:
    addi $sp, $sp, -4
    sw   $ra, 0($sp)
    jal  usage
    add  $t0, $v0, $zero
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra
    
# report: in dien nang cua mot thang

#report:

 # jal  usage            # $v0 = dien nang

  #add  $t0, $v0, $zero

  #li   $v0, 4

  #la   $a0, m1

  #syscall

  #li   $v0, 1

  #add  $a0, $t0, $zero

  #syscall

  #li   $v0, 4

  #la   $a0, nl

  #syscall

  #jr   $ra
  
  
# usage: tinh dien nang cua mot thang
# Tham so : $a0 = chi so dau, $a1 = chi so cuoi
# Tra ve  : $v0 = $a1 - $a0
# Thanh ghi su dung: $a0, $a1 (doc), $v0 (ghi), $ra (jr)
# La thu tuc la

usage:

  sub  $v0, $a1, $a0

  jr   $ra

