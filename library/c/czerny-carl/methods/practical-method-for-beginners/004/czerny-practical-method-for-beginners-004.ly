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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 4, page 4 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.35)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 4
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.46\mm
  paper-height = 292.93\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 16.93\mm
  right-margin = 11.34\mm
  indent = 9.48\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "4." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.86) (alignment-distances . (9.50))) \euterpes-bars "19.13 32.11 44.97 57.53 70.43 83.13 95.26 104.87" \euterpes-places "9.6 14.5 | 22.4 27.2 | 35.6 40.3 | 48.1 53 | 61.1 65.9 | 73.7 78.3 | 85.9 90.7 | 99.6" c''2^\tweak extra-offset #'(-0.7 . -0.2) -1 d''-\tweak extra-offset #'(0 . 0.1) -2 |
        e''1-3 |
        c''2-\tweak extra-offset #'(-0.5 . 0.0) -1 d''-2 |
        e''1-3 |
        f''2^\tweak extra-offset #'(-0.6 . 0.0) -4 f''-\tweak extra-offset #'(-0.4 . 0.0) -3 |
        g''^\tweak extra-offset #'(-0.4 . 0.0) -4 f''-3 |
        e''1-2 |
        c''^1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.03) (alignment-distances . (9.16))) \euterpes-bars "19.23 32.36 45.94 59.62 72.68 86.38 100.08 110.62" \euterpes-places "9.5 14.5 | 22.9 27.9 | 36 41 | 49.3 54.7 | 62.9 67.8 | 76.2 81 | 89.8 94.6 | 105" d''2-\tweak extra-offset #'(0 . -0.4) -2 d''^\tweak extra-offset #'(-0.5 . -0.5) -1 |
        e''-\tweak extra-offset #'(-0.5 . -0.3) -2 f''-\tweak extra-offset #'(-0.4 . -0.3) -3 |
        g''^\tweak extra-offset #'(-0.4 . -0.3) -4 e''-\tweak extra-offset #'(-0.4 . 0.0) -2 |
        c''1-\tweak extra-offset #'(-0.4 . -0.3) -1 |
        d''2-2 d''-1 |
        f''^4 d''-2 |
        c''^\tweak extra-offset #'(-0.5 . 0.0) -1 e''-3 |
        c''1-\tweak extra-offset #'(-0.4 . 0.0) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { e2-\tweak extra-offset #'(0 . -0.8) -3 g-\tweak extra-offset #'(-0.5 . -0.8) -1 |
        c-\tweak extra-offset #'(0 . -0.4) -5 g-\tweak extra-offset #'(-0.5 . -0.7) -1 |
        e-\tweak extra-offset #'(0 . -0.4) -3 g^\tweak extra-offset #'(-0.5 . -0.5) -1 |
        c-\tweak extra-offset #'(0 . -0.4) -5 g-\tweak extra-offset #'(-0.5 . -0.4) -1 |
        d-\tweak extra-offset #'(-0.4 . -0.4) -4 g-\tweak extra-offset #'(-0.5 . -0.4) -1 |
        d-\tweak extra-offset #'(0 . -0.4) -4 g-\tweak extra-offset #'(0 . -0.4) -1 |
        c-\tweak extra-offset #'(0 . -0.4) -5 g-\tweak extra-offset #'(-0.5 . -0.4) -1 |
        e1-3 |
        } \repeat volta 2 { g2-\tweak extra-offset #'(-0.4 . -0.9) -1 f-\tweak extra-offset #'(0 . -0.7) -2 |
        e-\tweak extra-offset #'(-0.5 . -0.9) -3 d-\tweak extra-offset #'(0 . -0.5) -4 |
        c-\tweak extra-offset #'(-0.4 . -0.7) -5 g-\tweak extra-offset #'(-0.5 . -0.6) -1 |
        e-\tweak extra-offset #'(0 . -0.4) -3 c-\tweak extra-offset #'(-0.4 . -0.4) -5 |
        g1-\tweak extra-offset #'(-0.4 . -0.4) -1 |
        g-\tweak extra-offset #'(0 . -0.4) -2 |
        c-\tweak extra-offset #'(0 . -0.4) -5 |
        c-\tweak extra-offset #'(0 . -0.4) -4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
