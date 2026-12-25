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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 42, page 21 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \raise #8.02 \with-dimensions #'(0 . 0) #'(-8.02 . 0) \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 21
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.53\mm
  paper-height = 293.02\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 10.33\mm
  right-margin = 15.83\mm
  indent = 12.95\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "42." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key f \major \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.09) (alignment-distances . (11.99))) \euterpes-bars "22.43 34.03 45.58 57.11 69.59 81.44 92.37 102.54" \euterpes-places "13.4 16.5 19.7 | 25 28.2 31.2 | 36.7 39.7 42.9 | 48.2 51.7 54.8 | 59.6 64.1 67.2 | 72.3 76.3 79.2 | 83.7 86.6 90.1 | 94.8 97.4 100.3" <c'^\tweak extra-offset #'(0.4 . -0.3) -4 a^\tweak extra-offset #'(0.5 . -0.2) -2>4(-._\tweak extra-offset #'(-2.1 . -1.0) \p-\tweak extra-offset #'(0 . 1.5) _\markup { \fontsize #1 \italic "dolce." } <c' a>-. <c' a>)-. |
        <c' a>2( <f a>4) |
        <c'^1 a'^5>( <g'-\tweak extra-offset #'(0.5 . 1.3) -5 bes-\tweak extra-offset #'(0 . 8.0) -2> <f'-\tweak extra-offset #'(0 . 1.2) -4 a-\tweak extra-offset #'(0 . 6.6) -1>) |
        <f'-\tweak extra-offset #'(0 . 1.5) -5 a-\tweak extra-offset #'(0 . 6.6) -1>2( <g e'>4) |
        <g'^\tweak extra-offset #'(0 . -0.4) -5 bes^2>( <g^\tweak extra-offset #'(0 . 0.4) -1 bes^3>) <g bes>-. |
        <f-\tweak extra-offset #'(0.5 . 6.5) -1 a-\tweak extra-offset #'(0.7 . 1.8) -2>( <f'-\tweak extra-offset #'(0 . 1.8) -5 a-\tweak extra-offset #'(0 . 7.1) -1>) <f' a>-. |
        <g^\tweak extra-offset #'(0 . -0.2) -1 e'^\tweak extra-offset #'(0 . -0.2) -4>-. <g-\tweak extra-offset #'(0 . 6.0) -1 e'-\tweak extra-offset #'(0 . 0.0) -5>( <f d'^\tweak extra-offset #'(0 . 0.8) -4> |
        <e c'>2.) |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.51) (alignment-distances . (11.77))) \euterpes-bars "26.20 38.20 50.15 61.57 73.76 85.56 98.53 109.98" \euterpes-places "15 19.2 23.5 | 29.1 32.3 35.5 | 41 44.3 47.5 | 52.8 56.3 59.2 | 64.3 67.4 71.1 | 76.1 79.1 83.1 | 88.9 91.7 95.9 | 101.5 104.2 107.1" <g^\tweak extra-offset #'(0 . 0.0) -1 e'^\tweak extra-offset #'(0 . 0) -4>4(-. <g e'>-. <g e'>)-. |
        <f'-\tweak extra-offset #'(0 . 1.1) -3 c'-\tweak extra-offset #'(0 . 6.7) -1>( <g'^\tweak extra-offset #'(0 . -1.1) -4 e'^\tweak extra-offset #'(0 . -1.2) -2> <f'-\tweak extra-offset #'(0 . 7.5) -1 a'-\tweak extra-offset #'(0 . 0.3) -3> |
        <g'-\tweak extra-offset #'(0 . 7.9) -2 bes'-\tweak extra-offset #'(0 . 0.9) -4>) <g' bes'>( <f' a'>) |
        <f'^\tweak extra-offset #'(0.4 . -0.7) -2 a'^\tweak extra-offset #'(0.4 . -0.7) -4>2( <g'^\tweak extra-offset #'(0 . -0.5) -3 e'^\tweak extra-offset #'(0 . -0.6) -1>4) |
        <f'^\tweak extra-offset #'(0 . -0.7) -2 a'^\tweak extra-offset #'(0 . -0.7) -4>( <g'^\tweak extra-offset #'(0 . -0.5) -3 c'^1> <f' a'> |
        <f'-\tweak extra-offset #'(0 . 8.1) -1 bes'-\tweak extra-offset #'(0 . 1.5) -3> <f' c'' a'> <f' d'' as'> |
        <f' c'' a'!>) <c'-\tweak extra-offset #'(0 . 7.7) -1 a'-\tweak extra-offset #'(0 . 1.3) -5>( <g'^\tweak extra-offset #'(0.4 . -0.9) -5 bes^\tweak extra-offset #'(0 . -1.5) -2> |
        <f'^\tweak extra-offset #'(0 . -0.4) -4 a^\tweak extra-offset #'(0 . -0.5) -1>2.) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \key f \major \repeat volta 2 { f,,4_5-.( a,,_4-. c,_2-.) |
          f,( f,,2) |
          f,4^1( e,^\tweak extra-offset #'(0 . -1.6) -3 f,^2) |
          c,( c2) |
          \voiceOne e,4( c) c-. |
          f,( c) c-. |
          \oneVoice <g,^\tweak extra-offset #'(0 . -0.1) -4 c^\tweak extra-offset #'(0 . -0.1) -1>-. <g, c>( <g,^3 b,^\tweak extra-offset #'(0.4 . -0.4) -2>) |
          c-\tweak extra-offset #'(0 . 0) -1( g, c,) |
          } \repeat volta 2 { <c_\tweak extra-offset #'(-0.5 . 0.9) -1 bes,!_\tweak extra-offset #'(-0.4 . 0.9) -2>(-\tweak extra-offset #'(0 . 0.4) \staccato <c bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <c bes,>)-\tweak extra-offset #'(0 . 0.6) \staccato |
          <c_\tweak extra-offset #'(-0.5 . 0.7) -1 a,_\tweak extra-offset #'(-0.4 . 0.7) -2>_( <g,_\tweak extra-offset #'(-0.4 . 0.3) -3 c> <f,_\tweak extra-offset #'(-0.4 . 0.5) -4 c> |
          <e,_\tweak extra-offset #'(-0.4 . -0.9) -5 c>) <e,_\tweak extra-offset #'(-0.4 . -0.9) -4 c>_( <f,_\tweak extra-offset #'(-0.4 . -0.3) -3 c>) |
          c,( c2) |
          f4-\tweak extra-offset #'(0 . -0.2) -1( e-\tweak extra-offset #'(0 . -1.6) -2 es-\tweak extra-offset #'(0 . -0.2) -3 |
          d^\tweak extra-offset #'(0 . -0.2) -1 c^\tweak extra-offset #'(0 . -0.3) -2 b,-\tweak extra-offset #'(0 . -0.4) -3 |
          c-\tweak extra-offset #'(0 . -0.4) -2) <f^\tweak extra-offset #'(0 . -0.4) -1 c^\tweak extra-offset #'(0 . -0.4) -4>( <e^\tweak extra-offset #'(0 . -0.3) -2 c^\tweak extra-offset #'(0 . -0.3) -3>) |
          f( c f,) |
          }
        }
        \new Voice {
          \repeat volta 2 { s2. |
          s |
          s |
          s |
          \voiceTwo e,_\tweak extra-offset #'(0 . -0.6) -4 |
          f,_3 |
          s |
          s |
          } \repeat volta 2 { s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.6) } }
  \midi { }
}
