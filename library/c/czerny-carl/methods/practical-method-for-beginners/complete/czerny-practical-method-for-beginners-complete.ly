\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Carl Czerny, Practical Method for Beginners on the Pianoforte, Op. 599: the front pages. The exercises are in
% the folders 001 to 100; site/books.py puts them together. Every line of words stands where the scan has it.
#(set-global-staff-size 20)

\paper {
  paper-width = 219.5\mm
  paper-height = 293\mm
  left-margin = 10\mm
  right-margin = 10\mm
  top-margin = 5\mm
  bottom-margin = 5\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  print-page-number = ##f
}

\header {
  tagline = ##f
}

% facsimile only: begin
% the title page
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "48.56"
\markup \line { \hspace #33.57 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #43.81 } \vspace #27.58 \line { \null } } }
\noPageBreak
\euterpes-space "-80.32"
\markup \line { \hspace #26.29 \fontsize #6.19 "Schirmer’s Library of Musical" \raise #0 "" }
\noPageBreak
\euterpes-space "2.22"
\markup \line { \hspace #48.36 \fontsize #5.76 "Classics" \raise #0 "" }
\noPageBreak
\euterpes-space "7.73"
\markup \line { \hspace #51.52 \fontsize #1.05 "Vol. 146" \raise #0 "" }
\noPageBreak
\euterpes-space "6.52"
\markup \line { \hspace #42.33 \fontsize #5.12 "CARL CZERNY" \raise #0 "" }
\noPageBreak
\euterpes-space "4.02"
\markup \line { \hspace #40.39 \fontsize #3.43 "P" \raise #0 "" }
\noPageBreak
\euterpes-space "-3.08"
\markup \line { \hspace #42.60 \fontsize #1.58 "RACTICAL" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.92"
\markup \line { \hspace #58.27 \fontsize #2.62 "M" \raise #0 "" }
\noPageBreak
\euterpes-space "-3.00"
\markup \line { \hspace #61.26 \fontsize #1.49 "ETHOD" \raise #0 "" }
\noPageBreak
\euterpes-space "1.79"
\markup \line { \hspace #54.47 \fontsize #-5.25 "FOR" \raise #0 "" }
\noPageBreak
\euterpes-space "2.35"
\markup \line { \hspace #43.95 \fontsize #5.12 "BEGINNERS" \raise #0 "" }
\noPageBreak
\euterpes-space "3.26"
\markup \line { \hspace #40.66 \fontsize #2.17 "ON THE PIANOFORTE" \raise #0 "" }
\noPageBreak
\euterpes-space "2.49"
\markup \line { \hspace #51.46 \fontsize #-0.56 "O" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #53.22 \fontsize #-1.44 "P." \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #56.30 \fontsize #-0.68 "599" \raise #0 "" }
\noPageBreak
\euterpes-space "8.86"
\markup \line { \hspace #43.95 \fontsize #-4.06 "EDITED, REVISED AND FINGERED" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.24"
\markup \line { \hspace #54.48 \fontsize #-4.36 "BY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.89"
\markup \line { \hspace #40.70 \fontsize #1.5 "GIUSEPPE BUONAMICI" \raise #0 "" }
\noPageBreak
\euterpes-space "5.27"
\markup \line { \hspace #37.16 \fontsize #0.66 "G. SCHIRMER, INC., NEW YORK" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.43"
\markup \line { \hspace #40.83 \bold \fontsize #-3.29 "Copyright, 1893, by G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "31.75"
\markup \line { \hspace #46.17 \bold \fontsize #-3.03 "Printed in the U. S. A." \raise #0 "" }
}

% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "43.87"
\markup \line { \hspace #25.57 \fontsize #12.14 "CARL CZERNY" \raise #0 "" }
\noPageBreak
\euterpes-space "12.18"
\markup \line { \hspace #25.52 \fontsize #8.62 "PRACTICAL METHOD" \raise #0 "" }
\noPageBreak
\euterpes-space "2.61"
\markup \line { \hspace #52.86 \fontsize #3.32 "FOR" \raise #0 "" }
\noPageBreak
\euterpes-space "5.73"
\markup \line { \hspace #32.83 \fontsize #11.12 "BEGINNERS" \raise #0 "" }
\noPageBreak
\euterpes-space "3.64"
\markup \line { \hspace #30.86 \fontsize #6.73 "ON THE PIANOFORTE" \raise #0 "" }
\noPageBreak
\euterpes-space "5.34"
\markup \line { \hspace #50.04 \fontsize #4.07 "Op. 599" \raise #0 "" }
}

% ===== page II (contents) =====
\bookpart {
\markup \vspace #1
\noPageBreak
\markup \line { \override #'(line-width . 113.53) \justify-line { "" \fontsize #7 "Contents" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1
\noPageBreak
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "First Lessons in learning the Notes" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 1" \hspace #2.35 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.96 \fontsize #0.9 "1" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 2" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.65 \fontsize #0.9 "2" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 3" \hspace #2.05 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.67 \fontsize #0.9 "3" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 4" \hspace #2.02 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.64 \fontsize #0.9 "4" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 5" \hspace #2.11 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.73 \fontsize #0.9 "5" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 6" \hspace #2.02 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.63 \fontsize #0.9 "6" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 7" \hspace #2.17 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.79 \fontsize #0.9 "7" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 8" \hspace #1.95 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.56 \fontsize #0.9 "8" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 9" \hspace #2.02 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #3.63 \fontsize #0.9 "9" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 10" \hspace #2.10 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.48 \fontsize #0.9 "10" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Five-finger Exercises with quiet Hand" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 11" \hspace #2.54 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.93 \fontsize #0.9 "11" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 12" \hspace #2.23 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.61 \fontsize #0.9 "12" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 13" \hspace #2.25 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.63 \fontsize #0.9 "13" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 14" \hspace #2.22 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "14" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 15" \hspace #2.31 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.69 \fontsize #0.9 "15" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 16" \hspace #2.21 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "16" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 17" \hspace #2.37 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.75 \fontsize #0.9 "17" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 18" \hspace #2.14 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.53 \fontsize #0.9 "18" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises within the Compass of an Octave, on white Keys only" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 19" \hspace #2.21 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "19" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 20" \hspace #1.79 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.17 \fontsize #0.9 "20" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 21" \hspace #2.23 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.61 \fontsize #0.9 "21" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 22" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.30 \fontsize #0.9 "22" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 23" \hspace #1.94 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.32 \fontsize #0.9 "23" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 24" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "24" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 25" \hspace #1.99 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.38 \fontsize #0.9 "25" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 26" \hspace #1.90 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "26" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises exceeding the Compass of an Octave, but only on white Keys" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 27" \hspace #2.06 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.44 \fontsize #0.9 "27" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 28" \hspace #1.83 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.21 \fontsize #0.9 "28" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 29" \hspace #1.90 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "29" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 30" \hspace #1.80 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.19 \fontsize #0.9 "30" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 31" \hspace #2.25 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.63 \fontsize #0.9 "31" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises for the Bass-Clef" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 32" \hspace #1.94 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.32 \fontsize #0.9 "32" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 33" \hspace #1.95 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.34 \fontsize #0.9 "33" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 34" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.31 \fontsize #0.9 "34" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 35" \hspace #2.01 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.39 \fontsize #0.9 "35" }
}
}

% ===== page III (contents) =====
\bookpart {
\markup \vspace #1
\noPageBreak
\markup \line { \override #'(line-width . 113.53) \justify-line { "" \fontsize #7 "Contents" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1
\noPageBreak
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises with Sharps and Flats" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 36" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.30 \fontsize #0.9 "36" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 37" \hspace #2.07 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.46 \fontsize #0.9 "37" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 38" \hspace #1.85 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.23 \fontsize #0.9 "38" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises in other easy Keys" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 39" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.30 \fontsize #0.9 "39" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 40" \hspace #3.01 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.16 \fontsize #0.9 "40" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 41" \hspace #2.22 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "41" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 42" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "42" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises with Rests and other Signs" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 43" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.31 \fontsize #0.9 "43" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 44" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "44" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 45" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "45" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 46" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "46" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 47" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.43 \fontsize #0.9 "47" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 48" \hspace #1.82 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "48" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 49" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "49" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 50" \hspace #1.86 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.25 \fontsize #0.9 "50" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 51" \hspace #2.31 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.69 \fontsize #0.9 "51" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 52" \hspace #1.99 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.38 \fontsize #0.9 "52" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 53" \hspace #2.01 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.39 \fontsize #0.9 "53" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 54" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "54" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 55" \hspace #2.07 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.45 \fontsize #0.9 "55" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 56" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "56" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 57" \hspace #2.13 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.52 \fontsize #0.9 "57" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises for the Attainment of Freedom and Agility" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 58" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "58" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 59" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "59" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 60" \hspace #3.00 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.15 \fontsize #0.9 "60" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 61" \hspace #2.21 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "61" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 62" \hspace #1.90 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "62" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 63" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.30 \fontsize #0.9 "63" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 64" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "64" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 65" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "65" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 66" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "A major" \hspace #2.09 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "66" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 67" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.42 \fontsize #0.9 "67" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 68" \hspace #1.81 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "68" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 69" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "69" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 70" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "E-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.31 \fontsize #0.9 "70" }
}
}

% ===== page IV (contents) =====
\bookpart {
\markup \vspace #1
\noPageBreak
\markup \line { \override #'(line-width . 113.53) \justify-line { "" \fontsize #7 "Contents" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #1
\noPageBreak
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Melodic Exercises with and without Embellishments" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 71" \hspace #2.37 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.75 \fontsize #0.9 "71" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 72" \hspace #2.06 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.44 \fontsize #0.9 "72" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 73" \hspace #2.07 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.46 \fontsize #0.9 "73" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 74" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.43 \fontsize #0.9 "74" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 75" \hspace #2.13 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "E-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.52 \fontsize #0.9 "75" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 76" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.42 \fontsize #0.9 "76" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 77" \hspace #2.19 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "A major" \hspace #2.09 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.58 \fontsize #0.9 "77" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 78" \hspace #1.97 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.35 \fontsize #0.9 "78" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 79" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.42 \fontsize #0.9 "79" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 80" \hspace #2.93 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.08 \fontsize #0.9 "80" }
}
\noPageBreak
\euterpes-space "0.9"
\markup \override #'(baseline-skip . 2.55) \column {
  \concat { \hspace #15.5 \italic \fontsize #0.9 "Exercises with Appoggiaturas and other useful Embellishments" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 81" \hspace #2.14 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.53 \fontsize #0.9 "81" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 82" \hspace #1.83 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.21 \fontsize #0.9 "82" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 83" \hspace #1.85 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.23 \fontsize #0.9 "83" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 84" \hspace #1.82 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "84" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 85" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "85" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 86" \hspace #1.81 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "86" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 87" \hspace #1.97 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "F major" \hspace #2.27 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.35 \fontsize #0.9 "87" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 88" \hspace #2.97 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B-flat major" \hspace #2.64 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.12 \fontsize #0.9 "88" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 89" \hspace #1.81 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "89" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 90" \hspace #3.00 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.15 \fontsize #0.9 "90" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 91" \hspace #2.21 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.60 \fontsize #0.9 "91" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 92" \hspace #1.90 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.29 \fontsize #0.9 "92" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 93" \hspace #1.92 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "A-flat major" \hspace #2.60 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #2.30 \fontsize #0.9 "93" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 94" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "E major" \hspace #2.14 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "94" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 95" \hspace #1.98 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "A major" \hspace #2.09 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.36 \fontsize #0.9 "95" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 96" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D major" \hspace #1.91 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "96" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 97" \hspace #2.04 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "G major" \hspace #1.96 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.42 \fontsize #0.9 "97" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 98" \hspace #1.81 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "C major" \hspace #2.16 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.20 \fontsize #0.9 "98" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 99" \hspace #1.89 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "B major" \hspace #2.13 \fontsize #0.9 ". . . . . . . . . . . . . . . . ." \hspace #2.27 \fontsize #0.9 "99" }
  \concat { \hspace #18.50 \fontsize #0.9 "No. 100" \hspace #1.85 \fontsize #0.9 ". . . . . . . . . . . . . . . . . . . . . . ." \hspace #2.00 \fontsize #0.9 "D-flat major" \hspace #2.41 \fontsize #0.9 ". . . . . . . . . . . . ." \hspace #1.00 \fontsize #0.9 "100" }
}
}

%}
