\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33: the front pages of Book III (Carl Fischer). The exercises are in the
% folders beside this one; site/books.py puts the book together. Every line of words stands where the scan has it.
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

% facsimile only: begin
% the cover
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(-0.44 . -3.01) \draw-line #'(111.95 . 0.00)
  \translate #'(-0.44 . -153.84) \draw-line #'(111.95 . 0.00)
  \translate #'(-0.44 . -153.84) \draw-line #'(0.00 . 150.83)
  \translate #'(111.52 . -153.84) \draw-line #'(0.00 . 150.83)
  \translate #'(6.17 . -9.74) \draw-line #'(98.75 . 0.00)
  \translate #'(6.17 . -146.58) \draw-line #'(98.75 . 0.00)
  \translate #'(6.17 . -146.58) \draw-line #'(0.00 . 136.84)
  \translate #'(104.92 . -146.58) \draw-line #'(0.00 . 136.84)
  \translate #'(0.95 . -0.90) \fontsize #1.04 \bold \override #'(line-width . 12.61) \justify-line { "BOOK" "III" }
  \translate #'(0.16 . -156.22) \fontsize #0.70 \override #'(line-width . 8.05) \justify-line { "O" "2499" }
  \translate #'(20.82 . -25.52) \fontsize #9.85 \override #'(line-width . 70.30) \justify-line { "ERNESTO" "KOEHLER" }
  \translate #'(50.59 . -34.43) \fontsize #4.52 \override #'(line-width . 10.76) \justify-line { "OP." "33" }
  \translate #'(39.76 . -43.61) \fontsize #6.70 \override #'(line-width . 32.61) \justify-line { "35" "EXERCISES" }
  \translate #'(53.10 . -51.46) \fontsize #2.61 "FOR"
  \translate #'(35.80 . -66.64) \fontsize #15.27 "FLUTE"
  \translate #'(49.47 . -76.54) \draw-line #'(13.20 . 0.00)
  \translate #'(28.01 . -93.71) \fontsize #2.77 \override #'(line-width . 41.12) \justify-line { "Book" "1.—Fifteen" "Easy" "Exercises" }
  \translate #'(27.95 . -98.59) \fontsize #2.52 \override #'(line-width . 56.24) \justify-line { "Book" "2.—Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(27.95 . -103.87) \fontsize #2.80 \override #'(line-width . 44.09) \justify-line { "Book" "3.—Eight" "Difficult" "Exercises" }
  \translate #'(20.62 . -103.08) \draw-line #'(6.07 . 0.00)
  \translate #'(25.77 . -102.55) \draw-line #'(0.92 . -0.53)
  \translate #'(25.77 . -103.61) \draw-line #'(0.92 . 0.53)
  \translate #'(43.92 . -116.42) \fontsize #1.04 \bold \override #'(line-width . 23.50) \justify-line { "1.25" "EACH" "BOOK" }
  \translate #'(39.76 . -133.31) \fontsize #3.78 \override #'(line-width . 24.03) \justify-line { "CARL" "FISCHER" }
  \translate #'(50.79 . -134.24) \fontsize #-5.66 "INC."
  \translate #'(39.96 . -136.02) \fontsize #-2.15 \override #'(line-width . 23.83) \justify-line { "62" "Cooper" "Square," "New" "York" "3" }
  \translate #'(40.03 . -138.00) \fontsize #-4.32 \override #'(line-width . 30.03) \justify-line { "BOSTON" "•" "CHICAGO" "•" "DALLAS" "•" "LOS" "ANGELES" }
}
}

