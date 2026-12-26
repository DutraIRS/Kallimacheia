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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 84, page 47 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.49)

\paper {
  oddFooterMarkup = \markup \raise #7.56 \with-dimensions #'(0 . 0) #'(-7.56 . 0) \override #'(baseline-skip . 3.11) \column { \fill-line { \line { \hspace #0.00 \bold \fontsize #-2.50 "11038" } "" } \fill-line { \line { \hspace #0.05 \fontsize #0.38 \line { "+)" "Also transpose a semitone higher and lower." } } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 47
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.67\mm
  paper-height = 293.21\mm
  top-margin = 10.01\mm
  bottom-margin = 3\mm
  left-margin = 8.56\mm
  right-margin = 16.69\mm
  indent = 16.77\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "84.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.11 \once \override Score.MetronomeMark.extra-offset = #'(-0.35 . 2.35) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.15) (alignment-distances . (9.87))) \euterpes-bars "33.06 57.98 82.44 103.58" \euterpes-places "9.8 11.6 13.75 16.4 18.3 20 22 24.1 25.9 27.5 29.5 31.3 | 34.8 36.7 38.8 41.3 43.4 45 46.9 48.8 50.6 52.5 54.4 56.1 | 59.8 61.6 63.5 66 67.9 69.7 71.6 73.6 75.4 77.3 79.1 81 | 84.2 86.2 88.1 91 92.9 94.6 96.6 100.2" \once \omit TupletBracket \tuplet 3/2 { c8_1(-\tweak extra-offset #'(-2.1 . 0.9) \f[ e_2 g] } \once \omit TupletBracket \tuplet 3/2 { c'-\tweak extra-offset #'(0 . -1.1) -1[ e'-2 g'-3] } \once \omit TupletBracket \tuplet 3/2 { c''-5[ g' e'] } \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 1.9) -1[ g_3 e_2)] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d_1([ g_2 b_\tweak extra-offset #'(0 . 0.8) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(-0.4 . -0.3) -1[ g'-2 b'-\tweak extra-offset #'(0 . -1.2) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''-5[ b' g'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -0.4) -1[ b-\tweak extra-offset #'(0 . -2.0) -4 g-\tweak extra-offset #'(0 . -2.5) -2)] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e_1([ g_2 c'_\tweak extra-offset #'(0 . 0.7) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-1[ g' c''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e''[ c'' g'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-\tweak extra-offset #'(-0.4 . -0.3) -1[ c'-\tweak extra-offset #'(0 . -1.5) -4 g-\tweak extra-offset #'(0 . -2.6) -2] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d_1[ g b_\tweak extra-offset #'(0 . 1.2) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(-0.4 . -0.6) -1[ g' b'] } d''2) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.60) (alignment-distances . (9.33))) \euterpes-bars "34.75 64.35 92.36 112.36" \euterpes-places "7.79 10.04 12.34 14.74 16.94 19.04 21.29 23.64 25.89 28.24 30.44 32.79 | 37.09 39.29 41.59 44.69 46.79 49.19 51.54 53.69 55.84 58.29 60.44 62.7 | 66.29 68.64 70.99 73.14 75.14 77.44 79.79 81.89 84.09 86.29 88.34 90.64 | 94.79 96.99 98.99 101.49 103.64 105.79 107.74" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemDown f8-\tweak extra-offset #'(-0.2 . -3.1) -1([ b-\tweak extra-offset #'(0 . -2.2) -2 d'-\tweak extra-offset #'(0.1 . -0.4) -4] \stemNeutral } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-\tweak extra-offset #'(-0.2 . 0.0) -1[ b' d''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f''[ d'' b'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-1[ d'-\tweak extra-offset #'(0 . 0.0) -4 b-\tweak extra-offset #'(0.1 . -1.1) -2)] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e_1([ g_\tweak extra-offset #'(0.1 . 0.0) -2 c'_\tweak extra-offset #'(0 . 1.8) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ g' c''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e''-\tweak extra-offset #'(0 . 0.0) -5[ c''-\tweak extra-offset #'(-0.1 . 0.0) -3 g'-\tweak extra-offset #'(-0.2 . 0.0) -1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e''[ c'' g')] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''-\tweak extra-offset #'(0.1 . 0.0) -5([ a' f'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''[ a' f'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'-\tweak extra-offset #'(-0.1 . 0.0) -4[ f' d'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'[ f' d'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c''-\tweak extra-offset #'(-0.2 . -0.5) -5[ g'-\tweak extra-offset #'(-0.2 . -0.4) -3 e'-\tweak extra-offset #'(0 . -0.6) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 1.5) -1[ g_\tweak extra-offset #'(-0.2 . -0.3) -3 e_\tweak extra-offset #'(0.4 . -0.6) -2] } c2) |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.72) (alignment-distances . (10.86))) \euterpes-bars "33.43 59.98 86.37 112.70" \euterpes-places "8.95 10.85 12.95 15.65 17.85 19.6 21.75 23.75 25.95 27.9 29.9 31.85 | 35.4 37.5 39.65 42.25 44.25 46.2 48.35 50.4 52.45 54.84 56.4 58.45 | 62.24 64.1 66.25 68.95 71 72.9 75.1 77.1 79.1 81.19 83.15 85.05 | 88.75 90.9 92.95 95 97.15 99.2 101.1 103.35 105.15 107.34 109.3 111.15" <f'^\tweak extra-offset #'(0.4 . 0.0) -4 d'^\tweak extra-offset #'(0.5 . 0.0) -2>2-\tweak extra-offset #'(-0.9 . -1.1) \f <f' d'>4-. <f' d'>-. |
          <e' c'>2. <g'^\tweak extra-offset #'(-0.1 . 0.0) -5 e'^\tweak extra-offset #'(-0.1 . 0.0) -3>4-. |
          <f' d'>-. <f' d'>-. <f' d'>-. <f' d'>-. |
          \once \omit TupletBracket \tuplet 3/2 { e'8-\tweak extra-offset #'(0 . -0.4) -3([ g'-\tweak extra-offset #'(0 . -0.4) -5 e'-3] } \once \omit TupletBracket \tuplet 3/2 { c'-\tweak extra-offset #'(-0.4 . -1.6) -1[ e'-\tweak extra-offset #'(0 . -0.5) -4 c'-\tweak extra-offset #'(0 . -1.4) -2] } \once \omit TupletBracket \tuplet 3/2 { g_1[ c'_\tweak extra-offset #'(0 . 1.4) -5 g_\tweak extra-offset #'(0 . -0.7) -2] } \once \omit TupletBracket \tuplet 3/2 { e_\tweak extra-offset #'(-0.3 . -0.8) -1[ g_\tweak extra-offset #'(0 . -0.4) -4 e_\tweak extra-offset #'(0 . -0.9) -2)] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.14) (alignment-distances . (9.95))) \euterpes-bars "32.54 60.48 90.83 111.43" \euterpes-places "7.09 9.05 11.3 13.3 15.3 17.3 19.5 21.6 23.6 26.5 28.3 30.5 | 34.4 36.5 38.5 41.1 43.2 45.2 47.39 49.4 52.4 54.6 56.6 58.6 | 63.49 66.9 69.1 71.3 73.3 75.7 78.1 80.2 82.2 84.4 86.6 88.8 | 93 95 97 99.3 101.4 103.6 105.95" \once \omit TupletBracket \tuplet 3/2 { c_\tweak extra-offset #'(-0.2 . 0.0) -1(-\tweak extra-offset #'(-2.9 . 0.5) \ff[ e_2 g_3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 2.0) -5[ g_2 c'_\tweak extra-offset #'(0 . 1.8) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e_1[ g_2 c'_\tweak extra-offset #'(0 . 1.8) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-5[ c'-2 e'-\tweak extra-offset #'(0 . -1.2) -4)] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d_1([ f_2 a_\tweak extra-offset #'(0 . 0.9) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-5[ a-\tweak extra-offset #'(0 . -2.0) -2 d'-4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a-\tweak extra-offset #'(-0.4 . -2.1) -1[ c'-\tweak extra-offset #'(0 . -1.0) -2 es'-3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'[ es'-2 a'-4)] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(-0.2 . -1.5) -3([ e'!-1 c''-\tweak extra-offset #'(0 . -0.5) -5] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-3[ e'-2 c'-\tweak extra-offset #'(-0.4 . -1.3) -1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-4[ d' g'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'[ d' b^\tweak extra-offset #'(0 . -1.3) -1] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'-\tweak extra-offset #'(0 . -1.3) -2[ g'-\tweak extra-offset #'(0 . -0.5) -5 e'-\tweak extra-offset #'(0 . -0.5) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 1.4) -2[ g_1 e_\tweak extra-offset #'(0 . -0.6) -4] } c2_\tweak extra-offset #'(0 . -0.7) -2) |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { <e,-\tweak extra-offset #'(-1.3 . -2.4) -2 c,-\tweak extra-offset #'(-1.6 . 1.9) -4>4^( g, <e, c,> g, |
        <d, b,,> g, <d, b,,> g,) |
        <e, c,>( g, <e, c,> g, |
        g,,-.) g,-. d,-. b,,-. |
        g,,( b,, d, g,) |
        c,^\tweak extra-offset #'(0 . -2.0) -5( e, g, c |
        f,-\tweak extra-offset #'(0 . -0.8) -2-.) d,-\tweak extra-offset #'(-0.1 . -0.5) -4-. g,-. g,,-. |
        c,1 |
        } \repeat volta 2 { \once \omit TupletBracket \tuplet 3/2 { g,,8_5([ b,,_4 d,_\tweak extra-offset #'(0 . 1.0) -2] } \once \omit TupletBracket \tuplet 3/2 { g,^1[ b,^4 d^2] } \once \omit TupletBracket \tuplet 3/2 { g^1[ d^\tweak extra-offset #'(0.4 . 0.0) -2 b,^4] } \once \omit TupletBracket \tuplet 3/2 { g,^\tweak extra-offset #'(-0.4 . 0.0) -1[ d,^\tweak extra-offset #'(0 . -1.1) -2 b,,^\tweak extra-offset #'(0 . -2.2) -4)] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,,_5([ c,_\tweak extra-offset #'(0 . 0.9) -3 e,_\tweak extra-offset #'(0 . 2.0) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,^1[ c^3 e^\tweak extra-offset #'(0 . -1.0) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g^1[ e^\tweak extra-offset #'(0.4 . -0.5) -2 c^\tweak extra-offset #'(0 . -1.2) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,^\tweak extra-offset #'(-0.4 . 0.0) -1[ e,^\tweak extra-offset #'(0 . -2.3) -2 c,^\tweak extra-offset #'(0 . -2.0) -3)] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,,_\tweak extra-offset #'(0 . -0.4) -5([ b,,_4 d,_\tweak extra-offset #'(0 . 0.6) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,^\tweak extra-offset #'(-0.4 . -0.3) -1[ b,^4 d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g[ d b,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ d, b,,^\tweak extra-offset #'(0 . -2.8) -4] } |
        c,1^\tweak extra-offset #'(0 . -2.5) -3) |
        <c,-\tweak extra-offset #'(-1.8 . -4.9) -1 g,,-\tweak extra-offset #'(-1.6 . -5.0) -3 e,,-\tweak extra-offset #'(-1.6 . 1.3) -5>1^( |
        <d, a,, f,,_4>2) <es, c, fis,,_\tweak extra-offset #'(0 . 0.0) -5>^( |
        <e,! c, g,,_\tweak extra-offset #'(-0.4 . 0.0) -5>) <f,! d, g,,>^( |
        <e,-\tweak extra-offset #'(-0.6 . 0.5) -1 c,-\tweak extra-offset #'(-0.4 . 5.3) -3>1) |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
