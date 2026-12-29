\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1: the front pages. The twenty-nine numbers are in the folders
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
  \translate #'(29.07 . -33.11) \fontsize #9.85 "OTAKAR ŠEVČÍK"
  \translate #'(45.13 . -58.19) \fontsize #4.77 "SCHOOL OF"
  \translate #'(17.62 . -68.76) \fontsize #11.98 "VIOLIN TECHNICS"
  \translate #'(49.14 . -79.32) \draw-line #'(13.20 . 0.00)
  \translate #'(39.85 . -93.18) \fontsize #7.36 "OP. 1, BOOK 1"
  \translate #'(30.05 . -103.74) \fontsize #5.19 "Exercises in the First Position"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.38 . -18.59) \fontsize #7.68 "Contents"
  \translate #'(9.53 . -27.83) \fontsize #1.4 "1. Finger-exercises on One String"
  \translate #'(47.90 . -27.83) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.86 . -27.83) \fontsize #1.4 "1"
  \translate #'(9.53 . -32.19) \fontsize #1.4 "2."
  \translate #'(14.33 . -32.19) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.55 . -32.19) \fontsize #1.4 "3"
  \translate #'(9.53 . -36.54) \fontsize #1.4 "3."
  \translate #'(14.33 . -36.54) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -36.54) \fontsize #1.4 "4"
  \translate #'(9.53 . -40.90) \fontsize #1.4 "4."
  \translate #'(14.33 . -40.90) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.61 . -40.90) \fontsize #1.4 "5"
  \translate #'(9.53 . -45.26) \fontsize #1.4 "5."
  \translate #'(14.33 . -45.26) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -45.26) \fontsize #1.4 "6"
  \translate #'(9.53 . -49.61) \fontsize #1.4 "6."
  \translate #'(14.33 . -49.61) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.52 . -49.61) \fontsize #1.4 "9"
  \translate #'(9.53 . -53.97) \fontsize #1.4 "7."
  \translate #'(14.33 . -53.97) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.77 . -53.97) \fontsize #1.4 "11"
  \translate #'(9.53 . -58.33) \fontsize #1.4 "8."
  \translate #'(14.33 . -58.33) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.53 . -58.33) \fontsize #1.4 "15"
  \translate #'(9.53 . -62.68) \fontsize #1.4 "9."
  \translate #'(14.33 . -62.68) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -62.68) \fontsize #1.4 "16"
  \translate #'(9.53 . -67.04) \fontsize #1.4 "10. Exercises on Two Strings"
  \translate #'(44.03 . -67.04) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.59 . -67.04) \fontsize #1.4 "17"
  \translate #'(9.53 . -71.40) \fontsize #1.4 "11. Practice for the Right Wrist"
  \translate #'(45.32 . -71.40) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -71.40) \fontsize #1.4 "19"
  \translate #'(9.53 . -75.75) \fontsize #1.4 "12. Scales"
  \translate #'(22.08 . -75.75) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(98.98 . -75.75) \fontsize #1.4 "20"
  \translate #'(9.53 . -80.11) \fontsize #1.4 "13. Scales in Thirds"
  \translate #'(33.70 . -80.11) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -80.11) \fontsize #1.4 "22"
  \translate #'(9.53 . -84.47) \fontsize #1.4 "14. Exercise in Sixths"
  \translate #'(34.99 . -84.47) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.11 . -84.47) \fontsize #1.4 "24"
  \translate #'(9.53 . -88.82) \fontsize #1.4 "15. Octaves"
  \translate #'(24.66 . -88.82) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.20 . -88.82) \fontsize #1.4 "25"
  \translate #'(9.53 . -93.18) \fontsize #1.4 "16. Ninths, Tenths, etc."
  \translate #'(37.57 . -93.18) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.10 . -93.18) \fontsize #1.4 "26"
  \translate #'(9.53 . -97.54) \fontsize #1.4 "17. Tonic Triads"
  \translate #'(29.83 . -97.54) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.27 . -97.54) \fontsize #1.4 "27"
  \translate #'(9.53 . -101.89) \fontsize #1.4 "18."
  \translate #'(15.62 . -101.89) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.03 . -101.89) \fontsize #1.4 "28"
  \translate #'(9.53 . -106.25) \fontsize #1.4 "19. Chromatic Scale"
  \translate #'(33.70 . -106.25) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.00 . -106.25) \fontsize #1.4 "30"
  \translate #'(9.53 . -110.61) \fontsize #1.4 "20. Chord of the Diminished Seventh"
  \translate #'(53.07 . -110.61) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.14 . -110.61) \fontsize #1.4 "32"
  \translate #'(9.53 . -114.96) \fontsize #1.4 "21."
  \translate #'(14.33 . -114.96) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -114.96) \fontsize #1.4 "34"
  \translate #'(9.53 . -119.32) \fontsize #1.4 "22. Arpeggios of Different Chords"
  \translate #'(49.19 . -119.32) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -119.32) \fontsize #1.4 "36"
  \translate #'(9.53 . -123.68) \fontsize #1.4 "23. Exercises in Double-stops"
  \translate #'(44.03 . -123.68) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.05 . -123.68) \fontsize #1.4 "38"
  \translate #'(9.53 . -128.03) \fontsize #1.4 "24."
  \translate #'(15.62 . -128.03) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -128.03) \fontsize #1.4 "39"
  \translate #'(9.53 . -132.39) \fontsize #1.4 "25."
  \translate #'(15.62 . -132.39) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.43 . -132.39) \fontsize #1.4 "41"
  \translate #'(9.53 . -136.75) \fontsize #1.4 "26. Exercises in All Keys"
  \translate #'(38.86 . -136.75) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.12 . -136.75) \fontsize #1.4 "43"
  \translate #'(9.53 . -141.10) \fontsize #1.4 "27. Exercises in Chords"
  \translate #'(37.57 . -141.10) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.09 . -141.10) \fontsize #1.4 "46"
  \translate #'(9.53 . -145.46) \fontsize #1.4 "28. The Same, with more difficult chords"
  \translate #'(56.94 . -145.46) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.25 . -145.46) \fontsize #1.4 "47"
  \translate #'(9.53 . -149.82) \fontsize #1.4 "29. Exercise in Various Bowings"
  \translate #'(47.90 . -149.82) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(99.01 . -149.82) \fontsize #1.4 "48"
}
}
%}
