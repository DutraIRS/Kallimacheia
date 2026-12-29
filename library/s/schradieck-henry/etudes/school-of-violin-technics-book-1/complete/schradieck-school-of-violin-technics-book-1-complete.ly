\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I: the front pages. The twenty numbers are in the folders
% beside this one; site/books.py puts the book together. The scan has no page before the music.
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
  \translate #'(21.14 . -33.11) \fontsize #9.85 "HENRY SCHRADIECK"
  \translate #'(40.79 . -58.19) \fontsize #4.77 "THE SCHOOL OF"
  \translate #'(17.62 . -68.76) \fontsize #11.98 "VIOLIN TECHNICS"
  \translate #'(49.14 . -79.32) \draw-line #'(13.20 . 0.00)
  \translate #'(47.01 . -93.18) \fontsize #7.36 "BOOK I"
  \translate #'(26.45 . -103.74) \fontsize #5.19 "Exercises for Promoting Dexterity"
  \translate #'(35.17 . -109.02) \fontsize #5.19 "in the Various Positions"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -20.57) \fontsize #7.68 "Contents"
  \translate #'(9.53 . -33.11) \fontsize #1.7 "I. Exercises on One String, A major"
  \translate #'(52.90 . -33.11) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.82 . -33.11) \fontsize #1.7 "1"
  \translate #'(9.53 . -38.72) \fontsize #1.7 "II. A minor"
  \translate #'(24.83 . -38.72) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.50 . -38.72) \fontsize #1.7 "3"
  \translate #'(9.53 . -44.33) \fontsize #1.7 "III. Exercises on Two Strings, D major"
  \translate #'(55.57 . -44.33) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.47 . -44.33) \fontsize #1.7 "4"
  \translate #'(9.53 . -49.94) \fontsize #1.7 "IV. Exercises to be practised with wrist-movement only, D major"
  \translate #'(86.32 . -49.94) \fontsize #1.7 ". . . . . . ."
  \translate #'(100.57 . -49.94) \fontsize #1.7 "5"
  \translate #'(9.53 . -55.55) \fontsize #1.7 "V. Exercises on Three Strings, E major"
  \translate #'(55.57 . -55.55) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.63 . -55.55) \fontsize #1.7 "7"
  \translate #'(9.53 . -61.16) \fontsize #1.7 "VI. Exercises on Four Strings, G major"
  \translate #'(55.57 . -61.16) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.39 . -61.16) \fontsize #1.7 "8"
  \translate #'(9.53 . -66.78) \fontsize #1.7 "VII."
  \translate #'(16.81 . -66.78) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.47 . -66.78) \fontsize #1.7 "9"
  \translate #'(9.53 . -72.39) \fontsize #1.7 "VIII. Exercises in the Second Position, B-flat major"
  \translate #'(70.28 . -72.39) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . ."
  \translate #'(99.22 . -72.39) \fontsize #1.7 "10"
  \translate #'(9.53 . -78.00) \fontsize #1.7 "IX. Exercises in the First and Second Positions, A major"
  \translate #'(75.62 . -78.00) \fontsize #1.7 ". . . . . . . . . . . . . . ."
  \translate #'(99.70 . -78.00) \fontsize #1.7 "11"
  \translate #'(9.53 . -83.61) \fontsize #1.7 "X. Exercises in the Third Position, D major"
  \translate #'(60.92 . -83.61) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.38 . -83.61) \fontsize #1.7 "13"
  \translate #'(9.53 . -89.22) \fontsize #1.7 "XI. Exercises in the First, Second and Third Positions, A-flat major"
  \translate #'(88.99 . -89.22) \fontsize #1.7 ". . . . ."
  \translate #'(99.44 . -89.22) \fontsize #1.7 "15"
  \translate #'(9.53 . -94.83) \fontsize #1.7 "XII. Exercises in the Fourth Position, D major"
  \translate #'(64.93 . -94.83) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.51 . -94.83) \fontsize #1.7 "17"
  \translate #'(9.53 . -100.44) \fontsize #1.7 "XIII. Exercises on the First, Second, Third and Fourth Positions, B major"
  \translate #'(95.68 . -100.44) \fontsize #1.7 ""
  \translate #'(99.34 . -100.44) \fontsize #1.7 "19"
  \translate #'(9.53 . -106.05) \fontsize #1.7 "XIV. Exercises in the Fifth Position, E major"
  \translate #'(62.26 . -106.05) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.36 . -106.05) \fontsize #1.7 "21"
  \translate #'(9.53 . -111.66) \fontsize #1.7 "XV. Exercises passing through Five Positions, A major"
  \translate #'(74.29 . -111.66) \fontsize #1.7 ". . . . . . . . . . . . . . . ."
  \translate #'(99.04 . -111.66) \fontsize #1.7 "23"
  \translate #'(9.53 . -117.27) \fontsize #1.7 "XVI. Exercises in the Sixth Position, F major"
  \translate #'(63.59 . -117.27) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.10 . -117.27) \fontsize #1.7 "25"
  \translate #'(9.53 . -122.88) \fontsize #1.7 "XVII. Exercises passing through Six Positions, B major"
  \translate #'(74.29 . -122.88) \fontsize #1.7 ". . . . . . . . . . . . . . . ."
  \translate #'(99.17 . -122.88) \fontsize #1.7 "27"
  \translate #'(9.53 . -128.49) \fontsize #1.7 "XVIII. Exercises in the Seventh Position"
  \translate #'(58.25 . -128.49) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.00 . -128.49) \fontsize #1.7 "29"
  \translate #'(9.53 . -134.11) \fontsize #1.7 "XIX. D major"
  \translate #'(27.50 . -134.11) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.38 . -134.11) \fontsize #1.7 "31"
  \translate #'(9.53 . -139.72) \fontsize #1.7 "XX."
  \translate #'(16.81 . -139.72) \fontsize #1.7 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.06 . -139.72) \fontsize #1.7 "33"
}
}
%}
