# IT012 - Lab 05 - TN3 (Cau 4.1)
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: sum2 sau khi sua loi (can them thu tuc tier o Buoc 1.2)





#sum2:

 # addi $sp, $sp, -4

  #sw   $ra, 0($sp)

  #jal  tier

  #add  $s0, $v0, $zero

  #add  $a0, $a1, $zero

  #jal  tier

  #add  $v0, $s0, $v0

  #lw   $ra, 0($sp)

  #jr   $ra






# sum2: tinh tier(a) + tier(b)
# Tham so : $a0 = a (kWh), $a1 = b (kWh)
# Tra ve  : $v0 = tier($a0) + tier($a1)
# Thanh ghi su dung:
#   $s0 = ket qua tier(a)  (da cat/khoi phuc)
#   $s1 = b, giu lai vi $a1 khong duoc bao toan qua jal (da cat/khoi phuc)
#   $ra (cat, vi goi tier), $sp
# Khung ngan xep: 12 byte
#   8($sp)=$ra  4($sp)=$s0  0($sp)=$s1
sum2:
    addi $sp, $sp, -12
    sw   $ra, 8($sp)
    sw   $s0, 4($sp)
    sw   $s1, 0($sp)
    add  $s1, $a1, $zero
    jal  tier
    add  $s0, $v0, $zero
    add  $a0, $s1, $zero
    jal  tier
    add  $v0, $s0, $v0
    lw   $s1, 0($sp)
    lw   $s0, 4($sp)
    lw   $ra, 8($sp)
    addi $sp, $sp, 12
    jr   $ra
