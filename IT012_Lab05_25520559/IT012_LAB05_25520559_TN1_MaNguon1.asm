# IT012 - Lab 05 - TN1 (Buoc 1.1)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: goi thu tuc usage hai lan, quan sat $ra va pc

.data

nl: .asciiz "\n"

.text

.globl main

main:

  li   $a0, 1000        # chi so dau thang 1

  li   $a1, 1095        # chi so cuoi thang 1

  jal  usage

  add  $a0, $v0, $zero

  li   $v0, 1

  syscall

  li   $v0, 4

  la   $a0, nl

  syscall

  li   $a0, 1095        # chi so dau thang 2

  li   $a1, 1205        # chi so cuoi thang 2

  jal  usage

  add  $a0, $v0, $zero

  li   $v0, 1

  syscall

  li   $v0, 10

  syscall

# usage: tinh dien nang tieu thu cua mot thang
# Tham so : $a0 = chi so dau, $a1 = chi so cuoi
# Tra ve  : $v0 = dien nang (kWh) = $a1 - $a0
# Thanh ghi su dung: $a0, $a1 (doc), $v0 (ghi), $ra (jr)
# La thu tuc la, khong dung ngan xep

usage:

  sub  $v0, $a1, $a0

  jr   $ra

