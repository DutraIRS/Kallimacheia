\version "2.26.0"

% P. Taffanel and Ph. Gaubert, Methode complete de flute, Quatrieme partie: 17 grands exercices journaliers de mecanisme (Leduc, 1923).
% The front pages: printed page 103. The exercises are in the folders 01 to 17; site/books.py puts them together. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317\mm
  paper-height = 420\mm
  left-margin = 8\mm
  right-margin = 12\mm
  line-width = 297\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  print-page-number = ##f
}

\header {
  tagline = ##f
}

% facsimile only: begin
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(46.40 . -18.17) \fontsize #3.2 \bold \override #'(line-width . 38.04) \justify-line { "QUATRIÈME" "PARTIE" }
  \translate #'(16.25 . -39.96) \fontsize #7.3 \override #'(line-width . 95.06) \justify-line { "GRANDS" "EXERCICES" "JOURNALIERS" }
  \translate #'(42.96 . -50.74) \fontsize #6.8 \override #'(line-width . 40.38) \justify-line { "DE" "MÉCANISME" }
  \translate #'(51.24 . -79.80) \fontsize #-1.7 \bold \override #'(line-width . 25.86) \justify-line { "NOTE" "POUR" "LE" "TRAVAIL" }
  \translate #'(7.81 . -92.77) \fontsize #1.0 \override #'(line-width . 119.28) \justify-line { "On" "trouvera" "à" "la" "première" "page" "de" "la" "Méthode" "un" "emploi" "du" "temps," "et" "l’on" "y" "verra" "que" "la" "place" "réservée" }
  \translate #'(3.91 . -96.36) \fontsize #-0.1 \override #'(line-width . 76.01) \justify-line { "à" "la" "pratique" "des" \bold \italic "Grands" \bold \italic "Exercices" \bold \italic "de" \bold \italic "Mécanisme" "y" "est" "considérable." }
  \translate #'(8.28 . -100.58) \fontsize #1.3 \override #'(line-width . 118.81) \justify-line { "L’étude" "régulière" "et" "attentive" "de" "ces" "exercices" "est" "indispensable" "à" "tout" "flûtiste." "Toutes" "les" "difficultés" }
  \translate #'(3.75 . -104.01) \fontsize #0.5 \override #'(line-width . 36.56) \justify-line { "de" "l’instrument" "y" "sont" "contenues." }
  \translate #'(8.12 . -108.23) \fontsize #0.9 \override #'(line-width . 118.97) \justify-line { "L’élève" "observera" "rigoureusement" "les" "prescriptions" "suivantes," "faute" "de" "quoi" "son" "travail" "sera," "soit" "stérile," }
  \translate #'(3.91 . -111.67) \fontsize #0.1 \override #'(line-width . 32.96) \justify-line { "soit" "beaucoup" "moins" "fructueux:" }
  \translate #'(8.28 . -115.89) \fontsize #0.5 \override #'(line-width . 118.97) \justify-line { "1º—" "Travailler" "d’abord" "lentement" "en" "s’aidant" "du" "métronome," "non" "pas" "seulement" "pour" "l’indication" "du" "mouve-" }
  \translate #'(3.91 . -119.79) \fontsize #0.4 \override #'(line-width . 123.18) \justify-line { "ment," "mais" "pour" "le" "battement" "de" "la" "mesure" "durant" "tout" "l’exercice." "Ne" "passer" "à" "un" "mouvement" "plus" "vif" "que" "lorsque" }
  \translate #'(4.06 . -123.07) \fontsize #0.2 \override #'(line-width . 41.87) \justify-line { "l’exécution" "sera" "devenue" "irréprochable." }
  \translate #'(7.97 . -127.29) \fontsize #0.7 \override #'(line-width . 118.34) \justify-line { "2º—" "Chaque" "exercice" "est" "précédé" "d’un" "tableau" "où" "sont" "indiquées" "des" "articulations" "différentes." "Il" "serait" "im-" }
  \translate #'(3.91 . -131.20) \fontsize #0.6 \override #'(line-width . 123.18) \justify-line { "possible" "de" "travailler" "dans" "la" "même" "journée" "tous" "les" "exercices" "dans" "toutes" "les" "articulations." "L’élève" "variera" "donc" }
  \translate #'(3.91 . -135.10) \fontsize #0.6 \override #'(line-width . 123.18) \justify-line { "les" "articulations" "suivant" "le" "temps" "dont" "il" "disposera" "et" "suivant" "le" "plus" "ou" "moins" "grand" "nombre" "de" "difficultés" "qu’il" }
  \translate #'(3.75 . -138.54) \fontsize #0.6 \override #'(line-width . 55.93) \justify-line { "aura" "à" "surmonter" "dans" "l’emploi" "de" "chacune" "d’elles." }
  \translate #'(7.97 . -142.76) \fontsize #0.6 \override #'(line-width . 119.12) \justify-line { "3º—" "Ces" "exercices" "seront" "travaillés" "alternativement" "dans" "les" "différents" "degrés" "d’intensité" \bold \italic "mf" "(sons" "naturels)" }
  \translate #'(3.75 . -146.35) \fontsize #0.8 \override #'(line-width . 51.40) \justify-line { "d’abord," "puis" \bold \italic "f," "puis" \bold \italic "p," "puis" \bold \italic "ff," "puis" \bold \italic "pp," "etc…" }
  \translate #'(7.97 . -150.26) \fontsize #0.9 \override #'(line-width . 119.12) \justify-line { "4º—" "L’élève" "s’appliquera" "à" "jouer" "juste," "et" "toujours" "en" "surveillant" "la" "pureté" "du" "son." "Il" "a" "d’ailleurs" "été" "pré-" }
  \translate #'(3.91 . -154.01) \fontsize #0.7 \override #'(line-width . 123.34) \justify-line { "venu" "dès" "le" "début" "de" "la" "Méthode" "de" "cette" "condition" "indispensable" "à" "laquelle" "il" "devra" "toujours" "attacher" "une" "im-" }
  \translate #'(3.91 . -157.29) \fontsize #-0.2 \override #'(line-width . 22.18) \justify-line { "portance" "primordiale." }
  \translate #'(123.65 . -8.25) \fontsize #-1.1 \bold "103"
  \translate #'(55.62 . -23.32) \draw-line #'(17.26 . 0.00)
  \translate #'(55.62 . -23.71) \draw-line #'(17.26 . 0.00)
  \translate #'(45.07 . -57.69) \draw-line #'(37.03 . 0.00)
  \translate #'(51.16 . -57.23) \draw-line #'(24.68 . 0.00)
  \translate #'(51.16 . -57.46) \draw-line #'(24.68 . 0.00)
  \translate #'(51.16 . -57.93) \draw-line #'(24.68 . 0.00)
  \translate #'(51.16 . -58.16) \draw-line #'(24.68 . 0.00)
  \translate #'(62.18 . -174.94) \fontsize #-2.5 \bold "A. L. 16588"
}
}
% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(1.56 . -17.78) \draw-line #'(128.42 . 0.00)
  \translate #'(1.56 . -154.09) \draw-line #'(128.42 . 0.00)
  \translate #'(1.56 . -154.09) \draw-line #'(0.00 . 136.31)
  \translate #'(129.98 . -154.09) \draw-line #'(0.00 . 136.31)
  \translate #'(18.90 . -41.21) \override #'(line-width . 93.74) \justify-line { \fontsize #13.2 "Méthode" \fontsize #13.2 "Complète" }
  \translate #'(63.51 . -49.80) \fontsize #3.5 "DE"
  \translate #'(36.87 . -63.86) \override #'(line-width . 57.80) \justify-line { \fontsize #15.0 "F" \fontsize #15.0 "L" \fontsize #15.0 "Û" \fontsize #15.0 "T" \fontsize #15.0 "E" }
  \translate #'(43.12 . -82.61) \fontsize #5.5 \bold "QUATRIÈME PARTIE"
  \translate #'(39.94 . -93.16) \fontsize #5.0 "17 grands exercices journaliers"
  \translate #'(53.71 . -98.62) \fontsize #5.0 "de mécanisme"
  \translate #'(62.76 . -113.86) \fontsize #3.0 "PAR"
  \translate #'(9.53 . -128.31) \override #'(line-width . 112.48) \justify-line { \fontsize #12.8 "TAFFANEL" \fontsize #7.0 "&" \fontsize #12.8 "GAUBERT" }
  \translate #'(60.38 . -135.73) \draw-line #'(10.78 . 0.00)
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.86 . -21.68) \fontsize #7.0 "Table des matières"
  \translate #'(21.87 . -35.74) \fontsize #2.5 "Note pour le travail"
  \translate #'(48.39 . -35.74) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.31 . -35.74) \fontsize #2.5 "III"
  \translate #'(21.87 . -40.27) \fontsize #2.5 "E. J. 1"
  \translate #'(32.27 . -40.27) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(108.44 . -40.27) \fontsize #2.5 "1"
  \translate #'(21.87 . -44.81) \fontsize #2.5 "E. J. 2"
  \translate #'(32.27 . -44.81) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(108.09 . -44.81) \fontsize #2.5 "3"
  \translate #'(21.87 . -49.34) \fontsize #2.5 "E. J. 3 : Gammes"
  \translate #'(45.46 . -49.34) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(108.16 . -49.34) \fontsize #2.5 "5"
  \translate #'(21.87 . -53.87) \fontsize #2.5 "E. J. 4"
  \translate #'(32.27 . -53.87) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(107.96 . -53.87) \fontsize #2.5 "8"
  \translate #'(21.87 . -58.40) \fontsize #2.5 "E. J. 5 : Gammes chromatiques"
  \translate #'(64.52 . -58.40) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.83 . -58.40) \fontsize #2.5 "12"
  \translate #'(21.87 . -62.93) \fontsize #2.5 "E. J. 6 : Intervalles"
  \translate #'(48.39 . -62.93) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.85 . -62.93) \fontsize #2.5 "13"
  \translate #'(21.87 . -67.46) \fontsize #2.5 "E. J. 7"
  \translate #'(32.27 . -67.46) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.82 . -67.46) \fontsize #2.5 "14"
  \translate #'(21.87 . -71.99) \fontsize #2.5 "E. J. 8"
  \translate #'(32.27 . -71.99) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.92 . -71.99) \fontsize #2.5 "15"
  \translate #'(21.87 . -76.52) \fontsize #2.5 "E. J. 9 : Arpèges"
  \translate #'(45.46 . -76.52) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.81 . -76.52) \fontsize #2.5 "16"
  \translate #'(21.87 . -81.05) \fontsize #2.5 "E. J. 10"
  \translate #'(33.73 . -81.05) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(107.00 . -81.05) \fontsize #2.5 "17"
  \translate #'(21.87 . -85.58) \fontsize #2.5 "E. J. 11 : Arpèges brisés"
  \translate #'(54.26 . -85.58) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.81 . -85.58) \fontsize #2.5 "19"
  \translate #'(21.87 . -90.11) \fontsize #2.5 "E. J. 12 : Arpèges"
  \translate #'(45.46 . -90.11) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.48 . -90.11) \fontsize #2.5 "23"
  \translate #'(21.87 . -94.64) \fontsize #2.5 "E. J. 13 : Arpèges brisés"
  \translate #'(54.26 . -94.64) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.55 . -94.64) \fontsize #2.5 "25"
  \translate #'(21.87 . -99.17) \fontsize #2.5 "E. J. 14"
  \translate #'(33.73 . -99.17) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.63 . -99.17) \fontsize #2.5 "27"
  \translate #'(21.87 . -103.70) \fontsize #2.5 "E. J. 15"
  \translate #'(33.73 . -103.70) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.44 . -103.70) \fontsize #2.5 "29"
  \translate #'(21.87 . -108.23) \fontsize #2.5 "E. J. 16"
  \translate #'(33.73 . -108.23) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.33 . -108.23) \fontsize #2.5 "30"
  \translate #'(21.87 . -112.76) \fontsize #2.5 "E. J. 17 : Sur le trille"
  \translate #'(49.86 . -112.76) \fontsize #2.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(106.85 . -112.76) \fontsize #2.5 "31"
}
}

