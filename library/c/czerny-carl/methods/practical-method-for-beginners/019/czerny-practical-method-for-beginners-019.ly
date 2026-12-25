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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 19, page 11 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.43)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 11
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.62\mm
  paper-height = 293.14\mm
  top-margin = 7.64\mm
  bottom-margin = 3\mm
  left-margin = 15.42\mm
  right-margin = 12.62\mm
  indent = 13.21\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1
  top-markup-spacing.padding = #1
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.8 "within the Compass of an Octave, on white Keys only."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "19." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.81) (alignment-distances . (10.65))) \euterpes-bars "27.60 46.33 66.32 84.08 103.94" \euterpes-places "9.3 11.3 13.6 15.8 18.3 20.5 22.7 25 | 30 32 34.4 36.6 39 42.4 | 48.4 50.3 52.7 54.9 57.3 59.6 61.9 64.1 | 68.5 70.5 72.6 74.8 77.3 80.5 | 86.2 88.1 90.3 92.4 94.5 96.7 98.8 101" c'8^\tweak extra-offset #'(-0.7 . -0.8) -1( d'-\tweak extra-offset #'(0 . -1.2) -2 e'-\tweak extra-offset #'(0 . -1.6) -3 f'-\tweak extra-offset #'(-0.4 . -1.4) -1 g'-\tweak extra-offset #'(0 . -1.4) -2 a'-\tweak extra-offset #'(0 . -0.7) -3 b'^\tweak extra-offset #'(0 . -0.6) -4 c''-5 |
        a'-\tweak extra-offset #'(-0.5 . -1.5) -3 f'^1 c''-\tweak extra-offset #'(0 . -0.4) -5 a'-\tweak extra-offset #'(0 . -1.4) -3 g'4-\tweak extra-offset #'(0 . -0.5) -2)-. g'-\tweak extra-offset #'(-0.4 . 0.0) -1-. |
        c''8-\tweak extra-offset #'(-0.4 . -0.2) -5( b'-\tweak extra-offset #'(0 . -1.1) -4 a'-3 g'-2 f'^1 e'-3 d'-2 c'-\tweak extra-offset #'(0 . -0.5) -1 |
        e'-\tweak extra-offset #'(-0.4 . -0.2) -3 c' g' e' d'4-\tweak extra-offset #'(-0.4 . -0.6) -2)-. d'-3-. |
        c'8-\tweak extra-offset #'(-0.5 . -0.3) -1( d' e'-\tweak extra-offset #'(0 . -1.3) -3 f'-\tweak extra-offset #'(0 . -1.3) -1 g' a' b' c'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.99) (alignment-distances . (10.78))) \euterpes-bars "24.59 46.86 63.67 88.53 111.91" \euterpes-places "6.5 8.7 11.2 13.7 16.7 20.2 | 27.1 29.3 31.8 34.3 37.2 39.2 41.8 44.3 | 49.3 51.5 53.9 56.4 59.2 | 68.6 70.8 73.4 75.8 78.4 80.9 83.4 86 | 91 93.4 95.9 98.5 101 103.7 106.3 109" a'-\tweak extra-offset #'(-0.4 . -1.5) -3 f' c'' a' g'4-\tweak extra-offset #'(-0.4 . -0.6) -2)-. g'^\tweak extra-offset #'(-0.4 . 0.0) -1-. |
        g'8-\tweak extra-offset #'(-0.4 . -1.5) -2( c''-\tweak extra-offset #'(0 . -0.4) -5 g'-3 e'-\tweak extra-offset #'(0 . -0.4) -2 d'^\tweak extra-offset #'(-0.4 . -0.4) -1 g'-5 f'-4 d'-\tweak extra-offset #'(0 . -0.4) -2 |
        c' e' g' e' c'2) |
        } \repeat volta 2 { d'8-\tweak extra-offset #'(-0.4 . -1.1) -1( e'-2 d' e' f'-3 d'-1 g'^4 f'-3 |
        e'^\tweak extra-offset #'(-0.5 . 0.0) -1 f'-2 e' f' g'-3 c''-5 g'-3 e'-2) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.76) (alignment-distances . (10.69))) \euterpes-bars "22.78 41.37 60.23 77.42 95.94 110.20" \euterpes-places "6.7 8.4 10.5 12.5 14.7 16.8 18.8 20.9 | 25.2 26.9 29.1 31.1 33.2 35.3 37.3 39.4 | 44.1 45.8 47.9 49.9 52 54.1 56.1 58.2 | 63 64.4 66.6 68.6 70.9 74.2 | 79.8 81.6 83.7 85.7 88.4 90 92 94.1 | 98.7 100.3 102.4 104.4 106.8" d'^\tweak extra-offset #'(-0.6 . -0.7) -1( e' d' e' f' d' g' f' |
        e'-\tweak extra-offset #'(-0.5 . -0.3) -1 c''-5 b'-\tweak extra-offset #'(0 . -0.4) -4 a'-\tweak extra-offset #'(0 . -0.9) -3 g'-\tweak extra-offset #'(0.4 . -0.2) -2 f'^1 e'-3 d'-\tweak extra-offset #'(0 . -0.4) -2) |
        c'-\tweak extra-offset #'(-0.6 . -0.5) -1( d'-\tweak extra-offset #'(0 . -1.1) -2 e'-\tweak extra-offset #'(0 . -1.2) -3 f'-\tweak extra-offset #'(0 . -1.1) -1 g' a' b' c''-5 |
        a' f' c'' a' g'4^\tweak extra-offset #'(-0.2 . -0.4) -2)-. g'^1-. |
        g'8-\tweak extra-offset #'(0 . -1.3) -2( c'' g'-3 e'-\tweak extra-offset #'(0.1 . 0.0) -2 d'^\tweak extra-offset #'(-0.8 . 0.0) -1 g'-5 f'-4 d'-2 |
        c' e' g' e' c'2) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef treble \repeat volta 2 { <g^\tweak extra-offset #'(-0.4 . -1.1) -1 e^\tweak extra-offset #'(-0.1 . -1.0) -3 c^\tweak extra-offset #'(-0.1 . -0.9) -5>1 |
          <f-\tweak extra-offset #'(-0.4 . 0.7) -2 c-\tweak extra-offset #'(-0.5 . 7.1) -5 a-\tweak extra-offset #'(-0.7 . 0.6) -1>2 <g e c> |
          <g e c>1 |
          <g e c_4>2 <g^\tweak extra-offset #'(-0.7 . -0.6) -1 f^\tweak extra-offset #'(-0.4 . -0.5) -2 b,^\tweak extra-offset #'(-0.5 . -0.3) -5> |
          <g^\tweak extra-offset #'(-0.4 . -0.6) -1 e^\tweak extra-offset #'(-0.4 . -0.4) -3 c^\tweak extra-offset #'(-0.4 . -0.4) -5>1 |
          <f-\tweak extra-offset #'(0 . 0.5) -2 c-\tweak extra-offset #'(-0.4 . 6.9) -5 a-\tweak extra-offset #'(-0.6 . 0.4) -1>2 <g e c> |
          <g,^\tweak extra-offset #'(-0.5 . -0.6) -5 e^\tweak extra-offset #'(-0.8 . -1.0) -1 c^\tweak extra-offset #'(-0.5 . -0.9) -2> <g,-\tweak extra-offset #'(-0.5 . 8.6) -5 f-\tweak extra-offset #'(-0.5 . 0.8) -1 b,-\tweak extra-offset #'(-0.5 . 0.7) -3> |
          <e-\tweak extra-offset #'(0 . 0.9) -1 c-\tweak extra-offset #'(0 . 7.1) -2>1 |
          } \repeat volta 2 { <g-\tweak extra-offset #'(-0.4 . 0.9) -1 d-\tweak extra-offset #'(0 . 1) -3 b,-\tweak extra-offset #'(0 . 7.6) -5> |
          <g-\tweak extra-offset #'(-0.5 . 0.8) -1 e-\tweak extra-offset #'(-0.2 . 0.9) -2 c-\tweak extra-offset #'(0.5 . 7) -4> |
          <g d b,> |
          <g e c> |
          <g-\tweak extra-offset #'(-0.6 . 0.0) -1 e-\tweak extra-offset #'(-0.3 . 0.0) -3 c-\tweak extra-offset #'(0 . 6.5) -5> |
          <f c a>2 <g e c> |
          <g,^\tweak extra-offset #'(-0.2 . -1.0) -5 e^\tweak extra-offset #'(-0.5 . -1.3) -1 c^\tweak extra-offset #'(-0.3 . -1.2) -2>2 <g,^\tweak extra-offset #'(-0.6 . -1.0) -5 b,^\tweak extra-offset #'(-0.7 . -1.2) -3 f^\tweak extra-offset #'(-0.9 . -1.3) -1>2 |
          <e^\tweak extra-offset #'(-0.5 . -1.2) -1 c^\tweak extra-offset #'(0.5 . -1.1) -2>1 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
