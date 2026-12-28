\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 9 (Carl Fischer, 1905), printed page 10.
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
  left-margin = 9.44\mm
  right-margin = 9.44\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.95\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 10
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.1 \lower #3.9 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.53 \with-dimensions #'(0 . 0) #'(-5.53 . 0) \fill-line { \line { \hspace #0.88 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "9." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.31)) \euterpes-bars "34.31 56.25 77.29 97.58 119.46" \euterpes-places "13.24 16.75 20.34 23.99 27.36 30.87 | 35.99 39.43 42.79 46.6 49.74 53.47 | 58.16 61.45 64.74 67.67 71.18 74.4 | 78.93 82 85 88.37 91.59 94.51 | 99.34 102.41 105.7 108.85 113.17 116.53"
  \time 3/8 \clef treble \key bes \major \once \override Score.MetronomeMark.extra-offset = #'(1.6 . 1.3) \once \override Score.MetronomeMark.font-size = #2 \tempo "Allegretto." \autoBreaksOff \once \override Beam.positions = #'(-0.0 . -1.1) bes'16-\tweak extra-offset #'(-0.9 . 0) _\markup { \italic "martellato." } bes' a' a' g' g' |
  \once \override Beam.positions = #'(-1.8 . -4.4) d'' bes' g' d' bes g |
  es'' d'' es'' g'' f'' es'' |
  \once \override Beam.positions = #'(-4.5 . -3.1) d'' g bes d' g' bes' |
  c'' es'' a' bes' b' c'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.25)) \euterpes-bars "30.43 50.04 67.08 86.25 105.78 125.71" \euterpes-places "11.78 14.78 17.92 21.95 24.8 27.87 | 31.6 34.82 38.62 41.4 44.62 47.48 | 51.21 55.82 58.59 61.67 64.59 | 68.62 71.76 74.76 77.61 80.54 83.61 | 87.78 90.85 93.85 97.07 100.15 103.07 | 107.39 110.31 113.61 116.68 119.9 123.33"
  bes'! d'' g' gis' a' bes' |
  \once \override Beam.positions = #'(-1.1 . -1.4) a' g' fis' g' fis' g' |
  a'8 cis'16[ d' cis' d'] |
  \once \override Beam.positions = #'(-0.1 . -1.2) bes' bes' a' a' g' g' |
  \once \override Beam.positions = #'(-1.8 . -5.0) d'' bes' g' d' bes g |
  es'' d'' es'' g'' f'' es'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.94)) \euterpes-bars "28.64 48.72 69.79 90.38 107.9 125.6" \euterpes-places "10.46 13.68 16.61 19.6 22.6 25.75 | 30.14 33.14 36.36 39.21 43.16 46.23 | 51.13 54.06 57.35 61.16 64.08 67.15 | 71.54 74.1 77.18 81.13 85.15 87.78 | 92.1 95.81 98.68 101.61 104.83 | 108.56 111.63 114.56 117.77 120.55 123.63"
  \once \override Beam.positions = #'(-4.5 . -3.2) d'' g bes d' g' bes' |
  \once \override Beam.positions = #'(-0.2 . -0.4) c'' es'' a' bes' b' c'' |
  bes'! d'' g' gis' a' bes' |
  \once \override Beam.positions = #'(-1.9 . -2.3) a' d'' d' e' fis' d' |
  g'8 r16 g' g' g' |
  \once \override Beam.positions = #'(-2.1 . -3.9) g'([^> f') es'^. a]^. g([-\prall f)] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.15)) \euterpes-bars "31.24 49.38 68.03 87.42 107.17 125.97" \euterpes-places "10.68 13.75 17.7 20.56 24.73 27.36 | 31.89 34.75 37.53 40.6 43.82 46.82 | 50.91 53.77 57.06 59.91 62.98 65.98 | 69.71 72.49 75.27 79.22 82.15 85.22 | 89.17 92.24 95.17 98.97 101.9 104.97 | 108.78 111.48 114.48 117.48 120.7 123.48"
  \once \override Beam.positions = #'(5.1 . 3.2) es' f fis g gis a |
  \once \override Beam.positions = #'(-1.9 . -3.1) g'([ f') d'^. bes]-. g([-\prall f)] |
  \once \override Beam.positions = #'(4.6 . 4.5) d' f f bes bes d' |
  \once \override Beam.positions = #'(5.0 . 4.5) d' c' c' e g c' |
  \once \override Beam.positions = #'(4.6 . 3.2) d' c' c' es! f a |
  \once \override Beam.positions = #'(-3.7 . -3.3) c' bes a bes g' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.88)) \euterpes-bars "25.86 46.12 66.53 86.06 105.41 125.82" \euterpes-places "10.53 14.78 17.78 20.78 23.7 | 27.51 30.58 33.36 37.53 40.16 43.67 | 47.48 50.62 53.25 57.2 60.06 63.86 | 68.1 71.03 74.1 76.96 80.17 83.17 | 87.86 90.71 94 96.63 99.93 103 | 106.95 110.83 113.97 116.9 120.19 123.55"
  f'8 r16 bes' bes' bes' |
  bes'([ a') g' cis'] bes([\prall a)] |
  \once \override Beam.positions = #'(-3.6 . -3.9) g' a bes b c' cis' |
  \once \override Beam.positions = #'(-1.1 . -2.5) bes'([ a') f' d'] bes([-\prall a)] |
  \once \override Beam.positions = #'(-4.0 . -3.5) f' a a d' d' f' |
  \once \override Beam.positions = #'(-2.0 . -4.0) f'^. e' e' e' cis' a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.97)) \euterpes-bars "30.14 48.65 66.79 79.3 89.36 108.19 125.68" \euterpes-places "10.39 13.68 16.53 19.68 23.7 27.72 | 31.75 35.63 38.99 42.94 46.01 | 50.4 54.57 57.72 60.79 63.93 | 68.18 71.63 76 | 80.91 85.3 | 90.78 94.88 98.02 102.05 105.12 | 109.8 113.82 116.68 120.12 122.75"
  bes' a' a' a' b' cis'' |
  d''8-\tweak extra-offset #'(-0.57 . 0) \f d''16[ a' fis' d''] |
  es''8 \once \override Beam.positions = #'(-0.9 . -0.9) es''16[ bes' g' es''] |
  g''8 r g'' |
  f''4 es''8 |
  d''-\tweak extra-offset #'(-0.5 . -0.6) \p d'16[ a fis d'] |
  es'8 \once \override Beam.positions = #'(-4.1 . -4.4) es'16[ bes g es'] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.51)) \euterpes-bars "22.57 30.65 47.91 67.7 87.71 107.39 125.89" \euterpes-places "10.61 14.02 17.92 | 23.19 27.51 | 32.55 36 40.01 42.72 45.72 | 49.23 53.62 56.47 59.18 62.25 65.18 | 69.27 73.37 76.08 79.37 82.22 85.08 | 89.32 92.46 95.24 99.34 102.34 105.19 | 109.22 112.07 114.85 117.92 120.99 123.63"
  g'8 r g' |
  f'4( es'8) |
  d' r16 cis'-\tweak extra-offset #'(-1.68 . 0.9) \p d'\< cis' |
  d' cis' d' cis' d' cis' |
  \once \override Beam.positions = #'(4.2 . 3.9) d' fis fis a a c'\! |
  \once \override Beam.positions = #'(-3.2 . -1.2) c'-\tweak extra-offset #'(0.2 . 0.0) _\markup { \fontsize #-1 \italic \bold "rall." } d' d' fis'\> a' c''\! |
  \once \override Beam.positions = #'(-0.1 . -1.1) bes'-\tweak extra-offset #'(0.7 . 0) _\markup { \italic "a tempo." } bes' a' a' g' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.15)) \euterpes-bars "31.71 53.84 76.52 100.51 125.71" \euterpes-places "10.68 14.48 18 21.43 25.02 28.53 | 33.72 36.94 40.31 43.45 47.4 50.84 | 55.82 59.4 62.84 66.28 69.86 73.44 | 78.2 81.71 85.3 89.1 93.49 97 | 103 106.58 110.24 115.21 118.51 122.46"
  \once \override Beam.positions = #'(-1.8 . -4.8) d'' bes' g' d' bes g |
  es'' d'' es'' g'' f'' es'' |
  \once \override Beam.positions = #'(-4.4 . -3.3) d'' g bes d' g' bes' |
  c'' es'' a' bes' b' c'' |
  bes'! d'' g' gis' a' bes' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.54)) \euterpes-bars "29.04 46.74 66.57 85.59 105.56 125.82" \euterpes-places "10.75 13.68 17.48 20.56 23.99 26.63 | 30.5 34.82 37.89 41.11 43.89 | 48.43 51.35 54.57 57.57 60.5 63.86 | 68.32 71.1 74.18 77.1 80.39 83.39 | 87.05 90.34 93.56 96.78 99.71 102.92 | 107.39 110.75 113.9 116.82 119.97 123.19"
  a' g' fis' g' fis' g' |
  a'8 cis'16[ d' cis' d'] |
  \once \override Beam.positions = #'(-0.2 . -1.2) bes' bes' a' a' g' g' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -4.8) d''[ bes' g' d' bes g] \stemNeutral |
  \stemNeutral es'' d'' es'' g'' f'' es'' |
  \once \override Beam.positions = #'(-3.9 . -3.9) d'' g bes d' g' bes' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.27)) \euterpes-bars "29.11 49.63 70.15 86.83 108.74 125.82" \euterpes-places "10.75 13.75 16.53 19.46 23.7 26.77 | 31.53 34.31 37.31 41.4 44.26 47.04 | 50.91 54.28 57.28 61.01 65.03 67.81 | 71.47 75.47 78.27 81.27 84.2 | 88.81 93.34 96.19 99.12 102.12 106.36 | 110.02 113.93 117.41 120.34 123.33"
  c'' es'' a' bes' b' c'' |
  bes'! d'' g' gis' a' bes' |
  \once \override Beam.positions = #'(-2.0 . -2.2) a' d'' d' e' fis' d' |
  g'8 r16 g'' d'' bes' |
  a' gis' a' es'' d'' fis' |
  g'8 r16 \once \override Beam.positions = #'(-0.1 . -1.0) bes' a' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.15)) \euterpes-bars "29.77 47.04 68.47 86.43 107.46 125.78" \euterpes-places "12.29 15.14 17.92 20.78 24.14 26.99 | 31.16 35.4 38.48 41.4 44.62 | 48.57 52.67 55.52 58.81 61.81 65.76 | 70.15 74.39 77.39 80.54 83.91 | 89.17 92.39 95.17 98.46 101.46 104.61 | 109.07 113.82 117.04 120.12 123.04"
  \once \override Beam.positions = #'(-2.2 . -4.0) fis' es' d' c' bes a |
  g8 r16 \once \override Beam.positions = #'(-2.0 . -3.1) g' d' bes |
  \stemDown \once \override Beam.positions = #'(-4.3 . -4.9) a gis a es' d' fis |
  \stemNeutral g8 r16 \once \override Beam.positions = #'(3.1 . 2.6) bes a g |
  \once \override Beam.positions = #'(2.1 . 4.7) fis es d fis a d' |
  g8 \once \override Beam.positions = #'(2.1 . 3.3) fis16[ g a bes] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.03)) \euterpes-bars "31.24 52.27 71.84 89.87 111.15 125.2" \euterpes-places "12.29 15.36 19.53 22.53 25.82 28.6 | 32.77 36.94 40.16 44.11 47.18 | 52.96 55.89 58.89 61.89 66.2 69.27 | 73.44 77.61 80.83 84.12 87.42 | 91.51 94.88 98.24 101.39 104.68 107.97 | 112.87 117.27 121.17"
  \once \override Beam.positions = #'(-3.3 . -1.0) cis'\< d' fis' g' a' bes'\! |
  d''8 \once \override Beam.positions = #'(-4.2 . -2.8) a16\<[ bes cis' d'] |
  \once \override Beam.positions = #'(-1.3 . -0.0) fis' g' a' bes' cis'' d''\! |
  g''8-\tweak extra-offset #'(-0.4 . -0.1) \f d''16[ bes' g' d'] |
  bes d'' bes' g' d' bes |
  g8 r r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
