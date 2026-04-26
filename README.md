# fpga-iese5-16

# Rendu du projet (NOTE = 13,90)

- Toutes les séances de projet sont notées
- Un rendu implique au minimum un 'git commit' et un 'git push' afin que l'enseignant puisse récupérer et corriger votre travail
- Tout échange de fichiers avec l'enseignant se fait en utilisant le dépôt git (aucun échange par mail n'est autorisé)

# Séance 01
## Objectifs :
- On a fini les codages des instructions LUI et ADDI;
- On fait les tests et bien marche;
- On a ajoute deja la decodification pour l'etat S_Auipc, mais pas encore l'etat
- On a supprime le dossier "program" qui etait duplique.
## Retour enseignant (14,00 --> 17,00 (test rendu après)
- Merci de ne pas effacer les objectifs de la séance ni la section 'rendu'
- Valeurs par défaut : ok
- Décodage : ok pour le moment
	- Il ne sert à rien de décoder des instructions qui ne sont pas encore codés (c;est une source potentielle d'erreurs)
- Codage d'instructions :
	- Le placement des instructions n'est pas correcte dans le fichier. Merci de respecter les emplacement dédiés (voir commentaire du code)
	- Les commentaires doivent être en français
- Test ADDI : incomplet, tous les cas critiques ne sont pas testés (test entre positifs, entre négatifs, valeurs max, min, ..., opérations avec null)
- Autotest étudiant : ok
- Autotest enseignant : ok
- Allumage de leds : test absent

# Séance 02-03
## Objectifs :
- Instructions add, sll, auipc (+ familles)
- Programmes de test : un compteur sur 32 bits + un chenillard minimaliste sur 32 bits (toutes les leds restent allumées, pas de rebouclage)
## Rendu : vendredi 12 décembre 2025 (16,25)
Aucun rendu disponible

## Commentaires:
- On a ajoute les programmes des test allumer_led.s,chenillard_miimaliste.s et compteur.s, et teste sur la carte. Pour le chenillard, on a utilise la decalage de 21, pour mieux visualiser les leds.
- On a fait toutes les instructions des seances 02 et 03, et les tests; 
## Enseignant
- Codage des opérations ok mais certains test incomplets (les bits de poids fort ne sont pas toujours testés)
- Les test des décalages sur les poids fort tous le bits égaux à chaque fois ? cela ne permet pas de valider l'intégralité du vecteur
- Synthèse : ok
- Compteur et chenillard minimaliste : ok


## Séance 04-05
## Objectifs :
- Codage du composant CPU_CND
- Instructions beq, slt (+ familles)
- Programme de test : un compteur rotation sur 32 bits (avec rebouclage). Vous pouvez choisir la fréquence d'allumage- LW : bien codée.
- SW : bien codée mais réecriture d'un cycle sans avoir besoin. La recherche de la prochaine instruction en mémoire est déjà géré par prefetch. Pas besoin de creer un état supplémentaire faissant la même chose.
- JAL / JALR : ok
- Autotest : OK
- FOnctionnement du jeu : ok, validé en séance et le motif
## Rendu : mercredi 07 janvier 2026 (14,25)

## Commentaires:
- Le composant CPU_CND a été entièrement implémenté.
- La fonction AUIPC a été corrigée en ajoutant le signal PC_we = 0. Cette modification empêche la mise à jour automatique du PC (PC + 4) avant l’exécution du saut. Le prochain état a également été modifié vers state_d <= S_Pre_Fetch.
- Les instructions de branchement BEQ, BNE, BLT, BGE, BLTU et BGEU ont été implémentées. Leurs décodages ont été adaptés en ajoutant PC_we = 0, de la même manière que pour AUIPC, afin d’assurer un comportement correct du PC lors des sauts. L’ensemble des tests associés a été réalisé et validé avec succès.
- Les instructions de comparaison SLT, SLTI, SLTU et SLTIU ont été ajoutées. Deux états distincts ont été créés : un pour les instructions immédiates et un pour les instructions utilisant deux registres. Les tests correspondants ont été écrits et validés.
- Enfin, le test sur la carte avec le programme chenillard_rotation.s a été réalisé en simulation. Le test n’a cependant pas pu être effectué sur la carte matérielle, faute de temps.
## Enseignant
- Autotest étudiant : valide toutes les instructions de la séance
- Autotest enseignant : ok pour les sauts et branchements
- Instructions de la séance bien codées mais quelques test incomplets
- Pour les branchements : uniquement des sauts en avant bien testés. Aucun saut en arrière considéré. Quelques labels sans instructions.
- Famille SLT : OK
- Chenillard rotation : écrit mais aucun résultat sur x31, ni en simulation ni sur carte


## Séance 06
## Objectifs :
- Instructions lw, sw, jal (+ familles)
- Décodage des instructions mret et csrxx
- Test de programmes forunis (pong, snake, brick, invader)
## Rendu : mercredi 14 janvier 2026 (9,50)

## Commentaires:
Instructions implémentées :
 LW et SW avec un test unique couvrant les cas critiques (valeurs positives, négatives, zéro, maximales et minimales).
Instructions non implémentées correctement :
 JAL et JALR : l’implémentation n’a pas été terminée et il n’a pas été possible de valider avec les tests.

## Enseignant :
- SW : un accès en écriture en mémoire sans avoir besoin dans le premier état de SW
- LW : si la recherche de la prochaine instruction en mémoire est déjà faite dans votre état S_lw_mem, pourquoi aller dans preFetch pour faire la même chose ?? perte de synchro dans le processeur.
- Les test de LW et SW ne sont pas indépendants. Les instructions doivent être testés de façon individuelle avant d'être réutilisés par une autre.
- JAL/JALR : le PC est calculé mais pas écrit (le we est à zéro) --> instruction mal codée
- Autotest : JAL et JALR --> FAIL
- Jeu : synthétisable mais non fonctionnel



