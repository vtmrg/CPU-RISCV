# TAG = jal
    .text

    addi x31, x0, 0             # x31 = 0 (initialisation)

    # --- Test 1 : JAL saut nul (0) ---
    addi x30, x0, 1             # valeur par défaut
    jal  x30, L1                # x30 reçoit PC + 4
    addi x31, x0, 2             # si saut non pris (ne devrait pas être exécuté)
L1:
    addi x31, x0, 3             # valeur finale → x31 = 3

    # --- Test 2 : JAL saut positif court ---
    addi x30, x0, 4
    jal  x30, L2
    addi x31, x0, 5             # non pris
L2:
    addi x31, x0, 6             # pris → x31 = 6

    # --- Test 3 : JAL saut positif long ---
    addi x30, x0, 7
    jal  x30, L3
    addi x31, x31, 8
    addi x31, x31, 8
    addi x31, x31, 8
    addi x31, x31, 8
    addi x31, x31, 8

L3:
    addi x30, x0, 9             # x31 = 9

  


# max_cycle 200
# pout_start
# 00000000
# 00000003
# 00000006
# 00000009
# 00000009
# pout_end



