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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 25, page 13 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.21)

\paper {
  oddFooterMarkup = \markup \raise #10.46 \with-dimensions #'(0 . 0) #'(-10.46 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 13
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.52\mm
  paper-height = 293.01\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 13.88\mm
  right-margin = 13.55\mm
  indent = 13.71\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "25." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.59) (alignment-distances . (8.86))) \euterpes-bars "26.05 45.87 66.06 85.45 105.24" \euterpes-places "8.4 10.7 12.8 15.1 17.3 19.4 21.5 23.6 | 28.2 30.6 32.5 34.8 36.9 39.1 41.2 43.4 | 48.7 51 53.2 55.5 57.5 59.6 61.6 64 | 68.1 70.2 72.4 74.6 76.7 78.8 81 83.1 | 87.5 89.6 91.6 93.9 96 98.2 100.1 102.5" <g'^\tweak extra-offset #'(0 . -0.5) -4 e'^\tweak extra-offset #'(0 . -0.5) -2 c'^\tweak extra-offset #'(0 . -0.4) -1>4-. <g' e' c'>-. <g' e' c'>2 |
          <g'^2 e'^1 c''^5>4-. <g' e' c''>-. <g' e' c''>2 |
          <g'^\tweak extra-offset #'(0 . -0.2) -2 f'^\tweak extra-offset #'(0 . -0.1) -1 b'^\tweak extra-offset #'(0 . -0.3) -4>4-\tweak extra-offset #'(0 . 0.5) \staccato <g' f' b'>-\tweak extra-offset #'(0 . 0.4) \staccato <g' f' b'>-\tweak extra-offset #'(0 . 0.4) \staccato <g' f' b'>-\tweak extra-offset #'(0 . 0.4) \staccato |
          <g'^\tweak extra-offset #'(0 . -0.5) -2 e'^\tweak extra-offset #'(0 . -0.4) -1 c''^\tweak extra-offset #'(0 . -0.5) -5>2( <g'-\tweak extra-offset #'(0.4 . 0.5) -4 e'-\tweak extra-offset #'(0.5 . 6.9) -2>) |
          <f'^\tweak extra-offset #'(0 . -0.1) -3 c'^\tweak extra-offset #'(0 . 0) -1 a'^\tweak extra-offset #'(0 . -0.1) -5>4-. <f' c' a'>-\tweak extra-offset #'(0 . 0.5) \staccato <f' c' a'>-\tweak extra-offset #'(0 . 0.4) \staccato <f' c' a'>-\tweak extra-offset #'(0 . 0.5) \staccato |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.81) (alignment-distances . (8.73))) \euterpes-bars "25.98 47.59 66.48 91.60 113.47" \euterpes-places "6.6 8.7 11.2 13.5 16.1 18.5 20.9 23.2 | 28.2 30.7 33.1 35.5 37.9 40.3 42.7 45.2 | 51.3 53 54.6 56.5 58.6 | 72 74.5 76.9 79.3 81.7 84.1 86.6 89 | 94 96.3 98.7 101.1 103.5 105.9 108.3 110.7" <g'^\tweak extra-offset #'(-0.6 . -0.9) -4 e'^\tweak extra-offset #'(-0.5 . -0.7) -2 c'^\tweak extra-offset #'(-0.6 . -0.6) -1>2 c''8-\tweak extra-offset #'(0 . -0.7) -5( b' a' g' |
          f'4-\tweak extra-offset #'(0 . -0.8) -1) g'8-\tweak extra-offset #'(0 . -0.8) -4( f'-\tweak extra-offset #'(0 . -1.5) -3 e'4-\tweak extra-offset #'(0 . -1.0) -2) g'8-\tweak extra-offset #'(0 . -0.8) -4( e'-\tweak extra-offset #'(0 . -0.5) -2 |
          d'4-\tweak extra-offset #'(0.1 . -0.7) -1) <g'-\tweak extra-offset #'(0 . 1.4) -5 d'-\tweak extra-offset #'(0.4 . 7.5) -2>-. <g'^\tweak extra-offset #'(0 . -0.3) -4 d'^\tweak extra-offset #'(0 . -0.1) -1>-. r |
          } \repeat volta 2 { <g' f' d' b'>-. <g' f' d' b'>-. <g' f' d' b'>-. <g' f' d' b'>-. |
          <g' e' c''>2 <e'^\tweak extra-offset #'(0 . -0.9) -3 c'^\tweak extra-offset #'(0 . -0.8) -1>4( <g'^\tweak extra-offset #'(0 . -0.6) -4 e'^\tweak extra-offset #'(0 . -0.6) -2>) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.33) (alignment-distances . (8.55))) \euterpes-bars "23.08 41.17 59.77 78.43 96.63 112.05" \euterpes-places "6.8 8.7 10.8 12.8 14.8 16.9 18.9 20.9 | 24.9 26.9 29.1 31 33 35 37.1 39.2 | 43.4 45.3 47.3 49.5 51.4 53.5 55.5 57.7 | 61.9 64 66 68 70 72 74.1 76.1 | 80.1 82.3 84.2 86.3 88.3 90.4 92.4 94.4 | 99.5 101.5 103.2 105.2 107.3" <g' f' d' b'>-\tweak extra-offset #'(0 . 0.7) \staccato <g' f' d' b'>-\tweak extra-offset #'(0 . 0.6) \staccato <g' f' d' b'>-\tweak extra-offset #'(0 . 0.7) \staccato <g' f' d' b'>-\tweak extra-offset #'(0 . 0.7) \staccato |
          <g' e' c''>2 <e'^\tweak extra-offset #'(0 . -0.7) -3 c'^\tweak extra-offset #'(0 . -0.6) -1>4( <g'^\tweak extra-offset #'(0 . -0.8) -4 e'^\tweak extra-offset #'(0 . -0.7) -2>) |
          <f'^1 a'^3>-\tweak extra-offset #'(0 . 0.6) \staccato <f' c'' a'>-\tweak extra-offset #'(0 . 0.6) \staccato <f' c'' a'>-\tweak extra-offset #'(0 . 0.5) \staccato <f' c'' a'>-\tweak extra-offset #'(0 . 0.5) \staccato |
          <g' e' c''>2 c''8-\tweak extra-offset #'(0 . -0.5) -5( g'-3 e'-\tweak extra-offset #'(0 . -0.4) -2 c'-\tweak extra-offset #'(0 . -0.4) -1 |
          <e'^\tweak extra-offset #'(0 . -0.7) -4 c'^\tweak extra-offset #'(0 . -0.7) -2>4)-. <g'^5 e'^3>-. <g'^\tweak extra-offset #'(0 . -0.7) -5 d'^\tweak extra-offset #'(0 . -0.7) -2>8( f' e' d' |
          c'4-\tweak extra-offset #'(0 . -0.4) -1)-. c'-\tweak extra-offset #'(0.5 . -0.7) -2-. c'-\tweak extra-offset #'(0.5 . -0.5) -1-. r |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <e^\tweak extra-offset #'(0.9 . -0.8) -3 c^\tweak extra-offset #'(0.9 . -0.6) -5>8 g^\tweak extra-offset #'(0 . -0.6) -1 <e c> g <e c> g <e c> g |
        <e c> g <e c> g <e c> g <e c> g |
        <f^\tweak extra-offset #'(0.5 . -0.4) -2 d^\tweak extra-offset #'(0.5 . -0.3) -4> g^\tweak extra-offset #'(0 . -0.4) -1 <f d> g <f d> g <f d> g |
        <e c> g <e c> g <e c> g <e c> g |
        <f c> a <f c> a <f c> a <f c> a |
        <e c> g <e c> g <e c> g <e c> g |
        <d-\tweak extra-offset #'(0.5 . 0.7) -3 b,-\tweak extra-offset #'(0.4 . 7.6) -5> g <d b,> g <e^\tweak extra-offset #'(0.6 . -0.6) -2 c^\tweak extra-offset #'(0.6 . -0.5) -4> g <e c> g |
        <g,-\tweak extra-offset #'(0.9 . 8.4) -5 b,-\tweak extra-offset #'(0.8 . 0.7) -3> d <g, b,> d <g, b,>4 r |
        } \repeat volta 2 { <g,^\tweak extra-offset #'(0.4 . -0.7) -5 d^\tweak extra-offset #'(0.5 . -0.9) -2>8 f^\tweak extra-offset #'(0.4 . -0.6) -1 <g, d> f <g, d> f <g, d> f |
        <g, c> e <g, c> e <g, c> e <g, c> e |
        <g, d> f <g, d> f <g, d> f <g, d> f |
        <e^\tweak extra-offset #'(0.5 . -1.0) -2 c^\tweak extra-offset #'(0.5 . -0.8) -4> g <e c> g <e c> g <e c> g |
        <f^\tweak extra-offset #'(0.6 . -0.5) -2 c^\tweak extra-offset #'(0.6 . -0.3) -5> a <f c> a <f c> a <f c> a |
        <e c_\tweak extra-offset #'(0 . -0.5) -5> g <e c> g <e c> g <e c> g |
        <g,^\tweak extra-offset #'(0.5 . -0.8) -5 c^\tweak extra-offset #'(0.6 . -0.9) -2> e <g, c> e <g,^\tweak extra-offset #'(0.6 . -0.6) -5 b,^\tweak extra-offset #'(0.6 . -0.8) -3> f <g, b,> f |
        <e c_\tweak extra-offset #'(0.4 . -0.2) -4> g <e c> g <e c>4 r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
