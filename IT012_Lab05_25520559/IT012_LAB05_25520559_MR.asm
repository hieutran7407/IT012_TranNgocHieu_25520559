# IT012 - Lab 05 - MR
# Ho ten : Tran Ngoc Hieu
# MSSV   : 25520559
# Noi dung: tinh tong mang bang de quy, khong dung vong lap

.data
usage_arr: .word 95,110,140,165,205,240,255,230,185,150,120,100
.text
.globl main
main:
    la  $a0, usage_arr
    li  $a1, 12
    jal sum_rec
    add $t0, $v0, $zero
    li  $v0, 1
    add $a0, $t0, $zero
    syscall
    li  $v0, 10
    syscall

# sum_rec: tong n phan tu = 0 neu n = 0, nguoc lai = phan tu dau + tong (n-1) phan tu con lai
# Tham so : $a0 = dia chi phan tu dau, $a1 = so phan tu n
# Tra ve  : $v0 = tong cac phan tu
# Thanh ghi su dung:
#   $s0 = phan tu dau, giu qua loi goi de quy (da cat/khoi phuc)
#   $a0, $a1 (tham so, thay doi moi lan goi), $v0, $ra (cat), $sp
# Khung ngan xep: 8 byte (chi cap phat khi n > 0)
#   4($sp)=$ra  0($sp)=$s0
sum_rec:
    bne  $a1, $zero, rec
    li   $v0, 0              # n = 0 -> tổng = 0
    jr   $ra
rec:
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $s0, 0($sp)
    lw   $s0, 0($a0)         # phần tử đầu
    addi $a0, $a0, 4
    addi $a1, $a1, -1
    jal  sum_rec             # tổng n-1 phần tử còn lại
    add  $v0, $v0, $s0
    lw   $s0, 0($sp)
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra