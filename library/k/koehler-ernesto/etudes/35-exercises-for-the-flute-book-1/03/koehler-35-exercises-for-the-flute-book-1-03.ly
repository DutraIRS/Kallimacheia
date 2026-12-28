\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 3 (Carl Fischer, 1905), printed page 4.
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
  left-margin = 9.70\mm
  right-margin = 9.70\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.27\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 4
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.1 \lower #4.5 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.05 \with-dimensions #'(0 . 0) #'(-5.05 . 0) \fill-line { \line { \hspace #0.95 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "3." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.38)) \euterpes-bars "29.44 52.39 75.95 97.98 118.89" \euterpes-places "10.94 14.59 18.82 21.96 25.46 | 31.23 35.6 38.74 42.17 45.75 49.17 | 53.92 58.22 61.65 65.15 68.58 73.11 | 77.48 80.84 84.34 88.14 91.2 94.77 | 99.74 104.19 107.54 111.19 114.77"
  \time 3/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.1 . 0.5) \tempo "Allegro." \autoBreaksOff a8(-\tweak extra-offset #'(-0.7 . 0.4) \mf bes b d' c'4) |
  \once \override Beam.positions = #'(-3.6 . -1.9) c'8( b c' a' g' f') |
  \once \override Beam.positions = #'(-2.4 . -0.9) e'( dis' e' g' bes' d''!) |
  \once \override Beam.positions = #'(-0.8 . -3.4) c''( bes' g' e' c' bes) |
  \once \override Beam.positions = #'(2.1 . 3.6) g( gis a c' bes4) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.76)) \euterpes-bars "30.93 54.39 80.33 102.14 125.64" \euterpes-places "9.34 12.69 16.34 20.06 23.93 27.36 | 33.27 36.7 40.27 43.92 47.57 51.44 | 56.18 61.07 64.79 68.95 73.4 76.83 | 80.99 84.41 88.21 92 95.43 98.93 | 103.89 107.32 111.26 114.69 119.22 122.57"
  \once \override Beam.positions = #'(-3.5 . -2.1) bes8( a bes a' g' e') |
  \once \override Beam.positions = #'(-2.2 . -0.3) f'(\< e' f' a' bes'\! f'') |
  \once \override Beam.positions = #'(0.1 . -0.3) e''( es''\> d'' cis''\! c'' bes') |
  a'(-\tweak extra-offset #'(-0.2 . -1.1) \p f') d'^. d'^. d'^. d'^. |
  \once \override Beam.positions = #'(-1.3 . -3.8) a'( f') g'( e') cis'( a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.18)) \euterpes-bars "29.04 41.51 64.31 85.44 103.46 125.53" \euterpes-places "9.05 12.84 16.12 19.55 22.76 26.34 | 30.93 35.6 38.56 | 43.27 46.84 50.78 54.06 56.98 60.63 | 65.01 68.36 71.57 74.93 79.09 82.37 | 87.04 91.64 94.7 97.91 100.98 | 106.01 109.37 112.87 116.37 119.8 122.79"
  \once \override Beam.positions = #'(-5.0 . -3.2) d' e( f a d' f') |
  a'2( d''8) r |
  \once \override Beam.positions = #'(-2.7 . -3.9) g'( f') b^. b^. b^. b^. |
  g'( e') f'( d') b( g) |
  c'4 b8( c' d' c' |
  \once \override Beam.positions = #'(-3.4 . -3.4) b c' d' c' b c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.39)) \euterpes-bars "29.11 49.39 68.95 88.5 106.52 125.64" \euterpes-places "10.21 13.42 16.85 19.92 22.76 25.97 | 31.08 33.71 37.06 40.05 43.34 46.48 | 51.29 54.57 57.64 60.63 63.62 66.47 | 70.55 73.98 76.97 79.89 82.88 86.17 | 90.18 93.24 95.87 98.79 101.63 104.33 | 108.05 110.83 113.96 117.1 120.16 123.23"
  \once \override Beam.positions = #'(-3.3 . -3.0) bes!( c') g'( c') c''( c') |
  \once \override Beam.positions = #'(-3.4 . -2.8) bes( c') g'( c') c''( c') |
  \once \override Beam.positions = #'(-4.1 . -3.0) a( c') f'( c') a'( c') |
  \once \override Beam.positions = #'(-2.8 . -3.0) c''( c') d''( c') c''( c') |
  \once \override Beam.positions = #'(-2.8 . -4.2) a'( c') f'( a) c'( f) |
  \once \override Beam.positions = #'(-3.2 . -2.8) bes( c') g'( c') c''( c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.04)) \euterpes-bars "28.53 47.35 68.36 85.87 107.36 125.42" \euterpes-places "9.12 12.48 15.98 19.41 22.33 25.61 | 30.13 34.66 37.72 40.93 44.36 | 49.03 52.46 55.67 58.88 62.09 65.23 | 69.68 73.69 76.83 80.26 83.32 | 87.55 90.98 93.9 97.77 101.05 104.48 | 109.15 113.45 116.81 119.73 122.94"
  \once \override Beam.positions = #'(-3.3 . -2.9) bes( c') g'( c') c''( c') |
  f'4 \once \override Beam.positions = #'(3.5 . 3.5) f8_( a c') f^( |
  \once \override Beam.positions = #'(-3.6 . -0.9) a c'\< f' a' c'' f'')\! |
  f'4 \once \override Beam.positions = #'(3.3 . 3.3) f8_( a c') f^( |
  \once \override Beam.positions = #'(-3.5 . -0.9) a\< c' f' a' c'' f'')\! |
  f'4 \once \override Beam.positions = #'(3.6 . 3.8) d8_( a d') d^( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.01)) \euterpes-bars "28.89 47.5 67.67 86.35 105.5 125.34" \euterpes-places "8.9 12.48 15.98 19.19 22.76 25.9 | 30.64 35.02 38.16 41.44 44.8 | 48.88 52.46 55.81 58.95 61.87 65.08 | 69.24 74.13 77.48 80.55 83.61 | 87.77 92.59 95.58 99.08 102.44 | 106.89 111.12 115.71 119.14 122.65"
  \once \override Beam.positions = #'(-3.6 . -0.6) a d'\< f' a' d''\! f'') |
  f'4 \once \override Beam.positions = #'(3.8 . 3.8) d8_( a d') d^( |
  \once \override Beam.positions = #'(-3.4 . -0.7) a\< d' f' a' d''\! f'') |
  g'4 bes!8(-\tweak extra-offset #'(-0.4 . -0.2) \p d' e' bes) |
  g'4 bes!8( d' e' bes) |
  g'4 \once \override Beam.positions = #'(-3.5 . -3.5) a8( cis' e' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.64)) \euterpes-bars "27.87 46.69 65.81 84.56 104.62 125.34" \euterpes-places "9.12 13.57 17.88 21.01 24.22 | 29.48 33.34 36.84 40.42 43.92 | 48.23 52.82 55.74 59.46 62.67 | 67.34 71.5 75.37 78.5 81.35 | 86.02 90.47 93.97 97.69 101.2 | 106.3 110.63 115.13 118.85 122.28"
  g'4 \once \override Beam.positions = #'(-3.2 . -3.3) a8( cis' e' a) |
  g'4 bes8( d' e' bes) |
  g'4 bes8( d' e' bes) |
  g'4-\tweak extra-offset #'(-0.9 . 0.8) _\markup { \italic "allargando." } \once \override Beam.positions = #'(3.4 . 3.4) e8_( bes c' e) |
  g'4 \once \override Beam.positions = #'(3.3 . 3.5) e8_( bes c' e) |
  g'4 r8 fis'(\p g' fis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.61)) \euterpes-bars "30.86 57.53 82.48 103.27 125.45" \euterpes-places "9.48 13.86 17.15 20.65 24.3 28.02 | 32.69 36.99 40.35 43.78 48.23 51.51 | 58.15 61.58 66.17 70.26 75 79.31 | 84.56 87.92 92.08 95.58 99.15 | 105.35 109.66 113.23 116.22 119.36 122.65"
  g' fis' g' fis' g' fis') |
  \once \override Beam.positions = #'(-0.9 . -2.0) g'( \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-2.6 "dim." \hspace #6.92 } \once \override TextSpanner.dash-period = #9.90 \once \override TextSpanner.dash-fraction = #0.096 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #1.48 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(2.11 . 1.59) fis'\startTextSpan g' fis' f' e' |
  \once \override Beam.positions = #'(-1.8 . -3.5) es' d' cis' c' b bes\stopTextSpan) |
  \once \override Beam.positions = #'(-3.2 . -2.7) a(-\tweak extra-offset #'(-0.3 . 0.5) _\markup { \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN bes b d' c'4) |
  \once \override Beam.positions = #'(-3.2 . -1.9) c'8( b c' a' g' f') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.58)) \euterpes-bars "29.91 49.98 68.22 87.19 106.08 125.27" \euterpes-places "9.05 13.13 16.56 19.99 23.06 27 | 31.66 34.58 38.23 41 44.36 47.13 | 51.73 55.74 58.66 61.72 64.42 | 69.9 72.52 75.81 79.02 81.79 84.56 | 88.65 91.49 94.41 97.33 100.25 103.31 | 107.69 110.68 113.67 116.66 119.8 123.08"
  \once \override Beam.positions = #'(-2.4 . -0.7) e'(-\tweak extra-offset #'(-0.3 . -3.7) _\markup { \fontsize #1.5 \bold "Più vivo." } dis' e' g' bes' d''!) |
  \once \override Beam.positions = #'(-0.8 . -3.2) c''( bes' g' e' c' bes) |
  \once \override Beam.positions = #'(2.2 . 3.6) g( gis a c' bes4) |
  \once \override Beam.positions = #'(-3.7 . -1.9) bes8( a bes a' g' e') |
  \once \override Beam.positions = #'(-3.0 . -0.2) c'( e' g' bes' d'' c'') |
  \once \override Beam.positions = #'(-1.1 . -3.9) bes'( g' e' c' bes g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.40)) \euterpes-bars "31.52 54.76 78.07 102.65 125.34" \euterpes-places "9.19 13.13 16.56 20.36 23.93 27.29 | 33.42 36.84 40.78 44.29 48.15 51.58 | 56.47 60.05 63.62 67.56 70.99 75 | 79.96 83.68 87.26 91.27 94.92 98.71 | 104.55 108.13 111.99 115.57 118.78 122.35"
  \once \override Beam.positions = #'(2.7 . 4.0) f( a) c'_. c'_. c'_. c'_. |
  \once \override Beam.positions = #'(-3.6 . -1.9) a( c') f'^. f'^. f'^. f'^. |
  \once \override Beam.positions = #'(-3.0 . -3.0) e'( c') g'( c') e'( c') |
  \once \override Beam.positions = #'(-1.3 . 0.3) f'( a') c''^. c''^. c''^. c''^. |
  a'( c'') f''^. f''^. f''^. f''^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.55)) \euterpes-bars "29.99 53.19 76.75 101.12 125.64" \euterpes-places "9.48 12.99 16.49 20.28 23.49 26.63 | 31.52 34.66 38.3 42.17 46.69 50.12 | 55.01 58.59 61.94 65.59 69.9 73.32 | 78.8 83.03 86.68 90.76 94.41 97.77 | 103.02 106.67 110.46 114.33 119 122.43"
  e''( c'') g''( c'') e''( c'') |
  f''( c'') a'( bes' b' d'') |
  \once \override Beam.positions = #'(-0.8 . -1.2) c''( a') f'( g' gis' bes') |
  \once \override Beam.positions = #'(-2.0 . -2.8) a'( f') c'( d' e' g') |
  \once \override Beam.positions = #'(-2.9 . -3.9) f'( c') a( bes b! d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.18)) \euterpes-bars "30.57 53.95 77.34 99.55 112.14 124.21" \euterpes-places "9.41 13.21 16.42 20.06 24.08 27.14 | 32.1 35.68 39.11 42.9 47.13 50.49 | 55.74 59.24 62.53 66.25 70.55 73.62 | 78.87 82.44 85.22 89.08 92.59 95.87 | 101.2 104.99 108.56 | 113.82 117.62 121.32"
  \once \override Beam.positions = #'(3.5 . 3.1) c'( a) f( g gis bes) |
  \once \override Beam.positions = #'(3.6 . 3.4) a( c') f( g gis bes) |
  \once \override Beam.positions = #'(3.5 . 3.7) \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-2 "diminuendo." \hspace #2.03 } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.dash-period = #11.09 \once \override TextSpanner.dash-fraction = #0.086 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #3.55 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(2.65 . 0.40) a\startTextSpan( c') f( g gis bes) |
  \once \override Beam.positions = #'(3.4 . 3.9) a( c') f( g a c' |
  f'4) a' c'' |
  f'' r\stopTextSpan r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
