#Ho va Ten: Tran Ngoc Hieu - MSSV: 25520559
#Muc dich: Tinh dien nang tung thang, tong ca nam va thang tieu thu nhieu nhat bang vong lap.
#MaNguon7-8
.data

m1:      .asciiz "Thang "

m2:      .asciiz ": "

mt:      .asciiz "Tong: "

mm:      .asciiz "Thang cao nhat: "

lp:      .asciiz " ("

rp:      .asciiz ")"

nl:      .asciiz "\n"

reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955

         .word 2210, 2440, 2625, 2775, 2895, 2995

usage:   .space 48

# Ma nguon 8 – dien nang tung thang

.text

.globl main

main:

  la   $s0, reading     # $s0 = dia chi nen reading

  la   $s1, usage       # $s1 = dia chi nen usage

  addi $s2, $zero, 0    # i = 0

  addi $s3, $zero, 12   # n = 12 thang
 #them 
  addi $s4, $zero, 0    # tong
  
  addi $s5, $zero, 0    # max
  
  addi $s6, $zero, 0    # thang max

Loop:
  # >>> thoat neu i == n

  # >>> tinh dia chi reading[i]

  # >>> $t3 = reading[i], $t4 = reading[i+1]

  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)

  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]

  # >>> in “Thang “, i+1, “: ", $t5, xuong dong

  # >>> i = i + 1, quay lai Loop
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2
  add  $t2, $t1, $s0      # &reading[i]
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3
  add  $t6, $t1, $s1      # &usage[i]
  sw   $t5, 0($t6)

  li   $v0, 4
  la   $a0, m1
  syscall
  addi $a0, $s2, 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  add  $a0, $t5, $zero
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  add  $s4, $s4, $t5      # tong
  slt  $t7, $s5, $t5      # max < usage ?
  beq  $t7, $zero, Skip
  add  $s5, $t5, $zero
  addi $s6, $s2, 1
Skip:
  addi $s2, $s2, 1
  j    Loop

 Done:
  # In dong "Tong: <tong>"
  li   $v0, 4
  la   $a0, mt             # "Tong: "
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero     # tong dien nang
  syscall
  li   $v0, 4
  la   $a0, nl             # xuong dong
  syscall

  # In dong "Thang cao nhat: <thang> (<dien nang>)"
  li   $v0, 4
  la   $a0, mm             # "Thang cao nhat: "
  syscall
  li   $v0, 1
  add  $a0, $s6, $zero     # thang cao nhat
  syscall
  li   $v0, 4
  la   $a0, lp             # " ("
  syscall
  li   $v0, 1
  add  $a0, $s5, $zero     # dien nang lon nhat
  syscall
  li   $v0, 4
  la   $a0, rp             # ")"
  syscall
  li   $v0, 4
  la   $a0, nl             # xuong dong
  syscall

  li   $v0, 10
  syscall