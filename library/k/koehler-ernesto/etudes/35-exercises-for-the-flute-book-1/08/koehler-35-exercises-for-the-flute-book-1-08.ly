\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 8 (Carl Fischer, 1905), printed page 9.
% Places are the scan's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-slur-on =
#(define-void-function (side) (string?)
   "Euterpes' own: up or down, the side of the notes at which a slur of the line before goes on here. LilyPond does nothing."
   #t)
% euterpes-commands: end

#(set-global-staff-size 17.80)

\paper {
  paper-width = 215.90\mm
  paper-height = 279.40\mm
  left-margin = 9.29\mm
  right-margin = 9.29\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.39\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 9
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.7 \bold \fromproperty #'page:page-number-string \hspace #0.4 } } % printed page number
  oddFooterMarkup = \markup \raise #4.82 \with-dimensions #'(0 . 0) #'(-4.82 . 0) \fill-line { \line { \hspace #0.66 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "8." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.10)) \euterpes-bars "44.44 71.17 96.33 119.34" \euterpes-places "11.96 14.9 17.6 20.3 23.01 26.58 29.29 31.92 34.69 37.32 39.88 42.51 | 45.94 50.25 52.95 55.87 58.43 60.98 63.54 66.17 69.02 | 72.89 76.61 79.24 81.36 84.14 87.06 89.61 92.1 94.43 | 97.65 101.37 103.86 105.83 108.53 111.01 113.72 116.55"
  \time 3/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.7 . -0.0) \tempo "Allegro moderato." \autoBreaksOff r16-\tweak extra-offset #'(0.2 . -0.5) \p \once \override Beam.positions = #'(-0.0 . -0.9) bes'(_\markup { \italic "grazioso." } a' g' f' e' f' g' f' d' bes g) |
  f4~ \once \override Beam.positions = #'(2.2 . 2.2) f16 d_( g d \once \override Beam.positions = #'(2.2 . 2.3) f d g d |
  es4~ \once \override Beam.positions = #'(2.1 . 4.1) es16) f( a d' \once \override Beam.positions = #'(-3.0 . -1.2) c' es' f' d'' |
  c''8.) bes'16( \once \override Beam.positions = #'(-0.9 . -2.2) a' c'' bes' d' f'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.40)) \euterpes-bars "42.65 68.65 97.5 126.17" \euterpes-places "10.47 13.29 15.63 18.19 20.82 24.54 27.1 29.58 32.43 35.28 37.61 40.24 | 44.48 48.06 50.91 53.32 55.73 58.43 61.28 63.69 66.17 | 71.57 75.74 79.46 81.95 84.43 87.72 91.08 93.63 96.04 | 99.84 104.73 107.22 109.63 112.33 115.32 117.66 120.14 122.26 124.5"
  r16 \once \override Beam.positions = #'(-0.1 . -0.8) bes'( a' g' f' e' f' g' \once \override Beam.positions = #'(-2.3 . -4.1) f' d' bes g) |
  f4~ \once \override Beam.positions = #'(2.3 . 2.3) f16 d_( g d \once \override Beam.positions = #'(2.2 . 2.2) f d g d |
  e4~ \once \override Beam.positions = #'(1.3 . 2.3) e16) dis( e \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "allargando." \hspace #8.39 } \once \override TextSpanner.dash-period = #7.52 \once \override TextSpanner.dash-fraction = #0.126 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-1.39 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-1.05 . 1.10) g\startTextSpan c' e' g' c'') |
  es!4~ \once \override Beam.positions = #'(1.3 . 2.2) es16 d( es f \once \override Beam.positions = #'(-3.8 . -2.4) a c'\stopTextSpan f' f''32) r-\tweak extra-offset #'(0.6 . 0.2) \fermata |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.01)) \euterpes-bars "43.13 69.46 98.63 126.13" \euterpes-places "10.57 13.22 16.14 18.92 21.33 25.05 27.75 30.02 32.72 35.2 37.91 40.75 | 44.7 49.01 51.42 54.27 56.97 59.16 62.08 64.56 67.19 | 71.21 75.37 78.29 81 84.21 87.64 90.34 93.27 96.11 | 100.72 104.95 107.8 110.65 113.35 116.35 119.34 122.84"
  r16_\markup { \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override Beam.positions = #'(-0.0 . -0.8) bes'( a' g' \once \override Beam.positions = #'(-2.2 . -1.7) f' e' f' g' \once \override Beam.positions = #'(-2.5 . -4.1) f' d' bes g) |
  f4~ \once \override Beam.positions = #'(2.2 . 2.3) f16 d( g d \once \override Beam.positions = #'(2.2 . 2.2) f d g d |
  es4~ \once \override Beam.positions = #'(2.1 . 4.2) es16 f) a( d' \once \override Beam.positions = #'(-3.1 . -1.3) c' es' f' d'' |
  c''8.) bes'16( \once \override Beam.positions = #'(-0.9 . -2.1) a' c'' bes' d' f'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.44)) \euterpes-bars "44.26 71.61 97.06 125.99" \euterpes-places "10.31 13.22 15.92 18.77 21.98 24.76 26.88 30.24 32.72 36.66 39.07 41.85 | 46.01 50.18 52.59 55.51 57.92 60.62 63.47 66.1 68.87 | 72.89 76.76 79.54 82.09 84.57 86.91 89.83 92.17 95.09 | 98.45 102.54 105.39 108.24 111.31 114.74 117.95 120.73 123.65"
  r16 \once \override Beam.positions = #'(-0.1 . -0.9) bes'( a' g' fis' es' d' cis' d' c' bes a |
  g4~ \once \override Beam.positions = #'(-4.0 . -2.3) g16) bes'( g' d' \once \override Beam.positions = #'(-3.3 . -2.2) bes) bes'( g' d' |
  a4~ \once \override Beam.positions = #'(-3.7 . -1.8) a16) c''( a' f' c') c''( a' f' |
  bes4~ bes16) d( f bes \once \override Beam.positions = #'(-3.1 . -0.9) d' f' bes' d'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.76)) \euterpes-bars "38.56 68.43 99.25 125.91" \euterpes-places "10.44 14.9 17.67 21.69 24.61 27.24 30.38 33.01 36.08 | 40.17 44.26 47.18 50.39 52.88 56.53 59.74 62.74 65.88 | 70.19 74.5 77.86 80.56 84.21 86.69 90.93 93.63 96.26 | 100.93 104.08 107.43 110.5 114.01 118.72 123.36"
  d''4~( d''16) c''( b' c'' g' es' c' g) |
  c''4~( c''16) bes'( d' es' e' f' a' g')^\markup { \italic "allarg. un poco." } |
  g'4~( g'16) es'( f fis \once \override Beam.positions = #'(2.3 . 4.3) g gis a d') |
  c'( bes f d' bes4) r8. bes'16 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.69)) \euterpes-bars "36.59 64.34 95.53 125.73" \euterpes-places "10.01 12.27 14.61 17.02 19.35 21.69 23.74 25.85 28.19 30.46 32.79 34.98 | 37.98 40.24 42.36 44.48 46.74 49.01 51.05 53.46 55.73 57.92 60.11 62.37 | 65.8 68.21 70.48 73.62 76.03 78.59 81.8 84.06 86.62 89.03 91.29 93.7 | 97.06 99.55 101.96 104.37 106.78 109.33 111.6 113.94 116.35 118.83 121.31 123.87"
  \once \override Beam.positions = #'(-1.0 . -2.9) a'(^>-\tweak extra-offset #'(-1.7 . 0.4) _\markup { \italic "a tempo." }g') d'^. bes^. \once \override Beam.positions = #'(-6.1 . -5.4) a(^> g) d^. bes'^. \once \override Beam.positions = #'(-2.3 . -1.9) a'(^> g') d'^. c''^. |
  \once \override Beam.positions = #'(-1.4 . -3.0) bes'(^> a') es'^. c'-. \once \override Beam.positions = #'(-5.2 . -4.4) bes(^> a) es^. c''^. \once \override Beam.positions = #'(-2.3 . -2.1) bes'(^> a') es'^. c''^. |
  \once \override Beam.positions = #'(-4.6 . -5.8) bes'(^> a') d^. fis( \once \override Beam.positions = #'(-3.7 . -2.0) a d' fis' a' d'' es'' d'') a'^. |
  \once \override Beam.positions = #'(-4.3 . -5.9) c''(^> bes') d( g \once \override Beam.positions = #'(-3.3 . -1.9) bes d' g' bes' d'' es'' d'') bes'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.26)) \euterpes-bars "39.95 70.19 102.25 126.13" \euterpes-places "10.59 13.29 15.85 18.4 20.82 23.01 25.56 28.19 30.89 33.08 35.57 38.05 | 41.26 44.19 46.38 48.71 51.56 53.83 56.09 58.5 60.98 63.47 65.95 68.36 | 71.5 73.69 76.18 79.68 82.16 84.57 87.72 90.05 92.39 95.02 97.5 100.2 | 103.86 108.09 110.36 112.69 115.03 117.59 119.7 122.12 124.23"
  \once \override Beam.positions = #'(-1.4 . -3.1) a'(^> g') d'^. bes^. \once \override Beam.positions = #'(-5.6 . -5.2) a(^> g) d^. bes'^. \once \override Beam.positions = #'(-2.3 . -2.0) a'(^> g') d'^. c''^. |
  bes'(^> a') es'^. c'^. \once \override Beam.positions = #'(-5.0 . -4.5) bes(^> a) es^. c''^. \once \override Beam.positions = #'(-2.4 . -1.9) bes'(^> a') es'^. c''^. |
  \once \override Beam.positions = #'(-4.3 . -5.6) bes'(^> a') d( fis \once \override Beam.positions = #'(-3.9 . -1.9) a d' fis' a' d'' es'' d'') fis'^. |
  g'4~ \once \override Beam.positions = #'(-1.2 . -1.2) g'16 d'( bes' d' g' d' bes' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.45)) \euterpes-bars "35.75 62.48 95.71 126.13" \euterpes-places "10.59 14.83 17.46 20.38 23.01 25.64 28.19 30.97 33.6 | 37.25 41.19 44.04 46.96 49.15 51.71 54.34 57.04 59.89 | 63.1 66.61 69.24 72.3 74.57 77.42 79.97 82.38 84.94 88.3 90.86 93.34 | 97.19 98.89 101.59 104.08 106.49 109.41 112.11 114.59 116.86 119.34 121.82 124.38"
  g'4~ g'16) es'( bes' es' g' es' bes' es' |
  g'4~ \once \override Beam.positions = #'(-1.3 . -0.1) g'16) f'( es'' d'' \once \override Beam.positions = #'(-0.0 . -0.9) c'' bes' a' g' |
  f' e' f' e' \once \override Beam.positions = #'(-2.2 . -1.4) f'-\tweak extra-offset #'(0.8 . 0) _\markup { \fontsize #-1 \italic "rit." } e' f' g' \once \override Beam.positions = #'(-3.0 . -2.7) d' es' c' \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(2.6 . -1.1) \tempo "Tempo I." f') |
  r \once \override Beam.positions = #'(-0.1 . -0.9) bes'(-\tweak extra-offset #'(-0.75 . 0) \p a' g' \once \override Beam.positions = #'(-2.3 . -1.2) f' e' f' g' \once \override Beam.positions = #'(-2.2 . -4.1) f' d' bes g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.42)) \euterpes-bars "36.52 64.49 90.34 125.91" \euterpes-places "10.37 14.68 17.24 20.38 22.93 26.07 28.56 31.62 34.4 | 38.05 42.21 45.14 47.77 50.47 54.12 56.97 59.52 62.3 | 66.02 70.33 73.18 75.74 78.51 81.36 84.14 87.4 | 91.4 94.51 97.36 100.06 103.56 106.05 108.75 112.26 114.81 118.39 120.95 123.87"
  f4~ \once \override Beam.positions = #'(2.1 . 2.2) f16 d_(_( g d \once \override Beam.positions = #'(2.2 . 2.2) f d g d |
  es4~ \once \override Beam.positions = #'(2.3 . 4.3) es16) f( a d' \once \override Beam.positions = #'(-3.0 . -1.2) c' es' f' d'' |
  c''8.) bes'16( \once \override Beam.positions = #'(-0.8 . -2.3) a' c'' bes' d' f'8) r |
  r16 \once \override Beam.positions = #'(0.0 . -0.8) bes'( a' g' fis' es' d' cis' d' c' bes a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.52)) \euterpes-bars "38.27 67.48 97.03 126.06" \euterpes-places "10.74 15.19 17.89 21.18 24.03 26.58 29.51 32.72 35.5 | 39.95 44.48 47.03 50.18 52.95 56.02 58.94 61.79 64.64 | 69.09 73.4 76.1 78.95 81.87 86.04 88.45 91.29 94.29 | 98.89 103.05 106.12 109.11 111.82 115.03 117.59 120.22 122.99"
  g4~ \once \override Beam.positions = #'(-4.0 . -2.3) g16) bes'( g' d' \once \override Beam.positions = #'(-3.3 . -2.2) bes) bes'( g' d' |
  a4~ \once \override Beam.positions = #'(-3.7 . -1.8) a16) c''( a' f' \once \override Beam.positions = #'(-3.0 . -1.2) c') c''( a' f' |
  bes4~ bes16) d( f bes \once \override Beam.positions = #'(-2.3 . -0.3) d' f' bes' d'') |
  d''4~ d''16 c''( b' c'' \once \override Beam.positions = #'(-2.1 . -4.4) g' es' c' g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.93)) \euterpes-bars "37.94 67.41 96.44 125.84" \euterpes-places "10.44 14.9 17.67 20.38 23.23 27.24 29.87 32.65 35.42 | 39.51 43.53 46.45 49.3 53.02 55.65 59.09 62.01 64.93 | 69.02 73.47 76.18 79.1 82.31 85.52 88.37 90.93 94 | 98.01 102.47 105.32 108.6 111.82 114.52 117.51 120.51 123.58"
  c''4~( c''16) bes'( d' es' e' f' a' g') |
  g'4~ \once \override Beam.positions = #'(-3.1 . -4.8) g'16 es'( f fis \once \override Beam.positions = #'(2.9 . 4.6) g gis a d') |
  bes4~ \once \override Beam.positions = #'(3.2 . 2.1) bes16 d(-\tweak extra-offset #'(-0.6 . 0.5) \p g d \once \override Beam.positions = #'(2.9 . 4.6) es f a d') |
  bes4~ \once \override Beam.positions = #'(3.2 . 2.2) bes16 d( g d \once \override Beam.positions = #'(2.1 . 4.1) es f a d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.82)) \euterpes-bars "42.8 77.49 115.8 124.6" \euterpes-places "10.37 13 16.07 18.77 21.4 24.1 26.95 29.73 32.72 35.13 37.98 40.32 | 44.99 47.62 50.1 52.8 55.73 58.72 61.2 64.27 66.68 69.68 72.45 74.93 | 79.1 82.09 85.09 87.86 91 94.07 97.06 100.13 103.13 107.14 110.21 112.99 | 118.68"
  \once \override Beam.positions = #'(-3.0 . -1.2) bes^. d''\>( bes' g' \once \override Beam.positions = #'(-1.2 . -2.3) f' g' f' d' \stemDown \once \override Beam.positions = #'(-3.3 . -4.2) bes c' bes\! g |
  \stemNeutral \once \override Beam.positions = #'(-4.7 . -2.3) f) d''( bes'-\tweak extra-offset #'(0.00 . -0.91) \> g' \once \override Beam.positions = #'(-1.1 . -2.1) f' g' f' d' \stemDown \once \override Beam.positions = #'(-3.4 . -4.3) bes c' bes g\!) |
  \stemNeutral \once \override Beam.positions = #'(2.3 . 1.8) f(-\tweak extra-offset #'(2.0 . 0.7) _\markup { \italic \bold "morendo  e  rall." }-\tweak extra-offset #'(-1.0 . -1.2) \pp g f d f g f d \once \override Beam.positions = #'(2.2 . 1.8) f ges f d) |
  bes2.\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
