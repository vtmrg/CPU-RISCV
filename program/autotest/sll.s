# TAG = sll
.text


    addi x31, x0, 0              # x31 = 0 (valeur initiale nulle)
    
    # décalage nul
  
    addi x30, x0, 5              # x30 = 5
    addi x29, x0, 0              # x29 = 0 (shift = 0)
    sll  x31, x30, x29           # x31 = 5 << 0 = 5

    
    # décalage simple positif
    addi x29, x0, 1              # shift = 1
    sll  x31, x30, x29           # x31 = 5 << 1 = 10

    addi x29, x0, 3              # shift = 3
    sll  x31, x30, x29           # x31 = 5 << 3 = 40

    
    # Test : décalage avec valeur négative (interprétée en binaire 32 bits)
    
    addi x30, x0, -1             # x30 = 0xFFFFFFFF
    addi x29, x0, 4              # shift = 4
    sll  x31, x30, x29           # x31 = 0xFFFFFFFF << 4 = 0xFFFFFFF0 (mod 32 bits)

    
    # Dépasser 32 bits 
    
    addi x30, x0, 1              # x30 = 1
    addi x29, x0, 32             # shift = 32 → équivalent à shift = 0
    sll  x31, x30, x29           # x31 = 1 << 0 = 1

    addi x29, x0, 33             # shift = 33 → équivalent à shift = 1
    sll  x31, x30, x29           # x31 = 1 << 1 = 2

    addi x29, x0, 63             # shift = 63 → équivalent à shift = 31
    sll  x31, x30, x29           # x31 = 1 << 31 = 0x80000000

    
    # Valeurs extrêmes : décalage d'un bit important
    
    addi x30, x0, 0x400          # x30 = 1024
    addi x29, x0, 5              # shift = 5
    sll  x31, x30, x29           # x31 = 1024 << 5 = 32768

    
    # Décalage donnant zéro
    
    addi x30, x0, 1              # x30 = 1
    addi x29, x0, 31             # shift = 31
    sll  x31, x30, x29           # x31 = 1 << 31 = bit le plus haut

    addi x30, x0, 1              # x30 = 1
    addi x29, x0, 30             # shift = 30
    sll  x31, x30, x29           # x31 = 1 << 30


# max_cycle 200
# pout_start
# 00000000
# 00000005
# 0000000a
# 00000028
# fffffff0
# 00000001
# 00000002
# 80000000
# 00008000
# 80000000
# 40000000
# pout_end





