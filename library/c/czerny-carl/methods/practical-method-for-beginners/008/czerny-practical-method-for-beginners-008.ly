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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 8, page 5 of the print, 1 system.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.18)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 5
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.54\mm
  paper-height = 293.03\mm
  indent = 0\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 22.27\mm
  right-margin = 16.17\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "8." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.22) (alignment-distances . (9.83))) \euterpes-bars "15.10 23.49 31.76 38.90 49.95 56.81 64.99 71.84 80.56 89.35 98.12 105.60" \euterpes-places "8.9 12.1 | 17.1 20.4 | 25.5 28.7 | 34.7 | 43.8 47 | 52.7 | 58.9 62.2 | 67.9 | 74 77.3 | 82.8 86.1 | 91.7 95 | 101.4" <g'^\tweak extra-offset #'(0 . -0.5) -5 e'^\tweak extra-offset #'(0 . -0.4) -3 c'^\tweak extra-offset #'(0 . -0.4) -1>1 |
          <g' e' c'> |
          <g'-\tweak extra-offset #'(0 . 1.1) -5 d'-\tweak extra-offset #'(0 . 1.2) -2 b-\tweak extra-offset #'(-0.2 . 6.9) -1> |
          <g'^\tweak extra-offset #'(-0.2 . -0.2) -5 e'^\tweak extra-offset #'(-0.1 . -0.2) -3 c'^\tweak extra-offset #'(-0.2 . -0.2) -1> |
          } \repeat volta 2 { <f'^\tweak extra-offset #'(0 . -0.4) -5 d'^\tweak extra-offset #'(0 . -0.5) -3 b^\tweak extra-offset #'(0 . -0.3) -1> |
          <e'^\tweak extra-offset #'(0 . -0.2) -4 c'^\tweak extra-offset #'(0 . -0.2) -2> |
          <f'^\tweak extra-offset #'(0 . -0.4) -5 d'^\tweak extra-offset #'(0 . -0.4) -3 b^\tweak extra-offset #'(0 . -0.4) -1> |
          <e'^\tweak extra-offset #'(0 . -0.3) -4 c'^\tweak extra-offset #'(0 . -0.2) -2> |
          <e'^\tweak extra-offset #'(0 . -0.4) -5 c'^\tweak extra-offset #'(0 . -0.4) -3 g^\tweak extra-offset #'(0 . -0.4) -1> |
          <e'^\tweak extra-offset #'(0 . -0.3) -5 c'^\tweak extra-offset #'(0 . -0.3) -3 g^\tweak extra-offset #'(0 . -0.3) -1> |
          <d'^\tweak extra-offset #'(0 . -0.7) -5 b^\tweak extra-offset #'(0 . -0.6) -3 f^\tweak extra-offset #'(0 . -0.6) -1> |
          <c'^\tweak extra-offset #'(0 . -0.8) -5 g^\tweak extra-offset #'(0 . -0.8) -2 e^\tweak extra-offset #'(0 . -0.7) -1> |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c2-\tweak extra-offset #'(0 . -0.4) -5 e-\tweak extra-offset #'(0 . -0.5) -3 |
        c-\tweak extra-offset #'(0 . -0.4) -5 e-\tweak extra-offset #'(-0.4 . -0.5) -3 |
        g-\tweak extra-offset #'(-0.4 . -0.4) -1 g-\tweak extra-offset #'(0 . -0.3) -2 |
        c1-\tweak extra-offset #'(-0.1 . -0.3) -5 |
        } \repeat volta 2 { g2-\tweak extra-offset #'(0 . -0.3) -2 g^\tweak extra-offset #'(-0.4 . -0.4) -1 |
        c1-\tweak extra-offset #'(0 . -0.3) -5 |
        g2-\tweak extra-offset #'(0 . -0.4) -2 g-\tweak extra-offset #'(-0.5 . -0.4) -1 |
        c1-\tweak extra-offset #'(0 . -0.3) -5 |
        c2-\tweak extra-offset #'(0 . -0.4) -2 e-\tweak extra-offset #'(0 . -0.4) -1 |
        c-\tweak extra-offset #'(0 . -0.4) -2 e^\tweak extra-offset #'(-0.4 . -0.4) -1 |
        g,-\tweak extra-offset #'(0 . -0.4) -5 g,-\tweak extra-offset #'(0 . -0.4) -4 |
        c1-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        }
      }
    >>
  >>
  \layout { }
  \midi { }
}
