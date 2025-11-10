
# MIPS Assembly Code - Iterative Construct (Patterns)

.globl main
.data
space:  .asciiz " "
tspc:   .word 0
nl:     .asciiz "\n"

.text
main:
  li    $v0, 5
  syscall
  move  $t1, $v0 # t1 = n

  li    $t0, 1 # t0 = 1 (row counter)
while_row:
  # Check i <= n
  bgt   $t0, $t1, endwhile

  # Calculate tspc (t2)
  sub   $t2, $t1, $t0 # t2 = n - t0
  sw    $t2, tspc

  # j = 1
  li    $t7, 1
loop_left_space:
  # Check j <= tspc / 2
  bgt   $t7, $t2, endloop_left_space

  # Print space
  li    $v0, 4
  la    $a0, space
  syscall

  # j++
  addi  $t7, $t7, 1
  j loop_left_space
endloop_left_space:

  li    $t7, 1
loop_left_nums:
  # Check j <= i
  bgt   $t7, $t0, endloop_left_nums

  # Print num 
  move  $a0, $t7
  li    $v0, 1
  syscall

  # j++
  addi  $t7, $t7, 1
  j loop_left_nums
endloop_left_nums:

  move  $t7, $t0
  addi  $t7, $t7, -1 # j = i - 1
loop_right_nums:
  li    $t8, 0
  beq   $t7, $t8, endloop_right_nums
  
  # Print right nums
  move  $a0, $t7
  li    $v0, 1
  syscall

  # j--
  addi  $t7, $t7, -1
  j     loop_right_nums
endloop_right_nums:
  li    $v0, 4
  la    $a0, nl
  syscall
  addi  $t0, $t0, 1 # i++
  j while_row

endwhile:
  li  $v0, 10
  syscall
