.macro manualpixel (%color %blue %x %y)
addi a0 x0 %x 
addi a1 x0 %y
lui a2 %color
addi a2 a2 %blue
lui s0 0x2

slli t0, a1, 5
add t0, t0, a0
slli t0, t0, 2
add t0, s0, t0
sw a2, 0(t0)
.end_macro


.macro pixel (%color %blue %x %y)
add a0 x0 %x 
add a1 x0 %y
lui a2 %color
addi a2 a2 %blue
lui s0 0x2

slli t0, a1, 5
add t0, t0, a0
slli t0, t0, 2
add t0, s0, t0
sw a2, 0(t0)
.end_macro


.macro manualline (%color %blue %x %y %l %dirx %diry)
addi a3 x0 %x
addi a4 x0 %l
addi a5 x0 %y
addi a6 x0 0
line:
pixel (%color %blue a3 a5)
addi a3 a3 %dirx
addi a5 a5 %diry
addi a6 a6 1
bne a6 a4 line
.end_macro


.macro line (%color %blue %x %y %l %dirx %diry)
add a3 x0 %x
addi a4 x0 %l
add a5 x0 %y
addi a6 x0 0
line:
pixel (%color %blue a3 a5)
addi a3 a3 %dirx
addi a5 a5 %diry
addi a6 a6 1
bne a6 a4 line
.end_macro


.macro diagram (%color %blue %x %y %l %dirx %diry)
add a3 x0 %x
add a4 x0 %l
add a5 x0 %y
addi a6 x0 0
line:
pixel (%color %blue a3 a5)
addi a3 a3 %dirx
addi a5 a5 %diry
addi a6 a6 1
bne a6 a4 line
.end_macro


.macro zeronum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro onenum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

#line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro twonum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
#line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro

.macro threenum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro fournum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

#line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro fivenum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro sixnum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro sevennum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
#line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
#line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro eightnum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro


.macro ninenum (%x %y)
addi s2 x0 %x
addi s3 x0 %y
addi s4 x0 2

line (0xffff 0xff s2 s3 3 1 0) 

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)

addi s2 s2 2
line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)
sub s2 s2 s4
#line (0xffff 0xff s2 s3 3 0 1)
line (0xffff 0xff s2 s3 3 0 -1)

addi s3 s3 2
line (0xffff 0xff s2 s3 3 1 0)
.end_macro