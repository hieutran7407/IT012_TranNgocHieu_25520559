# Ho va Ten: Tran Ngoc Hieu - MSSV: 25520559
# Muc dich: Dem so thang thuoc moi bac gia dien bang mang cnt va in ket qua cho 4 bac.
# Thanh ghi: $s0=reading, $s1=usage, $s7=cnt, $s2=i, $s3=n, $t0=usage[i], $t1=chi so bac (0..3)

.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0
m1:      .asciiz "Bac "
m2:      .asciiz ": "
nl:      .asciiz "\n"

.text
.globl main
main:
  la   $s0, reading        # $s0 = dia chi nen reading
  la   $s1, usage          # $s1 = dia chi nen usage
  la   $s7, cnt            # $s7 = dia chi nen cnt
  addi $s3, $zero, 12      # n = 12 thang

  # ---- Phan 1: tinh usage[i] = reading[i+1] - reading[i] ----
  addi $s2, $zero, 0       # i = 0
CalcLoop:
  beq  $s2, $s3, CalcDone
  sll  $t1, $s2, 2         # 4 * i
  add  $t2, $t1, $s0       # &reading[i]
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3
  add  $t6, $t1, $s1       # &usage[i]
  sw   $t5, 0($t6)
  addi $s2, $s2, 1
  j    CalcLoop
CalcDone:

  # ---- Phan 2: duyet usage, phan bac, tang cnt[bac] ----
  addi $s2, $zero, 0       # i = 0
CountLoop:
  beq  $s2, $s3, CountDone
  sll  $t2, $s2, 2
  add  $t2, $t2, $s1       # &usage[i]
  lw   $t0, 0($t2)         # $t0 = usage[i]

  slti $t3, $t0, 101       # <= 100 -> bac 1
  bne  $t3, $zero, L0
  slti $t3, $t0, 151       # <= 150 -> bac 2
  bne  $t3, $zero, L1
  slti $t3, $t0, 201       # <= 200 -> bac 3
  bne  $t3, $zero, L2
  addi $t1, $zero, 3       # con lai -> bac 4
  j    Inc
L0: addi $t1, $zero, 0
  j    Inc
L1: addi $t1, $zero, 1
  j    Inc
L2: addi $t1, $zero, 2
Inc:
  sll  $t2, $t1, 2         # 4 * chi so bac
  add  $t2, $t2, $s7       # &cnt[bac]
  lw   $t3, 0($t2)
  addi $t3, $t3, 1         # cnt[bac]++
  sw   $t3, 0($t2)

  addi $s2, $s2, 1
  j    CountLoop
CountDone:

  # ---- Phan 3: in 4 dong "Bac k: so thang" ----
  addi $s2, $zero, 0       # k = 0
  addi $s3, $zero, 4       # 4 bac
PrintLoop:
  beq  $s2, $s3, PrintDone
  li   $v0, 4
  la   $a0, m1             # "Bac "
  syscall
  addi $a0, $s2, 1         # k + 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, m2             # ": "
  syscall
  sll  $t2, $s2, 2
  add  $t2, $t2, $s7       # &cnt[k]
  lw   $a0, 0($t2)         # so thang
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1
  j    PrintLoop
PrintDone:

  li   $v0, 10
  syscall