# IT012 - Lab 05 - TN3 (Buoc 3.2, 3.3)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559   (D = 9 -> so dau reading = 1000 - 10*9 = 910)
# Noi dung: bao cao dien nang 12 thang

.data

reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955 # reading[0] = 910 voi D = 9

         .word 2210, 2440, 2625, 2775, 2895, 2995

m1:  .asciiz "Thang "

m2:  .asciiz ": "

m3:  .asciiz " kWh - bac "

mt:  .asciiz "Tong: "

nl:  .asciiz "\n"

.text

.globl main

main:

  li   $s0, 111         # hai gia tri dung de kiem tra

  li   $s2, 222

  la   $a0, reading

  li   $a1, 12

  jal  year_report

  add  $t0, $v0, $zero  # tong dien nang

  li   $v0, 4

  la   $a0, mt

  syscall

  li   $v0, 1

  add  $a0, $t0, $zero

  syscall

  li   $v0, 4

  la   $a0, nl

  syscall

  li   $v0, 10

  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)

# year_report: $a0 = dia chi reading, $a1 = so thang

#   in tung thang, tra ve $v0 = tong dien nang



# year_report: in dien nang va bac gia tung thang, tra ve tong
# Tham so : $a0 = dia chi mang reading, $a1 = so thang n
# Tra ve  : $v0 = tong dien nang ca nam (kWh)
# Thanh ghi su dung:
#   $s0 = dia chi nen reading, $s1 = n, $s2 = i,
#   $s3 = tong, $s4 = dien nang thang hien tai   (deu cat/khoi phuc)
#   $t0 (tam), $a0-$a2 (tham so goi), $v0, $ra (cat), $sp
# Khung ngan xep: 24 byte
#   20($sp)=$ra  16($sp)=$s0  12($sp)=$s1  8($sp)=$s2  4($sp)=$s3  0($sp)=$s4
year_report:
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)
  add  $s0, $a0, $zero    # base
  add  $s1, $a1, $zero    # n
  li   $s2, 0             # i
  li   $s3, 0             # tổng

Loop:
  beq  $s2, $s1, Done
  sll  $t0, $s2, 2
  add  $t0, $s0, $t0
  lw   $a0, 0($t0)        # reading[i]
  lw   $a1, 4($t0)        # reading[i+1]
  jal  usage
  add  $s4, $v0, $zero    # điện năng tháng
  add  $s3, $s3, $s4      # cộng tổng
  add  $a0, $s4, $zero
  jal  tier
  add  $a2, $v0, $zero    # bậc
  addi $a0, $s2, 1        # tháng = i+1
  add  $a1, $s4, $zero
  jal  print_line
  addi $s2, $s2, 1
  j    Loop
Done:
  add  $v0, $s3, $zero
  lw   $s4, 0($sp)
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24
  jr   $ra
  
  
# usage: tinh dien nang cua mot thang
# Tham so : $a0 = chi so dau, $a1 = chi so cuoi
# Tra ve  : $v0 = $a1 - $a0
# Thanh ghi su dung: $a0, $a1 (doc), $v0 (ghi), $ra (jr). La thu tuc la
usage:

  sub  $v0, $a1, $a0

  jr   $ra


# tier: xac dinh bac gia dien
# Tham so : $a0 = dien nang (kWh)
# Tra ve  : $v0 = bac gia (1..4)
# Thanh ghi su dung: $a0 (doc), $t0 (tam), $v0, $ra (jr). La thu tuc la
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

# print_line (cho san): in mot dong "Thang i: x kWh - bac b"
# Tham so : $a0 = thang, $a1 = dien nang, $a2 = bac
# Tra ve  : khong co
# Thanh ghi su dung: $a0, $a1, $a2, $v0, $t0, $ra (jr). La thu tuc la
print_line:

  add  $t0, $a0, $zero

  li   $v0, 4

  la   $a0, m1

  syscall

  li   $v0, 1

  add  $a0, $t0, $zero

  syscall

  li   $v0, 4

  la   $a0, m2

  syscall

  li   $v0, 1

  add  $a0, $a1, $zero

  syscall

  li   $v0, 4

  la   $a0, m3

  syscall

  li   $v0, 1

  add  $a0, $a2, $zero

  syscall

  li   $v0, 4

  la   $a0, nl

  syscall

  jr   $ra

