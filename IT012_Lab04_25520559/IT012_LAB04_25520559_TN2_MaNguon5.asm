#Ho va Ten: Tran Ngoc Hieu - MSSV: 25520559
#Muc dich: Doc dien nang tu ban phim, xac dinh bac gia dien theo bang 6 va in ra.
# Ma nguon 5 – phan bac dien nang

.data

prompt: .asciiz "Nhap dien nang (kWh): "

msg:    .asciiz "Bac: "

nl:     .asciiz "\n"

 

.text

.globl main

main:

  li  $v0, 4

  la  $a0, prompt

  syscall

  li  $v0, 5            # doc kWh, ket qua o $v0

  syscall

  add $s0, $v0, $zero   # $s0 = dien nang (kWh)

  # >>> xac dinh bac (1..4) theo Bang 6, dat vao $s1

  # >>> in “Bac: “, roi $s1, roi xuong dong
  
    slti $t0, $s0, 101
  bne  $t0, $zero, B1
  slti $t0, $s0, 151
  bne  $t0, $zero, B2
  slti $t0, $s0, 201
  bne  $t0, $zero, B3
  addi $s1, $zero, 4
  j    Print
B1: addi $s1, $zero, 1
  j    Print
B2: addi $s1, $zero, 2
  j    Print
B3: addi $s1, $zero, 3
Print:
  li $v0, 4
  la $a0, msg
  syscall
  li $v0, 1
  add $a0, $s1, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall

  li  $v0, 10

  syscall

