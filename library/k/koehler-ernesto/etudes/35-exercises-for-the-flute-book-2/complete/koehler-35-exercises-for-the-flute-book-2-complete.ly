\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33: the front pages of Book II (Carl Fischer). The exercises are in the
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
  \translate #'(-0.50 . -6.01) \draw-line #'(112.02 . 0.00)
  \translate #'(-0.50 . -155.59) \draw-line #'(112.02 . 0.00)
  \translate #'(-0.50 . -155.59) \draw-line #'(0.00 . 149.58)
  \translate #'(111.52 . -155.59) \draw-line #'(0.00 . 149.58)
  \translate #'(6.56 . -13.47) \draw-line #'(98.03 . 0.00)
  \translate #'(6.56 . -148.33) \draw-line #'(98.03 . 0.00)
  \translate #'(6.56 . -148.33) \draw-line #'(0.00 . 134.86)
  \translate #'(104.59 . -148.33) \draw-line #'(0.00 . 134.86)
  \translate #'(0.95 . -3.90) \fontsize #1.04 \bold \override #'(line-width . 11.16) \justify-line { "BOOK" "II" }
  \translate #'(20.49 . -28.72) \fontsize #9.85 \override #'(line-width . 70.04) \justify-line { "ERNESTO" "KOEHLER" }
  \translate #'(50.13 . -37.50) \fontsize #4.57 \override #'(line-width . 10.83) \justify-line { "OP." "33" }
  \translate #'(39.43 . -46.74) \fontsize #6.70 \override #'(line-width . 32.54) \justify-line { "35" "EXERCISES" }
  \translate #'(52.79 . -54.33) \fontsize #2.83 "FOR"
  \translate #'(35.67 . -69.65) \fontsize #15.28 "FLUTE"
  \translate #'(49.37 . -79.55) \draw-line #'(13.20 . 0.00)
  \translate #'(28.08 . -96.25) \fontsize #2.76 \override #'(line-width . 41.06) \justify-line { "Book" "1.—Fifteen" "Easy" "Exercises" }
  \translate #'(28.08 . -101.13) \fontsize #2.52 \override #'(line-width . 56.24) \justify-line { "Book" "2.—Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(20.62 . -100.34) \draw-line #'(6.07 . 0.00)
  \translate #'(25.77 . -99.81) \draw-line #'(0.92 . -0.53)
  \translate #'(25.77 . -100.87) \draw-line #'(0.92 . 0.53)
  \translate #'(28.08 . -106.28) \fontsize #2.78 \override #'(line-width . 43.96) \justify-line { "Book" "3.—Eight" "Difficult" "Exercises" }
  \translate #'(43.99 . -118.76) \fontsize #1.04 \bold \override #'(line-width . 23.57) \justify-line { "1.25" "EACH" "BOOK" }
  \translate #'(40.16 . -135.86) \fontsize #3.76 \override #'(line-width . 23.96) \justify-line { "CARL" "FISCHER" }
  \translate #'(51.12 . -136.78) \fontsize #-5.66 "INC."
  \translate #'(40.36 . -138.56) \fontsize #-2.15 \override #'(line-width . 23.76) \justify-line { "62" "Cooper" "Square," "New" "York" "3" }
  \translate #'(40.36 . -140.08) \fontsize #-4.32 \override #'(line-width . 19.61) \justify-line { "BOSTON" "•" "CHICAGO" "•" "DALLAS" }
}
}

