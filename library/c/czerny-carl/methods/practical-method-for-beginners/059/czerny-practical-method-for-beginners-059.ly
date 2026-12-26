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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 59, pages 30 and 31 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \raise #10.82 \with-dimensions #'(0 . 0) #'(-10.82 . 0) \if \on-first-page \override #'(baseline-skip . 2.87) \column { \fill-line { \line { \hspace #0.26 \fontsize #-0.90 \line { "++)" "Also transpose a semitone lower." } } "" } \fill-line { \line { \hspace #0.00 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 30
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 217.39\mm
  paper-height = 293.22\mm
  top-margin = 6.11\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 10.00\mm
  outer-margin = 14.24\mm
  binding-offset = 0\mm
  indent = 13.98\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "59.⁺⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #0.49 \once \override Score.MetronomeMark.extra-offset = #'(-0.40 . 1.66) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.76) (alignment-distances . (9.76))) \euterpes-bars "55.71 103.38" \euterpes-places "11.11 13.99 16.77 19.66 22.44 25.17 28.06 30.84 33.54 36.42 39.35 41.99 44.67 47.6 50.44 53.12 | 58.7 61.44 64.34 67.13 69.78 72.62 75.42 78.26 81.06 83.81 86.56 89.3 91.95 94.79 97.59 100.24" \once \override DynamicLineSpanner.Y-offset = #-4.81 <d'-\tweak extra-offset #'(0 . 1.2) -3 b-\tweak extra-offset #'(0 . 6) -1>4-\tweak extra-offset #'(-2.0 . 0.5) \f <d'^\tweak extra-offset #'(0 . -0.6) -4 b^\tweak extra-offset #'(0 . -0.4) -2>8-. <d'^3 b^1>-. |
        <d'-\tweak extra-offset #'(0 . 1.1) -2 b-\tweak extra-offset #'(0 . 6) -1>4( <g' b>8) r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.10) (alignment-distances . (9.50))) \euterpes-bars "41.27 76.35 111.35" \euterpes-places "8.9 11.02 13.04 15.15 17.22 19.09 21.21 23.23 25.14 27.16 29.18 31.4 33.42 35.38 37.4 39.47 | 43.72 45.83 47.83 49.79 51.69 53.75 55.85 57.86 59.95 61.96 64.06 65.92 68.17 70.13 72.08 74.29 | 78.84 81.04 83.04 85.04 87.04 89.24 91.29 93.43 95.29 97.29 99.58 101.58 103.48 105.68 107.78 109.78" <fis'-4 d' c'>4 <fis' d' c'>8-. <fis' d' c'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g' d' b>4( <d'-\tweak extra-offset #'(0 . 1.2) -3 b-\tweak extra-offset #'(0 . 6.1) -2>) |
        <d'^\tweak extra-offset #'(0 . -0.4) -3 b^1> <d'-\tweak extra-offset #'(0 . 1.2) -4 b-\tweak extra-offset #'(0 . 7.9) -2>8-. <d'-\tweak extra-offset #'(0 . 1.4) -3 b-\tweak extra-offset #'(0 . 8) -1>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.71) (alignment-distances . (9.72))) \euterpes-bars "43.31 81.45 110.73" \euterpes-places "8.46 10.61 12.92 15.02 17.33 19.57 21.82 23.79 25.79 28.24 30.44 32.64 34.75 37.2 39.31 41.31 | 46.74 49 51.21 53.32 55.53 57.84 60.05 62.26 64.31 66.62 69.03 71.19 73.2 75.61 77.82 79.98 | 85.03 87.12 89.46 91.55 93.84 95.94 98.07 100.41 102.65 107.39" <d'-\tweak extra-offset #'(0 . 0.4) -2 b-\tweak extra-offset #'(0 . 5.4) -1>4( <g' b>8) r |
        <fis' d' c'>[-. <fis' d' c'>-. <fis' d' c'>-\tweak extra-offset #'(0 . 0.5) \staccato <fis' d' c'>]-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g' d' b>4 r |
        } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.69) (alignment-distances . (9.30))) \euterpes-bars "60.20 110.81" \euterpes-places "12.83 15.56 18.4 21.54 24.62 27.7 30.39 33.53 36.56 39.6 42.48 45.37 48.46 51.39 54.33 57.36 | 63.68 66.32 69.17 72.16 75.1 78.04 80.99 84.07 87.12 90.16 93.06 95.95 98.89 102.03 105.07 108.01" d'32 e' fis' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' fis' e' d' e' fis'-\tweak extra-offset #'(0.1 . 0) -3 \set stemRightBeamCount = #1 g'^\tweak extra-offset #'(0 . -0.1) -1 \set stemLeftBeamCount = #1 a' b' c'' d''-\tweak extra-offset #'(-0.4 . 0.0) -5 |
        g'^\tweak extra-offset #'(-0.4 . 0.0) -1 a'^2 b' \set stemRightBeamCount = #1 c'' \set stemLeftBeamCount = #1 d'' c'' b' a' g'-\tweak extra-offset #'(-0.3 . 0.2) -1 a'-\tweak extra-offset #'(0 . 0.2) -2 c''-\tweak extra-offset #'(0 . 0.2) -4 \set stemRightBeamCount = #1 b' \set stemLeftBeamCount = #1 a' g'-\tweak extra-offset #'(-0.2 . 0.3) -1 fis'-\tweak extra-offset #'(0.1 . 0.2) -3 e' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.31) (alignment-distances . (9.32))) \euterpes-bars "41.41 76.41 110.60" \euterpes-places "8.6 10.59 12.85 14.83 16.96 19.04 21.16 23.39 25.51 27.45 29.56 31.74 33.97 35.95 38.07 40.15 | 43.71 45.81 47.71 49.96 52.05 54.1 56.4 58.4 60.49 62.59 64.74 66.89 68.89 71.08 72.98 75.18 | 78.91 81.15 82.99 84.99 86.93 88.98 90.93 92.72 94.62 96.71 98.71 100.81 102.6 104.94 106.88 109.03" d' e' fis' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' fis' e' d' e' fis'^3 \set stemRightBeamCount = #1 g'^1 \set stemLeftBeamCount = #1 a' b' c'' d''-\tweak extra-offset #'(0 . -0.1) -5 |
        b'-\tweak extra-offset #'(-0.1 . -0.1) -3 a' b' \set stemRightBeamCount = #1 c'' \set stemLeftBeamCount = #1 d'' c'' b' a' g'^1 fis'-4 e' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 c'-\tweak extra-offset #'(0 . -0.2) -1 b-\tweak extra-offset #'(0 . -1.0) -3 a g |
        <d'^\tweak extra-offset #'(-0.4 . -0.3) -4 b^\tweak extra-offset #'(0 . -0.2) -2>4 <d'-\tweak extra-offset #'(-0.2 . 2.0) -3 b-\tweak extra-offset #'(-0.4 . 7.9) -1>8 <d'^\tweak extra-offset #'(0 . 0.0) -4 b^\tweak extra-offset #'(0 . 0.1) -2>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.38) (alignment-distances . (9.36))) \euterpes-bars "43.59 82.27 109.51" \euterpes-places "8.65 10.82 13.1 15.27 17.59 19.96 22.19 24.46 26.48 28.79 31.07 33.24 35.41 37.63 40.01 42.03 | 47.21 49.61 51.75 53.9 56.14 58.44 60.58 62.78 65.02 67.23 69.47 71.77 73.86 76.11 78.45 80.65 | 85.4 87.68 89.76 91.88 94.2 96.44 98.66 100.99 103.21 107.3" <d'-\tweak extra-offset #'(0 . 0.5) -2 b-\tweak extra-offset #'(-0.4 . 5.5) -1>4( <g' b>8) r |
        <fis'-\tweak extra-offset #'(-0.1 . -0.1) -4 d' c'>[-\tweak extra-offset #'(0 . 0.5) \staccato <fis' d' c'>-. <fis' d' c'>-. <fis' d' c'>]-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g'^\tweak extra-offset #'(-0.1 . -0.1) -5 d' b>4-. r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,32-5 a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d^1 c b, a, g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, |
        g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, d b,-3 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 a,^4 d g,-5 d |
        a,-4 d b,-3 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 c-2 d b, d a, d c-2 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 b, d a, d |
        g,-5 a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, |
        g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, |
        g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, d b,-\tweak extra-offset #'(0 . -0.4) -3 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 a,-\tweak extra-offset #'(0.1 . -0.1) -4 d g,-\tweak extra-offset #'(0 . 0.0) -5 d |
        a,-\tweak extra-offset #'(0 . -0.1) -4 d b, \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 c d b, d a, d c-\tweak extra-offset #'(0 . -0.3) -2 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 b, d a,-\tweak extra-offset #'(0 . -0.2) -4 d |
        g,-\tweak extra-offset #'(-0.1 . 0.0) -5 b,^\tweak extra-offset #'(0 . -0.1) -3 d-\tweak extra-offset #'(-0.3 . 0.1) -1 \set stemRightBeamCount = #1 b, \set stemLeftBeamCount = #1 g, b, d b, g,8 r |
        } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #3.83 \stemUp \stemDown <fis, d, c a,>2^\tweak extra-offset #'(3.1 . -1.4) \f \stemNeutral \stemNeutral |
        <g, d, b,> |
        <fis, d, c a,> |
        <g,^\tweak extra-offset #'(0.1 . -0.4) -2 b,^\tweak extra-offset #'(-0.1 . -0.5) -1> |
        g,32^\tweak extra-offset #'(0 . 0.0) -5 a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, |
        g, a, b, \set stemRightBeamCount = #1 c \set stemLeftBeamCount = #1 d c b, a, g, d b,-\tweak extra-offset #'(0 . -0.2) -3 \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 a,^\tweak extra-offset #'(0 . 0) -4 d g,-\tweak extra-offset #'(-0.1 . -0.1) -5 d |
        a, d b, \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 a, d b, d c d b, \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 c d a,-\tweak extra-offset #'(-0.2 . -0.2) -4 d |
        g,-\tweak extra-offset #'(0 . 0.0) -5 b,-\tweak extra-offset #'(0 . -0.1) -3 d-\tweak extra-offset #'(-0.1 . 0.2) -1 \set stemRightBeamCount = #1 b, \set stemLeftBeamCount = #1 g, b, d b, g,8 r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
