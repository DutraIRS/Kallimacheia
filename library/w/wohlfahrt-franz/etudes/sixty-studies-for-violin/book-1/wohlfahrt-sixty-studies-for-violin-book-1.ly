\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Franz Wohlfahrt, Sixty Studies for the Violin, Op. 45: the front pages of Book I. The studies are in the
% folders 01 to 30; site/books.py puts the book together. Every line of words stands where the scan has it.
#(set-global-staff-size 20)

\paper {
  paper-width = 215.9\mm
  paper-height = 279.4\mm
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
\euterpes-space "7.34"
\markup \line { \hspace #17.67 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #76.42 } \vspace #6.81 \line { \null } } }
\noPageBreak
\euterpes-space "-11.35"
\markup \line { \hspace #21.52 \fontsize #9.25 "SCHIRMER’S LIBRARY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.54"
\markup \line { \hspace #26.01 \fontsize #7.83 "OF MUSICAL CLASSICS" \raise #0 "" }
\noPageBreak
\euterpes-space "25.13"
\markup \line { \hspace #19.04 \fontsize #10.42 "F" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.10"
\markup \line { \hspace #24.78 \override #'(line-width . 17.57) \justify-line { \fontsize #8.58 "R" \fontsize #8.58 "A" \fontsize #8.58 "N" \fontsize #8.58 "Z" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.74"
\markup \line { \hspace #47.73 \fontsize #10.49 "W" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.11"
\markup \line { \hspace #55.75 \override #'(line-width . 35.01) \justify-line { \fontsize #8.58 "O" \fontsize #8.58 "H" \fontsize #8.58 "L" \fontsize #8.58 "F" \fontsize #8.58 "A" \fontsize #8.58 "H" \fontsize #8.58 "R" \fontsize #8.58 "T" } \raise #0 "" }
\noPageBreak
\euterpes-space "3.14"
\markup \line { \hspace #51.42 \fontsize #2.38 "Op. 45" \raise #0 "" }
\noPageBreak
\euterpes-space "9.43"
\markup \line { \hspace #31.82 \override #'(line-width . 17.81) \justify-line { \fontsize #8.58 "S" \fontsize #8.58 "i" \fontsize #8.58 "x" \fontsize #8.58 "t" \fontsize #8.58 "y" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.74"
\markup \line { \hspace #53.92 \override #'(line-width . 26.17) \justify-line { \fontsize #8.58 "S" \fontsize #8.58 "t" \fontsize #8.58 "u" \fontsize #8.58 "d" \fontsize #8.58 "i" \fontsize #8.58 "e" \fontsize #8.58 "s" } \raise #0 "" }
\noPageBreak
\euterpes-space "4.61"
\markup \line { \hspace #39.70 \fontsize #7.83 "For the Violin" \raise #0 "" }
\noPageBreak
\euterpes-space "8.42"
\markup \line { \hspace #51.41 \fontsize #0.5 "Edited by" \raise #0 "" }
\noPageBreak
\euterpes-space "1.83"
\markup \line { \hspace #48.65 \fontsize #0.58 "GASTON BLAY" \raise #0 "" }
\noPageBreak
\euterpes-space "11.89"
\markup \line { \hspace #49.16 \fontsize #-0.35 "IN TWO BOOKS" \raise #0 "" }
\noPageBreak
\euterpes-space "1.12"
\markup \line { \hspace #41.25 \bold \fontsize #-2.22 "Book I" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #48.64 \override #'(line-width . 9.21) \justify-line { \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #59.49 \bold \fontsize #-2.88 "Library Vol. 838" \raise #0 "" }
\noPageBreak
\euterpes-space "1.13"
\markup \line { \hspace #41.24 \bold \fontsize #-2.75 "Book II" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #48.64 \override #'(line-width . 9.21) \justify-line { \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." \bold \fontsize #-1.75 "." } \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #59.52 \bold \fontsize #-2.86 "Library Vol. 839" \raise #0 "" }
\noPageBreak
\euterpes-space "14.14"
\markup \line { \hspace #29.07 \fontsize #6.88 "G." \raise #0 "" }
\noPageBreak
\euterpes-space "-3.48"
\markup \line { \hspace #37.67 \override #'(line-width . 31.94) \justify-line { \fontsize #6.52 "S" \fontsize #6.52 "C" \fontsize #6.52 "H" \fontsize #6.52 "I" \fontsize #6.52 "R" \fontsize #6.52 "M" \fontsize #6.52 "E" \fontsize #6.52 "R," } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.43"
\markup \line { \hspace #73.12 \override #'(line-width . 12.53) \justify-line { \fontsize #6.52 "I" \fontsize #6.52 "N" \fontsize #6.52 "C." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.38"
\markup \line { \hspace #50.77 \fontsize #2.74 "New York" \raise #0 "" }
\noPageBreak
\euterpes-space "1.29"
\markup \line { \hspace #43.52 \fontsize #-2.11 "Copyright, 1905, by G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "0.01"
\markup \line { \hspace #50.14 \bold \fontsize #-4.47 "Printed in the U. S. A." \raise #0 "" }
}

% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "34.39"
\markup \line { \hspace #18.54 \fontsize #10.42 "F" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.10"
\markup \line { \hspace #24.29 \override #'(line-width . 17.57) \justify-line { \fontsize #8.58 "R" \fontsize #8.58 "A" \fontsize #8.58 "N" \fontsize #8.58 "Z" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.74"
\markup \line { \hspace #47.24 \fontsize #10.49 "W" \raise #0 "" }
\noPageBreak
\euterpes-space "-4.11"
\markup \line { \hspace #55.26 \override #'(line-width . 35.01) \justify-line { \fontsize #8.58 "O" \fontsize #8.58 "H" \fontsize #8.58 "L" \fontsize #8.58 "F" \fontsize #8.58 "A" \fontsize #8.58 "H" \fontsize #8.58 "R" \fontsize #8.58 "T" } \raise #0 "" }
\noPageBreak
\euterpes-space "3.88"
\markup \line { \hspace #50.20 \fontsize #3.82 "Op. 45" \raise #0 "" }
\noPageBreak
\euterpes-space "11.38"
\markup \line { \hspace #30.96 \override #'(line-width . 17.81) \justify-line { \fontsize #9.09 "S" \fontsize #9.09 "i" \fontsize #9.09 "x" \fontsize #9.09 "t" \fontsize #9.09 "y" } \raise #0 "" }
\noPageBreak
\euterpes-space "-3.83"
\markup \line { \hspace #53.08 \override #'(line-width . 26.29) \justify-line { \fontsize #9.09 "S" \fontsize #9.09 "t" \fontsize #9.09 "u" \fontsize #9.09 "d" \fontsize #9.09 "i" \fontsize #9.09 "e" \fontsize #9.09 "s" } \raise #0 "" }
\noPageBreak
\euterpes-space "4.77"
\markup \line { \hspace #38.66 \fontsize #7.83 "For the Violin" \raise #0 "" }
\noPageBreak
\euterpes-space "27.10"
\markup \line { \hspace #47.11 \bold \fontsize #6.77 "Book I" \raise #0 "" }
\noPageBreak
\euterpes-space "1.70"
\markup \line { \hspace #44.23 \fontsize #3.82 "Studies 1 to 30" \raise #0 "" }
}

% ===== page II (contents) =====
\bookpart {
\markup \vspace #8
\noPageBreak
\markup \line { \override #'(line-width . 111.48) \justify-line { "" \fontsize #7 "Contents" "" } \raise #0 "" }
\noPageBreak
\markup \vspace #2
\noPageBreak
\markup \override #'(baseline-skip . 3.9) \line {
  \hspace #9.89
  \right-column {
    \italic \fontsize #0 "No."
    \null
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
    \fontsize #2 "14"
    \fontsize #2 "15"
    \fontsize #2 "16"
    \fontsize #2 "17"
    \fontsize #2 "18"
    \fontsize #2 "19"
    \fontsize #2 "20"
    \fontsize #2 "21"
    \fontsize #2 "22"
    \fontsize #2 "23"
    \fontsize #2 "24"
    \fontsize #2 "25"
    \fontsize #2 "26"
    \fontsize #2 "27"
    \fontsize #2 "28"
    \fontsize #2 "29"
    \fontsize #2 "30"
  }
  \hspace #1.29
  \column {
    \italic \fontsize #0 "Tempo"
    \fontsize #2 "Preface"
    \fontsize #2 "Allegro moderato"
    \fontsize #2 "Allegro moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegretto"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro moderato"
    \fontsize #2 "Largo"
    \fontsize #2 "Allegretto"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro non tanto"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato assai"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Moderato"
    \fontsize #2 "Moderato assai"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegro"
    \fontsize #2 "Allegretto"
    \fontsize #2 "Moderato"
    \fontsize #2 "Allegro"
  }
  \hspace #-23.10
  \column {
    \null
    \line { \hspace #10.52 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #8.51 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #22.51 \fontsize #2 ". . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #19.71 \fontsize #2 ". . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #19.71 \fontsize #2 ". . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #14.11 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . ." }
    \line { \hspace #11.31 \fontsize #2 ". . . . . . . . . . . . . . . . . . . . . . ." }
  }
  \hspace #-32.05
  \column {
    \italic \fontsize #0 "Key"
    \null
    \fontsize #2 "C major"
    \fontsize #2 "C major"
    \fontsize #2 "G major"
    \fontsize #2 "G major"
    \fontsize #2 "F major"
    \fontsize #2 "F major"
    \fontsize #2 "G minor"
    \fontsize #2 "A minor"
    \fontsize #2 "D major"
    \fontsize #2 "A major"
    \fontsize #2 "E flat major"
    \fontsize #2 "E flat major"
    \fontsize #2 "G major"
    \fontsize #2 "D major"
    \fontsize #2 "C major"
    \fontsize #2 "C major"
    \fontsize #2 "D major"
    \fontsize #2 "G major"
    \fontsize #2 "C minor"
    \fontsize #2 "G minor"
    \fontsize #2 "G major"
    \fontsize #2 "C major"
    \fontsize #2 "F major"
    \fontsize #2 "C major"
    \fontsize #2 "D major"
    \fontsize #2 "G major"
    \fontsize #2 "G major"
    \fontsize #2 "G major"
    \fontsize #2 "A major"
    \fontsize #2 "G major"
  }
  \hspace #-15.84
  \column {
    \null
    \null
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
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
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
    \line { \hspace #11.60 \fontsize #2 ". . . . . . . . . . ." }
  }
  \hspace #-0.96
  \right-column {
    \italic \fontsize #0 "Page"
    \fontsize #2 "III"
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
    \fontsize #2 "14"
    \fontsize #2 "15"
    \fontsize #2 "16"
    \fontsize #2 "17"
    \fontsize #2 "18"
    \fontsize #2 "19"
    \fontsize #2 "20"
    \fontsize #2 "21"
    \fontsize #2 "22"
    \fontsize #2 "23"
    \fontsize #2 "24"
    \fontsize #2 "25"
    \fontsize #2 "26"
    \fontsize #2 "27"
    \fontsize #2 "29"
    \fontsize #2 "30"
    \fontsize #2 "31"
  }
}
}

%}
%{ optimized only:
% ===== page III =====
%}
% the preface
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "38.57"
\markup \line { \hspace #42.71 \fontsize #7.29 "PREFACE" \raise #0 "" }
\noPageBreak
\euterpes-space "0.52"
\markup \line { \hspace #49.12 \draw-line #'(10.32 . 0) \raise #0 "" }
\noPageBreak
\euterpes-space "2.90"
\markup \line { \hspace #21.27 \override #'(line-width . 72.36) \justify-line { \fontsize #1.31 "The" \fontsize #1.31 "study" \fontsize #1.31 "of" \fontsize #1.31 "the" \fontsize #1.31 "violin" \fontsize #1.31 "presents" \fontsize #1.31 "certain" \fontsize #1.31 "difficulties" \fontsize #1.31 "for" \fontsize #1.31 "beginners" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.15 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "which" \fontsize #1.31 "are" \fontsize #1.31 "frequently" \fontsize #1.31 "the" \fontsize #1.31 "cause" \fontsize #1.31 "of" \fontsize #1.31 "a" \fontsize #1.31 "sudden" \fontsize #1.31 "abatement" \fontsize #1.31 "in" \fontsize #1.31 "the" \fontsize #1.31 "pupil’s" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.15 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "zeal" \fontsize #1.31 "and" \fontsize #1.31 "ambition," \fontsize #1.31 "even" \fontsize #1.31 "before" \fontsize #1.31 "he" \fontsize #1.31 "has" \fontsize #1.31 "mastered" \fontsize #1.31 "the" \fontsize #1.31 "first" \fontsize #1.31 "rudiments." } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #21.37 \override #'(line-width . 72.36) \justify-line { \fontsize #1.31 "The" \fontsize #1.31 "blame" \fontsize #1.31 "for" \fontsize #1.31 "this" \fontsize #1.31 "is" \fontsize #1.31 "commonly" \fontsize #1.31 "laid" \fontsize #1.31 "on" \fontsize #1.31 "the" \fontsize #1.31 "teacher," \fontsize #1.31 "who" \fontsize #1.31 "is" \fontsize #1.31 "called" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.13 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "incapable" \fontsize #1.31 "or" \fontsize #1.31 "negligent;" \fontsize #1.31 "losing" \fontsize #1.31 "sight" \fontsize #1.31 "of" \fontsize #1.31 "the" \fontsize #1.31 "fact" \fontsize #1.31 "that" \fontsize #1.31 "the" \fontsize #1.31 "pupil" \fontsize #1.31 "began" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.18 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "his" \fontsize #1.31 "studies" \fontsize #1.31 "without" \fontsize #1.31 "the" \fontsize #1.31 "slightest" \fontsize #1.31 "notion," \fontsize #1.31 "not" \fontsize #1.31 "merely" \fontsize #1.31 "of" \fontsize #1.31 "the" \fontsize #1.31 "difficulties" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.15 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "to" \fontsize #1.31 "be" \fontsize #1.31 "encountered," \fontsize #1.31 "but" \fontsize #1.31 "also" \fontsize #1.31 "of" \fontsize #1.31 "the" \fontsize #1.31 "regular" \fontsize #1.31 "and" \fontsize #1.31 "assiduous" \fontsize #1.31 "industry" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #15.81 \fontsize #1.31 "indispensable for surmounting them." \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #21.29 \override #'(line-width . 72.36) \justify-line { \fontsize #1.31 "It" \fontsize #1.31 "is" \fontsize #1.31 "important," \fontsize #1.31 "therefore," \fontsize #1.31 "to" \fontsize #1.31 "smooth" \fontsize #1.31 "these" \fontsize #1.31 "first" \fontsize #1.31 "asperities" \fontsize #1.31 "by" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.11 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "showing" \fontsize #1.31 "their" \fontsize #1.31 "utility" \fontsize #1.31 "and" \fontsize #1.31 "making" \fontsize #1.31 "them" \fontsize #1.31 "agreeable;" \fontsize #1.31 "to" \fontsize #1.31 "this" \fontsize #1.31 "end" \fontsize #1.31 "my" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.16 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "Violin" \fontsize #1.31 "Method" \fontsize #1.31 "was" \fontsize #1.31 "published" \fontsize #1.31 "and" \fontsize #1.31 "the" \fontsize #1.31 "present" \fontsize #1.31 "Exercises" \fontsize #1.31 "have" \fontsize #1.31 "been" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.15 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "written," \fontsize #1.31 "which" \fontsize #1.31 "latter" \fontsize #1.31 "may" \fontsize #1.31 "be" \fontsize #1.31 "considered" \fontsize #1.31 "as" \fontsize #1.31 "forming" \fontsize #1.31 "a" \fontsize #1.31 "supplement" \fontsize #1.31 "to" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #15.97 \fontsize #1.31 "the former." \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #21.30 \override #'(line-width . 72.36) \justify-line { \fontsize #1.31 "If" \fontsize #1.31 "practised" \fontsize #1.31 "carefully" \fontsize #1.31 "and" \fontsize #1.31 "intelligently," \fontsize #1.31 "they" \fontsize #1.31 "will" \fontsize #1.31 "serve" \fontsize #1.31 "as" \fontsize #1.31 "a" \fontsize #1.31 "solid" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.09 \override #'(line-width . 77.52) \justify-line { \fontsize #1.31 "foundation" \fontsize #1.31 "for" \fontsize #1.31 "the" \fontsize #1.31 "technique" \fontsize #1.31 "of" \fontsize #1.31 "any" \fontsize #1.31 "player" \fontsize #1.31 "ambitious" \fontsize #1.31 "to" \fontsize #1.31 "become" \fontsize #1.31 "an" } \raise #0 "" }
\noPageBreak
\euterpes-space "0.88"
\markup \line { \hspace #16.02 \fontsize #1.31 "artist." \raise #0 "" }
\noPageBreak
\euterpes-space "4.35"
\markup \line { \hspace #16.73 \bold \fontsize #-6 "17549" \raise #0 "" }
}
