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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 33, page 17 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \raise #11.35 \with-dimensions #'(0 . 0) #'(-11.35 . 0) \fill-line { \line { \hspace #0.2 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 17
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.57\mm
  paper-height = 293.08\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 11.94\mm
  right-margin = 14.82\mm
  indent = 13.38\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "33." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.98) (alignment-distances . (9.62))) \euterpes-bars "40.88 55.08 89.26 103.49" \euterpes-places "10 11.8 13.8 15.7 17.7 19.7 21.7 23.6 25.4 27.5 29.4 31.4 33.3 35.3 37.3 38.9 | 42.6 45.8 49 52.2 | 57 59 60.9 62.9 64.9 66.7 68.7 70.6 72.7 74.9 76.9 78.9 81.1 83.1 85.1 87.2 | 91 94.2 97.5 100.6" c16^\tweak extra-offset #'(0 . -1.2) -1^( d e f g^\tweak extra-offset #'(0.4 . -0.5) -5 f e d c^\tweak extra-offset #'(0 . -1.6) -1 d e f g^\tweak extra-offset #'(0.4 . -0.4) -5 f e d |
        c4)-. <g e c'> <g e c'>2^> |
        g16-\tweak extra-offset #'(0 . -1.2) -1^( a b c' \stemUp d' c' b a g a b c' d' c' b a |
        \stemNeutral g4)-. <g d'^\tweak extra-offset #'(0 . -0.4) -4 b>-. <g d' b>2^> |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.96) (alignment-distances . (9.55))) \euterpes-bars "43.17 59.66 97.26 109.06" \euterpes-places "7.2 9.5 11.8 14 16.3 18.6 20.9 23.2 25.6 27.8 30.1 32.4 34.7 37.1 39.3 41.5 | 45.6 49.2 53 56.7 | 62.3 64.7 66.8 68.9 71.4 73.9 76 78.2 80.7 83 85.2 87.4 89.5 91.7 93.7 95.8 | 99.7 103.2 106.7" c'16-\tweak extra-offset #'(0 . -0.6) -1( d' e' f' g' f' e' d' c' d' e' f' g' f' e' d' |
        c'4)-. <g' e' c''>-. <g' e' c''>2^> |
        c''16-\tweak extra-offset #'(0.4 . -0.2) -5( b' a' g' f'-1 e'-3 d' c' g' f' e' d' c'-\tweak extra-offset #'(0 . -0.5) -1 b^\tweak extra-offset #'(0.4 . -1.5) -3 a^\tweak extra-offset #'(0.6 . -2.8) -2 b-\tweak extra-offset #'(0 . -2.4) -1 |
        c'4^\tweak extra-offset #'(0.5 . -0.6) -2)-. e'^\tweak extra-offset #'(0.5 . -0.2) -4-. c'2^\tweak extra-offset #'(0 . -1.9) -1^> |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.46) (alignment-distances . (9.61))) \euterpes-bars "33.11 58.12 84.18 110.63" \euterpes-places "10.4 12.4 14.5 16.4 18.6 20.8 22.8 25 27 30.4 | 35.3 37.4 39.5 41.7 43.8 46 47.9 49.9 52 55.6 | 60.4 62.5 64.8 66.9 69 71.2 73.4 75.5 77.6 81.3 | 86.6 89 91.1 93.1 95.2 97.4 99.5 101.6 104 107.8" <d'-\tweak extra-offset #'(0 . 1.2) -3 b-\tweak extra-offset #'(0 . 5.7) -1> <d'-\tweak extra-offset #'(0 . 1.5) -4 b-\tweak extra-offset #'(0 . 6.8) -2>4-. <d'-\tweak extra-offset #'(0 . 1.6) -3 b-\tweak extra-offset #'(0 . 7) -1>-. |
        <f'^\tweak extra-offset #'(0 . -0.8) -4 d'^\tweak extra-offset #'(0.4 . -0.9) -2>2( <g'^\tweak extra-offset #'(0 . -1.1) -5 b^\tweak extra-offset #'(0 . -1.0) -1>4)-. <f' d'>-. |
        <e'^3 c'^1>2 <e'^4 c'^2>4-. <e'^\tweak extra-offset #'(0 . -0.4) -3 c'^1>-. |
        <g'^\tweak extra-offset #'(0.4 . -1.1) -4 e'^\tweak extra-offset #'(0.4 . -1.1) -2>2( <e'-\tweak extra-offset #'(0 . 9.3) -1 c''-\tweak extra-offset #'(0 . 1.3) -5>4)-. <g'^\tweak extra-offset #'(0 . -0.5) -3 e'^\tweak extra-offset #'(0 . -0.4) -1>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.13) (alignment-distances . (9.23))) \euterpes-bars "37.67 70.68 91.56 109.15" \euterpes-places "7.1 9.9 12.7 15.4 18.4 21.1 23.9 26.6 29.6 34 | 40 43 45.7 48.5 51.3 54 56.9 59.5 62.5 66.9 | 73.8 78 82.2 87.3 | 95 99.5 104.2" <f'^\tweak extra-offset #'(0 . 0.4) -2 a'^\tweak extra-offset #'(0 . 0.4) -4>2 <f'-\tweak extra-offset #'(0 . 8.2) -1 a'-\tweak extra-offset #'(0 . 1.5) -3>4-. <f'^\tweak extra-offset #'(0 . 0) -2 a'^\tweak extra-offset #'(0 . -0.1) -4>-. |
        <f'^\tweak extra-offset #'(0 . -0.1) -1 a'^\tweak extra-offset #'(0 . -0.1) -3>-. <c''-\tweak extra-offset #'(0 . 1.8) -4 a'-\tweak extra-offset #'(0 . 9.1) -2>-\tweak extra-offset #'(0 . 0.4) \staccato <f'-\tweak extra-offset #'(0 . 8.1) -1 a'-\tweak extra-offset #'(0 . 1.9) -3>-. <f'-\tweak extra-offset #'(0 . 0.1) -5 c' a>-. |
        <g e'^4 c'>-. <g e'-\tweak extra-offset #'(0 . 0) -5 c'>-. <g f d'-\tweak extra-offset #'(0 . 1.5) -5 b>-. <g f d' b>-. |
        <g e c'^\tweak extra-offset #'(0 . 0.8) -5>-. <g e c'>-. <g e c'>2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,16^\tweak extra-offset #'(0 . -2.0) -5^\tweak extra-offset #'(-0.8 . -0.9) \f d,( e, f, g,-\tweak extra-offset #'(0 . -0.5) -1 f, e, d, c, d, e, f, g, f, e, d, |
        c,4^5)-. g,^1-. e,^\tweak extra-offset #'(0 . -0.4) -2-. c,^3-. |
        g,,16-\tweak extra-offset #'(0 . -0.7) -5( a,, b,, c, d,-\tweak extra-offset #'(0.5 . 0) -1 c, b,, a,, g,, a,, b,, c, d, c, b,, a,, |
        g,,4_\tweak extra-offset #'(0 . -0.4) -5)-. d,_\tweak extra-offset #'(0 . 1.9) -1_\tweak extra-offset #'(0.6 . 2.3) \staccato b,,_2-. g,,_\tweak extra-offset #'(0 . -0.7) -3-. |
        c,,16_5^( d,, e,, f,, g,, f,, e,, d,, c,, d,, e,, f,, g,, f,, e,, d,, |
        c,,4_\tweak extra-offset #'(0.4 . -0.4) -5)-. e,,_\tweak extra-offset #'(0 . -0.4) -4-. g,,_\tweak extra-offset #'(0 . -0.6) -2-. c,_\tweak extra-offset #'(0 . 0) -1-. |
        g,,_\tweak extra-offset #'(0 . -0.6) -5-. <g,, e, c,>-. <g,, f, d,>-. <g,, f, d,>-. |
        <e,^\tweak extra-offset #'(0.5 . -0.7) -2 c,^\tweak extra-offset #'(0.4 . -0.6) -4>-. g,-. <e, c,>2^> |
        } \repeat volta 2 { g,16-\tweak extra-offset #'(0 . -0.5) -5( a, b, c d c b, a, g,2) |
        g,16( a, b, c d c b, a, g,2) |
        c,16^\tweak extra-offset #'(0 . -2.2) -5( d, e, f, g, f, e, d, c,2) |
        c,16( d, e, f, g, f, e, d, c,2) |
        f,,16-\tweak extra-offset #'(0 . -0.9) -5( g,, a,, b,, c, b,, a,, g,, f,,2) |
        f,,16( g,, a,, b,, c, b,, a,, g,, f,,2) |
        g,,4_\tweak extra-offset #'(0 . -0.6) -3-. g,,_1-. g,,,-\tweak extra-offset #'(0 . -0.4) \staccato g,,-. |
        c,,_\tweak extra-offset #'(0 . -0.6) -5-. c,-. c,,2 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
