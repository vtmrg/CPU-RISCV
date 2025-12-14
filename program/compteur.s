# TAG = compteur
    .text

    # incrémente un registre et l'affich sur x31 à chaque execution

    addi  x31, x31, 1          # x31 = compteur → affiché sur LED
