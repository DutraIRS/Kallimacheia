\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77: the front pages. The keys and studies are in the folders beside this
% one; site/books.py puts the book together. The scan has no page before the music.
#(set-global-staff-size 20)

\paper {
  paper-width = 215.9\mm
  paper-height = 279.4\mm
  left-margin = 10\mm
  right-margin = 10\mm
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
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(2.27 . -4.73) \draw-line #'(106.94 . 0.00)
  \translate #'(2.27 . -151.27) \draw-line #'(106.94 . 0.00)
  \translate #'(2.27 . -151.27) \draw-line #'(0.00 . 146.54)
  \translate #'(109.21 . -151.27) \draw-line #'(0.00 . 146.54)
  \translate #'(25.03 . -33.11) \fontsize #9.85 "ERNESTO KÖHLER"
  \translate #'(43.85 . -58.19) \fontsize #4.77 "SCHULE DER"
  \translate #'(23.68 . -68.76) \fontsize #11.98 "GELÄUFIGKEIT"
  \translate #'(49.14 . -79.32) \draw-line #'(13.20 . 0.00)
  \translate #'(48.52 . -93.18) \fontsize #7.36 "OP. 77"
  \translate #'(33.36 . -103.74) \fontsize #5.19 "Tägliche Studien für Flöte"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -18.59) \fontsize #7.68 "Contents"
  \translate #'(9.53 . -27.17) \fontsize #1.4 "C-dur (C major)"
  \translate #'(29.83 . -27.17) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.86 . -27.17) \fontsize #1.4 "1"
  \translate #'(9.53 . -31.20) \fontsize #1.4 "A-moll (A minor)"
  \translate #'(31.12 . -31.20) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.55 . -31.20) \fontsize #1.4 "3"
  \translate #'(9.53 . -35.22) \fontsize #1.4 "G-dur (G major)"
  \translate #'(29.83 . -35.22) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -35.22) \fontsize #1.4 "4"
  \translate #'(9.53 . -39.25) \fontsize #1.4 "E-moll (E minor)"
  \translate #'(31.12 . -39.25) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.61 . -39.25) \fontsize #1.4 "5"
  \translate #'(9.53 . -43.28) \fontsize #1.4 "F-dur (F major)"
  \translate #'(29.83 . -43.28) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -43.28) \fontsize #1.4 "6"
  \translate #'(9.53 . -47.30) \fontsize #1.4 "D-moll (D minor)"
  \translate #'(31.12 . -47.30) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.68 . -47.30) \fontsize #1.4 "7"
  \translate #'(9.53 . -51.33) \fontsize #1.4 "D-dur (D major)"
  \translate #'(29.83 . -51.33) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.44 . -51.33) \fontsize #1.4 "8"
  \translate #'(9.53 . -55.36) \fontsize #1.4 "H-moll (B minor)"
  \translate #'(31.12 . -55.36) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -55.36) \fontsize #1.4 "9"
  \translate #'(9.53 . -59.38) \fontsize #1.4 "B-dur (B-flat major)"
  \translate #'(33.70 . -59.38) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.31 . -59.38) \fontsize #1.4 "10"
  \translate #'(9.53 . -63.41) \fontsize #1.4 "G-moll (G minor)"
  \translate #'(31.12 . -63.41) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.77 . -63.41) \fontsize #1.4 "11"
  \translate #'(9.53 . -67.44) \fontsize #1.4 "A-dur (A major)"
  \translate #'(29.83 . -67.44) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.45 . -67.44) \fontsize #1.4 "12"
  \translate #'(9.53 . -71.46) \fontsize #1.4 "Fis-moll (F-sharp minor)"
  \translate #'(40.16 . -71.46) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.46 . -71.46) \fontsize #1.4 "13"
  \translate #'(9.53 . -75.49) \fontsize #1.4 "Es-dur (E-flat major)"
  \translate #'(34.99 . -75.49) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -75.49) \fontsize #1.4 "14"
  \translate #'(9.53 . -79.52) \fontsize #1.4 "C-moll (C minor)"
  \translate #'(31.12 . -79.52) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.53 . -79.52) \fontsize #1.4 "15"
  \translate #'(9.53 . -83.54) \fontsize #1.4 "E-dur (E major)"
  \translate #'(29.83 . -83.54) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -83.54) \fontsize #1.4 "16"
  \translate #'(9.53 . -87.57) \fontsize #1.4 "Cis-moll (C-sharp minor)"
  \translate #'(40.16 . -87.57) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.59 . -87.57) \fontsize #1.4 "17"
  \translate #'(9.53 . -91.60) \fontsize #1.4 "As-dur (A-flat major)"
  \translate #'(34.99 . -91.60) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.35 . -91.60) \fontsize #1.4 "18"
  \translate #'(9.53 . -95.62) \fontsize #1.4 "F-moll (F minor)"
  \translate #'(31.12 . -95.62) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -95.62) \fontsize #1.4 "19"
  \translate #'(9.53 . -99.65) \fontsize #1.4 "H-dur (B major)"
  \translate #'(29.83 . -99.65) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(98.98 . -99.65) \fontsize #1.4 "20"
  \translate #'(9.53 . -103.68) \fontsize #1.4 "Gis-moll (G-sharp minor)"
  \translate #'(40.16 . -103.68) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.45 . -103.68) \fontsize #1.4 "21"
  \translate #'(9.53 . -107.70) \fontsize #1.4 "Des-dur (D-flat major)"
  \translate #'(37.57 . -107.70) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -107.70) \fontsize #1.4 "22"
  \translate #'(9.53 . -111.73) \fontsize #1.4 "B-moll (B-flat minor)"
  \translate #'(36.28 . -111.73) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.11 . -111.73) \fontsize #1.4 "24"
  \translate #'(9.53 . -115.75) \fontsize #1.4 "Fis-dur (F-sharp major)"
  \translate #'(38.86 . -115.75) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.20 . -115.75) \fontsize #1.4 "25"
  \translate #'(9.53 . -119.78) \fontsize #1.4 "Dis-moll (D-sharp minor)"
  \translate #'(40.16 . -119.78) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.10 . -119.78) \fontsize #1.4 "26"
  \translate #'(9.53 . -123.81) \fontsize #1.4 "Etude für Chromatische Tonleiter"
  \translate #'(49.19 . -123.81) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.27 . -123.81) \fontsize #1.4 "27"
  \translate #'(9.53 . -127.83) \fontsize #1.4 "Intervallen-Etude"
  \translate #'(31.12 . -127.83) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.10 . -127.83) \fontsize #1.4 "29"
  \translate #'(9.53 . -131.86) \fontsize #1.4 "Verschiedene Passagen"
  \translate #'(37.57 . -131.86) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.00 . -131.86) \fontsize #1.4 "30"
  \translate #'(9.53 . -135.89) \fontsize #1.4 "Finger-Übung"
  \translate #'(27.24 . -135.89) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.46 . -135.89) \fontsize #1.4 "31"
  \translate #'(9.53 . -139.91) \fontsize #1.4 "Study 29"
  \translate #'(22.08 . -139.91) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.16 . -139.91) \fontsize #1.4 "33"
  \translate #'(9.53 . -143.94) \fontsize #1.4 "Study 30"
  \translate #'(22.08 . -143.94) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -143.94) \fontsize #1.4 "34"
  \translate #'(9.53 . -147.97) \fontsize #1.4 "Study 31"
  \translate #'(20.79 . -147.97) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -147.97) \fontsize #1.4 "36"
}
}
%}
