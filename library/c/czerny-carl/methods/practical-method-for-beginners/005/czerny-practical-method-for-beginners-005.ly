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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 5, page 4 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.23)

\paper {
  oddFooterMarkup = \markup \raise #9.60 \with-dimensions #'(0 . 0) #'(-9.60 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 4
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.64\mm
  paper-height = 293.17\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 17.61\mm
  right-margin = 10.42\mm
  indent = 10.17\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "5." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.96) (alignment-distances . (9.45))) \euterpes-bars "20.15 32.13 44.08 56.06 69.19 81.17 93.56 105.38" \euterpes-places "9.3 12.5 14.9 17.4 | 22.2 24.6 27 29.6 | 34.1 36.5 38.9 41.5 | 46.1 48.5 51 53.4 | 58.1 61.6 64.3 66.5 | 71.1 73.6 76.1 78.6 | 83.4 85.7 88.5 90.8 | 96 98.3 101.1" g4-\tweak extra-offset #'(-0.6 . -1.0) -1 c'^\tweak extra-offset #'(0 . -0.9) -2 e'-\tweak extra-offset #'(0 . -0.6) -4 g'-\tweak extra-offset #'(0 . -0.6) -5 |
        f'-\tweak extra-offset #'(0 . -0.5) -4 d'-\tweak extra-offset #'(0 . -0.5) -2 f'^\tweak extra-offset #'(0 . -0.5) -4 d'-\tweak extra-offset #'(0 . -0.6) -2 |
        b-\tweak extra-offset #'(-0.4 . -0.8) -1 b-\tweak extra-offset #'(0 . -0.5) -2 d'-\tweak extra-offset #'(0 . -0.5) -3 f'-5 |
        e'^4 c'-\tweak extra-offset #'(0 . -0.5) -2 e'-4 c'-\tweak extra-offset #'(0 . -0.5) -2 |
        g^\tweak extra-offset #'(-0.5 . -0.5) -1 c'-\tweak extra-offset #'(0 . -0.4) -2 e'-\tweak extra-offset #'(-0.4 . -0.2) -4 g'-5 |
        f'-4 d'-\tweak extra-offset #'(0 . -0.5) -2 f'-4 d'-\tweak extra-offset #'(0 . -0.5) -2 |
        b-\tweak extra-offset #'(-0.4 . -0.5) -1 d'-\tweak extra-offset #'(0 . -0.5) -3 b^\tweak extra-offset #'(-0.5 . -0.3) -1 d'-\tweak extra-offset #'(0 . -0.5) -3 |
        c'-2 e'-4 c'2-\tweak extra-offset #'(0 . -0.5) -2 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.96) (alignment-distances . (8.85))) \euterpes-bars "19.67 32.49 45.05 58.18 71.79 85.26 99.17 111.66" \euterpes-places "8.8 11.5 14.3 16.9 | 21.6 24.3 27.2 29.7 | 34.4 37 39.8 42.4 | 47.3 50 52.6 55.2 | 60.5 63.2 66.2 68.9 | 73.9 76.7 79.7 82.5 | 87.5 90 93 95.8 | 101.8 104.3 107.5" c'4-\tweak extra-offset #'(0 . -0.9) -1 f'-\tweak extra-offset #'(0 . -0.5) -2 a'^\tweak extra-offset #'(0 . -0.6) -4 c''-5 |
        c''^\tweak extra-offset #'(0 . -0.4) -4 g'-\tweak extra-offset #'(0 . -0.5) -2 e'-\tweak extra-offset #'(-0.4 . -0.5) -1 c'-\tweak extra-offset #'(0 . -0.5) -2 |
        c'-\tweak extra-offset #'(-0.4 . -0.5) -1 f'-2 a'^4 c''-5 |
        c''^4 g'^\tweak extra-offset #'(-0.4 . -0.2) -1 e'-2 c'-\tweak extra-offset #'(0 . -0.5) -1 |
        g'-2 c''-5 b'^4 a'-3 |
        g'-2 e'-1 g'-3 e'-1 |
        f'-4 d'-\tweak extra-offset #'(0 . -0.5) -2 f'-4 d'-\tweak extra-offset #'(0 . -0.5) -2 |
        c'-\tweak extra-offset #'(-0.6 . 0.0) -1 e'-3 c'2-\tweak extra-offset #'(-0.4 . -0.1) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c2-\tweak extra-offset #'(0 . -0.7) -5 c-\tweak extra-offset #'(0 . -0.7) -4 |
        g-\tweak extra-offset #'(0 . -0.5) -1 g-\tweak extra-offset #'(0 . -0.4) -3 |
        g-2 g-\tweak extra-offset #'(0 . -0.4) -1 |
        c-5 c-\tweak extra-offset #'(0 . -0.6) -4 |
        c-\tweak extra-offset #'(0 . -0.4) -3 c-4 |
        g-1 g-3 |
        g-2 g-\tweak extra-offset #'(-0.4 . 0.0) -1 |
        c1-\tweak extra-offset #'(0 . -0.1) -5 |
        } \repeat volta 2 { f2-\tweak extra-offset #'(0 . -0.8) -2 f-\tweak extra-offset #'(-0.4 . -0.8) -1 |
        e-\tweak extra-offset #'(0 . -0.7) -2 c^\tweak extra-offset #'(0 . -0.6) -4 |
        f^\tweak extra-offset #'(-0.4 . -0.7) -1 f-\tweak extra-offset #'(0 . -0.4) -2 |
        e-\tweak extra-offset #'(0 . -0.4) -3 c-5 |
        e-\tweak extra-offset #'(0 . -0.4) -3 f-2 |
        e-3 c-5 |
        g-\tweak extra-offset #'(-0.5 . -0.1) -1 g-2 |
        c1-5 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
