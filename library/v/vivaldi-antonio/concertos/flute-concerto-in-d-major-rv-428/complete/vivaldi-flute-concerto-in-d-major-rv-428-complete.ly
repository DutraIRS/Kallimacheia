\version "2.26.0"

% Antonio Vivaldi, Concerto for Flute and String Orchestra, Op. 10, No. 3, RV 428: the front pages. The three movements
% are in the folders beside this one; site/books.py puts the book together.
#(set-global-staff-size 20)

\paper {
  paper-width = 254\mm
  paper-height = 330.2\mm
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
% the cover, and the empty page after it
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(105.10 . -16.33) \fontsize #7.09 "ANTONIO"
  \translate #'(80.48 . -26.10) \bold \fontsize #13.42 "VIVALDI"
  \translate #'(103.70 . -31.72) \fontsize #5.65 "(1678 – 1741)"
  \translate #'(65.68 . -74.56) \bold \fontsize #9.91 "CONCERTO NO. 3"
  \translate #'(104.91 . -80.10) \fontsize #7.09 "in D major"
  \translate #'(63.31 . -85.32) \fontsize #7.09 "for Flute and String Orchestra"
  \translate #'(95.93 . -100.02) \bold \italic \fontsize #6.40 "'Il Cardellino'"
  \translate #'(95.66 . -104.84) \fontsize #6.40 "Op. 10 (RV 428)"
  \translate #'(94.70 . -167.29) \bold \fontsize #7.09 "FULL SCORE"
}
}
\bookpart {
\markup \with-color #white "."
}
% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(7.97 . -13.86) \draw-line #'(117.23 . 0.00)
  \translate #'(7.97 . -170.92) \draw-line #'(117.23 . 0.00)
  \translate #'(7.97 . -170.92) \draw-line #'(0.00 . 157.06)
  \translate #'(125.19 . -170.92) \draw-line #'(0.00 . 157.06)
  \translate #'(31.56 . -45.16) \fontsize #11.06 "ANTONIO VIVALDI"
  \translate #'(36.40 . -78.17) \fontsize #12.62 "Flute Concerto"
  \translate #'(53.25 . -87.27) \fontsize #8.33 "in D major"
  \translate #'(59.75 . -97.52) \draw-line #'(13.66 . 0.00)
  \translate #'(52.28 . -112.31) \fontsize #7.82 "Il gardellino"
  \translate #'(46.35 . -120.85) \fontsize #5.41 "Op. 10, No. 3 (RV 428)"
  \translate #'(57.93 . -154.99) \fontsize #5.41 "Full score"
}
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(54.78 . -32.64) \fontsize #8.81 "Contents"
  \translate #'(17.07 . -49.71) \fontsize #3.00 "I. Allegro"
  \translate #'(32.58 . -49.71) \fontsize #3.00 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(114.78 . -49.71) \fontsize #3.00 "1"
  \translate #'(17.07 . -57.11) \fontsize #3.00 "II. Larghetto cantabile"
  \translate #'(49.66 . -57.11) \fontsize #3.00 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(114.37 . -57.11) \fontsize #3.00 "9"
  \translate #'(17.07 . -64.51) \fontsize #3.00 "III. Allegro"
  \translate #'(35.68 . -64.51) \fontsize #3.00 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(112.91 . -64.51) \fontsize #3.00 "10"
}
}
%}