% the title page
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(2.80 . -4.89) \draw-line #'(106.47 . 0.00)
  \translate #'(2.80 . -152.62) \draw-line #'(106.47 . 0.00)
  \translate #'(2.80 . -152.62) \draw-line #'(0.00 . 147.73)
  \translate #'(109.27 . -152.62) \draw-line #'(0.00 . 147.73)
  \translate #'(4.38 . -6.47) \draw-line #'(103.31 . 0.00)
  \translate #'(4.38 . -151.04) \draw-line #'(103.31 . 0.00)
  \translate #'(4.38 . -151.04) \draw-line #'(0.00 . 144.56)
  \translate #'(107.69 . -151.04) \draw-line #'(0.00 . 144.56)
  \translate #'(37.78 . -32.75) \fontsize #8.35 \bold \override #'(line-width . 38.22) \justify-line { "E." "KOEHLER" }
  \translate #'(50.59 . -43.31) \fontsize #4.42 \override #'(line-width . 10.50) \justify-line { "Op." "33" }
  \translate #'(44.17 . -59.75) \fontsize #6.34 "EXERCISES"
  \translate #'(50.79 . -67.60) \fontsize #-0.41 \override #'(line-width . 10.96) \justify-line { "FOR" "THE" }
  \translate #'(50.57 . -75.46) \fontsize #4.77 "FLUTE"
  \translate #'(27.35 . -89.38) \fontsize #1.93 \override #'(line-width . 10.03) \justify-line { "BOOK" "I." }
  \translate #'(42.01 . -89.38) \fontsize #2.56 \override #'(line-width . 31.42) \justify-line { "Fifteen" "Easy" "Exercises" }
  \translate #'(27.35 . -94.99) \fontsize #1.93 \override #'(line-width . 11.09) \justify-line { "BOOK" "II." }
  \translate #'(42.01 . -94.99) \fontsize #2.56 \override #'(line-width . 47.53) \justify-line { "Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(27.35 . -100.61) \fontsize #1.75 \override #'(line-width . 11.88) \justify-line { "BOOK" "III." }
  \translate #'(42.01 . -100.61) \fontsize #2.56 \override #'(line-width . 34.66) \justify-line { "Eight" "Difficult" "Exercises" }
  \translate #'(39.83 . -133.61) \fontsize #3.69 \override #'(line-width . 23.76) \justify-line { "CARL" "FISCHER" }
  \translate #'(50.92 . -134.53) \fontsize #-5.66 "INC."
  \translate #'(40.03 . -136.32) \fontsize #-2.15 \override #'(line-width . 23.57) \justify-line { "62" "Cooper" "Square," "New" "York" "3" }
  \translate #'(40.03 . -137.84) \fontsize #-4.32 \override #'(line-width . 20.79) \justify-line { "BOSTON" "•" "CHICAGO" "•" "DALLAS" }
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
  \translate #'(46.75 . -107.04) \fontsize #6.70 "BOOK II"
  \translate #'(25.70 . -113.97) \fontsize #5.19 "Twelve Medium Difficult Exercises"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -20.57) \fontsize #7.68 "Contents"
  \translate #'(18.11 . -33.11) \fontsize #2.0 "No. 1. Allegro, C major"
  \translate #'(47.23 . -33.11) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(92.20 . -33.11) \fontsize #2.0 "1"
  \translate #'(18.11 . -39.71) \fontsize #2.0 "No. 2. Allegro moderato, A major"
  \translate #'(59.68 . -39.71) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.85 . -39.71) \fontsize #2.0 "2"
  \translate #'(18.11 . -46.31) \fontsize #2.0 "No. 3. Andante, E minor"
  \translate #'(50.00 . -46.31) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.87 . -46.31) \fontsize #2.0 "3"
  \translate #'(18.11 . -52.91) \fontsize #2.0 "No. 4. Allegro, A minor"
  \translate #'(48.61 . -52.91) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -52.91) \fontsize #2.0 "4"
  \translate #'(18.11 . -59.51) \fontsize #2.0 "No. 5. Moderato, D major"
  \translate #'(51.38 . -59.51) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.94 . -59.51) \fontsize #2.0 "5"
  \translate #'(18.11 . -66.12) \fontsize #2.0 "No. 6. Presto, D minor"
  \translate #'(47.23 . -66.12) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(92.01 . -66.12) \fontsize #2.0 "7"
  \translate #'(18.11 . -72.72) \fontsize #2.0 "No. 7. Allegretto, D major"
  \translate #'(51.38 . -72.72) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -72.72) \fontsize #2.0 "9"
  \translate #'(18.11 . -79.32) \fontsize #2.0 "No. 8. Tempo di Valse moderato, D minor"
  \translate #'(70.75 . -79.32) \fontsize #2.0 ". . . . . . . . . . . . ."
  \translate #'(91.04 . -79.32) \fontsize #2.0 "11"
  \translate #'(18.11 . -85.92) \fontsize #2.0 "No. 9. Allegro moderato, C major"
  \translate #'(59.68 . -85.92) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.71 . -85.92) \fontsize #2.0 "13"
  \translate #'(18.11 . -92.52) \fontsize #2.0 "No. 10. Adagio patetico, A minor"
  \translate #'(59.68 . -92.52) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.67 . -92.52) \fontsize #2.0 "14"
  \translate #'(18.11 . -99.12) \fontsize #2.0 "No. 11. Moderato, D major"
  \translate #'(51.38 . -99.12) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.77 . -99.12) \fontsize #2.0 "15"
  \translate #'(18.11 . -105.72) \fontsize #2.0 "No. 12. Allegro vivace, A minor"
  \translate #'(56.92 . -105.72) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.84 . -105.72) \fontsize #2.0 "17"
}
}
%}
