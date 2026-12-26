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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 67, pages 36 and 37 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.69)

\paper {
  oddFooterMarkup = \markup \raise #10.70 \with-dimensions #'(0 . 0) #'(-10.70 . 0) \if \on-first-page \override #'(baseline-skip . 3.91) \column { \fill-line { \line { \hspace #2.63 \fontsize #-0.07 \line { "+)" "Also a semitone lower." } } "" } \fill-line { \line { \hspace #-0.45 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 36
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 221.39\mm
  paper-height = 293.02\mm
  top-margin = 8.60\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 14.40\mm
  outer-margin = 12.37\mm
  binding-offset = 0\mm
  indent = 12.02\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "67.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #1.09 \once \override Score.MetronomeMark.extra-offset = #'(0.66 . 1.22) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.89) (alignment-distances . (10.07))) \euterpes-bars "42.99 76.27 109.82" \euterpes-places "12.3 15.1 17.7 20.09 22.79 25.4 28 30.85 33.44 35.89 38.48 40.99 | 45.48 48.19 50.83 53.38 55.93 58.43 61.09 63.67 66.28 68.77 71.52 74.22 | 78.97 81.57 84.31 86.91 89.72 92.36 94.85 97.26 99.85 102.26 104.75 107.15" <c'-\tweak extra-offset #'(0 . 1.1) -3 a-\tweak extra-offset #'(0 . 5.9) -1>4-.-\tweak extra-offset #'(-0.6 . 1.0) \p <c' a>-. <c' a>-. |
        <c'-\tweak extra-offset #'(0 . 0.0) -2 a>2( <f'-\tweak extra-offset #'(0 . 0.1) -4 a>4)-\tweak extra-offset #'(0.21 . -0.25) _\markup { \fontsize #1.63 \italic "cresc." } |
        <c' a'-\tweak extra-offset #'(0 . 0.4) -5>-\tweak extra-offset #'(0 . 0.7) \staccato <c' a'>-\tweak extra-offset #'(0 . 0.7) \staccato <c' a'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.81) (alignment-distances . (9.38))) \euterpes-bars "30.23 49.41 69.81 90.34 115.58" \euterpes-places "8.69 10.7 12.5 14.5 16.3 18.05 20 21.7 23.6 25.5 27.2 29 | 31.8 33.6 35.3 37.2 39.2 42.2 44.7 47.4 | 51.4 52.85 54.6 56.5 58.5 62.7 65.25 67.8 | 72.1 73.9 75.95 77.75 79.55 82.8 85.4 88 | 92.55 94.47 96.18 97.85 99.76 101.99 105.51 107.48 109.09 112.8" <c' a'>2( <f'-4 a>4) |
        <c''^5 a'^3>4.-\tweak extra-offset #'(-0.3 . -0.1) \f <c''^\tweak extra-offset #'(0 . 0.4) -4 a'^2>8-. <c''^3 a'^1>-. <c''^4 a'^2>-. |
        <g'^1 bes'^3>4. <g'^2 bes'^4>8-. <g'^1 bes'^3>-. <g'^2 bes'^\tweak extra-offset #'(-0.4 . 0.2) -4>-. |
        <f'-\tweak extra-offset #'(0 . 7.8) -1 a'-\tweak extra-offset #'(0 . 1.7) -3>4. <c''-\tweak extra-offset #'(0 . 1.9) -5 a'-\tweak extra-offset #'(0 . 9.5) -3>8-\tweak extra-offset #'(0 . 0.5) \staccato <g' bes'>-\tweak extra-offset #'(0 . 0.4) \staccato <f' a'>-. |
        <g'^4 e'^2>4 r r |
        } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.21) (alignment-distances . (10.24))) \euterpes-bars "42.50 79.07 116.37" \euterpes-places "10.53 13.22 15.73 18.33 20.58 23.33 25.87 28.63 31.68 34.58 37.37 40.17 | 44.76 47.88 50.83 53.63 56.52 59.57 62.47 65.27 67.98 70.87 73.88 76.78 | 81.53 84.53 87.23 89.98 92.93 95.98 98.92 101.83 104.62 107.62 110.41 113.53" \once \override DynamicLineSpanner.Y-offset = #-4.61 <g'-\tweak extra-offset #'(0 . 1.2) -3 e'-\tweak extra-offset #'(-0.1 . 7.3) -1>-.-\tweak extra-offset #'(-2.1 . 1.0) \f <g' e'>-. <g' e'>-. |
        <g'^\tweak extra-offset #'(0 . -0.5) -3 e'^\tweak extra-offset #'(-0.2 . -0.4) -1>2( <g'-\tweak extra-offset #'(0.1 . 8.8) -2 bes'!-\tweak extra-offset #'(-0.1 . 1.9) -4>4) |
        <f'-\tweak extra-offset #'(0 . 8.5) -1 a'-\tweak extra-offset #'(0.1 . 1.7) -3>-\tweak extra-offset #'(0 . 0.4) \staccato <f' a'>-\tweak extra-offset #'(0 . 0.5) \staccato <f' a'>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.99) (alignment-distances . (9.49))) \euterpes-bars "31.6 51.2 71.3 94.0 116.3" \euterpes-places "9.14 11.25 13.25 15.17 16.99 18.74 19.28 21.12 24.32 24.88 28.15 28.81 | 33.25 33.6 35.47 38.72 39.57 43.44 46.23 49.09 | 52.89 55.07 55.72 58.98 59.67 63.31 66.03 68.92 | 72.95 74.87 76.58 78.44 80.34 83.5 87.18 91.02 | 95.91 97.84 99.76 101.54 102.14 105.28 105.83 107.7 110.66 111.28" <f'^\tweak extra-offset #'(-0.2 . -0.4) -1 a'^\tweak extra-offset #'(0.1 . -0.4) -3>2( <c''^\tweak extra-offset #'(0 . 0.1) -4 a'^\tweak extra-offset #'(0.1 . 0.1) -2>4) |
        <g'^\tweak extra-offset #'(-0.3 . -0.1) -1 bes'^\tweak extra-offset #'(-0.2 . -0.2) -3>4. <g' e''-\tweak extra-offset #'(0 . 0.2) -5 bes'>8-. <g' e'' bes'>-. <g' e'' bes'>-. |
        <f'' c'' a'>4. <f' c' a'-\tweak extra-offset #'(-0.1 . 0.4) -4>8-\tweak extra-offset #'(0 . 0.6) \staccato <f' c' a'>-\tweak extra-offset #'(0 . 0.7) \staccato <f' c' a'>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <g' e' c' bes'>4. <g e' c' bes>8-\tweak extra-offset #'(0 . 0.4) \staccato <g e' c' bes>-. <g e' c' bes>-. |
        <f' c' a>4 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \key f \major \repeat volta 2 { f,16-\tweak extra-offset #'(0 . -0.3) -2 g,-\tweak extra-offset #'(0 . 0.2) -1 f, g, f, g, f, g, f, g, f, g, |
          f, g, f, g, f, g, f, g, f, g, f, g, |
          f, g, f, g, f, g, f, g, f, g, f, g, |
          f, g, f, g, f, g, f, g, f, g, f, g, |
          f,( g, f, g, f,8)-. r r4 |
          c,16_\tweak extra-offset #'(-0.4 . -0.9) -2( d,_\tweak extra-offset #'(0 . 1.3) -1 c, d, c,8)-. r r4 |
          f,,16_\tweak extra-offset #'(0 . 0.8) -3( g,,_2 f,, g,, f,,8)-. r r4 |
          c,,16_\tweak extra-offset #'(0 . -0.8) -5( d,, e,, f,, g,,_\tweak extra-offset #'(0 . -0.6) -1 a,,_\tweak extra-offset #'(-0.1 . -0.4) -3 b,,! c, c,,8) r |
          } \repeat volta 2 { c16-\tweak extra-offset #'(0.3 . -0.4) -2 d-\tweak extra-offset #'(-0.1 . -0.3) -1 c d c d c d c d c d |
          c d c d c d c d c d c d |
          c d c d c d c d c d c d |
          c d c d c d c d c d c d |
          c( d c d c8)-\tweak extra-offset #'(0 . 0.5) \staccato r r4 |
          f,16-\tweak extra-offset #'(0.1 . -1.8) -2( g,-\tweak extra-offset #'(0 . -0.3) -1 f, g, f,8)-. r r4 |
          c,16_\tweak extra-offset #'(0 . 0.9) -3( d,_\tweak extra-offset #'(0.1 . 1.5) -2 c, d, c,8)-. r r4 |
          \stemUp f,,16_\tweak extra-offset #'(0.1 . 0) -5( g,, a,, bes,, c,_\tweak extra-offset #'(0 . 1.0) -1 d,_\tweak extra-offset #'(0.1 . 1.3) -3 e, f, f,,8) r \stemNeutral |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
