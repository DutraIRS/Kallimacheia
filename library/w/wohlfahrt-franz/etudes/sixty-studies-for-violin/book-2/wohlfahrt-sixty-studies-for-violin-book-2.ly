\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Franz Wohlfahrt, Sixty Studies for the Violin, Op. 45: the front pages of Book II. The studies are in the
% folders 31 to 60; site/books.py puts the book together. Every line of words stands where the scan has it.
#(set-global-staff-size 20)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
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
% the cover
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "1.54"
\markup \line { \hspace #-3.12 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #115.61 } \vspace #75.60 \line { \null } } }
\noPageBreak
\euterpes-space "-140.91"
\markup \line { \hspace #15.66 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #76.58 } \vspace #7.12 \line { \null } } }
\noPageBreak
\euterpes-space "-11.89"
\markup \line { \hspace #19.84 \fontsize #9.21 "SCHIRMER’S LIBRARY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.75"
\markup \line { \hspace #24.74 \fontsize #7.76 "OF MUSICAL CLASSICS" \raise #0 "" }
\noPageBreak
\euterpes-space "8.10"
\markup \line { \hspace #51.22 \fontsize #1.3 "Vol. 839" \raise #0 "" }
\noPageBreak
\euterpes-space "18.81"
\markup \line { \hspace #15.95 \override #'(line-width . 80.24) \justify-line { \fontsize #14.29 "W" \fontsize #14.29 "O" \fontsize #14.29 "H" \fontsize #14.29 "L" \fontsize #14.29 "F" \fontsize #14.29 "A" \fontsize #14.29 "H" \fontsize #14.29 "R" \fontsize #14.29 "T" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.49"
\markup \line { \hspace #50.63 \fontsize #4.15 "Op. 45" \raise #0 "" }
\noPageBreak
\euterpes-space "11.48"
\markup \line { \hspace #24.25 \override #'(line-width . 23.17) \justify-line { \fontsize #12.11 "S" \fontsize #12.11 "i" \fontsize #12.11 "x" \fontsize #12.11 "t" \fontsize #12.11 "y" } \raise #0 "" }
\noPageBreak
\euterpes-space "-4.49"
\markup \line { \hspace #53.25 \override #'(line-width . 34.02) \justify-line { \fontsize #12.11 "S" \fontsize #12.11 "t" \fontsize #12.11 "u" \fontsize #12.11 "d" \fontsize #12.11 "i" \fontsize #12.11 "e" \fontsize #12.11 "s" } \raise #0 "" }
\noPageBreak
\euterpes-space "5.75"
\markup \line { \hspace #39.20 \fontsize #7.76 "For the Violin" \raise #0 "" }
\noPageBreak
\euterpes-space "7.13"
\markup \line { \hspace #44.02 \fontsize #0.83 "BOOK II (Nos. 31-60)" \raise #0 "" }
}

% the title page
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "7.01"
\markup \line { \hspace #15.05 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #76.46 } \vspace #6.93 \line { \null } } }
\noPageBreak
\euterpes-space "-11.52"
\markup \line { \hspace #18.97 \fontsize #9.18 "SCHIRMER’S LIBRARY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.64"
\markup \line { \hspace #23.58 \fontsize #7.76 "OF MUSICAL CLASSICS" \raise #0 "" }
\noPageBreak
\euterpes-space "25.41"
\markup \line { \hspace #16.53 \fontsize #10.36 "F" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.08"
\markup \line { \hspace #22.23 \override #'(line-width . 17.44) \justify-line { \fontsize #8.52 "R" \fontsize #8.52 "A" \fontsize #8.52 "N" \fontsize #8.52 "Z" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.73"
\markup \line { \hspace #45.02 \fontsize #10.42 "W" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.10"
\markup \line { \hspace #52.96 \override #'(line-width . 34.76) \justify-line { \fontsize #8.52 "O" \fontsize #8.52 "H" \fontsize #8.52 "L" \fontsize #8.52 "F" \fontsize #8.52 "A" \fontsize #8.52 "H" \fontsize #8.52 "R" \fontsize #8.52 "T" } \raise #0 "" }
\noPageBreak
\euterpes-space "3.46"
\markup \line { \hspace #48.70 \fontsize #2.32 "Op. 45" \raise #0 "" }
\noPageBreak
\euterpes-space "9.70"
\markup \line { \hspace #29.22 \override #'(line-width . 17.68) \justify-line { \fontsize #8.52 "S" \fontsize #8.52 "i" \fontsize #8.52 "x" \fontsize #8.52 "t" \fontsize #8.52 "y" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.73"
\markup \line { \hspace #51.16 \override #'(line-width . 25.98) \justify-line { \fontsize #8.52 "S" \fontsize #8.52 "t" \fontsize #8.52 "u" \fontsize #8.52 "d" \fontsize #8.52 "i" \fontsize #8.52 "e" \fontsize #8.52 "s" } \raise #0 "" }
\noPageBreak
\euterpes-space "4.81"
\markup \line { \hspace #37.00 \fontsize #7.76 "For the Violin" \raise #0 "" }
\noPageBreak
\euterpes-space "8.70"
\markup \line { \hspace #48.75 \fontsize #0.43 "Edited by" \raise #0 "" }
\noPageBreak
\euterpes-space "1.92"
\markup \line { \hspace #45.87 \fontsize #0.51 "GASTON BLAY" \raise #0 "" }
\noPageBreak
\euterpes-space "12.15"
\markup \line { \hspace #46.38 \fontsize #-0.41 "IN TWO BOOKS" \raise #0 "" }
\noPageBreak
\euterpes-space "1.21"
\markup \line { \hspace #38.56 \bold \fontsize #-2.29 "Book I" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #45.92 \override #'(line-width . 9.15) \justify-line { \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #56.64 \bold \fontsize #-2.95 "Library Vol. 838" \raise #0 "" }
\noPageBreak
\euterpes-space "1.21"
\markup \line { \hspace #38.68 \bold \fontsize #-2.82 "Book II" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #45.92 \override #'(line-width . 9.15) \justify-line { \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." \bold \fontsize #-1.82 "." } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #56.66 \bold \fontsize #-2.92 "Library Vol. 839" \raise #0 "" }
\noPageBreak
\euterpes-space "14.51"
\markup \line { \hspace #26.48 \fontsize #6.82 "G." \raise #0 "" }
\noPageBreak
\euterpes-space "-3.47"
\markup \line { \hspace #35.01 \override #'(line-width . 31.71) \justify-line { \fontsize #6.45 "S" \fontsize #6.45 "C" \fontsize #6.45 "H" \fontsize #6.45 "I" \fontsize #6.45 "R" \fontsize #6.45 "M" \fontsize #6.45 "E" \fontsize #6.45 "R," } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.42"
\markup \line { \hspace #70.20 \override #'(line-width . 12.44) \justify-line { \fontsize #6.45 "I" \fontsize #6.45 "N" \fontsize #6.45 "C." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.36"
\markup \line { \hspace #47.98 \fontsize #2.67 "New York" \raise #0 "" }
\noPageBreak
\euterpes-space "1.13"
\markup \line { \hspace #40.73 \fontsize #-2.17 "Copyright, 1905, by G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "0.24"
\markup \line { \hspace #47.35 \bold \fontsize #-4.54 "Printed in the U. S. A." \raise #0 "" }
}

% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "34.09"
\markup \line { \hspace #18.36 \fontsize #10.36 "F" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.08"
\markup \line { \hspace #24.06 \override #'(line-width . 17.44) \justify-line { \fontsize #8.52 "R" \fontsize #8.52 "A" \fontsize #8.52 "N" \fontsize #8.52 "Z" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.73"
\markup \line { \hspace #46.84 \fontsize #10.42 "W" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.10"
\markup \line { \hspace #54.79 \override #'(line-width . 34.76) \justify-line { \fontsize #8.52 "O" \fontsize #8.52 "H" \fontsize #8.52 "L" \fontsize #8.52 "F" \fontsize #8.52 "A" \fontsize #8.52 "H" \fontsize #8.52 "R" \fontsize #8.52 "T" } \raise #0 "" }
\noPageBreak
\euterpes-space "3.83"
\markup \line { \hspace #49.75 \fontsize #3.76 "Op. 45" \raise #0 "" }
\noPageBreak
\euterpes-space "11.28"
\markup \line { \hspace #30.70 \override #'(line-width . 17.68) \justify-line { \fontsize #9.03 "S" \fontsize #9.03 "i" \fontsize #9.03 "x" \fontsize #9.03 "t" \fontsize #9.03 "y" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.82"
\markup \line { \hspace #52.64 \override #'(line-width . 26.10) \justify-line { \fontsize #9.03 "S" \fontsize #9.03 "t" \fontsize #9.03 "u" \fontsize #9.03 "d" \fontsize #9.03 "i" \fontsize #9.03 "e" \fontsize #9.03 "s" } \raise #0 "" }
\noPageBreak
\euterpes-space "4.72"
\markup \line { \hspace #38.29 \fontsize #7.76 "For the Violin" \raise #0 "" }
\noPageBreak
\euterpes-space "26.88"
\markup \line { \hspace #46.72 \bold \fontsize #5.63 "Book II" \raise #0 "" }
\noPageBreak
\euterpes-space "1.81"
\markup \line { \hspace #42.95 \fontsize #3.6 "Studies 31 to 60" \raise #0 "" }
}

% ===== page II (contents) =====
\bookpart {
\markup \vspace #8
\noPageBreak
\markup \line { \override #'(line-width . 110.57) \justify-line { "" \fontsize #7 "Contents" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #2
\noPageBreak
\markup \override #'(baseline-skip . 3.9) \line {
  \hspace #9.92
  \right-column {
    \italic \fontsize #0 "No."
    \fontsize #2 "31"
    \fontsize #2 "32"
    \fontsize #2 "33"
    \fontsize #2 "34"
    \fontsize #2 "35"
    \fontsize #2 "36"
    \fontsize #2 "37"
    \fontsize #2 "38"
    \fontsize #2 "39"
    \fontsize #2 "40"
    \fontsize #2 "41"
    \fontsize #2 "42"
    \fontsize #2 "43"
    \fontsize #2 "44"
    \fontsize #2 "45"
    \fontsize #2 "46"
    \fontsize #2 "47"
    \fontsize #2 "48"
    \fontsize #2 "49"
    \fontsize #2 "50"
    \fontsize #2 "51"
    \fontsize #2 "52"
    \fontsize #2 "53"
    \fontsize #2 "54"
    \fontsize #2 "55"
    \fontsize #2 "56"
    \fontsize #2 "57"
    \fontsize #2 "58"
    \fontsize #2 "59"
    \fontsize #2 "60"
  }
  \hspace #1.26
  \column {
    \italic \fontsize #0 "Tempo"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro moderato"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro scherzando"
    \fontsize #2 "Allegro moderato"
    \fontsize #2 "Andante"
    \fontsize #2 "Moderato"
    \fontsize #2 "Tempo di marcia"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro"
    \fontsize #2 "Andante cantabile"
    \fontsize #2 "Allegretto"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Andante"
    \fontsize #2 "Andante"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Andante"
    \fontsize #2 "Moderato assai"
    \fontsize #2 "Andante"
    \fontsize #2 "Moderato assai"
    \fontsize #2 "Allegro con fuoco"
  }
  \hspace #-24.82
  \column {
    \null
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #25.31 \fontsize #2 ". . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #12.71 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #23.91 \fontsize #2 ". . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #12.71 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #12.71 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #12.71 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #19.71 \fontsize #2 ". . . . . . . . . . . . . . . . ." }
    \line { \hspace #12.71 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #19.71 \fontsize #2 ". . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
  }
  \hspace #-0.18
  \column {
    \italic \fontsize #0 "Key"
    \fontsize #2 "C major"
    \fontsize #2 "C major"
    \fontsize #2 "G major"
    \fontsize #2 "D major"
    \fontsize #2 "C major"
    \fontsize #2 "D major"
    \fontsize #2 "B flat major"
    \fontsize #2 "B flat major"
    \fontsize #2 "C major"
    \fontsize #2 "G major"
    \fontsize #2 "D major"
    \fontsize #2 "C major"
    \fontsize #2 "E flat major"
    \fontsize #2 "C major"
    \fontsize #2 "C major"
    \fontsize #2 "A major"
    \fontsize #2 "A minor"
    \fontsize #2 "C major"
    \fontsize #2 "C minor"
    \fontsize #2 "G major"
    \fontsize #2 "F major"
    \fontsize #2 "C major"
    \fontsize #2 "B flat major"
    \fontsize #2 "D major"
    \fontsize #2 "C major"
    \fontsize #2 "B flat major"
    \fontsize #2 "F major"
    \fontsize #2 "G major"
    \fontsize #2 "G major"
    \fontsize #2 "G major"
  }
  \hspace #-15.84
  \column {
    \null
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #15.80 \fontsize #2 ". . . . . . . ." }
    \line { \hspace #15.80 \fontsize #2 ". . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #15.80 \fontsize #2 ". . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #15.80 \fontsize #2 ". . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #15.80 \fontsize #2 ". . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
  }
  \hspace #-0.96
  \right-column {
    \italic \fontsize #0 "Page"
    \fontsize #2 "1"
    \fontsize #2 "2"
    \fontsize #2 "3"
    \fontsize #2 "4"
    \fontsize #2 "5"
    \fontsize #2 "6"
    \fontsize #2 "7"
    \fontsize #2 "8"
    \fontsize #2 "9"
    \fontsize #2 "10"
    \fontsize #2 "11"
    \fontsize #2 "12"
    \fontsize #2 "13"
    \fontsize #2 "15"
    \fontsize #2 "17"
    \fontsize #2 "18"
    \fontsize #2 "19"
    \fontsize #2 "20"
    \fontsize #2 "21"
    \fontsize #2 "23"
    \fontsize #2 "24"
    \fontsize #2 "25"
    \fontsize #2 "26"
    \fontsize #2 "27"
    \fontsize #2 "28"
    \fontsize #2 "29"
    \fontsize #2 "30"
    \fontsize #2 "31"
    \fontsize #2 "32"
    \fontsize #2 "33"
  }
}
}

%}
