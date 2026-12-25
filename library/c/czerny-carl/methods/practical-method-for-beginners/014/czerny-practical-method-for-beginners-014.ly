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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 14, page 7 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.21)

\paper {
  oddFooterMarkup = \markup \raise #11.37 \with-dimensions #'(0 . 0) #'(-11.37 . 0) \fill-line { \line { \hspace #0.2 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 7
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.59\mm
  paper-height = 293.1\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 15.50\mm
  right-margin = 12.53\mm
  indent = 13.21\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "14." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.08) (alignment-distances . (9.98))) \euterpes-bars "27.09 46.52 65.82 85.27 104.78" \euterpes-places "9.6 12 13.9 16.2 18.1 20.5 22.5 24.9 | 29.3 31.4 33.5 35.5 37.8 40 42.1 44.3 | 48.5 50.8 52.7 55 57.1 59.3 61.2 63.7 | 68 69.8 72.2 74.1 76.5 78.6 80.7 82.8 | 87 89.3 91.2 93.5 95.4 97.9 99.7 102.1" <e'^\tweak extra-offset #'(0 . -0.9) -3 c'^\tweak extra-offset #'(0 . -0.9) -1>4-. <e' c'>-. <e' c'>-. <e' c'>-. |
          <g'-\tweak extra-offset #'(0 . 0.7) -4 e'-\tweak extra-offset #'(0 . 6.7) -2>2( <e'-\tweak extra-offset #'(0 . 0.6) -3 c'-\tweak extra-offset #'(0 . 5.7) -1>) |
          <f'^\tweak extra-offset #'(0 . -0.4) -4 d'^\tweak extra-offset #'(0 . -0.4) -2>4-. <f' d'>-. <f' d'>-. <f' d'>-. |
          <e' c'>1 |
          <e' c'>4-. <e' c'>-. <e' c'>-. <e' c'>-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.89) (alignment-distances . (9.65))) \euterpes-bars "25.73 46.54 67.77 91.50 112.82" \euterpes-places "7.2 9.4 11.7 14.1 16.5 18.9 21.3 23.5 | 27.9 30.2 32.4 34.9 37.1 39.6 41.9 44.2 | 48.6 50.9 53.3 55.6 58 60.3 62.8 65 | 72.6 75.1 77.2 79.8 81.9 84.5 86.8 89.2 | 93.7 96 98.3 100.7 103.1 105.3 107.8 109.9" <g'-\tweak extra-offset #'(-0.5 . 0.3) -4 e'-\tweak extra-offset #'(-0.4 . 6.4) -2>2( <e'-\tweak extra-offset #'(0 . 0.2) -3 c'-\tweak extra-offset #'(0 . 5.4) -1>) |
          d'4^\tweak extra-offset #'(0 . -0.9) -2-. d'^\tweak extra-offset #'(0 . -0.8) -1-. d'^\tweak extra-offset #'(0 . -0.8) -3-. d'^\tweak extra-offset #'(0 . -0.7) -2-. |
          c'1-\tweak extra-offset #'(0 . -0.7) -1 |
          } \repeat volta 2 { <f'-\tweak extra-offset #'(0 . 1.3) -4 d'-\tweak extra-offset #'(0 . 6.9) -2>4-. <f' d'>-. <f' d'>-. <f' d'>-. |
          <e'-\tweak extra-offset #'(0 . 0.8) -3 c'-\tweak extra-offset #'(0 . 6.0) -1>2( <g'^\tweak extra-offset #'(0 . -0.6) -4 e'^\tweak extra-offset #'(0 . -0.5) -2>) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.77) (alignment-distances . (9.36))) \euterpes-bars "22.90 40.49 58.08 75.73 93.13 111.33" \euterpes-places "7.1 9.2 11 13 14.9 16.8 18.6 20.6 | 25.2 27 28.8 30.7 32.7 34.5 36.5 38.4 | 42.5 44.5 46.3 48.3 50.1 52.3 54 56 | 60 62.2 63.8 66 67.7 69.8 71.5 73.5 | 77.9 79.6 81.6 83.6 85.4 87.4 89.2 91.1 | 95.2 97.3 99.3 101.3 103.4 105.4 107.3 109.4" <f'^\tweak extra-offset #'(0 . -0.7) -4 d'^\tweak extra-offset #'(0 . -0.6) -2>4-. <f' d'>-. <f' d'>-. <f' d'>-. |
          <e'^\tweak extra-offset #'(0 . -0.9) -3 c'^\tweak extra-offset #'(0 . -0.7) -1>1 |
          <e'^\tweak extra-offset #'(0 . -0.6) -3 c'^\tweak extra-offset #'(0 . -0.4) -1>4( <g'^\tweak extra-offset #'(0 . -0.6) -4 e'^\tweak extra-offset #'(0 . -0.6) -2>) <g' e'>-. <g' e'>-. |
          <g'-\tweak extra-offset #'(0 . 1.0) -4 e'-\tweak extra-offset #'(0 . 7.1) -2>( <e'-\tweak extra-offset #'(0 . 1.2) -3 c'-\tweak extra-offset #'(0 . 6.6) -1>) <g'^\tweak extra-offset #'(0 . -0.6) -4 e'^\tweak extra-offset #'(0 . -0.5) -2>( <e'-\tweak extra-offset #'(0 . 0.9) -3 c'-\tweak extra-offset #'(0 . 6.3) -1>) |
          d'^\tweak extra-offset #'(0 . -0.6) -2-. d'^\tweak extra-offset #'(0 . -0.6) -1-. d'^\tweak extra-offset #'(0 . -0.4) -3-. d'^\tweak extra-offset #'(0 . -0.5) -2-. |
          c'1^\tweak extra-offset #'(0 . -0.4) -1 |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c8^\tweak extra-offset #'(0.6 . -0.5) -4 g^\tweak extra-offset #'(0 . -0.5) -1 e^\tweak extra-offset #'(0.5 . -0.3) -2 g^\tweak extra-offset #'(0.4 . -0.5) -1 c g e g |
        c g e g c g e g |
        b,^\tweak extra-offset #'(1.0 . -0.1) -5 g^1 d^\tweak extra-offset #'(0.6 . -0.1) -3 g^1 b, g d g |
        c^\tweak extra-offset #'(0.5 . 0.0) -4 g e g c g e g |
        c g e g c g e g |
        c g e g c g e g |
        b, g f g b, g f g |
        c g e g c g e g |
        } \repeat volta 2 { b,-\tweak extra-offset #'(0.4 . 0.0) -5 g-\tweak extra-offset #'(0 . 0) -1 d-\tweak extra-offset #'(0.7 . 0.0) -3 g^\tweak extra-offset #'(0.5 . 0) -1 b, g d g |
        c^\tweak extra-offset #'(0.4 . -0.3) -4 g e g c g e g |
        b, g d g b, g d g |
        c g e g c g e g |
        c g e g c g e g |
        c g e g c g e g |
        b, g f g b, g f g |
        c g e g c g e g |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
