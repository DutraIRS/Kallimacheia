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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 17, page 9 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.32)

\paper {
  oddFooterMarkup = \markup \raise #10.19 \with-dimensions #'(0 . 0) #'(-10.19 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 9
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.38\mm
  paper-height = 292.82\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 12.26\mm
  right-margin = 16.76\mm
  indent = 12.86\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "17." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.73) (alignment-distances . (11.15))) \euterpes-bars "27.12 46.14 65.47 84.17 104.21" \euterpes-places "8.7 10.8 13.1 15.4 17.8 20.1 22.4 24.8 | 29.5 31.5 33.9 36.2 38.5 42.5 | 48.6 50.6 53 55.3 57.7 61.6 | 67.7 69.9 72.2 74.6 76.9 80.5 | 86.5 88.5 90.8 92.8 95 97.4 99.6 101.7" c'8-\tweak extra-offset #'(-0.5 . -0.9) -1( d' c' d' <e'^\tweak extra-offset #'(0 . -1.7) -3 c'^\tweak extra-offset #'(0 . -1.5) -1> <f' d'> <e' c'> <f' d'> |
        <g'^\tweak extra-offset #'(-0.4 . -1.0) -5 e'^\tweak extra-offset #'(0 . -1.0) -3> <f' d'> <g' e'> <f' d'> <e'^\tweak extra-offset #'(0 . -0.6) -3 c'^\tweak extra-offset #'(0 . -0.6) -1>4)-. <e'^\tweak extra-offset #'(0 . -0.7) -4 c'^\tweak extra-offset #'(0 . -0.6) -2>-. |
        <f'^\tweak extra-offset #'(0 . -0.9) -3 d'^\tweak extra-offset #'(-0.4 . -0.9) -1>8( <g' e'> <f' d'> <g' e'> <f'^\tweak extra-offset #'(0 . -0.7) -3 d'^\tweak extra-offset #'(0 . -0.7) -1>4)-. <f'^4 d'^2>-. |
        <e'^\tweak extra-offset #'(0 . -1.1) -3 c'^\tweak extra-offset #'(0 . -1.1) -1>8( <f' d'> <e' c'> <f' d'> <e'^\tweak extra-offset #'(0 . -0.6) -3 c'^\tweak extra-offset #'(0 . -0.6) -1>4)-. <e'^\tweak extra-offset #'(0 . -0.5) -4 c'^\tweak extra-offset #'(0 . -0.4) -2>-. |
        c'8( d' c' d' <e' c'> <f' d'> <e' c'> <f' d'> |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.66) (alignment-distances . (13.50))) \euterpes-bars "24.79 46.76 63.62 89.37 111.82" \euterpes-places "6.7 8.9 11.4 13.9 16.3 20.5 | 27.3 29.5 32 34.4 36.9 39.5 41.9 44.4 | 49.2 51.5 54 56.4 58.9 | 68.7 71.2 73.8 76.3 78.9 81.5 84.1 86.6 | 91.8 94.1 96.7 99.1 101.7 104.2 106.6 109.2" <g' e'> <f' d'> <g' e'> <f' d'> <e'^\tweak extra-offset #'(0 . -0.5) -3 c'^\tweak extra-offset #'(0 . -0.5) -1>4)-. <e'^\tweak extra-offset #'(0 . -0.4) -4 c'^2>-. |
        <g'^\tweak extra-offset #'(-0.4 . -0.3) -5 e'^\tweak extra-offset #'(-0.3 . -0.2) -3>8_\tweak extra-offset #'(-0.1 . -0.9) -4_\tweak extra-offset #'(-0.1 . -0.9) -2( <f'^4 d'^2>_\tweak extra-offset #'(0 . -0.9) -3_\tweak extra-offset #'(0 . -0.8) -1)-. <f'_\tweak extra-offset #'(0 . -0.9) -4 d'_\tweak extra-offset #'(0 . -0.9) -2>-. <f'_\tweak extra-offset #'(0 . -0.9) -3 d'_\tweak extra-offset #'(0 . -0.8) -1>-. <f'_\tweak extra-offset #'(0 . -1.0) -4 d'_\tweak extra-offset #'(0 . -0.9) -2>( e' f' d' |
        c' e' g' e' c'2) |
        } \repeat volta 2 { <f'^\tweak extra-offset #'(-0.2 . 3.6) -4 d'^\tweak extra-offset #'(0 . 3.0) -2>8_\tweak extra-offset #'(0 . -0.9) -4_\tweak extra-offset #'(-0.1 . -0.8) -2-. <f'_\tweak extra-offset #'(0 . -0.9) -3 d'_\tweak extra-offset #'(0 . -0.8) -1>-. <f'_\tweak extra-offset #'(0 . -0.8) -4 d'_\tweak extra-offset #'(0 . -0.8) -2>-. <f'_\tweak extra-offset #'(0 . -0.9) -3 d'_\tweak extra-offset #'(0 . -0.8) -1>-. <g'_\tweak extra-offset #'(0 . -0.8) -5 e'_\tweak extra-offset #'(0 . -0.8) -3>( <f' d'> <g' e'> <f' d'> |
        <e' c'> <f' d'> <e' c'> <f' d'> <g' e'> c' <g' e'> c' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.92) (alignment-distances . (10.46))) \euterpes-bars "23.00 37.28 55.75 75.62 95.16 110.47" \euterpes-places "6.6 8.6 10.6 12.8 14.8 16.9 18.9 21 | 25 27 29 31.1 33.3 | 39.5 41.4 43.5 45.5 47.5 49.6 51.7 53.7 | 58.1 60.2 62.3 64.5 66.7 69 71.2 73.5 | 77.6 79.8 82 84.2 86.4 88.7 90.9 93 | 97.5 99.4 101.7 103.9 106.1" <f'^\tweak extra-offset #'(0 . -0.4) -4 d'^\tweak extra-offset #'(0 . 0.1) -2>_\tweak extra-offset #'(-0.1 . -0.9) -4_\tweak extra-offset #'(-0.1 . -0.9) -2)-. <f'_\tweak extra-offset #'(0 . -1.0) -3 d'_\tweak extra-offset #'(0 . -0.8) -1>-. <f'_\tweak extra-offset #'(0 . -0.9) -4 d'_\tweak extra-offset #'(0 . -0.9) -2>-. <f'_\tweak extra-offset #'(0 . -1.0) -3 d'_\tweak extra-offset #'(0 . -0.8) -1>-. <g'_\tweak extra-offset #'(0 . -0.9) -5 e'_\tweak extra-offset #'(0 . -0.8) -3>( <f' d'> <g' e'> <f' d'> |
        <e' c'> <f' d'> <e' c'> <f' d'> <g' e'>2) |
        <g' e'>8( <f' d'> <e' c'> <f' d'> <g' e'> <f' d'> <e' c'> <f' d'> |
        <g' e'> <f' d'> <e' c'> <f' d'> <g' e'> c' <g' e'> c' |
        <g'_\tweak extra-offset #'(0.1 . -0.8) -4 e'_\tweak extra-offset #'(0.2 . -0.7) -2>) <f'-\tweak extra-offset #'(0 . 1.2) -4 d'-\tweak extra-offset #'(0 . 7.1) -2>_\tweak extra-offset #'(0 . 0.6) -3_\tweak extra-offset #'(0 . 0.8) -1-. <f'_\tweak extra-offset #'(0 . -0.8) -4 d'_\tweak extra-offset #'(0 . -0.7) -2>-. <f'_\tweak extra-offset #'(0 . -1.0) -3 d'_\tweak extra-offset #'(0 . -0.7) -1>-. <f'_\tweak extra-offset #'(0 . -0.9) -4 d'_\tweak extra-offset #'(0 . -0.8) -2>( e' f' d' |
        c' e' g' e' c'2) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <g-\tweak extra-offset #'(0 . 0.2) -1 e-\tweak extra-offset #'(0.4 . 0.3) -2 c-\tweak extra-offset #'(0.4 . 6.6) -4>1 |
        <g e c> |
        <g-\tweak extra-offset #'(0 . 0.4) -1 d-\tweak extra-offset #'(0 . 0.5) -3 b,-\tweak extra-offset #'(0 . 7.6) -5> |
        <g e c> |
        <g e c> |
        <g e c> |
        <g d b,> |
        <g e c> |
        } \repeat volta 2 { <g^\tweak extra-offset #'(-0.2 . -0.9) -1 d^\tweak extra-offset #'(0 . -0.9) -3 b,^\tweak extra-offset #'(0 . -0.6) -5> |
        <g^\tweak extra-offset #'(-0.1 . -1.0) -1 e^\tweak extra-offset #'(0.1 . -0.8) -2 c^\tweak extra-offset #'(0.1 . -0.7) -4> |
        <g d b,> |
        <g e c> |
        <g e c> |
        <g e c> |
        <g d b,>2 <g d b,> |
        <g e c>1 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
