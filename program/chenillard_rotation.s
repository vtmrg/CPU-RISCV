# TAG = chenillard_rotation
.text

# Initialisations
    addi x7,  x0, 0x03      # motif = 0b0011
    addi x9,  x0, 0x10      # limite = 0b10000
    addi x10, x0, 0x0F      # mask 4 bits = 0b1111
    addi x11, x0, 1         # constante 1

LOOP:
    # Boucle d'attente (temporisation)
    addi x8, x0, 20         # i = 20 (réduit pour test)

WAIT:
    addi x8, x8, -1
    bne  x8, x0, WAIT

    add  x31, x7, x0        # pout = motif

    slli x7, x7, 1          # motif <<= 1

    # Test débordement (bit 4)
    and  x12, x7, x9        # x12 = motif & 0x10
    beq  x12, x0, NO_WRAP   # si pas de débordement → continuer

    # Rebouclage du motif
    and  x7, x7, x10        # motif &= 0xF
    or   x7, x7, x11        # motif |= 1

NO_WRAP:
    # Retour boucle principale
    beq  x0, x0, LOOP      # branchement inconditionnel

    # Instruction invalide (sécurité)
    .word 0xFFFFFFFF
