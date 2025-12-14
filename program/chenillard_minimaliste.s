# chenillard_minimaliste.s

    # Initialisations
    # infex @ x1 , mask @ x2 , compteur @ x4 ,bit_extrait_precedent @ x5 , 1 @ x6 , motif @ x7 , bit_extrait @ x8
.text
    addi x1, x0, 21     # index = 24
    
    addi x2, x0, 1
  
    slli x3, x2, 21    # mask = 1 << 24
    
    addi x6, x0, 1         # constante 1
    
    addi x4, x4, 1         # compteur = compteur + 1


    and x8, x4, x3         # bit_extrait = compteur AND mask

    xor x9, x8, x5         # change = bit_extrait xor bit_extrait_precedent

    add x5, x8, x0          # bit_extrait_precedent = bit_extrait

    srl x9, x9, x1          # shift pour ramener change à 0 ou 1 uniquement

    sll x7, x7, x9          # motif = motif << change

    or x7, x7, x6           # motif = motif OR 1

    add x31, x7, x0

    # Instruction invalide pour reboucler
    .word 0xFFFFFFFF
