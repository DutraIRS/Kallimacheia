\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book III, No. 6 (Carl Fischer, 1905), printed page 14 to 15.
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
  left-margin = 9.24\mm
  right-margin = 9.24\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.84\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 14
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.1 \lower #4.3 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.86 \with-dimensions #'(0 . 0) #'(-4.86 . 0) \fill-line { \line { \hspace #1.04 \bold \fontsize #-2.5 "9090_17" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.9 \bold \fromproperty #'page:page-number-string \hspace #0.4 } } % printed page number
  oddFooterMarkup = \markup \raise #4.14 \with-dimensions #'(0 . 0) #'(-4.14 . 0) \fill-line { \line { \hspace #0.59 \bold \fontsize #-2.5 "9090_17" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "6." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.22)) \euterpes-bars "36.55 77.47 119.5" \euterpes-places "12.93 17.61 20.72 23.83 26.78 30.19 33.22 | 38.33 41.66 44.76 48.02 51.2 54.38 57.64 60.6 64.67 67.92 71.25 74.44 | 79.61 82.87 85.98 89.6 93.01 97.45 100.78 104.03 107.58 110.91 113.87 117.28"
  \time 3/4 \clef treble \key es \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.2 . 0.7) \tempo "Allegro." \autoBreaksOff \partial 2 r8-\tweak extra-offset #'(2.3 . 0.0) \pp \stemDown \once \override Beam.positions = #'(-4.1 . -3.4) g16( c') \stemNeutral \once \override Beam.positions = #'(-2.9 . -2.1) c'( d') d'( es') |
  es'( d') d'( g) g( f) f( d') d'( g) g( d') |
  \once \override Beam.positions = #'(-3.0 . -4.2) d'( c') c'( g) g( fis) fis( g) g( c') c'( es') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.59)) \euterpes-bars "47.87 86.57 125.71" \euterpes-places "11.25 14.28 17.31 20.42 23.6 26.56 29.52 32.78 35.74 38.99 42.1 45.36 | 49.65 52.53 55.49 58.53 61.93 65.78 69.03 71.92 75.25 78.21 81.09 84.5 | 88.57 91.68 94.63 97.82 100.92 104.62 107.81 111.06 114.17 117.28 120.09 123.49"
  es'( d') d'( g) g( f) f( d') \once \override Beam.positions = #'(-4.5 . -4.4) d'( g) g( d') |
  \once \override Beam.positions = #'(-3.1 . -4.3) d'( c') c'( g) \once \override Beam.positions = #'(2.3 . 2.3) g( fis) fis( g) \once \override Beam.positions = #'(-4.3 . -3.1) g( c') c'( g') |
  \once \override Beam.positions = #'(-2.7 . -4.0) g'( d') d'( g) g( fis) fis( g) \once \override Beam.positions = #'(-4.1 . -2.6) g( d') d'( g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.83)) \euterpes-bars "51.83 95.52 125.86" \euterpes-places "11.39 14.72 17.83 21.09 24.42 28.49 31.52 34.78 37.96 41.29 44.25 48.54 | 54.75 58.6 62 65.93 69.03 72.29 75.4 78.43 81.91 85.24 88.2 92.27 | 97.52 102.92 107.36 110.32 113.72 116.91 120.16 123.05"
  \once \override Beam.positions = #'(-2.8 . -4.0) g'( c') c'( g) g( fis) fis( g) \stemDown \once \override Beam.positions = #'(-4.4 . -3.4) g( c') c'( b) |
  \stemNeutral \once \override Beam.positions = #'(3.1 . 2.8) b( a) a( gis) \once \override Beam.positions = #'(2.6 . 3.1) gis( a) a( b) b( c') c'( cis') |
  d'4( \once \override Beam.positions = #'(-3.6 . -4.6) d''8) g16 g( c') c'( d') d'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.39)) \euterpes-bars "48.65 87.9 125.93" \euterpes-places "11.47 14.65 17.91 20.72 23.97 27.01 29.97 33 36.85 40.03 42.91 45.73 | 50.39 53.5 56.6 59.56 62.67 66 69.85 72.66 75.69 78.8 81.91 85.09 | 89.97 92.56 95.74 98.85 101.74 104.92 107.95 110.99 114.39 117.35 120.38 123.42"
  es') es'( d') d'( g) g( f) f( \once \override Beam.positions = #'(-3.4 . -4.6) d') d'( g) g( |
  d') d'( c') c'( g) g( fis) fis( g) g( c') c'( |
  \once \override Beam.positions = #'(-1.9 . -2.4) es') es'( d') d'( g) g( f) f( d') d'( g) g( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.61)) \euterpes-bars "48.32 87.46 125.93" \euterpes-places "11.47 14.58 17.54 20.42 23.6 26.78 30.56 33.52 36.92 39.73 42.77 45.73 | 50.02 52.98 56.09 58.9 62.3 64.82 68.29 71.25 75.18 78.06 80.95 84.13 | 89.83 92.71 95.52 98.63 101.89 105.14 107.88 110.99 114.09 117.65 120.68 123.86"
  d') d'( c') c'( \once \override Beam.positions = #'(2.4 . 1.9) g) g( fis) fis( g) g( c') c'( |
  g') g'( es') es'( c') c'( g) g( c') c'( es') es'( |
  as') as'( es') es'( c') c'( as) as( c') c'( es') es'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.55)) \euterpes-bars "49.76 88.35 125.9" \euterpes-places "12.5 15.76 18.87 21.98 24.86 27.89 31.3 34.26 37.51 40.55 43.65 46.76 | 51.72 54.83 57.94 60.6 64.3 66.89 70.07 73.33 76.58 79.32 82.35 85.53 | 90.2 92.93 96.11 99.07 101.96 104.99 108.18 111.13 114.32 117.13 120.24 123.27"
  a') a'( es') es'( c') c'( bes) bes( \once \override Beam.positions = #'(-2.3 . -1.2) d') d'( f') f'( |
  \once \override Beam.positions = #'(-0.1 . -1.1) bes') bes'( f') f'( \once \override Beam.positions = #'(-2.6 . -3.2) d') d'( bes) bes( \once \override Beam.positions = #'(-2.4 . -1.8) d') d'( f') f'( |
  c'') c''( as') as'( \once \override Beam.positions = #'(-1.9 . -2.3) f') f'( d') d'( \once \override Beam.positions = #'(-1.2 . -0.8) f') f'( as') as'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.90)) \euterpes-bars "47.5 85.13 125.86" \euterpes-places "11.47 14.58 17.46 20.5 23.68 26.71 29.82 32.41 35.74 38.92 42.1 44.84 | 49.43 52.53 55.42 58.23 61.56 64.74 67.63 70.59 73.77 76.58 79.61 82.57 | 88.12 91.08 94.19 97 101.07 103.88 108.32 111.5 114.46 117.35 120.75 123.79"
  d'') d''( c'') c''( bes') bes'( as') as'( g') g'( f') f'( |
  es') es'( d') d'( \once \override Beam.positions = #'(-2.8 . -3.4) c') c'( bes) bes( as) as( g) g( |
  \once \override Beam.positions = #'(2.3 . 2.0) ges) ges( f) f( \once \override Beam.positions = #'(1.2 . 1.2) e) e( es) es( d) d( es) es |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.77)) \euterpes-bars "67.81 125.93" \euterpes-places "11.54 14.8 17.98 20.87 23.9 26.93 30.19 33.3 36.4 39.07 42.62 45.65 48.91 51.94 54.98 58.16 61.26 64.37 | 70 73.03 76.14 79.24 82.35 85.46 88.64 91.68 94.86 98.11 101.22 104.55 107.36 110.62 113.8 117.28 120.01 123.34"
  \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.4 . 3.4) f16_>_( bes d)_> d_( bes f) } \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.5 . 3.5) f_( bes as) as_( bes f) } \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) f_( bes d) d_( bes f) } |
  \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.6 . 3.6) f_( bes d) d_( bes f) } \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) f_( bes as) as_( bes f) } \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) f_( bes d) d_( bes f) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.72)) \euterpes-bars "67.78 126.23" \euterpes-places "11.62 14.72 18.13 20.87 24.2 27.15 30.41 33.3 36.4 39.51 42.54 45.73 48.98 52.16 55.2 58.31 61.49 64.37 | 70 73.18 76.14 79.32 82.5 85.39 88.79 91.97 94.93 98.26 101.22 104.48 107.51 110.76 113.65 117.2 120.09 123.27"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.8) f_( bes d) d_( bes f) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.9) f_( bes g) g_( bes f) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.9 . 3.9) f_( bes d) d_( bes f) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.9 . 3.8) f_( bes d) d_( bes f) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) f_( bes g) g_(-\tweak extra-offset #'(0.5 . -0.1) ^\markup { \fontsize #-0.9 \italic \bold "rall." } bes f) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.9 . 3.9) f_( bes d) d_( bes d) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.70)) \euterpes-bars "67.59 125.9" \euterpes-places "11.69 14.65 17.98 20.79 24.05 27.3 30.34 33.44 36.55 39.36 42.62 45.8 48.83 52.02 55.12 57.94 61.34 64.3 | 70.07 73.03 76.21 79.24 82.43 85.39 88.79 91.9 94.86 98.11 101.15 104.33 107.51 110.76 113.72 117.13 120.09 123.27"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) es-\tweak extra-offset #'(0.2 . 0.4) \p-\tweak extra-offset #'(-1.4 . -0.4) ^\markup { \fontsize #-0.9 \italic \bold "a tempo." }( bes es f bes f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) g bes g as bes as } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.7 . 3.7) g bes g f bes f) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.9) es( bes es f bes f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.8) g bes g as bes as } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.8) g bes g f bes f) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.00)) \euterpes-bars "67.33 125.9" \euterpes-places "11.69 14.72 18.05 20.94 24.05 27.08 30.34 33.22 36.55 39.36 42.54 45.65 48.91 51.87 55.2 58.16 61.41 64.3 | 69.92 72.88 75.99 79.24 82.35 85.31 88.64 92.05 94.86 98.04 101 104.25 107.51 110.69 113.72 116.98 119.64 123.05"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.6 . 3.5) es( bes es d bes d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.6 . 3.6) es bes es f bes f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.6 . 3.6) g bes g es bes es) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.1 . 4.0) e( c' e f c' f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.1 . 3.9) g c' g as c' as } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.0 . 4.0) g c' g f c' f) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.98)) \euterpes-bars "67.44 125.82" \euterpes-places "12.43 15.46 18.65 21.75 24.94 28.04 31.15 34.18 37.29 40.33 43.36 46.69 49.72 52.61 55.72 58.6 61.78 64.89 | 70.29 73.18 76.28 79.54 82.65 85.53 88.64 91.75 95 98.11 101.07 104.11 107.21 110.47 113.5 116.61 119.72 123.05"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.2 . 4.2) e( c' e f c' f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.3 . 4.3) g c' g as c' as } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.4 . 4.1) g c' g f c' f) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(4.4 . 4.0) es!( c' es d bes d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.9 . 3.9) f bes f g bes g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.8 . 3.0) as bes as d g f) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.80)) \euterpes-bars "67.7 125.71" \euterpes-places "11.62 14.87 17.83 20.87 24.2 27.08 30.41 33.3 36.63 39.51 42.62 45.87 49.06 52.24 55.2 58.16 61.41 64.37 | 70 73.1 76.14 79.24 82.43 85.31 88.57 92.05 94.86 98.11 101.44 104.33 107.73 110.76 113.65 116.98 119.79 123.27"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { es'(-\tweak extra-offset #'(-0.1 . -0.4) \pp bes' es' f' bes' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { g' bes' g' as' bes' as' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-0.9 . -1.3) g' bes' g' f' bes' f') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { es'( bes' es' f' bes' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { g' bes' g' as' bes' as' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-0.9 . -2.1) g' bes' g' es' bes' es') } |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.57)) \euterpes-bars "67.79 125.44" \euterpes-places "12.11 15.41 18.42 21.65 24.81 28.04 31.2 34.21 37.66 40.59 43.67 46.76 49.69 53 56.15 59.38 62.39 65.33 | 69.44 72.67 75.53 78.98 81.84 84.93 88.08 91.09 94.17 97.4 100.41 103.86 106.95 110.18 113.41 116.86 119.72 122.73"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { c'( as' c' d' as' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { es' as' es' f' as' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.0 . -2.3) es' as' es' d' as' d') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { c'( as' c' d' as' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.2 . -2.0) es' as' es' f' as' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.0 . -2.4) es' as' es' d' as' d') } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.28)) \euterpes-bars "77.95 125.44" \euterpes-places "12.04 15.93 19.23 23.12 26.79 30.39 33.98 37.66 41.18 45.07 49.25 53.14 56.81 60.26 63.71 67.46 71.05 74.5 | 80.15 83.53 87.27 91.24 94.83 98.58 102.47 106.07 110.32 114.21 118.98 122.58"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.9 . -3.2) c'( as' c' bes g' bes } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-3.8 . -5.1) as f' as g des' f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.6 . 4.0) es bes f g c' bes) } |
  \once \override Beam.positions = #'(2.9 . 2.7) as(-\tweak extra-offset #'(-0.8 . 0.6) \f-\tweak extra-offset #'(-1.8 . 0.7) ^\markup { \fontsize #-0.5 \italic \bold "energico." } es) f( g) \once \override Beam.positions = #'(3.1 . 3.2) as( g) bes( as) \once \override Beam.positions = #'(-3.4 . -3.1) c'( bes) des'( c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.70)) \euterpes-bars "49.69 87.13 125.52" \euterpes-places "12.04 15.27 18.94 22.02 26.06 29.21 31.71 34.72 37.88 40.74 44.48 47.27 | 51.01 54.54 57.18 60.34 63.13 66.06 69.73 72.52 76.34 79.13 81.92 84.93 | 88.89 93.15 95.86 98.95 101.59 104.52 107.68 111.57 114.29 117.22 120.31 123.02"
  \once \override Beam.positions = #'(-2.2 . -2.3) f'( es' d'! es') \once \override Beam.positions = #'(-2.8 . -2.9) des'( c') es'( des') \once \override Beam.positions = #'(-1.9 . -1.9) f'( es') g'!( f') |
  \once \override Beam.positions = #'(-0.8 . -0.8) as'( g') bes'( as') c''( bes') des''( c'') d''( es'' f'' g'') |
  as''( des'') f''( as') \once \override Beam.positions = #'(-1.8 . -2.4) des''( f') as'( des') \once \override Beam.positions = #'(-4.6 . -2.7) f( as des' f') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.35)) \euterpes-bars "47.38 87.2 125.33" \euterpes-places "11.89 14.75 17.32 20.48 23.42 26.5 29.29 32.44 36.19 39.05 41.84 44.85 | 48.59 51.75 54.46 57.69 61.14 64.81 67.75 71.35 73.92 77.15 80.89 83.9 | 88.89 91.9 94.76 97.84 100.71 103.72 106.73 109.59 113.11 116.27 120.31 123.02"
  \once \override Beam.positions = #'(0.2 . -0.3) as''( c'') es''( as') \once \override Beam.positions = #'(-1.9 . -2.8) c''( es') as'( c') d!( es g bes) |
  f''( d'') es''( c'') \once \override Beam.positions = #'(0.1 . -1.2) des''( a') bes'( fis') g'( es' des' bes) |
  \once \override Beam.positions = #'(2.9 . 2.9) as( es) f( g) \once \override Beam.positions = #'(3.2 . 3.3) as( g) bes( as) \once \override Beam.positions = #'(-3.2 . -2.7) c'( bes) des'( c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.80)) \euterpes-bars "48.59 87.42 125.7" \euterpes-places "12.26 15.27 18.79 21.95 25.32 28.19 31.12 34.06 37.14 40.15 42.57 45.73 | 50.28 52.85 55.93 59.01 61.66 64.81 68.26 71.42 75.38 78.25 81.04 83.75 | 89.11 93.07 96.16 99.46 102.1 105.4 108.19 112.23 114.95 117.88 120.75 123.61"
  \once \override Beam.positions = #'(-1.9 . -2.3) f'( es' d'! es') \once \override Beam.positions = #'(-3.1 . -2.8) des'( c') es'( des') \once \override Beam.positions = #'(-1.8 . -1.8) f'( es') g'( f') |
  \once \override Beam.positions = #'(-0.9 . -0.8) as'( g') bes'( as') c''( bes') des''( c'') d''( es'' f'' g'') |
  as''( des'') f''( as') \once \override Beam.positions = #'(-1.2 . -2.4) des''( f') as'( des') \once \override Beam.positions = #'(-4.5 . -3.0) f( as des' f') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.79)) \euterpes-bars "44.26 83.09 125.59" \euterpes-places "11.82 14.46 17.32 19.89 22.68 25.54 28.63 31.05 33.84 36.55 39.05 41.77 | 45.51 48.37 51.16 54.24 57.77 61.29 63.64 67.24 70.83 74.21 77.37 80.89 | 85.95 89.26 92.85 96.16 99.24 102.84 106.58 109.74 113.33 116.71 119.35 123.39"
  as''( c'') es''( as') \once \override Beam.positions = #'(-1.9 . -2.9) c''( es') as'( c') \once \override Beam.positions = #'(2.8 . 3.3) d( es bes as) |
  \once \override Beam.positions = #'(2.3 . 1.9) g-. es( f) e( \once \override Beam.positions = #'(2.2 . 2.3) fis) f( g) fis( gis) g( a) as( |
  \once \override Beam.positions = #'(3.2 . 3.3) bes!) a( b) bes( c') ces'( des') c'( d'\<) des'( es') d'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.22)) \euterpes-bars "51.6 91.38 125.81" \euterpes-places "13.14 16.66 19.3 22.53 25.84 29.21 31.78 35.45 38.9 42.28 45.73 49.25 | 54.02 57.25 60.56 63.86 66.43 69.73 72.81 76.19 79.71 83.09 85.59 89.33 | 92.49 94.91 98.65 101.29 103.94 106.65 109.07 111.42 114.58 117.96 120.67 123.83"
  e') es'( f') e'( \once \override Beam.positions = #'(-1.2 . -1.3) fis') f'( g') fis'( gis') g'( a') as'( |
  bes'!) a'( b') bes'( c'') ces''( des'') c''( d'') des''( es'') d''\! |
  \once \override Beam.positions = #'(0.1 . -0.3) f''(-\tweak extra-offset #'(-0.1 . -0.4) \ff es'' des'' c'' \once \override Beam.positions = #'(-0.2 . -1.2) bes' as' g' f' es' des' c' bes) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.46)) \euterpes-bars "54.61 85.22 125.66" \euterpes-places "12.11 15.41 18.79 22.68 25.84 29.87 33.69 37.66 41.91 44.77 48.45 51.67 | 56.89 62.02 66.28 69.29 72.81 75.75 78.91 81.99 | 87.27 90.21 93.59 96.82 100.05 103.13 106.51 109.44 113.04 116.64 119.64 123.02"
  \stemDown \once \override Beam.positions = #'(-4.3 . -3.6) as( g bes des' \stemNeutral \once \override Beam.positions = #'(-1.9 . -2.3) f' e' es' d' \once \override Beam.positions = #'(3.8 . 2.8) des' bes f g) |
  as4( \once \override Beam.positions = #'(-3.2 . -4.0) as'8)\fermata \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-1.3 . 0.6) \tempo "Tempo I." g16(-\tweak extra-offset #'(0.4 . 0.1) \p c') \once \override Beam.positions = #'(-2.9 . -2.7) c'( d') d'( es') |
  es'( d') d'( g) \once \override Beam.positions = #'(2.8 . 4.2) g( f) f( d') d'( g) g( d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.30)) \euterpes-bars "49.18 87.02 125.99" \euterpes-places "12.33 15.63 18.57 21.58 24.59 28.55 31.56 34.65 37.36 40.66 43.75 46.76 | 50.87 53.73 56.67 59.68 62.76 65.91 69 71.93 75.09 78.1 81.04 84.19 | 88.74 91.97 94.69 97.92 101 105.04 108.05 110.84 114.43 117.08 120.08 123.39"
  \once \override Beam.positions = #'(-2.9 . -4.1) d'( c') c'( g) g( fis) fis( g) g( c') c'( es') |
  es'( d') d'( g) g( f) f( d') d'( g) g( d') |
  \once \override Beam.positions = #'(-3.1 . -4.3) d'( c') c'( g) g( fis) fis( g) \once \override Beam.positions = #'(-4.2 . -3.1) g( c') c'( g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.35)) \euterpes-bars "48.04 86.36 125.96" \euterpes-places "12.33 15.12 18.2 20.99 24.15 27.89 30.61 33.47 36.7 39.49 42.43 45.22 | 49.99 52.85 55.34 58.5 61.58 65.33 68.34 71.13 74.06 76.78 79.93 83.75 | 89.11 92.78 96.01 99.46 102.69 105.33 108.34 111.57 114.21 117 120.16 123.76"
  \once \override Beam.positions = #'(-2.7 . -4.1) g'( d') d'( g) g( fis) fis( g) \once \override Beam.positions = #'(-4.2 . -3.1) g( d') d'( g') |
  \once \override Beam.positions = #'(-2.9 . -4.1) g'( c') c'( g) \once \override Beam.positions = #'(2.3 . 2.3) g( fis) fis( g) \stemDown \once \override Beam.positions = #'(-4.4 . -3.6) g( c') c'( b) |
  \stemNeutral \once \override Beam.positions = #'(3.2 . 2.6) b( a) a( gis) \once \override Beam.positions = #'(2.7 . 3.0) gis( a) a( b) b( c') c'( cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.24)) \euterpes-bars "43.86 84.12 125.77" \euterpes-places "12.4 18.42 23.12 26.42 29.8 33.03 36.33 39.78 | 44.48 47.86 51.53 54.98 58.13 61.29 64.59 68.04 71.57 74.72 78.1 81.55 | 85.44 89.04 92.19 95.57 99.02 102.1 106.43 110.4 113.55 116.56 119.72 122.95"
  d'4( \once \override Beam.positions = #'(-3.6 . -4.3) d''8) g16-. g'-. \once \override Beam.positions = #'(-2.9 . -2.6) c'-. c''-. d'-. d''-. |
  \once \override Beam.positions = #'(-2.0 . -2.2) es'-. es''-. d'-. d''-. \once \override Beam.positions = #'(-4.2 . -4.6) g-. g'-. f-. f'-. \once \override Beam.positions = #'(-3.6 . -4.2) d'-. d''-. g-. g'-. |
  \once \override Beam.positions = #'(-2.7 . -2.9) d'-. d''-. c'-. c''-. \once \override Beam.positions = #'(-4.3 . -4.8) g-. g'-. fis-. 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis'-. \once \override Beam.positions = #'(-4.6 . -2.9) g-. g'-. c'-. c''-. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.05)) \euterpes-bars "47.82 86.61 125.99" \euterpes-places "12.59 15.45 18.39 21.4 24.7 27.49 30.65 33.58 36.52 39.23 42.39 44.96 | 49.58 52.3 55.6 58.1 61.18 64.41 68.08 71.9 74.76 77.7 80.85 83.71 | 88.56 91.64 94.8 97.95 101.11 104.27 108.3 112.05 115.2 117.92 120.93 123.72"
  \once \override Beam.positions = #'(-1.9 . -2.3) es'-. es''-. d'-. d''-. \once \override Beam.positions = #'(-4.5 . -4.7) g-. g'-. f-. f'-. \once \override Beam.positions = #'(-3.9 . -4.4) d'-. d''-. g-. g'-. |
  \once \override Beam.positions = #'(-2.6 . -2.9) d'-. d''-. c'-. c''-. g-. g'-. fis-. fis'-. \once \override Beam.positions = #'(-4.0 . -2.9) g-. g'-. c' c'' |
  \once \override Beam.positions = #'(-1.0 . -1.2) g' g'' es' es'' g g' fis fis' \once \override Beam.positions = #'(-4.0 . -3.1) g g' c' c'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.24)) \euterpes-bars "57.91 105.4 124.64" \euterpes-places "12.55 16.07 20.11 23.78 27.89 31.56 35.45 39.2 43.16 46.9 50.87 54.46 | 59.9 63.71 67.53 71.27 75.31 78.83 82.94 86.76 90.8 94.17 97.92 102.03 | 107.39 113.14 118.89"
  \once \override Beam.positions = #'(-2.0 . -2.4) es' es'' c' c'' \once \override Beam.positions = #'(4.8 . 4.8) es es' d d' \once \override Beam.positions = #'(-5.3 . -4.2) es es' g g' |
  c' c'' as as' \once \override Beam.positions = #'(-4.4 . -4.4) g g' f f' \once \override Beam.positions = #'(4.9 . 4.7) es es' d d' |
  \partial 1 c4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
