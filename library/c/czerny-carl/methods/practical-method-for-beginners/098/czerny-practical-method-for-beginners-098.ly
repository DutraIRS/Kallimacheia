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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 98, page 55 of the print, 5 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.89)

\paper {
  oddFooterMarkup = \markup \raise #7.46 \with-dimensions #'(0 . 0) #'(-7.46 . 0) \override #'(baseline-skip . 2.83) \column { \fill-line { \line { \hspace #-0.15 \bold \fontsize #-2.50 "11038" } "" } \fill-line { \line { \hspace #-0.87 \fontsize #0.08 \line { "+)" "Also transpose a semitone higher and lower." } } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 55
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.47\mm
  paper-height = 292.93\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 9.40\mm
  right-margin = 16.59\mm
  indent = 14.39\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "98.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 2/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.67 \once \override Score.MetronomeMark.extra-offset = #'(-0.65 . 0.02) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.11) (alignment-distances . (11.32))) \euterpes-bars "40.96 74.39 107.40" \euterpes-places "10 11.7 13.7 15.6 17.6 19.5 21.6 23.3 25.5 27.5 29.4 31.2 33.4 35.5 37.3 39.2 | 43 44.9 46.8 48.8 50.8 52.7 54.6 56.6 58.6 60.6 62.7 64.5 66.5 68.7 70.6 72.7 | 76.4 78.2 80.1 82 84 85.8 87.9 89.7 91.8 93.65 95.6 97.6 99.6 101.6 103.6 105.45" e'32-\tweak extra-offset #'(0 . -0.7) -1-\tweak extra-offset #'(-1.7 . -1.9) \p g'-\tweak extra-offset #'(0 . -0.5) -2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' c'' g'-2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          e'-1 g'-2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' e'' g'-2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          f'-\tweak extra-offset #'(-0.4 . 0.0) -1 g'-2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' d'' g'-2 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.99) (alignment-distances . (11.53))) \euterpes-bars "41.79 78.22 116.34" \euterpes-places "7.4 9.3 11.4 13.7 16.1 18.2 20.2 22.5 24.8 26.7 28.9 31 33.3 35.5 37.4 39.9 | 43.7 45.9 48.1 50.4 52.6 54.7 56.7 58.9 61.1 63.4 65.3 67.4 69.7 71.8 73.8 76 | 80.3 82.4 84.6 86.8 89.1 91.1 93.3 95.4 97.9 99.8 102.2 104.3 106.6 108.8 111.3 113.7" e' g' a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' c'' g' a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          e'-1 c''-3 d''-4 \set stemRightBeamCount = #1 c''-3 \set stemLeftBeamCount = #1 d'' c'' d'' c'' g'-1 e''-3 f''-\tweak extra-offset #'(0 . 0.4) -4 \set stemRightBeamCount = #1 e''-3 \set stemLeftBeamCount = #1 f''-\tweak extra-offset #'(-0.20 . -0.86) _\markup { \fontsize #0.66 \italic "cresc." } e'' f'' e'' |
          \ottava #1 \set Staff.ottavation = "8" c''^\tweak extra-offset #'(0 . -1.0) -1 g''-3 a'' \set stemRightBeamCount = #1 g'' \set stemLeftBeamCount = #1 a'' g'' a'' g'' e''-1 c'''-3 d''' \set stemRightBeamCount = #1 c''' \set stemLeftBeamCount = #1 d''' c''' d''' c''' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.16) (alignment-distances . (11.04))) \euterpes-bars "36.06 50.27 83.13 115.03" \euterpes-places "7.29 8.92 10.84 12.68 14.59 16.43 18.28 19.91 21.89 23.66 25.51 27.35 29.12 30.96 32.88 34.72 | 38.05 40.96 43.93 46.41 | 53.71 55.7 57.47 59.45 61.3 63.07 64.91 66.9 68.81 70.51 72.28 74.12 75.9 77.88 79.72 81.71 | 85.04 86.88 88.79 90.78 92.83 94.75 96.8 98.79 100.84 102.76 104.74 106.87 108.85 110.91 112.89 114.8" g''-\tweak extra-offset #'(-0.4 . 0.6) -1-\tweak extra-offset #'(-1.0 . -0.9) \f e'''^5 d''' \set stemRightBeamCount = #1 c''' \set stemLeftBeamCount = #1 b'' a'' g''^\tweak extra-offset #'(0 . 0.3) -3 f'' e''^\tweak extra-offset #'(0 . 0.2) -1 g''^4 f'' \set stemRightBeamCount = #1 e'' \set stemLeftBeamCount = #1 d''-\tweak extra-offset #'(0 . 0.1) -1 f''-\tweak extra-offset #'(0 . 0.5) -4 e'' d'' |
          c''8-. <g'^1 e''^5>-. <e'-\tweak extra-offset #'(-0.4 . 7.3) -1 c''-\tweak extra-offset #'(0 . 1.5) -4>_. \ottava #0 r |
          } \repeat volta 2 { d'32^1-\tweak extra-offset #'(-0.5 . -0.4) \p g'^\tweak extra-offset #'(0 . 0.5) -4 a'^\tweak extra-offset #'(0 . 0.8) -5 \set stemRightBeamCount = #1 g'^\tweak extra-offset #'(0 . 0.6) -4 \set stemLeftBeamCount = #1 a' g' a' g' f'^\tweak extra-offset #'(0 . 0.6) -3 g'^\tweak extra-offset #'(0 . 0.7) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          e'^\tweak extra-offset #'(0 . 0.5) -2 g'^\tweak extra-offset #'(0 . 0.7) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' c'^\tweak extra-offset #'(0 . -0.4) -1 g'^\tweak extra-offset #'(0 . 0.6) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.85) (alignment-distances . (11.17))) \euterpes-bars "41.88 79.09 116.13" \euterpes-places "7.28 9.41 11.4 13.52 15.79 17.85 20.04 22.24 24.65 26.71 29.04 31.1 33.3 35.64 37.83 39.96 | 43.75 46.05 47.85 50.36 52.5 54.77 55.48 57.74 61.22 63.42 65.58 66.62 70.09 72.47 74.64 76.71 | 80.95 83.11 85.23 87.62 89.63 91.86 93.93 96.58 98.78 100.98 103.09 105.39 107.64 109.78 112.09 112.99" b^\tweak extra-offset #'(0 . -1.6) -1 g'^4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' b^\tweak extra-offset #'(0 . -1.4) -1 g'-\tweak extra-offset #'(-0.2 . 0) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          c'^\tweak extra-offset #'(0 . -1.1) -1 g'^\tweak extra-offset #'(0 . 0.2) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' e'-\tweak extra-offset #'(0 . -0.1) -2 g'^\tweak extra-offset #'(0 . 0.1) -4 a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          f'-\tweak extra-offset #'(0 . 0.2) -3-\tweak extra-offset #'(-1.3 . -1.2) \f d'-\tweak extra-offset #'(0 . -0.3) -1 e'^\tweak extra-offset #'(0 . 0.1) -2 \set stemRightBeamCount = #1 d'-\tweak extra-offset #'(0 . -0.4) -1 \set stemLeftBeamCount = #1 e' d' e' d' d''-\tweak extra-offset #'(0.4 . 0.2) -5 f'-\tweak extra-offset #'(0 . -0.1) -1 g'-\tweak extra-offset #'(0 . -0.1) -2 \set stemRightBeamCount = #1 f'-\tweak extra-offset #'(0 . -0.2) -1 \set stemLeftBeamCount = #1 g' f' g' f' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.15) (alignment-distances . (10.37))) \euterpes-bars "46.51 87.37 114.84" \euterpes-places "7.3 9.85 12.11 14.74 17.29 19.56 21.97 24.37 26.86 29.34 31.75 34.15 36.64 38.97 41.45 43.93 | 48.4 50.95 53.22 55.49 58.04 60.45 62.79 65.05 67.61 70.3 72.71 75.05 77.39 79.87 82.13 84.83 | 89.36 91.7 94.11 96.66 99.14 101.48 103.96 106.65 108.85 112.25" c''-\tweak extra-offset #'(0 . 0.6) -5 e'^\tweak extra-offset #'(-0.2 . 0.2) -1 f'-\tweak extra-offset #'(0 . 0.5) -2 \set stemRightBeamCount = #1 e' \set stemLeftBeamCount = #1 f' e' f' \stemUp e' \stemNeutral e'' g' a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 a' g' a' g' |
          \ottava #1 \set Staff.ottavation = "8" g'' b' c'' \set stemRightBeamCount = #1 b' \set stemLeftBeamCount = #1 c'' b' c'' b' b'' d'' e'' \set stemRightBeamCount = #1 d'' \set stemLeftBeamCount = #1 e'' d'' e'' d'' |
          e''-\tweak extra-offset #'(0 . 0.1) -2 g''-\tweak extra-offset #'(-0.1 . 0.3) -3 c'''^\tweak extra-offset #'(0 . 0.5) -5 \set stemRightBeamCount = #1 g''-3 \set stemLeftBeamCount = #1 e''-\tweak extra-offset #'(0.2 . 0.0) -2 c''-\tweak extra-offset #'(0 . -0.9) -1 g'^\tweak extra-offset #'(0 . -2.1) -3 e'-\tweak extra-offset #'(0.1 . -3.2) -2 c'8_\tweak extra-offset #'(0 . 0.1) -1 \ottava #0 r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { <c-\tweak extra-offset #'(-1.5 . 5.4) -2 e-\tweak extra-offset #'(-1.7 . -2.1) -1>8^( g, <c e> g, |
        <c e> g, <c e> g, |
        <b,-\tweak extra-offset #'(-1.2 . 5.2) -3 d-\tweak extra-offset #'(-1.4 . -2.2) -1> g, <b, d> g, |
        <c e> g, <c e> g,) |
        <c e>^( g, <c e> g, |
        <c e> g, <c e> g,) |
        <g, c e>-. <g, c e>-. <g, c e>-. <g, b, f>-. |
        <c-\tweak extra-offset #'(0 . -0.4) -2 e-\tweak extra-offset #'(0 . -8.1) -1>-. c_\tweak extra-offset #'(-0.5 . 0.9) -1-. c,_. r |
        } \repeat volta 2 { <b, d>^( g, <b, d> g, |
        <c e> g, <c e> g,) |
        <d f>^( g, <d f> g, |
        <c e> g, <c e> g,) |
        <b, d>^( g, <b, d> g, |
        <c e> g, <c e> g, |
        <d f> g, <d f> g, |
        <c-\tweak extra-offset #'(-1.2 . 5.7) -3 e-\tweak extra-offset #'(-1.5 . -2.2) -1>-.) c^\tweak extra-offset #'(-1.3 . -2.3) -1-. c,_\tweak extra-offset #'(0 . -0.4) -5_. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
