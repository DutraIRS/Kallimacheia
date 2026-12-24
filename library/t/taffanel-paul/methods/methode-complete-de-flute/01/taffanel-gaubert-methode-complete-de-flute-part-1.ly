\version "2.24.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% P. Taffanel and Ph. Gaubert, Methode complete de flute, Premiere partie (Leduc, 1923).
% The front matter (PDF pages 1 to 23) and printed pages 4 to 48 (PDF pages 24 to 68).
% Places are the scan's, with 6 mm of margin added at each side. The drawings are the tg-*.png beside this file:
% compile with LilyPond from this folder, or with -I naming it.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 309\mm
  paper-height = 420\mm
  left-margin = 6\mm
  right-margin = 6\mm
  line-width = 297\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  print-page-number = ##f
}

\header {
  tagline = ##f
}


%{ optimized only:
% ===== page I =====
\bookpart {
\markup \vspace #10.17
\noPageBreak
\euterpes-space "-11.65"
\markup \line { \hspace #1.82 \override #'(box-padding . 0) \box \override #'(baseline-skip . 3.23) \column {
  \line { \hspace #127.58 }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #1.52
  \line { \hspace #15.15 \override #'(line-width . 98.11) \justify-line { \fontsize #14 "Méthode" \fontsize #14 "Complète" } \raise #0 "" }
  \line { \null }
  \vspace #1.41
  \line { \hspace #53.50 \override #'(line-width . 21.40) \justify-line { "" \fontsize #3.5 "DE" "" } \raise #0 "" }
  \line { \null }
  \line { \hspace #30.49 \override #'(line-width . 67.42) \justify-line { \fontsize #15 "F" \fontsize #15 "L" \fontsize #15 "Û" \fontsize #15 "T" \fontsize #15 "E" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.40
  \line { \null }
  \line { \null }
  \line { \hspace #33.81 \override #'(line-width . 60.37) \justify-line { "" \line { \bold \fontsize #5.5 "PREMIÈRE" \bold \fontsize #5.5 "PARTIE" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \hspace #33.81 \override #'(line-width . 60.37) \justify-line { "" \line { \fontsize #5 "Technique" \fontsize #5 "générale" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \hspace #55.52 \override #'(line-width . 15.75) \justify-line { "" \fontsize #3 "PAR" "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \vspace #1.10
  \line { \hspace #3.84 \override #'(line-width . 117.89) \justify-line { \fontsize #13.6 "TAFFANEL" \fontsize #7 "&" \fontsize #13.6 "GAUBERT" } \raise #0 "" }
  \line { \null }
  \vspace #0.40
  \line { \hspace #57.13 \draw-line #'(12.52 . 0) \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
} }
}

% ===== page II (contents) =====
\bookpart {
\markup \vspace #4
\noPageBreak
\markup \line { \hspace #14.8 \override #'(line-width . 98.0) \justify-line { "" \fontsize #6 "Table des matières" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #3
\noPageBreak
\markup \override #'(baseline-skip . 3.75) \line {
  \hspace #14.8
  \column {
    \fontsize #1.5 "Avant-propos des auteurs"
    \fontsize #1.5 "Tablature chromatique de la flûte"
    \fontsize #1.5 "Conseils pour le travail journalier"
    \fontsize #1.5 "Conseils généraux"
    \fontsize #1.5 "Montage de la flûte"
    \fontsize #1.5 "De la tenue : corps, instrument, doigts, main droite, main gauche"
    \null
    \line { \bold \fontsize #3 "Première partie" \fontsize #3 ": technique générale" }
    \fontsize #1.5 "Notions préliminaires"
    \fontsize #1.5 "Du son"
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur la première quarte : sol, la, si, do" }
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur la deuxième quarte : ré, mi, fa, sol" }
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur les intervalles" }
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur les degrés conjoints et disjoints" }
    \fontsize #1.5 "De l’articulation et du simple coup de langue"
    \fontsize #1.5 "Du legato ou coulé"
    \line { \hspace #3.2 \fontsize #1.5 "Deux petites pièces mélodiques sur le legato, pour deux flûtes" }
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur les intervalles et sur les gammes" }
    \line { \hspace #3.2 \fontsize #1.5 "Legato et diverses articulations dans des rythmes variés" }
    \fontsize #1.5 "De la syncope"
    \line { \hspace #3.2 \fontsize #1.5 "Quatre petites pièces récapitulatives, pour deux flûtes" }
    \fontsize #1.5 "De la troisième octave"
    \line { \hspace #3.2 \fontsize #1.5 "Exercices mélodiques sur la troisième octave" }
    \line { \hspace #3.2 \fontsize #1.5 "Petit duo" }
    \fontsize #1.5 "Du dièse et du bémol"
    \fontsize #1.5 "Étude des tonalités les plus faciles"
    \line { \hspace #3.2 \fontsize #1.5 "Tons d’ut majeur et de la mineur" }
    \line { \hspace #3.2 \fontsize #1.5 "Petite pièce mélodique, pour deux flûtes" }
    \line { \hspace #3.2 \fontsize #1.5 "Tons de sol majeur et de mi mineur" }
    \line { \hspace #3.2 \fontsize #1.5 "Petite pièce en forme de canon, pour deux flûtes" }
    \line { \hspace #3.2 \fontsize #1.5 "Menuet d’Haydn, pour deux flûtes" }
    \line { \hspace #3.2 \fontsize #1.5 "Tons de ré majeur et de si mineur" }
    \line { \hspace #3.2 \fontsize #1.5 "Tons de fa majeur et de ré mineur" }
    \line { \hspace #3.2 \fontsize #1.5 "Intervalles, legato et diverses articulations : récapitulation" }
    \line { \hspace #3.2 \fontsize #1.5 "Tons de si bémol majeur et de sol mineur" }
    \fontsize #1.5 "Gammes dans tous les tons majeurs et mineurs"
    \line { \hspace #3.2 \fontsize #1.5 "Exercices sur les gammes dans tous les tons" }
    \fontsize #1.5 "Exercices de doigtés"
    \fontsize #1.5 "Exercice sur la gamme chromatique"
    \fontsize #1.5 "De la respiration"
    \fontsize #1.5 "Exercices pour apprendre à filer les sons"
  }
  \hspace #-77.43
  \column {
    \line { \hspace #31.76 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #39.69 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #39.69 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.52 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #23.84 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #75.36 \fontsize #1.5 ". . . . . . . . . . . . ." }
    \null
    \null
    \line { \hspace #26.48 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #9.30 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #58.18 \fontsize #1.5 ". . . . . . . . . . . . . . ." }
    \line { \hspace #59.51 \fontsize #1.5 ". . . . . . . . . . . . . ." }
    \line { \hspace #37.05 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #56.86 \fontsize #1.5 ". . . . . . . . . . . . . . . ." }
    \line { \hspace #52.90 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.52 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #75.36 \fontsize #1.5 ". . . . . . . . . . . . ." }
    \line { \hspace #56.86 \fontsize #1.5 ". . . . . . . . . . . . . . . ." }
    \line { \hspace #68.75 \fontsize #1.5 ". . . . . . ." }
    \line { \hspace #17.23 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #66.11 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #26.48 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #55.54 \fontsize #1.5 ". . . . . . . . . . . . . . . . ." }
    \line { \hspace #15.91 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #26.48 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #41.01 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #42.33 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #50.26 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #44.97 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #59.51 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #43.65 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #43.65 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #43.65 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #71.39 \fontsize #1.5 ". . . . ." }
    \line { \hspace #51.58 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #55.54 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #54.22 \fontsize #1.5 ". . . . . . . . . . . . . . . . . ." }
    \line { \hspace #25.16 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #42.33 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #21.19 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #47.62 \fontsize #1.5 ". . . . . . . . . . . . . . . . . . . . . . ." }
  }
  \hspace #-19.96
  \right-column {
    \null
    \null
    \null
    \null
    \null
    \null
    \null
    \italic \fontsize #0 "Exercices"
    \null
    \fontsize #1.5 "1–2"
    \fontsize #1.5 "3–6"
    \fontsize #1.5 "7–9"
    \fontsize #1.5 "10–15"
    \fontsize #1.5 "16–30"
    \fontsize #1.5 "31–36"
    \fontsize #1.5 "37–38"
    \null
    \fontsize #1.5 "39–44"
    \fontsize #1.5 "45–51"
    \fontsize #1.5 "52–54"
    \null
    \fontsize #1.5 "55–59"
    \fontsize #1.5 "60–67"
    \null
    \fontsize #1.5 "68–70"
    \null
    \fontsize #1.5 "71–83"
    \null
    \fontsize #1.5 "84–94"
    \null
    \null
    \fontsize #1.5 "95–103"
    \fontsize #1.5 "104–111"
    \fontsize #1.5 "112"
    \fontsize #1.5 "113–121"
    \null
    \fontsize #1.5 "122–145"
    \fontsize #1.5 "146–163"
    \fontsize #1.5 "164"
    \null
    \fontsize #1.5 "165–169"
  }
  \hspace #3.60
  \right-column {
    \fontsize #1.5 "III"
    \fontsize #1.5 "IV"
    \fontsize #1.5 "2"
    \fontsize #1.5 "2"
    \fontsize #1.5 "2"
    \fontsize #1.5 "3"
    \null
    \italic \fontsize #0 "Page"
    \fontsize #1.5 "4"
    \fontsize #1.5 "5"
    \fontsize #1.5 "7"
    \fontsize #1.5 "7"
    \fontsize #1.5 "8"
    \fontsize #1.5 "9"
    \fontsize #1.5 "11"
    \fontsize #1.5 "12"
    \fontsize #1.5 "13"
    \fontsize #1.5 "14"
    \fontsize #1.5 "15"
    \fontsize #1.5 "17"
    \fontsize #1.5 "18"
    \fontsize #1.5 "20"
    \fontsize #1.5 "21"
    \fontsize #1.5 "23"
    \fontsize #1.5 "24"
    \fontsize #1.5 "25"
    \fontsize #1.5 "25"
    \fontsize #1.5 "27"
    \fontsize #1.5 "28"
    \fontsize #1.5 "30"
    \fontsize #1.5 "31"
    \fontsize #1.5 "32"
    \fontsize #1.5 "34"
    \fontsize #1.5 "35"
    \fontsize #1.5 "36"
    \fontsize #1.5 "38"
    \fontsize #1.5 "40"
    \fontsize #1.5 "44"
    \fontsize #1.5 "46"
    \fontsize #1.5 "47"
    \fontsize #1.5 "48"
  }
}
}

%}
% facsimile only: begin
% ===== page -19 =====
\bookpart {
\markup \vspace #10.17
\noPageBreak
\euterpes-space "-11.65"
\markup \line { \hspace #1.82 \override #'(box-padding . 0) \box \override #'(baseline-skip . 3.23) \column {
  \line { \hspace #127.58 }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #1.52
  \line { \hspace #15.15 \override #'(line-width . 98.11) \justify-line { \fontsize #14 "Méthode" \fontsize #14 "Complète" } \raise #0 "" }
  \line { \null }
  \vspace #1.41
  \line { \hspace #53.50 \override #'(line-width . 21.40) \justify-line { "" \fontsize #3.5 "DE" "" } \raise #0 "" }
  \line { \null }
  \line { \hspace #30.49 \override #'(line-width . 67.42) \justify-line { \fontsize #15 "F" \fontsize #15 "L" \fontsize #15 "Û" \fontsize #15 "T" \fontsize #15 "E" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.40
  \line { \hspace #43.81 \override #'(line-width . 40.37) \justify-line { \bold \fontsize #5.5 "EN" \bold \fontsize #5.5 "HUIT" \bold \fontsize #5.5 "PARTIES" } \raise #0 "" }
  \line { \null }
  \line { \hspace #23.62 \override #'(line-width . 76.71) \justify-line { "" \line { \fontsize #3 "I." \fontsize #3 "Technique" \fontsize #3 "générale" \fontsize #3 "-" \fontsize #3 "II." \fontsize #3 "Des" \fontsize #3 "Signes" \fontsize #3 "d’agrément" } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #9.09 \override #'(line-width . 109.01) \justify-line { "" \line { \fontsize #3 "III." \fontsize #3 "Des" \fontsize #3 "coups" \fontsize #3 "de" \fontsize #3 "langue" \fontsize #3 "-" \fontsize #3 "IV." \fontsize #3 "Grands" \fontsize #3 "exercices" \fontsize #3 "journaliers" \fontsize #3 "de" \fontsize #3 "mécanisme" } "" } \raise #0 "" }
  \vspace #0.73
  \line { \hspace #13.13 \override #'(line-width . 100.93) \justify-line { "" \line { \fontsize #3 "V." \fontsize #3 "Etudes" \fontsize #3 "progressives" \fontsize #3 "-" \fontsize #3 "VI." \fontsize #3 "Douze" \fontsize #3 "grandes" \fontsize #3 "études" \fontsize #3 "de" \fontsize #3 "virtuosité" } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #30.89 \override #'(line-width . 64.60) \justify-line { "" \line { \fontsize #3 "VII." \fontsize #3 "Du" \fontsize #3 "Style" \fontsize #3 "-" \fontsize #3 "VIII." \fontsize #3 "Traits" \fontsize #3 "difficiles" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \hspace #55.52 \override #'(line-width . 15.75) \justify-line { "" \fontsize #3 "PAR" "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \vspace #1.10
  \line { \hspace #3.84 \override #'(line-width . 117.89) \justify-line { \fontsize #13.6 "TAFFANEL" \fontsize #7 "&" \fontsize #13.6 "GAUBERT" } \raise #0 "" }
  \line { \null }
  \vspace #0.40
  \line { \hspace #57.13 \draw-line #'(12.52 . 0) \raise #0 "" }
  \line { \null }
  \vspace #1.21
  \line { \hspace #45.43 \override #'(line-width . 36.34) \justify-line { "" \line { \fontsize #1 "Prix" \fontsize #1 "net" \fontsize #1 ":" \fontsize #1 "20" \fontsize #1 "fr." } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #59.80 \draw-line #'(7.43 . 0) \raise #0 "" }
  \line { \null }
  \vspace #0.20
  \line { \hspace #15.15 \override #'(line-width . 96.49) \justify-line { "" \line { \fontsize #2 "à" \fontsize #2 "Paris" \fontsize #2 "chez" \bold \fontsize #2 "ALPHONSE LEDUC," \fontsize #2 "Éditions" \fontsize #2 "Musicales," \fontsize #2 "3," \fontsize #2 "Rue" \fontsize #2 "de" \fontsize #2 "Grammont" } "" } \raise #0 "" }
  \line { \hspace #21.20 \override #'(line-width . 84.78) \justify-line { "" \line { \fontsize #-3 "Tous" \fontsize #-3 "droits" \fontsize #-3 "d’exécution," \fontsize #-3 "d’adaptation," \fontsize #-3 "de" \fontsize #-3 "reproduction" \fontsize #-3 "et" \fontsize #-3 "de" \fontsize #-3 "traduction" \fontsize #-3 "réservés" \fontsize #-3 "pour" \fontsize #-3 "tous" \fontsize #-3 "pays" } "" } \raise #0 "" }
  \line { \hspace #37.35 \override #'(line-width . 52.48) \justify-line { "" \line { \fontsize #-3 "Copyright" \fontsize #-3 "by" \fontsize #-3 "Alphonse" \fontsize #-3 "Leduc" \fontsize #-3 "et" \concat { \fontsize #-3 "C" \raise #0.7 \fontsize #-7 "ie" \fontsize #-3 "," } \fontsize #-3 "1923" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.60
  \line { \null }
} }
\noPageBreak
\markup \vspace #1.69
\noPageBreak
\euterpes-space "-2.1"
\markup \line { \hspace #3.03 \override #'(line-width . 36.74) \justify-line { \line { \concat { \italic \fontsize #1 "1" \raise #0.7 \italic \fontsize #-3 "ère" } \italic \fontsize #1 "Edition" \italic \fontsize #1 "(1923)" } "" } \hspace #43.21 \override #'(line-width . 43.60) \justify-line { "" \line { \italic \fontsize #1 "Prix" \italic \fontsize #1 "temporaire" \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "35" \italic \fontsize #1 "fr." } } \raise #0 "" }
}

% ===== page -15 =====
\bookpart {
\markup \vspace #17.84
\noPageBreak
\euterpes-space "19.74"
\markup \line { \hspace #31.29 \override #'(line-width . 57.89) \justify-line { \fontsize #7.2 "MÉTHODE" \fontsize #7.2 "COMPLÈTE" } \raise #0 "" }
\noPageBreak
\markup \vspace #5.09
\noPageBreak
\euterpes-space "4.29"
\markup \line { \hspace #47.52 \override #'(line-width . 25.35) \justify-line { \fontsize #7.2 "DE" \fontsize #7.2 "FLÛTE" } \raise #0 "" }
}

% ===== page -13 =====
\bookpart {
\markup \vspace #10.17
\noPageBreak
\euterpes-space "-11.65"
\markup \line { \hspace #1.82 \override #'(box-padding . 0) \box \override #'(baseline-skip . 3.23) \column {
  \line { \hspace #127.58 }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #1.52
  \line { \hspace #15.15 \override #'(line-width . 98.11) \justify-line { \fontsize #14 "Méthode" \fontsize #14 "Complète" } \raise #0 "" }
  \line { \null }
  \vspace #1.41
  \line { \hspace #53.50 \override #'(line-width . 21.40) \justify-line { "" \fontsize #3.5 "DE" "" } \raise #0 "" }
  \line { \null }
  \line { \hspace #30.49 \override #'(line-width . 67.42) \justify-line { \fontsize #15 "F" \fontsize #15 "L" \fontsize #15 "Û" \fontsize #15 "T" \fontsize #15 "E" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.40
  \line { \hspace #43.81 \override #'(line-width . 40.37) \justify-line { \bold \fontsize #5.5 "EN" \bold \fontsize #5.5 "HUIT" \bold \fontsize #5.5 "PARTIES" } \raise #0 "" }
  \line { \null }
  \line { \hspace #23.62 \override #'(line-width . 76.71) \justify-line { "" \line { \fontsize #3 "I." \fontsize #3 "Technique" \fontsize #3 "générale" \fontsize #3 "-" \fontsize #3 "II." \fontsize #3 "Des" \fontsize #3 "Signes" \fontsize #3 "d’agrément" } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #9.09 \override #'(line-width . 109.01) \justify-line { "" \line { \fontsize #3 "III." \fontsize #3 "Des" \fontsize #3 "coups" \fontsize #3 "de" \fontsize #3 "langue" \fontsize #3 "-" \fontsize #3 "IV." \fontsize #3 "Grands" \fontsize #3 "exercices" \fontsize #3 "journaliers" \fontsize #3 "de" \fontsize #3 "mécanisme" } "" } \raise #0 "" }
  \vspace #0.73
  \line { \hspace #13.13 \override #'(line-width . 100.93) \justify-line { "" \line { \fontsize #3 "V." \fontsize #3 "Etudes" \fontsize #3 "progressives" \fontsize #3 "-" \fontsize #3 "VI." \fontsize #3 "Douze" \fontsize #3 "grandes" \fontsize #3 "études" \fontsize #3 "de" \fontsize #3 "virtuosité" } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #30.89 \override #'(line-width . 64.60) \justify-line { "" \line { \fontsize #3 "VII." \fontsize #3 "Du" \fontsize #3 "Style" \fontsize #3 "-" \fontsize #3 "VIII." \fontsize #3 "Traits" \fontsize #3 "difficiles" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \hspace #55.52 \override #'(line-width . 15.75) \justify-line { "" \fontsize #3 "PAR" "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \vspace #1.10
  \line { \hspace #3.84 \override #'(line-width . 117.89) \justify-line { \fontsize #13.6 "TAFFANEL" \fontsize #7 "&" \fontsize #13.6 "GAUBERT" } \raise #0 "" }
  \line { \null }
  \vspace #0.40
  \line { \hspace #57.13 \draw-line #'(12.52 . 0) \raise #0 "" }
  \line { \null }
  \vspace #1.21
  \line { \hspace #45.43 \override #'(line-width . 36.34) \justify-line { "" \line { \fontsize #1 "Prix" \fontsize #1 "net" \fontsize #1 ":" \fontsize #1 "20" \fontsize #1 "fr." } "" } \raise #0 "" }
  \vspace #0.81
  \line { \hspace #59.80 \draw-line #'(7.43 . 0) \raise #0 "" }
  \line { \null }
  \vspace #0.20
  \line { \hspace #15.15 \override #'(line-width . 96.49) \justify-line { "" \line { \fontsize #2 "à" \fontsize #2 "Paris" \fontsize #2 "chez" \bold \fontsize #2 "ALPHONSE LEDUC," \fontsize #2 "Éditions" \fontsize #2 "Musicales," \fontsize #2 "3," \fontsize #2 "Rue" \fontsize #2 "de" \fontsize #2 "Grammont" } "" } \raise #0 "" }
  \line { \hspace #21.20 \override #'(line-width . 84.78) \justify-line { "" \line { \fontsize #-3 "Tous" \fontsize #-3 "droits" \fontsize #-3 "d’exécution," \fontsize #-3 "d’adaptation," \fontsize #-3 "de" \fontsize #-3 "reproduction" \fontsize #-3 "et" \fontsize #-3 "de" \fontsize #-3 "traduction" \fontsize #-3 "réservés" \fontsize #-3 "pour" \fontsize #-3 "tous" \fontsize #-3 "pays" } "" } \raise #0 "" }
  \line { \hspace #37.35 \override #'(line-width . 52.48) \justify-line { "" \line { \fontsize #-3 "Copyright" \fontsize #-3 "by" \fontsize #-3 "Alphonse" \fontsize #-3 "Leduc" \fontsize #-3 "et" \concat { \fontsize #-3 "C" \raise #0.7 \fontsize #-7 "ie" \fontsize #-3 "," } \fontsize #-3 "1923" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.60
  \line { \null }
} }
\noPageBreak
\markup \vspace #1.82
\noPageBreak
\euterpes-space "-2.1"
\markup \line { \hspace #3.03 \override #'(line-width . 36.74) \justify-line { \line { \concat { \italic \fontsize #1 "1" \raise #0.7 \italic \fontsize #-3 "ère" } \italic \fontsize #1 "Edition" \italic \fontsize #1 "(1923)" } "" } \hspace #43.21 \override #'(line-width . 43.60) \justify-line { "" \line { \italic \fontsize #1 "Prix" \italic \fontsize #1 "temporaire" \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "." \italic \fontsize #1 "35" \italic \fontsize #1 "fr." } } \raise #0 "" }
}

% ===== page -11 =====
\bookpart {
\euterpes-space "3.15"
\markup \line { \hspace #112.44 \override #'(line-width . 15.34) \justify-line { "" "V" } \raise #0 "" }
\noPageBreak
\markup \vspace #5.98
\noPageBreak
\euterpes-space "-2.41"
\markup \line { \hspace #4.89 \override #'(box-padding . 0) \box \override #'(baseline-skip . 3.23) \column {
  \line { \hspace #121.68 }
  \line { \null }
  \vspace #0.84
  \line { \hspace #9.09 \override #'(line-width . 26.16) \justify-line { "" \bold \fontsize #-1 "CONSERVATOIRE NATIONAL" "" } \raise #0 "" }
  \line { \hspace #9.09 \override #'(line-width . 26.16) \justify-line { "" \bold \fontsize #-1 "DE MUSIQUE" "" } \raise #0 "" }
  \line { \hspace #9.09 \override #'(line-width . 26.16) \justify-line { "" \bold \fontsize #-1 "ET DE DÉCLAMATION" "" } \hspace #46.28 \override #'(line-width . 18.57) \justify-line { \line { "Le" \concat { "1" \raise #0.7 \fontsize #-4 "er" } "Juillet" "1923" } "" } \raise #0 "" }
  \line { \hspace #19.34 \draw-line #'(5.25 . 0) \raise #0 "" }
  \line { \hspace #9.09 \override #'(line-width . 26.16) \justify-line { "" \line { \italic \fontsize #-3 "LE" \italic \fontsize #-3 "DIRECTEUR" } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.69
  \line { \hspace #36.06 \override #'(line-width . 22.45) \justify-line { \line { \fontsize #1.5 "Mon" \fontsize #1.5 "Cher" \fontsize #1.5 "Ami," } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.40
  \line { \hspace #42.36 \override #'(line-width . 69.85) \justify-line { \fontsize #1.5 "Voici" \fontsize #1.5 "un" \fontsize #1.5 "bel" \fontsize #1.5 "ouvrage," \fontsize #1.5 "que" \fontsize #1.5 "j’ai" \fontsize #1.5 "lu" \fontsize #1.5 "avec" \fontsize #1.5 "le" \fontsize #1.5 "plus" \fontsize #1.5 "vif" \fontsize #1.5 "intérêt." } \raise #0 "" }
  \vspace #1.53
  \line { \hspace #41.95 \override #'(line-width . 70.09) \justify-line { \fontsize #1.5 "En" \fontsize #1.5 "terminant" \fontsize #1.5 "cette" \fontsize #1.5 "méthode" \fontsize #1.5 "laissée" \fontsize #1.5 "inachevée" \fontsize #1.5 "par" \fontsize #1.5 "Paul" } \raise #0 "" }
  \vspace #0.69
  \line { \hspace #21.20 \override #'(line-width . 90.76) \justify-line { \fontsize #1.5 "Taffanel," \fontsize #1.5 "vous" \fontsize #1.5 "avez" \fontsize #1.5 "réalisé" \fontsize #1.5 "la" \fontsize #1.5 "collaboration" \fontsize #1.5 "de" \fontsize #1.5 "deux" \fontsize #1.5 "générations," \fontsize #1.5 "en" \fontsize #1.5 "la" } \raise #0 "" }
  \vspace #0.61
  \line { \hspace #21.04 \override #'(line-width . 61.69) \justify-line { \fontsize #1.5 "personne" \fontsize #1.5 "de" \fontsize #1.5 "leurs" \fontsize #1.5 "représentants" \fontsize #1.5 "les" \fontsize #1.5 "plus" \fontsize #1.5 "éminents." } \raise #0 "" }
  \vspace #1.29
  \line { \hspace #41.95 \override #'(line-width . 69.60) \justify-line { \fontsize #1.5 "Ce" \fontsize #1.5 "que" \fontsize #1.5 "fût" \fontsize #1.5 "Taffanel," \fontsize #1.5 "le" \fontsize #1.5 "plus" \fontsize #1.5 "grand" \fontsize #1.5 "flûtiste" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "temps," } \raise #0 "" }
  \vspace #0.65
  \line { \hspace #20.88 \override #'(line-width . 90.68) \justify-line { \fontsize #1.5 "grand" \fontsize #1.5 "musicien" \fontsize #1.5 "également," \fontsize #1.5 "et" \fontsize #1.5 "grand" \fontsize #1.5 "Chef" \fontsize #1.5 "d’Orchestre," \fontsize #1.5 "vous" \fontsize #1.5 "l’êtes" \fontsize #1.5 "aujourd’hui." } \raise #0 "" }
  \vspace #1.29
  \line { \hspace #41.95 \override #'(line-width . 69.52) \justify-line { \fontsize #1.5 "Ces" \fontsize #1.5 "deux" \fontsize #1.5 "noms," \fontsize #1.5 "celui" \fontsize #1.5 "de" \fontsize #1.5 "votre" \fontsize #1.5 "maître" \fontsize #1.5 "et" \fontsize #1.5 "le" \fontsize #1.5 "vôtre," \fontsize #1.5 "inscrits" } \raise #0 "" }
  \vspace #0.69
  \line { \hspace #20.72 \override #'(line-width . 72.67) \justify-line { \fontsize #1.5 "en" \fontsize #1.5 "tête" \fontsize #1.5 "de" \fontsize #1.5 "cet" \fontsize #1.5 "ouvrage," \fontsize #1.5 "lui" \fontsize #1.5 "donne" \fontsize #1.5 "une" \fontsize #1.5 "autorité" \fontsize #1.5 "exceptionnelle." } \raise #0 "" }
  \vspace #1.33
  \line { \hspace #41.39 \override #'(line-width . 69.85) \justify-line { \fontsize #1.5 "Permettez-moi" \fontsize #1.5 "d’en" \fontsize #1.5 "citer" \fontsize #1.5 "un" \fontsize #1.5 "troisième," \fontsize #1.5 "pour" \fontsize #1.5 "vous" \fontsize #1.5 "dire," \fontsize #1.5 "en" } \raise #0 "" }
  \vspace #0.73
  \line { \hspace #20.56 \override #'(line-width . 90.44) \justify-line { \fontsize #1.5 "qualité" \fontsize #1.5 "de" \fontsize #1.5 "petit-fils" \fontsize #1.5 "de" \fontsize #1.5 "Louis" \fontsize #1.5 "Dorus," \fontsize #1.5 "combien" \fontsize #1.5 "celui-ci" \fontsize #1.5 "eût" \fontsize #1.5 "été" \fontsize #1.5 "fier" \fontsize #1.5 "de" \fontsize #1.5 "l’œuvre" } \raise #0 "" }
  \vspace #0.69
  \line { \hspace #20.56 \override #'(line-width . 90.44) \justify-line { \fontsize #1.5 "réalisée" \fontsize #1.5 "par" \fontsize #1.5 "son" \fontsize #1.5 "élève" \fontsize #1.5 "si" \fontsize #1.5 "cher," \fontsize #1.5 "Paul" \fontsize #1.5 "Taffanel," \fontsize #1.5 "et" \fontsize #1.5 "par" \fontsize #1.5 "vous," \fontsize #1.5 "qui" \fontsize #1.5 "continuez" } \raise #0 "" }
  \vspace #0.61
  \line { \hspace #20.39 \override #'(line-width . 35.85) \justify-line { \fontsize #1.5 "aujourd’hui" \fontsize #1.5 "son" \fontsize #1.5 "enseignement." } \raise #0 "" }
  \vspace #1.41
  \line { \hspace #40.90 \override #'(line-width . 70.09) \justify-line { \fontsize #1.5 "Recevez," \fontsize #1.5 "mon" \fontsize #1.5 "cher" \fontsize #1.5 "ami," \fontsize #1.5 "toutes" \fontsize #1.5 "mes" \fontsize #1.5 "félicitations" \fontsize #1.5 "et" \fontsize #1.5 "l’assu-" } \raise #0 "" }
  \vspace #0.61
  \line { \hspace #20.39 \override #'(line-width . 39.40) \justify-line { \fontsize #1.5 "rance" \fontsize #1.5 "de" \fontsize #1.5 "mes" \fontsize #1.5 "sentiments" \fontsize #1.5 "dévoués." } \raise #0 "" }
  \line { \null }
  \line { \null }
  \vspace #0.20
  \line { \hspace #73.85 \override #'(line-width . 22.45) \justify-line { \line { \concat { \fontsize #2 "H" "ENRI" } \fontsize #2 "RABAUD." } "" } \raise #0 "" }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \line { \null }
  \vspace #0.61
  \line { \null }
} }
\noPageBreak
\markup \vspace #1.61
\noPageBreak
\euterpes-space "2.06"
\markup \line { \hspace #15.15 \override #'(line-width . 97.06) \justify-line { \fontsize #-2 "Lettre" \fontsize #-2 "de" \fontsize #-2 "Monsieur" \concat { \fontsize #-2 "H" \fontsize #-4 "ENRI" } \fontsize #-2 "RABAUD," \fontsize #-2 "Membre" \fontsize #-2 "de" \fontsize #-2 "l’Institut," \fontsize #-2 "Directeur" \fontsize #-2 "du" \fontsize #-2 "Conservatoire" \fontsize #-2 "National" \fontsize #-2 "de" \fontsize #-2 "Musique," } \raise #0 "" }
\noPageBreak
\euterpes-space "0.11"
\markup \line { \hspace #26.85 \override #'(line-width . 73.64) \justify-line { \fontsize #-2 "à" \fontsize #-2 "Monsieur" \concat { \fontsize #-2 "P" \fontsize #-4 "HILIPPE" } \fontsize #-2 "GAUBERT," \fontsize #-2 "Professeur" \fontsize #-2 "au" \fontsize #-2 "Conservatoire" \fontsize #-2 "National" \fontsize #-2 "de" \fontsize #-2 "Musique" } \raise #0 "" }
}

% ===== page -9 =====
\bookpart {
\markup \vspace #2.01
\noPageBreak
\euterpes-space "3.74"
\markup \line { \hspace #112.44 \override #'(line-width . 13.57) \justify-line { "" \fontsize #-1 "VII" } \raise #0 "" }
\noPageBreak
\markup \vspace #6.65
\noPageBreak
\euterpes-space "6.42"
\markup \line { \hspace #44.21 \override #'(line-width . 43.04) \justify-line { "" \line { \fontsize #3 "PRÉFACE" \fontsize #3 "DES" \fontsize #3 "EDITEURS" } "" } \raise #0 "" }
\noPageBreak
\markup \vspace #8.24
\noPageBreak
\euterpes-space "7.79"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "La" \fontsize #1 "Méthode" \fontsize #1 "complète" \fontsize #1 "de" \fontsize #1 "Flûte" \fontsize #1 "de" \bold \fontsize #1 "TAFFANEL-GAUBERT" \fontsize #1 "est" \fontsize #1 "l’œuvre" \fontsize #1 "d’une" \fontsize #1 "collaboration" \fontsize #1 "qui" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.77"
\markup \line { \hspace #5.05 \override #'(line-width . 34.72) \justify-line { \fontsize #1 "associe" \fontsize #1 "deux" \fontsize #1 "noms" \fontsize #1 "célèbres." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Illustre" \fontsize #1 "virtuose," \fontsize #1 "professeur" \fontsize #1 "émérite" \fontsize #1 "au" \fontsize #1 "Conservatoire" \fontsize #1 "National" \fontsize #1 "de" \fontsize #1 "Musique," \fontsize #1 "Chef" \fontsize #1 "d’Orchestre" \fontsize #1 "de" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.85"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "la" \fontsize #1 "Société" \fontsize #1 "des" \fontsize #1 "Concerts" \fontsize #1 "du" \fontsize #1 "Conservatoire" \fontsize #1 "et" \fontsize #1 "du" \fontsize #1 "Théâtre" \fontsize #1 "National" \fontsize #1 "de" \fontsize #1 "l’Opéra," \fontsize #1 "Paul" \fontsize #1 "Taffanel" \fontsize #1 "a-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.17"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "vait" \fontsize #1 "poussé" \fontsize #1 "jusqu’à" \fontsize #1 "ses" \fontsize #1 "dernières" \fontsize #1 "limites" \fontsize #1 "l’art" \fontsize #1 "de" \fontsize #1 "l’exécution." \fontsize #1 "Pour" \fontsize #1 "lui," \fontsize #1 "la" \fontsize #1 "technique" \fontsize #1 "n’avait" \fontsize #1 "plus" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "de" \fontsize #1 "secret." \fontsize #1 "Esprit" \fontsize #1 "d’une" \fontsize #1 "haute" \fontsize #1 "culture" \fontsize #1 "générale," \fontsize #1 "il" \fontsize #1 "avait" \fontsize #1 "à" \fontsize #1 "l’exemple" \fontsize #1 "du" \fontsize #1 "grand" \fontsize #1 "violoniste" \fontsize #1 "Baillot," } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "profondément" \fontsize #1 "médité" \fontsize #1 "sur" \fontsize #1 "les" \fontsize #1 "problèmes" \fontsize #1 "de" \fontsize #1 "l’esthétique," \fontsize #1 "et" \fontsize #1 "rêvé" \fontsize #1 "d’écrire" \fontsize #1 "un" \fontsize #1 "traité" \fontsize #1 "de" \concat { \fontsize #1 "“" \bold \italic \fontsize #1 "L’A" \bold \italic \fontsize #-1 "RT" } \bold \italic \fontsize #-1 "DE LA" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 106.18) \justify-line { \concat { \bold \italic \fontsize #1 "F" \bold \italic \fontsize #-1 "LÛTE" \fontsize #1 "”" } \fontsize #1 "qui" \fontsize #1 "eût" \fontsize #1 "été" \fontsize #1 "pour" \fontsize #1 "les" \fontsize #1 "flûtistes" \fontsize #1 "ce" \fontsize #1 "qu’est" \concat { \fontsize #1 "“" \bold \italic \fontsize #1 "L’A" \bold \italic \fontsize #-1 "RT" } \bold \italic \fontsize #-1 "DU" \concat { \bold \italic \fontsize #1 "V" \bold \italic \fontsize #-1 "IOLON" \fontsize #1 "”" } \fontsize #1 "pour" \fontsize #1 "les" \fontsize #1 "violonistes." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Il" \fontsize #1 "mourut" \fontsize #1 "sans" \fontsize #1 "avoir" \fontsize #1 "eu" \fontsize #1 "le" \fontsize #1 "temps" \fontsize #1 "de" \fontsize #1 "terminer" \fontsize #1 "le" \fontsize #1 "monument" \fontsize #1 "qu’il" \fontsize #1 "projetait." \fontsize #1 "Il" \fontsize #1 "laissait" \fontsize #1 "aussi" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "inachevée" \fontsize #1 "une" \fontsize #1 "autre" \fontsize #1 "tâche" \fontsize #1 "capitale" \fontsize #1 "qui" \fontsize #1 "lui" \fontsize #1 "tenait" \fontsize #1 "également" \fontsize #1 "à" \fontsize #1 "cœur:" \fontsize #1 "l’article" \fontsize #1 "qu’on" \fontsize #1 "lui" \fontsize #1 "avait" \fontsize #1 "de-" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "mandé" \fontsize #1 "pour" \fontsize #1 "le" \fontsize #1 "grand" \fontsize #1 "ouvrage" \fontsize #1 "entrepris" \fontsize #1 "par" \fontsize #1 "A." \fontsize #1 "Lavignac:" \concat { \fontsize #1 "“" \bold \italic \fontsize #1 "E" \bold \italic \fontsize #-1 "NCYCLOPEDIE" } \bold \italic \fontsize #-1 "DE LA" \concat { \bold \italic \fontsize #1 "M" \bold \italic \fontsize #-1 "USIQUE" } \bold \italic \fontsize #-1 "ET" \concat { \bold \italic \fontsize #1 "D" \bold \italic \fontsize #-1 "ICTIONNAIRE" } } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 24.39) \justify-line { \bold \italic \fontsize #-1 "DU" \concat { \bold \italic \fontsize #1 "C" \bold \italic \fontsize #-1 "ONSERVATOIRE" \fontsize #1 "”." } } \raise #0 "" }
\noPageBreak
\euterpes-space "1.17"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Les" \fontsize #1 "deux" \fontsize #1 "disciples" \fontsize #1 "de" \fontsize #1 "prédilection" \fontsize #1 "de" \fontsize #1 "Taffanel" \fontsize #1 "prirent," \fontsize #1 "avec" \fontsize #1 "une" \fontsize #1 "piété" \fontsize #1 "filiale," \fontsize #1 "la" \fontsize #1 "suite" \fontsize #1 "des" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "travaux" \fontsize #1 "que" \fontsize #1 "la" \fontsize #1 "mort" \fontsize #1 "avait" \fontsize #1 "brutalement" \fontsize #1 "interrompus" \fontsize #1 "et" \fontsize #1 "s’attachèrent" \fontsize #1 "à" \fontsize #1 "perpétuer" \fontsize #1 "la" \fontsize #1 "tradition" \fontsize #1 "du" \fontsize #1 "maître" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.05 \override #'(line-width . 9.04) \justify-line { \fontsize #1 "disparu." "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Tandis" \fontsize #1 "que" \fontsize #1 "Louis" \fontsize #1 "Fleury," \fontsize #1 "à" \fontsize #1 "qui" \fontsize #1 "son" \fontsize #1 "talent," \fontsize #1 "ses" \fontsize #1 "études" \fontsize #1 "spéciales" \fontsize #1 "et" \fontsize #1 "son" \fontsize #1 "inlassable" \fontsize #1 "labeur" \fontsize #1 "confè-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "rent" \fontsize #1 "des" \fontsize #1 "titres" \fontsize #1 "qui" \fontsize #1 "le" \fontsize #1 "désignaient" \fontsize #1 "plus" \fontsize #1 "particulièrement" \fontsize #1 "pour" \fontsize #1 "cette" \fontsize #1 "tâche," \fontsize #1 "se" \fontsize #1 "chargeait" \fontsize #1 "de" \fontsize #1 "l’article" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.05 \override #'(line-width . 117.24) \justify-line { \fontsize #1 "sur" \fontsize #1 "la" \fontsize #1 "flûte" \fontsize #1 "pour" \fontsize #1 "l’Encyclopédie," \fontsize #1 "Philippe" \fontsize #1 "Gaubert" \fontsize #1 "assumait" \fontsize #1 "la" \fontsize #1 "mise" \fontsize #1 "en" \fontsize #1 "œuvre" \fontsize #1 "de" \fontsize #1 "la" \fontsize #1 "Méthode." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Philippe" \fontsize #1 "Gaubert" \fontsize #1 "s’est" \fontsize #1 "rapidement" \fontsize #1 "élevé" \fontsize #1 "au" \fontsize #1 "niveau" \fontsize #1 "de" \fontsize #1 "son" \fontsize #1 "maître." \fontsize #1 "Il" \fontsize #1 "lui" \fontsize #1 "a" \fontsize #1 "succédé" \fontsize #1 "comme" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "professeur" \fontsize #1 "de" \fontsize #1 "flûte" \fontsize #1 "au" \fontsize #1 "Conservatoire," \fontsize #1 "comme" \fontsize #1 "Chef" \fontsize #1 "d’Orchestre" \fontsize #1 "de" \fontsize #1 "la" \fontsize #1 "Société" \fontsize #1 "des" \fontsize #1 "Concerts" \fontsize #1 "et" \fontsize #1 "de" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 95.28) \justify-line { \fontsize #1 "l’Opéra" \fontsize #1 "et" \fontsize #1 "il" \fontsize #1 "a" \fontsize #1 "affirmé," \fontsize #1 "dans" \fontsize #1 "ces" \fontsize #1 "postes" \fontsize #1 "éminents," \fontsize #1 "une" \fontsize #1 "indiscutable" \fontsize #1 "autorité." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Prix" \fontsize #1 "de" \fontsize #1 "Rome," \fontsize #1 "compositeur" \fontsize #1 "universellement" \fontsize #1 "réputé," \fontsize #1 "il" \fontsize #1 "a" \fontsize #1 "apporté" \fontsize #1 "à" \fontsize #1 "l’œuvre" \fontsize #1 "commune" \fontsize #1 "l’inestimable" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.09"
\markup \line { \hspace #5.05 \override #'(line-width . 41.42) \justify-line { \fontsize #1 "activité" \fontsize #1 "de" \fontsize #1 "ses" \fontsize #1 "facultés" \fontsize #1 "créatrices." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.85"
\markup \line { \hspace #9.90 \override #'(line-width . 78.73) \justify-line { \fontsize #1 "L’origine" \fontsize #1 "de" \fontsize #1 "la" \fontsize #1 "collaboration" \fontsize #1 "remonte" \fontsize #1 "à" \fontsize #1 "une" \fontsize #1 "date" \fontsize #1 "déjà" \fontsize #1 "lointaine." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Pendant" \fontsize #1 "toute" \fontsize #1 "la" \fontsize #1 "durée" \fontsize #1 "de" \fontsize #1 "sa" \fontsize #1 "longue" \fontsize #1 "carrière," \fontsize #1 "Paul" \fontsize #1 "Taffanel" \fontsize #1 "poursuivant" \fontsize #1 "son" \fontsize #1 "dessein," \fontsize #1 "n’avait" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 121.76) \justify-line { \fontsize #1 "cessé" \fontsize #1 "d’amasser" \fontsize #1 "les" \fontsize #1 "matériaux" \fontsize #1 "d’un" \fontsize #1 "vaste" \fontsize #1 "traité" \fontsize #1 "où" \fontsize #1 "devaient" \fontsize #1 "se" \fontsize #1 "trouver" \fontsize #1 "réunies," \fontsize #1 "dans" \fontsize #1 "une" \fontsize #1 "synthèse" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.05 \override #'(line-width . 119.50) \justify-line { \fontsize #1 "complète," \fontsize #1 "toutes" \fontsize #1 "les" \fontsize #1 "connaissances" \fontsize #1 "historiques," \fontsize #1 "théoriques" \fontsize #1 "et" \fontsize #1 "pratiques" \fontsize #1 "qui" \fontsize #1 "se" \fontsize #1 "rapportent" \fontsize #1 "à" \fontsize #1 "la" \fontsize #1 "flûte." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #9.90 \override #'(line-width . 116.92) \justify-line { \fontsize #1 "Au" \fontsize #1 "cours" \fontsize #1 "de" \fontsize #1 "cette" \fontsize #1 "patiente" \fontsize #1 "et" \fontsize #1 "minutieuse" \fontsize #1 "préparation" \fontsize #1 "il" \fontsize #1 "faisait" \fontsize #1 "à" \fontsize #1 "tout" \fontsize #1 "moment" \fontsize #1 "appel" \fontsize #1 "au" \fontsize #1 "concours" } \raise #0 "" }
\noPageBreak
\markup \vspace #3.69
\noPageBreak
\euterpes-space "3.36"
\markup \line { \hspace #60.36 \override #'(line-width . 10.50) \justify-line { "" \line { \fontsize #-2 "A.L." \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% ===== page -8 =====
\bookpart {
\markup \vspace #1.83
\noPageBreak
\euterpes-space "3.54"
\markup \line { \hspace #3.03 \override #'(line-width . 12.52) \justify-line { \fontsize #-1 "VIII" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #2.88
\noPageBreak
\euterpes-space "2.61"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "jeune" \fontsize #1.5 "disciple," \fontsize #1.5 "pour" \fontsize #1.5 "se" \fontsize #1.5 "rendre" \fontsize #1.5 "compte" \fontsize #1.5 "de" \fontsize #1.5 "la" \fontsize #1.5 "valeur" \fontsize #1.5 "des" \fontsize #1.5 "traits" \fontsize #1.5 "et" \fontsize #1.5 "des" \fontsize #1.5 "exemples," \fontsize #1.5 "au" \fontsize #1.5 "fur" \fontsize #1.5 "et" \fontsize #1.5 "à" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.73"
\markup \line { \hspace #3.03 \override #'(line-width . 34.72) \justify-line { \fontsize #1.5 "mesure" \fontsize #1.5 "qu’il" \fontsize #1.5 "les" \fontsize #1.5 "crayonnait." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "Assistant" \fontsize #1.5 "ainsi," \fontsize #1.5 "en" \fontsize #1.5 "quelque" \fontsize #1.5 "sorte" \fontsize #1.5 "au" \fontsize #1.5 "jour" \fontsize #1.5 "le" \fontsize #1.5 "jour," \fontsize #1.5 "à" \fontsize #1.5 "l’éclosion" \fontsize #1.5 "des" \fontsize #1.5 "idées" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "maître," \fontsize #1.5 "Philippe" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 98.91) \justify-line { \fontsize #1.5 "Gaubert" \fontsize #1.5 "en" \fontsize #1.5 "a" \fontsize #1.5 "connu," \fontsize #1.5 "dès" \fontsize #1.5 "l’origine," \fontsize #1.5 "le" \fontsize #1.5 "sens" \fontsize #1.5 "exact" \fontsize #1.5 "et" \fontsize #1.5 "l’enchainement" \fontsize #1.5 "logique." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "Le" \fontsize #1.5 "plan" \fontsize #1.5 "fut" \fontsize #1.5 "fixé" \fontsize #1.5 "à" \fontsize #1.5 "peu" \fontsize #1.5 "près" \fontsize #1.5 "définitivement" \fontsize #1.5 "dans" \fontsize #1.5 "les" \fontsize #1.5 "dernières" \fontsize #1.5 "années" \fontsize #1.5 "de" \fontsize #1.5 "la" \fontsize #1.5 "vie" \fontsize #1.5 "de" \fontsize #1.5 "Taffanel," } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 68.23) \justify-line { \fontsize #1.5 "qui" \fontsize #1.5 "disparut" \fontsize #1.5 "en" \fontsize #1.5 "laissant" \fontsize #1.5 "les" \fontsize #1.5 "matériaux" \fontsize #1.5 "à" \fontsize #1.5 "pied" \fontsize #1.5 "d’œuvre." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "Documents," \fontsize #1.5 "conseils," \fontsize #1.5 "énonciations" \fontsize #1.5 "de" \fontsize #1.5 "théories" \fontsize #1.5 "générales" \fontsize #1.5 "ou" \fontsize #1.5 "de" \fontsize #1.5 "règles" \fontsize #1.5 "particulières," \fontsize #1.5 "leçons" \fontsize #1.5 "écri-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.38"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "tes" \fontsize #1.5 "ou" \fontsize #1.5 "esquissées," \fontsize #1.5 "projets" \fontsize #1.5 "d’exercices" \fontsize #1.5 "et" \fontsize #1.5 "d’études," \fontsize #1.5 "travaux" \fontsize #1.5 "terminés" \fontsize #1.5 "ou" \fontsize #1.5 "simplement" \fontsize #1.5 "ébauchés," \fontsize #1.5 "nom-" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "breux" \fontsize #1.5 "textes" \fontsize #1.5 "de" \fontsize #1.5 "musique," \fontsize #1.5 "presque" \fontsize #1.5 "tous" \fontsize #1.5 "les" \fontsize #1.5 "éléments" \fontsize #1.5 "étaient" \fontsize #1.5 "réunis." \fontsize #1.5 "Philippe" \fontsize #1.5 "Gaubert" \fontsize #1.5 "eut" \fontsize #1.5 "à" \fontsize #1.5 "mettre" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #3.03 \override #'(line-width . 54.10) \justify-line { \fontsize #1.5 "au" \fontsize #1.5 "point," \fontsize #1.5 "de" \fontsize #1.5 "sa" \fontsize #1.5 "main," \fontsize #1.5 "la" \fontsize #1.5 "rédaction" \fontsize #1.5 "définitive." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.73"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "S’inspirant" \fontsize #1.5 "des" \fontsize #1.5 "principes" \fontsize #1.5 "pédagogiques" \fontsize #1.5 "et" \fontsize #1.5 "des" \fontsize #1.5 "pures" \fontsize #1.5 "traditions" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "illustre" \fontsize #1.5 "maître," \fontsize #1.5 "il" \fontsize #1.5 "éleva" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "pierre" \fontsize #1.5 "à" \fontsize #1.5 "pierre" \fontsize #1.5 "l’édifice" \fontsize #1.5 "dont" \fontsize #1.5 "il" \fontsize #1.5 "connaissait" \fontsize #1.5 "d’avance" \fontsize #1.5 "la" \fontsize #1.5 "structure" \fontsize #1.5 "et" \fontsize #1.5 "l’ordonnance." \fontsize #1.5 "Il" \fontsize #1.5 "le" \fontsize #1.5 "dota" \fontsize #1.5 "d’un" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.30"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "nombre" \fontsize #1.5 "considérable" \fontsize #1.5 "de" \fontsize #1.5 "leçons" \fontsize #1.5 "nouvelles" \fontsize #1.5 "et" \fontsize #1.5 "le" \fontsize #1.5 "complèta" \fontsize #1.5 "en" \fontsize #1.5 "écrivant" \fontsize #1.5 "des" \fontsize #1.5 "exercices" \fontsize #1.5 "et" \fontsize #1.5 "des" \fontsize #1.5 "études" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #3.03 \override #'(line-width . 64.19) \justify-line { \fontsize #1.5 "qui" \fontsize #1.5 "constituent" \fontsize #1.5 "des" \fontsize #1.5 "œuvres" \fontsize #1.5 "entièrement" \fontsize #1.5 "originales." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "La" \fontsize #1.5 "Méthode" \fontsize #1.5 "complète" \fontsize #1.5 "de" \bold \fontsize #1.5 "TAFFANEL - GAUBERT" \fontsize #1.5 "est" \fontsize #1.5 "donc" \fontsize #1.5 "une" \fontsize #1.5 "véritable" \fontsize #1.5 "Encyclopédie" \fontsize #1.5 "pra-" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "tique" \fontsize #1.5 "de" \fontsize #1.5 "la" \fontsize #1.5 "flûte." \fontsize #1.5 "Elle" \fontsize #1.5 "est," \fontsize #1.5 "au" \fontsize #1.5 "point" \fontsize #1.5 "de" \fontsize #1.5 "vue" \fontsize #1.5 "de" \fontsize #1.5 "l’étude" \fontsize #1.5 "de" \fontsize #1.5 "l’instrument," \fontsize #1.5 "absolument" \fontsize #1.5 "complète" \fontsize #1.5 "et" \fontsize #1.5 "ne" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "se" \fontsize #1.5 "contente" \fontsize #1.5 "pas," \fontsize #1.5 "comme" \fontsize #1.5 "“L’Art" \fontsize #1.5 "du" \fontsize #1.5 "Violon”," \fontsize #1.5 "demeuré" \fontsize #1.5 "inachevé," \fontsize #1.5 "de" \fontsize #1.5 "Baillot," \fontsize #1.5 "de" \fontsize #1.5 "rester" \fontsize #1.5 "dans" \fontsize #1.5 "le" \fontsize #1.5 "domaine" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "de" \fontsize #1.5 "la" \fontsize #1.5 "Théorie" \fontsize #1.5 "supèrieure." \fontsize #1.5 "Rigoureusement" \fontsize #1.5 "progressive," \fontsize #1.5 "elle" \fontsize #1.5 "prend" \fontsize #1.5 "l’élève" \fontsize #1.5 "dès" \fontsize #1.5 "le" \fontsize #1.5 "début," \fontsize #1.5 "lui" \fontsize #1.5 "apprend" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "à" \fontsize #1.5 "poser" \fontsize #1.5 "ses" \fontsize #1.5 "lèvres" \fontsize #1.5 "sur" \fontsize #1.5 "l’instrument" \fontsize #1.5 "et" \fontsize #1.5 "à" \fontsize #1.5 "l’animer" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "souffle." \fontsize #1.5 "Procédant" \fontsize #1.5 "toujours" \fontsize #1.5 "du" \fontsize #1.5 "connu" \fontsize #1.5 "à" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "l’inconnu," \fontsize #1.5 "elle" \fontsize #1.5 "lui" \fontsize #1.5 "présente" \fontsize #1.5 "une" \fontsize #1.5 "à" \fontsize #1.5 "une," \fontsize #1.5 "suivant" \fontsize #1.5 "une" \fontsize #1.5 "gradation" \fontsize #1.5 "logiquement" \fontsize #1.5 "ordonnée," \fontsize #1.5 "toutes" \fontsize #1.5 "les" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.22"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "connaissances" \fontsize #1.5 "qui" \fontsize #1.5 "formeront" \fontsize #1.5 "peu" \fontsize #1.5 "à" \fontsize #1.5 "peu" \fontsize #1.5 "son" \fontsize #1.5 "talent" \fontsize #1.5 "et" \fontsize #1.5 "le" \fontsize #1.5 "conduit" \fontsize #1.5 "pas" \fontsize #1.5 "à" \fontsize #1.5 "pas," \fontsize #1.5 "par" \fontsize #1.5 "des" \fontsize #1.5 "transitions" \fontsize #1.5 "à" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "peine" \fontsize #1.5 "sensibles," \fontsize #1.5 "jusqu’aux" \fontsize #1.5 "difficultés" \fontsize #1.5 "les" \fontsize #1.5 "plus" \fontsize #1.5 "ardues." \fontsize #1.5 "Elle" \fontsize #1.5 "ne" \fontsize #1.5 "se" \fontsize #1.5 "borne" \fontsize #1.5 "pas" \fontsize #1.5 "aux" \fontsize #1.5 "exercices" \fontsize #1.5 "qui" \fontsize #1.5 "for-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "ment" \fontsize #1.5 "le" \fontsize #1.5 "fonds" \fontsize #1.5 "indispensable" \fontsize #1.5 "de" \fontsize #1.5 "tout" \fontsize #1.5 "mécanisme;" \fontsize #1.5 "alliant" \fontsize #1.5 "la" \fontsize #1.5 "pratique" \fontsize #1.5 "à" \fontsize #1.5 "la" \fontsize #1.5 "théorie," \fontsize #1.5 "elle" \fontsize #1.5 "offre" \fontsize #1.5 "à" \fontsize #1.5 "l’élève" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "un" \fontsize #1.5 "riche" \fontsize #1.5 "ensemble" \fontsize #1.5 "d’Etudes" \fontsize #1.5 "d’application" \fontsize #1.5 "extraites" \fontsize #1.5 "des" \fontsize #1.5 "œuvres" \fontsize #1.5 "des" \fontsize #1.5 "grands" \fontsize #1.5 "Maîtres" \fontsize #1.5 "ou" \fontsize #1.5 "sorties" \fontsize #1.5 "de" \fontsize #1.5 "la" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 46.43) \justify-line { \fontsize #1.5 "plume" \fontsize #1.5 "élégante" \fontsize #1.5 "de" \fontsize #1.5 "Philippe" \fontsize #1.5 "Gaubert." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #7.88 \override #'(line-width . 52.89) \justify-line { \fontsize #1.5 "C’est," \fontsize #1.5 "en" \fontsize #1.5 "un" \fontsize #1.5 "mot," \fontsize #1.5 "un" \fontsize #1.5 "monument" \fontsize #1.5 "définitif." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "On" \fontsize #1.5 "remarquera" \fontsize #1.5 "la" \fontsize #1.5 "partie" \fontsize #1.5 "spéciale" \fontsize #1.5 "consacrée" \fontsize #1.5 "au" \fontsize #1.5 "Style," \fontsize #1.5 "où" \fontsize #1.5 "se" \fontsize #1.5 "trouvent" \fontsize #1.5 "réunies" \fontsize #1.5 "des" \fontsize #1.5 "pièces" \fontsize #1.5 "musica-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.06"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "les" \fontsize #1.5 "célèbres," \fontsize #1.5 "classiques" \fontsize #1.5 "et" \fontsize #1.5 "modernes," \fontsize #1.5 "commentées" \fontsize #1.5 "et" \fontsize #1.5 "accompagnées" \fontsize #1.5 "de" \fontsize #1.5 "conseils" \fontsize #1.5 "sur" \fontsize #1.5 "la" \fontsize #1.5 "manière" \fontsize #1.5 "de" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.81"
\markup \line { \hspace #3.03 \override #'(line-width . 91.00) \justify-line { \fontsize #1.5 "les" \fontsize #1.5 "interpréter." \fontsize #1.5 "C’est," \fontsize #1.5 "entre" \fontsize #1.5 "autres," \fontsize #1.5 "une" \fontsize #1.5 "des" \fontsize #1.5 "originalités" \fontsize #1.5 "de" \fontsize #1.5 "la" \fontsize #1.5 "Méthode." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.30"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "L’ouvrage" \fontsize #1.5 "se" \fontsize #1.5 "termine" \fontsize #1.5 "par" \fontsize #1.5 "un" \fontsize #1.5 "recueil" \fontsize #1.5 "d’une" \fontsize #1.5 "certaine" \fontsize #1.5 "importance" \fontsize #1.5 "de" \fontsize #1.5 "passages" \fontsize #1.5 "difficiles," \fontsize #1.5 "empruntés" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #3.03 \override #'(line-width . 119.91) \justify-line { \fontsize #1.5 "à" \fontsize #1.5 "des" \fontsize #1.5 "ouvrages" \fontsize #1.5 "symphoniques" \fontsize #1.5 "et" \fontsize #1.5 "dramatiques," \fontsize #1.5 "que" \fontsize #1.5 "l’instrumentiste" \fontsize #1.5 "a" \fontsize #1.5 "intérêt" \fontsize #1.5 "à" \fontsize #1.5 "connaitre" \fontsize #1.5 "d’avance." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.06"
\markup \line { \hspace #7.88 \override #'(line-width . 118.13) \justify-line { \fontsize #1.5 "L’élève," \fontsize #1.5 "arrivé" \fontsize #1.5 "au" \fontsize #1.5 "terme" \fontsize #1.5 "de" \fontsize #1.5 "ses" \fontsize #1.5 "études," \fontsize #1.5 "s’y" \fontsize #1.5 "convaincra" \fontsize #1.5 "que," \fontsize #1.5 "si" \fontsize #1.5 "parfaitement" \fontsize #1.5 "sûr" \fontsize #1.5 "qu’il" \fontsize #1.5 "puisse" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #3.03 \override #'(line-width . 122.98) \justify-line { \fontsize #1.5 "être" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "métier," \fontsize #1.5 "l’artiste" \fontsize #1.5 "ne" \fontsize #1.5 "doit" \fontsize #1.5 "jamais" \fontsize #1.5 "cesser" \fontsize #1.5 "de" \fontsize #1.5 "travailler" \fontsize #1.5 "et" \fontsize #1.5 "qu’au" \fontsize #1.5 "contraire," \fontsize #1.5 "plus" \fontsize #1.5 "il" \fontsize #1.5 "s’élève" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #3.03 \override #'(line-width . 91.65) \justify-line { \fontsize #1.5 "vers" \fontsize #1.5 "la" \fontsize #1.5 "perfection," \fontsize #1.5 "plus" \fontsize #1.5 "il" \fontsize #1.5 "doit" \fontsize #1.5 "éprouver" \fontsize #1.5 "le" \fontsize #1.5 "besoin" \fontsize #1.5 "de" \fontsize #1.5 "progresser" \fontsize #1.5 "encore." } \raise #0 "" }
\noPageBreak
\markup \vspace #8.18
\noPageBreak
\euterpes-space "7.88"
\markup \line { \hspace #60.77 \override #'(line-width . 9.29) \justify-line { "" \line { \fontsize #-2 "A.L." \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% facsimile only: end
% facsimile only: begin
% ===== page -7 =====
% facsimile only: end
%{ optimized only:
% ===== page III =====
%}
\bookpart {
\markup \vspace #1.42
\noPageBreak
\euterpes-space "3.14"
% facsimile only: begin
\markup \line { \hspace #112.44 \override #'(line-width . 12.92) \justify-line { "" \fontsize #-1 "IX" } \raise #0 "" }
% facsimile only: end
%{ optimized only:
\markup \line { \hspace #112.44 \override #'(line-width . 12.92) \justify-line { "" \fontsize #-1 "III" } \raise #0 "" }
%}
\noPageBreak
\markup \vspace #11.76
\noPageBreak
\euterpes-space "11.60"
\markup \line { \hspace #50.11 \override #'(line-width . 30.28) \justify-line { "" \line { \fontsize #3 "AVANT" \fontsize #3 "-" \fontsize #3 "PROPOS" } "" } \raise #0 "" }
\noPageBreak
\markup \vspace #8.56
\noPageBreak
\euterpes-space "8.13"
\markup \line { \hspace #8.93 \override #'(line-width . 117.65) \justify-line { \fontsize #1.5 "D’une" \fontsize #1.5 "manière" \fontsize #1.5 "absolue," \fontsize #1.5 "aucun" \fontsize #1.5 "ouvrage" \fontsize #1.5 "ne" \fontsize #1.5 "peut" \fontsize #1.5 "remplacer" \fontsize #1.5 "l’enseignement" \fontsize #1.5 "vivant" \fontsize #1.5 "d’un" \fontsize #1.5 "bon" \fontsize #1.5 "pro-" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.98"
\markup \line { \hspace #4.24 \override #'(line-width . 93.26) \justify-line { \fontsize #1.5 "fesseur." \fontsize #1.5 "Une" \fontsize #1.5 "méthode," \fontsize #1.5 "fût-elle" \fontsize #1.5 "parfaite," \fontsize #1.5 "reste" \fontsize #1.5 "en" \fontsize #1.5 "bien" \fontsize #1.5 "des" \fontsize #1.5 "cas" \fontsize #1.5 "insuffisante." } \raise #0 "" }
\noPageBreak
\euterpes-space "1.22"
\markup \line { \hspace #8.93 \override #'(line-width . 117.65) \justify-line { \fontsize #1.5 "Le" \fontsize #1.5 "présent" \fontsize #1.5 "ouvrage" \fontsize #1.5 "n’a" \fontsize #1.5 "donc" \fontsize #1.5 "pas" \fontsize #1.5 "pour" \fontsize #1.5 "but" \fontsize #1.5 "de" \fontsize #1.5 "supprimer" \fontsize #1.5 "le" \fontsize #1.5 "rôle" \fontsize #1.5 "du" \fontsize #1.5 "maître" \fontsize #1.5 "dans" \fontsize #1.5 "l’enseignement" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #4.24 \override #'(line-width . 122.33) \justify-line { \fontsize #1.5 "si" \fontsize #1.5 "complexe" \fontsize #1.5 "d’un" \fontsize #1.5 "instrument" \fontsize #1.5 "tel" \fontsize #1.5 "que" \fontsize #1.5 "la" \fontsize #1.5 "flûte;" \fontsize #1.5 "il" \fontsize #1.5 "se" \fontsize #1.5 "propose" \fontsize #1.5 "d’assurer" \fontsize #1.5 "à" \fontsize #1.5 "l’élève" \fontsize #1.5 "au" \fontsize #1.5 "cours" \fontsize #1.5 "de" \fontsize #1.5 "ses" \fontsize #1.5 "étu-" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.30"
\markup \line { \hspace #4.24 \override #'(line-width . 122.33) \justify-line { \fontsize #1.5 "des," \fontsize #1.5 "un" \fontsize #1.5 "appui" \fontsize #1.5 "constant," \fontsize #1.5 "un" \fontsize #1.5 "conseiller," \fontsize #1.5 "grâce" \fontsize #1.5 "auquel" \fontsize #1.5 "il" \fontsize #1.5 "profitera" \fontsize #1.5 "plus" \fontsize #1.5 "efficacement" \fontsize #1.5 "des" \fontsize #1.5 "leçons" \fontsize #1.5 "de" \fontsize #1.5 "son" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #4.24 \override #'(line-width . 122.33) \justify-line { \fontsize #1.5 "maître." \fontsize #1.5 "Peut-être" \fontsize #1.5 "même" \fontsize #1.5 "le" \fontsize #1.5 "professeur" \fontsize #1.5 "y" \fontsize #1.5 "puisera-t-il" \fontsize #1.5 "des" \fontsize #1.5 "idées" \fontsize #1.5 "qu’il" \fontsize #1.5 "jugera" \fontsize #1.5 "dignes" \fontsize #1.5 "d’être" \fontsize #1.5 "retenues" \fontsize #1.5 "et" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.22"
\markup \line { \hspace #4.24 \override #'(line-width . 122.33) \justify-line { \fontsize #1.5 "des" \fontsize #1.5 "indications" \fontsize #1.5 "qui" \fontsize #1.5 "l’aideront" \fontsize #1.5 "à" \fontsize #1.5 "pousser" \fontsize #1.5 "encore" \fontsize #1.5 "plus" \fontsize #1.5 "loin" \fontsize #1.5 "la" \fontsize #1.5 "perfection" \fontsize #1.5 "de" \fontsize #1.5 "son" \fontsize #1.5 "enseignement." \fontsize #1.5 "Notre" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #4.24 \override #'(line-width . 122.33) \justify-line { \fontsize #1.5 "plus" \fontsize #1.5 "chère" \fontsize #1.5 "ambition" \fontsize #1.5 "serait" \fontsize #1.5 "de" \fontsize #1.5 "contribuer" \fontsize #1.5 "ainsi" \fontsize #1.5 "pour" \fontsize #1.5 "notre" \fontsize #1.5 "part" \fontsize #1.5 "-" \fontsize #1.5 "si" \fontsize #1.5 "modeste" \fontsize #1.5 "soit-elle" \fontsize #1.5 "-" \fontsize #1.5 "au" \fontsize #1.5 "progrès" \fontsize #1.5 "de" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #4.24 \override #'(line-width . 36.34) \justify-line { \fontsize #1.5 "l’art" \fontsize #1.5 "de" \fontsize #1.5 "notre" \fontsize #1.5 "bel" \fontsize #1.5 "instrument." } \raise #0 "" }
\noPageBreak
\markup \vspace #2.53
\noPageBreak
\euterpes-space "2.16"
\markup \line { \hspace #81.36 \override #'(line-width . 19.22) \justify-line { \bold \italic \fontsize #1 "LES AUTEURS" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #18.63
\noPageBreak
\euterpes-space "18.47"
\markup \line { \hspace #61.98 \override #'(line-width . 8.88) \justify-line { "" \line { \fontsize #-2 "A.L." \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% facsimile only: begin
% ===== page -5 =====
\bookpart {
\markup \vspace #25.43
\noPageBreak
\euterpes-space "27.42"
\markup \line { \hspace #42.36 \override #'(line-width . 37.47) \justify-line { "" \line { \fontsize #3 "TABLE" \fontsize #3 "DES" \fontsize #3 "MATIÈRES" } "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.13
\noPageBreak
\euterpes-space "0.82"
\markup \line { \hspace #53.90 \draw-line #'(14.78 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.16"
\markup \line { \hspace #48.17 \draw-line #'(26.40 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #53.90 \draw-line #'(14.78 . 0) \raise #0 "" }
}

% ===== page -4 =====
\bookpart {
\markup \vspace #1.29
\noPageBreak
\euterpes-space "3.00"
\markup \line { \hspace #3.60 \override #'(line-width . 7.11) \justify-line { \fontsize #-1 "X" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #2.21
\noPageBreak
\euterpes-space "1.93"
\markup \line { \hspace #46.64 \override #'(line-width . 37.39) \justify-line { "" \bold \fontsize #2 "TABLE DES MATIÈRES" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.19
\noPageBreak
\euterpes-space "0.87"
\markup \line { \hspace #58.18 \draw-line #'(14.86 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #52.37 \draw-line #'(26.57 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #58.18 \draw-line #'(14.86 . 0) \raise #0 "" }
\noPageBreak
\markup \vspace #4.77
\noPageBreak
\euterpes-space "4.38"
\markup \line { \hspace #60.12 \override #'(line-width . 4.84) \justify-line { \fontsize #-5 "PAGES" "" } \hspace #56.37 \override #'(line-width . 5.25) \justify-line { \fontsize #-5 "PAGES" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Lettre" \fontsize #-1.5 "de" \concat { \fontsize #-1.5 "M" \raise #0.7 \fontsize #-5.5 "r" } \fontsize #-1.5 "Henri" \concat { \fontsize #-1.5 "R" \fontsize #-3.5 "ABAUD" } } "" } \hspace #-0.63 \draw-line #'(0 . 0.89) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "V" } \hspace #-0.63 \draw-line #'(0 . 0.89) \hspace #-0.67 \draw-line #'(0 . 0.89) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-2 "Tons" \fontsize #-2 "de" \fontsize #-2 "Si" \fontsize #-2 "bémol" \fontsize #-2 "majeur" \fontsize #-2 "et" \fontsize #-2 "de" \fontsize #-2 "Sol" \fontsize #-2 "mineur" \fontsize #-4 "(Exerc." \fontsize #-4 "113" \fontsize #-4 "à" \fontsize #-4 "118)" } "" } \hspace #-0.80 \draw-line #'(0 . 0.89) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "36" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Préface" \fontsize #-1.5 "des" \fontsize #-1.5 "Editeurs" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "VII" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "mélodiques" \fontsize #-1.5 "sur" \fontsize #-1.5 "ces" \fontsize #-1.5 "2" \fontsize #-1.5 "tonalités" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "119" \fontsize #-3.5 "à" \fontsize #-3.5 "121)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "36" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \fontsize #-1.5 "Avant-propos" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "IX" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "GAMMÉS DANS TOUS LES TONS MAJEURS ET MINEURS" "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "38" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Table" \fontsize #-1.5 "des" \fontsize #-1.5 "matières" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "X" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-2 "Exercices" \fontsize #-2 "sur" \fontsize #-2 "les" \fontsize #-2 "Gammes" \fontsize #-2 "dans" \fontsize #-2 "tous" \fontsize #-2 "les" \fontsize #-2 "tons" \fontsize #-4 "(Ex." \fontsize #-4 "122" \fontsize #-4 "à" \fontsize #-4 "145)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "40" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \fontsize #-1.5 "Tablature" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "1" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \bold \fontsize #-3.5 "EXERCICES DE DOIGTÉS" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "146" \fontsize #-3.5 "à" \fontsize #-3.5 "163)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "44" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.22"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Conseils" \fontsize #-1.5 "pour" \fontsize #-1.5 "le" \fontsize #-1.5 "Travail" \fontsize #-1.5 "journalier" } "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "2" "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.67 \draw-line #'(0 . 3.15) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \bold \fontsize #-3.5 "EXERCICE SUR LA GAMME CHROMATIQUE" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "164)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.15) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "46" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Conseils" \fontsize #-1.5 "généraux" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "2" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DE LA RESPIRATION" "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "47" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Montage" \fontsize #-1.5 "de" \fontsize #-1.5 "la" \fontsize #-1.5 "Flûte" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "2" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \bold \fontsize #-3.5 "EXERCICES POUR APPRENDRE A FILER LES SONS" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "165" \fontsize #-3.5 "à" \fontsize #-3.5 "169)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "48" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "De" \fontsize #-1.5 "la" \fontsize #-1.5 "Tenue:" \fontsize #-1.5 "tenue" \fontsize #-1.5 "générale" \fontsize #-1.5 "du" \fontsize #-1.5 "corps," \fontsize #-1.5 "tenue" \fontsize #-1.5 "de" \fontsize #-1.5 "l’instrument," } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #2.72 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #55.53 \draw-line #'(0 . 3.07) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #19.59 \override #'(line-width . 41.02) \justify-line { \line { \fontsize #-1.5 "tenue" \fontsize #-1.5 "des" \fontsize #-1.5 "doigts," \fontsize #-1.5 "tenue" \fontsize #-1.5 "de" \fontsize #-1.5 "la" \fontsize #-1.5 "main" \fontsize #-1.5 "droite," } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #2.72 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #55.53 \draw-line #'(0 . 3.07) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.53) \hspace #2.72 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #-0.75 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "DEUXIÈME PARTIE" "" } \hspace #5.02 \draw-line #'(0 . 1.53) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.36"
\markup \line { \hspace #61.17 \draw-line #'(0 . 2.02) \hspace #2.72 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #15.39 \draw-line #'(17.52 . 0) \hspace #21.41 \draw-line #'(0 . 2.02) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.67"
\markup \line { \hspace #19.59 \override #'(line-width . 41.02) \justify-line { \line { \fontsize #-1.5 "tenue" \fontsize #-1.5 "de" \fontsize #-1.5 "la" \fontsize #-1.5 "main" \fontsize #-1.5 "gauche," \fontsize #-1.5 "figures" } "" } \hspace #-0.63 \draw-line #'(0 . 0.73) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "3" "" } \hspace #-0.63 \draw-line #'(0 . 0.73) \hspace #-0.67 \draw-line #'(0 . 0.73) \hspace #55.53 \draw-line #'(0 . 0.73) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.27"
\markup \line { \hspace #61.17 \draw-line #'(0 . 2.10) \hspace #2.72 \draw-line #'(0 . 2.10) \hspace #-0.67 \draw-line #'(0 . 2.10) \hspace #-0.75 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-2.7 "DES SIGNES D’AGRÉMENT" "" } \hspace #5.02 \draw-line #'(0 . 2.10) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.02"
\markup \line { \hspace #61.17 \draw-line #'(0 . 2.34) \hspace #2.72 \draw-line #'(0 . 2.34) \hspace #-0.67 \draw-line #'(0 . 2.34) \hspace #-0.75 \override #'(line-width . 50.06) \justify-line { "" \line { \fontsize #-3 "(TRILLE" \fontsize #-3 "-" \fontsize #-3 "MORDANT" \fontsize #-3 "-" \fontsize #-3 "GRUPPETTO" \fontsize #-3 "-" \fontsize #-3 "PETITE" \fontsize #-3 "NOTE" \fontsize #-3 "-" \fontsize #-3 "APPOGGIATURE)" } "" } \hspace #5.02 \draw-line #'(0 . 2.34) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.60"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.78) \hspace #2.72 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #17.17 \draw-line #'(20.35 . 0) \hspace #16.81 \draw-line #'(0 . 1.78) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "PREMIÈRE PARTIE" "" } \hspace #4.05 \draw-line #'(0 . 1.86) \hspace #2.72 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #55.53 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.52"
\markup \line { \hspace #25.24 \draw-line #'(10.74 . 0) \hspace #23.99 \draw-line #'(0 . 1.86) \hspace #2.72 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #55.53 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.26"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DU TRILLE" "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "49" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Notions" \fontsize #-1.5 "Préliminaires" } "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "4" "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.53 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Tablature" \fontsize #-1.5 "des" \fontsize #-1.5 "Trilles" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "50" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.70"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \bold \fontsize #-3.5 "DU SON." \fontsize #-1.5 "Exercices" \fontsize #-1.5 "1" \fontsize #-1.5 "et" \fontsize #-1.5 "2" } "" } \hspace #-0.63 \draw-line #'(0 . 2.66) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "5" "" } \hspace #-0.63 \draw-line #'(0 . 2.66) \hspace #-0.67 \draw-line #'(0 . 2.66) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Sur" \fontsize #-1.5 "quelques" \fontsize #-1.5 "difficultés" \fontsize #-1.5 "spéciales;" \fontsize #-1.5 "doigtés" \fontsize #-1.5 "spéciaux," } "" } \hspace #-0.80 \draw-line #'(0 . 2.66) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "la" \concat { \fontsize #-1.5 "1" \raise #0.7 \fontsize #-5.5 "ere" } \fontsize #-1.5 "Quarte:" \fontsize #-1.5 "Sol" \fontsize #-1.5 "La" \fontsize #-1.5 "Si" \fontsize #-1.5 "Do" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "3" \fontsize #-3.5 "à" \fontsize #-3.5 "6)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "7" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "du" \fontsize #-1.5 "Do♯" \concat { \fontsize #-1.5 "3" \raise #0.7 \fontsize #-5.5 "e" } \fontsize #-1.5 "octave," \fontsize #-1.5 "de" \fontsize #-1.5 "la" \fontsize #-1.5 "fourche" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "51" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \hspace #3 \fontsize #-1.5 "»" \hspace #3.4 \fontsize #-1.5 "»" \hspace #0.6 \fontsize #-1.5 "»" \concat { \fontsize #-1.5 "2" \raise #0.7 \fontsize #-5.5 "e" } \hspace #2.6 \fontsize #-1.5 "»" \hspace #2.2 \fontsize #-1.5 ":" \fontsize #-1.5 "Ré" \fontsize #-1.5 "Mi" \fontsize #-1.5 "Fa" \fontsize #-1.5 "Sol" \fontsize #-3.5 "(" \fontsize #-3.5 "»" \fontsize #-3.5 "7" \fontsize #-3.5 "à" \fontsize #-3.5 "9)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "7" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "trilles" \fontsize #-1.5 "{" \fontsize #-1.5 "avec" \fontsize #-1.5 "terminaison" \fontsize #-3.5 "(Ex." \fontsize #-3.5 "170" \fontsize #-3.5 "à" \fontsize #-3.5 "175)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "52" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \hspace #3 \fontsize #-1.5 "»" \hspace #3.4 \fontsize #-1.5 "»" \fontsize #-1.5 "les" \fontsize #-1.5 "Intervalles" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "10" \fontsize #-3.5 "à" \fontsize #-3.5 "15)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "8" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #28.31 \override #'(line-width . 26.81) \justify-line { \line { \fontsize #-1.5 "{" \fontsize #-1.5 "sans" \fontsize #-1.5 "terminaison" \fontsize #-3.5 "(Ex." \fontsize #-3.5 "176" \fontsize #-3.5 "à" \fontsize #-3.5 "181)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "52" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \hspace #3 \fontsize #-1.5 "»" \hspace #3.4 \fontsize #-1.5 "»" \hspace #0.6 \fontsize #-1.5 "»" \fontsize #-1.5 "Degrés" \fontsize #-1.5 "conjoints" \fontsize #-1.5 "et" \fontsize #-1.5 "disjoints" \fontsize #-3.5 "(Ex" \fontsize #-3.5 "16" \fontsize #-3.5 "à" \fontsize #-3.5 "30)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "9" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Trois" \fontsize #-1.5 "études" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Trille" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "53" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \bold \fontsize #-3.5 "DE L’ARTICULATION ET DU SIMPLE “COUP DE LANGUE”" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "11" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DU MORDANT" "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "55" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "préliminaires" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "31" \fontsize #-3.5 "à" \fontsize #-3.5 "36)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "11" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Trois" \fontsize #-1.5 "études" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Trille" \fontsize #-1.5 "et" \fontsize #-1.5 "le" \fontsize #-1.5 "Mordant" } "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "55" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \bold \fontsize #-3.5 "DU LEGATO OU COULÉ" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "12" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #55.53 \draw-line #'(0 . 3.07) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DU GRUPPETTO" "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "58" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercice" \fontsize #-1.5 "préliminaire" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "12" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Gruppetto" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "58" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Legato" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "37-38)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "12" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Exemples" \fontsize #-1.5 "de" \fontsize #-1.5 "gruppetti –" \fontsize #-1.5 "Difficultés" \fontsize #-1.5 "de" \fontsize #-1.5 "doigtés" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "58" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.70"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-2 "Deux" \fontsize #-2 "Petites" \fontsize #-2 "Pièces" \fontsize #-2 "mélodiques" \fontsize #-2 "sur" \fontsize #-2 "le" \fontsize #-2 "Legato" \fontsize #-4 "(pour" \fontsize #-4 "2" \fontsize #-4 "Flûtes)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.66) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "13" "" } \hspace #-0.63 \draw-line #'(0 . 2.66) \hspace #-0.67 \draw-line #'(0 . 2.66) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Etudes" \fontsize #-1.5 "sur" \fontsize #-1.5 "des" \fontsize #-1.5 "gruppetti" } "" } \hspace #-0.80 \draw-line #'(0 . 2.66) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "58" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.46"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "Intervalles" \fontsize #-1.5 "et" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "Gammes" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "39" \fontsize #-3.5 "à" \fontsize #-3.5 "44)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.91) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "14" "" } \hspace #-0.63 \draw-line #'(0 . 2.91) \hspace #-0.67 \draw-line #'(0 . 2.91) \hspace #55.53 \draw-line #'(0 . 2.91) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-3.5 "GLÜCK –" \bold \italic \fontsize #-1.5 "Marche Religieuse d’Alceste" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "59" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Legato" \fontsize #-1.5 "et" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "diverses" \fontsize #-1.5 "Articulations" \fontsize #-1.5 "dans" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #2.72 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DE LA PETITE NOTE" "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "60" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "des" \fontsize #-1.5 "rythmes" \fontsize #-1.5 "variés" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "45" \fontsize #-3.5 "à" \fontsize #-3.5 "51)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "15" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "DE L’APPOGGIATURE" "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "60" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \bold \fontsize #-3.5 "DE LA SYNCOPE" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "52" \fontsize #-3.5 "à" \fontsize #-3.5 "54)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "17" "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.53 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-3.5 "R." \fontsize #-3.5 "SCHUMANN –" \bold \italic \fontsize #-1.5 "Berceuse" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "61" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \fontsize #-1.5 "Quatre" \fontsize #-1.5 "Petites" \fontsize #-1.5 "Pièces" \fontsize #-1.5 "récapitulatives" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "18" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \bold \fontsize #-3.5 "SUR LES SIGNES D’AGRÉMENT" "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "62" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \bold \fontsize #-3.5 "DE LA TROISIÈME OCTAVE" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #2.72 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-3.5 "HAYDN –" \bold \italic \fontsize #-1.5 "Menuet" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "62" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "la" \concat { \fontsize #-1.5 "3" \raise #0.7 \fontsize #-5.5 "e" } \fontsize #-1.5 "Octave" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "55" \fontsize #-3.5 "à" \fontsize #-3.5 "59)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "20" "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.53 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Trois" \fontsize #-1.5 "études" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "signes" \fontsize #-1.5 "d’agrément" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "63" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "mélodiques" \fontsize #-1.5 "sur" \fontsize #-1.5 "la" \concat { \fontsize #-1.5 "3" \raise #0.7 \fontsize #-5.5 "e" } \fontsize #-1.5 "Octave" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "60" \fontsize #-3.5 "à" \fontsize #-3.5 "67)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "21" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "trille" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "66" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Petit" \fontsize #-1.5 "Duo" } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "23" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "appoggiatures" \fontsize #-1.5 "et" \fontsize #-1.5 "les" \fontsize #-1.5 "notes" \fontsize #-1.5 "d’agrément" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "67" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \line { \bold \fontsize #-3.5 "DU DIÈZE ET DU BÉMOL" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "68" \fontsize #-3.5 "à" \fontsize #-3.5 "70)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "24" "" } \hspace #-0.63 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.53 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.32"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.05) \hspace #2.72 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-3.5 "R." \fontsize #-3.5 "SCHUMANN –" \bold \italic \fontsize #-1.5 "L’Oiseau Prophète" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "67" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #3.60 \override #'(line-width . 57.01) \justify-line { \bold \fontsize #-3.5 "ÉTUDE DES TONALITÉS LES PLUS FACILES" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "25" "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \fontsize #-1.5 "Récapitulation" \fontsize #-1.5 "des" \fontsize #-1.5 "chapitres" \fontsize #-1.5 "précédents" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "68" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Tons" \fontsize #-1.5 "d’Ut" \fontsize #-1.5 "majeur" \fontsize #-1.5 "et" \fontsize #-1.5 "de" \fontsize #-1.5 "La" \fontsize #-1.5 "mineur:" \fontsize #-1.5 "Gammes" \fontsize #-1.5 "et" \fontsize #-1.5 "arpèges," } "" } \hspace #-0.63 \draw-line #'(0 . 2.50) \hspace #2.72 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #55.53 \draw-line #'(0 . 2.50) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.13) \hspace #2.72 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-3.5 "HAYDN –" \bold \italic \fontsize #-1.5 "Grand Duo concertant" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.13) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "68" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.94"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "legato," \fontsize #-1.5 "articulations" \fontsize #-1.5 "et" \fontsize #-1.5 "intervalles" \fontsize #-1.5 "divers" \fontsize #-3.5 "(Ex." \fontsize #-3.5 "71" \fontsize #-3.5 "à" \fontsize #-3.5 "83)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.42) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "25" "" } \hspace #-0.63 \draw-line #'(0 . 2.42) \hspace #-0.67 \draw-line #'(0 . 2.42) \hspace #55.53 \draw-line #'(0 . 2.42) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.22"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Petite" \fontsize #-1.5 "Pièce" \fontsize #-1.5 "mélodique" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "27" "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.67 \draw-line #'(0 . 3.15) \hspace #55.53 \draw-line #'(0 . 3.15) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.76"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.61) \hspace #2.72 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #-0.75 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "TROISIÈME PARTIE" "" } \hspace #5.02 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.52"
\markup \line { \hspace #61.17 \draw-line #'(0 . 1.86) \hspace #2.72 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #15.39 \draw-line #'(17.52 . 0) \hspace #21.41 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.75"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-2 "Tons" \fontsize #-2 "de" \fontsize #-2 "Sol" \fontsize #-2 "majeur" \fontsize #-2 "et" \fontsize #-2 "de" \fontsize #-2 "Mi" \fontsize #-2 "mineur:" \fontsize #-2 "Gammes" \fontsize #-2 "et" \fontsize #-2 "arpèges," } "" } \hspace #-0.63 \draw-line #'(0 . 0.65) \hspace #2.72 \draw-line #'(0 . 0.65) \hspace #-0.67 \draw-line #'(0 . 0.65) \hspace #55.53 \draw-line #'(0 . 0.65) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.27"
\markup \line { \hspace #61.17 \draw-line #'(0 . 2.10) \hspace #2.72 \draw-line #'(0 . 2.10) \hspace #-0.67 \draw-line #'(0 . 2.10) \hspace #-0.75 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-2.7 "DES COUPS DE LANGUE" "" } \hspace #5.02 \draw-line #'(0 . 2.10) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "avec" \fontsize #-1.5 "différentes" \fontsize #-1.5 "articulations" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "84" \fontsize #-3.5 "à" \fontsize #-3.5 "88)" } "" } \hspace #-0.63 \draw-line #'(0 . 1.61) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "28" "" } \hspace #-0.63 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #55.53 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.73"
\markup \line { \hspace #61.17 \draw-line #'(0 . 0.65) \hspace #2.72 \draw-line #'(0 . 0.65) \hspace #-0.67 \draw-line #'(0 . 0.65) \hspace #16.61 \draw-line #'(16.39 . 0) \hspace #21.33 \draw-line #'(0 . 0.65) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.46"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "mélodiques" \fontsize #-1.5 "sur" \fontsize #-1.5 "ces" \fontsize #-1.5 "2" \fontsize #-1.5 "tonalités" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "89" \fontsize #-3.5 "à" \fontsize #-3.5 "94)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.91) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "28" "" } \hspace #-0.63 \draw-line #'(0 . 2.91) \hspace #-0.67 \draw-line #'(0 . 2.91) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \bold \fontsize #-3.5 "DE LARTICULATION TE-RE" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "182-183)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.91) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "81" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.22"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Petite" \fontsize #-1.5 "Pièce" \fontsize #-1.5 "en" \fontsize #-1.5 "forme" \fontsize #-1.5 "de" \fontsize #-1.5 "canon" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "30" "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.67 \draw-line #'(0 . 3.15) \hspace #-0.35 \override #'(line-width . 55.47) \justify-line { \line { \bold \fontsize #-3.5 "DU DOUBLE COUP DE LANGUE TE-KE" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "184" \fontsize #-3.5 "à" \fontsize #-3.5 "187)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.15) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "83" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.38"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Menuet" \fontsize #-1.5 "d’Haydn" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "31" "" } \hspace #-0.63 \draw-line #'(0 . 2.99) \hspace #-0.67 \draw-line #'(0 . 2.99) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-2 "Exercice" \fontsize #-2 "sur" \fontsize #-2 "l’articulation" \fontsize #-2 "te" \fontsize #-2 "ke" \fontsize #-2 "te" \fontsize #-2 "te" \fontsize #-2 "-" \fontsize #-2 "te" \fontsize #-2 "ke" \fontsize #-2 "te" \fontsize #-2 "te" \fontsize #-4 "(Ex." \fontsize #-4 "188)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.99) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "85" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Tons" \fontsize #-1.5 "de" \fontsize #-1.5 "Ré" \fontsize #-1.5 "majeur" \fontsize #-1.5 "et" \fontsize #-1.5 "de" \fontsize #-1.5 "Si" \fontsize #-1.5 "mineur" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "95" \fontsize #-3.5 "à" \fontsize #-3.5 "98)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "32" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \hspace #2.6 \fontsize #-1.5 "»" \hspace #3.4 \fontsize #-1.5 "»" \hspace #4 \fontsize #-1.5 "»" \hspace #2.4 \fontsize #-1.5 "te" \fontsize #-1.5 "ke" \fontsize #-1.5 "te" \fontsize #-1.5 "ke" \fontsize #-1.5 "-" \fontsize #-1.5 "te" \fontsize #-1.5 "ke" \fontsize #-1.5 "te" \fontsize #-1.5 "ke" \fontsize #-3.5 "(Ex." \fontsize #-3.5 "189)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "85" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "mélodiques" \fontsize #-1.5 "sur" \fontsize #-1.5 "ces" \fontsize #-1.5 "2" \fontsize #-1.5 "tonalités" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "99" \fontsize #-3.5 "à" \fontsize #-3.5 "103)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "32" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-2 "Etude" \fontsize #-2 "sur" \fontsize #-2 "les" \fontsize #-2 "simple" \fontsize #-2 "et" \fontsize #-2 "double" \fontsize #-2 "coups" \fontsize #-2 "de" \fontsize #-2 "langue:" \fontsize #-4 "J.S." \fontsize #-4 "BACH" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Tons" \fontsize #-1.5 "de" \fontsize #-1.5 "Fa" \fontsize #-1.5 "majeur" \fontsize #-1.5 "et" \fontsize #-1.5 "de" \fontsize #-1.5 "Ré" \fontsize #-1.5 "mineur" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "104" \fontsize #-3.5 "à" \fontsize #-3.5 "109)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "34" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \bold \italic \fontsize #-1.5 "Invention" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "86" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "mélodiques" \fontsize #-1.5 "sur" \fontsize #-1.5 "ces" \fontsize #-1.5 "2" \fontsize #-1.5 "tonalités" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "110-111)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "35" "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Observation" \fontsize #-1.5 "particulière" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "double" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "87" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "sur" \fontsize #-1.5 "les" \fontsize #-1.5 "intervalles," \fontsize #-1.5 "le" \fontsize #-1.5 "legato" \fontsize #-1.5 "et" \fontsize #-1.5 "diverses" \fontsize #-1.5 "articu-" } "" } \hspace #-0.63 \draw-line #'(0 . 3.07) \hspace #2.72 \draw-line #'(0 . 3.07) \hspace #-0.67 \draw-line #'(0 . 3.07) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Quelques" \fontsize #-1.5 "exemples" \fontsize #-1.5 "de" \fontsize #-1.5 "double" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-0.80 \draw-line #'(0 . 3.07) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.22"
\markup \line { \hspace #12.32 \override #'(line-width . 48.29) \justify-line { \line { \fontsize #-1.5 "lations," \fontsize #-1.5 "récapitulation" \fontsize #-1.5 "en" \fontsize #-1.5 "diverses" \fontsize #-1.5 "tonalités" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "112)" } "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.75 \override #'(line-width . 2.91) \justify-line { "" \fontsize #-1.5 "35" "" } \hspace #-0.63 \draw-line #'(0 . 3.15) \hspace #-0.67 \draw-line #'(0 . 3.15) \hspace #7.97 \override #'(line-width . 47.16) \justify-line { \line { \fontsize #-1.5 "Etude:" \fontsize #-3.5 "J" \fontsize #-3.5 "S" \fontsize #-3.5 "BACH –" \bold \italic \fontsize #-1.5 "Invention" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-0.80 \draw-line #'(0 . 3.15) \hspace #-0.27 \override #'(line-width . 4.04) \justify-line { "" \fontsize #-1.5 "87" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.13
\noPageBreak
\euterpes-space "0.85"
\markup \line { \hspace #61.98 \override #'(line-width . 8.88) \justify-line { "" \line { \fontsize #-2 "A.L." \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% ===== page -3 =====
\bookpart {
\markup \vspace #2.18
\noPageBreak
\euterpes-space "3.89"
\markup \line { \hspace #122.13 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1 "XI" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \override #'(line-width . 4.20) \justify-line { \fontsize #-5 "PAGES" "" } \hspace #57.10 \override #'(line-width . 5.49) \justify-line { \fontsize #-5 "PAGES" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.11"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "double" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" \fontsize #-1.5 "combiné" \fontsize #-1.5 "avec" \fontsize #-1.5 "les" } "" } \hspace #-1.36 \draw-line #'(0 . 0.57) \hspace #3.12 \draw-line #'(0 . 0.57) \hspace #-0.67 \draw-line #'(0 . 0.57) \hspace #55.93 \draw-line #'(0 . 0.57) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #17.57 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "9:" \fontsize #-1.5 "Quatre" \fontsize #-1.5 "Etudes" \fontsize #-1.5 "de" \fontsize #-1.5 "Chopin" \fontsize #-1.5 "I" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "170" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.16"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-1.5 "notes" \fontsize #-1.5 "liées:" \fontsize #-3.5 "J.S" \fontsize #-3.5 "BACH –" \bold \italic \fontsize #-1.5 "Invention" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "88" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #17.57 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "10:" \hspace #1.8 \fontsize #-1.5 "»" \hspace #3.2 \fontsize #-1.5 "»" \hspace #2.3 \fontsize #-1.5 "»" \hspace #1.9 \fontsize #-1.5 "»" \hspace #1.8 \fontsize #-1.5 "II" \bold \italic \fontsize #-1.5 "Prélude" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "171" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-2 "Etude" \fontsize #-2 "sur" \fontsize #-2 "l’articulation" \fontsize #-2 "te" \fontsize #-2 "te" \fontsize #-2 "ke:" \fontsize #-4 "J.S." \fontsize #-4 "BACH –" \bold \italic \fontsize #-2 "Sonate pour" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #3.12 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.86) \hspace #3.12 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #17.57 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "11:" \hspace #1.8 \fontsize #-1.5 "»" \hspace #3.2 \fontsize #-1.5 "»" \hspace #2.3 \fontsize #-1.5 "»" \hspace #1.9 \fontsize #-1.5 "»" \hspace #1.8 \fontsize #-1.5 "III" } "" } \hspace #-0.80 \draw-line #'(0 . 1.86) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "172" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \bold \italic \fontsize #-1.5 "Violon seul" "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "90" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #17.57 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "12:" \hspace #1.8 \fontsize #-1.5 "»" \hspace #3.2 \fontsize #-1.5 "»" \hspace #2.3 \fontsize #-1.5 "»" \hspace #1.9 \fontsize #-1.5 "»" \hspace #1.8 \fontsize #-1.5 "IV" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "174" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-2.5 "Etudes" \fontsize #-2.5 "sur" \fontsize #-2.5 "diverses" \fontsize #-2.5 "articulations:" \fontsize #-4.5 "J" \fontsize #-4.5 "S" \fontsize #-4.5 "BACH –" \bold \italic \fontsize #-2.5 "Sonate" \fontsize #-4.5 "(Fragments)" } "" } \hspace #-1.36 \draw-line #'(0 . 1.53) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "92" "" } \hspace #-0.96 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #55.93 \draw-line #'(0 . 1.53) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "sur" \fontsize #-1.5 "l’articulation" \fontsize #-1.5 "et" \fontsize #-1.5 "la" \fontsize #-1.5 "vélocité:" \fontsize #-3.5 "R" \fontsize #-3.5 "SCHUMANN –" \bold \italic \fontsize #-1.5 "Les" } "" } \hspace #-1.36 \draw-line #'(0 . 2.75) \hspace #3.12 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #55.93 \draw-line #'(0 . 2.75) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \bold \italic \fontsize #-1.5 "Elfes" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-1.36 \draw-line #'(0 . 2.58) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "98" "" } \hspace #-0.96 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #0.21 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "SEPTIÈME PARTIE" "" } \hspace #4.45 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.65"
\markup \line { \hspace #59.80 \draw-line #'(0 . 0.73) \hspace #3.12 \draw-line #'(0 . 0.73) \hspace #-0.67 \draw-line #'(0 . 0.73) \hspace #19.59 \draw-line #'(15.34 . 0) \hspace #19.79 \draw-line #'(0 . 0.73) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.73"
\markup \line { \hspace #2.63 \override #'(line-width . 57.33) \justify-line { \line { \bold \fontsize #-3.5 "DU TRIPLE COUP DE LANGUE" \fontsize #-3.5 "(Exerc." \fontsize #-3.5 "190" \fontsize #-3.5 "à" \fontsize #-3.5 "192)" } "" } \hspace #-1.36 \draw-line #'(0 . 2.66) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "99" "" } \hspace #-0.96 \draw-line #'(0 . 2.66) \hspace #-0.67 \draw-line #'(0 . 2.66) \hspace #0.21 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-2 "DU STYLE" "" } \hspace #4.45 \draw-line #'(0 . 2.66) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.13) \hspace #3.12 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #22.82 \draw-line #'(6.46 . 0) \hspace #25.45 \draw-line #'(0 . 1.13) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.11"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-2 "Observation" \fontsize #-2 "particuliere" \fontsize #-2 "sur" \fontsize #-2 "le" \fontsize #-2 "triple" \fontsize #-2 "coup" \fontsize #-2 "de" \fontsize #-2 "langue" \fontsize #-4 "(Ex.193)" } "" } \hspace #-1.36 \draw-line #'(0 . 2.26) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "100" "" } \hspace #-0.96 \draw-line #'(0 . 2.26) \hspace #-0.67 \draw-line #'(0 . 2.26) \hspace #55.93 \draw-line #'(0 . 2.26) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.86) \hspace #3.12 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \bold \fontsize #-3.5 "LEÇONS ÉCRITES" "" } \hspace #-0.80 \draw-line #'(0 . 1.86) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "176" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #11.51 \override #'(line-width . 48.45) \justify-line { \line { \fontsize #-1.5 "Etude:" \fontsize #-3.5 "J.S." \fontsize #-3.5 "BACH –" \bold \italic \fontsize #-1.5 "Invention" \fontsize #-3.5 "(pour" \fontsize #-3.5 "2" \fontsize #-3.5 "Flûtes)" } "" } \hspace #-1.36 \draw-line #'(0 . 1.53) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "101" "" } \hspace #-0.96 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #55.93 \draw-line #'(0 . 1.53) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.70) \hspace #3.12 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \bold \fontsize #-3.5 "DE LA FAÇON D’INTERPRÉTER" "" } \hspace #-0.80 \draw-line #'(0 . 1.70) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.58) \hspace #3.12 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #3.04 \override #'(line-width . 52.48) \justify-line { \line { \fontsize #-1.5 "A –" \fontsize #-1.5 "l’Adagio" \fontsize #-1.5 "de" \fontsize #-1.5 "la" \concat { \bold \italic \fontsize #-1.5 "1" \raise #0.7 \bold \italic \fontsize #-5.5 "ère" } \bold \italic \fontsize #-1.5 "Sonate" \fontsize #-3.5 "(en" \fontsize #-3.5 "Si" \fontsize #-3.5 "min.)" \fontsize #-3.5 "de" \fontsize #-3.5 "J.S." \fontsize #-3.5 "BACH" } "" } \hspace #-0.80 \draw-line #'(0 . 2.58) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "177" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.03"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "QUATRIÈME PARTIE" "" } \hspace #2.68 \draw-line #'(0 . 2.34) \hspace #3.12 \draw-line #'(0 . 2.34) \hspace #-0.67 \draw-line #'(0 . 2.34) \hspace #55.93 \draw-line #'(0 . 2.34) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.36"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.05) \hspace #3.12 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #3.04 \override #'(line-width . 52.48) \justify-line { \line { \fontsize #-1.5 "B –" \fontsize #-1.5 "la" \fontsize #-1.5 "Scène" \fontsize #-1.5 "des" \fontsize #-1.5 "Champs" \fontsize #-1.5 "Elysées" \fontsize #-1.5 "de" \concat { \fontsize #-1.5 "l’" \bold \italic \fontsize #-1.5 "Orphée" } \fontsize #-3.5 "de" \fontsize #-3.5 "GLÜCK" } "" } \hspace #-0.80 \draw-line #'(0 . 1.05) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "178" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.73"
\markup \line { \hspace #22.82 \draw-line #'(16.15 . 0) \hspace #19.63 \draw-line #'(0 . 0.65) \hspace #3.12 \draw-line #'(0 . 0.65) \hspace #-0.67 \draw-line #'(0 . 0.65) \hspace #55.93 \draw-line #'(0 . 0.65) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.78"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-3 "GRANDS EXERCICES JOURNALIERS DE MÉCANISME" "" } \hspace #2.68 \draw-line #'(0 . 2.58) \hspace #3.12 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \bold \fontsize #-3.5 "SUR LA FAÇON D’INTERPRÉTER UNE CADENCE" "" } \hspace #-0.80 \draw-line #'(0 . 2.58) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "179" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.16"
\markup \line { \hspace #21.04 \draw-line #'(21.16 . 0) \hspace #16.40 \draw-line #'(0 . 1.21) \hspace #3.12 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #3.04 \override #'(line-width . 52.48) \justify-line { \line { \fontsize #-2 "Trois" \fontsize #-2 "cadences" \fontsize #-2 "pour" \fontsize #-2 "le" \bold \italic \fontsize #-2 "Concerto en Ré" \fontsize #-4 "de" \fontsize #-4 "MOZART:" \fontsize #-2 "Cadence" \fontsize #-2 "I" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "179" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #2.23 \override #'(line-width . 57.73) \justify-line { \line { \fontsize #-1.5 "Note" \fontsize #-1.5 "pour" \fontsize #-1.5 "le" \fontsize #-1.5 "travail" } "" } \hspace #-1.36 \draw-line #'(0 . 1.70) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "103" "" } \hspace #-0.96 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #55.93 \draw-line #'(0 . 1.70) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.61) \hspace #3.12 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #46.64 \override #'(line-width . 8.88) \justify-line { \line { \fontsize #-1.5 "»" \hspace #2 \fontsize #-1.5 "II" } "" } \hspace #-0.80 \draw-line #'(0 . 1.61) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "180" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.76"
\markup \line { \hspace #2.23 \override #'(line-width . 57.73) \justify-line { \line { \fontsize #-1.5 "Exercices" \fontsize #-1.5 "journaliers:" \hspace #0.4 \fontsize #-3.5 "E.J." \fontsize #-1.5 "1" } "" } \hspace #-1.36 \draw-line #'(0 . 1.61) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "104" "" } \hspace #-0.96 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #55.93 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.60"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.78) \hspace #3.12 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #46.64 \override #'(line-width . 8.88) \justify-line { \line { \fontsize #-1.5 "»" \hspace #2 \fontsize #-1.5 "III" } "" } \hspace #-0.80 \draw-line #'(0 . 1.78) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "181" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "2" } "" } \hspace #-1.36 \draw-line #'(0 . 1.53) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "106" "" } \hspace #-0.96 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #55.93 \draw-line #'(0 . 1.53) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.60"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.78) \hspace #3.12 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #3.04 \override #'(line-width . 52.48) \justify-line { \line { \fontsize #-3 "Deux" \fontsize #-3 "cadences" \fontsize #-3 "pour" \fontsize #-3 "le" \bold \italic \fontsize #-3 "Concerto en Sol maj." \fontsize #-5 "de" \fontsize #-5 "MOZART:" \fontsize #-3 "Cadence" \fontsize #-3 "I" } "" } \hspace #-0.80 \draw-line #'(0 . 1.78) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "182" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "3" \fontsize #-1.5 ":" \fontsize #-1.5 "Gammes" } "" } \hspace #-1.36 \draw-line #'(0 . 1.45) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "108" "" } \hspace #-0.96 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #55.93 \draw-line #'(0 . 1.45) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.59"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.78) \hspace #3.12 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #50.68 \override #'(line-width . 4.84) \justify-line { \line { \fontsize #-1.5 "»" \fontsize #-1.5 "II" } "" } \hspace #-0.80 \draw-line #'(0 . 1.78) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "183" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "4" } "" } \hspace #-1.36 \draw-line #'(0 . 1.45) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "111" "" } \hspace #-0.96 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #55.93 \draw-line #'(0 . 1.45) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.70) \hspace #3.12 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \line { \bold \italic \fontsize #-1.5 "Première Romance" \fontsize #-3.5 "de" \fontsize #-3.5 "Xavier" \fontsize #-3.5 "LEROUX" } "" } \hspace #-0.80 \draw-line #'(0 . 1.70) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "184" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "5" \fontsize #-1.5 ":" \fontsize #-1.5 "Gammes" \fontsize #-1.5 "chromatiques" } "" } \hspace #-1.36 \draw-line #'(0 . 1.61) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "115" "" } \hspace #-0.96 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #55.93 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.70) \hspace #3.12 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \line { \bold \italic \fontsize #-1.5 "Nocturne" \fontsize #-3.5 "(pour" \fontsize #-3.5 "Flûte" \fontsize #-3.5 "et" \fontsize #-3.5 "Orchestre)" \fontsize #-3.5 "de" \fontsize #-3.5 "Georges" \fontsize #-3.5 "HÜE" } "" } \hspace #-0.80 \draw-line #'(0 . 1.70) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "186" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "6" } "" } \hspace #-1.36 \draw-line #'(0 . 1.61) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "116" "" } \hspace #-0.96 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #55.93 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.61) \hspace #3.12 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \line { \bold \italic \fontsize #-1.5 "Gigue" \fontsize #-3.5 "de" \fontsize #-3.5 "Georges" \fontsize #-3.5 "HÜE" } "" } \hspace #-0.80 \draw-line #'(0 . 1.61) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "188" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "7" } "" } \hspace #-1.36 \draw-line #'(0 . 1.70) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "117" "" } \hspace #-0.96 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #55.93 \draw-line #'(0 . 1.70) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.53) \hspace #3.12 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #-0.59 \override #'(line-width . 56.12) \justify-line { \line { \bold \italic \fontsize #-1.5 "Nymphes et Satyres" \fontsize #-3.5 "d’Albert" \fontsize #-3.5 "DOYEN" } "" } \hspace #-0.80 \draw-line #'(0 . 1.53) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "191" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "8" } "" } \hspace #-1.36 \draw-line #'(0 . 1.70) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "118" "" } \hspace #-0.96 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #55.93 \draw-line #'(0 . 1.70) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.70"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "9" \fontsize #-1.5 ":" \fontsize #-1.5 "Arpèges" } "" } \hspace #-1.36 \draw-line #'(0 . 2.66) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "119" "" } \hspace #-0.96 \draw-line #'(0 . 2.66) \hspace #-0.67 \draw-line #'(0 . 2.66) \hspace #55.93 \draw-line #'(0 . 2.66) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "10" } "" } \hspace #-1.36 \draw-line #'(0 . 2.75) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "120" "" } \hspace #-0.96 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #0.21 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "HUITIÈME PARTIE" "" } \hspace #4.45 \draw-line #'(0 . 2.75) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.13) \hspace #3.12 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #19.59 \draw-line #'(14.13 . 0) \hspace #21.01 \draw-line #'(0 . 1.13) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.23"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "11" \fontsize #-1.5 ":" \fontsize #-1.5 "Arpèges" \fontsize #-1.5 "brisés" } "" } \hspace #-1.36 \draw-line #'(0 . 2.18) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "122" "" } \hspace #-0.96 \draw-line #'(0 . 2.18) \hspace #-0.67 \draw-line #'(0 . 2.18) \hspace #0.21 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-2.6 "TRAITS DIFFICILES" "" } \hspace #4.45 \draw-line #'(0 . 2.18) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.86) \hspace #3.12 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #7.08 \override #'(line-width . 48.45) \justify-line { \bold \fontsize #-4.6 "TIRÉS D’OUVRAGES SYMPHONIQUES ET DRAMATIQUES" "" } \hspace #-0.80 \draw-line #'(0 . 1.86) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "193" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.00"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.37) \hspace #3.12 \draw-line #'(0 . 1.37) \hspace #-0.67 \draw-line #'(0 . 1.37) \hspace #9.10 \draw-line #'(31.49 . 0) \hspace #14.14 \draw-line #'(0 . 1.37) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.73"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "12" \fontsize #-1.5 ":" \fontsize #-1.5 "Arpèges" } "" } \hspace #-1.36 \draw-line #'(0 . 0.65) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "126" "" } \hspace #-0.96 \draw-line #'(0 . 0.65) \hspace #-0.67 \draw-line #'(0 . 0.65) \hspace #55.93 \draw-line #'(0 . 0.65) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "13" \fontsize #-1.5 ":" \fontsize #-1.5 "Arpèges" \fontsize #-1.5 "brisés" } "" } \hspace #-1.36 \draw-line #'(0 . 2.75) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "128" "" } \hspace #-0.96 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #55.93 \draw-line #'(0 . 2.75) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.53) \hspace #3.12 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "ADAM" \fontsize #-3.5 "(A.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Le Bijou Perdu" \fontsize #-3.5 "(Ouverture)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.53) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "194" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.60"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "14" } "" } \hspace #-1.36 \draw-line #'(0 . 1.78) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "130" "" } \hspace #-0.96 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #55.93 \draw-line #'(0 . 1.78) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.70) \hspace #3.12 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "BEETHOVEN" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Léonore" \fontsize #-3.5 "(Ouverture)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.70) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "196" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.76"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "15" } "" } \hspace #-1.36 \draw-line #'(0 . 1.61) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "132" "" } \hspace #-0.96 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #55.93 \draw-line #'(0 . 1.61) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.61) \hspace #3.12 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Messe Solennelle" \fontsize #-3.5 "(Credo)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.61) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "196" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.60"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "16" } "" } \hspace #-1.36 \draw-line #'(0 . 1.78) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "133" "" } \hspace #-0.96 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #55.93 \draw-line #'(0 . 1.78) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.45) \hspace #3.12 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Symphonie Héroïque" \fontsize #-3.5 "(Final)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.45) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "197" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.J." \fontsize #-1.5 "17" \fontsize #-1.5 ":" \fontsize #-1.5 "sur" \fontsize #-1.5 "le" \fontsize #-1.5 "Trille" } "" } \hspace #-1.36 \draw-line #'(0 . 1.86) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "134" "" } \hspace #-0.96 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #55.93 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.76"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.61) \hspace #3.12 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "BERLIOZ" \fontsize #-3.5 "(H.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "L’Enfance du Christ" \fontsize #-3.5 "(Trio" \fontsize #-3.5 "des" \fontsize #-3.5 "Jeunes" \fontsize #-3.5 "Ismaëlites)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.61) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "197" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.75) \hspace #3.12 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "La Damnation de Faust" \fontsize #-3.5 "(Menuet" \fontsize #-3.5 "des" \fontsize #-3.5 "Follets)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.75) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "197" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "CINQUIÈME PARTIE" "" } \hspace #2.68 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #55.93 \draw-line #'(0 . 1.94) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #22.82 \draw-line #'(16.15 . 0) \hspace #19.63 \draw-line #'(0 . 1.13) \hspace #3.12 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #55.93 \draw-line #'(0 . 1.13) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.77"
\markup \line { \hspace #59.80 \draw-line #'(0 . 0.65) \hspace #3.12 \draw-line #'(0 . 0.65) \hspace #-0.67 \draw-line #'(0 . 0.65) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "BIZET" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Carmen" \fontsize #-3.5 "(Entr’acte)" } "" } \hspace #-0.80 \draw-line #'(0 . 0.65) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "198" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.87"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-3 "VINGT-QUATRE ÉTUDES PROGRESSIVES" "" } \hspace #2.68 \draw-line #'(0 . 2.50) \hspace #3.12 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "DEBUSSY" \fontsize #-3.5 "(Cl.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Prélude à l’Après-midi d’un Faune" } "" } \hspace #-0.80 \draw-line #'(0 . 2.50) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "198" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-4.4 "DANS TOUS LES TONS, SUR LES PRINCIPALES DIFFICULTÉS" "" } \hspace #2.68 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #55.93 \draw-line #'(0 . 1.94) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #16.76 \draw-line #'(28.10 . 0) \hspace #13.74 \draw-line #'(0 . 1.29) \hspace #3.12 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.57"
\markup \line { \hspace #59.80 \draw-line #'(0 . 0.81) \hspace #3.12 \draw-line #'(0 . 0.81) \hspace #-0.67 \draw-line #'(0 . 0.81) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "DELIBES" \fontsize #-3.5 "(L.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Coppélia" \concat { \fontsize #-3.5 "(1" \raise #0.7 \fontsize #-3.5 "er" } \fontsize #-3.5 "Acte)" } "" } \hspace #-0.80 \draw-line #'(0 . 0.81) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "198" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.75) \hspace #3.12 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "GAUBERT" \fontsize #-3.5 "(P.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Ballet de Philotis" \concat { \fontsize #-3.5 "(1" \raise #0.7 \fontsize #-3.5 "er" } \fontsize #-3.5 "Acte)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.75) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "199" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #1.82 \override #'(line-width . 58.14) \justify-line { \line { \fontsize #-1.5 "Etudes" \fontsize #-1.5 "progressives:" \hspace #1.4 \fontsize #-3.5 "E.P." \fontsize #-1.5 "1:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’égalité" \fontsize #-1.5 "des" \fontsize #-1.5 "doigts" } "" } \hspace #-1.36 \draw-line #'(0 . 1.53) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "135" "" } \hspace #-0.96 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #55.93 \draw-line #'(0 . 1.53) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.86) \hspace #3.12 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "GLÜCK" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Orphée et Eurydice" \fontsize #-3.5 "(Ballet)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.86) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "200" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "2:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "mordant" } "" } \hspace #-1.36 \draw-line #'(0 . 1.45) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "136" "" } \hspace #-0.96 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #55.93 \draw-line #'(0 . 1.45) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "GOUNOD" \fontsize #-3.5 "(Ch.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Faust" \concat { \fontsize #-3.5 "(4" \raise #0.7 \fontsize #-3.5 "e" } \fontsize #-3.5 "Acte)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "200" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "3:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’index" \fontsize #-1.5 "de" \fontsize #-1.5 "la" \fontsize #-1.5 "main" \fontsize #-1.5 "droite" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "137" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Roméo et Juliette" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "200" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "4:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "legato" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "138" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "HALÉVY" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "La Juive" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "200" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "5:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "martelé" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "139" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.19"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.18) \hspace #3.12 \draw-line #'(0 . 2.18) \hspace #-0.67 \draw-line #'(0 . 2.18) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \hspace #3.5 \fontsize #-3.5 "»" \hspace #3 \fontsize #-3.5 "(Solo" \fontsize #-3.5 "du" \fontsize #-3.5 "Ballet)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.18) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "201" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.24"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "6:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "simple" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-1.36 \draw-line #'(0 . 1.13) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "140" "" } \hspace #-0.96 \draw-line #'(0 . 1.13) \hspace #-0.67 \draw-line #'(0 . 1.13) \hspace #55.93 \draw-line #'(0 . 1.13) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.27"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.10) \hspace #3.12 \draw-line #'(0 . 2.10) \hspace #-0.67 \draw-line #'(0 . 2.10) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "INDY" \fontsize #-3.5 "(V." \fontsize #-3.5 "d’)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Wallenstein" } "" } \hspace #-0.80 \draw-line #'(0 . 2.10) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "202" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "7:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’articulation" \fontsize #-1.5 "Te-Re" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "141" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "LACOME" \fontsize #-3.5 "(P.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Fête Galante" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "203" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "8:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "la" \fontsize #-1.5 "souplesse" \fontsize #-1.5 "des" \fontsize #-1.5 "lèvres" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "142" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "LALO" \fontsize #-3.5 "(E.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Namouna" \fontsize #-3.5 "(Finale" \fontsize #-3.5 "de" \fontsize #-3.5 "la" \fontsize #-3.5 "Variation)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "203" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.00"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "9:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’expression" } "" } \hspace #-1.36 \draw-line #'(0 . 1.37) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "143" "" } \hspace #-0.96 \draw-line #'(0 . 1.37) \hspace #-0.67 \draw-line #'(0 . 1.37) \hspace #55.93 \draw-line #'(0 . 1.37) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.94) \hspace #3.12 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "LISZT" \fontsize #-3.5 "(Fr.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Divine Comédie" \fontsize #-3.5 "(Magnificat)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.94) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "203" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "10:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’expression" \fontsize #-1.5 "et" \fontsize #-1.5 "la" \fontsize #-1.5 "souplesse" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #3.12 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "MASSÉ" \fontsize #-3.5 "(V.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Galathée" \fontsize #-3.5 "(Entr’acte)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "204" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.16"
\markup \line { \hspace #28.06 \override #'(line-width . 31.89) \justify-line { \line { \fontsize #-1.5 "dans" \fontsize #-1.5 "la" \fontsize #-1.5 "sonorité" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "144" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.27"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.10) \hspace #3.12 \draw-line #'(0 . 2.10) \hspace #-0.67 \draw-line #'(0 . 2.10) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Les Noces de Jeannette" } "" } \hspace #-0.80 \draw-line #'(0 . 2.10) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "204" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "11:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "trilles" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "145" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-4.3 "MENDELSSOHN" \fontsize #-3.5 "(F.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Fileuse" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "205" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "12:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "grupetto" \fontsize #-1.5 "et" \fontsize #-1.5 "pour" \fontsize #-1.5 "l’expression" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "146" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Le Songe d’une Nuit d’Eté" \fontsize #-3.5 "(Scherzo)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "205" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "13:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’ampleur" \fontsize #-1.5 "du" \fontsize #-1.5 "son" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "147" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "MEYERBEER" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Les Huguenots" \fontsize #-3.5 "(Acte" \fontsize #-3.5 "II)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "206" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.16"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "14:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’articulation" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "148" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "MOZART" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "La Flûte Enchantée" \fontsize #-3.5 "(Ouverture)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "206" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "15:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’articulation" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "149" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "PALADILHE" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Patrie" \fontsize #-3.5 "(Ballet)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "207" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "16:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "octaves" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "150" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "PLANQUETTE" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Rip" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "207" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.08"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "17:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "triple" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-1.36 \draw-line #'(0 . 1.29) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "151" "" } \hspace #-0.96 \draw-line #'(0 . 1.29) \hspace #-0.67 \draw-line #'(0 . 1.29) \hspace #55.93 \draw-line #'(0 . 1.29) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "RABAUD" \fontsize #-3.5 "(H.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Divertissement sur des Chansons Russes" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "207" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "18:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "la" \fontsize #-1.5 "petite" \fontsize #-1.5 "note" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "152" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.27"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.10) \hspace #3.12 \draw-line #'(0 . 2.10) \hspace #-0.67 \draw-line #'(0 . 2.10) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Marouf" } "" } \hspace #-0.80 \draw-line #'(0 . 2.10) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "208" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "19:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "arpèges" \fontsize #-1.5 "et" \fontsize #-1.5 "pour" \fontsize #-1.5 "différents" } "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #3.12 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.35"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.02) \hspace #3.12 \draw-line #'(0 . 2.02) \hspace #-0.67 \draw-line #'(0 . 2.02) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "RAVEL" \fontsize #-3.5 "(M.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Daphnis et Chloé" } "" } \hspace #-0.80 \draw-line #'(0 . 2.02) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "209" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.17"
\markup \line { \hspace #28.06 \override #'(line-width . 31.89) \justify-line { \fontsize #-1.5 "intervalles" "" } \hspace #-1.36 \draw-line #'(0 . 1.21) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "153" "" } \hspace #-0.96 \draw-line #'(0 . 1.21) \hspace #-0.67 \draw-line #'(0 . 1.21) \hspace #55.93 \draw-line #'(0 . 1.21) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.19"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.18) \hspace #3.12 \draw-line #'(0 . 2.18) \hspace #-0.67 \draw-line #'(0 . 2.18) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-4.3 "RIMSKY-KORSAKOFF" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Capriccio Espagnol" } "" } \hspace #-0.80 \draw-line #'(0 . 2.18) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "209" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "20:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "trilles" } "" } \hspace #-1.36 \draw-line #'(0 . 1.94) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "154" "" } \hspace #-0.96 \draw-line #'(0 . 1.94) \hspace #-0.67 \draw-line #'(0 . 1.94) \hspace #55.93 \draw-line #'(0 . 1.94) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.83"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.53) \hspace #3.12 \draw-line #'(0 . 1.53) \hspace #-0.67 \draw-line #'(0 . 1.53) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #1.8 \fontsize #-3.5 "»" \hspace #5 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Conte Féérique" } "" } \hspace #-0.80 \draw-line #'(0 . 1.53) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "210" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "21:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "articulations" } "" } \hspace #-1.36 \draw-line #'(0 . 1.70) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "155" "" } \hspace #-0.96 \draw-line #'(0 . 1.70) \hspace #-0.67 \draw-line #'(0 . 1.70) \hspace #55.93 \draw-line #'(0 . 1.70) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.45) \hspace #3.12 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #1.8 \fontsize #-3.5 "»" \hspace #5 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Grande Pâque Russe" } "" } \hspace #-0.80 \draw-line #'(0 . 1.45) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "210" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.59"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "22:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "l’articulation" \fontsize #-1.5 "de" \fontsize #-1.5 "deux" \fontsize #-1.5 "en" \fontsize #-1.5 "deux" } "" } \hspace #-1.36 \draw-line #'(0 . 1.78) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "156" "" } \hspace #-0.96 \draw-line #'(0 . 1.78) \hspace #-0.67 \draw-line #'(0 . 1.78) \hspace #55.93 \draw-line #'(0 . 1.78) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.92"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.45) \hspace #3.12 \draw-line #'(0 . 1.45) \hspace #-0.67 \draw-line #'(0 . 1.45) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #1.8 \fontsize #-3.5 "»" \hspace #5 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Shéhérazade" } "" } \hspace #-0.80 \draw-line #'(0 . 1.45) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "210" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "23:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "diverses" \fontsize #-1.5 "articulations" } "" } \hspace #-1.36 \draw-line #'(0 . 1.86) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "157" "" } \hspace #-0.96 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #55.93 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.00"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.37) \hspace #3.12 \draw-line #'(0 . 1.37) \hspace #-0.67 \draw-line #'(0 . 1.37) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "ROSSINI" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Guillaume Tell" \fontsize #-3.5 "(Ouverture)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.37) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "211" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.51"
\markup \line { \hspace #22.01 \override #'(line-width . 37.95) \justify-line { \line { \fontsize #-3.5 "E.P." \fontsize #-1.5 "24:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "la" \fontsize #-1.5 "vélocité" } "" } \hspace #-1.36 \draw-line #'(0 . 1.86) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "158" "" } \hspace #-0.96 \draw-line #'(0 . 1.86) \hspace #-0.67 \draw-line #'(0 . 1.86) \hspace #55.93 \draw-line #'(0 . 1.86) \raise #0 "" }
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #59.80 \draw-line #'(0 . 1.61) \hspace #3.12 \draw-line #'(0 . 1.61) \hspace #-0.67 \draw-line #'(0 . 1.61) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "SAINT" \fontsize #-3.5 "SAENS" \fontsize #-3.5 "(C.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Ascanio" \fontsize #-3.5 "(Ballet)" } "" } \hspace #-0.80 \draw-line #'(0 . 1.61) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "211" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.75) \hspace #3.12 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Danse Macabre" } "" } \hspace #-0.80 \draw-line #'(0 . 2.75) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "211" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.94"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #0.5 "SIXIÈME PARTIE" "" } \hspace #2.68 \draw-line #'(0 . 2.42) \hspace #3.12 \draw-line #'(0 . 2.42) \hspace #-0.67 \draw-line #'(0 . 2.42) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "SCHUMANN" \fontsize #-3.5 "(R.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \concat { \bold \italic \fontsize #-1.5 "1" \raise #0.7 \bold \italic \fontsize #-5.5 "ère" } \bold \italic \fontsize #-1.5 "Symphonie" } "" } \hspace #-0.80 \draw-line #'(0 . 2.42) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "212" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.33"
\markup \line { \hspace #22.82 \draw-line #'(16.15 . 0) \hspace #19.63 \draw-line #'(0 . 1.05) \hspace #3.12 \draw-line #'(0 . 1.05) \hspace #-0.67 \draw-line #'(0 . 1.05) \hspace #55.93 \draw-line #'(0 . 1.05) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.89"
\markup \line { \hspace #5.86 \override #'(line-width . 50.06) \justify-line { "" \bold \fontsize #-2.8 "DOUZE GRANDES ÉTUDES DE VIRTUOSITÉ" "" } \hspace #2.68 \draw-line #'(0 . 2.50) \hspace #3.12 \draw-line #'(0 . 2.50) \hspace #-0.67 \draw-line #'(0 . 2.50) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \hspace #3.5 \fontsize #-3.5 "»" \hspace #3 \fontsize #-3.5 "(Final)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.50) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "212" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.54"
\markup \line { \hspace #59.80 \draw-line #'(0 . 2.83) \hspace #3.12 \draw-line #'(0 . 2.83) \hspace #-0.67 \draw-line #'(0 . 2.83) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "STRAUSS" \fontsize #-3.5 "(R.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Symphonie Domestique" \fontsize #-3.5 "(Op." \fontsize #-3.5 "53)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.83) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "212" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.94"
\markup \line { \hspace #0.53 \override #'(line-width . 59.43) \justify-line { \line { \fontsize #-1.5 "Etude" \fontsize #-1.5 "de" \fontsize #-1.5 "virtuosité:" \fontsize #-3.5 "E.V." \fontsize #-1.5 "1:" } "" } \hspace #-1.36 \draw-line #'(0 . 2.42) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "159" "" } \hspace #-0.96 \draw-line #'(0 . 2.42) \hspace #-0.67 \draw-line #'(0 . 2.42) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "TAFFANEL" \fontsize #-3.5 "(P.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Quintette pour instruments à vent" } "" } \hspace #-0.80 \draw-line #'(0 . 2.42) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "213" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #18.54 \override #'(line-width . 41.42) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "2:" } "" } \hspace #-1.36 \draw-line #'(0 . 2.58) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "160" "" } \hspace #-0.96 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "THOMAS" \fontsize #-3.5 "(A.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Mignon" \fontsize #-3.5 "(Ouverture)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.58) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "214" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.54"
\markup \line { \hspace #18.54 \override #'(line-width . 41.42) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "3:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "triple" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-1.36 \draw-line #'(0 . 2.83) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "161" "" } \hspace #-0.96 \draw-line #'(0 . 2.83) \hspace #-0.67 \draw-line #'(0 . 2.83) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \fontsize #-3.5 "VERDI" "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Rigoletto" } "" } \hspace #-0.80 \draw-line #'(0 . 2.83) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "215" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.54"
\markup \line { \hspace #18.54 \override #'(line-width . 41.42) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "4:" } "" } \hspace #-1.36 \draw-line #'(0 . 2.83) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "162" "" } \hspace #-0.96 \draw-line #'(0 . 2.83) \hspace #-0.67 \draw-line #'(0 . 2.83) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "WAGNER" \fontsize #-3.5 "(R.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Le Crépuscule des Dieux" \fontsize #-3.5 "(Scène" \fontsize #-3.5 "Finale)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.83) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "216" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #18.54 \override #'(line-width . 41.42) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "5:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "le" \fontsize #-1.5 "double" \fontsize #-1.5 "coup" \fontsize #-1.5 "de" \fontsize #-1.5 "langue" } "" } \hspace #-1.36 \draw-line #'(0 . 2.75) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "164" "" } \hspace #-0.96 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \hspace #3 \fontsize #-3.5 "»" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Siegfried" \fontsize #-3.5 "(Les" \fontsize #-3.5 "Murmures" \fontsize #-3.5 "de" \fontsize #-3.5 "la" \fontsize #-3.5 "Forêt)" } "" } \hspace #-0.80 \draw-line #'(0 . 2.75) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "217" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.62"
\markup \line { \hspace #18.54 \override #'(line-width . 41.42) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "6:" \fontsize #-1.5 "A –" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "octaves" } "" } \hspace #-1.36 \draw-line #'(0 . 2.75) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "165" "" } \hspace #-0.96 \draw-line #'(0 . 2.75) \hspace #-0.67 \draw-line #'(0 . 2.75) \hspace #-0.75 \override #'(line-width . 14.29) \justify-line { \line { \fontsize #-3.5 "WIDOR" \fontsize #-3.5 "(Ch." \fontsize #-3.5 "M.)" } "" } \hspace #-0.80 \override #'(line-width . 41.58) \justify-line { \line { \fontsize #-1.5 "–" \bold \italic \fontsize #-1.5 "Romance du Conte d’Avril" } "" } \hspace #-0.80 \draw-line #'(0 . 2.75) \hspace #-0.51 \override #'(line-width . 4.44) \justify-line { "" \fontsize #-1.5 "217" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #25.08 \override #'(line-width . 34.88) \justify-line { \line { \fontsize #-1.5 "B –" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "doubles" \fontsize #-1.5 "octaves" } "" } \hspace #-1.36 \draw-line #'(0 . 2.58) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "166" "" } \hspace #-0.96 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.93 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.94"
\markup \line { \hspace #18.29 \override #'(line-width . 41.66) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "7:" \fontsize #-1.5 "Pour" \fontsize #-1.5 "les" \fontsize #-1.5 "arpèges" \fontsize #-1.5 "brisés" } "" } \hspace #-1.36 \draw-line #'(0 . 2.42) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "167" "" } \hspace #-0.96 \draw-line #'(0 . 2.42) \hspace #-0.67 \draw-line #'(0 . 2.42) \hspace #55.93 \draw-line #'(0 . 2.42) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #18.29 \override #'(line-width . 41.66) \justify-line { \line { \fontsize #-3.5 "E.V." \fontsize #-1.5 "8:" } "" } \hspace #-1.36 \draw-line #'(0 . 2.58) \hspace #-0.84 \override #'(line-width . 3.71) \justify-line { "" \fontsize #-1.5 "168" "" } \hspace #-0.96 \draw-line #'(0 . 2.58) \hspace #-0.67 \draw-line #'(0 . 2.58) \hspace #55.93 \draw-line #'(0 . 2.58) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #78.37 \draw-line #'(10.82 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "-2.77"
\markup \line { \hspace #89.67 \override #'(line-width . 4.60) \justify-line { "" \fontsize #-1 "FIN" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.77"
\markup \line { \hspace #94.68 \draw-line #'(10.50 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "0.44"
\markup \line { \hspace #59.15 \override #'(line-width . 9.69) \justify-line { "" \line { \fontsize #-2 "A.L" \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% ===== page -1 =====
\bookpart {
\markup \vspace #11.25
\noPageBreak
\euterpes-space "13.07"
\markup \line { \hspace #23.22 \override #'(line-width . 77.60) \justify-line { \fontsize #8 "TABLATURE" \fontsize #8 "CHROMATIQUE" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.59
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #40.02 \override #'(line-width . 43.76) \justify-line { \fontsize #8 "DE" \fontsize #8 "LA" \fontsize #8 "FLÛTE" } \raise #0 "" }
}

% facsimile only: end
% facsimile only: begin
% ===== page 0 =====
% facsimile only: end
%{ optimized only:
% ===== page IV =====
%}
\bookpart {
% facsimile only: begin
\markup \vspace #3.04
\noPageBreak
\euterpes-space "4.77"
% facsimile only: end
%{ optimized only:
\markup \vspace #2.36
\noPageBreak
\euterpes-space "4.11"
\markup \line { \hspace #5.70 \override #'(line-width . 9.85) \justify-line { "IV" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-1.63"
%}
\markup \line { \hspace #45.43 \override #'(line-width . 76.71) \justify-line { \fontsize #8 "TABLATURE" \fontsize #8 "CHROMATIQUE" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.54
\noPageBreak
\euterpes-space "0.41"
\markup \line { \hspace #61.57 \override #'(line-width . 43.60) \justify-line { \fontsize #8 "DE" \fontsize #8 "LA" \fontsize #8 "FLÛTE" } \raise #0 "" }
\noPageBreak
\euterpes-space "-14.58"
\markup \line { \hspace #1.82 \image #Y #166.34 "tg-tablature-1.png" }
}

% ===== page 1 =====
\bookpart {
\markup \vspace #1.91
\noPageBreak
\euterpes-space "3.62"
\markup \line { \hspace #112.44 \override #'(line-width . 13.32) \justify-line { "" "1" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.45
\noPageBreak
\euterpes-space "1.18"
\markup \line { \hspace #63.59 \override #'(line-width . 37.71) \justify-line { "" \line { \concat { \fontsize #4 "2" \raise #0.7 "ème" } \fontsize #4 "Octave" \fontsize #4 "-" \fontsize #4 "Médium" } "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.52"
\markup \line { \hspace #1.01 \image #Y #71.46 "tg-tablature-2.png" }
\noPageBreak
\markup \vspace #3.8
\noPageBreak
\euterpes-space "2.08"
\markup \line { \hspace #66.82 \override #'(line-width . 31.73) \justify-line { "" \line { \concat { \fontsize #4 "3" \raise #0.7 "ème" } \fontsize #4 "Octave" \fontsize #4 "-" \fontsize #4 "Aigu" } "" } \raise #0 "" }
\noPageBreak
\euterpes-space "1.00"
\markup \line { \hspace #1.01 \image #Y #73.80 "tg-tablature-3.png" }
}

% ===== page 2 =====
\bookpart {
\markup \vspace #2.36
\noPageBreak
\euterpes-space "4.11"
\markup \line { \hspace #5.70 \override #'(line-width . 9.85) \justify-line { "2" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #2.05
\noPageBreak
\euterpes-space "1.77"
\markup \line { \hspace #44.29 \override #'(line-width . 43.85) \justify-line { "" \bold \fontsize #-1 "CONSEILS POUR LE TRAVAIL JOURNALIER" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.10"
\markup \line { \hspace #55.68 \draw-line #'(20.51 . 0) \raise #0 "" }
\noPageBreak
\markup \vspace #3.12
\noPageBreak
\euterpes-space "2.87"
\markup \line { \hspace #26.05 \override #'(line-width . 17.36) \justify-line { "" \line { \concat { \fontsize #-1 "1" \raise #0.7 \fontsize #-5 "er" } \fontsize #-1 "TIERS" } "" } \hspace #25.85 \override #'(line-width . 22.61) \justify-line { "" \line { \concat { \fontsize #-1 "2" \raise #0.7 \fontsize #-5 "e" } \fontsize #-1 "TIERS" } "" } \hspace #21.01 \override #'(line-width . 9.45) \justify-line { "" \line { \concat { \fontsize #-1 "3" \raise #0.7 \fontsize #-5 "e" } \fontsize #-1 "TIERS" } "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.68"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Lundi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #0.54 \override #'(line-width . 27.70) \justify-line { \line { "Gammes" "Coulées" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { \line { "Arpèges" "en" "accords" "parfaits" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Etudes" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.59"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Mardi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #0.54 \override #'(line-width . 27.70) \justify-line { \line { "Gammes" \fontsize #-2 "(Articulations" \fontsize #-2 "variées)" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { \line { "Trilles" "-" "Sons" "filés" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Morceaux" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.51"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Mercredi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #5.22 \override #'(line-width . 16.96) \justify-line { "" "»" "" } \hspace #5.82 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { \line { "Arpèges" "en" "accords" "de" \concat { "7" \raise #0.7 \fontsize #-4 "me" } "dominante" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Etudes" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.51"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Jeudi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #5.22 \override #'(line-width . 16.96) \justify-line { "" "»" "" } \hspace #5.82 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { \line { "Tierces" "-" "Sons" "filés" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Morceaux" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.43"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Vendredi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #5.22 \override #'(line-width . 16.96) \justify-line { "" "»" "" } \hspace #5.82 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { "Intervalles" "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Etudes" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.43"
\markup \line { \hspace #5.54 \override #'(line-width . 13.24) \justify-line { \bold "Samedi" "" } \hspace #-0.47 \draw-line #'(0 . 3.31) \hspace #5.22 \override #'(line-width . 16.96) \justify-line { "" "»" "" } \hspace #5.82 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 60.48) \justify-line { \line { "Arpèges" "en" "accords" "de" \concat { "7" \raise #0.7 \fontsize #-4 "me" } \concat { "dom" \raise #0.7 \fontsize #-4 "te" } "-" "Gammes" "chromatiques" "-" } "" } \hspace #-0.23 \draw-line #'(0 . 3.31) \hspace #0.29 \override #'(line-width . 11.14) \justify-line { "Morceaux" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.22"
\markup \line { \hspace #19.51 \draw-line #'(0 . 3.31) \hspace #29.20 \draw-line #'(0 . 3.31) \hspace #0.62 \override #'(line-width . 20.11) \justify-line { \line { "Sons" "filés" } "" } \hspace #40.14 \draw-line #'(0 . 3.31) \raise #0 "" }
\noPageBreak
\euterpes-space "-0.55"
\markup \line { \hspace #44.62 \draw-line #'(42.80 . 0) \raise #0 "" }
\noPageBreak
\markup \vspace #1.19
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #6.91 \override #'(line-width . 24.14) \justify-line { "Travail" "de" "sons" "filés:" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #31.70 \override #'(line-width . 3.80) \justify-line { "1º" "" } \hspace #-1.04 \override #'(line-width . 2.50) \justify-line { \bold \italic "p;" "" } \hspace #1.63 \override #'(line-width . 3.63) \justify-line { "2º" "" } \hspace #-1.04 \override #'(line-width . 3.07) \justify-line { \bold \italic "f;" "" } \hspace #1.55 \override #'(line-width . 3.71) \justify-line { "3º" "" } \hspace #-1.04 \override #'(line-width . 2.42) \justify-line { \bold \italic "p" "" } \hspace #6.55 \override #'(line-width . 3.39) \justify-line { \bold \italic "f;" "" } \hspace #1.71 \override #'(line-width . 3.55) \justify-line { "4º" "" } \hspace #-1.04 \override #'(line-width . 1.86) \justify-line { \bold \italic "f" "" } \hspace #5.82 \override #'(line-width . 3.47) \justify-line { \bold \italic "p;" "" } \hspace #1.71 \override #'(line-width . 3.96) \justify-line { "5º" "" } \hspace #-0.96 \override #'(line-width . 2.18) \justify-line { \bold \italic "p" "" } \hspace #6.87 \override #'(line-width . 2.02) \justify-line { \bold \italic "f" "" } \hspace #6.47 \override #'(line-width . 3.63) \justify-line { \bold \italic "p." "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.75"
\markup \line { \hspace #57.54 \raise #0.45 \concat { \draw-line #'(6.46 . 0.42) \hspace #-6.46 \draw-line #'(6.46 . -0.42) } }
\noPageBreak
\euterpes-space "-2.79"
\markup \line { \hspace #76.51 \raise #0.45 \concat { \raise #0.42 \draw-line #'(6.46 . -0.42) \hspace #-6.46 \raise #-0.42 \draw-line #'(6.46 . 0.42) } }
\noPageBreak
\euterpes-space "-2.79"
\markup \line { \hspace #96.94 \raise #0.45 \concat { \draw-line #'(6.62 . 0.42) \hspace #-6.62 \draw-line #'(6.62 . -0.42) } }
\noPageBreak
\euterpes-space "-2.80"
\markup \line { \hspace #106.79 \raise #0.45 \concat { \raise #0.42 \draw-line #'(6.62 . -0.42) \hspace #-6.62 \raise #-0.42 \draw-line #'(6.62 . 0.42) } }
\noPageBreak
\markup \vspace #0.88
\noPageBreak
\euterpes-space "0.59"
\markup \line { \hspace #6.91 \override #'(line-width . 87.12) \justify-line { "Etude" "des" "Gammes:" "Doit" "être" "faite" "au" "métronome" "et" "en" "variant" "les" "articulations." } \raise #0 "" }
\noPageBreak
\markup \vspace #4.93
\noPageBreak
\euterpes-space "4.67"
\markup \line { \hspace #54.95 \override #'(line-width . 22.45) \justify-line { "" \bold \fontsize #-1 "CONSEILS GÉNÉRAUX" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #3.69
\noPageBreak
\euterpes-space "3.43"
\markup \line { \hspace #8.93 \override #'(line-width . 76.87) \justify-line { "1º" "Maintenir" "d’une" "façon" "absolue" "le" "diapason.—" "2º" "Soigner" "la" "sonorité." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.36"
\markup \line { \hspace #8.93 \override #'(line-width . 118.45) \justify-line { \fontsize #0.5 "En" \fontsize #0.5 "travaillant" \fontsize #0.5 "tout" \fontsize #0.5 "Exercice" \fontsize #0.5 "ou" \fontsize #0.5 "toute" \fontsize #0.5 "Etude," \fontsize #0.5 "et" \fontsize #0.5 "quel" \fontsize #0.5 "que" \fontsize #0.5 "soit" \fontsize #0.5 "son" \fontsize #0.5 "degré" \fontsize #0.5 "de" \fontsize #0.5 "difficulté," \fontsize #0.5 "l’élève" \fontsize #0.5 "aura" \fontsize #0.5 "toujours" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.56"
\markup \line { \hspace #5.54 \override #'(line-width . 121.85) \justify-line { \fontsize #0.5 "présente" \fontsize #0.5 "à" \fontsize #0.5 "l’esprit" \fontsize #0.5 "cette" \fontsize #0.5 "règle" \fontsize #0.5 "que:" \fontsize #0.5 "sonorité," \fontsize #0.5 "pureté" \fontsize #0.5 "de" \fontsize #0.5 "son" \fontsize #0.5 "et" \fontsize #0.5 "justesse" \fontsize #0.5 "rigoureuse" \fontsize #0.5 "doivent" \fontsize #0.5 "passer" \fontsize #0.5 "avant" \fontsize #0.5 "le" \fontsize #0.5 "souci" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #5.54 \override #'(line-width . 12.60) \justify-line { \fontsize #0.5 "des" \fontsize #0.5 "doigtés." } \raise #0 "" }
\noPageBreak
\markup \vspace #5.95
\noPageBreak
\euterpes-space "5.68"
\markup \line { \hspace #53.02 \override #'(line-width . 25.92) \justify-line { "" \bold \fontsize #-1 "MONTAGE DE LA FLÛTE" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #3.69
\noPageBreak
\euterpes-space "3.43"
\markup \line { \hspace #8.93 \override #'(line-width . 118.45) \justify-line { \fontsize #0.5 "La" \fontsize #0.5 "Flûte" \fontsize #0.5 "se" \fontsize #0.5 "compose" \fontsize #0.5 "de" \fontsize #0.5 "trois" \fontsize #0.5 "parties" \fontsize #0.5 "démontables," \fontsize #0.5 "savoir:" \fontsize #0.5 "la" \italic \fontsize #0.5 "Tête," \fontsize #0.5 "qui" \fontsize #0.5 "comprend" \fontsize #0.5 "l’embouchure;" \fontsize #0.5 "le" \italic \fontsize #0.5 "Corps," \fontsize #0.5 "qui" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #5.54 \override #'(line-width . 43.52) \justify-line { \fontsize #0.5 "contient" \fontsize #0.5 "tous" \fontsize #0.5 "les" \fontsize #0.5 "anneaux," \fontsize #0.5 "enfin" \fontsize #0.5 "le" \italic \fontsize #0.5 "Bout." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #8.93 \override #'(line-width . 118.45) \justify-line { \fontsize #0.5 "Normalement," \fontsize #0.5 "la" \fontsize #0.5 "Flûte" \fontsize #0.5 "se" \fontsize #0.5 "monte" \fontsize #0.5 "toute" \fontsize #0.5 "droite," \fontsize #0.5 "c’est-à-dire" \fontsize #0.5 "que" \fontsize #0.5 "les" \fontsize #0.5 "barres" \fontsize #0.5 "du" \fontsize #0.5 "bout," \fontsize #0.5 "les" \fontsize #0.5 "anneaux" \fontsize #0.5 "et" \fontsize #0.5 "l’embou-" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #5.54 \override #'(line-width . 121.85) \justify-line { \fontsize #0.5 "chure" \fontsize #0.5 "doivent" \fontsize #0.5 "se" \fontsize #0.5 "trouver" \fontsize #0.5 "sur" \fontsize #0.5 "une" \fontsize #0.5 "même" \fontsize #0.5 "ligne." \fontsize #0.5 "Cependant," \fontsize #0.5 "pour" \fontsize #0.5 "certaines" \fontsize #0.5 "conformations" \fontsize #0.5 "de" \fontsize #0.5 "lèvres," \fontsize #0.5 "le" \fontsize #0.5 "trou" \fontsize #0.5 "de" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #5.54 \override #'(line-width . 121.85) \justify-line { \fontsize #0.5 "l’embouchure" \fontsize #0.5 "peut" \fontsize #0.5 "être" \fontsize #0.5 "ramené" \fontsize #0.5 "légèrement" \fontsize #0.5 "en" \fontsize #0.5 "dedans;" \fontsize #0.5 "il" \fontsize #0.5 "en" \fontsize #0.5 "est" \fontsize #0.5 "de" \fontsize #0.5 "même" \fontsize #0.5 "pour" \fontsize #0.5 "le" \fontsize #0.5 "bout" \fontsize #0.5 "de" \fontsize #0.5 "droite," \fontsize #0.5 "qui" \fontsize #0.5 "peut" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #5.54 \override #'(line-width . 81.07) \justify-line { \fontsize #0.5 "être" \fontsize #0.5 "décentré" \fontsize #0.5 "d’un" \fontsize #0.5 "ou" \fontsize #0.5 "deux" \fontsize #0.5 "millimètres" \fontsize #0.5 "selon" \fontsize #0.5 "la" \fontsize #0.5 "longueur" \fontsize #0.5 "du" \fontsize #0.5 "petit" \fontsize #0.5 "doigt." } \raise #0 "" }
\noPageBreak
\markup \vspace #4.01
\noPageBreak
\euterpes-space "3.73"
\markup \line { \hspace #64.00 \override #'(line-width . 8.88) \justify-line { "" \line { \fontsize #-2 "A.L." \fontsize #-2 "16588" } "" } \raise #0 "" }
}

% ===== page 3 =====
\bookpart {
\markup \vspace #2.58
\noPageBreak
\euterpes-space "4.31"
\markup \line { \hspace #120.52 \override #'(line-width . 6.06) \justify-line { "" "3" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.14"
\markup \line { \hspace #58.18 \override #'(line-width . 14.94) \justify-line { "" \bold \fontsize #-1 "DE LA TENUE" "" } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.63"
\markup \line { \hspace #60.12 \draw-line #'(10.98 . 0) \raise #0 "" }
\noPageBreak
\markup \vspace #1.48
\noPageBreak
\euterpes-space "1.21"
\markup \line { \override #'(baseline-skip . 3.31) \column {
  \line { \hspace #7.72 \override #'(line-width . 24.63) \justify-line { \bold \fontsize #-4 "TENUE GÉNÉRALE DU CORPS." "" } \raise #0 "" }
  \vspace #0.48
  \line { \hspace #7.72 \override #'(line-width . 81.55) \justify-line { "La" "tenue" "générale" "doit" "être" "aisée" "et" "la" "ligne" "du" "corps" "harmonieuse." "On" "ne" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 84.86) \justify-line { "saurait" "trop" "se" "garder" "d’une" "pose" "guindée," "donc" "fatigante," "qui" "nuira" "fatalement" } \hspace #0.41 \override #'(line-width . 35.69) \justify-line { "" \bold \fontsize #1 "Tenue Générale de l’Exécutant" "" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 84.86) \justify-line { "à" "l’exécution," "tout" "en" "choquant" "l’auditoire." "Les" "coudes" "doivent" "rester" "détachés" "du" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 84.86) \justify-line { "tronc" "pour" "empêcher" "la" "compression" "des" "poumons," "mais" "ils" "ne" "devront" "cependant" "pas" } \hspace #0.41 \override #'(line-width . 35.69) \justify-line { "" \line { "Fig." "1" } "" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 21.80) \justify-line { "en" "être" "trop" "écartés." } \raise #0 "" }
  \line { \hspace #7.72 \override #'(line-width . 81.55) \justify-line { "Pour" "éviter" "une" "tenue" "défectueuse," "il" "faudra," "dès" "le" "début" "des" "études," "prendre" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 72.35) \justify-line { "l’habitude" "de" "jouer" "devant" "une" "glace" "afin" "de" "s’observer" "attentivement." } \raise #0 "" }
  \vspace #0.85
  \line { \hspace #7.72 \override #'(line-width . 21.40) \justify-line { \bold \fontsize #-4 "TENUE DE L’INSTRUMENT." "" } \raise #0 "" }
  \vspace #0.52
  \line { \hspace #7.72 \override #'(line-width . 81.55) \justify-line { "La" "Flûte" "doit" "être" "tenue" "dans" "une" "direction" "absolument" "parallèle" "à" "la" "ligne" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 84.86) \justify-line { "des" "lèvres;" "mais," "comme" "elle" "doit" "être" "un" "peu" "inclinée" "vers" "le" "sol," "il" "faut" "que" "la" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 84.86) \justify-line { "tête" "du" "flûtiste" "soit" "légèrement" "penchée" "à" "droite," "le" "visage" "un" "peu" "tourné" "vers" } \raise #0 "" }
  \line { \hspace #4.41 \override #'(line-width . 16.80) \justify-line { "l’épaule" "gauche." } \raise #0 "" }
  \vspace #0.85
  \line { \hspace #7.72 \override #'(line-width . 16.71) \justify-line { \bold \fontsize #-4 "TENUE DES DOIGTS." "" } \raise #0 "" }
  \vspace #0.65
  \line { \hspace #7.56 \override #'(line-width . 81.71) \justify-line { "Les" "doigts," "placés" "sur" "les" "touches" "et" "devant" "les" "clés" "qui" "leur" "sont" "assignées," } \raise #0 "" }
  \line { \hspace #4.24 \override #'(line-width . 85.03) \justify-line { "doivent" "tous," "à" "l’exception" "des" "deux" "pouces" "et" "de" "la" "première" "phalange" "de" "l’index" } \raise #0 "" }
  \line { \hspace #4.24 \override #'(line-width . 84.86) \justify-line { "gauche," "avoir" "une" "position" "arrondie," "de" "façon" "à" "frapper" "les" "touches" "ou" "les" "clés" } \raise #0 "" }
  \line { \hspace #4.24 \override #'(line-width . 83.57) \justify-line { "avec" "l’extrêmité" "des" "doigts" "qui" "ne" "doit" "pas" "se" "soulever" "au" "delà" "d’un" "centimètre." } \raise #0 "" }
  \vspace #0.73
  \line { \hspace #7.64 \override #'(line-width . 23.25) \justify-line { \bold \fontsize #-4 "TENUE DE LA MAIN DROITE." "" } \raise #0 "" }
  \vspace #0.65
  \line { \hspace #7.56 \override #'(line-width . 81.39) \justify-line { "La" "main" "droite" "doit" "être" "placée" "de" "telle" "sorte" "que" "les" "doigts" "se" "trouvent" } \raise #0 "" }
  \line { \hspace #4.24 \override #'(line-width . 84.70) \justify-line { "naturellement" "au" "dessus" "des" "plateaux," "un" "peu" "arrondis" "afin" "de" "se" "mouvoir" "sans" } \raise #0 "" }
  \line { \hspace #4.24 \override #'(line-width . 49.90) \justify-line { "raideur." "Le" "pouce" "se" "place" "sous" "le" "trou" "du" "Fa." } \raise #0 "" }
  \vspace #0.85
  \line { \hspace #7.47 \override #'(line-width . 23.42) \justify-line { \bold \fontsize #-4 "TENUE DE LA MAIN GAUCHE." "" } \raise #0 "" }
  \vspace #0.61
  \line { \hspace #7.39 \override #'(line-width . 81.47) \justify-line { "La" "flûte" "doit" "être" "placée" "dans" "la" "première" "phalange" "de" "l’index;" "le" "pouce" "doit" } \raise #0 "" }
  \line { \hspace #4.08 \override #'(line-width . 81.47) \justify-line { "être" "allongé" "et" "se" "mouvoir" "avec" "souplesse," "les" "autres" "doigts" "restant" "arrondis." } \raise #0 "" }
} }
\noPageBreak
\euterpes-space "-71.65"
\markup \line { \hspace #92.26 \image #Y #75.09 "tg-figure-1.png" }
\noPageBreak
\markup \vspace #1.08
\noPageBreak
\euterpes-space "-1.17"
\markup \line { \hspace #8.69 \override #'(line-width . 6.46) \justify-line { \line { \fontsize #-1 "Fig." \fontsize #-1 "2" } "" } \hspace #0.41 \override #'(line-width . 35.93) \justify-line { \bold \fontsize #1 "Position de l’Embouchure" "" } \hspace #24.23 \override #'(line-width . 6.46) \justify-line { \line { \fontsize #-1 "Fig." \fontsize #-1 "3" } "" } \hspace #0.41 \override #'(line-width . 41.58) \justify-line { \bold \fontsize #1 "Position des doigts sur la Flûte" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1.06
\noPageBreak
\euterpes-space "0.74"
\markup \line { \hspace #-0.60 \image #Y #53.29 "tg-figure-2.png" \hspace #16.16 \image #Y #53.29 "tg-figure-3.png" }
}

% ===== page 4 =====
\euterpes-space "4.08"
\markup \line { \hspace #0.23 \override #'(line-width . 1.32) \justify-line { "4" } }
\noPageBreak
\euterpes-space "0.41"
\markup \line { \hspace #22.18 \fontsize #7.3 \override #'(line-width . 84.98) \justify-line { "MÉTHODE" "COMPLÈTE" "DE" "FLÛTE" } }
\noPageBreak
\euterpes-space "4.06"
\markup \line { \hspace #62.26 \fontsize #1 \override #'(line-width . 4.98) \justify-line { "PAR" } }
\noPageBreak
\euterpes-space "8.22"
\markup \line { \hspace #17.77 \concat { \fontsize #7.6 "P" \fontsize #4.8 "AUL" \hspace #1.54 \fontsize #7.6 "TAFFANEL" \hspace #1.54 \fontsize #4.8 "ET" \hspace #1.54 \fontsize #7.6 "P" \fontsize #4.8 "HILIPPE" \hspace #1.54 \fontsize #7.6 "GAUBERT" } \raise #0 "" }
\noPageBreak
\markup \line { \hspace #53.94 \draw-line #'(21.16 . 0) }
\noPageBreak
\euterpes-space "-2.60"
\markup \line { \hspace #43.04 \draw-line #'(42.96 . 0) }
\noPageBreak
\euterpes-space "-2.60"
\markup \line { \hspace #53.94 \draw-line #'(21.16 . 0) }
\noPageBreak
\euterpes-space "7.55"
\markup \line { \hspace #47.16 \fontsize #4.4 \bold \override #'(line-width . 35.02) \justify-line { "PREMIÈRE" "PARTIE" } }
\noPageBreak
\markup \line { \hspace #55.47 \draw-line #'(18.41 . 0) }
\noPageBreak
\euterpes-space "-2.50"
\markup \line { \hspace #55.47 \draw-line #'(18.41 . 0) }
\noPageBreak
\euterpes-space "4.20"
\markup \line { \hspace #42.13 \fontsize #3.6 \override #'(line-width . 43.44) \justify-line { "NOTIONS" "PRÉLIMINAIRES" } }
\noPageBreak
\euterpes-space "3.62"
\markup \line { \hspace #4.14 \override #'(line-width . 126.61) \justify-line { "L'Élève" "s'exercera" "tout" "d'abord" "à" "faire" \italic "parler" "l'instrument" "en" "se" "servant" "de" "la" "tête" "seule" "de" "la" "flûte" "qu'il" "pourra," "au" "début," } }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #0.34 \override #'(line-width . 51.98) \justify-line { "tenir" "à" "deux" "mains" "afin" "d'obtenir" "plus" "de" "fermeté." } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #4.74 \override #'(line-width . 126.29) \justify-line { "1º –" "Rapprocher" "les" "lèvres" "jusqu'à" "ce" "qu'elles" "se" "joignent" "sans" "se" "serrer;" "les" "tendre" "toutefois" "en" "ramenant" "en" "arrière" "les" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #0.34 \override #'(line-width . 130.71) \justify-line { "commissures," "de" "manière" "que" "les" "lèvres" "s'appliquent" "légèrement" "contre" "les" "dents," "tout" "en" "laissant" "entre" "elles" "un" "léger" "espace." } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #4.74 \override #'(line-width . 126.31) \justify-line { "2º –" "Les" "dents" "doivent" "être" "maintenues" "à" "peu" "près" "dans" "la" "position" "où" "elles" "se" "trouvent" "lorsque" "la" "bouche" "est" "entr'ouverte." } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #4.74 \override #'(line-width . 126.29) \justify-line { "3º –" "Placer" "l'embouchure" "sur" "le" "bord" "de" "la" "lèvre" "inférieure," "de" "façon" "que" "celle-ci" "recouvre" "l'orifice" "de" "l'embouchure" "sur" "le" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.34 \override #'(line-width . 28.40) \justify-line { "quart" "environ" "de" "sa" "hauteur." } }
\noPageBreak
\euterpes-space "0.78"
\markup \line { \hspace #4.74 \override #'(line-width . 126.29) \justify-line { "4º –" "Chasser" "le" "souffle" "comme" "s'il" "devait" "venir" "frapper" "une" "surface" "restreinte." "Si" "l'embouchure" "a" "été" "bien" "placée," "le" "souffle" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.34 \override #'(line-width . 130.70) \justify-line { "sera" "dirigé" "vers" "la" "paroi" "intérieure" "qu'il" "viendra" "frapper;" "sous" "ce" "choc," "la" "colonne" "d'air" "contenue" "dans" "le" "tube" "entrera" "en" "vibra-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #0.34 \override #'(line-width . 130.68) \justify-line { "tion," "produisant" "ainsi" "le" "son" "musical." "L'élève" "n'aura" "pas," "dans" "ces" "premiers" "essais," "à" "se" "préoccuper" "de" "l'articulation" "et" "veillera" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.34 \override #'(line-width . 130.69) \justify-line { "uniquement" "à" "la" "bonne" "direction" "du" "souffle." "Il" "répètera" "ces" "essais" "en" "ayant" "soin" "de" "retirer" "l'embouchure" "des" "lèvres" "à" "chaque" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #0.34 \override #'(line-width . 130.70) \justify-line { "émission" "jusqu'à" "ce" "que" "celle-ci" "soit" "bien" "naturelle." "Lorsque" "le" "résultat" "sera" "entièrement" "satisfaisant" "l'élève" "pourra" "se" "servir" } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #0.34 \override #'(line-width . 130.69) \justify-line { "de" "l'instrument" "complet." "Il" "travaillera" "tout" "d'abord" "les" "exercices" "suivants" "qui," "appartenant" "au" "ton" "d'Ut" "majeur," "possèdent" "le" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #-0.26 \override #'(line-width . 100.86) \justify-line { "doigté" "le" "plus" "simple" \italic "(voir" \italic "la" \italic "tablature)" "et" "il" "prendra" "soin" "de" "ne" "donner" "que" "très" "peu" "de" "souffle." } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.25))
    \euterpes-bars "25.79 49.30 82.33 125.91"
    \time 4/1 \repeat volta 2 { b'1 a' b' a' } \noBreak \repeat volta 2 { b'1 a' g' a' } \noBreak \time 6/1 \repeat volta 2 { b'1 a' g' f' g' a' } \noBreak \time 8/1 \repeat volta 2 { b'1 a' g' f' e' f' g' a' }
  }
  \layout { indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.38))
    \euterpes-bars "46.72 88.42 130.44"
    \bar ".|:" \time 8/1 \repeat volta 2 { b'1 a' b' g' a' f' g' a' } \noBreak \repeat volta 2 { a'1 g' b' a' g' f' e' g' } \noBreak \repeat volta 2 { e'1 f' a' g' b' a' g' f' }
  }
  \layout { indent = 1.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.15"
\markup \line { \hspace #4.15 \override #'(line-width . 126.30) \justify-line { "Dans" "l'exercice" "suivant" "figure" "la" "note" \underline "Ut²" \italic "(Ut" \italic "initial" \italic "de" \italic "la" \italic "deuxième" \italic "octave)" "qui" "ne" "nécessite" "que" "l'emploi" "de" "l'index" "de" "la" } }
\noPageBreak
\euterpes-space "0.39"
\markup \line { \hspace #0.34 \override #'(line-width . 130.69) \justify-line { "main" "gauche" "et" "du" "petit" "doigt" "de" "la" "main" "droite." "C'est" "une" "des" "rares" "positions" "qui," "par" "suite" "du" "nombre" "restreint" "de" "doigts" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.34 \override #'(line-width . 130.69) \justify-line { "faisant" "pression" "sur" "l'instrument," "rendent" "nécessaire" "l'emploi" "du" "menton" "comme" "point" "d'appui." "Veiller" "dans" "ce" "cas" "à" "la" "stabilité" } }
\noPageBreak
\euterpes-space "0.24"
\markup \line { \hspace #0.34 \override #'(line-width . 15.64) \justify-line { "de" "l'instrument." } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.72))
    \euterpes-bars "44.44 85.05 125.91"
    \time 8/1 \repeat volta 2 { a'1 b' c'' b' c'' b' a' g' } \noBreak \repeat volta 2 { c''1 b' c'' a' b' g' a' b' } \noBreak \repeat volta 2 { g'1 a' b' c'' b' a' g' f' }
  }
  \layout { indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.55))
    \euterpes-bars "130.44"
    \bar ".|:" \time 18/1 \repeat volta 2 { c''1 b' a' b' a' g' a' g' f' g' f' e' f' g' a' g' a' b' }
  }
  \layout { indent = 1.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-0.42"
\markup \line { \hspace #4.74 \override #'(line-width . 126.30) \justify-line { "L'élève" "étudiera" "les" "exercices" "préparatoires" "ci-dessus" "avec" "persistance" "jusqu'à" "ce" "que" "l'émission" "de" "chaque" "note" "soit" "par-" } }
\noPageBreak
\euterpes-space "0.32"
\markup \line { \hspace #0.34 \override #'(line-width . 130.69) \justify-line { "faitement" "claire" "et" "son" "enchaînement" "net" "et" "franc." "Il" "aura" "soin" "de" "surveiller" "sa" "tenue" "avec" "la" "plus" "grande" "attention" "en" "se" "pénétrant" } }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #0.36 \override #'(line-width . 130.68) \justify-line { "bien" "de" "cette" "vérité" "que" "les" "défauts" "de" "tenue" "contractés" "dans" "les" "premiers" "débuts" "sont" "le" "plus" "souvent" "incorrigibles" "et" "qu'une" } }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #0.34 \override #'(line-width . 106.15) \justify-line { "mauvaise" "tenue" "peut" "devenir," "par" "la" "suite," "un" "obstacle" "capable" "d'entraver" "irrévocablement" "sa" "carrière." } }
\noPageBreak
\euterpes-space "0.52"
\markup \line { \hspace #64.05 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 5 =====
\euterpes-space "6.87"
\markup \line { \hspace #124.59 \override #'(line-width . 1.17) \justify-line { "5" } }
\noPageBreak
\euterpes-space "4.56"
\markup \line { \hspace #57.98 \fontsize #4.2 \bold \override #'(line-width . 14.40) \justify-line { "DU" "SON" } }
\noPageBreak
\euterpes-space "14.84"
\markup \line { \hspace #9.03 \override #'(line-width . 106.69) \justify-line { "Les" "conformations" "physiques" "les" "plus" "favorables" "pour" "acquérir" "la" "maîtrise" "de" "l'embouchure" "sont:" } }
\noPageBreak
\euterpes-space "0.58"
\markup \line { \hspace #31.21 \override #'(line-width . 47.16) \justify-line { "a –" "Lèvres" "ni" "trop" "minces" "ni" "trop" "épaisses;" } }
\noPageBreak
\euterpes-space "0.43"
\markup \line { \hspace #31.28 \override #'(line-width . 22.96) \justify-line { "b –" "Dents" "régulières;" } }
\noPageBreak
\euterpes-space "0.66"
\markup \line { \hspace #31.21 \override #'(line-width . 43.35) \justify-line { "c –" "Mâchoire" "inférieure" "non" "proéminente;" } }
\noPageBreak
\euterpes-space "0.66"
\markup \line { \hspace #31.28 \override #'(line-width . 57.86) \justify-line { "d –" "Partie" "supérieure" "du" "menton" "légèrement" "concave." } }
\noPageBreak
\markup \line { \hspace #55.96 \draw-line #'(18.57 . 0) }
\noPageBreak
\euterpes-space "4.60"
\markup \line { \hspace #8.64 \override #'(line-width . 116.60) \justify-line { "La" "flûte" "est" "percée" "de" "douze" "trous" "qui," "si" "l'on" "y" "ajoute" "l'Ut" "grave" "donné" "par" "le" "tube" "lui-même," "correspon-" } }
\noPageBreak
\euterpes-space "0.27"
\markup \line { \hspace #4.28 \override #'(line-width . 75.74) \justify-line { "dent" "aux" "treize" "notes" "fondamentales" "en" "progression" "chromatique" "ci-après:" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" \magnifyStaff #0.78 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.62))
    \euterpes-bars "62.86 73.03"
    \time 13/1 c'1 cis' d' dis' e' f' fis' g' gis' a' ais' b' c'' \bar "||" \noBreak \time 1/1 cis''1 \bar "||"
  }
  \layout { indent = 77.60\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.75"
\markup \line { \hspace #8.48 \override #'(line-width . 117.04) \justify-line { "A" "la" "suite" "de" "ces" "douze" "trous," "un" "treizième" "-" "plus" "petit" "-" "donne" \concat { "l'" \bold "Ut♯²" "," } "qui" "est" "considéré" "comme" "le" \concat { "14" \raise #0.7 \fontsize #-4 "ème" } } }
\noPageBreak
\euterpes-space "0.30"
\markup \line { \hspace #4.20 \override #'(line-width . 17.67) \justify-line { "son" "fondamental." } }
\noPageBreak
\euterpes-space "1.11"
\markup \line { \hspace #8.72 \override #'(line-width . 116.81) \justify-line { "Les" "notes" "qui" "complètent" "l'échelle" "des" "trois" "octaves" "constituant" "l'étendue" "des" "sons" "émis" "par" "la" "flûte" "(de" } }
\noPageBreak
\euterpes-space "1.42"
\markup \line { \hspace #4.36 \override #'(line-width . 10.51) \justify-line { "l'Ut" "grave" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.93))
    \euterpes-bars "12.31"
    \time 1/1 c'1 \bar "|"
  }
  \layout { indent = 35.10\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-3.58"
\markup \line { \hspace #26.15 \override #'(line-width . 13.58) \justify-line { "à" "l'Ut" "suraigu" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.10))
    \euterpes-bars "12.78"
    \time 1/1 \ottava #1 \set Staff.ottavation = "8" c''''1 \ottava #0 \bar "|"
  }
  \layout { indent = 92.77\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-5.67"
\markup \line { \hspace #51.84 \override #'(line-width . 73.84) \justify-line { ")" "sont" "émis" "par" "une" "action" "particulière" "des" "lèvres" "et" "par" "la" "direction" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #53.31 \override #'(line-width . 72.37) \justify-line { "du" "souffle," "secondé" "dans" "l'octave" "aiguë" "par" "l'ouverture" "de" "certains" } }
\noPageBreak
\euterpes-space "0.25"
\markup \line { \hspace #4.20 \override #'(line-width . 69.28) \justify-line { "trous" "dénommés," "de" "ce" "fait," "trous" "auxiliaires" "ou" "trous" "d'octave." } }
\noPageBreak
\euterpes-space "1.11"
\markup \line { \hspace #8.40 \override #'(line-width . 117.28) \justify-line { "En" "consultant" "la" "tablature" "générale" "(page" "1" ")" "on" "verra" "que" "les" "14" "premières" "notes" "s'obtiennent" "en" "actionnant" "les" } }
\noPageBreak
\euterpes-space "0.72"
\markup \line { \hspace #4.05 \override #'(line-width . 121.40) \justify-line { "plateaux" "ou" "les" "clés," "de" "façon" "à" "découvrir" "successivement" "les" "trous" "correspondant" "à" "l'échelle" "chromatique" "ci-" } }
\noPageBreak
\euterpes-space "-0.15"
\markup \line { \hspace #3.89 \override #'(line-width . 16.96) \justify-line { "dessus" "exposée." } }
\noPageBreak
\euterpes-space "0.95"
\markup \line { \hspace #8.40 \override #'(line-width . 54.42) \justify-line { "Pour" "obtenir" "les" "15ᵐᵉ" "et" "16ᵐᵉ" "notes" "de" "l'échelle" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.26))
    \euterpes-bars "17.07"
    \time 2/1 d''1 dis'' \bar "|"
  }
  \layout { indent = 143.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-2.72"
\markup \line { \hspace #78.83 \override #'(line-width . 46.54) \justify-line { "on" "utilise" "le" "phénomène" "acoustique" "bien" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.05 \override #'(line-width . 121.32) \justify-line { "connu" "qui" "donne" "à" "l'octave," "à" "la" "quinte," "etc..," "le" "son" "engendré" "dans" "un" "tuyau" "lorsqu'une" "ouverture" "est" "pratiquée" } }
\noPageBreak
\euterpes-space "0.64"
\markup \line { \hspace #3.89 \override #'(line-width . 121.48) \justify-line { "à" "la" "hauteur" "d'un" "nœud" "de" "vibrations" "de" "la" "colonne" "d'air." "Les" "sons" \bold "Ré² Ré♯²" "seront" "donc" "obtenus" "au" "moyen" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #3.97 \override #'(line-width . 120.86) \justify-line { "des" "plateaux" "des" "Ré" "et" "Ré♯" "graves" "et" "de" "l'ouverture" "du" "trou" "auxiliaire" "d'Ut♯" "qui" "correspond," "pour" "ces" "deux" "notes," } }
\noPageBreak
\euterpes-space "-0.31"
\markup \line { \hspace #3.74 \override #'(line-width . 27.16) \justify-line { "à" "un" "nœud" "de" "vibrations." } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #8.17 \override #'(line-width . 30.43) \justify-line { "Pour" "les" "dix" "notes" "suivantes" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 177.43))
    \euterpes-bars "69.81"
    \time 10/1 e''1 f'' fis'' g'' gis'' a'' ais'' b'' c''' cis''' \bar "|"
  }
  \layout { indent = 89.06\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-5.54"
\markup \line { \hspace #91.21 \override #'(line-width . 33.70) \justify-line { "le" "mécanisme" "de" "la" "flûte" "ne" "per-" } }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #3.74 \override #'(line-width . 121.63) \justify-line { "met" "pas" "d'avoir" "recours" "au" "procédé" "ci-dessus." "Leur" "doigté" "est" "conforme" "à" "celui" "de" "la" \concat { "1" \raise #0.7 \fontsize #-4 "ère" } "octave" "ainsi" "que" "l'indique" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #3.81 \override #'(line-width . 121.32) \justify-line { "la" "tablature" "générale," "mais" "leur" "émission" "est" "assez" "malaisée" "pour" "le" "débutant" "à" "cause" "du" "procédé" "acoustique" "spécial" } }
\noPageBreak
\euterpes-space "-0.15"
\markup \line { \hspace #3.74 \override #'(line-width . 27.08) \justify-line { "qu'exige" "leur" "production." } }
\noPageBreak
\euterpes-space "1.34"
\markup \line { \hspace #8.09 \override #'(line-width . 116.96) \justify-line { "En" "effet," "pour" "obtenir" "l'octave" "d'un" "son" "fondamental," "il" "suffit" "d'augmenter" "la" "pression" "dans" "la" "colonne" "d'air" } }
\noPageBreak
\euterpes-space "0.72"
\markup \line { \hspace #3.66 \override #'(line-width . 121.40) \justify-line { "en" "vibration." "Mais" "ce" "moyen" "est" "musicalement" "impraticable" "parce" "qu'il" "augmente" "en" "même" "temps" "l'intensité" "du" "son" } }
\noPageBreak
\euterpes-space "0.64"
\markup \line { \hspace #3.66 \override #'(line-width . 102.96) \justify-line { "et" "que," "par" "son" "usage," "il" "deviendrait" "impossible" "de" "jouer" \bold \italic "piano dans l'aigu ou forté dans le grave." } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #8.09 \override #'(line-width . 116.89) \justify-line { "On" "a" "donc" "recours" "à" "un" "procédé" "mixte," "dérivé" "de" "cette" "loi," "mais" "assez" "différent" "dans" "la" "pratique." "Il" "a" "été" } }
\noPageBreak
\euterpes-space "0.72"
\markup \line { \hspace #3.58 \override #'(line-width . 121.48) \justify-line { "dit" "plus" "haut" "que" "la" "vibration" "de" "la" "colonne" "d'air," "productrice" "du" "son," "était" "produite" "par" "le" "choc" "du" "souffle" "sur" } }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #3.58 \override #'(line-width . 121.01) \justify-line { "le" "biseau" "de" "l'embouchure." "Ce" "souffle," "sous" "l'action" "des" "lèvres," "a" "la" "forme" "d'un" "fuseau" "très" "effilé," "variable" "en" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #3.58 \override #'(line-width . 121.17) \justify-line { "épaisseur," "et" "par" "conséquent" "en" \bold \italic "pression" "selon" "le" "degré" "de" "tension" "des" "lèvres." "Or," "on" "a" "remarqué" "qu'à" "mesure" "que" } }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #3.58 \override #'(line-width . 121.25) \justify-line { "ce" "fuseau," "cette" "«lame" "de" "souffle»" "diminuait" "de" "longueur" "(c'est-à-dire" "plus" "les" "lèvres" "étaient" "serrées)" "plus" "aisée" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #3.42 \override #'(line-width . 121.41) \justify-line { "devenait" "l'émission" "de" "l'harmonique" "d'un" "son" "fondamental." "Il" "faut" "donc" "pour" "monter" "chromatiquement" "depuis" "le" "der-" } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #3.42 \override #'(line-width . 120.54) \justify-line { "nier" "Mi" "de" "la" "portée" "jusqu'à" "la" "limite" "extrême" "de" "l'échelle," "resserrer" "progressivement" "les" "lèvres" \italic "(pincer" \italic "les" \italic "lèvres," "di-" } }
\noPageBreak
\euterpes-space "1.11"
\markup \line { \hspace #3.27 \override #'(line-width . 110.91) \justify-line { "sent" "les" "flûtistes)" "jusqu'à" "ce" "que" "le" "souffle" "ne" "trouve" "plus" "pour" "issue" "qu'un" "passage" "aminci" "au" "maximum." } }
\noPageBreak
\euterpes-space "1.31"
\markup \line { \hspace #61.87 \fontsize #-2 \override #'(line-width . 7.94) \justify-line { "A.L.16588" } }
\pageBreak

% ===== page 6 =====
\euterpes-space "6.04"
\markup \line { \hspace #4.98 \override #'(line-width . 1.09) \justify-line { "6" } }
\noPageBreak
\euterpes-space "7.27"
\markup \line { \hspace #9.34 \override #'(line-width . 117.01) \justify-line { "D'autre" "part" "la" "direction" "de" "cette" "«lame" "de" "souffle»" "n'est" "pas" "indifférente." "Elle" "doit" "être" "au" "contraire" "modi-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #5.14 \override #'(line-width . 121.20) \justify-line { "fiée" "selon" "le" "registre" "du" "son" "à" "produire:" "frappant" "le" "biseau" "inférieur" "de" "l'embouchure" "pour" "les" "sons" "les" "plus" "gra-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #5.16 \override #'(line-width . 121.19) \justify-line { "ves," "elle" "atteint" "l'autre" "bord" "dans" "les" "notes" "suraiguës" "en" "passant" "par" "toutes" "les" "positions" "pour" "les" "sons" "intermé-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #4.98 \override #'(line-width . 9.72) \justify-line { "diaires." } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #9.34 \override #'(line-width . 117.01) \justify-line { "Pour" "résumer" "les" "règles" "si" "complexes" "de" "l'émission" "du" "son" "dans" "toute" "l'étendue" "de" "l'échelle" "de" "l'instrument," } }
\noPageBreak
\euterpes-space "0.78"
\markup \line { \hspace #4.54 \override #'(line-width . 121.73) \justify-line { "il" "faut" "considérer" "la" \bold \italic "constante relation" "qui" "doit" "exister" "entre" "la" "tension" "des" "lèvres" "(autrement" "dit" "le" "rétrécissement" } }
\noPageBreak
\euterpes-space "1.02"
\markup \line { \hspace #5.14 \override #'(line-width . 121.19) \justify-line { "du" "fuseau" "d'air)," "l'intensité" "du" "souffle" "et" "la" "direction" "de" "celui-ci" "par" "rapport" "à" "une" "embouchure" "dont" "les" "arêtes" } }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #5.14 \override #'(line-width . 121.20) \justify-line { "ne" "laissent" "entre" "elles" "qu'un" "vide" "de" "6" "à" "7" "millimètres." "Une" "grande" "pratique" "est" "nécessaire" "pour" "passer" "auto-" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #5.14 \override #'(line-width . 121.21) \justify-line { "matiquement" "à" "la" "position" "voulue" "et" "les" "élèves" "doivent" "s'attendre" "à" "de" "nombreux" "mécomptes" "dans" "leurs" "débuts," } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #5.14 \override #'(line-width . 121.19) \justify-line { "l'erreur" "la" "plus" "minime" "dans" "la" "direction" "du" "souffle" "ou" "dans" "la" "tension" "des" "lèvres" "donnant" "lieu" "à" "des" "différences" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #5.14 \override #'(line-width . 44.59) \justify-line { "constantes" "d'octave" "dans" "la" "note" "cherchée." } }
\noPageBreak
\euterpes-space "1.10"
\markup \line { \hspace #9.34 \override #'(line-width . 117.00) \justify-line { "Les" "exercices" "suivants" "ont" "pour" "objet" "de" "familiariser" "l'élève" "avec" "ces" "difficultés" "d'octaves." "Il" "devra" "répéter" } }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #5.14 \override #'(line-width . 121.19) \justify-line { "chaque" "fragment" "avec" "patience" "en" "se" "pénétrant" "des" "principes" "ci-dessus" "énoncés" "jusqu'à" "ce" "qu'il" "puisse" "en" "faire" } }
\noPageBreak
\euterpes-space "0.93"
\markup \line { \hspace #5.14 \override #'(line-width . 29.88) \justify-line { "correctement" "l'enchaînement." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "1" \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.00))
    \euterpes-bars "24.14 46.08 79.63 113.04"
    \time 3/1 b'1 c'' b' \bar "||" b''1 c''' b'' \bar "||" \time 5/1 c''1 b' a' b' c'' \bar "||" c'''1 b'' a'' b'' c''' \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.78))
    \euterpes-bars "39.35 76.33 121.40"
    \time 7/1 c''1 b' a' g' a' b' c'' \bar "||" c'''1 b'' a'' g'' a'' b'' c''' \bar "||" \time 9/1 g'1 a' b' c'' b' a' g' f' e' \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.37))
    \euterpes-bars "48.80 84.65 121.40"
    \time 9/1 g''1 a'' b'' c''' b'' a'' g'' f'' e'' \bar "||" \time 7/1 c''1 a' b' g' a' b' c'' \bar "||" c'''1 a'' b'' g'' a'' b'' c''' \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.57))
    \euterpes-bars "61.07 121.40"
    \time 9/1 g'1 b' a' f' g' e' a' f' e' \bar "||" g''1 b'' a'' f'' g'' e'' a'' f'' e'' \bar "|."
  }
  \layout { indent = 30.16\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "8.04"
\markup \line { \hspace #9.34 \override #'(line-width . 117.01) \justify-line { "La" "tension" "des" "lèvres" "et" "la" "direction" "du" "souffle," "étant" "fonctions" "de" "la" "hauteur" "du" "son" "dans" "l'échelle" "musicale," } }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #5.14 \override #'(line-width . 121.21) \justify-line { "ne" "se" "modifient" "qu'insensiblement" "dans" "des" "progressions" "conjointes" "telles" "que" "celles" "des" "exercices" "précédents." } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #5.14 \override #'(line-width . 121.19) \justify-line { "Les" "exercices" "suivants" "au" "contraire," "comprenant" "des" "intervalles" "de" "plus" "grande" "étendue," "exigent" "un" "changement" } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #5.14 \override #'(line-width . 121.19) \justify-line { "plus" "accusé" "dans" "la" "position" "des" "lèvres." "Pour" "leur" "exécution" "l'élève" "devra" "éviter" "tout" "mouvement" "du" "menton;" "les" } }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #5.14 \override #'(line-width . 121.20) \justify-line { "lèvres" "seules" "agiront," "imprimant" "ainsi" "à" "la" "tête" "de" "la" "flûte" "un" "mouvement" "d'arrière" "en" "avant" "et" "vice" "versa" "par" } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #5.14 \override #'(line-width . 40.16) \justify-line { "leur" "relachement" "ou" "leur" "contraction." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "2" \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.11))
    \euterpes-bars "40.13 76.22 113.04"
    \time 8/1 g'1 g'' a'' a' b' b'' c''' c'' \bar "||" \noBreak g''1 e' f' a'' b'' g' a' c''' \bar "||" \noBreak c''1 g'' e' c'' b' g' c''' c'' \bar "|."
  }
  \layout { indent = 30.16\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.15"
\markup \line { \hspace #63.11 \fontsize #-2 \override #'(line-width . 7.70) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 7 =====
\euterpes-space "5.33"
\markup \line { \hspace #129.11 \override #'(line-width . 0.86) \justify-line { "7" } }
\noPageBreak
\euterpes-space "0.43"
\markup \line { \hspace #42.65 \fontsize #-1 \bold \italic \override #'(line-width . 46.15) \justify-line { "ERXECICES" "SUR" "LES" "DEUX" "PREMIÈRES" "QUARTES" } }
\noPageBreak
\euterpes-space "8.08"
\markup \line { \hspace #52.37 \sans \fontsize #-2.5 \override #'(line-width . 23.42) \justify-line { "1ʳᵉ" "QUARTE" "–" "SOL" "-" "LA" "-" "SI" "-" "DO" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "3" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.91))
    \euterpes-bars "23.76 40.67 57.83 74.42 91.26 108.25 125.76"
    g'1 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" | \noBreak a'1 | \noBreak b'1 | \noBreak c''1 | \noBreak b'1 | \noBreak a'1 | \noBreak << { s1*31/32 s32\fermata } { g'1 } >> \bar "|."
  }
  \layout { indent = 10.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "4" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.46))
    \euterpes-bars "16.92 26.78 36.64 46.67 56.77 66.39 76.17 86.28 96.22 105.84 115.46 125.76"
    g'2 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" a' | b' c'' | b' a' | << { s1*31/32 s32\fermata } { g'2 r } >> \bar "||" b' c'' | b' a' | g' a' | << { s1*31/32 s32\fermata } { b'2 r } >> \bar "||" b' a' | c'' a' | b' g' | a' b' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.23))
    \euterpes-bars "11.29 20.56 29.83 38.78 48.04 57.07 66.25 75.37 84.71 93.66 102.77 111.79 120.98 130.29"
    g'2 a' | << { s1*31/32 s32\fermata } { g'2 r } >> \bar "||" g' a' | g' b' | g' c'' | g' b' | g' a' | << { s1*31/32 s32\fermata } { g'2 r } >> \bar "||" a' g' | a' b' | a' c'' | a' b' | a' g' | << { s1*31/32 s32\fermata } { a'2 r } >> \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.07))
    \euterpes-bars "12.43 23.16 33.74 44.55 55.36 66.26 76.99 87.80 98.14 108.87 119.27 130.29"
    b'2 g' | b' a' | b' c'' | b' a' | b' g' | << { s1*31/32 s32\fermata } { b'2 r } >> \bar "||" c'' g' | c'' a' | c'' b' | c'' a' | b' g' | << { s1*31/32 s32\fermata } { c''2 r } >> \bar "|."
  }
  \layout { indent = 10.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "5" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.01))
    \euterpes-bars "20.49 32.72 46.66 58.55 72.32 86.27 97.91 111.77 125.76"
    g'4 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" a' b' c'' | << { s1*31/32 s32\fermata } { b'4 a' g'2 } >> \bar "||" b'4 c'' b' a' | << { s1*31/32 s32\fermata } { g'4 a' b'2 } >> \bar "||" b'4 a' c'' a' | b' g' a' b' | << { s1*31/32 s32\fermata } { g'4 a' g'2 } >> \bar "||" g'4 a' g' b' | g' c'' g' b' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.77))
    \euterpes-bars "13.45 27.14 40.66 52.00 66.17 79.45 91.43 104.96 118.24 130.29"
    << { s1*31/32 s32\fermata } { g'4 a' g'2 } >> \bar "||" a'4 g' a' b' | a' c'' a' b' | << { s1*31/32 s32\fermata } { a'4 g' a'2 } >> \bar "||" b'4 g' b' a' | b' c'' b' a' | << { s1*31/32 s32\fermata } { b'4 g' b'2 } >> \bar "||" c''4 g' c'' a' | c'' b' c'' a' | << { s1*31/32 s32\fermata } { b'4 g' c''2 } >> \bar "|."
  }
  \layout { indent = 10.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "6" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.83))
    \euterpes-bars "25.05 41.52 59.63 75.61 93.88 111.91 125.76"
    c''4 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" b' a' g' | \noBreak << { s1*31/32 s32\fermata } { a'4 b' c''2 } >> \bar "||" \noBreak g'4 c'' g' a' | \noBreak << { s1*31/32 s32\fermata } { b'4 g' c''2 } >> \bar "||" \noBreak g'4 b' g' c'' | \noBreak g' a' c'' b' | \noBreak << { s1*31/32 s32\fermata } { c''1 } >> \bar "|."
  }
  \layout { indent = 10.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.03"
\markup \line { \hspace #51.36 \sans \fontsize #-2.5 \override #'(line-width . 23.27) \justify-line { "2ᵐᵉ" "QUARTE" "–" "RÉ" "-" "MI" "-" "FA" "-" "SOL" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "7" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.52))
    \euterpes-bars "23.70 40.69 57.36 74.60 91.10 108.10 125.76"
    d''1 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" | \noBreak e''1 | \noBreak f''1 | \noBreak g''1 | \noBreak f''1 | \noBreak e''1 | \noBreak << { s1*31/32 s32\fermata } { d''1 } >> \bar "|."
  }
  \layout { indent = 10.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "8" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.39))
    \euterpes-bars "21.21 36.32 50.86 65.88 81.24 96.01 110.71 125.76"
    d''2 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" e'' | f'' g'' | f'' e'' | << { s1*31/32 s32\fermata } { d''2 r } >> \bar "||" f'' g'' | f'' e'' | d'' e'' | << { s1*31/32 s32\fermata } { f''2 r } >> \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.23))
    \euterpes-bars "11.20 21.99 32.53 43.23 53.77 65.05 76.17 86.70 97.58 108.03 118.82 130.29"
    f''2 e'' | g'' e'' | f'' d'' | e'' f'' | d'' e'' | << { s1*31/32 s32\fermata } { d''2 r } >> \bar "||" d'' e'' | d'' f'' | d'' g'' | d'' f'' | d'' e'' | << { s1*31/32 s32\fermata } { d''2 r } >> \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.06))
    \euterpes-bars "11.07 21.80 32.36 43.01 53.66 64.96 76.18 86.67 97.57 108.13 118.78 130.29"
    e''2 d'' | e'' f'' | e'' g'' | e'' f'' | e'' d'' | << { s1*31/32 s32\fermata } { e''2 r } >> \bar "||" f'' e'' | f'' d'' | f'' g'' | f'' e'' | f'' d'' | << { s1*31/32 s32\fermata } { f''2 r } >> \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.98))
    \euterpes-bars "11.00 21.75 32.24 42.90 53.65 64.88 76.11 86.62 97.52 107.93 118.69 130.29"
    g''2 d'' | g'' e'' | f'' e'' | f'' g'' | e'' d'' | << { s1*31/32 s32\fermata } { e''2 r\fermata } >> \bar "||" g'' f'' | e'' f'' | d'' e'' | f'' g'' | e'' f'' | << { s1*31/32 s32\fermata } { d''2 r } >> \bar "|."
  }
  \layout { indent = 10.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "9" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.96))
    \euterpes-bars "19.17 30.40 43.11 53.77 66.49 78.87 89.62 102.00 114.46 125.76"
    d''4 -\tweak extra-offset #'(-3 . 0) ^\markup \fontsize #1 "Lent" e'' f'' g'' | << { s1*31/32 s32\fermata } { f''4 e'' d''2 } >> \bar "||" f''4 g'' f'' e'' | << { s1*31/32 s32\fermata } { d''4 e'' f''2 } >> \bar "||" f''4 e'' g'' e'' | f'' d'' e'' f'' | << { s1*31/32 s32\fermata } { d''4 e'' d''2 } >> \bar "||" d''4 e'' d'' f'' | d'' g'' d'' f'' | << { s1*31/32 s32\fermata } { d''4 e'' d''2 } >> \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 171.78))
    \euterpes-bars "11.63 20.68 33.04 44.32 54.95 65.32 76.68 87.81 97.68 109.38 119.92 130.29"
    e''4 d'' e'' f'' | e'' g'' e'' f'' | << { s1*31/32 s32\fermata } { e''4 d'' e''2 } >> \bar "||" f''4 e'' f'' d'' | f'' g'' f'' e'' | << { s1*31/32 s32\fermata } { f''4 d'' f''2 } >> \bar "||" g''4 d'' g'' e'' | f'' e'' f'' g'' | << { s1*31/32 s32\fermata } { e''4 d'' e''2 } >> \bar "||" g''4 f'' e'' f'' | d'' e'' f'' g'' | << { s1*31/32 s32\fermata } { e''4 f'' d''2 } >> \bar "|."
  }
  \layout { indent = 10.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.82"
\markup \line { \hspace #58.21 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L" "16588" } }
\pageBreak

% ===== page 8 =====
\euterpes-space "8.61"
\markup \line { \hspace #6.38 \override #'(line-width . 1.09) \justify-line { "8" } }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #49.88 \fontsize #-1 \bold \italic \override #'(line-width . 33.07) \justify-line { "EXERCICES" "SUR" "LES" "INTERVALLES" } }
\noPageBreak
\euterpes-space "4.04"
\markup \line { \hspace #11.28 \override #'(line-width . 38.44) \justify-line { "Le" "signe" "’" "indique" "les" "respirations" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "10" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.77))
    \euterpes-bars "15.04 22.68 30.01 37.57 44.89 52.46 59.77 67.34 74.58 82.15 89.55 97.11 104.52 112.68"
    c''1-\tweak extra-offset #'(-1.5 . 1.5) \p(-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "SECONDES" | \noBreak b') \breathe \bar "||" \noBreak g'1( | \noBreak a') \breathe \bar "||" \noBreak a'1( | \noBreak g') \breathe \bar "||" \noBreak e'1( | \noBreak f') \breathe \bar "||" \noBreak f'1( | \noBreak g') \breathe \bar "||" \noBreak e'1( | \noBreak d') \breathe \bar "||" \noBreak d'1( | \noBreak c') \bar "|."
  }
  \layout { indent = 35.27\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "11" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.24))
    \euterpes-bars "18.11 28.83 39.38 49.93 60.25 70.64 81.20 91.67 102.31 112.68"
    c''1\p(\<-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "TIERCES" | e'')\!\mf \breathe | d''(\< | f'')\! \breathe | e''(\< | g'')\! \breathe | f''(\< | d'')\! \breathe | e''(\< | c'')\! \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.94))
    \euterpes-bars "13.42 22.38 31.27 40.07 48.97 57.85 66.66 75.46 84.51 93.56 102.29 111.33 121.47"
    d''1(\< | b')\! \breathe | c''(\< | a')\! \breathe | b'_(\< | g')\! \breathe | a'(\< | f')\! \breathe | g'(\< | e')\! \breathe | f'(\< | d')\! \breathe | c'1-\tweak extra-offset #'(-3 . 2) \mf \bar "|."
  }
  \layout { indent = 35.27\mm short-indent = 15.43\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "12" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.67))
    \euterpes-bars "17.73 28.21 38.68 49.39 59.71 70.18 80.58 91.14 101.61 112.68"
    c''1\mf(\>-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "QUARTES" | f'')\!\p \breathe | d''\mf(\> | g'')\!\p \breathe | e''\mf(\> | a'')\!\p \breathe | f''( | b'') \breathe | g''( | c''') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.16))
    \euterpes-bars "14.21 24.09 33.63 43.59 53.21 62.92 72.63 82.34 92.05 101.76 111.56 121.47"
    b''1( | f'') \breathe | a''( | e'') \breathe | g''( | d'') \breathe | f''( | c'') \breathe | e''( | b') \breathe | d''( | a') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.31))
    \euterpes-bars "14.20 23.99 33.45 43.08 53.18 62.49 72.43 81.90 91.84 101.39 110.85 121.47"
    c''1_( | g') \breathe | b'_( | f') \breathe | a'( | e') \breathe | g'( | d') \breathe | g' | c''( | c') \breathe | c'\fermata \bar "|."
  }
  \layout { indent = 35.27\mm short-indent = 15.43\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "13" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.76))
    \euterpes-bars "20.77 33.61 47.09 60.01 73.09 86.18 99.18 112.68"
    c''1(-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "QUINTES" | g'') \breathe | d''( | a'') \breathe | e''( | b'') \breathe | f''( | c''') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.24))
    \euterpes-bars "16.37 27.88 39.40 51.15 62.99 74.58 86.18 97.85 109.53 121.47"
    b''1( | e'') \breathe | a''( | d'') \breathe | g''( | c'') \breathe | f''( | b') \breathe | e''( | a') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.40))
    \euterpes-bars "15.95 27.62 39.20 50.95 62.22 74.05 85.55 97.30 108.97 121.47"
    d''1( | g') \breathe | c''_( | f') \breathe | b'_( | e') \breathe | a'( | d') \breathe | g'( | c') \bar "|."
  }
  \layout { indent = 35.27\mm short-indent = 15.43\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "14" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.43))
    \euterpes-bars "16.19 24.92 33.64 42.38 51.34 59.99 68.55 77.52 85.84 94.89 103.45 112.68"
    c''1(-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "SIXTES" | a'') \breathe | d''( | b'') \breathe | e''( | c''') \breathe | b''( | d'') \breathe | a''( | c'') \breathe | g''( | b') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.06))
    \euterpes-bars "13.76 23.35 33.18 42.61 52.29 61.88 71.63 81.14 90.82 100.40 110.15 120.25"
    f''1( | a') \breathe | e''( | g') \breathe | d''_( | f') \breathe | c''_( | e') \breathe | b'_( | d') \breathe | b'( | c'') \bar "|."
  }
  \layout { indent = 35.27\mm short-indent = 18.17\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "15" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.32))
    \euterpes-bars "20.40 33.62 46.75 59.88 72.86 85.83 99.20 112.68"
    c''1(-\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "SEPTIÈMES" | b'') \breathe | d''( | c''') \breathe | b''( | c'') \breathe | a''( | b') \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.69))
    \euterpes-bars "15.58 27.65 38.92 50.66 62.00 73.43 85.01 96.35 107.86 120.25"
    g''1( | a') \breathe | g'^( | f'') \breathe | e''( | f') \breathe | e'( | d'') \breathe | c''( | c') \bar "|."
  }
  \layout { indent = 35.27\mm short-indent = 18.17\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-2.63"
\markup \line { \hspace #65.91 \fontsize #-2 \override #'(line-width . 7.94) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 9 =====
\euterpes-space "8.06"
\markup \line { \hspace #124.67 \override #'(line-width . 1.17) \justify-line { "9" } }
\noPageBreak
\euterpes-space "7.15"
\markup \line { \hspace #39.22 \fontsize #-1 \bold \italic \override #'(line-width . 51.98) \justify-line { "EXERCICES" "SUR" "LES" "DEGRÉS" "CONJOINTS" "ET" "DISJOINTS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "16" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.39))
    \euterpes-bars "17.78 28.49 39.04 49.43 60.07 70.86 81.16 91.71 102.58 113.31"
    c''1 | d'' | e'' | f'' | g'' | a'' | b'' | c''' | b'' | a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.73))
    \euterpes-bars "13.88 23.80 33.41 43.01 52.70 62.39 72.31 82.08 91.69 101.37 111.14 121.98"
    g''1 | f'' | e'' | d'' | c'' | b' | a' | g' | f' | e' | d' | c' \bar "|."
  }
  \layout { indent = 28.39\mm short-indent = 8.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "17" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.09))
    \euterpes-bars "16.21 25.16 33.97 43.08 51.79 60.75 69.71 78.74 87.70 96.66 105.62 113.31"
    c''2 d'' | \noBreak e'' f'' | \noBreak g'' f'' | \noBreak e'' d'' | \noBreak c'' b' | \noBreak a' g' | \noBreak f' e' | \noBreak d' c' | \noBreak d' e' | \noBreak f' g' | \noBreak a' b' | \noBreak c''1 \bar "|."
  }
  \layout { indent = 28.39\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "18" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.78))
    \euterpes-bars "15.38 23.59 31.82 40.04 48.25 56.32 64.61 72.91 81.21 89.43 97.57 105.72 113.31"
    c''2 d'' | \noBreak e'' f'' | \noBreak g'' a'' | \noBreak b'' c''' | \noBreak c''' b'' | \noBreak a'' g'' | \noBreak f'' e'' | \noBreak d'' c'' | \noBreak c'' a' | \noBreak g' a' | \noBreak b' g' | \noBreak a' b' | \noBreak c''1 \bar "|."
  }
  \layout { indent = 28.39\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "19" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.13))
    \euterpes-bars "18.38 29.44 40.33 51.62 62.52 73.65 84.55 95.68 106.49 113.31"
    c''4 d'' e'' f'' | \noBreak g'' a'' b'' c''' | \noBreak b'' a'' g'' f'' | \noBreak e'' d'' c'' b' | \noBreak a' g' f' e' | \noBreak d' e' f' g' | \noBreak a' g' a' b' | \noBreak c'' e'' g'' c''' | \noBreak g'' e'' c'' g' | \noBreak c'1\fermata \bar "|."
  }
  \layout { indent = 28.39\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "20" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.36))
    \euterpes-bars "22.86 37.93 52.76 67.83 82.81 97.80 113.31"
    e'2 g' | f' a' | g' b' | e'' g'' | f'' e'' | f'' d'' | b' c'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.81))
    \euterpes-bars "18.75 33.71 48.66 63.79 78.59 93.87 108.76 121.98"
    d''2 f'' | e'' d'' | c'' b' | a' g' | f' a' | g' a' | b' g' | c''1 \bar "|."
  }
  \layout { indent = 28.39\mm short-indent = 8.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "21" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.61))
    \euterpes-bars "22.48 37.45 52.58 67.47 82.77 97.82 113.31"
    c''2 e'' | f'' a'' | g'' e'' | d'' c'' | a'' b'' | c''' a'' | g'' f'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.00))
    \euterpes-bars "18.77 33.77 48.84 63.91 78.90 93.97 109.20 121.98"
    e''2 g'' | f'' a'' | g'' e'' | d'' f'' | e'' c'' | f'' d'' | c'' b' | c''1 \bar "|."
  }
  \layout { indent = 28.39\mm short-indent = 8.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "22" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.39))
    \euterpes-bars "20.79 34.38 48.07 61.83 75.44 88.95 102.80 113.31"
    a'4 c'' b' | \noBreak c'' e'' d'' | \noBreak e'' a'' f'' | \noBreak d'' b' d'' | \noBreak c'' b' a' | \noBreak f'' d'' f'' | \noBreak e'' c'' b' | \noBreak a'2. \bar "|."
  }
  \layout { indent = 28.39\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "23" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.80))
    \euterpes-bars "20.95 34.65 48.67 62.27 75.89 89.75 103.19 113.31"
    g'4 a' b' c'' | \noBreak d'' e'' c'' e'' | \noBreak d'' e'' f'' a'' | \noBreak b' g' c'' e' | \noBreak f' d' e' f' | \noBreak g' g'' e'' c'' | \noBreak b' g' a' b' | \noBreak c''1 \bar "|."
  }
  \layout { indent = 28.39\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.01"
\markup \line { \hspace #62.18 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L.16588" } }
\pageBreak

% ===== page 10 =====
\euterpes-space "6.90"
\markup \line { \hspace #7.24 \override #'(line-width . 2.10) \justify-line { "10" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "24" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.49))
    \euterpes-bars "23.09 37.90 52.79 67.84 82.64 97.77 113.08"
    c''4 g' c'' | e'' c'' c''' | c''' b'' a'' | g'' e'' g'' | f'' d'' f'' | e'' c'' e'' | d'' g'' g' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.65))
    \euterpes-bars "18.49 33.59 48.52 63.62 78.71 93.81 108.82 121.44"
    g'4 e' c'' | c'' a' f'' | d'' b' g'' | g'' e'' c''' | c''' b'' a'' | g'' e'' c'' | g' c'' b' | c''2. \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "25" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.96))
    \euterpes-bars "24.78 42.72 60.19 77.89 95.52 113.08"
    e'4 -\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "TIERCES" g' f' a' | g' b' a' c'' | b' d'' c'' e'' | d'' f'' e'' g'' | f'' a'' g'' b'' | a'' c''' b'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.49))
    \euterpes-bars "19.38 34.64 49.89 64.91 79.91 95.10 110.18 121.44"
    c'''4 a'' b'' g'' | a'' f'' g'' e'' | f'' d'' e'' c'' | d'' b' c'' a' | b' g' a' f' | e' g' f' a' | g' c'' b' d'' | c''1 \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "26" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.56))
    \euterpes-bars "28.63 49.80 70.48 91.48 113.08"
    e'4 -\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "QUARTES" a' f' b' | g' c'' a' d'' | b' e'' c'' f'' | d'' g'' e'' a'' | f'' b'' g'' c''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.79))
    \euterpes-bars "24.45 44.76 64.93 85.42 105.83 121.44"
    f''4 b'' e'' a'' | d'' g'' c'' f'' | b' e'' a' d'' | g' c'' f' b' | e' a' d' g' | c''1 \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "27" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.65))
    \euterpes-bars "28.28 49.52 70.54 91.70 113.08"
    c''4 -\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "QUINTES" g'' d'' a'' | e'' b'' f'' c''' | g'' c'' f'' b' | e'' a' d'' g' | c'' f' b' e' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.33))
    \euterpes-bars "21.66 38.72 56.01 73.31 90.45 107.66 121.44"
    f'4 a' g' c'' | g'' c''' g'' g' | d'' g' f'' b' | a'' g'' f'' e'' | d'' g' c'' e' | f' c'' g' b' | c''1 \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "28" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.42))
    \euterpes-bars "24.77 42.27 60.00 77.73 95.06 113.08"
    g'4 -\tweak extra-offset #'(-6.5 . 1.3) ^\markup \sans \fontsize #-4 "SIXTES ET SEPTIÈMES" e'' a' | f'' b' g'' | c'' a'' d'' | b'' e'' c''' | d'' b'' c'' | a'' b' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.85))
    \euterpes-bars "19.25 34.21 49.18 64.62 79.42 94.55 109.58 121.44"
    a'4 f'' g' | e'' f' d'' | e' g' c'' | a' d'' b' | c'' e' c'' | d'' f' d'' | g'' a' b' | c''2. \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "29" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.73))
    \euterpes-bars "20.26 33.52 46.61 60.02 73.11 86.45 99.70 113.08"
    g'4 c'' b' | c'' g' d'' | e'' c'' f'' | g'' e'' c'' | c''' a'' f'' | g'' e'' c'' | f'' e'' f'' | e'' d'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.68))
    \euterpes-bars "21.20 36.33 49.20 64.33 79.14 94.28 109.33 121.44"
    a''4 e'' g'' | f'' d'' b' | e'' d'' b' | d'' c'' a' | g' e' f' | d' a' f'' | e'' d'' e'' | c''2. \bar "|."
  }
  \layout { indent = 33.69\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "30" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.46))
    \euterpes-bars "21.69 35.46 48.98 62.50 76.27 89.79 103.32 113.08"
    a'4 e'' f'' e'' | \noBreak e'' d'' b' f'' | \noBreak e'' d'' c'' b' | \noBreak c'' b' a' c''' | \noBreak b'' e'' f'' a'' | \noBreak g'' b' c'' f'' | \noBreak e'' a' c'' b' | \noBreak a'1 \bar "|."
  }
  \layout { indent = 33.69\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.14"
\markup \line { \hspace #62.49 \fontsize #-2 \override #'(line-width . 8.09) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 11 =====
\euterpes-space "1.81"
\markup \line { \hspace #130.04 \override #'(line-width . 1.01) \justify-line { "11" } }
\noPageBreak
\euterpes-space "0.81"
\markup \line { \hspace #15.41 \sans \fontsize #3.6 \bold \override #'(line-width . 96.73) \justify-line { "DE" "L'ARTICULATION" "ET" "DU" "SIMPLE" "COUP" "DE" "LANGUE" } }
\noPageBreak
\euterpes-space "7.29"
\markup \line { \hspace #2.04 \override #'(line-width . 128.67) \justify-line { "Dès" "que" "l'élève" "commence" "à" "se" "familiariser" "avec" "l'émission" "du" "son," "il" "lui" "faut" "aborder" "l'étude" "du" \concat { "“" \bold \italic "Coup de langue" "”," } "c'est-à-dire" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #-0.56 \override #'(line-width . 131.11) \justify-line { "la" "manière" \concat { "d'" \bold \italic "attaquer" } "le" "son." "Dans" "les" "essais" "précédents," "le" "souffle" "est" "sorti" "librement" "des" "lèvres" "pour" "frapper" "le" "biseau;" "dans" "l'at-" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #0.04 \override #'(line-width . 70.66) \justify-line { "taque," "il" "n'y" "devra" "arriver" "que" "par" "l'emploi" "du" "coup" "de" "langue" "dont" "voici" "le" "mécanisme." } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #2.64 \override #'(line-width . 128.38) \justify-line { "Pour" "obtenir" "une" "attaque" "brusque" "et" "forte," "le" "souffle" "doit" "être" "dirigé" "nettement" "et" "franchement" "sur" "le" "biseau:" "à" "cet" "effet," "on" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #0.04 \override #'(line-width . 130.99) \justify-line { "s'opposera" "(1ᵉʳ" "temps)" "à" "la" "sortie" "du" "souffle," "l'extrêmité" "de" "la" "langue" "prenant" "appui" "contre" "la" "face" "interne" "des" "dents" "du" "haut" "et" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #0.04 \override #'(line-width . 131.00) \justify-line { "formant" "ainsi" "obturateur." "Puis," "brusquement," "on" "libèrera" "(2ᵈ" "temps)" "la" "quantité" "de" "souffle" "ainsi" "comprimée" "en" "ramenant" "la" "lan-" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #0.04 \override #'(line-width . 27.78) \justify-line { "gue" "à" "sa" "position" "normale." } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #2.68 \override #'(line-width . 128.35) \justify-line { "Au" "début" "de" "cette" "étude," "l'élève" "rencontrera" "de" "très" "grandes" "difficultés" "de" "réalisation," "le" "mouvement" "propre" "de" "la" "langue" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #0.04 \override #'(line-width . 130.99) \justify-line { "contrariant" "le" "rapprochement" "des" "lèvres" "qui" "laissent" "ainsi" "le" "passage" "libre" "au" "souffle." "Il" "faudra" "donc," "tout" "d'abord," "placer" "les" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.04 \override #'(line-width . 130.99) \justify-line { "lèvres" "dans" "la" "position" "voulue" "pour" "produire" "le" "son" "à" "émettre" "et" "donner" "ensuite" "le" "coup" "de" "langue" "en" "empêchant" "les" "lèvres" "de" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #0.04 \override #'(line-width . 28.87) \justify-line { "faire" "le" "moindre" "mouvement." } }
\noPageBreak
\euterpes-space "5.97"
\markup \line { \hspace #51.05 \fontsize #-1 \bold \italic \override #'(line-width . 28.25) \justify-line { "EXERCICES" "PRÉLIMINAIRES" } }
\noPageBreak
\euterpes-space "6.41"
\markup \line { \hspace #7.70 \fontsize #-0.5 \override #'(line-width . 30.35) \justify-line { "O –" "note" "sans" "coup" "de" "langue" } }
\noPageBreak
\euterpes-space "0.91"
\markup \line { \hspace #7.70 \fontsize #-0.5 \override #'(line-width . 30.43) \justify-line { "T –" "note" "avec" "coup" "de" "langue" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.01))
    \euterpes-bars "30.15 54.61 80.62"
    c''2^\markup \sans \fontsize #-4 "O" c''^\markup \sans \fontsize #-4 "T" | \noBreak g''^\markup \sans \fontsize #-4 "O" g''^\markup \sans \fontsize #-4 "T" | \noBreak f''^\markup \sans \fontsize #-4 "O" f''^\markup \sans \fontsize #-4 "T" \bar "|."
  }
  \layout { indent = 94.36\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "31" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.44))
    \euterpes-bars "38.90 70.37 101.93 123.58"
    c''4^\markup \sans \fontsize #-4 "TE" b'^\markup \sans \fontsize #-4 "TE" c'' g' | \noBreak a' e' f' a' | \noBreak g' g' a' b' | \noBreak c''1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "32" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.86))
    \euterpes-bars "40.25 72.55 105.09 123.58"
    c''8[^\markup \sans \fontsize #-4 "TE" c''^\markup \sans \fontsize #-4 "TE" b'^\markup \sans \fontsize #-4 "TE" b'^\markup \sans \fontsize #-4 "TE"] c''[ c'' g' g'] | \noBreak a'[ a' e' e'] f'[ f' a' a'] | \noBreak g'[ g' g' g'] a'[ a' b' b'] | \noBreak c''2 r \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "33" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.91))
    \euterpes-bars "32.45 57.21 81.88 106.47 123.58"
    c''4 c'' g'' e'' | \noBreak f'' d'' e'' c'' | \noBreak b' c'' a' c'' | \noBreak g' f'' e'' d'' | \noBreak c''1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "34" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.14))
    \euterpes-bars "32.35 57.89 83.68 109.48 123.58"
    c''4 c''8[ c''] g''[ g'' e'' e''] | \noBreak f''[ f'' d'' d''] e''[ e'' c'' c''] | \noBreak b'[ b' c'' c''] a'[ a' c'' c''] | \noBreak g'[ g' f'' f''] e''[ e'' d'' d''] | \noBreak c''1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "35" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.73))
    \euterpes-bars "24.38 41.19 57.94 74.91 91.65 108.30 123.58"
    c'''8[^\markup \sans \fontsize #-4 "TE" c''' b'' b'' c''' c'''] | g''[ g'' a'' a'' e'' e''] | f''[ f'' e'' e'' d'' d''] | e''[ e'' d'' d'' c'' c''] | b'[ b' g' g' a' a'] | b'[ b' a' a' b' b'] | \stemUp c''[ c'' a' a' b' b'] \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.03))
    \euterpes-bars "20.84 37.40 53.95 70.50 87.22 103.69 120.32 131.63"
    c''8[ c'' b' b' c'' c''] | d''[ d'' g' g' g'' g''] | c'''[ c''' b'' b'' c''' c'''] | g''[ g'' a'' a'' e'' e''] | f''[ f'' e'' e'' d'' d''] | c''[ c'' g' g' e'' e''] | c''[ c'' g'' g'' e'' e''] | c'''4 r r \bar "|."
  }
  \layout { indent = 16.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "36" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.36))
    \euterpes-bars "36.07 64.19 92.39 123.58"
    c''4 g'' f''8[ e'' d'' c''] | d''[ e'' c'' d''] g'4 r | d''8[ f'' a'' c'''] b''[ a'' g'' f''] | e''[ f''] d''4 e'' c''8 r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.62))
    \euterpes-bars "30.29 55.97 85.04 112.89 131.63"
    c''4 g'' f''8[ e'' d'' c''] | e''[ e'' f'' g''] a''4 c''' | b''8[ a'' g'' f''] e''[ d'' c'' c''] | b'[ a'] b'4 c''8[ g' e' g'] | c''4 r r2 \bar "|."
  }
  \layout { indent = 16.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.45"
\markup \line { \hspace #2.64 \override #'(line-width . 128.38) \justify-line { "L'attaque" "du" "son" "est" "toujours" "précédée" "d'un" "silence." "De" "la" "durée" "de" "ce" "silence" "et" "aussi" "du" "degré" "de" "la" "force" "donnée" "à" "l'action" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #0.04 \override #'(line-width . 130.99) \justify-line { "de" "la" "langue," "dépendent" "la" "sécheresse" "ou" "le" "moelleux" "de" "l'articulation" "On" "obtient" "la" "grande" "sécheresse" "en" "faisant" "précéder" "et" } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #0.04 \override #'(line-width . 130.99) \justify-line { "suivre" "la" "note" "détachée" "du" "silence" "le" "plus" "long" "possible" "sans" "nuire" "à" "la" "mesure," "ce" "qui" "oblige" "à" "imprimer" "à" "la" "langue" "une" "grande" } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #0.04 \override #'(line-width . 122.57) \justify-line { "rapidité" "en" "même" "temps" "qu'une" "grande" "énergie." "On" "peut" "obtenir" "la" "sécheresse" "aussi" "bien" "dans" "le" "piano" "que" "dans" "le" "forté." } }
\noPageBreak
\euterpes-space "0.99"
\markup \line { \hspace #61.77 \fontsize #-2 \override #'(line-width . 8.07) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 12 =====
\euterpes-space "8.37"
\markup \line { \hspace #4.28 \override #'(line-width . 1.87) \justify-line { "12" } }
\noPageBreak
\euterpes-space "0.66"
\markup \line { \hspace #45.99 \sans \fontsize #3.6 \bold \override #'(line-width . 38.44) \justify-line { "DU" "LEGATO" "ou" "COULÉ" } }
\noPageBreak
\euterpes-space "7.29"
\markup \line { \hspace #7.63 \override #'(line-width . 96.65) \justify-line { "Dès" "le" "début" "de" "l'étude" "du" "legato," "l'élève" "devra" "lire" "l'article" \concat { "“" \bold \italic "De la Respiration" "”" } "page" "47." } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #7.63 \override #'(line-width . 118.05) \justify-line { "On" "vient" "de" "voir" "que" "le" "souffle" "devait" "toujours" "être" "chassé" "dans" "l'embouchure" "par" "le" "moyen" "du" "coup" "de" "lan-" } }
\noPageBreak
\euterpes-space "1.30"
\markup \line { \hspace #3.81 \override #'(line-width . 121.95) \justify-line { "gue." "Celui-ci" "est" "indispensable" "dans" "l'attaque" "des" "notes" "non" "liées," "détachées" \concat { "(" \hspace #8.6 ")," } "précédées" "d'un" "silence" "ou" } }
\noPageBreak
\score {
  \new RhythmicStaff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.8))
    \stopStaff \omit Score.BarLine \stemDown c''4-. c''-. c''-. c''-.
  }
  \layout { indent = 192\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.13"
\markup \line { \hspace #3.89 \override #'(line-width . 121.56) \justify-line { "initiales" "d'une" "phrase" "musicale." "Au" "contraire," "lorsqu'il" "s'agit" "de" "notes" "liées" \concat { "(" \hspace #8.6 ")," } "le" "coup" "de" "langue" "n'est" } }
\noPageBreak
\score {
  \new RhythmicStaff \with { \remove "Time_signature_engraver" \magnifyStaff #0.67 } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.2))
    \stopStaff \omit Score.BarLine \stemDown c''4^( c'' c'' c'')
  }
  \layout { indent = 192\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-0.15"
\markup \line { \hspace #3.81 \override #'(line-width . 96.07) \justify-line { "employé" "que" "pour" "la" "note" "initiale" "et" "n'est" "plus" "répété" "pendant" "toute" "la" "durée" "du" "legato." } }
\noPageBreak
\euterpes-space "5.89"
\markup \line { \hspace #52.68 \fontsize #-1 \bold \italic \override #'(line-width . 24.82) \justify-line { "EXERCICE" "PRÉLIMINAIRE" } }
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.33))
    \euterpes-bars "33.75 59.76 85.76 112.37"
    c''4( b'8) r c''4( d''8) r | c''4( b'8) r a'4( g'8) r | f''4( e''8) r f''4( g''8) r | f''4( e''8) r d''4( c''8) r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.10))
    \euterpes-bars "37.30 69.28 101.44 121.55"
    a''4( f''8) r d''4( b'8) r | g''4( e''8) r c''4( b'8) r | a'4^( f''8) r d''4( b'8) r | c''1 \bar "|."
  }
  \layout { indent = 29.28\mm short-indent = 8.55\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.11"
\markup \line { \hspace #7.94 \override #'(line-width . 117.67) \justify-line { "C'est" "principalement" "par" "l'étude" "du" "legato" "ou" "coulé" "que" "l'élève" "obtiendra" "la" "parfaite" "égalité." "La" "plus" "légère" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #3.89 \override #'(line-width . 121.56) \justify-line { "incorrection" "apparait" "aussitôt" "dans" "la" "pratique" "du" "legato." "Dans" "ce" "genre" "de" "travail," "l'élève" "apportera" "le" "plus" "grand" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #3.74 \override #'(line-width . 116.58) \justify-line { "soin" "à" "faire" "agir" "ses" "doigts" "avec" "ensemble," "lorsque" "plusieurs" "d'entre" "eux" "se" "trouvent" "simultanément" "en" "action." } }
\noPageBreak
\euterpes-space "5.90"
\markup \line { \hspace #51.44 \fontsize #-1 \bold \italic \override #'(line-width . 26.93) \justify-line { "EXERCICES" "SUR" "LE" "LEGATO" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "37" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.40))
    \euterpes-bars "21.21 39.51 52.58 67.40 82.73 97.24 112.37"
    c''4\p( d'' e'') | f''8[( e'' d'' c'' b' a']) | g'4^( a' c'') | b'4.( c''8 d''4) | e''8[( f''] g''4 e'') | a''8[( g'' f'' e''] d''4) | d''8[( e''] f''4.\< d''8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.14))
    \euterpes-bars "21.80 34.71 49.39 66.25 78.02 89.32 104.49 121.55"
    g''8[( a'' f'' g''] e''4)\! | a'4^( b' c'' | b'8[ c''] d''4 g'') | a'8[^( b'] c''4 b'8[ a']) | g'2.\f~ | g'4 a'--\> b'-- | c''\p( d'' e'' | f''8[ e'' d'' c'' b' a']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.01))
    \euterpes-bars "19.16 33.16 48.91 64.72 83.02 92.82 106.78 121.55"
    g'4^( a' c'' | b'4. c''8 d''4) | g''8[(\< c'']) c''4-- g''-- | a''8[( f'']) f''4--\! c'''-- | e''8[-- f'']-- g''4--_\markup \italic "dim." g'8[( a']) | b'2.(\> | c''4)\! e''--\p g''-- | c''' r r \bar "|."
  }
  \layout { indent = 29.28\mm short-indent = 8.55\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "38" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.52))
    \euterpes-bars "34.38 60.92 91.10 112.37"
    e''8[\p( d'' e'' f''] g''4) g'-- | a'8[^( g' a' b'] c''4) g' | \stemUp a'8[_( c'' b' c'']) \stemNeutral g'[(\< c'' b' c'']) | f''4--\!\mf e''-- d''2-- |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.88))
    \euterpes-bars "29.45 53.83 74.49 94.52 121.55"
    a''8[( b''] c'''4) f''8[( g''] a''4) | e''4( d''8[ c''] b'[ d''] g''4) | c''4( d'' e'' f'')\> | a'4( g'8)[ a']\! f'2~ | f'8[ a'( c'' f''] e''[ d''] c''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.20))
    \euterpes-bars "27.37 49.99 72.36 94.67 121.55"
    f''8[(\< e'' f'' g''] a''4\! c'') | b'8[( a' b' d''\>] g''4 f'') | e''8[\p( d'' e'' f''] g''4) g' | a'8[( g' a' b']) c''4( g') | \stemUp a'8[_(\< c'' b' c'']) \stemNeutral g'[( c'' b' c''])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.98))
    \euterpes-bars "23.18 48.89 74.59 98.36 121.55"
    f''4--\mf e''-- d''2-- | a''8[( c''' b'' a''] g''[ f''] e''4) | f''8[( a'' g'' f''] e''[ d''] c''4) | g'--\< e'-- f'8[( g' a' b']) | c''[( e'' g'' c''']) c''2\!\f\fermata \bar "|."
  }
  \layout { indent = 29.28\mm short-indent = 8.55\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.71"
\markup \line { \hspace #59.91 \fontsize #-2 \override #'(line-width . 8.16) \justify-line { "A.L.16588" } }
\pageBreak

% ===== page 13 =====
\euterpes-space "6.19"
\markup \line { \hspace #123.54 \override #'(line-width . 2.58) \justify-line { "13" } }
\noPageBreak
\euterpes-space "0.10"
\markup \line { \hspace #29.42 \sans \fontsize #1.3 \bold \override #'(line-width . 72.30) \justify-line { "DEUX" "PETITES" "PIÈCES" "MÉLODIQUES" "POUR" "DEUX" "FLÛTES" } }
\noPageBreak
\euterpes-space "2.46"
\markup \line { \hspace #59.46 \sans \fontsize #-2 \override #'(line-width . 13.46) \justify-line { "SUR" "LE" "LEGATO" } }
\noPageBreak
\euterpes-space "3.47"
\markup \line { \hspace #17.67 \override #'(line-width . 101.95) \justify-line { "Dans" "toutes" "les" "pièces," "études," "etc..," "pour" "deux" "flûtes," "le" "professeur" "pourra," "s'il" "le" "juge" "profitable," } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #15.18 \override #'(line-width . 61.40) \justify-line { "faire" "également" "jouer" "à" "l'élève" "la" "partie" "de" "seconde" "flûte." } }
\noPageBreak
\score {
  \new PianoStaff <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 4/4
  \partial 2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.49) (alignment-distances . (9.70)))
    \euterpes-bars "17.43 36.09 54.85 73.43 91.94 111.05"
    e''4\p -\tweak extra-offset #'(-16.5 . -8.5) ^\markup \bold \fontsize #1 "I" ( f'' | g'' a'' d'' e'' | f''2) c''4( d'') | e''-- e''-- d''( a') | c''( b') \breathe e''( f'' | g'' a'' d'' e'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.42) (alignment-distances . (9.63)))
    \euterpes-bars "27.51 51.10 75.09 98.51 122.38"
    f''2--) c''4( d'') | e''-- e''-- d''( b') | d''( c'') \repeat volta 2 { b'4( c'' | d'' e'' c'' d'' | e''2) c''4( d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.28) (alignment-distances . (9.63)))
    \euterpes-bars "25.21 46.33 67.76 90.66 109.83 122.38"
    e'' f'' d'' e'' | f'') d''( e'' f'' | g'' a'' d'' e'' | f''2) c''4( d'') | e''-- e''-- d''( b') | d''( c'') }
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 4/4
  \partial 2
    c'8[( g' d' g'] | e'[ g' f' g'] b'[ g' c'' g'] | \stemUp d''[ g' d'' g']) \stemNeutral a'[( g' b' g'] | c''[ g' c'' g'] d'[ fis' d' fis']) | g'[( g'' g' g'']) c''[( g' d'' g'] | e''[ g'' f'' g''] b'[ g' c'' g'] |
    d''8[ g' d'' g']) a'[( g' b' g'] | c''[ g' e' g'] f'[ f'' g' d'] | c'[ f'] e'4) \repeat volta 2 { g'8[( g'' a' g''] | b'[ g'' c'' g'']) a'[( g'' b' g''] | c''[ g'' c'' g'']) a'[( g' b' g'] |
    \stemUp c''8[ g' d'' g'] b'[ g' c'' g'] | d''[ g' b' g']) \stemNeutral c'[( g' d' g'] | e'[ g' f' g'] b'[ g' cis'' g'] | \stemUp d''[ g' d'' g']) \stemNeutral a'[( g' b' g'] | c''[ g' e' g']) f'[( f'' g' d']) | c'[( f'] e'4) }
  }
  >>
  \layout { indent = 37.57\mm short-indent = 11.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new PianoStaff <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.07) (alignment-distances . (9.66)))
    \euterpes-bars "32.84 58.76 85.00 111.05"
    \repeat volta 2 { e''4\p -\tweak extra-offset #'(-16.5 . -8.5) ^\markup \bold \fontsize #1 "II" ( d'' c'' b') | a'8[( c'' b' d'']) c''4( g') | g''( f'' e'' c'') | b'_( a' g') r | }
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.83) (alignment-distances . (9.71)))
    \euterpes-bars "33.23 63.13 92.61 122.38"
    \repeat volta 2 { d''4( c'' b') r | f''(_\markup \italic "cresc." e'' d'') r | a''\f( g'' f'' e'') | d''8[(\> f'' e'' g''] f''[ c'' b' d''])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.51) (alignment-distances . (9.75)))
    \euterpes-bars "27.90 51.82 75.40 99.72 122.38"
    e''4\p( d'' c'' b') | a'8[( c'' b' d'']) c''4 g' | a''( g'' f'' e'') | } \alternative { { d''8[( f'' b' d''] c''4) r | } { d''8[( f'' b' d''] c''4) r | } } \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 4/4
    \repeat volta 2 { c'8[( g' f' g'] e'[ g' c' e']) | f'[( d' g' f'] e'[ f' e' d']) | e'[( g' d' g'] c'[ g' e' g']) | d'[( g' d' fis'] g'[ b'] g'4) | }
    \repeat volta 2 { f'!8[( g' e' g'] d'[ g' fis' g']) | d'[( g' c'' g'] b'[ g' fis' g']) | f'!8[( g' e' g'] d'[ g' c'' g']) | b'[( g' c'' cis''] d''[ d'] g'4) |
    c'8[( g' f' g'] e'[ g' c' e']) | f'[( d' g' f'] e'[ f' e' c']) | f'[( c'' e' c''] d'[ g' c' g']) | } \alternative { { f'8[( a' g' f'] e'[ g' c' e']) | } { f'8[( a' g' f'] e'[ g'] c'4) | } } \bar "|."
  }
  >>
  \layout { indent = 37.57\mm short-indent = 11.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.80"
\markup \line { \hspace #62.26 \fontsize #-2 \override #'(line-width . 8.09) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 14 =====
\euterpes-space "1.74"
\markup \line { \hspace #0.00 \override #'(line-width . 2.42) \justify-line { "14" } }
\noPageBreak
\euterpes-space "2.77"
\markup \line { \hspace #37.90 \fontsize #-1 \bold \italic \override #'(line-width . 52.92) \justify-line { "EXERCICES" "SUR" "LES" "INTERVALLES" "ET" "SUR" "LES" "GAMMES" } }
\noPageBreak
\euterpes-space "6.88"
\markup \line { \hspace #14.47 \fontsize #1 \italic \override #'(line-width . 8.17) \justify-line { "Bien" "lié" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "39" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.05))
    \euterpes-bars "25.09 39.32 57.57 71.88 90.04 107.98 122.88"
    c''4( d'' e'' f'') | g''2( a'') | b''4( c''' b'' a'') | g''2( e'') | f''4( g'' e'' f'') | d''( e'' c'' e'') | d''2( g') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.97))
    \euterpes-bars "20.35 33.64 50.69 64.07 81.21 98.42 115.39 129.60"
    a'4^( b' c'' g') | f'2( e') | f'4( g' a' e') | d'2( c') | d'4^( e' f' g' | a' b' c'' d'') | e''( f'') g''( g') | d''2( c'') \bar "|."
  }
  \layout { indent = 15.17\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "40" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.52))
    \euterpes-bars "18.01 28.54 39.40 46.47 57.24 67.85 78.63 89.32 103.07 111.91 122.88"
    c''4( g' c'') | d''( g' d'') | e''( f'' g'') | d''2. | g''4( a'' b'' | c''' g'' c''') | e''( f'' g'' | a'' e'' a'') | g''( f''8[ g'' e'' f'']) | d''2( c''4) | d''( g'' d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.65))
    \euterpes-bars "13.97 25.92 32.82 43.32 55.44 66.10 79.66 90.25 100.51 111.02 121.21 129.60"
    c''4( g'' c'') | b'8( c'') d''4( d') | g'2. | a'4^( b' c'') | d''( e''8[ f''] g''4) | c''( d'' e'') | f''8[( g'' a'' b'']) c'''4-- | b''( f'' b'') | a''( e'' a'') | g''( d'' g'') | c'''( g'' e'') | c''2.-- \bar "|."
  }
  \layout { indent = 15.17\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "41" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.13))
    \euterpes-bars "30.01 52.78 76.77 101.31 123.74"
    c''8[( g'' c'']) d''4( g'8) | d''[( g'' d'']) e''4( c''8) | f''[( c''' f'']) e''[( c''' e'']) | d''[( a'' d'']) g''[( d'' g']) | \stemUp a'_([ b' c'']) \stemNeutral f'4( e'8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.74))
    \euterpes-bars "27.36 53.19 79.17 104.60 129.60"
    f'8[( g' a']) d'4( c'8) | d'[( a' g']) d''[( c'' f'']) | e''[( g'' c''']) f''[( b'' e'']) | d''[( a'' c'']) b'[( f'' e'']) | d''16[( e'' c''8 b']) c''4. \bar "|."
  }
  \layout { indent = 13.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "42" } {
  \time 9/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.73))
    \euterpes-bars "39.18 66.88 96.86 123.74"
    c''4.^~^( c''8[ d'' e''] f''[ g'' a'']) | b'4( g''8) f''4.( e''4) r8 | c'''4( e''8) c'''4( d''8) b''4( a''8) | g''4.( b') g''4( f''8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.70))
    \euterpes-bars "26.47 49.72 76.83 103.87 129.60"
    e''4( g'8) e''4.( d''4) r8 | d''4( f'8) d''4.( c''4) r8 | b'8[( c'' a']) g'4^( e''8) d''4 r8 | d''8[( e'' c'']) b'4( g''8) f''4 r8 | e''4( c'''8) e''4( c'''8) d''4( b''8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.81))
    \euterpes-bars "32.89 68.76 100.75 129.60"
    c''4( a''8) c''4( a''8) b'4( g''8) | a'8[( f'' a']) g'[( c'' e'']) d''[( f'' b'']) | c''4.^~^( c''8[ a'' g'']) c'''[( g'' e'']) | c''4. r4 r8 r4 r8 \bar "|."
  }
  \layout { indent = 13.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "43" } {
  \time 12/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.75))
    \euterpes-bars "34.15 61.16 90.37 123.74"
    c'''2.( b''4 a''8 g''4 f''8) | e''4.( c''' d'') r4 r8 | b''4.( c''4 b''8) a''4.( b'4 a''8) | g''4( a'8) g''[( g' f'']) e''4. r4 r8 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.44))
    \euterpes-bars "35.01 67.67 96.68 129.60"
    d''8[( e'' f''] g''[ a'' b'']) c''4( b''8 a''4 g''8) | a'[( b' c''] d''[ e'' f'']) g'4^( f''8) e''4( d''8) | e''4( g''8 a'4 g''8) a'4^( f''8 g'4 f''8) | g'4^( e''8) f'[( d'' c'']) b'4( a''8 g''[ a'' b'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.59))
    \euterpes-bars "37.68 69.09 102.62 129.60"
    c'''4( e''8 f''4 a''8) g''4( a'8 b'4 g''8) | f''4.( e'' d''4) f'8^( c''4 b'8) | c'2._~^( c'8[ e' g'] c''[ e'' g'']) | c'''2.^~ c'''4. r4 r8 \bar "|."
  }
  \layout { indent = 13.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "44" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.72))
    \euterpes-bars "22.12 38.09 52.43 68.31 86.07 104.00 123.74"
    c'''2 c''4..( b'16) | a'4-- a''-- g''-- r | a''2 a'4..( g'16) | f'4-- f''-- d''-- r | b'4..( b''16) a''4( g''8) r | a''4..( g''16) f''4( e''8) r | d''4 g''8.[( d''16]) c''4 g''8.[( c''16]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 168.66))
    \euterpes-bars "22.21 41.81 61.49 81.34 100.85 116.64 129.60"
    b'8.[( a'16) g'8.( g''16]) a'8.[( a''16) b'8.( b''16]) | c''8.[( e''16] a''8.[ g''16]) f''8.[( a''16]) d''8.[( c'''16]) | b'8.[( b''16) a'8.( a''16]) g'8.[( g''16) f'8.( f''16]) | e'8.[( f'16 g'8. a'16]) d'8.[( f'16 c''8. b'16]) | c'8.[( c''16) d'8.( d''16]) \stemUp e'8.[_( e''16) f'8._( f''16]) \stemNeutral | g'8.[( g''16) a'8.( a''16]) b'4..( b''16) | c''4-- c'''-- c''-- r \bar "|."
  }
  \layout { indent = 13.23\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-4.00"
\markup \line { \hspace #57.90 \fontsize #-2 \override #'(line-width . 8.25) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 15 =====
\euterpes-space "9.08"
\markup \line { \hspace #123.50 \override #'(line-width . 2.10) \justify-line { "15" } }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #58.52 \fontsize #-1 \bold \italic \override #'(line-width . 10.58) \justify-line { "EXERCICES" } }
\noPageBreak
\euterpes-space "1.67"
\markup \line { \hspace #28.09 \fontsize #-1 \bold \italic \override #'(line-width . 73.39) \justify-line { "SUR" "LE" "LEGATO" "ET" "SUR" "LES" "DIVERSES" "ARTICULATIONS" "DANS" "DES" "RYTHMES" "VARIÉS" } }
\noPageBreak
\euterpes-space "8.11"
\markup \line { \hspace #15.80 \fontsize #1.8 \override #'(line-width . 28.56) \justify-line { "Allegretto" "–" \italic "bien" \italic "articulé" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "45" } {
  \time 2/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.20))
    \euterpes-bars "24.25 41.86 59.31 79.08 94.67 112.73"
    c''4\f g''8 g'' | e''4 a''8 f'' | g''4 d''8 b' | g'8[( a') g'-. f'-.] | e'4 e'' | d''4( e''8 c'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.01))
    \euterpes-bars "21.93 39.30 53.13 71.00 84.90 102.84 121.48"
    b'8[ d'' c'' a']) | g'8-.[ b'-. d''-. g''-.] | g'4 r | f''8[( g'') e''-. f''-.] | d''4( g') | e''8[( f'') d''-. e''-.] | c''8[( b' a' g']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.32))
    \euterpes-bars "19.13 36.21 49.58 66.49 79.79 90.41 107.41 121.48"
    a'4^( c''8 f'') | a''8[( g'' a'' b'']) | c'''4( e'') | f''8[( d'') e''-. f''-.] | g''4( a') | b'2 | c''8-.[ e''-. g''-. c'''-.] | c''4-- r \bar "|."
  }
  \layout { indent = 27.69\mm short-indent = 7.94\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "46" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.55))
    \euterpes-bars "23.87 40.80 59.41 74.49 91.34 112.73"
    g''4\p( e'' c'') | \stemUp b'4._( a'8 b'4)\< \stemNeutral | c''8[( e'']) g''4( c''')\! | c'''2--( b''4) | c'''4.\f( g''8 e''4) | f''8[( g'' f'' g''] a''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.12))
    \euterpes-bars "19.81 39.89 56.26 72.39 88.76 105.05 121.48"
    g''4.( e''8 c''4) | d''8[(\> c'' b' a'] g'4) | e'4.\p( g'8) c''4-. | f'4.( a'8) d''4-. | g'4.^( b'8) e''4-. | a'4.^( c''8) f''4-. | a''4( g'') f''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.08))
    \euterpes-bars "21.21 38.41 59.48 74.58 91.94 109.14 121.48"
    e''8[( g'']) c'''4.( b''8) | a''8[_\markup \italic "cresc."( f'']) d''4.( a''8) | c''8[( b') a'-. c''-. b'( a']) | g'4 e'4.^( c''8) | a'4 f'( e'8[\< d']) | g'8^([ a'] b'4. c''8)\! | c''2.\f \bar "|."
  }
  \layout { indent = 27.69\mm short-indent = 7.94\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.89"
\markup \line { \hspace #16.58 \fontsize #1.5 \override #'(line-width . 8.02) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "47" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.26))
    \euterpes-bars "34.31 57.98 86.57 112.73"
    e''8\f[( d'') e'' f''] g''4( c''') | c'''4( b'') a''4.( g''8) | f''8[( g'') f''-. e''-.] d''4( e'') | d''8[( c'' b' a']) g'2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.69))
    \euterpes-bars "25.84 47.75 71.36 95.38 121.48"
    c''4( b') a'8[( b']) g'4 | e''4(\> d'' c''8[ d''] b'4) | a''4\p( g''8[ f''] e''[ g''] c'''4) | g''4( f''8[ e''] d''[ f''] a''4) | d''8[( c'') b'-. a'-.] \stemDown g'8-.[\< c''-.] \stemNeutral e''4-- |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.41))
    \euterpes-bars "25.14 49.03 72.34 99.70 121.48"
    f'8[( e']) d'4 c'2\f \breathe | b'4( e'' d''8[ b'] c''4) | a'4^( c'' b'8[ g'] a'4) | g'8[( a') b'-. c''-.] d''[( g''] c''4) | b'8[( d'']) b'4( a'2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.26))
    \euterpes-bars "33.08 65.38 94.84 121.48"
    g'4) g''4( f''8[\> g'' e'' f''] | d''[ c'' b' a'] g'4)\! g''8[(\< f'']) | e''8[(\f d'') e''-. f''-.] g''4( c''') | c'''4( b'' a''4. g''8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.59))
    \euterpes-bars "33.89 62.06 92.50 121.48"
    f''8[( g'') f'' e''] d''4( e'') | d''8[( c'' b' a'] b'2 | c''8[) f''( a'' c''']) c'''4( a'') | c''8[( e'') g''-. c'''-.] c''2-- \bar "|."
  }
  \layout { indent = 27.69\mm short-indent = 7.94\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.29"
\markup \line { \hspace #59.92 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 16 =====
\euterpes-space "9.94"
\markup \line { \hspace #4.20 \override #'(line-width . 2.02) \justify-line { "16" } }
\noPageBreak
\euterpes-space "5.80"
\markup \line { \hspace #13.85 \sans \fontsize #-4 \bold \override #'(line-width . 5.45) \justify-line { "LEGATO" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "48" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.86))
    \euterpes-bars "34.01 60.92 87.99 112.26"
    c'''8[( b'' c''' g''] a''[ c''' b'' c''']) | g''[( e'' f'' g''] f''[ e'' d'' c'']) | b'[( a' b' g'] c''[ g' e' f']) | g'[( b' d'' g'']) g'4 r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.97))
    \euterpes-bars "27.96 52.35 76.02 100.08 121.21"
    d''8[( e'' f'' g''] f''[ e'' d'' c'']) | b'[( c'' d'' e''] f''[ g'' a'' f''] | e''8[) c'''( g'' c'''] a''[ c''' f'' c''']) | g''[( e'' f'' d''] e''[) g''( g' g'']) | c''8^([ c''' g'' e''] c''4) r \bar "|."
  }
  \layout { indent = 25.40\mm short-indent = 5.20\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.49"
\markup \line { \hspace #13.39 \sans \fontsize #-4 \bold \override #'(line-width . 7.08) \justify-line { "TRIOLETS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "49" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.44))
    \euterpes-bars "25.31 43.76 69.46 91.52 112.26"
    \tuplet 3/2 { c'''8[( b'' c''']) } g''4 a'' | \tuplet 3/2 { e''8[( d'' e'']) } f''4 g'' | \tuplet 3/2 { f''8[( e'' d'']) } \tuplet 3/2 { c''[( b' a']) } \tuplet 3/2 { g'[( a' f']) } | \tuplet 3/2 { e'[( g' c'']) } e''8[ g'' c''' b''] | a''[ c''' f'' a'' d'' f''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.53))
    \euterpes-bars "20.83 37.63 59.42 81.05 102.37 121.21"
    b'8[( c''] d''4. e''8) | c''[( d''] e''4. f''8) | \tuplet 3/2 { g''8[( a'' b'']) } c'''[( g'' a'' e'']) | \tuplet 3/2 { d''[( e'' f'']) } g''[ a' c'' b'] | \tuplet 3/2 { c''[( e'' g'']) } c'''4^~^( \tuplet 3/2 { c'''8[ g'' e'']) } | \tuplet 3/2 { c''[( g' e']) } c''4 r \bar "|."
  }
  \layout { indent = 25.40\mm short-indent = 5.20\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.31"
\markup \line { \hspace #13.46 \sans \fontsize #-4 \bold \override #'(line-width . 20.39) \justify-line { "ARTICULATIONS" "ET" "LEGATO" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "50" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.61))
    \euterpes-bars "23.57 40.07 56.64 75.14 93.56 112.26"
    c'''4( b'' a'') | g''4.( a''8 g''4) | a''4( g'' f'' | e'' g''8[ e''] d''4) | c''8[( d''] e''4 c'') | f''8[( a''] c'''4 d''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.59))
    \euterpes-bars "15.79 35.17 54.39 71.67 89.19 104.85 121.21"
    c'''2( b''4) | c'''8[( b'' a'' g'' f'' e''] | f''[ e'' d'' c'' b' a']) | g'4 a'8--[ b'-- c''-- d''--] | e''--[ f''--] g''4( f''8[ e'']) | a''4. g''8-.[ f''-. e''-.] | d''4. c''8-.[ b'-. a'-.] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.66))
    \euterpes-bars "24.16 42.68 62.99 78.37 93.58 108.87 121.21"
    g'8[( a' g' f' e' d']) | c'4 d'8-.[ e'-. f'-. g'-.] | a'-.[ b'-. c''-. d''-. e''-. f''-.] | g''4 g' a' | \stemUp b'4._( a'8 b'4) \stemNeutral | c''-- e''-- g''-- | c'''2. \bar "|."
  }
  \layout { indent = 25.40\mm short-indent = 5.20\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.27"
\markup \line { \hspace #13.54 \sans \fontsize #-4 \bold \override #'(line-width . 11.60) \justify-line { "ARTICULATIONS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "51" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.31))
    \euterpes-bars "33.16 59.13 85.27 112.26"
    c'''8[ c''( b'') c''(] a''[) c''( g'') c''(] | f''[) c''( e'') c''(] d''[) c''( b') c''(] | a'8[) c''( g') c''(] f'[) c''( e') c''(] | d'8[) c''( c') e'] g'[( c'') e''-. g''-.] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.79))
    \euterpes-bars "28.04 48.30 72.69 96.83 121.21"
    c'''8[( b'') a''-. g''-.] f''[( e'') d''-. c''-.] | g''[( d'' b'') d''-.] g'4 r | a'8[( c'') f''-. c'''-.] b''[( a'') g''-. f''-.] | e''[( d'' e'') c''-.] f''-.[ g''( a'' b'']) | c'''[ g''( a'') e''(] f''[) d''( g'') g'-.] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.20))
    \euterpes-bars "29.77 55.58 81.39 107.43 121.21"
    c''8[( c''' b'') a''-.] g''[( f'' e'') d''-.] | c''-.[ b'( a') b'-.] g'[( a') f'-. g'-.] | e'[( f') d'-. e'-.] c'[( e' g' c'']) | e''[( g'' c''') g''-.] \stemDown e''[( c'') g'-. e'-.] \stemNeutral | c'1 \bar "|."
  }
  \layout { indent = 25.40\mm short-indent = 5.20\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.10"
\markup \line { \hspace #58.06 \fontsize #-2 \override #'(line-width . 8.01) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 17 =====
\euterpes-space "6.89"
\markup \line { \hspace #125.53 \override #'(line-width . 1.71) \justify-line { "17" } }
\noPageBreak
\euterpes-space "-1.06"
\markup \line { \hspace #50.19 \sans \fontsize #3.6 \bold \override #'(line-width . 31.52) \justify-line { "DE" "LA" "SYNCOPE" } }
\noPageBreak
\euterpes-space "2.76"
\markup \line { \hspace #8.87 \override #'(line-width . 118.60) \justify-line { "Il" "y" "a" "syncope" "lorsqu'un" "son" "commence" "sur" "un" "temps" "faible" "ou" "une" "partie" "faible" "d'un" "temps" "pour" "se" "prolonger" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.98 \override #'(line-width . 55.02) \justify-line { "sur" "un" "temps" "fort" "ou" "une" "partie" "forte" "d'un" "temps." } }
\noPageBreak
\euterpes-space "4.72"
\markup \line { \hspace #60.54 \fontsize #-1 \bold \italic \override #'(line-width . 10.89) \justify-line { "EXERCICES" } }
\noPageBreak
\euterpes-space "1.68"
\markup \line { \hspace #18.13 \fontsize #1.5 \override #'(line-width . 8.17) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "52" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.38))
    \euterpes-bars "33.45 59.56 85.50 113.97"
    c''8->\p e''4-- c''8 d''-> f''4-- d''8 | e'' g''4( a''8) g''4( g'8) r | f''8-- a''4-- f''8-- e''-- g''4-- e''8-- | d'' g''4( c''8) b'8[( c'' d'') g'-.] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.05))
    \euterpes-bars "34.58 64.94 95.38 122.95"
    c''8-> e''4-- c''8 d''-> f''4-- d''8 | e''-> a''4( g''8) c'''4( d''8) r | c'''8-> b''4( a''8) g''-> e''4( c''8) | f''-> d''4( b'8) c''2-- \bar "|."
  }
  \layout { indent = 31.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.99"
\markup \line { \hspace #18.29 \fontsize #1.5 \override #'(line-width . 12.22) \justify-line { "Allegretto" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "53" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.96))
    \euterpes-bars "28.02 46.73 63.75 79.16 96.34 113.97"
    a'8\p[( b' c'' d'' e'' f''] | e'') a''4-- e''8[( d'' c'']) | b'8[( c''] d''4 a') | f''4( e'') r | c'''8 b''4 a''8 b''4-- | a''8 g''4 f''8 g''4-- |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.62))
    \euterpes-bars "23.70 41.50 57.69 73.79 90.06 106.17 122.95"
    e''8[( f'' g'' e'' d'' c'']) | b'[( c'']) d''4( g'8) r | c''4.( e''8[) e''( d'']) | e''[( g'']) g''4( f'') | g''8 a''4 b''4 c'''8[\cresc~ | c'''] d''4 e''4 f''8[~ | f''] g''4 a'4 b'8[]\!~ |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.11))
    \euterpes-bars "20.64 37.48 57.15 75.29 93.75 110.27 122.95"
    b'8[] c''4 d''4 e''8[\>~ | e''] d''4 c''4 b'8\! | a'8[\p( b' c'' d'' e'' f''] | e'') a''4( e''8[ d'' c'']) | b'8 f''4 \stemDown d''8^([ e'' e']) \stemNeutral | b'8-- a'4-- c''4-- e''8-- | a''2.\fermata \bar "|."
  }
  \layout { indent = 31.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.45"
\markup \line { \hspace #20.31 \fontsize #1.5 \override #'(line-width . 12.53) \justify-line { "Assez" "lent" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "54" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.78) (alignment-distances . (9.91)))
    \euterpes-bars "41.17 77.30 111.87"
    c''16\p[-\tweak extra-offset #'(-18.2 . -8.5) ^\markup \bold \fontsize #3 "54" c''8 c'' c''16] d''[ d''8 d'' d''16] | e''8.[( f''16 g'' a'']) g''4.~( | g''16[ a'' b'' c''' g'' e'']) f''8-- f''4--~( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.46) (alignment-distances . (9.98)))
    \euterpes-bars "43.08 81.45 122.95"
    f''16[\cresc g'' a'' b'' f'' d'']) e''8-- e''4\!~( | e''16[ f'' g'' a'' e'' c'']) d''8--\> d''4 | c''16\p[ c''8 c'' c''16] e''[ e''8 e'' e''16] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.31) (alignment-distances . (11.04)))
    \euterpes-bars "40.71 77.19 106.80 122.95"
    g''16[ g''8 g'' g''16] c'''[ c'''8 c''' c'''16]~ | c'''[ c'''8 b''_\markup \italic "cresc." a''16]~ a''[ g''8 f'' e''16] | d''4 g''8 c''[ e'' g''] | c''2.-\tweak extra-offset #'(0.6 . 1.2) \f\fermata \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 6/8
    r4 c''8\p~( \stemDown c''8[ b' g']) \stemNeutral | d''8[( c'' e'']~ e''16[ d'' f'' \set stemRightBeamCount = #1 d'' \tuplet 3/2 { \set stemLeftBeamCount = #1 b' g' f'']) } | e''4.~( e''8[ d''16 e'' c'' d'']) |
    b'4 d''8~( d''8[ c''16 d'' b' c'']) | a'4 c''8~( c''8[ b'16 c'' a' b']) | c''8[ e'( g'] c''[ g' c'']) |
    e''8[ c'' e''] g''[ e'' g''] | a''[ g'' f''] e''[ d'' c''] | c''16[ c''8 b'32 a' b'8] c''4( e''8) | c'''2.\fermata \bar "|."
  }
  >>
  \layout { indent = 35.80\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.30"
\markup \line { \hspace #61.87 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 18 =====
\euterpes-space "7.52"
\markup \line { \hspace #5.76 \override #'(line-width . 1.87) \justify-line { "18" } }
\noPageBreak
\euterpes-space "6.20"
\markup \line { \hspace #35.95 \sans \fontsize #1.3 \bold \override #'(line-width . 57.98) \justify-line { "QUATRE" "PETITES" "PIÈCES" "RÉCAPITULATIVES" } }
\noPageBreak
\euterpes-space "2.47"
\markup \line { \hspace #57.28 \sans \fontsize #-2 \override #'(line-width . 15.02) \justify-line { "POUR" "DEUX" "FLÛTES" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "I" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.87) (alignment-distances . (11.04)))
    \euterpes-bars "29.73 58.42 87.75 110.12"
    c''2\p-\tweak extra-offset #'(-18 . -8.5) ^\markup \bold \fontsize #1 "I"( d'') | f''4( e''8 f'' d''4 e''8 f'') | << { g''2( a'') | g''1 } { s1\< | s2. s4\! } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.46) (alignment-distances . (11.06)))
    \euterpes-bars "29.29 52.57 75.86 99.14 120.86"
    c'''4\f( b'' a'' g'') | f''4 r8 e'' d''4( c'') | b'4^( a' b' c'') | d''1\> | c''2\p( d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.33) (alignment-distances . (11.22)))
    \euterpes-bars "30.30 58.20 85.94 106.08 120.86"
    << { f''4( e''8 f'' d''4 e''8 f'') | g''2( a'') } { s4 s2.\< | s4 s2.\! } >> | g''8\f[( f'') e''-. d''-.] c''2~ | c''4 b'8[(\> a']) b'2 | c''1\!\p \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 4/4
    r4 c''2\p( b'4 | a'8[ b'] c''8) r g'8[( a' g' f'] | e'[) c'( d' e'] f'[ g' a' b']) | c''4( b' c'' d'' |
    e''8[) e'^( f' g'] a'4 b'8[ c''] | d''4) d'8[( e'] f'4 e'8[ f']) | g'2~_( g'8[ f' e' c'] | g'4 a' b'8[ a' g' f'] | e'8) r c''2^( b'4 |
    a'8[ b'] c''4) g'( f' | e'8[) c'( d' e'] f'[ a' g' f'] | e'4) f'8[( g'] a'[ g' f' e']) | d'2-- g'-- | c'1 \bar "|."
  }
  >>
  \layout { indent = 34.39\mm short-indent = 10.14\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "II" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.72) (alignment-distances . (11.19)))
    \euterpes-bars "40.54 76.07 110.12"
    c''8\f-\tweak extra-offset #'(-18.2 . -8.5) ^\markup \bold \fontsize #1 "II"[( c''') b''-. a''-.] g''4 r8 e'' | a''8[( g'') f''-. e''-.] d''4( e''8[ c'']) | d''1 \breathe |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.63) (alignment-distances . (11.20)))
    \euterpes-bars "38.07 71.77 104.99 120.86"
    g''8[( a'' b'' c''']) f''2~( | f''8[ e'' f'' d'']) e''[( d'']) c''4~ | c''8[ \breathe d''( b' a'] b'2 | c''1) \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 4/4
    e'4. f'8 g'[ a' b' c''] | \stemUp f'4 a'8[ c''] b'[ g'] c''16[ b' a'8] \stemNeutral | g'8[ a' b' a'] g'[ a' g' f'] |
    e'2 a'8[ b' c'' d''] | g'4 a'8[ b'] c''[ e' a' g'] | f'8[ e'] d'4 g'8[ a' g' f'] | e'1 \bar "|."
  }
  >>
  \layout { indent = 34.39\mm short-indent = 10.14\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.70"
\markup \line { \hspace #60.70 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 19 =====
\euterpes-space "6.66"
\markup \line { \hspace #124.82 \override #'(line-width . 2.10) \justify-line { "19" } }
\noPageBreak
\euterpes-space "1.47"
\markup \line { \hspace #19.69 \fontsize #1.5 \override #'(line-width . 8.48) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "III" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.63) (alignment-distances . (10.57)))
    \euterpes-bars "37.59 76.64 111.64"
    c''4\p-\tweak extra-offset #'(-18.2 . -8.5) ^\markup \bold \fontsize #1 "III"( e'' d'' f'' | e''8 g'' f'' a'' g''2) \breathe | c'''4( a''8[ c'''] b''[ a''] g''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.78) (alignment-distances . (10.49)))
    \euterpes-bars "34.97 63.80 96.74 122.57"
    f''2( g''8[ a'' f'' g''] | e''[ d''] c''4) d''8[( c''] b'4) | c''8[(\< e'') d''-. f''-.] e''[( g'') f''-. a''-.]\! | g''8[( a'']) b''4-- c'''2--\f \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 4/4
    r4 c''2( b'4 | c''4 d'' e''8[ d'' c'' b'] | a'4) f''2 e''4~ |
    e''4 d''8[ c''] b'4 a'8[ b'] | c''4 a' f' g' | \stemDown a'8[ c'' b' g'] \stemNeutral c''[ e'' d'' b'] | e''8[( f''] d''4) e''2 \bar "|."
  }
  >>
  \layout { indent = 34.92\mm short-indent = 10.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.43"
\markup \line { \hspace #19.92 \fontsize #1.5 \override #'(line-width . 8.17) \justify-line { "Modéré" } }
\noPageBreak
\euterpes-space "-0.79"
\markup \line { \hspace #24.51 \fontsize #1 \italic \override #'(line-width . 7.87) \justify-line { "bien" "lié" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "IV" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.51) (alignment-distances . (10.61)))
    \euterpes-bars "33.27 58.13 80.26 111.64"
    e''4\p-\tweak extra-offset #'(-18.2 . -8.5) ^\markup \bold \fontsize #1 "IV"( f''8[ e''] d''4) | e''8[( g'') f''-. e''-.] d''4 | e''4( c'' g'') | g''4.( f''8 g''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.25) (alignment-distances . (10.66)))
    \euterpes-bars "33.19 60.57 85.84 122.57"
    c'''4( d'''8_\markup \italic "cresc."[ b''] a''4 | g''4 f''8[ e''] d''4) | << { e''4( d''8[ e''] c''4) | d''2. } { s2 s4\> | s2 s8\! s8 } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.88) (alignment-distances . (10.47)))
    \euterpes-bars "34.37 61.37 92.10 122.57"
    e''4\p( f''8[ e''] d''4) | e''8[( g'') f''-. e''-.] d''4-- | << { e''4( c'' g''4) | g''4.( f''8) g''4 } { s2 s4\< | s2 s8\! s8 } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.87) (alignment-distances . (10.65)))
    \euterpes-bars "39.05 71.13 101.26 122.57"
    c'''8\f[( b'' a'' g'' f'' e''] | d''[ e'' d'' c'' b' a']) | g'8^([ a'] b'8) c''4( b'8) | c''2.\fermata \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 3/4
    c''8^([ b' a' g' f' g'] | c''[ b'] a'8) r b'4\trill | c''2 e'8[( f'] | g'[ a'] \stemUp \tuplet 3/2 { b'[ c'' a'] } \stemNeutral \tuplet 3/2 { g'[ a' f']) } |
    e'4^( f'8[ g'] \tuplet 3/2 { a'[ g' a'] } | b'[ c''] d''8) r b'4 | c''4 f' a' | \tuplet 3/2 { g'8[( a' b'] } \tuplet 3/2 { g'[ a' g'] } \tuplet 3/2 { f'[ e' d'] } |
    \tuplet 3/2 { c'8[) c''( b')] } \tuplet 3/2 { a'[ a'( g')] } \tuplet 3/2 { f'[ f'( g')] } | \tuplet 3/2 { c''[ d'' b'] } \tuplet 3/2 { a'[ g' a'] } b'4\trill | \tuplet 3/2 { c''8[ c''( b')] } \tuplet 3/2 { c''[ c'( d')] } \tuplet 3/2 { e'[ e'( f')] } | \tuplet 3/2 { g'[ g'( a'] } \stemUp \tuplet 3/2 { b'[ c'' a'] } \stemNeutral \tuplet 3/2 { g'[ a' f']) } |
    \tuplet 3/2 { e'8[( d' e'] } \tuplet 3/2 { f'[) f'( g'] } \stemUp \tuplet 3/2 { a'[ b' c'']) } \stemNeutral | \tuplet 3/2 { b'[ b'( c''] } f'2)~_( | f'4 e' d') | c'2.\fermata \bar "|."
  }
  >>
  \layout { indent = 34.92\mm short-indent = 10.23\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.81"
\markup \line { \hspace #61.40 \fontsize #-2 \override #'(line-width . 8.33) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 20 =====
\euterpes-space "3.37"
\markup \line { \hspace #0.00 \override #'(line-width . 2.42) \justify-line { "20" } }
\noPageBreak
\euterpes-space "0.06"
\markup \line { \hspace #45.30 \sans \fontsize #4 \bold \override #'(line-width . 36.00) \justify-line { "DE" "LA" \concat { "3" \raise #1 \fontsize #-2 "ME" } "OCTAVE" } }
\noPageBreak
\euterpes-space "9.05"
\markup \line { \hspace #1.64 \fontsize #-0.5 \override #'(line-width . 128.0) \justify-line { "Si" "l'élève" "examine" "attentivement," "sur" "la" "tablature," "le" "doigté" "indiqué" "pour" "les" "notes" "de" "la" "troisième" "octave" \concat { "(" \italic "diatonique" } \italic "et" \italic "chro-" } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #-0.46 \fontsize #-0.5 \override #'(line-width . 124.05) \justify-line { \concat { \italic "matique" ")," } "il" "sera" "frappé" "de" "ne" "plus" "trouver" "l'ordre" "et" "la" "régularité" "qui" "existaient" "dans" "le" "doigté" "des" "deux" "premières" "octaves." } }
\noPageBreak
\euterpes-space "0.65"
\markup \line { \hspace #2.24 \fontsize #-0.5 \override #'(line-width . 18.99) \justify-line { "En" "voici" "la" "raison:" } }
\noPageBreak
\euterpes-space "0.83"
\markup \line { \hspace #2.24 \fontsize #-0.5 \override #'(line-width . 127.91) \justify-line { "Lorsque" "BOEHM" "perça" "mathématiquement" "son" "tube" "de" "13" "trous" "d'égal" "diamètre" "et" "à" "des" "intervalles" "rigoureusement" "identi-" } }
\noPageBreak
\euterpes-space "0.76"
\markup \line { \hspace #0.14 \fontsize #-0.5 \override #'(line-width . 89.42) \justify-line { "ques," "il" "obtint" "deux" "octaves" "complètes" "de" "la" "plus" "grande" "pureté," "et" "parfaitement" "justes." } }
\noPageBreak
\euterpes-space "0.68"
\markup \line { \hspace #2.24 \fontsize #-0.5 \override #'(line-width . 127.90) \justify-line { "Mais" "la" "troisième" "octave," "dont" "les" "sons" "étaient" "produits" "par" "l'harmonique" "à" "la" "quinte" "de" "la" "seconde" "octave," "était" "fausse" "et" "impure." } }
\noPageBreak
\euterpes-space "0.57"
\markup \line { \hspace #1.64 \fontsize #-0.5 \override #'(line-width . 128.00) \justify-line { "Il" "dut" "chercher" "un" \italic "tempérament" "par" "le" "rétrécissement" "et" "l'éloignement" "de" "certains" "trous;" "se" "servant" "donc" "des" "trous" "dont" "il" } }
\noPageBreak
\euterpes-space "0.81"
\markup \line { \hspace #0.14 \fontsize #-0.5 \override #'(line-width . 130.01) \justify-line { "disposait" "comme" "de" "trous" "auxiliaires," "il" "arriva" "à" "la" "pureté" "et" "à" "la" "justesse" "parfaites" "en" "combinant" "des" "doigtés" "connus" "sous" "le" } }
\noPageBreak
\euterpes-space "0.50"
\markup \line { \hspace #-0.46 \fontsize #-0.5 \override #'(line-width . 107.70) \justify-line { "nom" "de" \concat { \italic "fourches" "," } "dont" "le" "seul" "inconvénient" "est" "de" "présenter" "une" "plus" "grande" "difficulté" "de" "mécanisme." } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #1.64 \fontsize #-0.5 \override #'(line-width . 127.96) \justify-line { "Dans" "les" "Exercices" "qui" "vont" "suivre," "les" "notes" "extrêmes," "dites" "suraiguës" \concat { "(" \bold "Si³" } "et" \concat { \bold "Ut⁴" ")" } "ne" "seront" "pas" "employées," "afin" "de" "ne" } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #-0.46 \fontsize #-0.5 \override #'(line-width . 130.05) \justify-line { "pas" "exiger" "des" "lèvres" "de" "trop" "grands" "efforts." "L'élève" "devra" "se" "souvenir" "de" "ce" "qui" "a" "été" "dit" "au" "paragraphe" \concat { "“" \italic "Son" "”" } "(page" "5" ")" } }
\noPageBreak
\euterpes-space "0.72"
\markup \line { \hspace #0.14 \fontsize #-0.5 \override #'(line-width . 117.67) \justify-line { "relativement" "au" "resserrement" "des" "lèvres" "et" "à" "la" "direction" "du" "souffle" "par" "rapport" "à" "la" "hauteur" "du" "son" "à" "produire." } }
\noPageBreak
\euterpes-space "0.68"
\markup \line { \hspace #2.24 \fontsize #-0.5 \override #'(line-width . 127.90) \justify-line { "Les" "notes" "de" "la" "3ᵉ" "Octave" "fourniront," "dans" "leurs" "successions," "de" "nombreux" "exemples" "de" "mouvements" "contraires" "de" "doigts." } }
\noPageBreak
\euterpes-space "7.80"
\markup \line { \hspace #48.72 \fontsize #-1 \bold \italic \override #'(line-width . 29.65) \justify-line { "EXERCICES" "SUR" "LA" \concat { "3" \raise #0.7 \fontsize #-4 "me" } "OCTAVE" } }
\noPageBreak
\euterpes-space "5.79"
\markup \line { \hspace #2.24 \fontsize #-0.5 \override #'(line-width . 127.91) \justify-line { "Ces" "exercices" "doivent" "être" "répétés" "jusqu'à" "ce" "que" "l'élève" "obtienne" "une" "parfaite" "régularité" "de" "doigts" "et" "une" "excellente" } }
\noPageBreak
\euterpes-space "0.75"
\markup \line { \hspace #0.14 \fontsize #-0.5 \override #'(line-width . 26.93) \justify-line { "émission" "des" "notes" "élevées." } }
\noPageBreak
\euterpes-space "8.76"
\markup \line { \hspace #3.81 \sans \fontsize #-3 \override #'(line-width . 16.26) \justify-line { "EXERCICE" "SUR" "LE" "RÉ³" } }
\noPageBreak
\euterpes-space "2.12"
\markup \line { \hspace #4.28 \bold \override #'(line-width . 1.25) \justify-line { "a" } }
\noPageBreak
\euterpes-space "-3.05"
\markup \line { \hspace #72.61 \bold \override #'(line-width . 1.40) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "55" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.35))
    \euterpes-bars "30.75 54.71 68.59 99.33 123.17"
    c'''4 d''' c''' d''' | \noBreak b'' d''' b'' d''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 \set Timing.timeSignatureFraction = #'(4 . 4) a'' d''' a'' d''' | \noBreak g'' d''' g'' d''' \bar ":|."
  }
  \layout { indent = 15.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.52"
\markup \line { \hspace #-0.55 \bold \override #'(line-width . 0.20) \justify-line { "c" } }
\noPageBreak
\euterpes-space "-2.65"
\markup \line { \hspace #47.63 \bold \override #'(line-width . 1.31) \justify-line { "d" } }
\noPageBreak
\euterpes-space "-3.28"
\markup \line { \hspace #87.24 \bold \override #'(line-width . 1.17) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.52))
    \euterpes-bars "39.63 48.58 78.34 88.83 128.87"
    g''8 a'' b'' c''' d''' c''' b'' c''' d''' c''' b'' a'' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 g''8 d''' c''' d''' b'' d''' a'' d''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 3/2 d''8 d''' b'' g'' d'' g'' b'' d''' d'' d''' d'' d''' \bar ":|."
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.00"
\markup \line { \hspace #-0.50 \bold \override #'(line-width . 0.27) \justify-line { "f" } }
\noPageBreak
\euterpes-space "-2.42"
\markup \line { \hspace #58.37 \bold \override #'(line-width . 1.48) \justify-line { "g" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.14))
    \euterpes-bars "51.27 59.81 92.11 117.08 128.87"
    g''8 b'' a'' c''' b'' d''' c''' d''' b'' d''' a'' d''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 d''4 e''8 f'' g'' a'' b'' c''' | \noBreak d'''4 c'''8 b'' a'' g'' f'' e'' \bar ":|." \noBreak d''1 \bar "|."
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.54"
\markup \line { \hspace #4.51 \sans \fontsize #-3 \override #'(line-width . 16.26) \justify-line { "EXERCICE" "SUR" "LE" "MI³" } }
\noPageBreak
\euterpes-space "2.74"
\markup \line { \hspace #4.51 \bold \override #'(line-width . 1.32) \justify-line { "a" } }
\noPageBreak
\euterpes-space "-2.97"
\markup \line { \hspace #72.30 \bold \override #'(line-width . 1.34) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "56" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.80))
    \euterpes-bars "30.93 54.89 67.84 99.65 123.17"
    d'''4 e''' d''' e''' | \noBreak d''' e''' d''' e''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 \set Timing.timeSignatureFraction = #'(4 . 4) b'' e''' b'' e''' | \noBreak a'' e''' a'' e''' \bar ":|."
  }
  \layout { indent = 15.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.07"
\markup \line { \hspace #0.16 \bold \override #'(line-width . 0.97) \justify-line { "c" } }
\noPageBreak
\euterpes-space "-3.04"
\markup \line { \hspace #48.25 \bold \override #'(line-width . 1.48) \justify-line { "d" } }
\noPageBreak
\euterpes-space "-3.28"
\markup \line { \hspace #87.08 \bold \override #'(line-width . 1.17) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.36))
    \euterpes-bars "39.58 49.93 78.22 88.40 128.87"
    a''8 b'' c''' d''' e''' d''' c''' d''' e''' d''' c''' b'' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 a''8 e''' d''' e''' c''' e''' b'' e''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 3/2 e''8 e''' c''' a'' e'' a'' c''' e''' e'' e''' e'' e''' \bar ":|."
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.47"
\markup \line { \hspace #0.00 \bold \override #'(line-width . 1.13) \justify-line { "f" } }
\noPageBreak
\euterpes-space "-2.65"
\markup \line { \hspace #59.22 \bold \override #'(line-width . 1.10) \justify-line { "g" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.37))
    \euterpes-bars "51.10 59.51 91.94 117.02 128.87"
    a''8 c''' b'' d''' c''' e''' d''' e''' c''' e''' b'' e''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 e''4 f''8 g'' a'' b'' c''' d''' | \noBreak e'''4 d'''8 c''' b'' a'' g'' f'' \bar ":|." \noBreak e''1 \bar "|."
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.02"
\markup \line { \hspace #60.16 \fontsize #-2 \override #'(line-width . 8.33) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 21 =====
\euterpes-space "9.55"
\markup \line { \hspace #122.49 \override #'(line-width . 2.10) \justify-line { "21" } }
\noPageBreak
\euterpes-space "1.06"
\markup \line { \hspace #9.42 \sans \fontsize #-3 \override #'(line-width . 15.95) \justify-line { "EXERCICE" "SUR" "LE" "FA³" } }
\noPageBreak
\euterpes-space "3.13"
\markup \line { \hspace #9.18 \bold \override #'(line-width . 1.32) \justify-line { "a" } }
\noPageBreak
\euterpes-space "-2.27"
\markup \line { \hspace #69.57 \bold \override #'(line-width . 1.40) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "57" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.54))
    \euterpes-bars "28.44 50.49 60.57 90.35 113.36"
    e'''4 f''' e''' f''' | \noBreak d''' f''' d''' f''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 \set Timing.timeSignatureFraction = #'(4 . 4) c''' f''' c''' f''' | \noBreak b'' f''' b'' f''' \bar ":|."
  }
  \layout { indent = 25.40\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.58"
\markup \line { \hspace #1.95 \bold \override #'(line-width . 1.25) \justify-line { "c" } }
\noPageBreak
\euterpes-space "-2.34"
\markup \line { \hspace #47.16 \bold \override #'(line-width . 1.48) \justify-line { "d" } }
\noPageBreak
\euterpes-space "-2.50"
\markup \line { \hspace #82.33 \bold \override #'(line-width . 1.17) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.49))
    \euterpes-bars "39.03 45.39 74.21 80.24 120.31"
    b''8 c''' d''' e''' f''' e''' d''' e''' f''' e''' d''' c''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 b''8 f''' e''' f''' d''' f''' c''' f''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 3/2 f''8 f''' d''' b'' f'' b'' d''' f''' f'' f''' f'' f''' \bar ":|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.67"
\markup \line { \hspace #2.02 \bold \override #'(line-width . 0.93) \justify-line { "f" } }
\noPageBreak
\euterpes-space "-2.42"
\markup \line { \hspace #53.15 \bold \override #'(line-width . 1.40) \justify-line { "g" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.71))
    \euterpes-bars "41.69 52.01 81.36 105.23 120.31"
    b''8 d''' c''' e''' d''' f''' e''' f''' d''' f''' c''' f''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 f''4 g''8 a'' b'' c''' d''' e''' | \noBreak f'''4 e'''8 d''' c''' b'' a'' g'' \bar ":|." \noBreak f''1 \bar "|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.30"
\markup \line { \hspace #8.40 \sans \fontsize #-3 \override #'(line-width . 16.65) \justify-line { "EXERCICE" "SUR" "LE" "SOL³" } }
\noPageBreak
\euterpes-space "3.83"
\markup \line { \hspace #8.56 \bold \override #'(line-width . 1.17) \justify-line { "a" } }
\noPageBreak
\euterpes-space "-2.58"
\markup \line { \hspace #69.03 \bold \override #'(line-width . 1.48) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "58" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.38))
    \euterpes-bars "28.07 50.48 60.72 90.22 113.36"
    f'''4 g''' f''' g''' | \noBreak e''' g''' e''' g''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 \set Timing.timeSignatureFraction = #'(4 . 4) d''' g''' d''' g''' | \noBreak c''' g''' c''' g''' \bar ":|."
  }
  \layout { indent = 25.40\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.41"
\markup \line { \hspace #1.48 \bold \override #'(line-width . 1.17) \justify-line { "c" } }
\noPageBreak
\euterpes-space "-2.27"
\markup \line { \hspace #46.46 \bold \override #'(line-width . 1.40) \justify-line { "d" } }
\noPageBreak
\euterpes-space "-3.12"
\markup \line { \hspace #82.18 \bold \override #'(line-width . 1.25) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.36))
    \euterpes-bars "39.08 44.41 74.20 80.66 120.31"
    c'''8 d''' e''' f''' g''' f''' e''' f''' g''' f''' e''' d''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 c'''8 g''' f''' g''' e''' g''' d''' g''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 3/2 g''8 g''' e''' c''' g'' c''' e''' g''' g'' g''' g'' g''' \bar ":|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "7.42"
\markup \line { \hspace #1.56 \bold \override #'(line-width . 0.93) \justify-line { "f" } }
\noPageBreak
\euterpes-space "-2.73"
\markup \line { \hspace #52.61 \bold \override #'(line-width . 1.48) \justify-line { "g" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.38))
    \euterpes-bars "41.34 52.00 81.47 105.37 120.31"
    c'''8 e''' d''' f''' e''' g''' f''' g''' e''' g''' d''' g''' \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 g''4 a''8 b'' c''' d''' e''' f''' | \noBreak g'''4 f'''8 e''' d''' c''' b'' a'' \bar ":|." \noBreak g''1 \bar "|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.75"
\markup \line { \hspace #8.25 \sans \fontsize #-3 \override #'(line-width . 15.88) \justify-line { "EXERCICE" "SUR" "LE" "LA³" } }
\noPageBreak
\euterpes-space "2.82"
\markup \line { \hspace #8.02 \bold \override #'(line-width . 1.32) \justify-line { "a" } }
\noPageBreak
\euterpes-space "-2.57"
\markup \line { \hspace #68.87 \bold \override #'(line-width . 1.48) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "59" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.11))
    \euterpes-bars "28.43 50.83 61.22 90.63 113.36"
     \ottava #1 \set Staff.ottavation = "8" g'''4 a''' g''' a''' | \noBreak f''' a''' f''' a''' \ottava #0  \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4 \set Timing.timeSignatureFraction = #'(4 . 4) \ottava #1 \set Staff.ottavation = "8" e''' a''' e''' a''' | \noBreak d''' a''' d''' a''' \ottava #0  \bar ":|."
  }
  \layout { indent = 25.40\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.34"
\markup \line { \hspace #1.09 \bold \override #'(line-width . 1.09) \justify-line { "c" } }
\noPageBreak
\euterpes-space "-2.42"
\markup \line { \hspace #45.84 \bold \override #'(line-width . 1.48) \justify-line { "d" } }
\noPageBreak
\euterpes-space "-2.89"
\markup \line { \hspace #81.63 \bold \override #'(line-width . 1.25) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.47))
    \euterpes-bars "38.98 45.76 74.59 80.49 120.31"
     \ottava #1 \set Staff.ottavation = "8" d'''8 e''' f''' g''' a''' g''' f''' g''' a''' g''' f''' e''' \ottava #0  \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4  \ottava #1 \set Staff.ottavation = "8" d'''8 a''' g''' a''' f''' a''' e''' a''' \ottava #0  \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 3/4 \partial 1.  \ottava #1 \set Staff.ottavation = "8" a''8[ a''' f''' d'''] a''[ d''' f''' a'''] a''[ a''' a'' a'''] \ottava #0  \bar ":|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.57"
\markup \line { \hspace #1.25 \bold \override #'(line-width . 0.93) \justify-line { "f" } }
\noPageBreak
\euterpes-space "-2.42"
\markup \line { \hspace #52.14 \bold \override #'(line-width . 1.40) \justify-line { "g" } }
\noPageBreak
\score {
  \new Staff {
  \time 3/2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.37))
    \euterpes-bars "41.41 52.33 81.46 105.32 120.31"
     \ottava #1 \set Staff.ottavation = "8" d'''8 f''' e''' g''' f''' a''' g''' a''' f''' a''' e''' a''' \ottava #0  \bar ":|." \noBreak \cadenzaOn \stopStaff s4 \bar "" \noBreak \startStaff \cadenzaOff \set Staff.forceClef = ##t \clef treble \time 4/4  \ottava #1 \set Staff.ottavation = "8" a''4 b''8 c''' d''' e''' f''' g''' | \noBreak a'''4 g'''8 f''' e''' d''' c''' b'' \bar ":|." \noBreak a''1 \ottava #0  \bar "|."
  }
  \layout { indent = 9.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.82"
\markup \line { \hspace #40.62 \fontsize #-1 \bold \italic \override #'(line-width . 42.41) \justify-line { "EXERCICES" "MÉLODIQUES" "SUR" "LA" \concat { "3" \raise #0.7 \fontsize #-4 "me" } "OCTAVE" } }
\noPageBreak
\euterpes-space "4.30"
\markup \line { \hspace #13.07 \sans \fontsize #-4 \bold \override #'(line-width . 6.15) \justify-line { "TIERCES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "60" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.65))
    \euterpes-bars "21.76 35.80 46.61 60.49 74.44 84.93 99.21 113.36"
    c''4( e'' d'' f'' | e'' g'' f'' a'') | g''2( c'''2) | b''4( d''' c''' b'') | a''( c''' b'' a'') | g''2( e'') | f''4( e'' d'' c'' | b' c'' d'' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.59))
    \euterpes-bars "14.65 28.66 42.99 53.49 67.98 82.23 92.82 107.15 122.50"
    f''2( a'') | g''4( a'' f'' g'' | e'' f'' d'' e'') | c''2( g') | a'4^( c'' b' d'') | c''( e'' g'' c''') | b''2( a'') | d'''4( e''' f''' d''') | e'''( c''' g'' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 166.84))
    \euterpes-bars "17.55 31.92 45.80 59.34 73.39 87.51 98.11 112.49 122.50"
    f''4( g'' a'' b'') | c'''( g'' e'' c'') | a'^( c'' f'' e'') | d''( e'' f'' a'') | g''( e'' c'' g') | a'^( b' c'' f'' | e''2 d'') | c''4( e'' g'' c''') | c''1 \bar "|."
  }
  \layout { indent = 25.40\mm short-indent = 4.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-2.11"
\markup \line { \hspace #59.84 \fontsize #-2 \override #'(line-width . 6.77) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 22 =====
\euterpes-space "10.96"
\markup \line { \hspace #4.20 \override #'(line-width . 2.33) \justify-line { "22" } }
\noPageBreak
\euterpes-space "1.82"
\markup \line { \hspace #14.55 \sans \fontsize #-4 \bold \override #'(line-width . 7.70) \justify-line { "QUARTES" "–" } }
\noPageBreak
\euterpes-space "-2.74"
\markup \line { \hspace #23.51 \fontsize #1 \override #'(line-width . 11.32) \justify-line { "Assez" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "61" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.47))
    \euterpes-bars "26.67 45.84 61.81 81.31 96.47 111.79"
    c''8^( f'' e'') d''^( g'' f'') | e''^( a'' g'') f''^( b'' a'') | g''4^( c'''8 g''4 e''8) | f''^( d'' f'') e''^( c'' e'') | d''4^( g''8) g'4. | a'4^( d''8) c''4^( b'8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.10))
    \euterpes-bars "21.73 39.23 60.28 81.25 104.24 120.77"
    c''4^( f''8) e''4^( d''8) | e''4^( a''8) g''4^( f''8) | e''8 c'''^( b'' a'') d'''^( c''' | b'') c'''^( f''') e'''^( d''' c''') | g'''8 g''^( a''16 b'') c'''8^( g'' e'') | c''4. r4 r8 \bar "|."
  }
  \layout { indent = 28.04\mm short-indent = 7.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.29"
\markup \line { \hspace #14.71 \sans \fontsize #-4 \bold \override #'(line-width . 5.91) \justify-line { "QUINTES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "62" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.33))
    \euterpes-bars "23.65 36.70 53.13 66.10 80.53 95.26 111.79"
    g''4^( a'' b''8 c''') | d'''2^( g''4) | c'''4^( d''' e'''8 f''') | g'''2^( c'''4) | f'''4^( e''' a'') | e'''4^( d''' g'') | d'''4^( c''' e''8 f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.17))
    \euterpes-bars "16.79 31.56 46.41 61.27 76.12 90.89 105.66 120.77"
    d''2^( g'4) | c''4^( d'' e'') | a'4^( d'' e'') | d''4^( e'' f'') | b'4^( e'' f'') | e''4^( a'' g'') | d'''4^( c''' f''') | e'''4^( d''' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.10))
    \euterpes-bars "15.74 29.28 42.44 55.99 67.53 81.23 94.95 108.83 120.77"
    d'''2^( c'''4) | f''4^( b'' e'') | a''4^( d'' g'') | c''4^( f'' b') | d''2^( c''4) | \stemUp f'4_( b' e') \stemNeutral | a'4_( d' g') | c'4_( g') g'4-- | c''2.-- \bar "|."
  }
  \layout { indent = 28.04\mm short-indent = 7.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.13"
\markup \line { \hspace #14.71 \sans \fontsize #-4 \bold \override #'(line-width . 4.90) \justify-line { "SIXTES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "63" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.50))
    \euterpes-bars "23.21 35.55 51.69 64.02 79.92 95.80 111.79"
    c''4^( a'' g'' e'') | d''2^( c'') | a''4^( c''' b'' a'' | g''2 e'') | f''4^( d''' e'' c''') | d''4^( b'' c'' a'') | g''4^( b'' d''' g''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.32))
    \euterpes-bars "17.30 34.32 52.94 69.72 90.28 106.89 120.77"
    g''2^( g') | e''4^( c'' f'' d'') | g''4^( e''' d''' c'''8 b'') | a''4^( f''' g'' e''') | f''8^( g'' a'' b'') c'''4^( e'') | d''4^( a'') g''^( b') | d''2^( c'') \bar "|."
  }
  \layout { indent = 28.04\mm short-indent = 7.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.77"
\markup \line { \hspace #14.94 \sans \fontsize #-4 \bold \override #'(line-width . 7.86) \justify-line { "SEPTIÈMES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "64" } {
  \time 9/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.29))
    \euterpes-bars "28.66 48.37 70.27 90.14 111.79"
    c''4.^( c'''4. b''4 a''8) | b'4.^( a''4. g''4.) | a''4.^( f'''4. e'''4 d'''8) | e''4.^( d'''4. c'''4.) | b''4^( g'''8) a''4.^( f'''4.) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.60))
    \euterpes-bars "21.04 41.96 62.95 82.01 101.14 120.77"
    g''4^( e'''8) f''4.^( d'''4.) | e''4^( c'''8) d''4^( b''8) c''4^( a''8) | b'8^( d'' g'') \stemUp g'4._( a'4 b'8) \stemNeutral | c''4^( c'''8) b''4.~^\( b''4 a''8\) | b'4^( b''8) a''4.~^\( a''4 g''8\) | a'4^( a''8) g''4.~^\( g''4 f''8\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.15))
    \euterpes-bars "23.88 48.85 74.22 90.14 106.06 120.77"
    g'4^( g''8) f''4.~^\( f''4 e''8\) | d''8^( f'' a'') b'4^( g''8) a'^( c'' f'') | g'4^( e''8) f'8_( a' d'') e'_( g' c'') | \stemUp d'4._( f'4. b'4.) \stemNeutral | c'4._( e'4. g'4.) | d''2.^( c''4.) \bar "|."
  }
  \layout { indent = 28.04\mm short-indent = 7.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.49"
\markup \line { \hspace #15.10 \sans \fontsize #-4 \bold \override #'(line-width . 6.07) \justify-line { "OCTAVES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "65" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.97))
    \euterpes-bars "23.92 42.35 60.78 81.15 96.27 111.79"
    c'''4 c''8-. c'''-. b''4^( a'') | g''8-. b''-. d'''-. g'''-. f'''4^( e''') | f'''4 f''8-. f'''-. e'''4 e''8-. e'''-. | d'''-. c'''-. b''-. a''-. g''4^( g'8) r | a'4^( a'') b'^( b'') | c''4^( c''') d''^( d''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.24))
    \euterpes-bars "22.66 40.21 61.08 77.74 100.06 120.77"
    e'''4^( f'''8 e''') d'''4^( e'''8 d''') | c'''4^( d'''8 c''') b''4^( a'') | a'8^( a'') g''-. f''-. e''4^( d'') | e'8_( e'') d''-. c''-. \stemUp b'4_( a') \stemNeutral | g'8^( g'') a'^( a'') b'^( b'') c''^( c''') | d''^( f'') e''-. d''-. g''4^( g'''8-.) f'''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.10))
    \euterpes-bars "19.34 38.03 60.84 79.68 93.43 107.98 120.77"
    e'''4^( e'') d'''^( d'') | c'''8^( g'') e''-. c''-. a''4^( a') | \stemDown b'8^( g') c''^( a') \stemNeutral d''^( f'') e''-. c''-. | g''^( g''') e'''-. c'''-. g''^( e'') c''-. g'-. | a'4^( a'') b'2 | c''4^( c''') g''-. e''-. | c''2-- c'2-- \bar "|."
  }
  \layout { indent = 28.04\mm short-indent = 7.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.43"
\markup \line { \hspace #60.00 \fontsize #-2 \override #'(line-width . 7.78) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 23 =====
\euterpes-space "9.24"
\markup \line { \hspace #123.81 \override #'(line-width . 2.41) \justify-line { "23" } }
\noPageBreak
\euterpes-space "1.67"
\markup \line { \hspace #16.81 \sans \fontsize #-4 \bold \override #'(line-width . 14.71) \justify-line { "DEGRÉS" "CONJOINTS" } }
\noPageBreak
\euterpes-space "-0.08"
\markup \line { \hspace #19.14 \fontsize #1 \override #'(line-width . 11.67) \justify-line { "Lentement" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "66" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.98))
    \euterpes-bars "33.21 59.52 86.01 112.26"
    g''8^( a'' b'' c''') d'''^( e''' f''' g''') | f'''^( e''' d''' c''') b''^( a'' g'' f'') | e''^( f'' g'' a'') b''^( c''' d''' e''') | d'''^( c''' b'' a'') g''^( f'' e'' d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.22))
    \euterpes-bars "32.92 62.48 91.79 121.28"
    c''8^( d'' e'' f'') g''^( a'' b'' c''') | b''^( a'' g'' f'') e''^( d'' c'' b') | a'^( b' c'' d'') e''^( f'' g'' a'') | g''^( f'' e'' d'') c''_( b' a' g') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.74))
    \euterpes-bars "27.94 51.56 75.74 92.58 109.58 121.28"
    f'8_( g' a' b') c''^( d'' e'' f'') | e''^( d'' c'' b') a'_( g' f' e') | d'_( e' f' g') a'^( b' c'' d'') | c''4-- e''-- g''-- c'''-- | e'''-- c'''-- g''-- e''-- | c''1-- \bar "|."
  }
  \layout { indent = 31.75\mm short-indent = 11.38\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.76"
\markup \line { \hspace #17.28 \sans \fontsize #-4 \bold \override #'(line-width . 14.78) \justify-line { "INTERVALLES" "DIVERS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "67" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.07))
    \euterpes-bars "24.52 42.04 59.55 76.90 94.58 112.26"
    c'''8^(_\markup \sans \bold \fontsize #-4 "TIERCES" e''' d''' e''' c''' d''') | b''^( c''' a'' b'' g'' a'') | f''^( g'' e'' f'' d'' e'') | c''^( d'' b' c'' a' b') | g'^( b' a' c'' b' d'') | c''^( e'' d'' f'' e'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.28))
    \euterpes-bars "15.81 31.56 47.22 63.05 78.88 91.31 105.12 121.28"
    f''8^( a'') g''4-- r | c'''8^(_\markup \sans \bold \fontsize #-4 "QUARTES" a'' d''' b'' e''' c''' | f''' e''' d''' c''' b'' a'' | g'') c'''^( f'' b'' e'' a'') | d''^( g'' c'' f'' b' e'') | a'^( d'') c''4-- b'-- | c'' r8 c''^( b' a') | g'^(_\markup \sans \bold \fontsize #-4 "QUINTES" d'' a' e'' b' f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.49))
    \euterpes-bars "18.98 36.28 53.51 69.11 86.41 103.39 121.28"
    e''8^( c'') g''4^( f''8 e'') | d''^( a'' e'' b'' f'' c''' | g'' d''' a'' e''' b'' g'') | c'''4-- b''8^( a'' g'' f'') | e''^(_\markup \sans \bold \fontsize #-4 "SIXTES" c''' d'' b'' c'' a'') | b'^( g'' a' f'' g' e'') | f'_( d'' e' c'' d' b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.39))
    \euterpes-bars "19.34 36.82 54.63 70.33 86.20 103.60 121.28"
    c''4^( b'8 d'' c'' b') | a'^(_\markup \sans \bold \fontsize #-4 "SEPTIEMES" g'') b'^( a'') c''^( b'') | d''^( c''') e''^( d''') f''^( e''') | g''^( f''') a''^( g''') b''4 | a''8^( b'' g''4 f''8 g'') | e''^(_\markup \sans \bold \fontsize #-4 "OCTAVES" e''') d''^( d''') c''^( c''') | b'^( b'') a'^( a'') g'^( g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.86))
    \euterpes-bars "19.85 36.46 52.59 69.20 83.39 96.77 111.59 121.28"
    f'8_( f'') e'_( e'') d'_( d'') | c'_( e' g' b' a' b') | c''^( e'' g'' b'' a'' b'') | c'''^( e''' g'' c''' e'' g'') | c''_( e'' g' c'' e' g') | c'4. e'8-. g'-. c''-. | e''-. g''-. c'''4-- e'''-- | c''2.-- \bar "|."
  }
  \layout { indent = 31.75\mm short-indent = 11.38\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.50"
\markup \line { \hspace #58.24 \fontsize #2 \override #'(line-width . 14.89) \justify-line { "PETIT" "DUO" } }
\noPageBreak
\euterpes-space "2.22"
\markup \line { \hspace #19.22 \fontsize #1 \override #'(line-width . 11.91) \justify-line { "Allegretto" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.42) (alignment-distances . (8.38)))
    \euterpes-bars "16.88 31.15 41.70 55.89 67.82 82.01 96.28 111.01"
    c''4-- e''-- g''-- | c'''8^( d''' b'' c''') d'''4-- | f'''-- d'''-- g'''-- | e'''8^( f''' e''' d''') c'''4 | a'' b'' c'''8 g'' | f'' g'' f'' g'' a''4 | e''8 f'' g''4 f''8 e'' | d'' e'' d'' b' g'4 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.42) (alignment-distances . (10.42)))
    \euterpes-bars "14.20 29.36 41.44 56.76 71.77 83.85 98.11 109.79 121.28"
    c''4 e'' g'' | c'''8 d''' b'' c''' d''' e''' | f'''4. e'''8 d'''4 | e'''8 f''' e''' d''' c''' b'' | c''' b'' a'' g'' f'' e'' | f''4 d'' g'' | c'''8 e''' c''' g'' e'' c'' | g' g'' e'' c'' g' e' | c'2.\fermata \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 3/4
    r4 r e' | g'4.^( a'8 b' g' | a'2 b'4 | c''2 d''8 e'' | f''2) e''4~ | e''^( d'' c''8 b' | c''4) a'8^\( b' c''4~ | c'' b'8\) d'_( g' f' |
    e'2) e''4-- | g''4.^( a''8 b'' bes'') | a''4^( g'' f'' | e'') e'8_( fis' gis'4) | a' b' c'' | a'4. c''8 b'4 | c'' r8 e''-- c''-- g'-- | e'4-- c'8-- e'-- g'-- c''-- | e''2.\fermata \bar "|."
  }
  >>
  \layout { indent = 34.57\mm short-indent = 11.38\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.44"
\markup \line { \hspace #61.01 \fontsize #-2 \override #'(line-width . 7.70) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 24 =====
\euterpes-space "3.77"
\markup \line { \hspace #0.97 \override #'(line-width . 2.26) \justify-line { "24" } }
\noPageBreak
\euterpes-space "-3.05"
\markup \line { \hspace #41.71 \fontsize #4.2 \bold \override #'(line-width . 42.88) \justify-line { "DU" "DIÈZE" "ET" "DU" "BÉMOL" } }
\noPageBreak
\euterpes-space "3.41"
\markup \line { \hspace #38.75 \fontsize #-2 \override #'(line-width . 49.57) \justify-line { \bold \italic "EXERCICES SUR" \concat { "UT♯¹-RE" \raise #0.35 "♭" "¹," } \concat { "UT♯²-RE" \raise #0.35 "♭" "²," } \concat { "UT♯³-RE" \raise #0.35 "♭" "³" } } }
\noPageBreak
\euterpes-space "2.35"
\markup \line { \hspace #1.84 \override #'(line-width . 128.18) \justify-line { "Comme" "on" "le" "voit" "par" "la" "tablature," "ces" "deux" "notes" "ont" "le" "même" "doigté." "De" "tous" "les" "sons" "de" "la" "gamme" "chromatique" "ce" "sont" "ceux" } }
\noPageBreak
\euterpes-space "0.78"
\markup \line { \hspace #0.04 \override #'(line-width . 105.86) \justify-line { "qui" "comptent" "le" "moins" "de" "doigts" "employés;" "seul," "le" "petit" "doigt" "de" "la" "main" "droite" "agit" "sur" "la" "clé" "de" "Ré♯." } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #1.24 \override #'(line-width . 68.02) \justify-line { "L'élève" "relira" "attentivement" "le" "paragraphe" \concat { "“" \italic "Notions" } \concat { \italic "préliminaires" "”." } } }
\noPageBreak
\euterpes-space "5.00"
\markup \line { \hspace #1.79 \bold \override #'(line-width . 1.09) \justify-line { "a" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "68" \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.70))
    \euterpes-bars "24.96 45.58 65.88 103.81 125.12"
    \time 4/1 \repeat volta 2 { b'1 cis'' b' cis'' } \noBreak \time 4/1 \repeat volta 2 { d''1 cis'' d'' cis'' } \noBreak \time 4/1 \repeat volta 2 { b'1 cis'' d'' cis'' } \noBreak \time 8/1 \repeat volta 2 { a'1 cis'' b' d'' cis'' d'' cis'' b' } \noBreak \time 4/1 \repeat volta 2 { a'1 cis'' d'' b' }
  }
  \layout { indent = 9.52\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.30 \bold \override #'(line-width . 1.17) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.92))
    \euterpes-bars "27.54 49.91 82.22 105.01 128.09"
    \time 4/1 \repeat volta 2 { b''1 cis''' b'' cis''' } \noBreak \time 4/1 \repeat volta 2 { b''1 cis''' a'' cis''' } \noBreak \time 6/1 \repeat volta 2 { cis'''1 b'' a'' e'' cis''' a'' } \noBreak \time 4/1 \repeat volta 2 { cis''1 cis''' a'' e'' } \noBreak \time 4/1 \repeat volta 2 { a''1 cis''' e'' cis''' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.30 \bold \override #'(line-width . 1.17) \justify-line { "c" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.58))
    \euterpes-bars "35.85 66.23 97.01 128.09"
    \time 4/1 \repeat volta 2 { d'''1 cis''' d''' cis''' } \noBreak \time 4/1 \repeat volta 2 { b''1 cis''' d''' cis''' } \noBreak \time 4/1 \repeat volta 2 { a''1 cis''' e''' cis''' } \noBreak \time 4/1 \repeat volta 2 { cis'''1 d''' cis''' e''' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.30 \bold \override #'(line-width . 1.17) \justify-line { "d" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.25))
    \euterpes-bars "27.94 50.96 93.78 128.09"
    \time 4/1 \repeat volta 2 { d'1 cis' d' cis' } \noBreak \time 4/1 \repeat volta 2 { e'1 d' cis' d' } \noBreak \time 8/1 \repeat volta 2 { cis'1 d' cis' d' e' d' e' d' } \noBreak \time 6/1 \repeat volta 2 { cis'1 d' e' f' e' d' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.23"
\markup \line { \hspace #38.91 \fontsize #-2 \override #'(line-width . 50.04) \justify-line { \bold \italic "EXERCICES SUR" \concat { "RE♯¹-MI" \raise #0.35 "♭" "¹," } \concat { "RE♯²-MI" \raise #0.35 "♭" "²," } \concat { "RE♯³-MI" \raise #0.35 "♭" "³" } } }
\noPageBreak
\euterpes-space "2.66"
\markup \line { \hspace #1.84 \override #'(line-width . 128.19) \justify-line { "Ces" "trois" "notes" "ont" "des" "doigtés" "différents." "En" "consultant" "la" "tablature," "on" "verra" "que" "les" "deux" "premières" "ne" "diffèrent" "que" "par" "l'emploi" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #0.04 \override #'(line-width . 129.99) \justify-line { "de" "l'index" "de" "la" "main" "gauche." "Pour" "la" "troisième" "octave," "tous" "les" "doigts" "sont" "requis," "même" "le" "petit" "doigt" "de" "la" "main" "gauche," "affecté" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #0.04 \override #'(line-width . 58.68) \justify-line { "à" "la" "clé" "de" "Sol♯," "et" "qui," "jusqu'ici," "n'avait" "pas" "été" "employé." } }
\noPageBreak
\euterpes-space "3.36"
\markup \line { \hspace #1.40 \bold \override #'(line-width . 1.17) \justify-line { "a" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "69" \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.53))
    \euterpes-bars "19.57 34.55 49.53 64.50 79.32 94.38 109.44 125.12"
    \time 4/1 \repeat volta 2 { d'1 ees' d' ees' } \noBreak \time 4/1 \repeat volta 2 { f'1 ees' f' ees' } \noBreak \time 4/1 \repeat volta 2 { d'1 ees' f' ees' } \noBreak \time 4/1 \repeat volta 2 { d'1 f' ees' f' } \noBreak \time 4/1 \repeat volta 2 { d'1 f' ees' g' } \noBreak \time 4/1 \repeat volta 2 { dis'1 e' dis' e' } \noBreak \time 4/1 \repeat volta 2 { dis'1 e' g' e' } \noBreak \time 4/1 \repeat volta 2 { dis'1 e' d' g' }
  }
  \layout { indent = 9.52\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.55 \bold \override #'(line-width . 1.17) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.41))
    \euterpes-bars "22.82 40.18 57.70 75.22 92.66 110.35 128.09"
    \time 4/1 \repeat volta 2 { dis''1 e'' dis'' e'' } \noBreak \time 4/1 \repeat volta 2 { dis''1 cis'' dis'' cis'' } \noBreak \time 4/1 \repeat volta 2 { cis''1 dis'' eis'' dis'' } \noBreak \time 4/1 \repeat volta 2 { dis''1 b' e'' cis'' } \noBreak \time 4/1 \repeat volta 2 { d''1 ees'' d'' ees'' } \noBreak \time 4/1 \repeat volta 2 { ees''1 f'' ees'' f'' } \noBreak \time 4/1 \repeat volta 2 { c''1 ees'' d'' ees'' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.55 \bold \override #'(line-width . 1.17) \justify-line { "c" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.99))
    \euterpes-bars "30.73 46.64 62.95 79.10 95.08 111.15 128.09"
    \time 8/1 \repeat volta 2 { c''1 d'' ees'' f'' g'' f'' ees'' d'' } \noBreak \time 4/1 \repeat volta 2 { c''1 ees'' g'' ees'' } \noBreak \time 4/1 \repeat volta 2 { ees''1 g'' d'' g'' } \noBreak \time 4/1 \repeat volta 2 { d''1 f'' ees'' f'' } \noBreak \time 4/1 \repeat volta 2 { d''1 f'' ees'' g'' } \noBreak \time 4/1 \repeat volta 2 { dis''1 e'' d'' g'' } \noBreak \time 4/1 \repeat volta 2 { ees'1 ees'' d'' ees'' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.55 \bold \override #'(line-width . 1.17) \justify-line { "d" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.06))
    \euterpes-bars "19.90 33.70 46.40 60.20 74.00 87.80 101.60 115.40 128.09"
    \time 6/1 \repeat volta 2 { c'''1 d''' ees''' f''' ees''' d''' } \noBreak \time 4/1 \repeat volta 2 { ees'''1 d''' ees''' ees'' } \noBreak \time 4/1 \repeat volta 2 { dis'''1 e''' dis''' e''' } \noBreak \time 4/1 \repeat volta 2 { dis'''1 cis''' dis''' cis''' } \noBreak \time 4/1 \repeat volta 2 { cis'''1 dis''' e''' dis''' } \noBreak \time 4/1 \repeat volta 2 { dis'''1 e''' d''' g''' } \noBreak \time 4/1 \repeat volta 2 { dis'''1 b'' e''' cis''' } \noBreak \time 4/1 \repeat volta 2 { c'''!1 ees''' g''' ees''' } \noBreak \time 4/1 \repeat volta 2 { ees'''1 g''' d''' g''' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.27"
\markup \line { \hspace #1.24 \override #'(line-width . 128.46) \justify-line { "Lorsque" "l'élève" "sera" "parvenu" "à" "enchaîner" "correctement" "les" "fragments" "des" "exercices" \bold "68" "et" \bold "69" "il" "pourra" "en" "accélérer" "progres-" } }
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #0.04 \override #'(line-width . 49.49) \justify-line { "sivement" "le" "mouvement," "jusqu'à" "les" "jouer" "en" "noires." } }
\noPageBreak
\euterpes-space "3.91"
\markup \line { \hspace #48.17 \fontsize #-2 \override #'(line-width . 30.27) \justify-line { \bold \italic "EXERCICES SUR" "FA♯," "SOL♯," "LA♯" } }
\noPageBreak
\euterpes-space "5.71"
\markup \line { \hspace #1.40 \bold \override #'(line-width . 1.17) \justify-line { "a" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "70" \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.38))
    \euterpes-bars "24.40 44.13 64.10 83.59 103.57 125.12"
    \time 4/4 \repeat volta 2 { fis'4 g' fis' g' } \noBreak \time 4/4 \repeat volta 2 { g'4 fis' g' fis' } \noBreak \time 4/4 \repeat volta 2 { fis'4 g' a' g' } \noBreak \time 4/4 \repeat volta 2 { fis'4 a' g' a' } \noBreak \time 4/4 \repeat volta 2 { fis'4 a' g' b' } \noBreak \time 4/4 \repeat volta 2 { fis'4 g' b' g' }
  }
  \layout { indent = 9.52\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.60 \bold \override #'(line-width . 1.17) \justify-line { "b" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.92))
    \euterpes-bars "22.84 43.29 64.56 85.65 106.43 128.09"
    \time 4/4 \repeat volta 2 { fis'4 g' f' a' } \noBreak \time 4/4 \repeat volta 2 { fis'4 gis' fis' gis' } \noBreak \time 4/4 \repeat volta 2 { gis'4 fis' gis' fis' } \noBreak \time 4/4 \repeat volta 2 { fis'4 gis' ais' gis' } \noBreak \time 4/4 \repeat volta 2 { fis'4 ais' gis' ais' } \noBreak \time 4/4 \repeat volta 2 { fis'4 ais' gis' b' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.60 \bold \override #'(line-width . 1.17) \justify-line { "c" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.69))
    \euterpes-bars "25.51 45.80 65.85 86.30 106.34 128.09"
    \time 4/4 \repeat volta 2 { fis''4 g'' fis'' g'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 e'' fis'' e'' } \noBreak \time 4/4 \repeat volta 2 { e''4 fis'' gis'' fis'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 dis'' gis'' e'' } \noBreak \time 4/4 \repeat volta 2 { e''4 fis'' gis'' a'' } \noBreak \time 4/4 \repeat volta 2 { b''4 a'' gis'' fis'' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.60 \bold \override #'(line-width . 1.17) \justify-line { "d" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.58))
    \euterpes-bars "22.44 43.13 64.32 84.68 105.46 128.09"
    \time 4/4 \repeat volta 2 { e''4 gis'' b'' gis'' } \noBreak \time 4/4 \repeat volta 2 { gis''4 b'' fis'' b'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 a'' gis'' a'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 ais'' gis'' ais'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 a''! gis'' b'' } \noBreak \time 4/4 \repeat volta 2 { fis''4 g''! f'' a'' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #-0.60 \bold \override #'(line-width . 1.17) \justify-line { "e" } }
\noPageBreak
\score {
  \new Staff \with { \remove "Time_signature_engraver" } {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 169.88))
    \euterpes-bars "20.90 36.26 51.86 66.74 81.54 96.56 112.33 128.09"
    \time 4/4 \repeat volta 2 { fis''4 fis''' e''' fis''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 g''' fis''' g''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 e''' fis''' gis''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 a''' gis''' a''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 a''' g'''! a''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 g''' f''' a''' } \noBreak \time 4/4 \repeat volta 2 { fis'''4 dis''' gis''' e''' } \noBreak \time 4/4 \repeat volta 2 { e'''4 fis''' gis''' a''' }
  }
  \layout { indent = 2.82\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-4.11"
\markup \line { \hspace #59.84 \fontsize #-2 \override #'(line-width . 7.63) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 25 =====
\euterpes-space "9.00"
\markup \line { \hspace #125.21 \override #'(line-width . 2.49) \justify-line { "25" } }
\noPageBreak
\euterpes-space "-0.46"
\markup \line { \hspace #35.18 \sans \fontsize #2.6 \bold \override #'(line-width . 62.33) \justify-line { "ÉTUDE" "DES" "TONALITÉS" "LES" "PLUS" "FACILES" } }
\noPageBreak
\euterpes-space "13.45"
\markup \line { \hspace #58.52 \fontsize #-2 \bold \italic \override #'(line-width . 17.59) \justify-line { "TON" "D'UT" "MAJEUR" } }
\noPageBreak
\euterpes-space "9.59"
\markup \line { \hspace #17.43 \sans \fontsize #-4 \bold \override #'(line-width . 15.64) \justify-line { "GAMMES" "ET" "ARPÈGES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "71" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.92))
    \euterpes-bars "21.19 35.16 49.05 62.61 76.18 89.82 103.63 113.62"
    c'4 d' e' f' | \noBreak g' a' b' c'' | \noBreak d'' e'' f'' g'' | \noBreak a'' b'' c''' b'' | \noBreak a'' g'' f'' e'' | \noBreak d'' c'' b' a' | \noBreak g' f' e' d' | \noBreak c'1 \bar "|."
  }
  \layout { indent = 31.22\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "72" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.85))
    \euterpes-bars "30.88 54.46 78.28 101.93 113.62"
    c'4( d'8 e' f' g' a' b') | \noBreak c''4( d''8 e'' f'' g'' a'' b'') | \noBreak c'''4( b''8 a'' g'' f'' e'' d'') | \noBreak c''4( b'8 a' g' f' e' d') | \noBreak c'1 \bar "|."
  }
  \layout { indent = 31.22\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "73" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.63))
    \euterpes-bars "29.42 51.31 73.43 95.47 113.62"
    c'4 e' g' | \noBreak c'' e'' g'' | \noBreak c''' g'' e'' | \noBreak c'' g' e' | \noBreak c'2. \bar "|."
  }
  \layout { indent = 31.22\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "74" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.88))
    \euterpes-bars "37.18 67.05 97.25 113.62"
    c'8( e' g' c'') e''( c'' g' e') | g'( c'' e'' g'') c'''( g'' e'' c'') | g'( c'' e'' g'') e''( c'' g' e') | c'1 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.64))
    \euterpes-bars "37.63 70.66 103.76 122.41"
    c'''8( g'' e'' c'' g' c'' e'' g'') | e''( c'' g' e' c' g' e' c'') | g'( e'' c'' g'' e'' c''') g''-. e''-. | c''1 \bar "|."
  }
  \layout { indent = 31.22\mm short-indent = 10.05\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "75" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.49))
    \euterpes-bars "30.31 53.65 76.90 100.24 113.62"
    c''8( e'') g''-. c'''-. e'''( c''') g''-. e''-. | \noBreak g''( c''') e'''-. g'''-. e'''( c''') g''-. e''-. | \noBreak c''( e'') g''-. c'''-. g''( e'') c''-. g'-. | \noBreak e'( g') c''-. e''-. c''( g') e'-. g'-. | \noBreak c'1 \bar "|."
  }
  \layout { indent = 31.22\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "76" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.38))
    \euterpes-bars "32.09 57.20 84.74 113.62"
    c'4 d'8 e' f' g' a' b' | c''4 d''8 e'' f'' g'' a'' b'' | c''' d''' e''' f''' g''' f''' e''' d''' | c''' b'' a'' g'' f'' e'' d'' c'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.75))
    \euterpes-bars "38.09 70.88 104.00 121.79"
    b'8 a' g' f' e' f' d' g' | c' e' g' c'' e'' g'' c''' e''' | g''' e''' c''' g'' e'' c'' g' e' | c'1 \bar "|."
  }
  \layout { indent = 31.22\mm short-indent = 10.05\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.50"
\markup \line { \hspace #18.68 \fontsize #1 \override #'(line-width . 20.47) \justify-line { "Legato" "-" "Moderato" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "77" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.68) (alignment-distances . (8.53)))
    \euterpes-bars "20.83 34.16 47.57 57.66 70.99 84.48 97.88 111.40"
    c''8(\p-\tweak extra-offset #'(-18.6 . -8.2) ^\markup \bold \fontsize #3 "77" d'' e'' d'' c'' e'' | g''2.) | f''8( g'' f'' e''-\tweak extra-offset #'(0.6 . 1.8) _\markup \italic "cresc." d'' f'') | a''4( b'' c''') | b''8( c''' a'' b'' g''4) | a''8(\f b'' g'' a'' f''4) | << { e''8( f'' d'' e'' c'' e'') | d''2. } { s4 s2\> | s2 s4\! } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.21) (alignment-distances . (8.50)))
    \euterpes-bars "20.15 35.57 50.83 66.09 81.19 96.69 108.48 121.95"
    c''8(\p d'' e'' d'' c'' e'') | g''2. | f''8( g'' f'' e'' d'' f'') | a''4( b''8 c''' d'''4) | e'''8( d''' c''' b'' a'' g'') | c'''( b'' a'' g'' f'' e'') | d''( e'') c''4-- b'-- | c''2.\fermata \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 3/4
    r4 r c''~^\( | c''8 d'' b' a' b' g'\) | d''2.~^\( | d''4 c''8 b' a'4\) | d''4( c'' b'8 g') | c''4( b' a'8 f') | g'2_( a'8 f' | g' a' b' a' g' f' |
    e'4) c''2~^\( | c''8 d'' b' a' b' g'\) | d''2.~ | d''4( c'' \tuplet 3/2 { b'8 a' b' } | c''4) r r | e''8( d'' c'' b' a' g') | f'2.~_\( | f'8 g' e' d'\) e'4\fermata \bar "|."
  }
  >>
  \layout { indent = 33.51\mm short-indent = 7.41\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-3.78"
\markup \line { \hspace #61.09 \fontsize #-2 \override #'(line-width . 7.94) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 26 =====
\euterpes-space "9.00"
\markup \line { \hspace #6.15 \override #'(line-width . 2.49) \justify-line { "26" } }
\noPageBreak
\euterpes-space "-0.12"
\markup \line { \hspace #17.67 \sans \fontsize #-4 \bold \override #'(line-width . 32.80) \justify-line { "ARTICULATIONS" "ET" "DIFFÉRENTS" "INTERVALLES" } }
\noPageBreak
\euterpes-space "0.07"
\markup \line { \hspace #19.06 \fontsize #1 \override #'(line-width . 9.12) \justify-line { "Pas" "vite" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "78" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.86))
    \euterpes-bars "39.50 59.69 90.67 112.14"
    c''16(\mf d'') e''-. f''-. g''( a'') b''-. c'''-. b''( a'') g''-. f''-. | e''( g'') f''-. a''-. g''4 r | f'''16( e''') d'''-. c'''-. b''( c''') d'''-. c'''-. b''( a'') g''-. f''-. | e''( f'') e''-. d''-. e''4( c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.77))
    \euterpes-bars "35.97 67.53 99.00 120.81"
    a'16( c'') f''-. c''-. c''' c''( b'') c''( a'') c''( f'') a''-. | g'( c'') e''-. g''-. c''' c''( b'') c''( a'') c''( g'') c''( | f''\< e'') f''-. g''-. a''( g'') f''-. e''-.\! d''( c'') b'-. a'-. | g'8-.\f a'(\> b' c'' d'' g'')\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.92))
    \euterpes-bars "32.72 54.56 83.17 101.47 120.81"
    c''16(-\tweak extra-offset #'(-2.3 . 0.6) \mf d'') e''-. f''-. g''( a'') b''-. c'''-. d''( e'') fis''-. g''-. | a''( b'') c'''-. d'''-. b''8 d'''( g''' b'') | a''16-. c'''( e''') d'''-. c'''( b'') a''( g'') fis''( e'' fis'' d'') | g''8 b''( a'' b'' g'' a'') | f'' a''( g'' a'' f'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.74))
    \euterpes-bars "31.54 55.19 83.11 100.96 120.81"
    e''16( d'') e''-. f''-. g''8 g'16-. a'-. bes'8( c''16 bes') | a'( c'') f''-. a''-. c'''8( b'' c''' d''') | e'''16( c''') g''-. e''-. a''( g'') e''-. c''-. g'8--\< a'-- | b'-- d''-- g''4( b')\! | c''8(\f g') e'-. g'-. c'4\fermata \bar "|."
  }
  \layout { indent = 32.27\mm short-indent = 12.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.79"
\markup \line { \hspace #54.02 \fontsize #-2 \bold \italic \override #'(line-width . 18.65) \justify-line { "TON" "DE" "LA" "MINEUR" } }
\noPageBreak
\euterpes-space "2.64"
\markup \line { \hspace #17.90 \sans \fontsize #-4 \bold \override #'(line-width . 14.56) \justify-line { "GAMMES" "ET" "ARPÈGES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "79" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.44))
    \euterpes-bars "21.22 34.67 48.20 61.90 75.42 89.12 102.57 112.14"
    a'4 b' c'' d'' | \noBreak e'' fis'' gis'' a'' | \noBreak b'' c''' d''' e''' | \noBreak fis''' gis''' a''' g''' | \noBreak f'''! e''' d''' c''' | \noBreak b'' a'' g'' f'' | \noBreak e'' d'' c'' b' | \noBreak a'1 \bar "|."
  }
  \layout { indent = 32.27\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "80" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.40))
    \euterpes-bars "29.20 51.00 72.72 94.52 112.14"
    a'4 c'' e'' | \noBreak a'' c''' e''' | \noBreak a''' e''' c''' | \noBreak a'' e'' c'' | \noBreak a'2. \bar "|."
  }
  \layout { indent = 32.27\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "81" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.68))
    \euterpes-bars "31.76 55.08 78.31 101.88 112.14"
    a'4 b'8 c'' d''( e'') fis''-. gis''-. | \noBreak a''4 b''8 c''' d'''( e''') fis'''-. gis'''-. | \noBreak a'''4 g'''!8-. f'''!-. e'''( d''') c'''-. b''-. | \noBreak a''4 g''8-. f''-. e''( d'') c''-. b'-. | \noBreak a'1 \bar "|."
  }
  \layout { indent = 32.27\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.25))
    \euterpes-bars "39.59 71.62 103.00 120.81"
    a'8( c'') e''-. a''-. c'''(\> a'') e''-. c''-.\! | \noBreak e''( a'') c'''-. e'''-. a'''( e''') c'''-. a''-. | \noBreak e''( a'') c'''-. e'''-. c'''( a'') e''-. c''-. | \noBreak a'1 \bar "|."
  }
  \layout { indent = 12.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.48"
\markup \line { \hspace #17.90 \sans \fontsize #-4 \bold \override #'(line-width . 14.24) \justify-line { "INTERVALLES" "DIVERS." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "82" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.03))
    \euterpes-bars "24.24 40.34 60.24 76.51 92.53 112.14"
    a'8(-\tweak extra-offset #'(-2.6 . 1.6) \p c'' b' d'' c'' e'') | d''( fis'' e'' gis'' fis'' a'') | << { gis''( b'' e''' d''' c''' b'') | c'''-. a''( d''' b'') g''?( c''' | a'') f''( b'' gis'' e'') d''' } { s4. s4.-\tweak extra-offset #'(0 . 1.3) _\markup \italic "cresc." | s4-\tweak extra-offset #'(0 . 1.3) _"-" s4-\tweak extra-offset #'(0 . 1.3) _"-" s4-\tweak extra-offset #'(0 . 1.3) _"-" | s4-\tweak extra-offset #'(0 . 1.3) _"-" s2-\tweak extra-offset #'(0 . 1.3) _"-" } >> | c'''8-\tweak extra-offset #'(-1.8 . 1.0) \mf f'''16( e''' d''' c''' b''8) e'''16( d''' c''' b'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.26))
    \euterpes-bars "23.74 40.23 58.27 79.94 98.06 111.32 120.81"
    a''8) d'''16( c''' b'' a'' g''8 e'') c'''(\> | d'') b''( c'') a''( b')\! g''( | a'16\p b') b'8( c''16 d'') e''8-- c''4-- | b'16( c'') c''8( d''16 e'') f''8-- d''4-- | d''16(\< e'') e''8( f''16 g'') a''8-- d'''4--\! | e''8-. c'''4-- d''8-.\> b''4-- | c''8-. a''4-- b'8-. gis''4--\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.17))
    \euterpes-bars "19.55 34.70 49.92 68.14 83.28 98.26 113.17 120.81"
    a'8(\p c'' b' d'' c'' e'') | d''( fis''\< e'' gis'' fis'' a'') | gis''( b'' e'''\! d''' c''' b'') | c'''16( a'' e'' c'' a'8) b'( e') d'' | c''16(\> b' c''8) a' b' gis'4\! | a'8-.\p c''-.\> e''-. a''-. c'''-. e'''-.\! | a'''-.\pp e'''-. c'''-. a''-. e''-. c''-. | a'2.-- \bar "|."
  }
  \layout { indent = 32.27\mm short-indent = 12.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.13"
\markup \line { \hspace #17.74 \sans \fontsize #-4 \bold \override #'(line-width . 18.19) \justify-line { "ARTICULATIONS" "DIVERSES" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "83" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.81))
    \euterpes-bars "23.02 37.91 52.80 67.44 81.93 96.98 112.14"
    a'8(\mf c'' e'' c''' b'' a'') | gis''( b'') d''-. f''-. e''-. d''-. | c''( e'' a' c'' e' a') | f'( e' d' f' e' d') | c'( d' e' fis' gis' a') | \stemUp fis'_( gis' a' b' c'' e'') \stemNeutral | d''( b'') c''-. a''-. b'-. g''?-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.44))
    \euterpes-bars "19.31 34.70 49.76 64.98 79.71 94.77 110.41 120.81"
    a'( f'') gis'-. e''-. d''( b') | c''( a') e''-. c''-. a''( e'') | f''( d'') b''-. f''-. d'''( b'') | e'''( c''') a''-. e''-. f''( d'') | e''( c'') a'-. e'-. f'( d') | e'^( fis' gis'\> a' b' c'' | d'' dis'' e'' eis''\! fis'' gis'' | a''4)\p r r \bar "|."
  }
  \layout { indent = 32.27\mm short-indent = 12.70\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-4.27"
\markup \line { \hspace #62.41 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 27 =====
\euterpes-space "6.26"
\markup \line { \hspace #124.20 \override #'(line-width . 2.26) \justify-line { "27" } }
\noPageBreak
\euterpes-space "3.48"
\markup \line { \hspace #47.34 \fontsize #2.2 \override #'(line-width . 38.71) \justify-line { "PETITE" "PIÈCE" "MÉLODIQUE" } }
\noPageBreak
\euterpes-space "8.30"
\markup \line { \hspace #20.47 \fontsize #-0.5 \override #'(line-width . 10.22) \justify-line { "Assez" "lent" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.89) (alignment-distances . (10.13)))
    \euterpes-bars "58.45 110.93"
    a'8(\p e'' f'' d''16 e'' f'' a'' gis''8\<) | a''16( b'' c'''8)\! c''' c'''8[( b'') r16 a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.46) (alignment-distances . (10.16)))
    \euterpes-bars "43.80 83.54 122.02"
    a''8( gis'') d''16( e'' f'' d'' b' c'' d'' f'') | e''( d'' c'' b' c'' e'' d'' e'' f''\> a'' g'' f''\! | e''8)\p e'''( d'''16 c''') c'''( b'' d''' b'' g''8~ |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.10) (alignment-distances . (11.15)))
    \euterpes-bars "44.78 81.03 122.02"
    g''16) bes''( a'' g'' f''8~ f''16 a'' g'' f'' e'' d'') | c''8( f'' b' e'' a' b') | c''16( d''\< dis'' e'' f'' a'' gis'' a'' b''\! e''' a'' d''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.56) (alignment-distances . (10.06)))
    \euterpes-bars "43.32 82.57 122.02"
    gis''16( c'''\> fis'' b'' e'' a'' d'' f''! e'' d'' c'' b'\! | a'8)\p e''( f'' d''16 e'' f'' a'' gis''8) | a''16-- b''-- c'''8 c''' c'''8--[( b'') r16 a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.44) (alignment-distances . (10.18)))
    \euterpes-bars "44.73 85.28 122.02"
    a''8--[( gis''16) r d''-- e''--] f''( d'' b' c'' d'' f'') | e''( d'' c'' b' c'' e'') a'( d''8 c''16 b' a') | a'(\< b' c'' d'' e'' fis'') gis''4.\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.89) (alignment-distances . (10.16)))
    \euterpes-bars "51.17 87.01 122.02"
    \tuplet 3/2 { a''16( e'' dis'' } \tuplet 3/2 { e'' c'' b' } \tuplet 3/2 { c'' a' gis' } \tuplet 3/2 { a' e' dis' } e'4)~ | << { e'16 f'( fis' g') gis'8~ gis'4. } { s4 s8\> s4 s8\! } >> | a'16(\p^\markup \bold \italic "Poco rit." b' c'' d'' e'' a'') c'''4.\fermata \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \time 6/8
    r16 c''( a' c'' a' c'' a' b' a' b' d'' b') | c''( e'' a'' g'' f'' e'' d'' f'' d'' f'' c'' e'' |
    b'16 d'' b' d'' b' a') gis'8.( a'16 b'8~) | b'8 a'( g'! f' d'' b') | c''8.( d''16 e'' f'' g''8. f''16 e'' d'' |
    cis''8.) e''16( d'' c''!) b'4.~( | b'16 c'' a' b' g'8~ g'16 a' fis'8 f'! | e'8.) c''16^( d''! dis'' e'' fis'' gis'' c''' fis''! b'' |
    e''16 a'' d'' gis'' c'' fis'' b' a' gis' f''! e'' d'' | c'') c''( a' c'' a' c'') a'( b' a' b' d'' b' | c'') e''( a'' g'' f'' e'' d'' f'' d'' f'' c'' e'') |
    b'16( d'' b' d'' b' a') gis'8.( a'16 b'8~) | b'8 a'( g'! f' e' d'16 dis' | e'8) a'16^( b' c'' d'' b'8 e'' d'' |
    c''8) r r r r c'~( | c'16 d' dis' e' c' d') dis'8-- e'4-- | c'16( e' a' b' c'' d'') e''4.\fermata \bar "|."
  }
  >>
  \layout { indent = 37.39\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.50"
\markup \line { \hspace #62.41 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 28 =====
\euterpes-space "3.38"
\markup \line { \hspace #0.00 \override #'(line-width . 2.42) \justify-line { "28" } }
\noPageBreak
\euterpes-space "3.12"
\markup \line { \hspace #42.26 \fontsize #-2 \override #'(line-width . 42.72) \justify-line { \bold \italic "TONS DE SOL MAJEUR" "(A)" \bold \italic "ET DE MI MINEUR" "(B)" } }
\noPageBreak
\euterpes-space "8.77"
\markup \line { \hspace #11.05 \sans \fontsize #-4 \bold \override #'(line-width . 40.39) \justify-line { "GAMMES" "ET" "ARPÈGES" "AVEC" "DIVERSES" "ARTICULATIONS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "84  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.74))
    \euterpes-bars "24.25 38.60 52.96 67.31 81.66 95.86 110.29 121.17"
    \key g \major g'4 a' b' c'' | \noBreak d'' e'' fis'' g'' | \noBreak a'' b'' c''' d''' | \noBreak e''' fis''' g''' fis''' | \noBreak e''' d''' c''' b'' | \noBreak a'' g'' fis'' e'' | \noBreak d'' c'' b' a' | \noBreak g'1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.36))
    \euterpes-bars "24.25 38.60 52.96 67.31 81.50 95.86 110.21 121.17"
    \key g \major e'4 fis' g' a' | \noBreak b' cis'' dis'' e'' | \noBreak fis'' g'' a'' b'' | \noBreak cis''' dis''' e''' d'''! | \noBreak c'''! b'' a'' g'' | \noBreak fis'' e'' d'' c'' | \noBreak b' a' g' fis' | \noBreak e'1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "85  A" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.01))
    \euterpes-bars "32.55 57.84 78.95 101.67 121.17"
    \key g \major g'4 b' d'' | \noBreak g'' b'' d''' | \noBreak g''' d''' b'' | \noBreak g'' d'' b' | \noBreak g'2. \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.20))
    \euterpes-bars "32.55 55.35 78.56 101.59 121.17"
    \key g \major e'4 g' b' | \noBreak e'' g'' b'' | \noBreak e''' b'' g'' | \noBreak e'' b' g' | \noBreak e'2. \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "86  A" } {
  \time 2/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.12))
    \euterpes-bars "24.57 41.54 58.36 75.49 92.95 109.28 121.17"
    \key g \major g'4 b'8( d'') | \noBreak g''[( b'') d'''-. b''-.] | \noBreak g''[( d'') b'-. d''-.] | \noBreak g''[( b'') d'''-. g'''-.] | \noBreak d'''4 b''8( g'') | \noBreak \stemUp d''[_( b') g'-. d'-.] \stemNeutral | \noBreak g'2 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 2/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.98))
    \euterpes-bars "24.57 41.54 58.36 75.49 92.95 109.28 121.17"
    \key g \major e'4 g'8 b' | \noBreak e''4 g''8 b'' | \noBreak e'''4 b''8 g'' | \noBreak e''4 b'8 g' | \noBreak \stemUp e'[ g' b' e''] \stemDown | \noBreak g''[ e'' b' g'] \stemNeutral | \noBreak e'2 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "87  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.65))
    \euterpes-bars "33.63 58.01 82.40 106.86 121.17"
    \key g \major g'4 a'8( b') c''-. d''( e'' fis'') | \noBreak g''4 a''8( b'') c'''-. d'''( e''' fis''') | \noBreak g'''4 fis'''8( e''') d'''-. c'''( b'' a'') | \noBreak g''4 fis''8( e'') d''-. c''( b' a') | \noBreak g'1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.95))
    \euterpes-bars "32.98 57.85 82.23 106.70 121.17"
    \key g \major e'4 fis'8 g' a' b' cis'' dis'' | \noBreak e''4 fis''8 g'' a'' b'' cis''' dis''' | \noBreak e'''4 d'''!8 c'''! b'' a'' g'' fis'' | \noBreak e''4 d''8 c'' b' a' g' fis' | \noBreak e'1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "88  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.98))
    \euterpes-bars "38.28 66.90 95.53 121.17"
    \key g \major g'''8( d''') b''-. g''-. d''( g'') b''-. d'''-. | \noBreak b''( g'') d''-. b'-. g'( b') d''-. g''-. | \noBreak d''( b') g'-. d'-. g'( b') d''-. g''-. | \noBreak b''( g'') d''-. b'-. g'2 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.94))
    \euterpes-bars "38.12 66.82 95.45 121.17"
    \key g \major e'''8( b'') g''-. e''-. b'( e'') g''-. b''-. | \noBreak g''( e'') b'-. g'-. \stemDown e'^( g') b'-. e''-. \stemNeutral | \noBreak b'( g') e'-. g'-. b'( e'') g''-. b''-. | \noBreak e'''1 \bar "|."
  }
  \layout { indent = 16.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.90"
\markup \line { \hspace #38.21 \fontsize #-2 \bold \italic \override #'(line-width . 47.86) \justify-line { "EXERCICES" "MÉLODIQUES" "SUR" "CES" "DEUX" "TONALITÉS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "89" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.77))
    \euterpes-bars "30.72 51.85 72.90 98.33 122.10"
    \key g \major \ottava #1 \set Staff.ottavation = "8" g''4.^( a''8 b''4 d''' | c''' b'' a'') r | a''4.^( g''8 fis''4 e'') | \stemUp fis''8^( a'' d''' e''' \stemNeutral d'''4) r | g''4.^( a''8 b''4 g'''8 fis''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.93))
    \euterpes-bars "28.18 55.77 79.90 102.56 128.59"
    e'''8 d''' c''' b'' c'''4) e'' | fis''8^( g'' a'' b'' c''' d''' e''' fis''' | g''' d''' b'' d''' g''4) r | b''4( e'''8 g''' fis''' dis''' b''4) | b''8( dis''' fis''' a''' g''' \ottava #0 b'' e'''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 165.98))
    \euterpes-bars "29.44 53.94 71.04 87.75 112.64 128.59"
    c'''8( b'' a'' g'' a'' g'' fis'' e'' | d'') fis''( e'' fis'' d'' e'' c'' d'') | b'4.( d''8 g''4 b'') | a''4.( c'''8 e'''4) e'' | fis''8( g'' a'' b'' c''' d''' e''' fis''') | a'''2( g'''4) r \bar "|."
  }
  \layout { indent = 14.64\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.24"
\markup \line { \hspace #57.90 \fontsize #-2 \override #'(line-width . 7.94) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 29 =====
\euterpes-space "8.22"
\markup \line { \hspace #124.12 \override #'(line-width . 2.49) \justify-line { "29" } }
\noPageBreak
\euterpes-space "1.20"
\markup \line { \hspace #16.03 \sans \fontsize #-4 \bold \override #'(line-width . 5.45) \justify-line { "LEGATO" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "90" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.54))
    \euterpes-bars "34.92 60.20 86.11 112.26"
    \key g \major g'8^( a' b' g' c'' e'' d'' c'' | b') d''( g'' b' a' c'' e'' g') | fis' d'^( e' fis' g' a' b' c'' | d'' e'' fis'' g'' a'' fis'' d'' a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.06))
    \euterpes-bars "34.79 63.71 92.64 121.48"
    g''8( e'' c'' g'') fis''( a' b' c'') | b'( a' g' f'! e') g'( c'' e'') | e''( d'' c'' b') c''( e'' g'' c''') | c'''( b'' a'' g'' fis''!) d''( e'' fis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.60))
    \euterpes-bars "30.20 54.13 78.29 101.89 121.48"
    g''( a'' b'' c''' d''') g''( a'' fis'' | g'' e'' fis'' d'' e'' c'' d'' b' | c'' b' a' g' \stemUp fis') e''_( d'' c'') \stemNeutral | b'( g'' a' fis'' g' e'' fis' d'') | c''( d'' e'' fis'') g'2 \bar "|."
  }
  \layout { indent = 31.39\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "91" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.41))
    \euterpes-bars "29.28 50.06 71.08 91.54 112.26"
    \key g \major g'8^( b' a' c'' b' d'' c'' e'') | d''( g'' b'' d''' c''' a'' g'' fis'' | g'') d''( e'' c'' d'' b' c'' a') | b'( g' a' fis' g' e' fis' dis') | e'( g' fis' a' g' b' a' c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.47))
    \euterpes-bars "24.70 44.19 63.45 82.87 102.03 121.48"
    b'( e'' g'' b'' a'' g'' fis'' e'') | dis''( fis'' e'' fis'' dis'' fis'' e'' dis'') | e''( g'' fis'' g'' e'' g'' fis'' e'') | fis''( a'' d'''! c''' b'' g'' d'' b') | c''( e'' d'' c'') b'( g' d' b' | c'') g'( e' c'') e''( c'' fis' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.22))
    \euterpes-bars "23.87 41.31 60.21 76.68 93.88 111.88 121.48"
    dis''( b' fis' dis'') e''( c'' g' e'') | a''( fis'' g'' e'' fis'' dis'' b' fis') | g'^( a' b' c'' d''! e'' fis'' d'') | e''( fis'' g'' a'' b'' c''' d''' b'' | c''' a'' b'' g'' fis'' d'' c'' a') | g'( b' d'' g'') b'( d'' g'' b'') | g''1 \bar "|."
  }
  \layout { indent = 31.39\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.60"
\markup \line { \hspace #16.34 \sans \fontsize #-4 \bold \override #'(line-width . 11.83) \justify-line { "ARTICULATIONS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "92" } {
  \time 2/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.70))
    \euterpes-bars "22.76 36.31 50.01 60.25 74.12 87.73 101.44 112.26"
    \key g \major g''8[(-\tweak extra-offset #'(-2.2 . 1.6) \p d'' b'' g'')] | fis''[( d'' a'' fis'')] | g''[( d'' b' g')] | e''4 r | c'''8[( b'') a''-. g''-.] | fis''[( g'') e''-. fis''-.] | d''[( e'') c''-. d''-.] | b'4 r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.56))
    \euterpes-bars "22.14 36.11 50.24 64.61 78.10 92.31 106.84 121.48"
    dis''8-.[ fis''( b'') a''] | g''[ e''( b') g'] | cis''[ e''( a'') g''] | fis''[ d''( a') fis'] | g'[( a' b' g')] | \stemUp a'[_( b' cis'' a')] \stemNeutral | d''[(\< fis'' a'' d''')] | d''[( e'') fis''-. d''-.\!] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.65))
    \euterpes-bars "19.96 33.69 48.78 63.32 78.74 93.44 108.21 121.48"
    g''-.\f[ d''( b'') g''-.] | fis''-.[ d''( a'') fis''-.] | g''-.[ d''( b') g'-.] | e''[( d'' c'' b'] | a'[ c'' e'' a'')] | c'''[( b'' a'' g''] | fis''[ e'' d'' c''] | b')[ d'( b') d'(] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.79))
    \euterpes-bars "19.60 32.96 46.32 58.70 72.30 86.23 99.58 112.06 121.48"
    a')[ d'( g') d'(] | \stemUp fis')[ a'^(\> c'' e''] \stemNeutral | d''[ dis'' e'' fis'')\!] | g''4\p a''8-. b''-. | c'''-.\<[ d'''-. e'''-. fis'''-.] | g'''-.\![ d'''( b'') d'''-.] | g''[ d''( b') d''-.] | g'4-. g''-. | g'-. r \bar "|."
  }
  \layout { indent = 31.39\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #17.82 \override #'(line-width . 8.02) \justify-line { "Pas" "vite" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "93" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.74))
    \euterpes-bars "32.21 49.24 72.58 91.47 112.26"
    \key g \major g''4~(\p g''16 fis'' e'' d'' \stemDown c'' b' a' g') \stemNeutral | a'8.[( b'16 a'8. g'16)] a'4 | e''4~( e''16 fis'' e'' d'' \stemDown c'' b' a' g') \stemNeutral | fis'8.[( e'16 fis'8. a'16)] d'4 | e'16( fis' e' d' e'8.[ c''16 a'8. g'16)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.73))
    \euterpes-bars "26.99 54.43 82.37 105.12 121.48"
    fis'16( g' fis' e' \stemUp fis'8.[ e''16 d''8. c''16)] \stemNeutral | b'( d'' g'' b' a' c'' e'' g' fis' a' c'' e') | d'^( e' d' e' fis' g' a' b' c'' d'' e'' fis'') | g''4~( g''16 fis'' e'' d'' \stemDown c'' b' a' g' \stemNeutral | a'8.[ b'16 a'8. g'16] a'4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.26))
    \euterpes-bars "28.52 47.45 75.06 104.70 121.48"
    b'8( g'' a' e'' \tuplet 3/2 { g' b' c'') } | d'4_~^( d'16 e' fis' g' a' b' c'' d'') | e'( g' fis' a' fis' a' g' b' g' b' a' c'') | a'^( b' a' b' c'' d'' c'' d'' e'' fis'' e'' fis'') | fis''( g'' d'' b' g'4) r \bar "|."
  }
  \layout { indent = 31.39\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-3.03"
\markup \line { \hspace #60.62 \fontsize #-2 \override #'(line-width . 8.02) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 30 =====
\euterpes-space "11.03"
\markup \line { \hspace #4.20 \override #'(line-width . 2.57) \justify-line { "30" } }
\noPageBreak
\euterpes-space "-0.80"
\markup \line { \hspace #14.24 \sans \fontsize #-4 \bold \override #'(line-width . 11.52) \justify-line { "ARTICULATIONS" } }
\noPageBreak
\euterpes-space "0.10"
\markup \line { \hspace #16.19 \override #'(line-width . 11.98) \justify-line { "Allegretto" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "94" } {
  \time 9/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.61))
    \euterpes-bars "41.77 76.27 110.86"
    \key g \major g'8^(-\tweak extra-offset #'(-2.4 . 0.8) \p b' a' c'' b' d'' c''\< e'' d'') | fis''( e'' g'' fis'' a'' g'' b'' a''\! c''') | b''( d''' c''') d'''( b'' g'') g''( d'' b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.78))
    \euterpes-bars "34.28 62.66 90.98 119.77"
    e''( d'' c'' b' a' g' fis' g' e') | fis'^( a' b' c'' b' a' e'' d'' c'') | a'' fis''( g'' a'' b'' c''') c'''( b'' a'') | a''(\> g'' fis'' e'' d'' c'' b' c'' a')\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.33))
    \euterpes-bars "34.52 62.75 90.82 119.77"
    b'\p g'-. b'-. d''-. b'-. d''-. g''-. d''-. g''-. | e''-. c''-. e''-. g''-. e''-. g''-. c'''-. g''-. c'''-. | b''-. g''( d'') g''-. d''( b') d''-. b'( g') | b'-. g'( d') d'' fis'^( g' \stemUp a' b' c'' \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.48))
    \euterpes-bars "31.86 62.75 87.99 119.77"
    d'' e'' fis'' g''4.) r4 r8 | b''(\mf a'') g''-. fis''( a'') g''-. fis''( g'') e''-. | dis''( e'') fis''-. b'4.~ b'4 r8 | g'( b') e''-. b''( a'') b''-. c'''( a'') g''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.18))
    \euterpes-bars "31.42 61.94 92.78 119.77"
    g''( fis'') e''-. fis''4.( b'4) r8 | b'( cis'') dis''-. e''( fis'') g''-. a''( b'') c'''!-. | fis''( g'') a''-. b''( cis''') dis'''-. e'''( fis''') g'''-. | a''( b'') c'''-. f''!( g'') a''-. dis''4. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.98))
    \euterpes-bars "35.13 61.21 90.36 119.77"
    e''8( g'') b''-. e'''( b'') g''-. e''( b') g'-. | e'4. r8 e'-.\> fis'-. fis'( g' a')\! | g'^(\p b' a' c'' b' d'' c'' e'' d'') | fis''( e'' g'' fis'' a'' g'' b'' a'' c''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.26))
    \euterpes-bars "34.50 62.87 91.07 119.77"
    b''( d''' c''') d'''( b'' g'') g''( d'' b') | e''( d'' c'' b' a' g' fis' g' e') | fis' a'^( b' \stemUp c'' b' a' \stemNeutral e'' d'' c'') | a'' fis''( g'' a'' b'' c''') c'''( b'' a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.44))
    \euterpes-bars "37.30 68.51 99.71 119.77"
    b''(\< d''') b''-. g''( b'') g''-. d''( g'') b'-.\! | c''-.\f e''( c'') a'-. c''( a') fis'-. e'( d') | g'-. b'-. d''-. g''-. b''-. d'''-. g'''-. d'''-. b''-. | g''4-- r8 r2. \bar "|."
  }
  \layout { indent = 30.16\mm short-indent = 10.05\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.79"
\markup \line { \hspace #38.13 \fontsize #1.5 \override #'(line-width . 53.31) \justify-line { "PETITE" "PIÈCE" "EN" "FORME" "DE" "CANON" } }
\noPageBreak
\euterpes-space "0.60"
\markup \line { \hspace #21.87 \fontsize #-0.5 \override #'(line-width . 10.35) \justify-line { "Moderato" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \key g \major
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.59) (alignment-distances . (9.90)))
    \euterpes-bars "25.80 47.61 69.33 89.61 108.37"
    g''4(\p d''' b''8 c''' a''4) | g''4.( fis''8 g'' a'' b'' c''') | b''4~ b''8 r d''( e'' d'' g'') | fis''4.( e''8) a''4( d''') | c'''( fis''8 g'' a''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.88) (alignment-distances . (9.82)))
    \euterpes-bars "29.97 49.32 66.75 87.31 108.94 119.77"
    c''8( d'' c'' d'' e''4. fis''8 | g''4\< a'' b'') r8\! d''' | g'''4(\mf fis''' e''' d''' | c''' b''8 c''' a''4) d''8( e'' | fis'' g''\> a''4) d''8( e'' c'' d'')\! | b'1\fermata-\tweak extra-offset #'(-2.2 . 1.2) \p \bar "|."
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \key g \major
  \time 4/4
    r2 g'4^(\p d'' | b'8 c'' a'4) g'4._( fis'8 | g' a' b' c'' \stemUp b'4~) b'8 \stemNeutral r | d'( e' d' g') fis'4.( e'8 | a'4) d''( c'' fis'8 g' |
    a'2) c'8( d' c' d' | e'4. fis'8 g'4 a' | \stemUp b') \stemNeutral r8 d'' g''4( fis'' | e'' d'' c'' b'8 c'' | a'4) d'8( e' fis' g' a'4) | g'1\fermata \bar "|."
  }
  >>
  \layout { indent = 35.80\mm short-indent = 10.05\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.50"
\markup \line { \hspace #62.41 \fontsize #-2 \override #'(line-width . 7.86) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 31 =====
\euterpes-space "3.93"
\markup \line { \hspace #128.39 \override #'(line-width . 2.66) \justify-line { "31" } }
\noPageBreak
\euterpes-space "1.77"
\markup \line { \hspace #53.48 \fontsize #2.3 \override #'(line-width . 26.90) \justify-line { "MENUET" "D’HAYDN" } }
\noPageBreak
\euterpes-space "6.63"
\markup \line { \hspace #15.95 \fontsize #-0.5 \override #'(line-width . 9.08) \justify-line { "Moderato" } }
\noPageBreak
\score {
  \new PianoStaff \with { instrumentName = \markup \bold "" } <<
  \new Staff \with { instrumentName = "1ʳᵉ FLÛTE" } {
  \key g \major
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.09) (alignment-distances . (8.87)))
    \euterpes-bars "14.88 28.09 43.90 55.67 70.51 83.65 99.22 112.77 119.99"
    \partial 4 g''8\f( b'') | d'''2 b''8 g'' | fis''4-. a''-. d''-. | g''-. a''-. b''-. | d'''8( c''') r4 g''8\f( b'') | d'''2 b''8( g'') | fis''4-. a''-. d''-. | g''-. a''-. c'''8( b'') | \partial 2 g''4 r \bar ".|:" |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.68) (alignment-distances . (8.90)))
    \euterpes-bars "12.77 27.30 41.35 57.50 71.87 86.33 104.17 116.85 131.55"
    \partial 4 b'8\p( d'') | g''4-. d''-. e''-. | c''-. c'''-. a''8( c''') | d'''4-. b''-. e''8( a''-.) | \grace g''4( fis''2) g''8\f( b'') | d'''2 b''8( g'') | fis''4-. a''-. d''-. | g''-. a''-. b''-. | d'''8( c''') r4 g''8( b'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.33) (alignment-distances . (8.84)))
    \euterpes-bars "24.07 41.51 59.04 73.08 87.22 104.82 117.09 131.55"
    d'''4 g''8( b'') c'''4 | fis''8( a'') b''4 e''8( g'') | g''2.(-\tweak extra-offset #'(-1.0 . 9.1) \p | fis''4) r g''8\f( b'') | d'''2 b''8( g'') | fis''4-. a''-. d''-. | g''-. a''-. b''-. | d'''8( c''') r4 b''8( d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.41) (alignment-distances . (8.89)))
    \euterpes-bars "25.77 44.74 58.95 74.30 90.28 104.41 118.22 131.55"
    e'''4) a''8( c''') d'''4 | g''8( b'') c'''4 fis''8( a'') | b''4-. c'''-. a''-. | g'' r g''8\f( b'') | d'''2 b''8( g'') | fis''4-.\f a''-. d''-. | g''-.( g''-. g''-.) | \partial 2 g'' r^\markup "FIN" \bar ":|." |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.34) (alignment-distances . (8.90)))
    \euterpes-bars "15.03 31.18 47.49 63.64 79.79 95.94 114.10 131.55"
    \key bes \major \partial 4 << { d''4\p-\tweak extra-offset #'(-1.2 . -0.8) ^\markup \bold \italic "TRIO" } { s16 s8.-\tweak extra-offset #'(-0.2 . 0.4) _\markup \italic "dolce" } >>  | bes'2( c''4) | d''2( ees''4) | c''2( bes'4) | a'2 fis''4 | g''2( f''!4) | ees''2( a''4) | bes''( f'') f''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.46) (alignment-distances . (8.86)))
    \euterpes-bars "22.62 36.59 52.49 66.22 78.17 85.84 95.94 107.64 119.92 131.55"
    f''4-. f''8 g'' f''4-. | f'' bes' bes' | a' a'8 bes' c''4 | bes'( d'') d''-. | \partial 2 d''2 \bar ":..:" \partial 4 d'4 \bar "|" | d''2( ees''!4) | f''2( ees''4) | c''2( d''4) | ees''2( d''4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.40) (alignment-distances . (8.96)))
    \euterpes-bars "20.84 39.82 53.30 72.52 86.40 101.75 117.00 131.55"
    bes'4( bes'') bes'' | bes'' bes''8( c''') bes''4 | ees'' ees''' ees''' | ees''' ees'''8 f''' ees'''4 | c'''\f c''' c''' | c''' r d'8^( a' | c''4) r d'8( fis' | \partial 2 a'4) r \bar ":|." \key g \major |
  }
  \new Staff \with { instrumentName = "2ᵉ FLÛTE" fontSize = #-1.93 \override StaffSymbol.staff-space = #(magstep -1.93) } {
  \key g \major
  \time 3/4
    \partial 4 r4 | r r g'8\f( b') | d''( cis'' d'' cis'' d'' c''!) | b'4-. a'-. g'-. | fis'-. r r | r r g'8( b') | d''( cis'' d'' cis'' d'' c''!) | b'4-. c''-. d''-. | \partial 2 g' r \bar ".|:" |
    \partial 4 r4 | r g'8\p( b') c''4-. | a'-. fis'-. r | d'8( fis') g'4-. c''-. | d''-. d'-. r | r r g'8\f( b') | d''( cis'' d'' cis'' d'' c''!) | b'4-. a'-. g'-. | fis' r r |
    b'8( d'') e''4-. a'8( c'') | d''4-. g'8( b' c'' b') | d'( c'' b' c'' d'' c'') | d'4 r r | r r g'8( b') | d''( cis'' d'' cis'' d'' c''!) | b'4-. a'-. g'-. | fis'-. r r |
    c''8( e'') fis''4-. b'8( d'') | e''4-. a'8( c'') d''4-. | g'-. e''-. c''-. | b'-. r r | r r g'8\f( b') | c''2. | b'4-.( b'-. b'-.) | \partial 2 b' r \bar ":|." |
    \key bes \major \partial 4 r4 | g'2( a'4) | bes'2( c''4) | a'2( g'4) | fis'2^( d''4) | ees''2( d''4) | c''2 f'!8( ees'!) | d'4( f') \stemUp bes'-. \stemNeutral |
    a'4-. c''-. ees'-. | d'( f') d'-. | ees'( f') ees'-. | d' r r | \partial 2 r r \bar ":..:" \partial 4 r4 \bar "|" | b'!2( c''4) | d''2( c''4) | a'2( bes'!4) | c''2( bes'4) |
    g'2( f'4) | ees'8( g' ees' g' d' f') | c''2( bes'4) | a'8( c'' a' c'' g' c'') | fis'4^( a' d'') | fis'' r r | fis' r r | \partial 2 fis' r \bar ":|." \key g \major |
  }
  >>
  \layout { indent = 26.10\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-4.06"
\markup \line { \hspace #125.21 \override #'(line-width . 4.12) \justify-line { "D.C." } }
\noPageBreak
\euterpes-space "2.08"
\markup \line { \hspace #60.54 \fontsize #-2 \override #'(line-width . 8.02) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 32 =====
\euterpes-space "11.34"
\markup \line { \hspace #7.47 \override #'(line-width . 2.26) \justify-line { "32" } }
\noPageBreak
\euterpes-space "1.49"
\markup \line { \hspace #43.58 \fontsize #-2 \override #'(line-width . 43.19) \justify-line { \bold \italic "TONS DE RÉ MAJEUR" "(A)" \bold \italic "ET DE SI MINEUR" "(B)" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "95  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.08))
    \euterpes-bars "23.67 36.83 49.83 62.43 75.43 88.43 101.35 110.04"
    \key d \major d'4 e' fis' g' | \noBreak a' b' cis'' d'' | \noBreak e'' fis'' g'' a'' | \noBreak b'' cis''' d''' cis''' | \noBreak b'' a'' g'' fis'' | \noBreak e'' d'' cis'' b' | \noBreak a' g' fis' e' | \noBreak d'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.27))
    \euterpes-bars "26.25 41.51 56.69 71.71 86.97 99.17 110.04"
    \key d \major b'4 cis'' d'' e'' | \noBreak fis'' gis'' ais'' b'' | \noBreak cis''' d''' e''' fis''' | \noBreak e''' d''' cis''' b'' | \noBreak a''!4 g'' fis'' e'' | \noBreak d''2 cis'' | \noBreak b'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "96  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.65))
    \euterpes-bars "31.42 52.09 73.25 93.84 110.04"
    \key d \major d'4 fis' a' d'' | \noBreak fis'' a'' d''' fis''' | \noBreak d''' a'' fis'' d'' | \noBreak a' d'' a' fis' | \noBreak d'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.78))
    \euterpes-bars "31.42 52.09 73.25 93.84 110.04"
    \key d \major b'4 d' fis' b' | \noBreak d'' fis'' b'' d''' | \noBreak fis''' d''' b'' fis'' | \noBreak d'' b' fis' d' | \noBreak b'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "97  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.10))
    \euterpes-bars "32.31 54.11 73.25 95.69 110.04"
    \key d \major d'4 fis'8-. a'-. d''( fis'') a''-. d'''-. | \noBreak fis'''4 d'''8( a'') fis''( d'') a'-. fis'-. | \noBreak a'4 d''8( fis'') a''4 d'''8( fis''') | \noBreak a'''( fis''') d'''-. a''-. fis''( d'') a'-. fis'-. | \noBreak d'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.74))
    \euterpes-bars "28.35 45.71 63.24 80.76 98.20 110.04"
    \key d \major b'8( d'' fis'') b''-. d'''-. fis'''-. | \noBreak d'''( b'' fis'') d''-. b'-. fis'-. | \noBreak b'( d'' fis'') b''-. b'-. b''-. | \noBreak d''( fis'' b'') d'''-. d''-. d'''-. | \noBreak fis''( b'' d''') fis'''-. fis''-. fis'''-. | \noBreak b'2. \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "98  A" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.03))
    \euterpes-bars "32.31 55.08 77.93 99.17 110.04"
    \key d \major d'4 e'8-. fis'-. g'( a') b'-. cis''-. | \noBreak d''4 e''8-. fis''-. g''( a'') b''-. cis'''-. | \noBreak d'''4-. cis'''8-. b''-. a''( g'') fis''-. e''-. | \noBreak d''4 cis''8-. b'-. a'( g') fis'-. e'-. | \noBreak d'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.50))
    \euterpes-bars "32.31 55.08 78.17 99.17 110.04"
    \key d \major b'4 cis''8-. d''-. e''-.( fis'') gis''-. ais''-. | \noBreak b''( cis''') d'''-. e'''-. fis'''4 e'''8-. d'''-. | \noBreak cis'''( b'') a''-. g''-. fis''( e'') d''-. cis''-. | \noBreak b'4 d''8-. fis''-. b''4 d''' | \noBreak b'1 \bar "|."
  }
  \layout { indent = 34.74\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.28"
\markup \line { \hspace #41.17 \fontsize #-2 \bold \italic \override #'(line-width . 47.70) \justify-line { "EXERCICES" "MÉLODIQUES" "SUR" "CES" "DEUX" "TONALITÉS" } }
\noPageBreak
\euterpes-space "1.78"
\markup \line { \hspace #17.28 \sans \fontsize #-4 \bold \override #'(line-width . 22.65) \justify-line { "GAMMES" "EN" "FORME" "D’EXERCICE" } }
\noPageBreak
\euterpes-space "1.38"
\markup \line { \hspace #20.93 \override #'(line-width . 4.90) \justify-line { "Lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "99" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.93))
    \euterpes-bars "28.11 45.65 61.65 77.72 94.77 111.05"
    \key d \major d''8(-\tweak extra-offset #'(-1.8 . 1.2) \p d''' cis''' b'' a'' g'' | fis'' e'' d'' cis'' b' a') | e''( fis'' g'') a''4( b''8) | b'( cis'' d'') e''4( fis''8) | a'( b' cis'' d'' e'' fis'') | g''( a'' b'' a''4 g''8 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.41))
    \euterpes-bars "27.07 44.05 63.12 82.10 101.09 120.04"
    fis''8) d''( e'' fis'' g'' a'' | b'' cis''' d''' e'''4 fis'''8) | g'''( fis''' e''' d''' cis''' b'' | a'') d'''( cis''' b'' a'' g'' | fis'' e'' d'' cis'' b' a') | g'^( fis' e' fis' g' a' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.43))
    \euterpes-bars "27.64 46.38 65.45 84.51 103.51 120.04"
    b' cis'' d'' e'' fis'' g'' | a'' b'' cis''' d''' e''' fis''') | g''( a'' b'' cis''' d''' e''') | fis'' d''( e'' fis'' g'' a'') | b''( cis''' d''') d''( e'') cis''-. | d''( a') fis'-. d'4.\fermata \bar "|."
  }
  \layout { indent = 32.45\mm short-indent = 12.17\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.75"
\markup \line { \hspace #62.26 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 33 =====
\euterpes-space "6.12"
\markup \line { \hspace #124.98 \override #'(line-width . 2.57) \justify-line { "33" } }
\noPageBreak
\euterpes-space "1.19"
\markup \line { \hspace #28.64 \fontsize #-0.5 \italic \override #'(line-width . 12.3) \justify-line { "Bien" "martelé" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "100" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.13))
    \euterpes-bars "36.19 61.64 86.59 112.14"
    \key d \major b'8-.\f b''-. fis''-. b''-. d''-. fis''-. | fis'-. ais'-. cis''-. fis''-. ais''-. fis''-. | b''-. d'''-. fis'''-. d'''-. b''-. fis''-. | g''-. b''-. d'''-. b''-. g''-. d''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.36))
    \euterpes-bars "33.46 58.23 80.75 105.52 122.76"
    e''-. g''-. fis''-. gis''-. ais''-. cis'''-. | b''-. d''-. fis''-. b'-. d''-. fis'-. | b'4-. d''8-. fis''-. b''-. d'''-. | fis'''-. d'''-. b''-. fis''-. d''-. b'-. | b''2. \bar "|."
  }
  \layout { indent = 34.57\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.89"
\markup \line { \hspace #28.33 \fontsize #-0.5 \italic \override #'(line-width . 7.3) \justify-line { "Bien" "lié" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "101" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.16))
    \euterpes-bars "28.45 46.06 62.04 76.19 93.87 112.14"
    \key d \major d'8(-\tweak extra-offset #'(-1.6 . 1.6) \p fis' e' g' fis' a') | \stemUp g'_( b' a' cis'' b' d'') \stemNeutral | cis''( e'' a'' b'' a'' g'' | fis''4) r d'' | d'''8( cis''' b'' cis''' a'' b'') | gis''( fis'' e'' d'' cis'' b' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.68))
    \euterpes-bars "25.46 37.69 54.77 72.08 91.64 106.54 122.76"
    cis'') e''( a'' e'' cis'' e'') | \stemUp a'4_( b' g'!) | fis'8_( d'') g'_( e'') a'_( fis'') \stemNeutral | b'( g'') cis''( a'') a'( g'') | fis'' d'''( a'' d''' fis'' a'' | g'') b''( e'' g'' a' cis'' | d''4) e''8^( fis'' g'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.75))
    \euterpes-bars "26.78 45.08 63.22 81.11 97.56 111.26 122.76"
    b'' cis''' d''' cis''' b'' a'' | g'' fis'' e'' d'' cis'' b') | a'( b' a' g' fis' e' | \stemUp d') fis'_( a' d'' fis'' a'') \stemNeutral | d'''4 fis'''8( d''' a'' fis'' | d''4) a'-- d''-- | d'2.\f \bar "|."
  }
  \layout { indent = 34.57\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "102" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.34))
    \euterpes-bars "31.42 51.20 71.31 91.49 112.14"
    \key d \major d'8( fis' e' g' fis' a' g' b') | a' a''( fis'' d'' g'' e'' cis'' a') | fis''( d'' a' fis' e' g' a' cis'') | d'' a'( b' fis' g' e' a' g') | fis'^( b' g' cis'' a' d'' b' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.55))
    \euterpes-bars "25.67 44.93 64.27 83.70 103.36 122.76"
    cis''( fis'' d'' g'') fis''4( e''8) r | fis''( a'' d''' fis'') e''( g'' cis''' e'') | d''( fis'' b'' d'') cis''( e'' a'' a') | b'( d'' g'' b'') a'( fis'' a'' d'') | g'( b' d'' g'') fis'( a' d'' a') | b'( g' e'' b') g''( e'' b'' d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.70))
    \euterpes-bars "25.47 43.15 60.98 78.66 94.96 112.47 122.76"
    cis''( a' e'' cis'') a''( fis'' cis''' e'') | d''( b' g'' d'' b'' g'' d''' b'' | a'') d'''( b'' g'') fis''( a'') cis''( e'') | d''( a' b' g' fis' a' d'' cis'' | d''4) e''8-- fis''-- g''-- a''-- b''-- cis'''-- | d'''-- a''( fis'' d'') a'( g' fis' e') | d'1 \bar "|."
  }
  \layout { indent = 34.57\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.78"
\markup \line { \hspace #22.41 \fontsize #-0.5 \override #'(line-width . 8.25) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "103" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.54))
    \euterpes-bars "36.65 57.21 83.45 112.14"
    \key d \major d'''8-.\f a''( fis'') a''( d'') fis''-. | a'16( b') cis''-. d''-. cis''8-- e''-- a''4-- | b''16( a'') g''-. fis''-. g''8 e''( b' cis'') | e''16( d'') cis''-. b'-. a'( b') g'-. a'-. fis'4-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.44))
    \euterpes-bars "34.82 61.83 96.64 122.76"
    fis'8-. a'( d'') a'-. a''-. fis''-. | g'-. a'( cis'') a'( a'') e''-. | fis'' a'' d'''16( cis''') b''-. a''-. gis''( fis'') e''-. dis''-. | e''8-. d''!( cis'') b'-. a'4-- |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.07))
    \euterpes-bars "45.67 84.42 122.76"
    a'16 cis''( e'') cis''( b'') cis''( a'') cis''( g'') cis''( b'') g''( | fis'') a'( d'') a'( a'') a'( g'') a'( fis'') a'( a'') fis'' | e''( fis'') g''-. a''-. g''( fis'') e''-. d''-. cis''( b' cis'' a') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.41))
    \euterpes-bars "41.52 65.01 88.65 103.17 122.76"
    d''16( cis'') d''-. e''-. fis''( d'') e''-. fis''-. g''( a'') b''-. cis'''-. | d'''8-. a''( fis'') a''( d'') fis''( | a') d''( fis') a'( a'') cis''-. | e''2.(\> | d''4)\p r r \bar "|."
  }
  \layout { indent = 34.57\mm short-indent = 10.58\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.70"
\markup \line { \hspace #61.71 \fontsize #-2 \override #'(line-width . 8.09) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 34 =====
\euterpes-space "8.77"
\markup \line { \hspace #2.96 \override #'(line-width . 2.26) \justify-line { "34" } }
\noPageBreak
\euterpes-space "2.11"
\markup \line { \hspace #42.02 \fontsize #-2 \override #'(line-width . 43.66) \justify-line { \bold \italic "TONS DE FA MAJEUR" "(A)" \bold \italic "ET DE RÉ MINEUR" "(B)" } }
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "104" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.19) (alignment-distances . (10.27)))
    \euterpes-bars "23.18 36.83 49.74 62.74 75.49 88.41 101.24 109.57"
    f'4 g' a' bes' | \noBreak c'' d'' e'' f'' | \noBreak g'' a'' bes'' c''' | \noBreak d''' e''' f''' e''' | \noBreak d''' c''' bes'' a'' | \noBreak g'' f'' e'' d'' | \noBreak c'' bes' a' g' | \noBreak f'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key f \major
    d'4 e' f' g' | a' b'! cis'' d'' | e'' f'' g'' a'' | b''! cis''' d''' c'''! | bes''! a'' g'' f'' | e'' d'' c'' bes' | a' g' f' e' | d'1 \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "105" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 3/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.56) (alignment-distances . (10.25)))
    \euterpes-bars "29.85 50.53 71.52 92.27 109.57"
    f'4 a' c'' | \noBreak f'' a'' c''' | \noBreak f''' c''' a'' | \noBreak f'' c'' a' | \noBreak f'2. \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 3/4 \key f \major
    d'4 f' a' | d'' f'' a'' | d''' a'' f'' | d'' a' f' | d'2. \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "106" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.98) (alignment-distances . (10.27)))
    \euterpes-bars "32.64 54.68 76.89 97.88 109.57"
    f'4 g'8-. a'-. bes'( c'') d''-. e''-. | \noBreak f''4 g''8-. a''-. bes''( c''') d'''-. e'''-. | \noBreak f'''4 e'''8-. d'''-. c'''( bes'') a''-. g''-. | \noBreak f''4 e''8-. d''-. c''( bes') a'-. g'-. | \noBreak f'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key f \major
    d'4 e'8 f' g' a' b'! cis'' | d''4 e''8 f'' g'' a'' b''! cis''' | d'''4 c'''!8 bes''! a'' g'' f'' e'' | d''4 c''8 bes' a' g' f' e' | d'1 \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "107" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.93) (alignment-distances . (10.25)))
    \euterpes-bars "38.52 66.67 94.73 109.57"
    \numericTimeSignature f'4 a'8-. c''-. f''-. a''-. c'''-. f'''-. | \noBreak a'4 c''8-. f''-. a''-. c'''-. f'''-. c'''-. | \noBreak a''-. f''-. c'''-. c''-. f''-. a'-. c''-. f''-. | \noBreak f'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key f \major
    \override Staff.TimeSignature.style = #'C d'8 f' a' d'' f'' a'' d''' a'' | f'' d'' a' f' a' d'' f'' a'' | d''' f''' d''' a'' f'' d'' a' f' | d'1 \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "108" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 3/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.45) (alignment-distances . (11.25)))
    \euterpes-bars "31.34 53.10 74.87 96.47 109.57"
    \stemUp f'8( a') c''-. f''-. a'( c'') \stemNeutral | \noBreak f''( a'') c''-. f''-. a''( c''') | \noBreak f'''( a''') f'''-. c'''-. a''( c''') | \noBreak a''( f'') c''-. f''-. a'( c'') | \noBreak f'2. \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 3/4 \key f \major
    d'8( f') a'-. d''-. f'( a') | d''( f'') a'-. d''-. f''( a'') | d'''( f''') d'''-. a''-. f''( a'') | \stemUp f''( d'') a'-. d''-. f'( a') \stemNeutral | d'2. \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "109" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 3/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.73) (alignment-distances . (10.31)))
    \euterpes-bars "31.38 53.12 74.79 96.37 109.57"
    f'''8( c''' a'') f''-. c''-. a'-. | \noBreak c'''( a'' f'') c''-. a'-. f'-. | \noBreak \stemUp a''( f'' c'') a'-. f'-. c'-. \stemNeutral | \noBreak f'( a' c'') f''-. a''-. c'''-. | \noBreak f'''2. \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 3/4 \key f \major
    d'''8( a'' f'') d''-. a'-. f'-. | a''( f'' d'') a'-. f'-. d'-. | f''( d'' a') f'-. d'-. f'-. | a'( d'' f'') a''-. d'''-. f'''-. | d''2.-- \bar "|."
  }
  >>
  \layout { indent = 32.72\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-0.54"
\markup \line { \hspace #59.84 \fontsize #-2 \override #'(line-width . 8.02) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 35 =====
\euterpes-space "6.50"
\markup \line { \hspace #123.74 \override #'(line-width . 2.72) \justify-line { "35" } }
\noPageBreak
\euterpes-space "2.24"
\markup \line { \hspace #41.32 \fontsize #-2 \bold \italic \override #'(line-width . 48.72) \justify-line { "EXERCICES" "MÉLODIQUES" "SUR" "CES" "DEUX" "TONALITÉS" } }
\noPageBreak
\euterpes-space "7.14"
\markup \line { \hspace #21.25 \override #'(line-width . 8.25) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "110" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.18))
    \euterpes-bars "35.43 61.29 87.55 112.03"
    \key f \major f'8(-\tweak extra-offset #'(-1.8 . 1.8) \p a' c'' f'' e'' d'' c'' d'') | bes'( c'' d'' bes' g' a' bes' g') | e'( f' g' a' c'' bes' a' g' | a'4) c''8-. f''-. a''( c''' f''') e''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.00))
    \euterpes-bars "29.43 52.39 75.34 98.37 121.79"
    d'''( c''') bes''-. a''-. bes''( g'') e''-. d''-. | cis''( e'' bes'' a'') a''( g'' e'' cis'') | e''( d'' f'' e'' d'' c''! b'! a' | \stemDown g') a'-. b'!-. c''-. \stemNeutral d''-. e''-. f''-. g''-. | a''( g'') f''-. d''-. b'!( g') f'-. d'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.31))
    \euterpes-bars "29.46 52.45 75.51 98.49 121.79"
    c'^( e' g' c'' e'' d'' c'' b'!) | c''( e'' g'' c''' e''' d''' c''' b''!) | d'''( c''' bes''!) g''-. e''-. d''( c'' bes') | a'4 \tuplet 3/2 { c''8( f'') c''-. } a''4 \tuplet 3/2 { c'''8( a'') c'''-. } | d''4 \tuplet 3/2 { fis''8( a'') fis''-. } bes''!4 \tuplet 3/2 { d'''8( bes'') d'''-. } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.85))
    \euterpes-bars "30.37 54.37 83.41 107.25 121.79"
    e''4 \tuplet 3/2 { g''8( bes'') g''-. } g'''( f''' e''' d''' | c'''4) \tuplet 3/2 { c''8( b'! c'') } ees''!( des'' aes' f') | e'-. f'-. \tuplet 3/2 { fis'( g') a'-. } \tuplet 3/2 { bes'( b'!) c''-. } \tuplet 3/2 { cis''( d'') e''-. } | f''4-- \tuplet 3/2 { a''8( f'') c''-. } a'-. f'( c' f') | f''1 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.53"
\markup \line { \hspace #21.40 \override #'(line-width . 4.82) \justify-line { "Lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "111" } {
  \time 6/8
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.04))
    \euterpes-bars "38.24 74.95 112.03"
    \key f \major d''4---\tweak extra-offset #'(-1.6 . 1.6) \p e''8-- f''8.( g''16) f''8-- | e''16( f'' g'' bes'' a'' g'') << { f''8-- a''-- d'''-- } { s8-\tweak extra-offset #'(1.7 . 1.0) _\markup \italic "cresc." s8 s16-\tweak extra-offset #'(0 . 1.0) _\markup "-" s16-\tweak extra-offset #'(0 . 1.0) _\markup "-" } >> | << { cis'''16( d''' dis''' e''') g''-. a''-. } { s8-\tweak extra-offset #'(0 . 1.0) _\markup "-" s16-\tweak extra-offset #'(0 . 1.0) _\markup "-" s8-\tweak extra-offset #'(0 . 1.0) _\markup "-" s16-\tweak extra-offset #'(0 . 1.0) _\markup "-" } >> bes''8( a'') e''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.29))
    \euterpes-bars "34.76 58.75 91.12 121.79"
    g''8( f''16 e'' d'' cis'' d''4 a'8) \breathe | a'8---\tweak extra-offset #'(-3.5 . 1.0) \mf bes'-- c''-- d'4( fis'8) | a'16( g' bes' cis'' d'' g'') bes''8.( a''16) g''8-. | a''8.( e''16 cis'' a') f''8.( d''16 a' f') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.36))
    \euterpes-bars "37.43 68.19 105.26 121.79"
    \stemUp bes'8( cis' e' d'16)[ \breathe f'( a' cis'' d'' f'')] \stemNeutral | bes''8( cis'' e'' d''16)[ \breathe f''( a'' cis''' d''' f''')] | e'''( d''' a'' f''\> d'' cis'') e''( d'' f'' d'' a' f') | d'2.\p \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.76"
\markup \line { \hspace #27.70 \fontsize #-2 \bold \italic \override #'(line-width . 73.70) \justify-line { "EXERCICES" "SUR" "LES" "INTERVALLES," "LE" "LEGATO" "ET" "DIVERSES" "ARTICULATIONS" } }
\noPageBreak
\euterpes-space "0.30"
\markup \line { \hspace #48.56 \fontsize #-4 \override #'(line-width . 33.46) \justify-line { "(RÉCAPITULATION" "EN" "DIVERSES" "TONALITÉS)" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "112" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.96))
    \euterpes-bars "28.71 49.56 70.49 91.03 112.03"
    c'8(-\tweak extra-offset #'(-1.8 . 1.8) \p e' d' f' e' g' f' a') | \stemDown g'( b' a' c'' b' d'' c'' e'') \stemNeutral | d''( f'' e'' g'' f'' a'' g'' b'') | a''( c''' b'' d''' c''' e''' b'' d''') | a''( c''' g'' b'' f'' a'' e'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.67))
    \euterpes-bars "29.11 54.22 79.34 104.37 121.79"
    d''( f'' c'' e'' b' d'' a' c'') | g'( b' f' a' e' g' d' f') | c'^( e' g' c'' e'' g'' c''' e''') | g'''^( e''' c''' g'' e'' c'' g' e' | c'4) r r2^\markup "FIN" \bar "|." |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.46))
    \euterpes-bars "27.38 50.84 74.39 97.86 121.79"
    a'8( d'') b'-. e''-. c''( fis'') d''-. gis''-. | e''( a'') fis''-. b''-. gis''( c''') a''-. d'''-. | b''( e''') c'''-. fis'''-. d'''( b'') c'''-. a''-. | b''( gis'') a''-. fis''-. gis''( e'') fis''-. gis''-. | a''( a''') e'''-. c'''-. a''( e'') c''-. e''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.55))
    \euterpes-bars "24.64 50.36 74.07 97.78 121.79"
    a'4.( \stemUp b'8 \stemNeutral c'' bes' a' g') \bar "||" \key f \major f'( c'' g' d'') a'( e'' bes' f'') | c''( g'' d'' a'') e''( bes'') a''-. f''-. | c'''( d''' g'' bes'') a''( c''' f'' a'') | g''( bes'' d'' f'' e'') c'''( bes'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.15))
    \euterpes-bars "29.90 53.44 76.73 100.36 121.79"
    f''( a') e''-. d''-. c''( e') c''-. bes'-. | a'( c'') bes'-. g'-. d'( f' e' g') | f'( a' c'' f'' a'' c''' f''' a'') | d'''( g'') bes''( d'') g''( bes') d''-. e''-. | f''( f''') c'''-. a''-. f''4-. r_\markup "D.C." \bar "||" \key c \major
  }
  \layout { indent = 34.39\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-3.98"
\markup \line { \hspace #62.26 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 36 =====
\euterpes-space "6.66"
\markup \line { \hspace #3.81 \override #'(line-width . 2.49) \justify-line { "36" } }
\noPageBreak
\euterpes-space "1.72"
\markup \line { \hspace #37.51 \fontsize #-2 \override #'(line-width . 51.52) \justify-line { \bold \italic "TONS DE SI BÉMOL MAJEUR" "(A)" \bold \italic "ET DE SOL MINEUR" "(B)" } }
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "113" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key bes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.06) (alignment-distances . (10.74)))
    \euterpes-bars "23.38 36.46 49.63 62.63 75.56 88.64 101.81 109.77"
    bes'4 c'' d'' ees'' | \noBreak f'' g'' a'' bes'' | \noBreak c''' d''' ees''' f''' | \noBreak g''' a''' bes''' a''' | \noBreak g''' f''' ees''' d''' | \noBreak c''' bes'' a'' g'' | \noBreak f'' ees'' d'' c'' | \noBreak bes'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key bes \major
    g'4 a' bes' c'' | d'' e''! fis'' g'' | a'' bes'' c''' d''' | e'''! fis''' g''' f'''! | ees'''! d''' c''' bes'' | a'' g'' f'' ees'' | d'' c'' bes' a' | g'1 \bar "|."
  }
  >>
  \layout { indent = 30.51\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "114" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key bes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.95) (alignment-distances . (10.62)))
    \euterpes-bars "30.95 51.94 73.10 94.09 109.77"
    bes'4 d' f' bes' | \noBreak d'' f'' bes'' d''' | \noBreak f''' d''' bes'' f'' | \noBreak d'' bes' f' d' | \noBreak bes'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key bes \major
    g'4 bes' d'' g'' | bes'' d''' g''' d''' | bes'' g'' d'' bes' | g' d'' d' d'' | g'1 \bar "|."
  }
  >>
  \layout { indent = 30.51\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "115" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key bes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.85) (alignment-distances . (10.62)))
    \euterpes-bars "37.25 66.48 95.54 109.77"
    bes'4 d'8-. f'-. bes'( d'') f''-. bes''-. | \noBreak d'''4 f'''8-. d'''-. bes''( f'') d''-. bes'-. | \noBreak f'( bes') d''-. f''-. bes''-. d'''-. f'''4-. | \noBreak bes'1 \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key bes \major
    g'4 bes'8-. d''-. g''( bes'') d'''-. bes''-. | g''( d'') g''-. bes''-. d'''( g''') d'''-. bes''-. | g''( d'') bes'-. g'-. d'( g') bes'-. d''-. | g''1 \bar "|."
  }
  >>
  \layout { indent = 30.51\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \line { \bold \fontsize #3 "116" \hspace #1.5 \fontsize #-4 "A" } } {
  \time 4/4 \key bes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.11) (alignment-distances . (10.82)))
    \euterpes-bars "34.75 61.27 87.88 109.77"
    bes'4 c''8-. d''-. ees''( f'') g''-. a''-. | \noBreak bes''( c''') d'''-. ees'''-. f'''4 ees'''8-. d'''-. | \noBreak c'''( bes'') a''-. g''-. f''( ees'') d''-. c''-. | \noBreak bes'( d'') f''-. bes''-. bes'2-- \bar "|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "B" } {
  \time 4/4 \key bes \major
    g'4 a'8-. bes'-. c''( d'') e''!-. fis''-. | g''4 a''8-. bes''-. c'''( d''') e'''!-. fis'''-. | g'''4 f'''!8-. ees'''!-. d'''( c''') bes''-. a''-. | g''( d'') bes'-. g'-. g''2-- \bar "|."
  }
  >>
  \layout { indent = 30.51\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.7"
\markup \line { \hspace #37.98 \fontsize #-2 \bold \italic \override #'(line-width . 49.03) \justify-line { "EXERCICES" "MÉLODIQUES" "SUR" "CES" "DEUX" "TONALITÉS" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "117" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.56))
    \euterpes-bars "30.59 50.39 70.03 89.91 109.77"
    \key bes \major bes'8( c'' d'' ees'' f'' g'' | a'' bes'' c''' d''' ees''' f''') | d''( ees'' f'' g'' a'' bes'' | c''' d''' ees''' f''' g''' a''') | f''( bes'' a'' g'' f'' ees'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.22))
    \euterpes-bars "25.17 42.07 58.81 75.94 92.76 109.75 120.47"
    d'') g''( f'' ees'' d'' c'') | bes'( c'' d'' ees'' f'' g'') | a'( bes' c'' d'' ees'' f'') | g'( a' bes' c'' d'' ees'') | f'^( g' a' bes' c'' d'' | ees'' d'' ees'' f'' g'' a'') | bes''2. \bar "|."
  }
  \layout { indent = 30.51\mm short-indent = 6.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "118" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.73))
    \euterpes-bars "28.01 44.65 61.13 77.93 94.33 110.94"
    \key bes \major g''8-.-\tweak extra-offset #'(-1.7 . 1.2) \f d'''( bes'') g''-. d''-. bes''( | g'') d''-. bes'-. g''( d'') bes'-. | g'-. d''( bes') g'-. d''-. d'-. | g'( bes') d''-. g''-. bes''-. d'''-. | ees'''( c''') g''-. ees''-. c''-. g'-. | g'( bes' d'') g''-. bes''-. d'''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.47))
    \euterpes-bars "25.29 41.68 58.24 74.79 91.18 107.81 120.47"
    g'( bes') ees''-. g''-. bes''-. ees'''-. | g'''( ees''') bes''-. g''-. ees''-. bes'-. | ees'''( bes'') g''-. ees''-. bes'-. g'-. | g'-. d''( bes') g'-. d''-. d'-. | g'-. g'''( d''') bes''-. g''-. d''-. | bes''( g'') d''-. bes'-. d''-. g''-. | g'2. \bar "|."
  }
  \layout { indent = 27.87\mm short-indent = 6.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.76"
\markup \line { \hspace #58.60 \fontsize #-2 \override #'(line-width . 8.02) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 37 =====
\euterpes-space "8.30"
\markup \line { \hspace #125.37 \override #'(line-width . 2.49) \justify-line { "37" } }
\noPageBreak
\euterpes-space "2.19"
\markup \line { \hspace #23.04 \override #'(line-width . 8.02) \justify-line { "Modéré" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "119" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.74))
    \euterpes-bars "26.83 43.72 60.77 77.58 94.56 111.87"
    \key bes \major bes'8(-\tweak extra-offset #'(-1.8 . 1.4) \f c'' d'' ees'' f'') bes''-. | f'( g' a' bes' c'') ees''-. | d''( bes') f''( d'') bes''( f'') | g''( ees'') bes''( g'') ees''( g'') | f'' bes''( d''') c'''( bes'') a''( | g'') f''( ees'') d''( c'') bes'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.16))
    \euterpes-bars "25.46 37.48 53.05 68.78 86.28 103.79 121.64"
    f'') e''!( f'') c''-. a'-. c''-. | f'4-- r r | g'8-. bes'( ees'') g''-. bes''4-- | bes''8-. f''( d'') bes'-. f'4-- | a'8 c''( f'') a''-. c'''-. ees'''-. | d''' a''( bes'') f''( d'') bes' | g'' ees''( c'') b'!( c'') g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.45))
    \euterpes-bars "24.84 41.88 58.77 75.48 92.37 109.33 121.64"
    f'' d''( bes') a'( bes') f'' | ees''( d'') c''-. bes'-. c''( a') | bes'-. c''( d'') ees''( f'') bes''-. | d''-. ees''( f'') a''( bes'') d'''-. | f''-. a''( bes'') c'''( d''') f''' | d'''( bes'') f''-. bes''-. d''-. f''-. | bes'4-- r r \bar "|."
  }
  \layout { indent = 36.86\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.36"
\markup \line { \hspace #23.19 \override #'(line-width . 8.2) \justify-line { "Pas" "vite" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "120" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.69))
    \euterpes-bars "30.15 50.69 70.92 91.38 111.87"
    \key bes \major bes'8(-\tweak extra-offset #'(-1.8 . 1.4) \p d'' f'' d'' f'' d'') | d''( c'' ees'' c'' a' f') | bes'( d'' f' d'' bes'' d'') | c''( ees'' f' ees'' c''' ees'') | d''^( bes'' c'' a'' bes' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.22))
    \euterpes-bars "26.91 45.74 64.64 83.63 102.54 121.64"
    a' f'' g' ees'' f' d'') | cis''( e''! a') bes''-- a''-- g''-- | f''-- d''( f''' d''' a'' f'') | bes'' bes'( g'' ees''! f'' d'') | cis''( bes'' a' g'' e''! cis'') | d''( fis'' e''! g'' fis'' a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.81))
    \euterpes-bars "30.61 53.13 75.91 98.60 121.64"
    g''( b''! e'''! fis''' e''' d''' | cis''') a'( cis''' b''! a'' g'' | fis'') d'''( e''! cis''' d'' b''! | cis'' a'' b'! g'' a' fis'' | g') b'!( e''! fis'' e'' d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.96))
    \euterpes-bars "26.89 45.79 64.85 83.67 102.64 121.64"
    cis'') e''!( b''! a'' b'' g'') | fis''( d'' f''! ees''! c'' a') | bes' d''( f'' d''' f'' d''') | d'''( c''' ees''' c''' a'' f'') | bes''( d''' f' d'' bes'') d''-. | c''-. ees''( f' ees'' c''') ees''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.48))
    \euterpes-bars "28.00 48.10 67.87 87.64 107.50 121.64"
    d'' f''( f''' d''' bes'' f'') | aes''( ges'' ces''' ees'' ges'' ges') | f'( d'' bes' g''! f'' d''' | f''') c''( ees'' c''' f' a') | bes'( f'' d'' bes'' f'' d''') | bes'2. \bar "|."
  }
  \layout { indent = 36.86\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.6"
\markup \line { \hspace #22.57 \override #'(line-width . 20.6) \justify-line { "Pas" "vite" "et" "bien" "lié" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "121" } {
  \time 3/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.36))
    \euterpes-bars "50.22 80.07 111.87"
    \key bes \major \stemDown g'16^(-\tweak extra-offset #'(-1.8 . 1.4) \p bes' a' c'' \stemNeutral bes' d'' c'' ees'' d''\< g'' bes'' d''') | c'''8( bes'' a'' bes''\! g'' a'' | fis''16 d'' a' fis') d'4^( d''8) r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.80))
    \euterpes-bars "45.35 82.55 121.64"
    ees''16( d'' c'' bes') bes'( a' c'' bes') a'8( ees''16) r | d''16( c'' bes' a') \stemDown a'^( g' bes' c'') \stemNeutral d''8( bes''16) r | ees'''16(\f bes'') g''-. ees''-. bes''( g'') ees''-. bes'-. g''( ees'') bes'-. g'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.89))
    \euterpes-bars "31.19 56.49 84.94 121.64"
    ees''8-- d''-- cis''4( d'') | \tuplet 3/2 { d''8-- c''!-- bes'-- } a'4( \stemUp bes') \stemNeutral | \tuplet 3/2 { c''8(\> d'') ees''-. } \tuplet 3/2 { g'8( aes') g'-. } fis'4 | \stemDown g'16^(-\tweak extra-offset #'(-2.2 . 1.0) \p bes' a' c'' \stemNeutral bes' d'' c'' ees'' d''8 d'''16) r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.97))
    \euterpes-bars "39.70 70.53 99.66 121.64"
    g''16( bes'' a'' c''' bes'' d''' c''' ees''' d''' c''') a''-. fis''-. | g''( d''') bes''-. g''-. d''( bes'') g''-. d''-. bes'( g'') d''-. bes'-. | g'8-. a'16-.\< bes'-. c''-. d''-. e''!-. fis''-. g''-. a''-. bes''-. c'''-. | d'''-. e'''!-. fis'''-. g'''-. g''4-.\f r \bar "|."
  }
  \layout { indent = 36.86\mm short-indent = 14.81\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-1.75"
\markup \line { \hspace #63.81 \fontsize #-2 \override #'(line-width . 8.02) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 38 =====
\euterpes-space "2.52"
\markup \line { \hspace #0.00 \override #'(line-width . 2.02) \justify-line { "38" } }
\noPageBreak
\euterpes-space "5.29"
\markup \line { \hspace #24.12 \sans \fontsize #1.5 \bold \override #'(line-width . 76.73) \justify-line { "GAMMES" "DANS" "TOUS" "LES" "TONS" "MAJEURS" "ET" "MINEURS" } }
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key c \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.05) (alignment-distances . (11.74)))
    \euterpes-bars "16.82 28.01 37.99 51.19 61.25 71.14 81.12 86.93 97.08 104.89 112.45 120.34 126.15"
    c'4-\tweak extra-offset #'(-12.73 . -5.03) ^\markup \sans \fontsize #-3 \column { "DO" "MAJ" } d' e' f' | \noBreak g' a' b' c'' | \noBreak d'' e'' f'' g'' | \noBreak a'' b'' c''' b'' | \noBreak a'' g'' f'' e'' | \noBreak d'' c'' b' a' | \noBreak g' f' e' d' | \noBreak c'1 \bar "||" \noBreak \time 3/4 c'4^\markup \sans \fontsize #-4 "ARPÈGES" e' g' | \noBreak c'' e'' g'' | \noBreak c''' g'' e'' | \noBreak c'' g' e' | \noBreak c'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key c \major
    a'4-\tweak extra-offset #'(-12.69 . -5.02) ^\markup \sans \fontsize #-3 \column { "LA" "MIN" } b' c'' d'' | e'' fis'' gis'' a'' | b'' c''' d''' e''' | fis''' gis''' a''' g''' | f'''! e''' d''' c''' | b'' a'' g'' f'' | e'' d'' c'' b' | a'1 \bar "||" \time 3/4 a'4 c'' e'' | a'' c''' e''' | a''' e''' c''' | a'' e'' c'' | a'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key f \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.47) (alignment-distances . (10.56)))
    \euterpes-bars "18.06 28.71 38.16 50.97 60.25 69.52 79.20 84.22 94.87 103.02 111.32 119.72 126.15"
    f'4-\tweak extra-offset #'(-14.52 . -4.98) ^\markup \sans \fontsize #-3 \column { "FA" "MAJ" } g' a' bes' | \noBreak c'' d'' e'' f'' | \noBreak g'' a'' bes'' c''' | \noBreak d''' e''' f''' e''' | \noBreak d''' c''' bes'' a'' | \noBreak g'' f'' e'' d'' | \noBreak c'' bes' a' g' | \noBreak f'1 \bar "||" \noBreak \time 3/4 f'4 a' c'' | \noBreak f'' a'' c''' | \noBreak f''' c''' a'' | \noBreak f'' c'' a' | \noBreak f'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key f \major
    d'4-\tweak extra-offset #'(-14.49 . -5.04) ^\markup \sans \fontsize #-3 \column { "RÉ" "MIN" } e' f' g' | a' b' cis'' d'' | e'' f'' g'' a'' | b'' cis''' d''' c''' | bes''! a'' g'' f'' | e'' d'' c'' bes' | a' g' f' e' | d'1 \bar "||" \time 3/4 d'4 f' a' | d'' f'' a'' | d''' a'' f'' | d'' a' f' | d'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key bes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.90) (alignment-distances . (11.98)))
    \euterpes-bars "19.29 29.46 38.91 51.41 61.10 70.71 79.83 84.77 95.27 103.50 111.90 119.98 126.15"
    bes'4-\tweak extra-offset #'(-15.50 . -4.01) ^\markup \sans \fontsize #-3 \column { "SI♭" "MAJ." } c'' d'' ees'' | \noBreak f'' g'' a'' bes'' | \noBreak c''' d''' ees''' f''' | \noBreak g''' a''' bes''' a''' | \noBreak g''' f''' ees''' d''' | \noBreak c''' bes'' a'' g'' | \noBreak f'' ees'' d'' c'' | \noBreak bes'1 \bar "||" \noBreak \time 3/4 bes'4 d'' f'' | \noBreak bes'' d''' f''' | \noBreak bes''' f''' d''' | \noBreak bes'' f'' d'' | \noBreak bes'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key bes \major
    g'4-\tweak extra-offset #'(-15.47 . -4.98) ^\markup \sans \fontsize #-3 \column { "SOL" "MIN" } a' bes' c'' | d'' e'' fis'' g'' | a'' bes'' c''' d''' | e''' fis''' g''' f''' | ees'''! d''' c''' bes'' | a'' g'' f'' ees'' | d'' c'' bes' a' | g'1 \bar "||" \time 3/4 g'4 bes' d'' | g'' bes'' d''' | g''' d''' bes'' | g'' d'' bes' | g'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key ees \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.20) (alignment-distances . (10.31)))
    \euterpes-bars "19.38 29.73 39.10 51.29 60.51 70.21 79.57 84.76 95.51 103.76 112.01 120.16 126.15"
    ees'4-\tweak extra-offset #'(-16.49 . -5.02) ^\markup \sans \fontsize #-3 \column { "MI♭" "MAJ." } f' g' aes' | \noBreak bes' c'' d'' ees'' | \noBreak f'' g'' aes'' bes'' | \noBreak c''' d''' ees''' d''' | \noBreak c''' bes'' aes'' g'' | \noBreak f'' ees'' d'' c'' | \noBreak bes' aes' g' f' | \noBreak ees'1 \bar "||" \noBreak \time 3/4 ees'4 g' bes' | \noBreak ees'' g'' bes'' | \noBreak ees''' bes'' g'' | \noBreak ees'' bes' g' | \noBreak ees'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key ees \major
    c'4-\tweak extra-offset #'(-16.45 . -5.04) ^\markup \sans \fontsize #-3 \column { "DO" "MIN" } d' ees' f' | g' a' b' c'' | d'' ees'' f'' g'' | a'' b'' c''' bes'' | aes''! g'' f'' ees'' | d'' c'' bes' aes' | g' f' ees' d' | c'1 \bar "||" \time 3/4 c'4 ees' g' | c'' ees'' g'' | c''' g'' ees'' | c'' g' ees' | c'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key aes \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.52) (alignment-distances . (11.42)))
    \euterpes-bars "20.96 31.71 41.16 53.77 63.38 72.92 82.22 86.36 97.03 104.95 112.88 120.96 126.15"
    aes'4-\tweak extra-offset #'(-17.50 . -4.99) ^\markup \sans \fontsize #-3 \column { "LA♭" "MAJ" } bes' c'' des'' | \noBreak ees'' f'' g'' aes'' | \noBreak bes'' c''' des''' ees''' | \noBreak f''' g''' aes''' g''' | \noBreak f''' ees''' des''' c''' | \noBreak bes'' aes'' g'' f'' | \noBreak ees'' des'' c'' bes' | \noBreak aes'1 \bar "||" \noBreak \time 3/4 aes'4 c'' ees'' | \noBreak aes'' c''' ees''' | \noBreak aes''' ees''' c''' | \noBreak aes'' ees'' c'' | \noBreak aes'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key aes \major
    f'4-\tweak extra-offset #'(-17.47 . -5.02) ^\markup \sans \fontsize #-3 \column { "FA" "MIN" } g' aes' bes' | c'' d'' e'' f'' | g'' aes'' bes'' c''' | d''' e''' f''' ees''' | des'''! c''' bes'' aes'' | g'' f'' ees'' des'' | c'' bes' aes' g' | f'1 \bar "||" \time 3/4 f'4 aes' c'' | f'' aes'' c''' | f''' c''' aes'' | f'' c'' aes' | f'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key des \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.90) (alignment-distances . (12.81)))
    \euterpes-bars "21.60 32.38 41.86 54.24 63.63 73.03 82.68 86.91 96.79 104.90 112.59 120.37 126.15"
    des'4-\tweak extra-offset #'(-18.53 . -4.99) ^\markup \sans \fontsize #-3 \column { "RÉ♭" "MAJ" } ees' f' ges' | \noBreak aes' bes' c'' des'' | \noBreak ees'' f'' ges'' aes'' | \noBreak bes'' c''' des''' c''' | \noBreak bes''! aes'' ges'' f'' | \noBreak ees'' des'' c'' bes' | \noBreak aes' ges' f' ees' | \noBreak des'1 \bar "||" \noBreak \time 3/4 des'4 f' aes' | \noBreak des'' f'' aes'' | \noBreak des''' aes'' f'' | \noBreak des'' aes' f' | \noBreak des'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key des \major
    bes'4-\tweak extra-offset #'(-18.50 . -5.02) ^\markup \sans \fontsize #-3 \column { "SI♭" "MIN" } c'' des'' ees'' | f'' g'' a'' bes'' | c''' des''' ees''' f''' | g''' a''' bes''' aes''' | ges'''! f''' ees''' des''' | c''' bes'' aes'' ges'' | f'' ees'' des'' c'' | bes'1 \bar "||" \time 3/4 bes'4 des'' f'' | bes'' des''' f''' | bes''' f''' des''' | bes'' f'' des'' | bes'2. \bar "|."
  }
  >>
  \layout { indent = 8.99\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #60.47 \fontsize #-2 \override #'(line-width . 7.94) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 39 =====
\euterpes-space "1.50"
\markup \line { \hspace #129.88 \override #'(line-width . 1.09) \justify-line { "39" } }
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key ges \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.73) (alignment-distances . (12.45)))
    \euterpes-bars "22.67 33.26 42.72 54.66 63.88 72.85 82.54 87.89 97.76 105.60 113.51 121.60 125.65"
    ges'4-\tweak extra-offset #'(-19.53 . -5.04) ^\markup \sans \fontsize #-3 \column { "SOL♭" "MAJ" } aes' bes' ces'' | \noBreak des'' ees'' f'' ges'' | \noBreak aes'' bes'' ces''' des''' | \noBreak ees''' f''' ges''' f''' | \noBreak ees''' des''' ces''' bes'' | \noBreak aes'' ges'' f'' ees'' | \noBreak des'' ces'' bes' aes' | \noBreak ges'1 \bar "||" \noBreak \time 3/4 ges'4 bes' des'' | \noBreak ges'' bes'' des''' | \noBreak ges''' des''' bes'' | \noBreak ges'' des'' bes' | \noBreak ges'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key ges \major
    ees'4-\tweak extra-offset #'(-19.49 . -5.02) ^\markup \sans \fontsize #-3 \column { "MI♭" "MIN." } f' ges' aes' | bes' c'' d'' ees'' | f'' ges'' aes'' bes'' | c''' d''' ees''' des''' | ces'''! bes'' aes'' ges'' | f'' ees'' des'' ces'' | bes' aes' ges' f' | ees'1 \bar "||" \time 3/4 ees'4 ges' bes' | ees'' ges'' bes'' | ees''' bes'' ges'' | ees'' bes' ges' | ees'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key b \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.05) (alignment-distances . (12.98)))
    \euterpes-bars "21.85 32.51 41.89 54.15 63.59 72.57 82.25 87.68 97.94 105.78 113.69 121.28 125.65"
    b'4-\tweak extra-offset #'(-18.52 . -5.03) ^\markup \sans \fontsize #-3 \column { "SI♮" "MAJ." } cis'' dis'' e'' | \noBreak fis'' gis'' ais'' b'' | \noBreak cis''' dis''' e''' fis''' | \noBreak gis''' ais''' b''' ais''' | \noBreak gis''' fis''' e''' dis''' | \noBreak cis''' b'' ais'' gis'' | \noBreak fis'' e'' dis'' cis'' | \noBreak b'1 \bar "||" \noBreak \time 3/4 b'4 dis'' fis'' | \noBreak b'' dis''' fis''' | \noBreak b''' fis''' dis''' | \noBreak b'' fis'' dis'' | \noBreak b'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key b \major
    gis'4-\tweak extra-offset #'(-18.48 . -5.03) ^\markup \sans \fontsize #-3 \column { "SOL♯" "MIN" } ais' b' cis'' | dis'' eis'' fisis'' gis'' | ais'' b'' cis''' dis''' | eis''' fisis''' gis''' fis''' | e'''! dis''' cis''' b'' | ais'' gis'' fis'' e'' | dis'' cis'' b' ais' | gis'1 \bar "||" \time 3/4 gis'4 b' dis'' | gis'' b'' dis''' | gis''' dis''' b'' | gis'' dis'' b' | gis'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key e \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.20) (alignment-distances . (11.46)))
    \euterpes-bars "20.91 31.73 41.74 54.16 63.45 72.57 81.78 86.32 97.62 105.21 112.96 121.04 125.65"
    e'4-\tweak extra-offset #'(-17.48 . -5.03) ^\markup \sans \fontsize #-3 \column { "MI" "MAJ" } fis' gis' a' | \noBreak b' cis'' dis'' e'' | \noBreak fis'' gis'' a'' b'' | \noBreak cis''' dis''' e''' dis''' | \noBreak cis''' b'' a'' gis'' | \noBreak fis'' e'' dis'' cis'' | \noBreak b' a' gis' fis' | \noBreak e'1 \bar "||" \noBreak \time 3/4 e'4 gis' b' | \noBreak e'' gis'' b'' | \noBreak e''' b'' gis'' | \noBreak e'' b' gis' | \noBreak e'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key e \major
    cis'4-\tweak extra-offset #'(-17.44 . -5.03) ^\markup \sans \fontsize #-3 \column { "DO♯" "MIN" } dis' e' fis' | gis' ais' bis' cis'' | dis'' e'' fis'' gis'' | ais'' bis'' cis''' b'' | a''! gis'' fis'' e'' | dis'' cis'' b' a' | gis' fis' e' dis' | cis'1 \bar "||" \time 3/4 cis'4 e' gis' | cis'' e'' gis'' | cis''' gis'' e'' | cis'' gis' e' | cis'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key a \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.95) (alignment-distances . (12.04)))
    \euterpes-bars "20.35 31.39 40.43 52.99 62.02 71.12 80.80 86.14 97.02 105.08 112.66 120.56 125.65"
    a'4-\tweak extra-offset #'(-16.49 . -5.02) ^\markup \sans \fontsize #-3 \column { "LA" "MAJ" } b' cis'' d'' | \noBreak e'' fis'' gis'' a'' | \noBreak b'' cis''' d''' e''' | \noBreak fis''' gis''' a''' gis''' | \noBreak fis''' e''' d''' cis''' | \noBreak b'' a'' gis'' fis'' | \noBreak e'' d'' cis'' b' | \noBreak a'1 \bar "||" \noBreak \time 3/4 a'4 cis'' e'' | \noBreak a'' cis''' e''' | \noBreak a''' e''' cis''' | \noBreak a'' e'' cis'' | \noBreak a'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key a \major
    fis'4-\tweak extra-offset #'(-16.45 . -4.99) ^\markup \sans \fontsize #-3 \column { "FA♯" "MIN" } gis' a' b' | cis'' dis'' eis'' fis'' | gis'' a'' b'' cis''' | dis''' eis''' fis''' e''' | d'''! cis''' b'' a'' | gis'' fis'' e'' d'' | cis'' b' a' gis' | fis'1 \bar "||" \time 3/4 fis'4 a' cis'' | fis'' a'' cis''' | fis''' cis''' a'' | fis'' cis'' a' | fis'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key d \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.20) (alignment-distances . (13.69)))
    \euterpes-bars "19.22 30.10 39.78 51.86 61.54 71.12 80.97 85.98 96.86 104.92 112.58 120.80 125.65"
    d'4-\tweak extra-offset #'(-15.49 . -5.03) ^\markup \sans \fontsize #-3 \column { "RÉ" "MAJ" } e' fis' g' | \noBreak a' b' cis'' d'' | \noBreak e'' fis'' g'' a'' | \noBreak b'' cis''' d''' cis''' | \noBreak b'' a'' g'' fis'' | \noBreak e'' d'' cis'' b' | \noBreak a' g' fis' e' | \noBreak d'1 \bar "||" \noBreak \time 3/4 d'4 fis' a' | \noBreak d'' fis'' a'' | \noBreak d''' a'' fis'' | \noBreak d'' a' fis' | \noBreak d'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key d \major
    b'4-\tweak extra-offset #'(-15.45 . -4.02) ^\markup \sans \fontsize #-3 \column { "SI" "MIN" } cis'' d'' e'' | fis'' gis'' ais'' b'' | cis''' d''' e''' fis''' | gis''' ais''' b''' a''' | g'''! fis''' e''' d''' | cis''' b'' a'' g'' | fis'' e'' d'' cis'' | b'1 \bar "||" \time 3/4 b'4 d'' fis'' | b'' d''' fis''' | b''' fis''' d''' | b'' fis'' d'' | b'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4 \key g \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.79) (alignment-distances . (12.05)))
    \euterpes-bars "18.83 29.56 38.91 50.84 60.13 69.00 78.52 83.93 95.63 103.78 111.85 120.32 125.65"
    g'4-\tweak extra-offset #'(-14.50 . -5.05) ^\markup \sans \fontsize #-3 \column { "SOL" "MAJ" } a' b' c'' | \noBreak d'' e'' fis'' g'' | \noBreak a'' b'' c''' d''' | \noBreak e''' fis''' g''' fis''' | \noBreak e''' d''' c''' b'' | \noBreak a'' g'' fis'' e'' | \noBreak d'' c'' b' a' | \noBreak g'1 \bar "||" \noBreak \time 3/4 g'4 b' d'' | \noBreak g'' b'' d''' | \noBreak g''' d''' b'' | \noBreak g'' d'' b' | \noBreak g'2. \bar "|."
  }
  \new Staff {
  \time 4/4 \key g \major
    e'4-\tweak extra-offset #'(-14.46 . -5.01) ^\markup \sans \fontsize #-3 \column { "MI" "MIN" } fis' g' a' | b' cis'' dis'' e'' | fis'' g'' a'' b'' | cis''' dis''' e''' d''' | c'''! b'' a'' g'' | fis'' e'' d'' c'' | b' a' g' fis' | e'1 \bar "||" \time 3/4 e'4 g' b' | e'' g'' b'' | e''' b'' g'' | e'' b' g' | e'2. \bar "|."
  }
  >>
  \layout { indent = 12.08\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.54"
\markup \line { \hspace #62.41 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 40 =====
\euterpes-space "8.45"
\markup \line { \hspace #4.20 \override #'(line-width . 2.41) \justify-line { "40" } }
\noPageBreak
\euterpes-space "-1.59"
\markup \line { \hspace #39.84 \fontsize #-2 \bold \italic \override #'(line-width . 48.95) \justify-line { "EXERCICES" "SUR" "LES" "GAMMES" "DANS" "TOUS" "LES" "TONS" } }
\noPageBreak
\euterpes-space "0.89"
\markup \line { \hspace #18.68 \sans \fontsize #-5 \bold \override #'(line-width . 5.06) \justify-line { "UT" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "122" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.82))
    \euterpes-bars "22.95 40.51 57.84 75.41 92.81 110.81"
    \key c \major c''4 d''8 e'' f'' g'' a'' b'' | c''' b'' a'' g'' f'' e'' d'' c'' | b' c'' d'' e'' f'' g'' a'' b'' | a'' g'' f'' e'' d'' c'' b' a' | \stemDown g' a' b' c'' \stemNeutral d'' e'' f'' g'' | f'' e'' d'' c'' b' a' g' f' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.20))
    \euterpes-bars "24.06 43.90 63.90 83.91 104.15 120.58"
    e' f' g' a' b' c'' d'' e'' | d'' c'' b' a' g' f' e' d' | c' d' e' f' g' a' b' c'' | d'' e'' f'' g'' a'' b'' c''' b'' | a'' g'' f'' e'' d'' c'' b' a' | g' f' e' d' c'2 \bar "|."
  }
  \layout { indent = 33.33\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.33"
\markup \line { \hspace #18.75 \sans \fontsize #-5 \bold \override #'(line-width . 5.06) \justify-line { "LA" "MIN." } }
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "123" } {
  \time 4/4 \key c \major
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.36) (alignment-distances . (9.14)))
    \euterpes-bars "26.39 47.38 68.53 89.22 110.81"
    a''4 b''8 c''' d''' \once \override TextSpanner.bound-details.left.text = "┌" e'''\startTextSpan fis'''^\markup "☆" gis''' |
  a'''\stopTextSpan g'''! f'''! e''' d''' c''' b'' a'' | gis'' a'' b'' c''' d''' e''' f''' g'''! | f''' e''' d''' c''' b'' a'' g'' f'' | e'' fis'' gis'' a'' b'' c''' d''' e''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.18) (alignment-distances . (9.93)))
    \euterpes-bars "29.47 54.53 79.75 103.28 120.58"
    d''' c''' b'' a'' g''! f'' e'' d'' | c'' d'' e'' fis'' gis'' a'' b'' c''' | b'' a'' g''! f''! e'' d'' c'' b' | a'4 b'8 c'' d'' e'' fis'' gis'' | a''4 r r2 \bar "|."
  }
  \new Staff \with { fontSize = #-2.15 \override StaffSymbol.staff-space = #(magstep -2.15) } {
  \time 4/4 \key c \major
    a'4 b'8 c'' d'' e'' fis'' gis'' | a'' g''! f''! e'' d'' c'' b' a' | gis' a' b' c'' d'' e'' f'' g''! | f'' e'' d'' c'' b' a' g' f' | e' fis' gis' a' b' c'' d'' e'' |
    d'' c'' b' a' g'! f' e' d' | c' d' e' fis' gis' a' b' c'' | b' a' g'! f'! e' d'' c'' b' | a'4 b'8 c'' d'' e'' fis'' gis'' | a''4 r r2 \bar "|."
  }
  >>
  \layout { indent = 33.33\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.27"
\markup \line { \hspace #5.45 \override #'(line-width . 120.08) \justify-line { "★" \concat { \italic "NOTA" ":" } "Ce" "passage" "du" "Mi" "au" "La" "de" "la" "3ᵉ" "Octave" "étant" "très" "difficile," "il" "sera" "préférable" "de" "travailler" "cette" "gamme," "d’a-" } }
\noPageBreak
\euterpes-space "-0.15"
\markup \line { \hspace #5.29 \override #'(line-width . 26.30) \justify-line { "bord" "à" "l’octave" "inférieure." } }
\noPageBreak
\euterpes-space "4.68"
\markup \line { \hspace #19.22 \sans \fontsize #-5 \bold \override #'(line-width . 4.90) \justify-line { "FA" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "124" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.30))
    \euterpes-bars "25.54 42.56 59.50 76.50 93.60 110.81"
    \key f \major f''4 g''8 a'' bes'' c''' d''' e''' | f''' e''' d''' c''' bes'' a'' g'' f'' | e'' f'' g'' a'' bes'' c''' d''' e''' | d''' c''' bes'' a'' g'' f'' e'' d'' | c'' d'' e'' f'' g'' a'' bes'' c''' | bes'' a'' g'' f'' e'' d'' c'' bes' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.90))
    \euterpes-bars "26.90 46.43 65.81 85.42 105.20 120.58"
    a' bes' c'' d'' e'' f'' g'' a'' | g'' f'' e'' d'' \stemDown c'' bes' a' g' \stemNeutral | f' g' a' bes' c'' d'' e'' f'' | g'' a'' bes'' c''' d''' e''' f''' e''' | d''' c''' bes'' a'' g'' f'' e'' d'' | c'' bes' a' g' f'2 \bar "|."
  }
  \layout { indent = 33.33\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.89"
\markup \line { \hspace #19.30 \sans \fontsize #-5 \bold \override #'(line-width . 4.98) \justify-line { "RÉ" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "125" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.97))
    \euterpes-bars "28.32 48.87 69.43 89.81 110.81"
    \key f \major d''4 e''8 f'' g'' a'' b'' cis''' | d''' c'''! bes''! a'' g'' f'' e'' d'' | cis'' d'' e'' f'' g'' a'' bes'' c'''! | bes'' a'' g'' f'' e'' d'' c'' bes' | a' b' cis'' d'' e'' f'' g'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.62))
    \euterpes-bars "31.87 56.20 80.68 103.47 120.58"
    g'' f'' e'' d'' c''! bes'! a' g' | f' g' a' b' cis'' d'' e'' f'' | e'' d'' c''! bes'! a' g' f' e' | d'4 e'8 f' g' a' b' cis'' | d''4 r r2 \bar "|."
  }
  \layout { indent = 33.33\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.19"
\markup \line { \hspace #19.30 \sans \fontsize #-5 \bold \override #'(line-width . 5.6) \justify-line { \concat { "SI" \raise #0.35 "♭" } "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "126" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.57))
    \euterpes-bars "25.80 42.88 59.88 76.78 93.78 110.81"
    \key bes \major bes''4 c'''8 d''' ees''' f''' g''' a''' | bes''' a''' g''' f''' ees''' d''' c''' bes'' | a'' bes'' c''' d''' ees''' f''' g''' a''' | g''' f''' ees''' d''' c''' bes'' a'' g'' | f'' g'' a'' bes'' c''' d''' ees''' f''' | ees''' d''' c''' bes'' a'' g'' f'' ees'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.02))
    \euterpes-bars "25.64 42.05 57.24 73.81 90.38 107.10 120.58"
    d'' ees'' f'' g'' a'' bes'' c''' d''' | c''' bes'' a'' g'' f'' ees'' d'' c'' | bes'4 c''8 d'' ees'' f'' g'' a'' | bes'' c''' d''' ees''' f''' g''' a''' bes''' | a''' g''' f''' ees''' d''' c''' bes'' a'' | g'' f'' ees'' d'' \stemDown c'' bes' a' g' \stemNeutral | a' f' g' a' bes'2 \bar "|."
  }
  \layout { indent = 33.33\mm short-indent = 11.29\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.49"
\markup \line { \hspace #61.85 \fontsize #-2 \override #'(line-width . 8.56) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 41 =====
\euterpes-space "8.84"
\markup \line { \hspace #125.06 \override #'(line-width . 1.95) \justify-line { "41" } }
\noPageBreak
\euterpes-space "2.41"
\markup \line { \hspace #19.46 \sans \fontsize #-5 \bold \override #'(line-width . 6.15) \justify-line { "SOL" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "127" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.08))
    \euterpes-bars "28.92 49.45 70.15 90.84 111.82"
    \key bes \major g''4 a''8 bes'' c''' d''' e''' fis''' | g''' f'''! ees'''! d''' c''' bes'' a'' g'' | fis'' g'' a'' bes'' c''' d''' ees''' f'''! | ees''' d''' c''' bes'' a'' g'' f'' ees'' | d'' e'' fis'' g'' a'' bes'' c''' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.02))
    \euterpes-bars "32.05 57.02 82.00 105.11 121.98"
    c''' bes'' a'' g'' f''! ees''! d'' c'' | bes' c'' d'' e'' fis'' g'' a'' bes'' | a'' g'' f''! ees''! d'' c'' bes' a' | g'4 a'8 bes' c'' d'' e'' fis'' | g''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.25"
\markup \line { \hspace #19.30 \sans \fontsize #-5 \bold \override #'(line-width . 5.6) \justify-line { \concat { "MI" \raise #0.35 "♭" } "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "128" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.05))
    \euterpes-bars "30.01 50.41 70.73 91.37 111.82"
    \key ees \major ees''4 f''8 g'' aes'' bes'' c''' d''' | ees''' d''' c''' bes'' aes'' g'' f'' ees'' | d'' ees'' f'' g'' aes'' bes'' c''' d''' | c''' bes'' aes'' g'' f'' ees'' d'' c'' | bes' c'' d'' ees'' f'' g'' aes'' bes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.28))
    \euterpes-bars "32.59 57.45 82.24 105.15 121.98"
    aes'' g'' f'' ees'' d'' c'' bes' aes' | g' aes' bes' c'' d'' ees'' f'' g'' | f'' ees'' d'' c'' bes' aes' g' f' | ees'4 f'8 g' aes' bes' c'' d'' | ees''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.91"
\markup \line { \hspace #19.14 \sans \fontsize #-5 \bold \override #'(line-width . 5.14) \justify-line { "DO" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "129" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.65))
    \euterpes-bars "29.75 50.40 70.63 91.11 111.82"
    \key ees \major c''4 d''8 ees'' f'' g'' a'' b'' | c''' bes''! aes''! g'' f'' ees'' d'' c'' | b' c'' d'' ees'' f'' g'' aes'' bes''! | aes'' g'' f'' ees'' d'' c'' bes' aes' | g' a' b' c'' d'' ees'' f'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.64))
    \euterpes-bars "32.68 57.57 82.38 104.85 121.98"
    f'' ees'' d'' c'' bes'! aes'! g' f' | ees' f' g' a' b' c'' d'' ees'' | \stemUp d'' c'' bes'! aes'! \stemNeutral g' f' ees' d' | c'4 d'8 ees' f' g' a' b' | c''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.64"
\markup \line { \hspace #19.22 \sans \fontsize #-5 \bold \override #'(line-width . 5.9) \justify-line { \concat { "LA" \raise #0.35 "♭" } "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "130" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.14))
    \euterpes-bars "30.64 50.88 71.04 91.35 111.82"
    \key aes \major aes''4 bes''8 c''' des''' ees''' f''' g''' | aes''' g''' f''' ees''' des''' c''' bes'' aes'' | g'' aes'' bes'' c''' des''' ees''' f''' g''' | f''' ees''' des''' c''' bes'' aes'' g'' f'' | ees'' f'' g'' aes'' bes'' c''' des''' ees''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.67))
    \euterpes-bars "34.05 58.30 82.62 105.17 121.98"
    des''' c''' bes'' aes'' g'' f'' ees'' des'' | c'' des'' ees'' f'' g'' aes'' bes'' c''' | bes'' aes'' g'' f'' ees'' des'' c'' bes' | aes'4 bes'8 c'' des'' ees'' f'' g'' | aes''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.88"
\markup \line { \hspace #19.14 \sans \fontsize #-5 \bold \override #'(line-width . 4.98) \justify-line { "FA" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "131" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.05))
    \euterpes-bars "30.56 50.72 71.14 91.32 111.82"
    \key aes \major f''4 g''8 aes'' bes'' c''' d''' e''' | f''' ees'''! des'''! c''' bes'' aes'' g'' f'' | e'' f'' g'' aes'' bes'' c''' des''' ees'''! | des''' c''' bes'' aes'' g'' f'' ees'' des'' | c'' d'' e'' f'' g'' aes'' bes'' c''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.29))
    \euterpes-bars "34.32 58.77 83.31 105.67 121.98"
    bes'' aes'' g'' f'' ees''! des''! c'' bes' | aes' bes' c'' d'' e'' f'' g'' aes'' | g'' f'' ees''! des''! c'' bes' aes' g' | f'4 g'8 aes' bes' c'' d'' e'' | f''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.90"
\markup \line { \hspace #18.99 \sans \fontsize #-5 \bold \override #'(line-width . 5.8) \justify-line { \concat { "RE" \raise #0.35 "♭" } "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "132" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.27))
    \euterpes-bars "31.39 51.42 71.44 91.55 111.82"
    \key des \major des''4 ees''8 f'' ges'' aes'' bes'' c''' | des''' c''' bes'' aes'' ges'' f'' ees'' des'' | c'' des'' ees'' f'' ges'' aes'' bes'' c''' | bes'' aes'' ges'' f'' ees'' des'' c'' bes' | aes' bes' c'' des'' ees'' f'' ges'' aes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 164.21))
    \euterpes-bars "34.96 59.16 83.51 105.93 121.98"
    ges'' f'' ees'' des'' c'' bes' aes' ges' | f' ges' aes' bes' c'' des'' ees'' f'' | ees'' des'' c'' bes' aes' ges' f' ees' | des'4 ees'8 f' ges' aes' bes' c'' | des''4 r r2 \bar "|."
  }
  \layout { indent = 34.39\mm short-indent = 11.46\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.10"
\markup \line { \hspace #62.80 \fontsize #-2 \override #'(line-width . 8.40) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 42 =====
\euterpes-space "6.50"
\markup \line { \hspace #0.16 \override #'(line-width . 1.09) \justify-line { "42" } }
\noPageBreak
\euterpes-space "1.86"
\markup \line { \hspace #12.92 \sans \fontsize #-5 \bold \override #'(line-width . 5.1) \justify-line { \concat { "SI" \raise #0.35 "♭" } "MIN" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "133" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.86))
    \euterpes-bars "33.08 55.19 77.22 99.01 121.32"
    \key des \major bes''4 c'''8 des''' ees''' f''' g''' a''' | bes''' aes'''! ges'''! f''' ees''' des''' c''' bes'' | a'' bes'' c''' des''' ees''' f''' ges''' aes'''! | ges''' f''' ees''' des''' c''' bes'' aes'' ges'' | f'' g'' a'' bes'' c''' des''' ees''' f''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.17))
    \euterpes-bars "35.81 61.96 88.36 113.23 131.01"
    ees''' des''' c''' bes'' aes''! ges''! f'' ees'' | des'' ees'' f'' g'' a'' bes'' c''' des''' | c''' bes'' aes''! ges''! f'' ees'' des'' c'' | bes'4 c''8 des'' ees'' f'' g'' a'' | bes''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.21"
\markup \line { \hspace #13.23 \sans \fontsize #-5 \bold \override #'(line-width . 6.6) \justify-line { \concat { "SOL" \raise #0.35 "♭" } "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "134" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.85))
    \euterpes-bars "33.24 55.52 77.15 99.26 121.32"
    \key ges \major ges''4 aes''8 bes'' ces''' des''' ees''' f''' | ges''' f''' ees''' des''' ces''' bes'' aes'' ges'' | f'' ges'' aes'' bes'' ces''' des''' ees''' f''' | ees''' des''' ces''' bes'' aes'' ges'' f'' ees'' | des'' ees'' f'' ges'' aes'' bes'' ces''' des''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.39))
    \euterpes-bars "36.43 62.02 87.94 112.17 131.01"
    ces''' bes'' aes'' ges'' f'' ees'' des'' ces'' | bes' ces'' des'' ees'' f'' ges'' aes'' bes'' | aes'' ges'' f'' ees'' des'' ces'' bes' aes' | ges'4 aes'8 bes' ces'' des'' ees'' f'' | ges''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.29"
\markup \line { \hspace #13.62 \sans \fontsize #-5 \bold \override #'(line-width . 5.4) \justify-line { \concat { "MI" \raise #0.35 "♭" } "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "135" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.33))
    \euterpes-bars "33.61 55.33 77.22 98.94 121.32"
    \key ges \major ees''4 f''8 ges'' aes'' bes'' c''' d''' | ees''' des'''! ces'''! bes'' aes'' ges'' f'' ees'' | d'' ees'' f'' ges'' aes'' bes'' ces''' des'''! | ces''' bes'' aes'' ges'' f'' ees'' des'' ces'' | bes' c'' d'' ees'' f'' ges'' aes'' bes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.49))
    \euterpes-bars "36.57 62.64 88.54 112.67 131.01"
    aes'' ges'' f'' ees'' des''! ces''! bes' aes' | ges' aes' bes' c'' d'' ees'' f'' ges'' | f'' ees'' des''! ces''! bes' aes' ges' f' | ees'4 f'8 ges' aes' bes' c'' d'' | ees''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.70"
\markup \line { \hspace #14.09 \sans \fontsize #-5 \bold \override #'(line-width . 5.0) \justify-line { "SI" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "136" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.70))
    \euterpes-bars "33.03 54.75 77.13 98.93 121.32"
    \key b \major b''4 cis'''8 dis''' e''' fis''' gis''' ais''' | b''' ais''' gis''' fis''' e''' dis''' cis''' b'' | ais'' b'' cis''' dis''' e''' fis''' gis''' ais''' | gis''' fis''' e''' dis''' cis''' b'' ais'' gis'' | fis'' gis'' ais'' b'' cis''' dis''' e''' fis''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.26))
    \euterpes-bars "36.85 62.88 88.67 112.77 131.01"
    e''' dis''' cis''' b'' ais'' gis'' fis'' e'' | dis'' e'' fis'' gis'' ais'' b'' cis''' dis''' | cis''' b'' ais'' gis'' fis'' e'' dis'' cis'' | b'4 cis''8 dis'' e'' fis'' gis'' ais'' | b''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.63"
\markup \line { \hspace #14.32 \sans \fontsize #-5 \bold \override #'(line-width . 6.7) \justify-line { "SOL♯" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "137" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.46))
    \euterpes-bars "33.31 55.13 77.19 99.00 121.32"
    \key b \major gis''4 ais''8 b'' cis''' dis''' eis''' fisis''' | gis''' fis'''! e'''! dis''' cis''' b'' ais'' gis'' | fisis'' gis'' ais'' b'' cis''' dis''' e''' fis'''! | e''' dis''' cis''' b'' ais'' gis'' fis'' e'' | dis'' eis'' fisis'' gis'' ais'' b'' cis''' dis''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.58))
    \euterpes-bars "36.92 62.65 88.86 112.99 131.01"
    cis''' b'' ais'' gis'' fis''! e''! dis'' cis'' | b' cis'' dis'' eis'' fisis'' gis'' ais'' b'' | ais'' gis'' fis''! e''! dis'' cis'' b' ais' | gis'4 ais'8 b' cis'' dis'' eis'' fisis'' | gis''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.47"
\markup \line { \hspace #14.47 \sans \fontsize #-5 \bold \override #'(line-width . 5.3) \justify-line { "MI" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "138" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.12))
    \euterpes-bars "32.45 54.52 76.60 98.76 121.32"
    \key e \major e''4 fis''8 gis'' a'' b'' cis''' dis''' | e''' dis''' cis''' b'' a'' gis'' fis'' e'' | dis'' e'' fis'' gis'' a'' b'' cis''' dis''' | cis''' b'' a'' gis'' fis'' e'' dis'' cis'' | b' cis'' dis'' e'' fis'' gis'' a'' b'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.17))
    \euterpes-bars "36.50 62.53 88.25 112.52 131.01"
    a'' gis'' fis'' e'' dis'' cis'' b' a' | gis' a' b' cis'' dis'' e'' fis'' gis'' | fis'' e'' dis'' cis'' b' a' gis' fis' | e'4 fis'8 gis' a' b' cis'' dis'' | e''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "3.34"
\markup \line { \hspace #14.94 \sans \fontsize #-5 \bold \override #'(line-width . 5.91) \justify-line { "DO♯" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "139" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.28))
    \euterpes-bars "32.47 54.75 76.86 98.97 121.32"
    \key e \major cis''4 dis''8 e'' fis'' gis'' ais'' bis'' | cis''' b''! a''! gis'' fis'' e'' dis'' cis'' | bis' cis'' dis'' e'' fis'' gis'' a'' b''! | a'' gis'' fis'' e'' dis'' cis'' b' a' | gis' ais' bis' cis'' dis'' e'' fis'' gis'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 169.93))
    \euterpes-bars "35.89 62.38 88.24 112.72 131.01"
    fis'' e'' dis'' cis'' b'! a'! gis' fis' | e' fis' gis' ais' bis' cis'' dis'' e'' | dis'' cis'' b'! a'! gis' fis' e' dis' | cis'4 dis'8 e' fis' gis' ais' bis' | cis''4 r r2 \bar "|."
  }
  \layout { indent = 21.87\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.53"
\markup \line { \hspace #63.04 \fontsize #-2 \override #'(line-width . 8.40) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 43 =====
\euterpes-space "7.90"
\markup \line { \hspace #124.44 \override #'(line-width . 2.41) \justify-line { "43" } }
\noPageBreak
\euterpes-space "4.61"
\markup \line { \hspace #19.30 \sans \fontsize #-5 \bold \override #'(line-width . 5.53) \justify-line { "LA" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "140" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.28))
    \euterpes-bars "30.18 50.66 70.65 91.21 111.13"
    \key a \major a''4 b''8 cis''' d''' e''' fis''' gis''' | a''' gis''' fis''' e''' d''' cis''' b'' a'' | gis'' a'' b'' cis''' d''' e''' fis''' gis''' | fis''' e''' d''' cis''' b'' a'' gis'' fis'' | e'' fis'' gis'' a'' b'' cis''' d''' e''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.36))
    \euterpes-bars "33.62 58.03 83.08 105.81 121.60"
    d''' cis''' b'' a'' gis'' fis'' e'' d'' | cis'' d'' e'' fis'' gis'' a'' b'' cis''' | b'' a'' gis'' fis'' e'' d'' cis'' b' | a'4 b'8 cis'' d'' e'' fis'' gis'' | a''4 r r2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "5.55"
\markup \line { \hspace #19.46 \sans \fontsize #-5 \bold \override #'(line-width . 5.45) \justify-line { "FA♯" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "141" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.09))
    \euterpes-bars "29.59 49.98 70.36 90.50 111.13"
    \key a \major fis''4 gis''8 a'' b'' cis''' dis''' eis''' | fis''' e'''! d'''! cis''' b'' a'' gis'' fis'' | eis'' fis'' gis'' a'' b'' cis''' d''' e'''! | d''' cis''' b'' a'' gis'' fis'' e'' d'' | cis'' dis'' eis'' fis'' gis'' a'' b'' cis''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.48))
    \euterpes-bars "33.86 58.28 82.68 105.73 121.60"
    b'' a'' gis'' fis'' e'' d'' cis'' b' | a' b' cis'' dis'' eis'' fis'' gis'' a'' | gis'' fis'' e'' d'' cis'' b' a' gis' | fis'4 gis'8 a' b' cis'' dis'' eis'' | fis''4 r r2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "4.80"
\markup \line { \hspace #19.61 \sans \fontsize #-5 \bold \override #'(line-width . 5.4) \justify-line { "RÉ" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "142" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.70))
    \euterpes-bars "28.62 49.12 69.80 90.31 111.13"
    \key d \major d''4 e''8 fis'' g'' a'' b'' cis''' | d''' cis''' b'' a'' g'' fis'' e'' d'' | cis'' d'' e'' fis'' g'' a'' b'' cis''' | b'' a'' g'' fis'' e'' d'' cis'' b' | a' b' cis'' d'' e'' fis'' g'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.17))
    \euterpes-bars "32.61 57.10 81.68 104.63 121.60"
    g'' fis'' e'' d'' cis'' b' a' g' | fis' g' a' b' cis'' d'' e'' fis'' | e'' d'' cis'' b' a' g' fis' e' | d'4 e'8 fis' g' a' b' cis'' | d''4 r r2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "7.70"
\markup \line { \hspace #19.92 \sans \fontsize #-5 \bold \override #'(line-width . 4.8) \justify-line { "SI" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "143" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.07))
    \euterpes-bars "29.18 49.61 70.04 90.47 111.13"
    \key d \major b''4 cis'''8 d''' e''' fis''' gis''' ais''' | b''' a'''! g'''! fis''' e''' d''' cis''' b'' | ais'' b'' cis''' d''' e''' fis''' g''' a'''! | g''' fis''' e''' d''' cis''' b'' a'' g'' | fis'' gis'' ais'' b'' cis''' d''' e''' fis''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.28))
    \euterpes-bars "32.61 57.42 82.16 104.55 121.60"
    e''' d''' cis''' b'' a'' g'' fis'' e'' | d'' e'' fis'' gis'' ais'' b'' cis''' d''' | cis''' b'' a''! g''! fis'' e'' d'' cis'' | b'4 cis''8 d'' e'' fis'' gis'' ais'' | b''4 r r2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "8.23"
\markup \line { \hspace #20.16 \sans \fontsize #-5 \bold \override #'(line-width . 5.99) \justify-line { "SOL" "MAJ." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "144" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.54))
    \euterpes-bars "24.99 42.30 59.37 76.61 93.76 111.13"
    \key g \major g''4 a''8 b'' c''' d''' e''' fis''' | g''' fis''' e''' d''' c''' b'' a'' g'' | fis'' g'' a'' b'' c''' d''' e''' fis''' | e''' d''' c''' b'' a'' g'' fis'' e'' | d'' e'' fis'' g'' a'' b'' c''' d''' | c''' b'' a'' g'' fis'' e'' d'' c'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.51))
    \euterpes-bars "27.03 46.97 66.60 86.47 106.02 121.60"
    b' c'' d'' e'' fis'' g'' a'' b'' | a'' g'' fis'' e'' d'' c'' b' a' | g' a' b' c'' d'' e'' fis'' g'' | a'' b'' c''' d''' e''' fis''' g''' fis''' | e''' d''' c''' b'' a'' g'' fis'' e'' | d'' c'' b' a' g'2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "6.21"
\markup \line { \hspace #20.39 \sans \fontsize #-5 \bold \override #'(line-width . 5.2) \justify-line { "MI" "MIN." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "145" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.36))
    \euterpes-bars "28.66 49.14 69.71 90.35 111.13"
    \key g \major e''4 fis''8 g'' a'' b'' cis''' dis''' | e''' d'''! c'''! b'' a'' g'' fis'' e'' | dis'' e'' fis'' g'' a'' b'' c''' d'''! | c''' b'' a'' g'' fis'' e'' d'' c'' | b' cis'' dis'' e'' fis'' g'' a'' b'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 165.76))
    \euterpes-bars "32.62 57.29 82.20 105.17 121.60"
    a'' g'' fis'' e'' d'' c'' b' a' | g' a' b' cis'' dis'' e'' fis'' g'' | fis'' e'' d''! c''! b' a' g' fis' | e'4 fis'8 g' \stemUp a' b' cis'' dis'' \stemNeutral | e''4 r r2 \bar "|."
  }
  \layout { indent = 35.98\mm short-indent = 12.35\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-0.77"
\markup \line { \hspace #63.50 \fontsize #-2 \override #'(line-width . 8.25) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 44 =====
\euterpes-space "3.46"
\markup \line { \hspace #0.00 \override #'(line-width . 1.01) \justify-line { "44" } }
\noPageBreak
\euterpes-space "0.83"
\markup \line { \hspace #53.39 \fontsize #-2 \bold \italic \override #'(line-width . 22.18) \justify-line { "EXERCICES" "DE" "DOIGTÉS" } }
\noPageBreak
\euterpes-space "5.90"
\markup \line { \hspace #8.95 \override #'(line-width . 58.23) \justify-line { "A" "répéter" "jusqu’à" "parfaite" "égalité" "de" "son" "et" "de" "doigté." } }
\noPageBreak
\score {
  <<
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.39) (alignment-distances . (11.50 10.30)))
    \euterpes-bars "32.53 57.79 82.72 107.98 122.10"
    d'8( cis' d' cis' d' cis' d' cis') | \noBreak e'( d' cis' d' e' d' cis' d') | \noBreak cis'( d' cis' d' e' d' e' d') | \noBreak cis'( d' e' f' e' d' cis' d') | \noBreak d'1 \bar ":|."
  }
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "146" } {
  \time 4/4
    d''8( cis'' d'' cis'' d'' cis'' d'' cis'') | e''( d'' cis'' d'' e'' d'' cis'' d'') | cis''( d'' cis'' d'' e'' d'' e'' d'') | cis''( d'' e'' f'' e'' d'' cis'' d'') | d''1 \bar ":|."
  }
  \new Staff {
  \time 4/4
    d'''8( cis''' d''' cis''' d''' cis''' d''' cis''') | e'''( d''' cis''' d''' e''' d''' cis''' d''') | cis'''( d''' cis''' d''' e''' d''' e''' d''') | cis'''( d''' e''' f''' e''' d''' cis''' d''') | d'''1 \bar ":|."
  }
  >>
  \layout { indent = 18.87\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "147" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.52) (alignment-distances . (10.90)))
    \euterpes-bars "28.17 48.88 69.74 90.77 111.56 122.10"
    b'8( cis'' b' cis'' b' cis'' b' cis'') | \noBreak d''( cis'' d'' cis'' d'' cis'' d'' cis'') | \noBreak b'( cis'' d'' cis'' b' cis'' d'' cis'') | \noBreak a'( cis'' b' d'' cis'' d'' cis'' b') | \noBreak a'( cis'' d'' b' a' cis'' d'' b') | \noBreak a'1 \bar ":|."
  }
  \new Staff {
  \time 4/4
    b''8( cis''' b'' cis''' b'' cis''' b'' cis''') | d'''( cis''' d''' cis''' d''' cis''' d''' cis''') | b''( cis''' d''' cis''' b'' cis''' d''' cis''') | a''( cis''' b'' d''' cis''' d''' cis''' b'') | a''( cis''' d''' b'' a'' cis''' d''' b'') | a''1 \bar ":|."
  }
  >>
  \layout { indent = 18.87\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "148" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.99) (alignment-distances . (13.30)))
    \euterpes-bars "32.16 57.52 82.80 108.00 122.10"
    a'8( cis'' e' cis'' a' cis'' e' cis'') | \noBreak d''( cis'' b' cis'' d'' cis'' b' cis'') | \noBreak a'( cis'' e'' cis'' a' cis'' e'' cis'') | \noBreak cis''( d'' cis'' e'' b' cis'' d'' b') | \noBreak a'1 \bar ":|."
  }
  \new Staff {
  \time 4/4
    a''8( cis''' e'' cis''' a'' cis''' e'' cis''') | d'''( cis''' b'' cis''' d''' cis''' b'' cis''') | a''( cis''' e''' cis''' a'' cis''' e''' cis''') | cis'''( d''' cis''' e''' b'' cis''' d''' b'') | a''1 \bar ":|."
  }
  >>
  \layout { indent = 18.87\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "149" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.28))
    \euterpes-bars "35.35 63.87 92.56 122.10"
    d'8( f' ees' g' d' f' ees' g') | dis'( e' dis' e' dis' e' dis' e') | dis'( e' g' e' dis' e' g' e') | dis'( e' dis' e' d'! g' d' g') \bar ":|."
  }
  \layout { indent = 18.87\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.58))
    \euterpes-bars "36.51 67.51 98.68 130.46"
    dis''8( e'' dis'' e'' dis'' e'' dis'' e'') | dis''( cis'' dis'' cis'' dis'' cis'' dis'' cis'') | cis''( dis'' eis'' dis'' cis'' dis'' eis'' dis'') | dis''( b' dis'' b' e''! cis'' e'' cis'') \bar ":|."
  }
  \layout { indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.55))
    \euterpes-bars "30.27 55.37 80.06 104.68 130.46"
    d''!8( ees'' d'' ees'' d'' ees'' d'' ees'') | ees''( f'' ees'' f'' ees'' f'' ees'' f'') | c''( ees'' d'' ees'' c'' ees'' d'' ees'') | c''( d'' ees'' f'' g'' f'' ees'' d'') | c''( ees'' g'' ees'' c'' ees'' g'' ees'') \bar ":|."
  }
  \layout { indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.98))
    \euterpes-bars "30.43 55.29 79.82 104.68 130.46"
    ees''8( g'' d'' g'' ees'' g'' d'' g'') | d''( f'' ees'' f'' d'' f'' ees'' f'') | d''( f'' ees'' g'' d'' f'' ees'' g'') | dis''( e'' d''! g'' dis'' e'' d''! g'') | \stemDown ees' ees''( d'' ees'') ees' ees''( d'' ees'') \stemNeutral \bar ":|."
  }
  \layout { indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "150" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.37))
    \euterpes-bars "30.22 52.58 75.49 98.33 122.10"
    d'''8( ees''' d''' ees''' d''' ees''' d''' ees''') | ees'''( f''' ees''' f''' ees''' f''' ees''' f''') | d'''( ees''' f''' ees''' d''' ees''' f''' ees''') | d'''( f''' ees''' g''' d''' f''' ees''' g''') | ees'''( c''' ees''' d''' ees''' c''' ees''' d''') \bar ":|."
  }
  \layout { indent = 18.87\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.28))
    \euterpes-bars "36.59 67.59 98.44 130.46"
    c'''8( d''' ees''' f''' ees''' d''' c''' d''') | ees'''( d''' ees''' ees'') ees'''( d''' ees''' ees'') | dis'''( e''' dis''' e''' dis''' e''' dis''' e''') | dis'''( cis''' dis''' cis''' dis''' cis''' dis''' cis''') \bar ":|."
  }
  \layout { indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.16))
    \euterpes-bars "30.45 55.24 79.87 104.50 130.46"
    cis'''8( dis''' e''' dis''' cis''' dis''' e''' dis''') | dis'''( e''' d'''! g''') dis'''( e''' d'''! g''') | dis'''( b'' e''' cis''') dis'''( b'' e''' cis''') | c'''!( ees''' g''' ees''') c'''( ees''' g''' ees''') | ees'''( g''' d''' g''') ees'''( g''' d''' g''') \bar ":|."
  }
  \layout { indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\pageBreak

% ===== page 45 =====
\euterpes-space "1.50"
\markup \line { \hspace #128.79 \override #'(line-width . 2.26) \justify-line { "45" } }
\noPageBreak
\score {
  <<
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "151" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.51) (alignment-distances . (10.93)))
    \euterpes-bars "35.99 64.67 93.09 122.26"
    fis'8( a' g' b' fis' a' g' b') | \noBreak fis'( g' fis' g' fis' g' fis' g') | \noBreak fis'( g' b' g' fis' g' b' g') | \noBreak fis'( g' fis' g' f'! a' f' a') \bar ":|."
  }
  \new Staff {
  \time 4/4
    fis''8( a'' g'' b'' fis'' a'' g'' b'') | fis''( g'' fis'' g'' fis'' g'' fis'' g'') | fis''( g'' b'' g'' fis'' g'' b'' g'') | fis''( g'' fis'' g'' f''! a'' f'' a'') \bar ":|."
  }
  >>
  \layout { indent = 19.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "152" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.99))
    \euterpes-bars "35.86 64.52 93.35 122.26"
    fis''8( g'' fis'' g'' fis'' e'' fis'' e'') | \noBreak e''( fis'' gis'' fis'' e'' fis'' gis'' fis'') | \noBreak fis''( dis'' fis'' dis'') gis''( e'' gis'' e'') | \noBreak e''( fis'' gis'' a'' b'' a'' gis'' fis'') \bar ":|."
  }
  \layout { indent = 19.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "153" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.69))
    \euterpes-bars "29.97 53.03 76.07 99.12 122.26"
    e''8( gis'' b'' gis'') e''( gis'' b'' gis'') | \noBreak gis''( b'' fis'' b'') gis''( b'' fis'' b'') | \noBreak fis''( a'' gis'' a'') fis''( a'' gis'' a'') | \noBreak fis''( a'' gis'' b'') fis''( a'' gis'' b'') | \noBreak fis''( g''! fis'' g'') f''!( a'' f'' a'') \bar ":|."
  }
  \layout { indent = 19.75\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "154" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.63))
    \euterpes-bars "45.71 84.63 122.26"
    c'''8( b'' ais'' b'') b''( a''! gis'' a'') | a''( g''! fis'' g'') g''( f''! e'' f'') | f''( e'' dis'' e'') e''( d''! cis'' d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.41))
    \euterpes-bars "37.15 70.34 103.69 131.63"
    d''( c''! b' c'') c''( b' ais' b') | b'( a'! gis' a') a'( g'! fis' g') | g'( f'! e' f') f'( e' dis' e') | e'( d'! cis' d') c'!2 \bar ":|."
  }
  \layout { indent = 19.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "155" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.08))
    \euterpes-bars "36.51 65.46 94.50 122.26"
    des'''8( c''' b'' c''') c'''( bes'' a'' bes'') | bes''( aes'' g'' aes'') aes''( ges'' f'' ges'') | ges''( f'' e'' f'') f''( ees'' d'' ees'') | ees''( des'' c'' des'') des''( c'' b' c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.28))
    \euterpes-bars "33.44 62.43 91.74 106.88"
    \stemUp c''( bes' a' bes') \stemNeutral bes'( aes' g' aes') | aes'( ges' f' ges') ges'( f' e' f') | f'( ees' d' ees') ees'(^\markup "☆" des' c' des') | des'1 \bar ":|."
  }
  \layout { indent = 19.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-8.40"
\markup \line { \hspace #109.98 \fontsize #-2.5 \override #'(line-width . 21.07) \justify-line { "☆Glisser" "le" "petit" "doigt" "sans" } }
\noPageBreak
\euterpes-space "0.27"
\markup \line { \hspace #111.03 \fontsize #-2.5 \override #'(line-width . 20.02) \justify-line { "interruption" "de" "son" "et" "bien" } }
\noPageBreak
\euterpes-space "0.51"
\markup \line { \hspace #111.03 \fontsize #-2.5 \override #'(line-width . 10.50) \justify-line { "également." } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "156" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.66))
    \euterpes-bars "36.02 65.22 94.34 122.26"
    d'''8( cis''' bis'' cis''') cis'''( b''! ais'' b'') | b''( a''! gis'' a'') a''( g''! fis'' g'') | g''( fis'' eis'' fis'') fis''( e''! dis'' e'') | e''( d''! cis'' d'') d''( cis'' bis' cis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.10))
    \euterpes-bars "39.66 75.35 110.79 131.63"
    \stemUp cis''( b'! ais' b') \stemNeutral b'( a'! gis' a') | a'( g'! fis' g') g'( fis' eis' fis') | fis'( e' dis' e') e'( d'! cis' d') | d'1 \bar ":|."
  }
  \layout { indent = 19.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "157" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.52))
    \euterpes-bars "36.06 65.23 94.55 122.26"
    ees'''8( d''' cis''' d''') d'''( c'''! b'' c''') | c'''( bes'' a'' bes'') bes''( aes'' g'' aes'') | aes''( g'' fis'' g'') g''( f''! e'' f'') | f''( ees'' d'' ees'') ees''( d'' cis'' d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.78))
    \euterpes-bars "40.30 75.83 111.12 131.63"
    d''( c''! b' c'') \stemUp c''( bes' a' bes') \stemNeutral | bes'( aes' g' aes') aes'( g' fis' g') | g'( f'! e' f') f'( ees' d' ees') | ees'1 \bar ":|."
  }
  \layout { indent = 19.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "158" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.13))
    \euterpes-bars "36.55 65.44 94.58 122.26"
    e'''!8( dis''' cisis''' dis''') dis'''( cis''' bis'' cis''') | cis'''( b''! ais'' b'') b''( a''! gis'' a'') | a''( gis'' fisis'' gis'') gis''( fis'' eis'' fis'') | fis''( e''! dis'' e'') e''( dis'' cisis'' dis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 167.58))
    \euterpes-bars "40.46 75.83 111.36 131.63"
    dis''( cis'' bis' cis'') \stemUp cis''( b'! ais' b') \stemNeutral | b'( a'! gis' a') a'( gis' fisis' gis') | gis'( fis' eis' fis') fis'( e'! dis' e') | e'1 \bar ":|."
  }
  \layout { indent = 19.75\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.03"
\markup \line { \hspace #62.33 \fontsize #-2 \override #'(line-width . 8.25) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 46 =====
\euterpes-space "1.50"
\markup \line { \hspace #0.00 \override #'(line-width . 0.93) \justify-line { "46" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "159" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.48))
    \euterpes-bars "35.92 64.52 93.05 122.11"
    f'''8( e''' dis''' e''') e'''( d'''! cis''' d''') | d'''( c'''! b'' c''') c'''( bes'' a'' bes'') | bes''( a'' gis'' a'') a''( g''! fis'' g'') | g''( f''! e'' f'') f''( e'' dis'' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.66))
    \euterpes-bars "37.80 72.04 106.59 129.84"
    e''( d''! cis'' d'') d''( c''! b' c'') | \stemUp c''( bes' a' bes') \stemNeutral bes'( a' gis' a') | a'( g'! fis' g') g'( f'! e' f') | f'1 \bar ":|."
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "160" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.75))
    \euterpes-bars "35.75 64.41 92.90 122.11"
    ges'''8( f''' e''' f''') f'''( ees''' d''' ees''') | ees'''( des''' c''' des''') des'''( ces''' bes'' ces''') | ces'''( bes'' a'' bes'') bes''( aes'' g'' aes'') | aes''( ges'' f'' ges'') ges''( f'' e'' f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.08))
    \euterpes-bars "37.84 72.44 106.72 129.84"
    f''( ees'' d'' ees'') ees''( des'' c'' des'') | des''( ces'' bes' ces'') \stemUp ces''( bes' a' bes') \stemNeutral | bes'( aes' g' aes') aes'( ges' f' ges') | ges'1 \bar ":|."
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "161" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.63))
    \euterpes-bars "35.92 64.60 93.21 122.11"
    g'''8( fis''' eis''' fis''') fis'''( e'''! dis''' e''') | e'''( d'''! cis''' d''') d'''( c'''! b'' c''') | c'''( b'' ais'' b'') b''( a''! gis'' a'') | a''( g''! fis'' g'') g''( fis'' eis'' fis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.99))
    \euterpes-bars "38.21 72.79 107.13 129.84"
    fis''( e''! dis'' e'') e''( d''! cis'' d'') | d''( c''! b' c'') \stemUp c''( b' ais' b') \stemNeutral | b'( a'! gis' a') a'( g'! fis' g') | g'1 \bar ":|."
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "162" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.03))
    \euterpes-bars "36.32 64.85 93.53 122.11"
    aes'''8( g''' fis''' g''') g'''( f'''! e''' f''') | f'''( ees''' d''' ees''') ees'''( des''' c''' des''') | des'''( c''' b'' c''') c'''( bes'' a'' bes'') | bes''( aes'' g'' aes'') aes''( g'' fis'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.60))
    \euterpes-bars "38.29 72.55 107.13 129.84"
    g''( f''! e'' f'') f''( ees'' d'' ees'') | ees''( des'' c'' des'') des''( c'' b' c'') | \stemUp c''( bes' a' bes') \stemNeutral bes'( aes' g' aes') | aes'1 \bar ":|."
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "163" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.02))
    \euterpes-bars "36.23 64.89 93.39 122.11"
    a'''8( gis''' fisis''' gis''') gis'''( fis''' eis''' fis''') | fis'''( e'''! dis''' e''') e'''( d'''! cis''' d''') | d'''( cis''' bis'' cis''') cis'''( b''! ais'' b'') | b''( a''! gis'' a'') a''( gis'' fisis'' gis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.96))
    \euterpes-bars "38.44 72.75 107.14 129.84"
    gis''( fis'' eis'' fis'') fis''( e''! dis'' e'') | e''( d''! cis'' d'') d''( cis'' bis' cis'') | \stemUp cis''( b'! ais' b') \stemNeutral b'( a'! gis' a') | a'1 \bar ":|."
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "10.30"
\markup \line { \hspace #44.44 \fontsize #-2 \bold \italic \override #'(line-width . 39.07) \justify-line { "EXERCICE" "SUR" "LA" "GAMME" "CHROMATIQUE" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "164" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.67))
    \euterpes-bars "30.54 53.40 76.18 98.96 122.11"
    c'8( cis' d' dis') e'( f' fis' g') | gis'( a' bes' b'!) c''( cis'' d'' dis'') | e''( f'' fis'' g'') gis''( a'' bes'' b''! | c''')[ \breathe b''( bes'' a'')] aes''( g'' fis'' f''!) | e''( ees'' d'' des'') \stemUp c''( b' bes' a') \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.31))
    \euterpes-bars "29.37 54.47 79.50 104.52 129.84"
    aes'( g' fis' f'!) e'( ees' d' des' | c')[ \breathe e'( a' g'] fis' a' d'' fis') | g'^( gis' a' ais' b' c'' cis'' d'') | dis''( e'' eis'' fis'' g'' gis'' a'' ais'') | b''[ \breathe d'''( g''' fis'''] f'''! e''' ees''' d''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 164.87))
    \euterpes-bars "29.90 55.59 81.13 106.98 129.84"
    cis'''( c'''! b'' ais'') b''( ais'' a''! gis'') | g''!( fis'' f''! e'') dis''( d''! cis'' c''! | b')[ \breathe d''( g'' f'')] e''( f'' fis'' g'' | gis'' a'' ais'' b'' c''') a''!( g''! e'' | c'' a' g' e' c'4) r \bar "|." 
  }
  \layout { indent = 17.46\mm short-indent = 0.00\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "0.16"
\markup \line { \hspace #60.78 \fontsize #-2 \override #'(line-width . 8.09) \justify-line { "A.L." "16588" } }
\pageBreak

% ===== page 47 =====
\bookpart {
\euterpes-space "7.75"
\markup \line { \hspace #124.51 \override #'(line-width . 2.10) \justify-line { "47" } }
\noPageBreak
\euterpes-space "9.10"
\markup \line { \hspace #47.32 \sans \fontsize #5 \bold \override #'(line-width . 37.04) \justify-line { "DE" "LA" "RESPIRATION" } }
\noPageBreak
\euterpes-space "25.66"
\markup \line { \hspace #8.24 \override #'(line-width . 118.07) \justify-line { "Les" "deux" "mouvements" \concat { "d’" \italic "inspiration" } "et" \concat { "d’" \italic "expiration" "," } "dont" "l’ensemble" "constitue" "la" \bold \italic "Respiration" "se" "répètent" "auto-" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #4.69 \override #'(line-width . 122.03) \justify-line { "matiquement," "dans" "l’état" "normal," "selon" "un" "rythme" "régulier," "avec" "une" "admission" "d’air" "moyenne" "et" "sensiblement" "égale" "à" } }
\noPageBreak
\euterpes-space "0.08"
\markup \line { \hspace #4.69 \override #'(line-width . 16.19) \justify-line { "chaque" "cadence." } }
\noPageBreak
\euterpes-space "1.17"
\markup \line { \hspace #8.24 \override #'(line-width . 118.16) \justify-line { "Dans" "la" "pratique" "des" "instruments" "à" "vent," "les" "poumons" "faisant" "office" "de" \concat { \italic "soufflerie" "," } "les" "deux" "mouvements" "en" "ques-" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "tion" "deviennent" "nécessairement" "très" "irréguliers" "puisqu’il" "s’agit" "le" "plus" "souvent" "de" "gonfler" "totalement" "les" "poumons" } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "dans" "le" "minimum" "de" "temps," "l’air" "introduit" "n’étant" "d’autre" "part" "expiré" "que" "plus" "ou" "moins" "lentement," "selon" "les" "exigences" } }
\noPageBreak
\euterpes-space "0.32"
\markup \line { \hspace #4.69 \override #'(line-width . 18.29) \justify-line { "du" "phrasé" "musical." } }
\noPageBreak
\euterpes-space "1.25"
\markup \line { \hspace #8.84 \override #'(line-width . 117.90) \justify-line { "En" "premier" "lieu," "une" "tenue" "correcte" "est" "une" "condition" "absolue" "dans" "l’acte" "de" "la" "respiration:" "le" "dos" "courbé," "les" "é-" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #4.69 \override #'(line-width . 100.78) \justify-line { "paules" "rentrées," "la" "tête" "inclinée" "à" "l’excés" "sont" "autant" "d’entraves" "apportées" "au" "passage" "de" "l’air." } }
\noPageBreak
\euterpes-space "0.39"
\markup \line { \hspace #8.84 \override #'(line-width . 55.48) \justify-line { "L’inspiration" "peut" "être:" "profonde," "moyenne" "ou" "brève." } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #8.84 \override #'(line-width . 117.88) \justify-line { "La" "première" "est" "employée" "lorsque" "la" "phrase" "est" "de" "longue" "durée" "ou" "de" "grande" "intensité;" "elle" "s’obtient" "par" "la" } }
\noPageBreak
\euterpes-space "0.32"
\markup \line { \hspace #4.69 \override #'(line-width . 39.99) \justify-line { "dilatation" "la" "plus" "ample" "des" "poumons." } }
\noPageBreak
\euterpes-space "0.94"
\markup \line { \hspace #8.84 \override #'(line-width . 103.36) \justify-line { "L’inspiration" "moyenne" "-" "la" "plus" "usuelle" "-" "n’exige" "qu’une" "admission" "d’air" "à" "peine" "supérieure" "à" "la" "normale." } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #8.84 \override #'(line-width . 117.89) \justify-line { "Enfin" "la" "troisième," "ou" "brève," "n’est," "pour" "ainsi" "dire," "qu’une" "inspiration" "de" "renfort" "destinée" "à" "combler" "un" "léger" "vide" } }
\noPageBreak
\euterpes-space "0.79"
\markup \line { \hspace #4.69 \override #'(line-width . 122.05) \justify-line { "des" "poumons" "entre" "deux" "membres" "de" "phrase;" "elle" "est" "employée" "également" "dans" "certains" "passages" "expressifs" "en-" } }
\noPageBreak
\euterpes-space "0.01"
\markup \line { \hspace #4.67 \override #'(line-width . 8.49) \justify-line { "trecoupés." } }
\noPageBreak
\euterpes-space "1.25"
\markup \line { \hspace #8.84 \override #'(line-width . 117.90) \justify-line { "Il" "est" "essentiel" "de" "proportionner" "le" "volume" "d’air" "absorbé" "à" "la" "longueur" "ou" "à" "l’intensité" "de" "la" "phrase" "sans" "ou-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #4.71 \override #'(line-width . 122.04) \justify-line { "blier" "qu’à" "intensité" "égale," "les" "sons" "graves" "exigent" "plus" "de" "souffle" "que" "les" "sons" "aigus." "L’habitude" "permet" "assez" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "rapidement" "d’établir" "un" "équilibre" "selon" "la" "capacité" "pulmonaire" "de" "chacun." "En" "principe" "il" "est" "bon" "d’avoir" "toujours" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #4.69 \override #'(line-width . 122.05) \justify-line { "le" "plus" "grand" "volume" "d’air" "en" "réserve;" "mais," "d’autre" "part," "il" "faut" "redouter" "la" "suffocation." "Celle" "ci" "se" "produit" "lors-" } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "que" "l’air" "devient" "irrespirable" "par" "un" "séjour" "trop" "prolongé" "dans" "les" "poumons;" "il" "faut" "alors" "laisser" "échapper" "le" "trop" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "plein" "par" "le" "nez." "Il" "n’est" "donc" "pas" "toujours" "recommandable" "de" "retenir" "le" "souffle" "avec" "exagération;" "il" "ne" "faut" "pas" } }
\noPageBreak
\euterpes-space "0.47"
\markup \line { \hspace #4.69 \override #'(line-width . 122.06) \justify-line { "oublier" "que" "c’est" "la" "pureté" "du" "son," "bien" "plus" "que" "la" "grande" "quantité" "d’air," "qui" "permet" "les" "phrases" "les" "plus" "longues." } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #8.84 \override #'(line-width . 117.89) \justify-line { "En" "résumé," "déterminer" "la" "respiration" "dans" "le" "phrasé" "musical" "est" "l’une" "des" "choses" "les" "plus" "difficiles" "et" "les" "plus" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.69 \override #'(line-width . 122.04) \justify-line { "importantes" "de" "l’étude" "de" "la" "flûte:" "la" "longueur" "d’une" "période," "son" "degré" "d’intensité," "sa" "nature," "son" "registre" "grave" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #4.09 \override #'(line-width . 122.17) \justify-line { "ou" "aigu" "sont" "autant" "de" \italic "considérants" "qu’une" "longue" "expérience" "acquise" "par" "un" "travail" "raisonné" "permet" "seule" "de" "co-" } }
\noPageBreak
\euterpes-space "0.70"
\markup \line { \hspace #4.69 \override #'(line-width . 91.65) \justify-line { "ordonner" "en" "les" "subordonnant" "au" "sentiment" "musical" "c’est" "à" "dire" "au" "Style," "principe" "même" "de" "l’Art." } }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #8.84 \override #'(line-width . 117.89) \justify-line { "Ceci" "amène" "à" "dire" "que" "la" "respiration" "peut" "ne" "pas" "être" "imposée" "par" "une" "nécessité" "physique," "et" "qu’il" "est" "des" "cas" } }
\noPageBreak
\euterpes-space "0.54"
\markup \line { \hspace #4.69 \override #'(line-width . 67.43) \justify-line { "où" "elle" "s’impose" "simplement" "pour" "ponctuer" "le" "discours" "musical." } }
\noPageBreak
\euterpes-space "1.33"
\markup \line { \hspace #8.84 \override #'(line-width . 117.91) \justify-line { "D’autre" "part," "il" "est" "utile" "de" "saisir" "toutes" "les" "occasions" "qui" "sont" "offertes" "par" "les" "subdivisions" "de" "la" "phrase" "musi-" } }
\noPageBreak
\euterpes-space "0.54"
\markup \line { \hspace #4.69 \override #'(line-width . 122.05) \justify-line { "cale" "pour" "prendre" "une" "respiration" "brève." "L’exécutant" "s’assure" "ainsi" "un" "jeu" "aisé" "des" "poumons," "qui" "se" "rapproche" "sensi-" } }
\noPageBreak
\euterpes-space "0.00"
\markup \line { \hspace #4.71 \override #'(line-width . 23.58) \justify-line { "blement" "de" "la" "normale." } }
\noPageBreak
\euterpes-space "15.13"
\markup \line { \hspace #61.25 \fontsize #-2 \override #'(line-width . 8.25) \justify-line { "A.L." "16588" } }
}

% ===== page 48 =====
\euterpes-space "8.37"
\markup \line { \hspace #4.98 \override #'(line-width . 2.33) \justify-line { "48" } }
\noPageBreak
\euterpes-space "1.62"
\markup \line { \hspace #40.47 \fontsize #-2 \bold \italic \override #'(line-width . 46.61) \justify-line { "EXERCICES" "POUR" "APPRENDRE" "A" "FILER" "LES" "SONS" } }
\noPageBreak
\euterpes-space "4.88"
\markup \line { \hspace #8.44 \override #'(line-width . 117.09) \justify-line { "Tous" "les" "efforts" "de" "l’élève" "doivent" "tendre" "à" "acquérir" "une" "sonorité" "claire" "et" "ample:" "l’étude" "persistante" "des" "sons" "filés" } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #4.09 \override #'(line-width . 120.97) \justify-line { "est" "le" "plus" "sûr" "moyen" "d’y" "parvenir" "mais" "cette" "étude" "est" "très" "difficile." "L’élève" "n’oubliera" "pas" "que" "plus" "il" "joue" \concat { \italic "forte" "," } "plus" } }
\noPageBreak
\euterpes-space "0.62"
\markup \line { \hspace #4.69 \override #'(line-width . 115.11) \justify-line { "il" "a" "tendance" "à" "monter" "et" "vice" "versa." "Il" "faut" "donc" "corriger" "cette" "tendance" "par" "un" "mouvement" "des" "lèvres" "qui" "la" "contrarie." } }
\noPageBreak
\euterpes-space "0.71"
\markup \line { \hspace #7.84 \override #'(line-width . 117.42) \justify-line { "En" "conséquence," "lorsqu’il" "commence" "un" \concat { \italic "crescendo" "," } "il" "couvrira" "peu" "à" "peu" "-" "dans" "une" "très" "prudente" "mesure-" "son" "embou-" } }
\noPageBreak
\euterpes-space "0.55"
\markup \line { \hspace #4.09 \override #'(line-width . 120.92) \justify-line { "chure," "et" "la" "découvrira" "peu" "à" "peu" "dans" "le" \concat { \italic "decrescendo" "." } "Il" "pourra" "se" "servir" "aussi" "du" "pincement" "et" "du" "relâchement" "des" } }
\noPageBreak
\euterpes-space "0.63"
\markup \line { \hspace #4.59 \override #'(line-width . 6.46) \justify-line { "lèvres." } }
\noPageBreak
\euterpes-space "0.50"
\markup \line { \hspace #19.46 \override #'(line-width . 8.40) \justify-line { "Très" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "165" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.53))
    \euterpes-bars "32.53 58.54 84.16 110.23"
    << { c''1 \breathe } { s4.\p\< s8\! s8\f\> s4 s8\! } >> | << { b'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { b'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.56))
    \euterpes-bars "23.50 42.53 61.71 80.90 100.17 120.54"
    << { a'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { g'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { a'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { b'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> \bar "|."
  }
  \layout { indent = 34.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "1.90"
\markup \line { \hspace #19.61 \override #'(line-width . 8.40) \justify-line { "Très" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "166" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.69))
    \euterpes-bars "27.26 47.91 68.72 89.12 110.23"
    << { g''1 \breathe } { s4.\p\< s8\! s8\f\> s4 s8\! } >> | << { f''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { e''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { f''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { g''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.93))
    \euterpes-bars "23.82 43.06 62.06 81.38 100.29 120.54"
    << { e''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { d''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { e''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { f''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { g''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c''1 \breathe } { s4.\< s8\! s4.\> s8\! } >> \bar "|."
  }
  \layout { indent = 34.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.20"
\markup \line { \hspace #19.69 \override #'(line-width . 8.40) \justify-line { "Très" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "167" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.11))
    \euterpes-bars "27.31 47.91 68.51 89.34 110.23"
    << { g'1 \breathe } { s4.\p\< s8\! s8\f\> s4 s8\! } >> | << { a'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { g'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { e'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { f'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.35))
    \euterpes-bars "23.59 42.73 62.03 81.17 100.38 120.54"
    << { d'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { e'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { d'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { g'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> | << { c'1 \breathe } { s4.\< s8\! s4.\> s8\! } >> \bar "|."
  }
  \layout { indent = 34.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "2.60"
\markup \line { \hspace #20.00 \override #'(line-width . 8.40) \justify-line { "Très" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "168" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.36))
    \euterpes-bars "23.49 41.81 57.47 75.95 91.78 110.23"
    c''1\p\<( | b'2)\f r | c''1\p\<( | a'2)\f r | c''1\p\<( | g'2)\f r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.51))
    \euterpes-bars "17.72 33.97 47.39 63.48 76.74 92.75 106.17 120.54"
    a'1_\p\<( | f'2)\f r | e'1_\p\<( | f'2)\f r | e'1_\p\<( | d'2)\f r | d'1_\p\<( | c'1)\f \bar "|." 
  }
  \layout { indent = 34.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-0.10"
\markup \line { \hspace #20.08 \override #'(line-width . 8.40) \justify-line { "Très" "lent" } }
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #3 "169" } {
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.86))
    \euterpes-bars "19.21 32.98 44.89 58.66 70.40 84.42 95.84 110.23"
    c''1^(\p\< | g''2)\f r | c''1^(\f\> | g'2)\p r | a'1^(\p\< | f''2)\f r | e''1^(\f\> | d''2)\p r |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.48))
    \euterpes-bars "15.36 28.20 38.77 51.61 62.11 74.71 85.12 97.72 108.62 120.54"
    d''1^(\f\> | b'2)\p r | c''1^(\p\< | e'2)\f s | f'1_(\p\< | d'2)\f r | g'1^(\f\> | c''2)\p r | g'1_(\f\> | c'1)\p\fermata \bar "|." 
  }
  \layout { indent = 34.04\mm short-indent = 10.76\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\euterpes-space "-2.60"
\markup \line { \hspace #4.70 "N.B. –" \italic "Arrivé à la fin de la Première Partie de la Méthode, l’élève travaillera utilement les ouvrages suivants:" }
\noPageBreak
\euterpes-space "-0.07"
\markup \line { \hspace #33.87 \concat { \fontsize #0 "G" \fontsize #-3 "ARIBOLDI:" \hspace #0.21 \fontsize #0 "É" \fontsize #-3 "TUDES" \hspace #0.21 \fontsize #0 "M" \fontsize #-3 "IGNONNES" \hspace #0.21 \fontsize #0 "pour la" \hspace #0.21 \fontsize #0 "F" \fontsize #-3 "LÛTE." } \raise #0 "" }
\noPageBreak
\euterpes-space "-0.31"
\markup \line { \hspace #35.35 \concat { \fontsize #-1 "– ID –" \hspace #2.80 \fontsize #0 "20" \hspace #0.91 \fontsize #0 "P" \fontsize #-3 "ETITES" \hspace #0.91 \fontsize #0 "É" \fontsize #-3 "TUDES" \hspace #0.91 \fontsize #0 "pour la" \hspace #0.91 \fontsize #0 "F" \fontsize #-3 "LÛTE." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.20"
\markup \line { \hspace #61.40 \fontsize #-2 \override #'(line-width . 8.17) \justify-line { "A.L." "16588" } }
