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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 27, page 14 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.72)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 14
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.52\mm
  paper-height = 293\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 10.50\mm
  right-margin = 15.75\mm
  indent = 12.36\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #46.3
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.8 "exceeding the Compass of an Octave, but only on white Keys."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "27." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.44) (alignment-distances . (9.11))) \euterpes-bars "59.98 104.04" \euterpes-places "10.1 13.2 16.3 19.5 22.6 25.7 28.7 31.9 35.2 38.3 41.5 44.6 47.8 50.9 53.9 57.1 | 62.4 65.5 68.7 71.9 75.1 78.3 81.4 84.4 87.7 91.9 96.1 100.4" \stemDown c'16^\tweak extra-offset #'(0 . -0.5) -4( g^\tweak extra-offset #'(0 . -2.2) -1 a b c' g a b c' g a b^\tweak extra-offset #'(0 . -1.4) -3 \stemNeutral c'^1 d' e' f' |
          g'-5 c' d' e'-3 f'-\tweak extra-offset #'(0 . 0.4) -1 g' a' b'-\tweak extra-offset #'(0 . -1.3) -4 c''8^\tweak extra-offset #'(0 . -0.6) -5) <g'^\tweak extra-offset #'(0 . -0.4) -3 e'^1>-. <g' e'>-. <g' e'>-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.39) (alignment-distances . (9.88))) \euterpes-bars "37.10 64.81 111.17" \euterpes-places "7.2 11.2 15 18.7 22.6 26.3 30 33.8 | 40.2 43.9 47.7 51.5 55.2 60.2 | 69.8 72.9 76.1 79.2 82.5 85.6 88.8 92 95.1 98.2 101.2 104.1 107.3" f'^2-. <f'^1 d''^5>-. <f' d''>-. <f' d''>-. e'^2-. <e'^1 c''^5>-. <e' c''>-. <e' c''>-. |
          d'-\tweak extra-offset #'(0 . -0.4) -2-. <g'-\tweak extra-offset #'(0 . 1.5) -3 d'-\tweak extra-offset #'(0 . 8.8) -1 b'-\tweak extra-offset #'(0 . 1.4) -5>-. <g' d' b'>-. <g' d' b'>-\tweak extra-offset #'(0 . 0.4) \staccato <g' e' c''>2 |
          } \repeat volta 2 { \stemDown g16^\tweak extra-offset #'(0 . -2.4) -1( a b c' d'^\tweak extra-offset #'(0.1 . -0.5) -5 c' b a g^\tweak extra-offset #'(0 . -2.9) -1 a b c' \stemNeutral d'4) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.59) (alignment-distances . (9.80))) \euterpes-bars "45.42 78.18 109.50" \euterpes-places "7.3 10.3 12.9 15.8 18.8 21.6 24.5 27.2 30.4 33.2 35.9 38.9 41.8 | 48 50.8 53.6 56.3 59.4 64 66.6 69.1 72 74.7 | 80.9 84.7 87.4 90.4 93.4 96.3 99.3 102.1 106.7" \stemDown c'16^\tweak extra-offset #'(0 . -1.1) -1( d' e' f' g'^\tweak extra-offset #'(0 . -0.6) -5 f' e' d' c' d' e' f' g'4) \stemNeutral |
          f'16^\tweak extra-offset #'(0 . -0.5) -4( e' d' e' f'4) e'16^\tweak extra-offset #'(0 . -0.6) -3( d' c' d' e'4) |
          d'8^\tweak extra-offset #'(0 . -0.4) -1( b'16^\tweak extra-offset #'(0 . -0.8) -5 a' g' f' e'^\tweak extra-offset #'(0 . -0.4) -1 d'^\tweak extra-offset #'(0 . -1.7) -3 c'2^\tweak extra-offset #'(0 . -2.0) -2) |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <e_2 c_4>4-. <e c>-. <e c>-. <e c>-. |
        <e c>-. <e c>-. <e c>-. <e c>-\tweak extra-offset #'(0 . -0.5) \staccato |
        <g-\tweak extra-offset #'(0 . 1.5) -1 b,-\tweak extra-offset #'(0 . 8.7) -5>-. <g b,>-\tweak extra-offset #'(0 . -0.6) \staccato <g c>-\tweak extra-offset #'(0 . -0.4) \staccato <g c>-. |
        <g,-\tweak extra-offset #'(0 . 9.0) -5 f-\tweak extra-offset #'(0 . 0.8) -1 d-\tweak extra-offset #'(0 . 0.9) -2>-\tweak extra-offset #'(0 . -0.6) \staccato <g, f d>-. <e^\tweak extra-offset #'(0 . -1.2) -1 c^\tweak extra-offset #'(0.4 . -1.1) -3>-. <e c>-. |
        } \repeat volta 2 { <g, f d b,>-\tweak extra-offset #'(0 . -0.6) \staccato <g, f d b,>-. <g, f d b,>-\tweak extra-offset #'(0 . -0.5) \staccato <g, f d b,>-. |
        <g,^\tweak extra-offset #'(0 . -1.5) -5 e^\tweak extra-offset #'(0 . -1.8) -1 c^\tweak extra-offset #'(0 . -1.6) -2>-\tweak extra-offset #'(0 . -0.4) \staccato <g, e c>-\tweak extra-offset #'(0 . -0.5) \staccato <g, e c>-. <g, e c>-\tweak extra-offset #'(0 . -0.5) \staccato |
        <g,^\tweak extra-offset #'(0 . -2.2) -5 d^\tweak extra-offset #'(0 . -2.2) -1 b,^\tweak extra-offset #'(0 . -2.2) -3>-. <g, d b,>-. <g, e c>-. <g, e c>-. |
        <g, f b,>-\tweak extra-offset #'(0 . -0.5) \staccato <g, f b,>-\tweak extra-offset #'(0 . -0.5) \staccato <e^\tweak extra-offset #'(0 . -0.9) -1 c^\tweak extra-offset #'(0 . -0.8) -2>-. <e c>-. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
