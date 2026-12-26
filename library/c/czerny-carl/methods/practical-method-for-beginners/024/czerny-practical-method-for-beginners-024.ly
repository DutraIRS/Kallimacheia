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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 24, page 13 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.32)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 13
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.45\mm
  paper-height = 292.91\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 13.63\mm
  right-margin = 14.22\mm
  indent = 13.29\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "24." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.85) (alignment-distances . (8.11))) \euterpes-bars "27.64 48.55 69.34 83.33 104.48" \euterpes-places "10.1 13 15.8 18.6 21.5 24.4 | 30.2 33.2 36.3 39.4 42.5 45.6 | 51.9 54.4 57.2 60.2 63.3 66.5 | 72 77.8 | 86 88.9 92.1 95 98.1 101.3" <e'-\tweak extra-offset #'(0 . 0.7) -3 c'-\tweak extra-offset #'(0 . 6.9) -1>8( <f' d'> <g' e'>) <g'^\tweak extra-offset #'(0 . -0.3) -4 e'^\tweak extra-offset #'(0 . -0.2) -2>-. <g' e'>-. <g' e'>-. |
        <e' c'>( <f' d'> <g' e'>) <g'-\tweak extra-offset #'(0 . 1.3) -4 e'-\tweak extra-offset #'(0 . 7.5) -2>-. <g' e'>-. <g' e'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <f'^\tweak extra-offset #'(-0.4 . 0.0) -1 a'^\tweak extra-offset #'(-0.5 . -0.1) -3>( <g' b'> <c'' a'>) <c'' a'>( <g' b'> <f' a'>) |
        <g'^\tweak extra-offset #'(0 . -0.2) -4 e'^\tweak extra-offset #'(0 . -0.2) -2>4.( <e'-\tweak extra-offset #'(0 . 1.6) -3 c'-\tweak extra-offset #'(0 . 6.8) -1>) |
        <e' c'>8( <f' d'> <g' e'>) <g'^\tweak extra-offset #'(0 . 0.2) -4 e'^\tweak extra-offset #'(0 . 0.4) -2>-. <g' e'>-. <g' e'>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.61) (alignment-distances . (8.35))) \euterpes-bars "25.23 47.28 65.25 89.92 112.47" \euterpes-places "6.2 9.3 12.3 15.4 18.6 21.8 | 28.5 31.5 34.6 38 40.9 44.1 | 50.9 53.7 56.9 59.9 | 70.5 73.8 76.9 80.2 83.5 86.7 | 92.3 95.5 98.7 102.1 105.2 108.5" <e' c'>( <f' d'> <g' e'>) <g' e'>-. <g' e'>-. <g' e'>-. |
        <f'^\tweak extra-offset #'(0 . -1.0) -3 d'^\tweak extra-offset #'(-0.5 . -1.0) -1>( g'^\tweak extra-offset #'(0 . -1.3) -4 f') <e'^\tweak extra-offset #'(-0.4 . -0.7) -2 c'^\tweak extra-offset #'(-0.6 . -0.7) -1>( g'^\tweak extra-offset #'(0.1 . -0.5) -4 e'^\tweak extra-offset #'(0 . -0.9) -2) |
        d'^\tweak extra-offset #'(-0.4 . -0.4) -1-. d'^\tweak extra-offset #'(0 . -0.4) -3-. d'^\tweak extra-offset #'(0 . -0.4) -2-. d'4.^\tweak extra-offset #'(-0.2 . -0.3) -1 |
        } \repeat volta 2 { <d'^\tweak extra-offset #'(0.1 . -0.6) -2 b^\tweak extra-offset #'(0 . -0.5) -1>8-. g'^5-. g'^4-. <d'^\tweak extra-offset #'(0 . -0.5) -2 b^\tweak extra-offset #'(-0.4 . -0.4) -1>-. g'^\tweak extra-offset #'(-0.4 . -0.2) -5-. g'^\tweak extra-offset #'(0 . 0.0) -4-. |
        <e'^\tweak extra-offset #'(0 . -0.2) -2 c'^1>-. g'^4-. g'^3-. <e' c'>-. g'-. g'-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.05) (alignment-distances . (8.38))) \euterpes-bars "22.48 41.12 60.34 77.79 96.23 111.07" \euterpes-places "6.3 9 11.6 14.4 17.1 19.7 | 24.9 27.5 30.1 32.8 35.6 38.2 | 44.4 47 49.7 52.5 55 57.7 | 62.7 65.1 67.7 70.4 72.8 75.3 | 81 83.5 86 88.7 91 93.6 | 98.6 101 103.4 106.2" <f'-\tweak extra-offset #'(-0.1 . 0.8) -2 d'-\tweak extra-offset #'(0 . 6.5) -1>-. g'-\tweak extra-offset #'(-0.1 . -0.4) -4-. g'-\tweak extra-offset #'(-0.1 . -0.4) -3-. <f' d'>-. g'-. g'-. |
        <e'^\tweak extra-offset #'(-0.4 . -0.6) -2 c'^\tweak extra-offset #'(-0.5 . -0.5) -1>-. g'^\tweak extra-offset #'(0 . -0.4) -4-. g'^\tweak extra-offset #'(0 . -0.3) -3-. <g'^\tweak extra-offset #'(-0.1 . -0.3) -2 e'^\tweak extra-offset #'(-0.2 . -0.2) -1>-. c''^\tweak extra-offset #'(0 . -0.4) -5-. c''^\tweak extra-offset #'(0 . -0.4) -4-. |
        <c''-\tweak extra-offset #'(-0.2 . 0.9) -5 a'-\tweak extra-offset #'(-0.2 . 8.4) -3>( <g' b'> <f' a'>) <c'' a'>( <g' b'> <f' a'>) |
        <g'-\tweak extra-offset #'(-0.2 . 0.8) -5 e'-\tweak extra-offset #'(-0.2 . 7.4) -3>( <f' d'> <e' c'>) <g' e'>( <f' d'> <e' c'>) |
        <f'-\tweak extra-offset #'(-0.1 . 0.4) -3 d'-\tweak extra-offset #'(-0.3 . 6.4) -1>( a'-\tweak extra-offset #'(0 . -0.3) -5 g'-\tweak extra-offset #'(0 . -0.9) -4 f' e' d'-\tweak extra-offset #'(-0.1 . -0.3) -1 |
        c'-\tweak extra-offset #'(0 . -0.2) -2)-. c'-\tweak extra-offset #'(0 . -0.2) -1-. e'-\tweak extra-offset #'(0 . 0.0) -4-. c'4.-\tweak extra-offset #'(0 . -0.2) -2-. |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef treble \repeat volta 2 { <g^\tweak extra-offset #'(-1.7 . -3.7) -1 e_\tweak extra-offset #'(-1.4 . 2.0) -3 c_\tweak extra-offset #'(-1.4 . 2.0) -5>2. |
          <g e c> |
          <f_\tweak extra-offset #'(-1.7 . 2.4) -2 c_\tweak extra-offset #'(-1.8 . 2.3) -5 a^\tweak extra-offset #'(-1.9 . -3.3) -1> |
          <g e c> |
          <g e c> |
          <g e c> |
          <g^\tweak extra-offset #'(-1.6 . -3.9) -1 d_\tweak extra-offset #'(-1.7 . 2.1) -3 b,_\tweak extra-offset #'(-1.3 . 2.1) -5>4. <g^\tweak extra-offset #'(-2.1 . -3.7) -1 e_\tweak extra-offset #'(-1.9 . 2.1) -2 c_\tweak extra-offset #'(-2.0 . 2.2) -4> |
          <g,_\tweak extra-offset #'(-1.8 . 2.3) -5 d^\tweak extra-offset #'(-2.0 . -5.3) -1 b,_\tweak extra-offset #'(-1.8 . 2.1) -3>2. |
          } \repeat volta 2 { g4.^\tweak extra-offset #'(-0.1 . -0.4) -1 g^\tweak extra-offset #'(0 . -0.4) -2 |
          <g^\tweak extra-offset #'(0 . -1.6) -1 c^\tweak extra-offset #'(0 . -1.4) -4> <g c> |
          <g^\tweak extra-offset #'(0 . -1.9) -1 b,^\tweak extra-offset #'(-0.1 . -1.8) -5> <g b,> |
          <g^\tweak extra-offset #'(-0.4 . -1.9) -1 c^\tweak extra-offset #'(0 . -1.7) -4>2. |
          <f_\tweak extra-offset #'(-1.7 . 2.2) -2 c_\tweak extra-offset #'(-0.3 . 2.4) -5 a^\tweak extra-offset #'(-1.8 . -3.4) -1>4. <f c a> |
          <g e c> <g e c> |
          <g,_\tweak extra-offset #'(-1.7 . 2.2) -5 f^\tweak extra-offset #'(-1.8 . -4.3) -1 b,_\tweak extra-offset #'(-1.6 . 2.1) -3> <g, f b,> |
          <e^\tweak extra-offset #'(0 . -2.0) -1 c^\tweak extra-offset #'(0 . -2.2) -2> <e c> |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