% ===== page III =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(126.07 . -11.53) \fontsize #1 "III"
  \translate #'(51.24 . -36.06) \fontsize #-1.7 \bold \override #'(line-width . 25.86) \justify-line { "NOTE" "POUR" "LE" "TRAVAIL" }
  \translate #'(7.81 . -49.03) \fontsize #1.0 \override #'(line-width . 119.28) \justify-line { "On" "trouvera" "à" "la" "première" "page" "de" "la" "Méthode" "un" "emploi" "du" "temps," "et" "l’on" "y" "verra" "que" "la" "place" "réservée" }
  \translate #'(3.91 . -52.62) \fontsize #-0.1 \override #'(line-width . 76.01) \justify-line { "à" "la" "pratique" "des" \bold \italic "Grands" \bold \italic "Exercices" \bold \italic "de" \bold \italic "Mécanisme" "y" "est" "considérable." }
  \translate #'(8.28 . -56.84) \fontsize #1.3 \override #'(line-width . 118.81) \justify-line { "L’étude" "régulière" "et" "attentive" "de" "ces" "exercices" "est" "indispensable" "à" "tout" "flûtiste." "Toutes" "les" "difficultés" }
  \translate #'(3.75 . -60.27) \fontsize #0.5 \override #'(line-width . 36.56) \justify-line { "de" "l’instrument" "y" "sont" "contenues." }
  \translate #'(8.12 . -64.49) \fontsize #0.9 \override #'(line-width . 118.97) \justify-line { "L’élève" "observera" "rigoureusement" "les" "prescriptions" "suivantes," "faute" "de" "quoi" "son" "travail" "sera," "soit" "stérile," }
  \translate #'(3.91 . -67.93) \fontsize #0.1 \override #'(line-width . 32.96) \justify-line { "soit" "beaucoup" "moins" "fructueux:" }
  \translate #'(8.28 . -72.15) \fontsize #0.5 \override #'(line-width . 118.97) \justify-line { "1º—" "Travailler" "d’abord" "lentement" "en" "s’aidant" "du" "métronome," "non" "pas" "seulement" "pour" "l’indication" "du" "mouve-" }
  \translate #'(3.91 . -76.05) \fontsize #0.4 \override #'(line-width . 123.18) \justify-line { "ment," "mais" "pour" "le" "battement" "de" "la" "mesure" "durant" "tout" "l’exercice." "Ne" "passer" "à" "un" "mouvement" "plus" "vif" "que" "lorsque" }
  \translate #'(4.06 . -79.33) \fontsize #0.2 \override #'(line-width . 41.87) \justify-line { "l’exécution" "sera" "devenue" "irréprochable." }
  \translate #'(7.97 . -83.55) \fontsize #0.7 \override #'(line-width . 118.34) \justify-line { "2º—" "Chaque" "exercice" "est" "précédé" "d’un" "tableau" "où" "sont" "indiquées" "des" "articulations" "différentes." "Il" "serait" "im-" }
  \translate #'(3.91 . -87.46) \fontsize #0.6 \override #'(line-width . 123.18) \justify-line { "possible" "de" "travailler" "dans" "la" "même" "journée" "tous" "les" "exercices" "dans" "toutes" "les" "articulations." "L’élève" "variera" "donc" }
  \translate #'(3.91 . -91.36) \fontsize #0.6 \override #'(line-width . 123.18) \justify-line { "les" "articulations" "suivant" "le" "temps" "dont" "il" "disposera" "et" "suivant" "le" "plus" "ou" "moins" "grand" "nombre" "de" "difficultés" "qu’il" }
  \translate #'(3.75 . -94.80) \fontsize #0.6 \override #'(line-width . 55.93) \justify-line { "aura" "à" "surmonter" "dans" "l’emploi" "de" "chacune" "d’elles." }
  \translate #'(7.97 . -99.02) \fontsize #0.6 \override #'(line-width . 119.12) \justify-line { "3º—" "Ces" "exercices" "seront" "travaillés" "alternativement" "dans" "les" "différents" "degrés" "d’intensité" \bold \italic "mf" "(sons" "naturels)" }
  \translate #'(3.75 . -102.61) \fontsize #0.8 \override #'(line-width . 51.40) \justify-line { "d’abord," "puis" \bold \italic "f," "puis" \bold \italic "p," "puis" \bold \italic "ff," "puis" \bold \italic "pp," "etc…" }
  \translate #'(7.97 . -106.52) \fontsize #0.9 \override #'(line-width . 119.12) \justify-line { "4º—" "L’élève" "s’appliquera" "à" "jouer" "juste," "et" "toujours" "en" "surveillant" "la" "pureté" "du" "son." "Il" "a" "d’ailleurs" "été" "pré-" }
  \translate #'(3.91 . -110.27) \fontsize #0.7 \override #'(line-width . 123.34) \justify-line { "venu" "dès" "le" "début" "de" "la" "Méthode" "de" "cette" "condition" "indispensable" "à" "laquelle" "il" "devra" "toujours" "attacher" "une" "im-" }
  \translate #'(3.91 . -113.55) \fontsize #-0.2 \override #'(line-width . 22.18) \justify-line { "portance" "primordiale." }
}
}
%}
