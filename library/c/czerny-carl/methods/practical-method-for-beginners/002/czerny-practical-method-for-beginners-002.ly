\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 2, page 3 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.23)

\paper {
  oddFooterMarkup = \markup \raise #9.58 \with-dimensions #'(0 . 0) #'(-9.58 . 0) \override #'(baseline-skip . 0.93) \column { \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" } \fill-line { \line { \hspace #48.7 \bold \fontsize #-2.8 "Printed in the U. S. A." } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 3
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.59\mm
  paper-height = 293.09\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 8.56\mm
  right-margin = 20.23\mm
  indent = 10.59\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "2." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.03) (alignment-distances . (9.18))) \euterpes-bars "18.63 31.15 43.50 55.54 67.52 80.60 93.50 106.25" \euterpes-places "9.9 14.1 | 21.8 26.2 | 34.4 38.8 | 46.8 51.2 | 58.9 63.2 | 70.9 75.6 | 83.9 88.4 | 96.8 101.4" g'2-\tweak extra-offset #'(-0.5 . -0.2) -1 c''^4 |
        b'-3 a'-2 |
        g'-\tweak extra-offset #'(-0.5 . 0.0) -1 g'-2 |
        g'1-1 |
        b'-3 |
        b'-2 |
        c''2-3 g'^1 |
        g'1-\tweak extra-offset #'(0 . -0.4) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.42) (alignment-distances . (8.94))) \euterpes-bars "17.75 31.15 44.81 58.61 72.20 86.02 99.76 111.01" \euterpes-places "7.8 12.9 | 21.1 26.3 | 34.6 39.8 | 48.4 53.5 | 62.1 67.1 | 75.9 80.9 | 89.3 94.4 | 104.9" g'2-\tweak extra-offset #'(-0.4 . 0.0) -1 c''^4 |
        b'-3 a'-2 |
        g'-\tweak extra-offset #'(-0.5 . 0.0) -1 g'-2 |
        g'1^1 |
        b'2-4 b'-3 |
        b'-2 b'-1 |
        c''-\tweak extra-offset #'(0.1 . 0.0) -3 c''-2 |
        c''1^\tweak extra-offset #'(-0.4 . 0.0) -1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.52) (alignment-distances . (8.75))) \euterpes-bars "19.23 32.66 45.93 59.36 72.85 86.01 99.22 112.43" \euterpes-places "9.3 14.3 | 22.9 28 | 36.1 41.1 | 49.5 54.5 | 63.1 67.9 | 76.3 81.2 | 89.3 94.3 | 102.7 107.6" b'2-\tweak extra-offset #'(0 . -0.1) -2 c''-\tweak extra-offset #'(0 . -0.1) -3 |
        d''-\tweak extra-offset #'(0 . 0.1) -4 b'-\tweak extra-offset #'(0 . 0.1) -2 |
        c''-\tweak extra-offset #'(0 . 0) -3 g'-\tweak extra-offset #'(-0.4 . -0.1) -1 |
        g'1^\tweak extra-offset #'(0.7 . -0.2) -1^\tweak extra-offset #'(-0.4 . -1.7) -2 |
        b'2-\tweak extra-offset #'(0 . 0.1) -2 c''-\tweak extra-offset #'(0 . 0.0) -3 |
        d''-\tweak extra-offset #'(0 . 0.1) -4 b'-\tweak extra-offset #'(0 . 0.0) -2 |
        c''-\tweak extra-offset #'(0 . -0.1) -3 g'-\tweak extra-offset #'(-0.4 . -0.2) -1 |
        g'1-\tweak extra-offset #'(0 . -0.3) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.11) (alignment-distances . (9.02))) \euterpes-bars "18.12 32.34 46.60 60.15 73.84 87.07 100.54 111.02" \euterpes-places "7.7 13.1 | 21.8 27.3 | 35.9 41.4 | 50 55.3 | 63.6 68.8 | 77 82.2 | 90.3 95.5 | 105.3" g'2-\tweak extra-offset #'(-0.5 . -0.3) -1 c''^\tweak extra-offset #'(-0.4 . -0.1) -4 |
        b'-\tweak extra-offset #'(0 . -0.1) -3 a'-\tweak extra-offset #'(-0.4 . -0.1) -2 |
        g'^\tweak extra-offset #'(-0.4 . -0.2) -1 g'-\tweak extra-offset #'(0 . -0.1) -2 |
        g'1^\tweak extra-offset #'(0 . -0.3) -1 |
        b'-\tweak extra-offset #'(0 . -0.3) -3 |
        b'^\tweak extra-offset #'(0.1 . -0.2) -2 |
        c''2-\tweak extra-offset #'(0 . -0.2) -3 c''-\tweak extra-offset #'(0 . -0.2) -2 |
        c''1-\tweak extra-offset #'(0 . -0.3) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { e2-\tweak extra-offset #'(0 . -0.6) -3 c-\tweak extra-offset #'(0 . -0.5) -5 |
        f-\tweak extra-offset #'(0 . -0.5) -2 c-\tweak extra-offset #'(0 . -0.4) -5 |
        e-\tweak extra-offset #'(0 . -0.5) -3 c-\tweak extra-offset #'(0 . -0.5) -5 |
        e-\tweak extra-offset #'(0 . -0.4) -3 c-\tweak extra-offset #'(0 . -0.4) -5 |
        d-\tweak extra-offset #'(0 . -0.4) -4 g-\tweak extra-offset #'(-0.4 . -0.4) -1 |
        f-\tweak extra-offset #'(0 . -0.4) -2 d^\tweak extra-offset #'(0 . -0.5) -4 |
        e-\tweak extra-offset #'(0 . -0.5) -3 g-\tweak extra-offset #'(0 . -0.5) -1 |
        e-\tweak extra-offset #'(0 . -0.5) -3 g-\tweak extra-offset #'(-0.4 . -0.6) -1 |
        e-\tweak extra-offset #'(0 . -0.5) -3 c-\tweak extra-offset #'(-0.4 . -0.5) -5 |
        f-\tweak extra-offset #'(0 . -0.4) -2 c-\tweak extra-offset #'(-0.4 . -0.4) -5 |
        e-\tweak extra-offset #'(-0.4 . -0.4) -3 c-\tweak extra-offset #'(-0.4 . -0.5) -5 |
        e-\tweak extra-offset #'(0 . -0.4) -3 c-\tweak extra-offset #'(0 . -0.4) -5 |
        d^\tweak extra-offset #'(0 . -0.4) -4 g^\tweak extra-offset #'(0 . -0.5) -1 |
        f-\tweak extra-offset #'(0 . -0.5) -2 d-\tweak extra-offset #'(0 . -0.5) -4 |
        c^\tweak extra-offset #'(0.1 . -0.5) -5 e-\tweak extra-offset #'(0 . -0.4) -3 |
        c1^\tweak extra-offset #'(0 . -0.5) -5 |
        } \repeat volta 2 { g^\tweak extra-offset #'(-0.4 . -0.6) -1 |
        g-\tweak extra-offset #'(0 . -0.4) -2 |
        c2-\tweak extra-offset #'(-0.4 . -0.4) -5 g-\tweak extra-offset #'(-0.4 . -0.4) -1 |
        e-\tweak extra-offset #'(0 . -0.3) -3 c-\tweak extra-offset #'(0 . -0.3) -5 |
        g1-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        g2-\tweak extra-offset #'(0 . -0.5) -2 g-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        c-\tweak extra-offset #'(0 . -0.4) -5 e-\tweak extra-offset #'(-0.4 . -0.5) -3 |
        g^\tweak extra-offset #'(-0.4 . -0.5) -1 f-\tweak extra-offset #'(0 . -0.6) -2 |
        e-\tweak extra-offset #'(-0.4 . -0.4) -3 c-\tweak extra-offset #'(-0.4 . -0.4) -5 |
        f-\tweak extra-offset #'(0 . -0.4) -2 c-\tweak extra-offset #'(-0.4 . -0.4) -5 |
        e-\tweak extra-offset #'(0 . -0.5) -3 c-\tweak extra-offset #'(0 . -0.4) -5 |
        e^\tweak extra-offset #'(-0.4 . -0.4) -3 c-\tweak extra-offset #'(-0.4 . -0.4) -5 |
        d-\tweak extra-offset #'(0 . -0.5) -4 g-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        f-\tweak extra-offset #'(0 . -0.5) -2 d-\tweak extra-offset #'(0 . -0.6) -4 |
        c-\tweak extra-offset #'(0 . -0.6) -5 e-\tweak extra-offset #'(0 . -0.6) -3 |
        c1^\tweak extra-offset #'(0 . -0.6) -5 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