% the title page
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(0.16 . -1.33) \draw-line #'(111.10 . 0.00)
  \translate #'(0.16 . -155.59) \draw-line #'(111.10 . 0.00)
  \translate #'(0.16 . -155.59) \draw-line #'(0.00 . 154.27)
  \translate #'(111.25 . -155.59) \draw-line #'(0.00 . 154.27)
  \translate #'(1.74 . -2.91) \draw-line #'(107.93 . 0.00)
  \translate #'(1.74 . -154.01) \draw-line #'(107.93 . 0.00)
  \translate #'(1.74 . -154.01) \draw-line #'(0.00 . 151.10)
  \translate #'(109.67 . -154.01) \draw-line #'(0.00 . 151.10)
  \translate #'(36.86 . -30.57) \fontsize #8.74 \bold \override #'(line-width . 40.00) \justify-line { "E." "KOEHLER" }
  \translate #'(50.13 . -41.72) \fontsize #3.89 \bold \override #'(line-width . 11.16) \justify-line { "Op." "33" }
  \translate #'(41.89 . -58.56) \fontsize #6.70 \bold "EXERCISES"
  \translate #'(50.33 . -66.87) \fontsize #0.70 \bold \override #'(line-width . 11.49) \justify-line { "FOR" "THE" }
  \translate #'(49.40 . -74.99) \fontsize #5.14 \bold "FLUTE"
  \translate #'(25.70 . -89.45) \fontsize #1.11 \bold \override #'(line-width . 10.36) \justify-line { "BOOK" "I." }
  \translate #'(40.75 . -89.45) \fontsize #2.56 \bold \override #'(line-width . 33.20) \justify-line { "Fifteen" "Easy" "Exercises" }
  \translate #'(25.70 . -95.52) \fontsize #1.23 \bold \override #'(line-width . 11.62) \justify-line { "BOOK" "II." }
  \translate #'(40.75 . -95.52) \fontsize #2.29 \bold \override #'(line-width . 49.90) \justify-line { "Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(25.70 . -101.20) \fontsize #1.33 \bold \override #'(line-width . 12.87) \justify-line { "BOOK" "III." }
  \translate #'(40.75 . -101.20) \fontsize #2.56 \bold \override #'(line-width . 36.57) \justify-line { "Eight" "Difficult" "Exercises" }
  \translate #'(42.14 . -144.57) \fontsize #5.19 \bold \override #'(line-width . 33.80) \justify-line { "Carl" "Fischer" "Inc." }
  \translate #'(28.67 . -148.33) \fontsize #-1.17 \bold "BOSTON"
  \translate #'(49.07 . -148.40) \fontsize #0.34 \bold \override #'(line-width . 14.72) \justify-line { "NEW" "YORK" }
  \translate #'(80.43 . -148.40) \fontsize #-1.54 \bold "CHICAGO"
  \translate #'(49.01 . -150.58) \fontsize #-0.77 \bold \override #'(line-width . 15.05) \justify-line { "Cooper" "Square" }
}
}
% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(2.27 . -4.73) \draw-line #'(106.94 . 0.00)
  \translate #'(2.27 . -151.27) \draw-line #'(106.94 . 0.00)
  \translate #'(2.27 . -151.27) \draw-line #'(0.00 . 146.54)
  \translate #'(109.21 . -151.27) \draw-line #'(0.00 . 146.54)
  \translate #'(22.47 . -33.11) \fontsize #10.55 "ERNESTO KÖHLER"
  \translate #'(50.00 . -44.33) \fontsize #5.19 "Op. 33"
  \translate #'(35.96 . -62.15) \fontsize #8.56 "35 EXERCISES"
  \translate #'(50.03 . -70.41) \fontsize #1.68 "FOR THE"
  \translate #'(37.67 . -83.94) \fontsize #14.28 "FLUTE"
  \translate #'(49.14 . -92.52) \draw-line #'(13.20 . 0.00)
  \translate #'(45.84 . -107.04) \fontsize #6.70 "BOOK III"
  \translate #'(34.89 . -113.97) \fontsize #5.19 "Eight Difficult Exercises"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -20.57) \fontsize #7.68 "Contents"
  \translate #'(18.11 . -33.11) \fontsize #2.0 "No. 1. Andante mosso, E minor"
  \translate #'(56.92 . -33.11) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(92.20 . -33.11) \fontsize #2.0 "1"
  \translate #'(18.11 . -39.71) \fontsize #2.0 "No. 2. Moderato, A minor"
  \translate #'(51.38 . -39.71) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -39.71) \fontsize #2.0 "4"
  \translate #'(18.11 . -46.31) \fontsize #2.0 "No. 3. Presto, A major"
  \translate #'(47.23 . -46.31) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -46.31) \fontsize #2.0 "6"
  \translate #'(18.11 . -52.91) \fontsize #2.0 "No. 4. Moderato, D major"
  \translate #'(51.38 . -52.91) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.75 . -52.91) \fontsize #2.0 "8"
  \translate #'(18.11 . -59.51) \fontsize #2.0 "No. 5. Allegro, G major"
  \translate #'(47.23 . -59.51) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.54 . -59.51) \fontsize #2.0 "10"
  \translate #'(18.11 . -66.12) \fontsize #2.0 "No. 6. Allegro, C minor"
  \translate #'(48.61 . -66.12) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.69 . -66.12) \fontsize #2.0 "12"
  \translate #'(18.11 . -72.72) \fontsize #2.0 "No. 7. Allegro spiritoso, F-sharp minor"
  \translate #'(66.60 . -72.72) \fontsize #2.0 ". . . . . . . . . . . . . . . ."
  \translate #'(90.67 . -72.72) \fontsize #2.0 "14"
  \translate #'(18.11 . -79.32) \fontsize #2.0 "No. 8. Adagio, G major"
  \translate #'(47.23 . -79.32) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.67 . -79.32) \fontsize #2.0 "16"
}
}
%}
