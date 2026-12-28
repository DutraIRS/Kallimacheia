\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 12 (Carl Fischer, 1905), printed page 13.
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
  left-margin = 9.59\mm
  right-margin = 9.59\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.89\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 13
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.8 \bold \fromproperty #'page:page-number-string \hspace #0.0 } } % printed page number
  oddFooterMarkup = \markup \raise #4.71 \with-dimensions #'(0 . 0) #'(-4.71 . 0) \fill-line { \line { \hspace #0.89 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "12." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.04)) \euterpes-bars "47.98 84.17 118.74" \euterpes-places "13.49 16 19.19 21.93 24.9 27.79 30.68 33.64 36.6 39.34 42.31 45.2 | 49.94 52.68 55.87 58.68 61.5 64.31 67.28 70.09 72.83 76.02 78.61 81.73 | 85.58 88.62 91.21 93.88 96.92 99.66 102.47 105.36 108.18 110.99 113.88 116.48"
  \time 3/4 \clef treble \key es \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.1 . 1.0) \tempo "Moderato." \autoBreaksOff \once \override Beam.positions = #'(-2.2 . -1.0) es'16(\p g') g'^. g'^. \once \override Beam.positions = #'(-2.2 . -2.3) es'( g') d'( g') \once \override Beam.positions = #'(-3.2 . -3.0) es'( g') bes( g') |
  \once \override Beam.positions = #'(-2.1 . -0.9) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.2 . -2.2) es'( g') d'( g') es'( g') bes( g') |
  \once \override Beam.positions = #'(-1.2 . -0.8) f'( as') as'^. as'^. \once \override Beam.positions = #'(-1.2 . -0.2) g'( bes') as'( c'') bes'( d'') c''( es'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.54)) \euterpes-bars "39.16 67.91 96.66 125.18" \euterpes-places "11.19 13.63 16.08 18.3 20.6 23.34 25.56 27.93 30.3 32.6 34.97 37.2 | 40.6 42.68 44.98 47.42 49.79 52.09 54.46 56.9 59.28 61.57 63.8 66.17 | 69.5 71.43 73.72 75.95 78.32 80.54 82.76 85.28 87.58 89.88 92.17 94.4 | 98.25 100.4 102.62 105.14 107.59 109.81 112.11 114.48 116.62 119 121.37 123.81"
  d''( f'') f''^. f''^. as'( c'') c''^. c''^. bes'( d') d'^. d'^. |
  \once \override Beam.positions = #'(-2.3 . -1.0) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.3 . -2.3) es'( g') d'( g') es'( g') bes( g') |
  \once \override Beam.positions = #'(-2.3 . -1.0) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.2 . -2.2) es'( g') d'( g') es'( g') bes( g') |
  \once \override Beam.positions = #'(-1.3 . -0.2) f'( as') as'^. as'^. \once \override Beam.positions = #'(-1.0 . -0.1) g'(\< bes') as'( c'') bes'( d'') c''( es'')\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.14)) \euterpes-bars "37.68 66.31 93.69 125.55" \euterpes-places "11.71 13.63 16 18.23 20.38 22.52 24.75 26.9 29.27 31.34 33.79 35.94 | 39.2 41.27 43.64 46.16 48.31 50.68 52.76 55.05 57.13 59.35 62.61 64.61 | 67.87 69.95 72.09 74.39 76.39 78.61 80.99 83.13 85.43 87.43 89.51 91.8 | 95.29 98.55 100.84 102.99 105.21 107.59 110.7 113.36 115.81 118.18 121.37 123.66"
  d''(\> f'') f''^. f'' as'( c'') c''^.\! c''^. bes'( d') d'^. d'^. |
  \once \override Beam.positions = #'(-2.2 . -1.0) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.3 . -2.2) es'( g') d'( g') \once \override Beam.positions = #'(-2.2 . -2.1) es'( g') des'( g') |
  \once \override Beam.positions = #'(-2.9 . -1.4) c'( as') as'^. as'^. bes'( as') as'^. as'^. \once \override Beam.positions = #'(-3.0 . -1.8) c'( as') as'^. as'^. |
  \once \override Beam.positions = #'(-1.1 . -0.8) f'( a') a'^. a'^. f'( a') e'( a') \once \override Beam.positions = #'(-1.8 . -2.0) f'( a') es'( a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.67)) \euterpes-bars "39.42 68.2 96.88 125.55" \euterpes-places "11.71 14 16.37 18.82 21.04 23.64 25.93 28.16 30.6 32.9 35.42 37.57 | 40.9 43.05 45.42 47.72 50.01 52.46 54.76 57.05 59.72 61.87 64.09 66.46 | 69.72 71.72 73.95 76.24 78.54 80.76 83.13 85.51 87.95 90.25 92.54 94.54 | 98.32 100.62 102.99 105.29 107.81 110.03 112.48 114.77 116.92 119.37 121.59 124.11"
  \once \override Beam.positions = #'(-2.4 . -0.9) d'( bes') bes'^. bes'-. c''( bes') bes'^. bes'^. \once \override Beam.positions = #'(-2.4 . -0.8) d'( bes') bes'^. bes'^. |
  \once \override Beam.positions = #'(-3.1 . -1.7) bes( bes') bes'^. bes'^. c''( bes') bes'^. bes'^. \once \override Beam.positions = #'(-2.3 . -1.0) d'( bes') bes'^. bes'^. |
  \once \override Beam.positions = #'(-3.1 . -1.8) bes( bes') bes'^. bes'-. c''( bes') bes'^. bes'^. \once \override Beam.positions = #'(-2.3 . -0.8) d'( bes') bes'^. bes'^. |
  \once \override Beam.positions = #'(-3.2 . -1.9) bes( bes') bes'^. bes'^. c''( bes') bes'^. bes'^. c''( bes') bes'^. bes'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.26)) \euterpes-bars "38.9 67.94 96.92 125.41" \euterpes-places "11.41 13.93 16.23 18.67 20.89 23.34 25.56 28.01 30.23 32.6 34.97 37.42 | 40.46 42.97 45.42 47.57 49.64 51.87 54.39 56.98 58.98 61.2 63.65 66.17 | 69.28 71.65 74.09 77.28 79.73 81.73 84.1 86.39 88.77 90.99 92.99 95.14 | 98.47 100.99 102.99 105.07 107.59 109.88 112.25 114.33 116.62 119 121.29 123.52"
  c''( bes') bes'^. bes'^.-\tweak extra-offset #'(2.1 . 0) _\markup { \fontsize #-1 \italic "rit." } c''( bes') bes'^. bes'^. c''( bes') bes'^. bes'^. |
  as'(^\markup { \italic "a tempo." } bes) bes^. bes^. c'( bes) bes^. bes^. as'( bes) bes^. bes^. |
  \once \override Beam.positions = #'(-1.0 . -0.4) g'( c'' bes' a' \once \override Beam.positions = #'(-1.3 . -3.1) bes' g' es' bes \once \override Beam.positions = #'(-4.0 . -2.8) g bes es' g') |
  as'( bes) bes^. bes^. c'( bes) bes^. bes^. \once \override Beam.positions = #'(-2.8 . -3.5) as'( bes) bes^. bes^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.33)) \euterpes-bars "38.05 66.09 97.06 125.63" \euterpes-places "11.86 14 16.3 18.45 20.75 22.97 25.12 27.27 29.56 31.56 33.79 36.16 | 39.57 41.64 43.79 46.16 48.31 50.68 52.9 55.05 57.13 59.72 61.94 64.09 | 68.76 70.98 73.35 76.47 78.39 80.61 82.69 85.28 88.47 90.54 92.84 95.21 | 99.66 101.95 104.33 106.4 108.7 110.92 112.92 115.29 117.37 119.66 122.11 124.26"
  \once \override Beam.positions = #'(-4.3 . -5.2) g' es\<( f g as bes c' d' es' f' g' as'\!) |
  bes'( c') c'^. c'^. d'( c') c'^. c'^. bes'( c') c'^. c'^. |
  a'( d'' c'' b' c'' a' f' c' \once \override Beam.positions = #'(-3.9 . -2.1) a c' f' a') |
  \once \override Beam.positions = #'(-2.6 . -3.2) bes'!( c') c' c' d'( c') c' c' \once \override Beam.positions = #'(-2.8 . -3.2) bes'( c') c' c' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.91)) \euterpes-bars "39.34 69.39 98.1 125.52" \euterpes-places "12.52 15.63 18.75 20.97 22.97 25.49 27.64 30.9 33.12 35.34 37.64 | 42.16 45.27 47.35 49.5 51.72 54.09 56.02 58.46 60.68 63.28 65.43 67.43 | 71.58 73.72 75.95 78.91 80.84 83.43 85.43 87.65 89.8 92.1 94.17 96.4 | 99.36 102.1 104.25 106.4 108.62 110.77 113.14 115.44 117.59 119.81 121.81 123.96"
  \once \override Beam.positions = #'(-3.6 . -5.4) a'8 f16( e-\tweak extra-offset #'(2.1 . 2.7) _\markup { \italic "dim. rit." } f e f g a bes c' d')-\tweak extra-offset #'(3.4 . 0.3) ^\markup { \italic "a tempo." } |
  \stemDown \once \override Beam.positions = #'(-3.5 . -4.8) es'!(^>-\tweak extra-offset #'(-0.6 . 0.3) \p a f a \once \override Beam.positions = #'(-3.5 . -4.7) es'^> a f a \once \override Beam.positions = #'(-3.6 . -4.7) es'^> a f a) |
  \stemNeutral \once \override Beam.positions = #'(-2.4 . -1.9) d'!( g' f' e' \once \override Beam.positions = #'(-2.8 . -4.5) f' d' bes f \once \override Beam.positions = #'(2.4 . 4.1) d f bes d') |
  \stemDown \once \override Beam.positions = #'(-3.4 . -4.9) es'(^> a f a \once \override Beam.positions = #'(-3.7 . -5.0) es'^> a f a \once \override Beam.positions = #'(-3.5 . -4.4) es'^> a f a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.86)) \euterpes-bars "39.83 68.24 96.8 125.37" \euterpes-places "11.71 13.86 17.04 19.56 21.56 24.82 26.97 29.49 31.56 33.94 36.08 38.31 | 41.12 44.09 46.46 48.68 50.83 52.98 55.42 57.87 59.87 62.17 64.54 66.39 | 69.72 71.8 74.17 77.35 79.5 81.73 83.95 86.1 88.54 90.47 92.62 94.69 | 98.25 101.66 104.03 106.03 108.18 110.55 112.92 115.07 117.29 119.44 121.81 123.89"
  \stemNeutral \once \override Beam.positions = #'(-2.3 . -0.9) d'( bes' a' g' \once \override Beam.positions = #'(-2.2 . -1.4) f' e' f' g' a' bes' c'' d'') |
  \once \override Beam.positions = #'(-0.2 . -1.1) es''(^>-\tweak extra-offset #'(-0.5 . -0.9) \f a' f' a' \once \override Beam.positions = #'(-0.1 . -1.2) es''^> a' f' a' \once \override Beam.positions = #'(-0.4 . -1.3) es''^> a' f' a') |
  d''( g'' f'' e'' \once \override Beam.positions = #'(0.1 . -1.2) f'' d'' bes' f' \once \override Beam.positions = #'(-2.3 . -0.9) d' f' bes' d'') |
  \once \override Beam.positions = #'(-0.2 . -1.3) es''( a' f' a' \once \override Beam.positions = #'(-0.3 . -1.1) es''^> a' f' a' es''^> a' f' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.98)) \euterpes-bars "37.86 66.94 96.21 125.48" \euterpes-places "11.78 14.89 17.71 19.56 22.08 24.3 26.82 29.12 31.49 34.01 36.31 | 39.12 41.64 43.94 46.38 48.53 50.9 53.27 55.72 58.09 60.16 62.54 65.13 | 68.39 70.54 73.13 75.35 77.58 80.1 82.62 84.76 87.06 89.43 91.88 94.4 | 97.66 99.81 102.32 104.18 106.77 109.29 111.51 113.74 116.33 118.63 121.14 123.59"
  \once \override Beam.positions = #'(-2.8 . -3.2) bes'8 bes16^. bes^. \once \override Beam.positions = #'(-3.0 . -3.25) c'( bes) bes^. bes^. c'( bes) bes^. bes^. |
  bes'(^> bes) bes^. bes^. c'( bes) bes^. bes^. c'( bes) bes^. bes^. |
  \once \override Beam.positions = #'(-2.8 . -3.3) bes'(^> bes) bes^. bes^. bes'(^> bes) bes^. bes^. bes'(^> bes) bes^. bes^. |
  as'(^>_\markup { \fontsize #-1 \italic \bold "rall." } bes) bes^. bes^. g'(^> bes) bes^. bes^. \once \override Beam.positions = #'(-2.9 . -3.3) f'(^> bes) bes^. bes^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.13)) \euterpes-bars "39.64 68.61 96.84 125.78" \euterpes-places "11.93 14.37 16.45 19.04 21.34 23.93 26.08 28.3 30.9 33.12 35.64 37.71 | 41.12 43.49 45.64 48.01 50.38 52.61 55.05 57.42 59.87 62.02 64.24 66.76 | 70.09 72.02 74.24 76.54 78.76 80.99 83.36 85.73 87.95 90.25 92.62 94.77 | 98.47 100.77 103.07 105.36 108.1 110.25 112.55 114.85 117.07 119.14 121.59 124.18"
  \once \override Beam.positions = #'(-2.3 . -1.1) es'(_\markup { \fontsize #-1 \italic \bold "a tempo." } g') g'^. g'^. \once \override Beam.positions = #'(-2.1 . -2.3) es'( g') d'( g') es'( g') bes( g') |
  \once \override Beam.positions = #'(-2.3 . -1.1) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.3 . -2.1) es'( g') d'( g') \once \override Beam.positions = #'(-3.1 . -3.1) es'( g') bes( g') |
  f'( as') as'^. as'^. \once \override Beam.positions = #'(-1.2 . -0.3) g'(\< bes') as'( c'') bes'( d'') c''( es'')\! |
  d''(\> f'') f''^. f''-. as'( c'') c''^.\! c''^. \once \override Beam.positions = #'(-1.9 . -2.3) bes'( d') d'^. d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.38)) \euterpes-bars "39.57 68.2 96.8 125.48" \euterpes-places "11.78 14.23 16.37 18.75 21.04 23.49 25.86 28.01 30.6 32.9 35.42 37.49 | 41.12 43.05 45.42 47.87 50.24 52.46 54.83 57.05 59.57 61.87 64.09 66.46 | 69.65 71.58 74.02 76.32 78.76 80.76 83.13 85.36 87.8 90.02 92.4 94.54 | 98.25 100.47 102.77 105.14 107.66 110.03 112.33 114.85 116.92 119.22 121.22 123.96"
  \once \override Beam.positions = #'(-1.9 . -0.9) es'( g') g'^. g'^. es'( g') d'( g') es'( g') bes( g') |
  \once \override Beam.positions = #'(-2.3 . -1.2) es'( g') g'^. g'^. \once \override Beam.positions = #'(-2.2 . -2.2) es'( g') d'( g') es'( g') bes( g') |
  f'( as') as'^. as'^. \once \override Beam.positions = #'(-1.2 . -0.4) g'(\< bes') as'( c'') bes'( d'') c''( es'')\! |
  d''(\> f'') f''^. f''^. as'( c'') c''^. c''^. \once \override Beam.positions = #'(-2.0 . -2.4) bes'( d') d'^. d'^.\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.63)) \euterpes-bars "39.6 68.09 96.77 125.59" \euterpes-places "11.93 14.23 16.23 18.75 21.27 23.56 25.93 28.38 30.82 33.19 35.34 37.94 | 40.83 43.12 45.35 47.87 50.24 52.24 54.61 57.35 59.79 61.5 64.39 66.39 | 69.35 72.09 74.17 76.61 78.69 81.06 83.5 85.65 88.02 90.62 92.84 94.92 | 98.1 100.99 103.21 105.44 107.81 110.18 112.7 115.14 117.51 119.59 122.11 124.11"
  \once \override Beam.positions = #'(-2.1 . -0.9) es'( g') g'^. g'^. \once \override Beam.positions = #'(-1.8 . -2.2) g'( es') es'^. es'^. \once \override Beam.positions = #'(-2.9 . -3.4) es'( bes) bes^. bes^. |
  bes( g') g'^. g'^. \once \override Beam.positions = #'(-1.9 . -2.2) g'( es') es'^. es'^. es'( bes) bes^. bes^. |
  bes( ges') ges'^. ges'^. \once \override Beam.positions = #'(-1.9 . -2.2) ges'( es') es'^. es'-. es'( bes) bes^. bes^. |
  bes( g'!) g'^. g'^. \once \override Beam.positions = #'(-2.0 . -2.2) g'( es') es'^. es'^. es'( bes) bes^. bes^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.02)) \euterpes-bars "44.16 76.91 110.29 124.44" \euterpes-places "12.15 14.97 17.71 20.52 23.27 25.78 28.53 30.9 33.86 36.6 39.34 42.16 | 45.49 48.31 51.13 53.64 56.31 58.98 61.65 64.31 66.69 69.57 72.09 74.84 | 78.47 80.99 83.65 86.54 89.14 91.8 94.47 96.84 99.73 102.32 104.84 107.36 | 111.81 116.01 119.61"
  \once \override Beam.positions = #'(3.1 . 2.0) bes( g) g_. g_. \once \override Beam.positions = #'(2.6 . 2.7) g( bes) bes_. bes_.-\tweak extra-offset #'(1.9 . 0) _\markup { \italic "morendo." } \once \override Beam.positions = #'(3.1 . 2.0) bes( g) g_. g_. |
  \once \override Beam.positions = #'(3.0 . 2.1) bes( g) g_. g_. \once \override Beam.positions = #'(2.6 . 2.8) g( bes) bes_. bes_. \once \override Beam.positions = #'(3.0 . 2.1) bes( g) g_. g_. |
  \once \override Beam.positions = #'(3.0 . 2.2) bes( g) g_. g_. \once \override Beam.positions = #'(2.6 . 3.0) g( bes) bes_. bes_. \once \override Beam.positions = #'(3.0 . 2.1) bes( g) g_. g_. |
  es4_. r r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
