\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33: the front pages of Book I (Carl Fischer). The exercises are in the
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
  \translate #'(0.09 . -3.67) \draw-line #'(111.10 . 0.00)
  \translate #'(0.09 . -152.92) \draw-line #'(111.10 . 0.00)
  \translate #'(0.09 . -152.92) \draw-line #'(0.00 . 149.25)
  \translate #'(111.19 . -152.92) \draw-line #'(0.00 . 149.25)
  \translate #'(6.69 . -10.80) \draw-line #'(97.89 . 0.00)
  \translate #'(6.69 . -145.66) \draw-line #'(97.89 . 0.00)
  \translate #'(6.69 . -145.66) \draw-line #'(0.00 . 134.86)
  \translate #'(104.59 . -145.66) \draw-line #'(0.00 . 134.86)
  \translate #'(0.95 . -1.56) \fontsize #1.04 \bold \override #'(line-width . 9.70) \justify-line { "BOOK" "I" }
  \translate #'(0.16 . -155.30) \fontsize #0.70 \override #'(line-width . 8.05) \justify-line { "O" "2195" }
  \translate #'(21.35 . -26.18) \fontsize #9.85 \override #'(line-width . 69.71) \justify-line { "ERNESTO" "KOEHLER" }
  \translate #'(50.59 . -35.09) \fontsize #4.68 \override #'(line-width . 10.96) \justify-line { "OP." "33" }
  \translate #'(40.09 . -44.13) \fontsize #6.70 \override #'(line-width . 32.35) \justify-line { "35" "EXERCISES" }
  \translate #'(53.30 . -51.86) \fontsize #2.61 "FOR"
  \translate #'(36.13 . -66.91) \fontsize #15.20 "FLUTE"
  \translate #'(49.63 . -76.81) \draw-line #'(13.20 . 0.00)
  \translate #'(28.21 . -93.51) \fontsize #2.74 \override #'(line-width . 40.99) \justify-line { "Book" "1.—Fifteen" "Easy" "Exercises" }
  \translate #'(20.62 . -92.72) \draw-line #'(6.07 . 0.00)
  \translate #'(25.77 . -92.19) \draw-line #'(0.92 . -0.53)
  \translate #'(25.77 . -93.25) \draw-line #'(0.92 . 0.53)
  \translate #'(28.21 . -98.39) \fontsize #2.46 \override #'(line-width . 55.84) \justify-line { "Book" "2.—Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(28.21 . -103.48) \fontsize #2.75 \override #'(line-width . 43.83) \justify-line { "Book" "3.—Eight" "Difficult" "Exercises" }
  \translate #'(43.99 . -115.89) \fontsize #1.04 \bold \override #'(line-width . 23.50) \justify-line { "1.25" "EACH" "BOOK" }
  \translate #'(39.96 . -132.98) \fontsize #3.76 \override #'(line-width . 23.96) \justify-line { "CARL" "FISCHER" }
  \translate #'(50.92 . -133.91) \fontsize #-5.66 "INC."
  \translate #'(40.16 . -135.69) \fontsize #-2.15 \override #'(line-width . 23.76) \justify-line { "62" "Cooper" "Square," "New" "York" "3" }
  \translate #'(40.16 . -137.21) \fontsize #-4.32 \override #'(line-width . 29.84) \justify-line { "BOSTON" "•" "CHICAGO" "•" "DALLAS" "•" "LOS" "ANGELES" }
}
}

