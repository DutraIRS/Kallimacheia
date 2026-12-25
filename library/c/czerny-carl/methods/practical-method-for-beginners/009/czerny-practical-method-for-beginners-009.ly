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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 9, page 5 of the print, 1 system.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.32)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 5
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.44\mm
  paper-height = 292.9\mm
  indent = 0\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 22.51\mm
  right-margin = 16.25\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "9." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.66) (alignment-distances . (10.96))) \euterpes-bars "19.11 31.84 44.46 54.53 70.18 81.12 93.54 104.75" \euterpes-places "8.8 11.3 14 16.7 | 21.3 23.8 26.6 29.2 | 34.1 36.4 39.2 41.9 | 46.6 51 | 59.9 62.4 65 67.7 | 72.3 74.7 77.5 | 83.4 85.7 88.3 91 | 96 98.4 101.2" c'4-\tweak extra-offset #'(-0.4 . -0.5) -1 e'-\tweak extra-offset #'(0 . -0.4) -3 g'-5 e'-3 |
        c'^\tweak extra-offset #'(0 . -0.7) -1 e'-3 g'-5 e'-3 |
        f'^\tweak extra-offset #'(-0.1 . 0.0) -4 d'-2 f'-4 d'-2 |
        e'2-3 c'-\tweak extra-offset #'(0 . -0.5) -1 |
        } \repeat volta 2 { d'4-\tweak extra-offset #'(-0.1 . -0.4) -4 d'^\tweak extra-offset #'(0 . -0.4) -3 d'-\tweak extra-offset #'(0 . -0.4) -2 d'-\tweak extra-offset #'(0 . -0.5) -1 |
        e'-2 c'^\tweak extra-offset #'(0 . -0.5) -1 g'2^4 |
        g'4-5 f'-4 d'-\tweak extra-offset #'(0 . -0.4) -2 b-\tweak extra-offset #'(0 . -0.6) -1 |
        c'-\tweak extra-offset #'(0 . -0.5) -3 c'-\tweak extra-offset #'(0 . -0.5) -2 c'2-\tweak extra-offset #'(0 . -0.5) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <g-\tweak extra-offset #'(0 . 0.9) -1 e-\tweak extra-offset #'(0 . 0.7) -2 c-\tweak extra-offset #'(0 . 7.1) -4>1 |
        <g^\tweak extra-offset #'(0 . -0.7) -1 e^\tweak extra-offset #'(0 . -0.7) -2 c^\tweak extra-offset #'(0 . -0.5) -4> |
        <g^\tweak extra-offset #'(-0.3 . -0.7) -1 d^\tweak extra-offset #'(-0.1 . -0.5) -3 b,^\tweak extra-offset #'(-0.1 . -0.3) -5> |
        <g-\tweak extra-offset #'(0 . 1.1) -1 e-\tweak extra-offset #'(0 . 1.2) -2 c-\tweak extra-offset #'(0 . 7.4) -4> |
        } \repeat volta 2 { <g,^\tweak extra-offset #'(-0.1 . -0.4) -5 d^\tweak extra-offset #'(-0.4 . -0.7) -1 b,^\tweak extra-offset #'(-0.2 . -0.6) -3> |
        <g,^\tweak extra-offset #'(0 . -0.4) -5 e^\tweak extra-offset #'(-0.4 . -0.6) -1 c^\tweak extra-offset #'(0 . -0.6) -2> |
        <g,-\tweak extra-offset #'(0 . 8.7) -5 f-\tweak extra-offset #'(-0.4 . 0.7) -1 d-\tweak extra-offset #'(0 . 1) -2> |
        <e-\tweak extra-offset #'(0 . 1.2) -1 c-\tweak extra-offset #'(0 . 7.2) -3> |
        }
      }
    >>
  >>
  \layout { }
  \midi { }
}
