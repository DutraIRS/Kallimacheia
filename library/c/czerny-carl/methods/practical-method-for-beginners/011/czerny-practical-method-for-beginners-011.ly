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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 11, page 6 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.38)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 6
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.49\mm
  paper-height = 292.96\mm
  top-margin = 7.47\mm
  bottom-margin = 3\mm
  left-margin = 18.71\mm
  right-margin = 9.82\mm
  indent = 12.19\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1.1
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Five-finger Exercises"
  subtitle = \markup \raise #-0.6 \normal-weight \fontsize #1.8 "with quiet Hand."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "11." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.47) (alignment-distances . (11.18))) \euterpes-bars "26.69 46.00 66.01 85.45 104.88" \euterpes-places "10.5 14.4 18.4 22.4 | 29.8 33.8 37.8 41.9 | 49.6 53.5 57.5 61.6 | 69.1 72.9 76.9 81 | 88.4 92.2 96.2 100.4" c'4-\tweak extra-offset #'(-0.5 . -0.7) -1( e'^\tweak extra-offset #'(0 . -1.1) -3 c'-\tweak extra-offset #'(0 . -1.5) -1 e'^\tweak extra-offset #'(0 . -1.4) -3 |
        g'^\tweak extra-offset #'(-0.1 . -0.6) -5 e' c' e' |
        d'-\tweak extra-offset #'(-0.1 . -0.4) -2 g'-\tweak extra-offset #'(0 . -0.7) -5 f'-\tweak extra-offset #'(0 . -1.3) -4 d'-\tweak extra-offset #'(0 . -0.6) -2 |
        e'-\tweak extra-offset #'(0 . -0.3) -3 c' g' e' |
        c' e' c' e' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.18) (alignment-distances . (10.80))) \euterpes-bars "25.83 47.58 67.12 90.46 111.89" \euterpes-places "7.9 12.1 16.7 21.2 | 29.7 34.1 38.4 43 | 51.3 55.6 60.3 | 72.8 77.2 81.8 86.3 | 93.6 98 102.6 107.2" g' e' c' e' |
        d'-\tweak extra-offset #'(0 . -0.4) -2 g'-\tweak extra-offset #'(0 . -0.9) -5 f'-\tweak extra-offset #'(0 . -1.3) -4 d'-\tweak extra-offset #'(0 . -0.4) -2 |
        c'-\tweak extra-offset #'(-0.5 . -1.5) -1 e' c'2) |
        } \repeat volta 2 { d'4-\tweak extra-offset #'(0 . -0.5) -2( e' f' d' |
        e'-\tweak extra-offset #'(0 . -2.0) -3 g'^\tweak extra-offset #'(0 . -1.0) -5 e' c' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.06) (alignment-distances . (10.92))) \euterpes-bars "22.30 40.01 57.62 75.45 93.59 110.37" \euterpes-places "7.9 11.3 14.9 18.7 | 25.3 28.8 32.9 36.4 | 43.1 46.6 50.4 54.1 | 60.7 64.1 68 71.6 | 78.4 82 86 89.6 | 96.7 100.4 104.5" d' e' f' d' |
        e'-\tweak extra-offset #'(0 . -1.5) -3 g'-\tweak extra-offset #'(0 . -0.5) -5 f'^\tweak extra-offset #'(0 . -1.0) -4 d'-\tweak extra-offset #'(0 . -1.4) -2 |
        c'-\tweak extra-offset #'(0 . -1.9) -1 e' c' e' |
        g' e' c' e' |
        d'-\tweak extra-offset #'(0 . -2.0) -2 g'-\tweak extra-offset #'(0 . -0.9) -5 f'-\tweak extra-offset #'(0 . -1.3) -4 d'-\tweak extra-offset #'(0 . -1.8) -2 |
        c'-\tweak extra-offset #'(0 . -1.4) -1 e' c'2) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <g-\tweak extra-offset #'(-0.2 . 0.8) -1 e-\tweak extra-offset #'(0 . 0.9) -2 c-\tweak extra-offset #'(0 . 7.1) -4>1 |
        <g e c> |
        <g-\tweak extra-offset #'(0 . 0.8) -1 d-\tweak extra-offset #'(0 . 0.8) -3 b,-\tweak extra-offset #'(-0.1 . 7.6) -5> |
        <g^\tweak extra-offset #'(-0.1 . -1.0) -1 e^\tweak extra-offset #'(0.1 . -0.9) -2 c^\tweak extra-offset #'(0 . -0.7) -4> |
        <g e c> |
        <g e c> |
        <g-\tweak extra-offset #'(0.6 . 0.8) -1 f-\tweak extra-offset #'(0.7 . 0.9) -2 b,-\tweak extra-offset #'(0.7 . 7.6) -5> |
        <g-\tweak extra-offset #'(0 . 0.8) -1 e-\tweak extra-offset #'(0.2 . 0.8) -2 c-\tweak extra-offset #'(0.2 . 6.9) -4> |
        } \repeat volta 2 { <g-\tweak extra-offset #'(0 . 0.7) -1 d-\tweak extra-offset #'(0.1 . 0.6) -3 b,-\tweak extra-offset #'(0.1 . 7.4) -5> |
        <g^\tweak extra-offset #'(-0.1 . -1.1) -1 e^\tweak extra-offset #'(0.2 . -1.0) -2 c^\tweak extra-offset #'(0.1 . -0.8) -4> |
        <g d b,> |
        <g e c>2 <g d b,> |
        <g e c>1 |
        <g e c> |
        <g-\tweak extra-offset #'(0 . 0.5) -1 f-\tweak extra-offset #'(0.4 . 0.6) -2 b,-\tweak extra-offset #'(0 . 7.6) -5>2 <g f b,> |
        <g e c>1 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