% the title page
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(23.79 . -40.67) \draw-line #'(61.98 . 0.00)
  \translate #'(23.79 . -124.04) \draw-line #'(61.98 . 0.00)
  \translate #'(23.79 . -124.04) \draw-line #'(0.00 . 83.37)
  \translate #'(85.77 . -124.04) \draw-line #'(0.00 . 83.37)
  \translate #'(23.79 . -48.59) \draw-line #'(61.98 . 0.00)
  \translate #'(23.79 . -113.68) \draw-line #'(61.98 . 0.00)
  \translate #'(29.80 . -45.82) \fontsize #0.19 \bold \override #'(line-width . 49.64) \justify-line { "CARL" "FISCHER’S" "CELEBRATED" "METHODS" }
  \translate #'(37.92 . -63.24) \fontsize #7.03 \bold \override #'(line-width . 32.81) \justify-line { "E." "KOEHLER" }
  \translate #'(51.58 . -70.77) \fontsize #-0.13 \override #'(line-width . 6.20) \justify-line { "Op." "33" }
  \translate #'(33.10 . -80.80) \fontsize #4.77 \override #'(line-width . 43.43) \justify-line { "Exercises" "for" "the" "Flute" }
  \translate #'(30.32 . -91.69) \fontsize #-0.49 \override #'(line-width . 7.59) \justify-line { "BOOK" "I." }
  \translate #'(41.41 . -91.69) \fontsize #-0.02 \override #'(line-width . 24.62) \justify-line { "Fifteen" "Easy" "Exercises" }
  \translate #'(30.32 . -94.93) \fontsize #-0.29 \override #'(line-width . 8.58) \justify-line { "BOOK" "II." }
  \translate #'(41.41 . -94.93) \fontsize #-0.02 \override #'(line-width . 36.97) \justify-line { "Twelve" "Medium" "Difficult" "Exercises" }
  \translate #'(30.32 . -98.10) \fontsize #-0.12 \override #'(line-width . 9.57) \justify-line { "BOOK" "III." }
  \translate #'(41.41 . -98.10) \fontsize #-0.02 \override #'(line-width . 26.40) \justify-line { "Eight" "Difficult" "Exercises" }
  \translate #'(40.69 . -117.97) \fontsize #3.69 \override #'(line-width . 23.76) \justify-line { "CARL" "FISCHER" }
  \translate #'(51.78 . -118.89) \fontsize #-5.66 "INC."
  \translate #'(40.89 . -120.67) \fontsize #-2.15 \override #'(line-width . 23.57) \justify-line { "62" "Cooper" "Square," "New" "York" "3" }
  \translate #'(40.89 . -122.19) \fontsize #-4.32 \override #'(line-width . 28.85) \justify-line { "BOSTON" "•" "CHICAGO" "•" "DALLAS" "•" "LOS" "ANGELES" }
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
  \translate #'(47.66 . -107.04) \fontsize #6.70 "BOOK I"
  \translate #'(36.51 . -113.97) \fontsize #5.19 "Fifteen Easy Exercises"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -20.57) \fontsize #7.68 "Contents"
  \translate #'(18.11 . -33.11) \fontsize #2.0 "No. 1. Allegro moderato, C major"
  \translate #'(59.68 . -33.11) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . ."
  \translate #'(92.20 . -33.11) \fontsize #2.0 "1"
  \translate #'(18.11 . -39.71) \fontsize #2.0 "No. 2. Allegretto, G major"
  \translate #'(51.38 . -39.71) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.85 . -39.71) \fontsize #2.0 "2"
  \translate #'(18.11 . -46.31) \fontsize #2.0 "No. 3. Allegro, F major"
  \translate #'(47.23 . -46.31) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.87 . -46.31) \fontsize #2.0 "3"
  \translate #'(18.11 . -52.91) \fontsize #2.0 "No. 4. Allegretto vivo, A major"
  \translate #'(56.92 . -52.91) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -52.91) \fontsize #2.0 "4"
  \translate #'(18.11 . -59.51) \fontsize #2.0 "No. 5. Allegretto, G major"
  \translate #'(51.38 . -59.51) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.94 . -59.51) \fontsize #2.0 "5"
  \translate #'(18.11 . -66.12) \fontsize #2.0 "No. 6. Allegro, E minor"
  \translate #'(48.61 . -66.12) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -66.12) \fontsize #2.0 "6"
  \translate #'(18.11 . -72.72) \fontsize #2.0 "No. 7. Allegretto, D minor"
  \translate #'(51.38 . -72.72) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(92.01 . -72.72) \fontsize #2.0 "7"
  \translate #'(18.11 . -79.32) \fontsize #2.0 "No. 8. Allegro moderato, B-flat major"
  \translate #'(65.22 . -79.32) \fontsize #2.0 ". . . . . . . . . . . . . . . . ."
  \translate #'(91.75 . -79.32) \fontsize #2.0 "8"
  \translate #'(18.11 . -85.92) \fontsize #2.0 "No. 9. Allegretto, G minor"
  \translate #'(51.38 . -85.92) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.83 . -85.92) \fontsize #2.0 "9"
  \translate #'(18.11 . -92.52) \fontsize #2.0 "No. 10. Moderato, D major"
  \translate #'(52.76 . -92.52) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.54 . -92.52) \fontsize #2.0 "10"
  \translate #'(18.11 . -99.12) \fontsize #2.0 "No. 11. Allegro, A minor"
  \translate #'(48.61 . -99.12) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(91.04 . -99.12) \fontsize #2.0 "11"
  \translate #'(18.11 . -105.72) \fontsize #2.0 "No. 12. Moderato, E-flat major"
  \translate #'(56.92 . -105.72) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.69 . -105.72) \fontsize #2.0 "12"
  \translate #'(18.11 . -112.32) \fontsize #2.0 "No. 13. Andantino, B minor"
  \translate #'(52.76 . -112.32) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.71 . -112.32) \fontsize #2.0 "13"
  \translate #'(18.11 . -118.92) \fontsize #2.0 "No. 14. Allegro, A major"
  \translate #'(48.61 . -118.92) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.67 . -118.92) \fontsize #2.0 "14"
  \translate #'(18.11 . -125.52) \fontsize #2.0 "No. 15. Moderato, E major"
  \translate #'(51.38 . -125.52) \fontsize #2.0 ". . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(90.77 . -125.52) \fontsize #2.0 "15"
}
}
%}
