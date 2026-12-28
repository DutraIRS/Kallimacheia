\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 6 (Carl Fischer, 1905), printed page 8 to 9.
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
  left-margin = 10.04\mm
  right-margin = 10.04\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.90\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 8
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.9 \lower #4.3 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.54 \with-dimensions #'(0 . 0) #'(-4.54 . 0) \fill-line { \line { \hspace #0.50 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.8 \bold \fromproperty #'page:page-number-string \hspace #0.7 } } % printed page number
  oddFooterMarkup = \markup \raise #5.10 \with-dimensions #'(0 . 0) #'(-5.10 . 0) \fill-line { \line { \hspace #0.79 \bold \fontsize #-2.5 "9089_18" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "6." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.56)) \euterpes-bars "20.04 40.83 59.28 79.6 98.7 118.78" \euterpes-places "10.5 13.88 17.48 | 23.02 27.27 30.79 34.32 37.91 | 42.01 46.54 49.57 53.02 56.4 | 62.3 66.55 70 73.24 76.69 | 81.22 85.82 89.35 92.59 95.9 | 100.07 104.6 108.99 112.44 115.75"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 6/8 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.9 . 0.6) \tempo "Presto." \autoBreaksOff \partial 4. d'8( f' a') |
  cis'4(^> d'8) \once \override Beam.positions = #'(3.4 . 2.2) bes( a f) |
  d4 r8 d'( f' a') |
  cis'4(^> d'8) \once \override Beam.positions = #'(3.3 . 2.6) bes( a f) |
  d4 r8 \once \override Beam.positions = #'(1.9 . 3.0) d(\< f a)\! |
  bes4(_> a8) \once \override Beam.positions = #'(2.3 . 4.2) f(\< a d')\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.61)) \euterpes-bars "27.23 46.4 65.43 85.9 105.54 124.67" \euterpes-places "9.14 13.6 17.19 20.65 23.88 | 28.63 32.95 36.62 40.14 43.31 | 48.06 51.9 55.9 59.28 62.88 | 68.2 72.88 76.33 79.64 83.31 | 88.7 92.78 96.19 99.57 102.88 | 108.06 112.23 115.39 118.99 122.08"
  e'4(^> d'8) a\<( d' f'\!) |
  g'4(^> f'8) \once \override Beam.positions = #'(-1.2 . -2.2) f'( e' d' |
  e'4) r8 \once \override Beam.positions = #'(-1.9 . -0.8) e'(^. g' a') |
  dis'4(^> e'8) bes( a e) |
  cis4 r8 \once \override Beam.positions = #'(-1.9 . -0.9) e'( g' a') |
  dis'4(^> e'8) \once \override Beam.positions = #'(3.2 . 2.6) bes( a e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.64)) \euterpes-bars "26.8 45.22 63.99 84.32 104.82 124.82" \euterpes-places "10.29 14.83 17.55 20.86 23.74 | 28.06 32.52 36.33 39.42 42.73 | 46.76 50.93 53.96 57.55 61.08 | 65.97 69.78 73.16 77.48 81.87 | 86.04 89.9 93.6 96.9 100.29 | 105.47 108.63 111.8 115.32 118.63 122.01"
  cis4 r8 cis(\< e g)\! |
  bes4(_> a8) \once \override Beam.positions = #'(1.9 . 3.0) e(\< g a)\! |
  d'4(^> cis'8) \once \override Beam.positions = #'(2.3 . 3.7) g(\< a cis')\! |
  bes'4(^> a'8) \once \override Beam.positions = #'(-0.1 . -0.9) a'( gis' g' |
  f'4) r8 \once \override Beam.positions = #'(-1.2 . -0.0) f'( a' d'') |
  \once \override Beam.positions = #'(-2.1 . -0.4) e'( g' c'') d'( f' bes') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.21)) \euterpes-bars "26.8 46.26 64.96 83.74 104.24 124.89" \euterpes-places "10.14 13.17 16.19 18.85 21.65 24.68 | 28.49 31.37 34.24 36.83 40.93 43.74 | 47.84 50.57 53.38 57.05 60.07 62.59 | 66.4 69.35 72.73 75.54 78.92 82.01 | 86.4 89.64 92.73 95.54 98.7 101.8 | 106.19 109.13 112.16 116.19 119.21 122.3"
  \once \override Beam.positions = #'(-3.0 . -1.2) cis'( e' a') bes( d' g') |
  \once \override Beam.positions = #'(-3.5 . -1.9) a( d' f') \once \override Beam.positions = #'(-3.7 . -2.3) a( cis' e') |
  \once \override Beam.positions = #'(3.8 . 2.4) d'( a f) \once \override BreathingSign.text = \markup \fontsize #0.6 "(,)" \once \override BreathingSign.extra-offset = #'(0.46 . 1.29) \breathe \once \override Beam.positions = #'(-1.3 . -0.1) f'( d'') a'^. |
  \once \override Beam.positions = #'(-2.0 . -0.9) e'( c'') g'^. \once \override Beam.positions = #'(-2.3 . -1.1) d'( bes') f'^. |
  \once \override Beam.positions = #'(-2.9 . -1.8) cis'( a') e'^. \once \override Beam.positions = #'(-3.4 . -2.2) bes( g') d'^. |
  \once \override Beam.positions = #'(-3.9 . -2.4) a( f') d'^. \once \override Beam.positions = #'(-4.0 . -2.3) gis( e') d'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.04)) \euterpes-bars "26.69 45 63.63 83.09 103.09 125.03" \euterpes-places "10.5 12.95 16.98 19.14 22.45 25.18 | 29.21 32.23 34.82 37.41 40.36 42.88 | 47.55 49.86 53.6 56.19 58.92 61.65 | 66.26 69.28 72.01 75.47 77.62 80.57 | 85.97 88.63 91.8 94.82 97.84 100.72 | 104.96 108.78 112.52 115.39 118.99 122.88"
  \once \override Beam.positions = #'(3.8 . 2.7) cis' a( gis \once \override Beam.positions = #'(3.2 . 3.2) a bes a |
  \once \override Beam.positions = #'(2.3 . 1.2) gis) d_( e f e d |
  \once \override Beam.positions = #'(-5.7 . -3.4) cis) a'( gis' a' bes' a' |
  \once \override Beam.positions = #'(-1.9 . -2.2) gis') d'( e' \once \override Beam.positions = #'(-1.4 . -2.3) f' e' d') |
  \once \override Beam.positions = #'(-2.9 . -1.9) cis'( a' e') cis''( a' e'') |
  \once \override Beam.positions = #'(0.2 . -0.8) d''( b' gis' e' dis' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.01)) \euterpes-bars "27.23 48.42 67.48 87.01 107.41 125.03" \euterpes-places "10.5 12.95 16.04 19.57 22.3 24.89 | 28.85 32.52 35.9 38.78 42.59 46.19 | 50.14 53.74 56.47 59.35 62.09 64.82 | 69.06 72.66 75.61 78.63 81.29 84.24 | 88.78 92.37 95.25 98.49 101.22 104.1 | 108.99 112.52 115.54 118.4 122.6"
  \once \override Beam.positions = #'(-3.2 . -1.9) cis'( a' e') cis''( a' e'') |
  \once \override Beam.positions = #'(0.2 . -0.8) d''( b' gis' \once \override Beam.positions = #'(-1.9 . -3.3) e' d'! b) \once \override BreathingSign.extra-offset = #'(-0.50 . 0.90) \breathe |
  \once \override Beam.positions = #'(-3.5 . -1.9) a( cis' a') \once \override Beam.positions = #'(-3.7 . -1.9) a( cis' a') |
  \once \override Beam.positions = #'(-3.7 . -2.2) a( cis' a') \once \override Beam.positions = #'(-3.6 . -2.0) a( d' a') |
  \once \override Beam.positions = #'(-3.7 . -2.0) a( dis' a') \once \override Beam.positions = #'(-3.6 . -1.8) a( e' a') |
  \once \override Beam.positions = #'(-3.9 . -1.9) a( f' a') r4 r8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.80)) \euterpes-bars "27.52 49.82 69.64 87.05 106.69 124.96" \euterpes-places "9.5 13.45 17.41 20.6 24.6 | 29.28 32.59 35.54 37.13 40.43 43.09 46.62 | 53.02 56.83 59.86 63.02 65.97 | 71.15 74.73 77.77 80.93 84.17 | 89.85 93.74 97.19 100.21 103.38 | 108.13 112.29 115.61 119.06 122.23"
  \once \override Beam.positions = #'(-3.3 . -1.3) a(-\tweak extra-offset #'(0.8 . 0) _\markup { \fontsize #-0.4 \italic "rit." } fis' a') r4 r8 |
  \once \override Beam.positions = #'(-3.6 . -1.9) a( g' bes'16) r-\tweak extra-offset #'(0.5 . -1.7) \fermata d'8(-\tweak extra-offset #'(0.1 . -0.3) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." } f' a') |
  cis'4(^> d'8) bes( a f |
  d4) r8 d'( f' a') |
  cis'4(^> d'8) \once \override Beam.positions = #'(3.1 . 2.6) bes( a f |
  d4) r8 \once \override Beam.positions = #'(1.3 . 3.1) d( f a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.54)) \euterpes-bars "27.66 46.22 65.11 83.96 103.67 124.6" \euterpes-places "9.14 13.52 17.77 21.44 24.82 | 29.35 33.67 36.98 39.86 43.45 | 48.06 52.52 55.83 58.85 62.16 | 66.83 71.33 74.53 78.13 81.08 | 86.76 90.72 93.96 97.34 100.86 | 106.83 111.2 114.67 118.06 121.58"
  bes4(^> a8) \once \override Beam.positions = #'(2.8 . 4.1) f( a d') |
  e'4(^> d'8) \once \override Beam.positions = #'(-3.5 . -1.9) a( d' f') |
  g'4(^> f'8) \once \override Beam.positions = #'(-1.2 . -2.3) f'( e' d' |
  e'4) r8 \once \override Beam.positions = #'(-2.0 . -1.0) e'( g' a') |
  dis'4(^> e'8) bes( a e) |
  cis4 r8 \once \override Beam.positions = #'(-1.9 . -1.0) e'( g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.91)) \euterpes-bars "27.84 48.45 67.95 86.4 106.33 124.78" \euterpes-places "10.72 14.96 18.42 22.09 25.4 | 30.86 35.03 38.56 41.94 45.47 | 49.86 54.03 58.49 61.58 65.03 | 69.14 74.17 77.41 80.43 83.81 | 87.91 92.08 95.61 99.85 103.88 | 107.98 112.12 115.18 118.7 121.87"
  dis'4(^> e'8) bes( a e) |
  cis4 r8 \once \override Beam.positions = #'(1.0 . 2.5) cis( e g) |
  bes4(^> a8) e( g a) |
  d'4(^> cis'8) \once \override Beam.positions = #'(2.7 . 3.3) g( a cis') |
  bes'4(^> a'8) \once \override Beam.positions = #'(-0.2 . -1.2) a'( gis' g'! |
  f'4) r8 \once \override Beam.positions = #'(-1.2 . 0.1) f'( a' d'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.50)) \euterpes-bars "24.86 42.95 60.72 78.42 94.35 109.93 124.6" \euterpes-places "9.42 12.3 14.89 17.48 19.78 23.02 | 27.55 30.29 32.81 35.47 38.27 40.93 | 44.53 47.05 49.71 52.45 55.83 58.49 | 62.3 65.18 67.7 71.08 73.88 76.33 | 80 82.8 85.47 87.91 90.5 92.73 | 96.9 99.06 101.58 103.74 105.83 108.27 | 111.15 113.02 115.39 117.84 119.93 123.02"
  \once \override Beam.positions = #'(-2.0 . -0.4) e'( g' c'') \once \override Beam.positions = #'(-2.4 . -0.8) d'( f' bes') |
  \once \override Beam.positions = #'(-3.1 . -1.3) cis'( e' a') bes( d' g')-\tweak extra-offset #'(1.1 . -3.1) _\markup { \fontsize #2 \bold "L’istesso tempo." } |
  \once \override Beam.positions = #'(-3.8 . -2.4) a( d' f') \once \override Beam.positions = #'(-3.7 . -2.3) a( cis' e') |
  \once \override Beam.positions = #'(4.0 . 2.3) d'( a f) \once \override BreathingSign.text = \markup \fontsize #0.6 "(,)" \once \override BreathingSign.extra-offset = #'(0.10 . 1.08) \breathe \once \override Beam.positions = #'(-1.4 . -0.2) f'( d'') a' |
  \once \override Beam.positions = #'(-1.9 . -0.8) e'( c'') g' \once \override Beam.positions = #'(-2.2 . -1.3) d'( bes') f' |
  \once \override Beam.positions = #'(-3.2 . -1.8) cis'( a') e'^. \once \override Beam.positions = #'(-3.3 . -2.3) bes( g') d'^. |
  \once \override Beam.positions = #'(-3.9 . -2.6) a( f') d'^. \once \override Beam.positions = #'(-3.8 . -2.6) a( e') cis'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.40)) \euterpes-bars "23.88 40.83 63.52 83.7 106.62 124.75" \euterpes-places "9.86 12.88 17.27 20 | 25.61 29.21 33.45 36.4 | 45.11 47.98 51.08 54.68 57.48 61.01 | 65.18 68.42 71.65 74.82 77.55 80.93 | 86.69 90 93.31 97.12 99.85 103.52 | 108.34 113.02 117.91 122.01"
  d'-\tweak extra-offset #'(-0.6 . -0.4) _\markup { \fontsize #-1 \italic \bold "allargando e dim." } \once \override BreathingSign.extra-offset = #'(-0.43 . 0.27) \breathe d'4~ d'8 d'4~ |
  d'8 d'4~ d'8 d'4 \once \override BreathingSign.extra-offset = #'(-0.14 . 0.34) \breathe |
  \key bes \major \bar "||" \once \override Beam.positions = #'(4.0 . 2.7) d'8( bes f \once \override Beam.positions = #'(2.8 . 3.2) d_> bes f |
  \once \override Beam.positions = #'(4.1 . 2.9) d'_> bes f \once \override Beam.positions = #'(2.8 . 3.2) d bes f) |
  \once \override Beam.positions = #'(4.1 . 2.7) cis'(_> bes f \once \override Beam.positions = #'(4.0 . 2.5) d' bes f |
  f'4) \once \override BreathingSign.extra-offset = #'(0.23 . 0.70) \breathe f'8 \acciaccatura a'8 g'4(-\tweak extra-offset #'(-0.9 . -0.9) _\markup { \fontsize #-0.4 \italic \bold "rall." }-\tweak extra-offset #'(0.6 . -1.7) \fermata f'8) |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.61)) \euterpes-bars "28.77 47.87 68.44 86.2 105.05 124.43" \euterpes-places "10.54 13.79 16.75 20.36 23.39 26.21 | 30.4 33.14 36.46 39.49 42.31 45.2 | 50.9 54 56.82 59.85 62.67 65.77 | 70.1 74.22 79.63 83.75 | 87.65 90.68 93.86 96.96 99.85 102.45 | 106.56 109.6 112.99 116.17 118.84 121.73"
  \once \override Beam.positions = #'(3.7 . 2.1) c'(-\tweak extra-offset #'(0.5 . 0.4) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." }_> a f \once \override Beam.positions = #'(2.2 . 3.0) es a f |
  \once \override Beam.positions = #'(3.6 . 2.2) c'_> a f \once \override Beam.positions = #'(2.4 . 3.1) es a f) |
  \once \override Beam.positions = #'(3.4 . 2.6) b(_> a f \once \override Beam.positions = #'(3.6 . 2.4) c'_> a f |
  f'4) \once \override BreathingSign.extra-offset = #'(-0.13 . 0.64) \breathe f'8-\tweak extra-offset #'(0.6 . -0.8) _\markup { \fontsize #-1 \italic \bold "rall" } \acciaccatura a'8 g'4(-\tweak extra-offset #'(0.5 . -2.0) \fermata f'8) |
  \once \override Beam.positions = #'(3.9 . 2.7) d'(-\tweak extra-offset #'(-1.6 . 0.2) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." } bes f \once \override Beam.positions = #'(2.7 . 3.3) d bes f |
  \once \override Beam.positions = #'(3.9 . 2.9) d' bes f \once \override Beam.positions = #'(2.6 . 3.1) d bes f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.99)) \euterpes-bars "28.16 44.55 62.38 81.87 102.95 124.65" \euterpes-places "11.91 14.51 17.18 19.57 22.74 25.49 | 29.75 33.14 38.77 41.95 | 46.13 48.88 51.33 54.51 57.11 60.07 | 63.97 66.78 69.96 72.56 75.95 79.27 | 83.39 87.14 89.67 93.57 96.53 100.14 | 104.54 107.36 110.17 114.14 117.03 119.69 122.66"
  \once \override Beam.positions = #'(3.7 . 2.8) cis'(_> bes f \once \override Beam.positions = #'(4.2 . 2.9) d'_> bes f |
  f'4)-\tweak extra-offset #'(2.5 . -0.4) _\markup { \fontsize #-0.5 \italic "rall." } \once \override BreathingSign.extra-offset = #'(-0.14 . 0.66) \breathe f'8 \acciaccatura a'8 g'4(-\tweak extra-offset #'(0.8 . -1.8) \fermata f'8) |
  \once \override Beam.positions = #'(-2.9 . -1.8) c'(-\tweak extra-offset #'(0.7 . 0.4) ^\markup { \fontsize #1 \italic "a tempo." } c'') f'( \once \override Beam.positions = #'(-2.7 . -3.0) a') c'( f') |
  \once \override Beam.positions = #'(3.9 . 3.3) a( c') f f( e d) |
  c( e g bes c' e' |
  \once \override Beam.positions = #'(-1.0 . 0.1) g'_\markup { \fontsize #-0.6 \italic "dim." } a' bes'^.-\tweak extra-offset #'(1.6 . 0) ^\markup { \italic "a tempo." } \once \override Beam.positions = #'(-0.4 . 0.1) b'[ d'' b'16\rest c'')\fermata] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.93)) \euterpes-bars "27.98 40.58 59.27 78.08 99.52 124.18" \euterpes-places "10.4 16.1 19.42 22.31 25.56 | 29.6 34.37 37.83 | 42.38 45.12 47.8 50.97 53.79 57.04 | 61.22 63.97 67 69.74 72.56 75.45 | 81.22 84.18 87.22 90.54 93.5 96.53 | 101.22 105.05 108.3 112.63 115.88 119.56 121.73"
  f'4.~( f'8.) \once \override Beam.positions = #'(3.3 . 4.7) f16([-\tweak extra-offset #'(0.36 . 0) \pp a es'!] |
  g'4.~-\tweak extra-offset #'(0.3 . -0.5) _\markup { \fontsize #-0.6 \italic \bold "rall." } g'4 f'8) \once \override BreathingSign.extra-offset = #'(0.09 . 0.64) \breathe |
  \once \override Beam.positions = #'(3.9 . 2.9) d'(_>-\tweak extra-offset #'(-1.1 . 0.5) ^\markup { \italic "a tempo." } bes f \once \override Beam.positions = #'(2.9 . 3.4) d_> bes f |
  \once \override Beam.positions = #'(4.1 . 3.0) d'_> bes f \once \override Beam.positions = #'(2.8 . 3.1) d_> bes f) |
  \once \override Beam.positions = #'(3.6 . 2.8) cis'(_> bes f \once \override Beam.positions = #'(3.9 . 2.8) d'_> bes f |
  f'4)-\tweak extra-offset #'(0 . -0.6) _\markup { \fontsize #-0.6 \italic \bold "rall." } f'8( d''4)\fermata \once \override Beam.positions = #'(-2.6 . -3.2) f'32( e' es' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.47)) \euterpes-bars "26.35 44.65 65.56 85.63 105.05 124.65" \euterpes-places "10.61 13.57 16.03 18.55 21.23 23.68 | 27.87 30.4 33.36 36.24 39.06 41.8 | 47.29 50.68 53.64 56.39 59.42 62.31 | 67.07 70.68 73.86 77.54 80.72 83.61 | 87.14 90.32 93.71 96.6 99.56 101.94 | 106.71 110.1 113.35 116.38 119.49 121.87"
  \once \override Beam.positions = #'(3.3 . 2.1) c'8(^>-\tweak extra-offset #'(-0.7 . 0.2) ^\markup { \italic "a tempo." } a f \once \override Beam.positions = #'(2.2 . 3.0) es^> a f |
  \once \override Beam.positions = #'(3.6 . 2.3) c'^> a f \once \override Beam.positions = #'(2.2 . 2.9) es a f) |
  b(_> a f \once \override Beam.positions = #'(3.8 . 2.6) c'_> a f |
  f'4) f'8(-\tweak extra-offset #'(0 . -0.6) _\markup { \fontsize #-1 \italic \bold "rall." } f''4)\fermata \tupletUp \tuplet 3/2 { f'16( e' es') } |
  \once \override Beam.positions = #'(4.0 . 2.9) d'8(-\tweak extra-offset #'(-0.5 . 0.4) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." }_> bes f \once \override Beam.positions = #'(2.9 . 3.2) d bes f |
  \once \override Beam.positions = #'(4.2 . 3.1) d'_> bes f \once \override Beam.positions = #'(2.9 . 3.3) d bes f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.89)) \euterpes-bars "29.49 51.48 70.03 88.08 105.7 120.71" \euterpes-places "12.27 15.16 18.27 20.94 23.97 26.64 | 30.76 34.87 37.76 41.59 44.33 47.29 49.53 | 52.99 55.95 58.77 62.02 64.54 67.65 | 71.62 74.29 77.32 80.28 82.88 85.34 | 89.81 92.41 94.8 98.48 101 103.53 | 107.29 110.56 113.13 115.73 118.33"
  \once \override Beam.positions = #'(3.8 . 2.3) cis'(_> bes f \once \override Beam.positions = #'(4.0 . 2.7) d'_> bes f |
  f'4)-\tweak extra-offset #'(2.4 . -0.5) _\markup { \fontsize #-0.6 \italic "rall." } f'8( d''4)\fermata \once \override Beam.positions = #'(-2.9 . -3.0) f'32( e' es' d') |
  c'8(-\tweak extra-offset #'(-0.6 . 1.6) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." }_> a f \once \override Beam.positions = #'(2.3 . 3.0) es a f |
  \once \override Beam.positions = #'(4.1 . 2.6) d'_> a f \once \override Beam.positions = #'(3.8 . 2.4) c'_> a f |
  bes)( d f bes-\tweak extra-offset #'(0.4 . 0.1) _\markup { \italic "dim." } d' f') |
  bes'4\fermata r8 d'( f' a') |
  \bar "||" \key f \major
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.48)) \euterpes-bars "32.71 56.31 80.43 103.06 124.9" \euterpes-places "10.83 15.74 20.29 24.33 28.52 | 34.44 39.06 43.68 48.16 52.63 | 58.91 63.97 68.52 72.49 76.6 | 81.94 87.29 91.26 95.81 99.63 | 104.83 109.45 114.36 118.04 121.44"
  cis'4(^>-\tweak extra-offset #'(-0.9 . 1.3) ^\markup { \fontsize #1 \italic "a tempo." } d'8) bes( a f |
  d4) r8 \once \override Beam.positions = #'(-2.3 . -0.9) d'( f' a') |
  cis'4(^> d'8) bes( a f |
  d4) r8 \once \override Beam.positions = #'(1.3 . 3.0) d(\< f a)\! |
  bes4(^> a8) \once \override Beam.positions = #'(2.7 . 4.2) f(\< a d')\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.54)) \euterpes-bars "31.41 54.94 78.66 102.7 124.91" \euterpes-places "9.82 14.73 18.77 23.46 27.65 | 33.43 38.26 42.89 47.51 51.48 | 56.6 62.23 66.35 70.47 74.8 | 81.51 87 91.11 95.3 99.71 | 105.7 109.92 114.14 117.47 121.44"
  e'4(^> d'8) a(\< d' f')\! |
  g'4(^> f'8) \once \override Beam.positions = #'(-1.1 . -2.3) f'( e' d' |
  e'4) r8 \once \override Beam.positions = #'(-1.9 . -0.4) e'( g' a') |
  dis'4(^> e'8) bes( a e) |
  cis4 r8 \once \override Beam.positions = #'(-1.9 . -0.8) e'( g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.21)) \euterpes-bars "31.84 55.52 78.88 101.65 124.97" \euterpes-places "10.9 15.88 19.93 23.97 28.16 | 34.29 39.31 43.1 47.72 51.62 | 57.11 62.38 67.22 71.04 75.16 | 80.36 85.84 89.81 93.79 97.76 | 103.17 107.72 112.12 116.96 121.8"
  dis'4(^> e'8) bes( a e |
  cis4) r8 cis(\< e g)\! |
  bes4(^> a8) \once \override Beam.positions = #'(2.0 . 3.0) e(\< g a)\! |
  d'4(^> cis'8) \once \override Beam.positions = #'(2.3 . 3.2) g(\< a cis')\! |
  bes'4(^> a'8) \once \override Beam.positions = #'(-0.2 . -1.2) a'( gis' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.64)) \euterpes-bars "28.97 53.01 77.56 101.74 124.92" \euterpes-places "9.62 14.04 17.99 21.67 25.5 | 30.84 34.74 38.42 42.39 45.93 49.47 | 55.9 59.22 62.83 66.65 70.48 73.95 | 79.36 83.55 87.52 91.06 95.46 98.93 | 103.11 106.72 110.41 115.03 118.42 121.74"
  f'4) r8 \once \override Beam.positions = #'(-1.2 . -0.1) f'( a' d'') |
  \once \override Beam.positions = #'(-2.0 . -0.2) e'( g' c'') \once \override Beam.positions = #'(-2.4 . -0.8) d'( f' bes') |
  \once \override Beam.positions = #'(-3.1 . -1.3) cis'( e' a') bes( d' g') |
  a( d' f') \once \override Beam.positions = #'(-3.7 . -2.3) a( cis' e') |
  \once \override Beam.positions = #'(4.0 . 2.5) d'( a f) \once \override Beam.positions = #'(-1.2 . -0.3) f'( d'') a'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.61)) \euterpes-bars "27 47 67.29 86.64 106.13 124.61" \euterpes-places "9.46 12.42 15.38 18.55 21.37 24.62 | 29.89 32.85 35.67 38.41 41.51 44.55 | 48.66 51.55 54.51 57.61 60.57 64.26 | 68.95 71.62 74.36 77.32 80.14 83.89 | 88.08 90.97 94.29 98.26 101.08 103.89 | 107.5 110.82 113.35 116.09 118.48 122.01"
  \once \override Beam.positions = #'(-2.0 . -0.8) e'( c'') g'^. \once \override Beam.positions = #'(-2.2 . -1.2) d'( bes') f'^. |
  \once \override Beam.positions = #'(-3.0 . -1.9) cis'( a') e'^. \once \override Beam.positions = #'(-3.3 . -2.2) bes( g') d'^. |
  \once \override Beam.positions = #'(-3.5 . -2.2) a( f') d'^. \once \override Beam.positions = #'(-3.6 . -2.9) a( e') cis'^. |
  \once \override Beam.positions = #'(-2.5 . -1.8) d'^.\<[ \once \override BreathingSign.extra-offset = #'(-0.56 . 0.64) \breathe d'( e'] \once \override Beam.positions = #'(-1.3 . -0.8) f' g' gis' |
  a' bes' a'\! \once \override Beam.positions = #'(-1.0 . 0.2) gis'\> a' f''\! |
  \stemUp \once \override Beam.positions = #'(-0.5 . 1.1) d'') d(-\tweak extra-offset #'(0.00 . -0.72) \< e \stemNeutral f g gis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.56)) \euterpes-bars "30.79 51.51 72.05 88.01 105.99 125.2" \euterpes-places "9.67 13.14 16.46 20.94 24.48 27.58 | 32.34 35.52 38.7 42.24 45.48 48.3 | 52.99 56.31 59.49 62.6 66.6 70.03 | 74.08 77.53 81.32 85.42 | 90.1 93.46 96.67 100.25 103.7 | 108.48 111.76 115.03 118.2 121.68"
  a-\tweak extra-offset #'(0.00 . 1.05) \> bes a \once \override Beam.positions = #'(-4.1 . -3.0) gis\! a f') |
  \once \override Beam.positions = #'(4.0 . 2.7) d'(-\tweak extra-offset #'(0.1 . 0.4) \p a f \once \override Beam.positions = #'(1.9 . 3.2) d f a) |
  \once \override Beam.positions = #'(4.0 . 2.9) d'( a f \once \override Beam.positions = #'(1.9 . 3.1) d f a) |
  d'4 r8 r4 r8 |
  \once \override Beam.positions = #'(3.2 . 2.0) f(-\tweak extra-offset #'(-0.5 . 0.4) \p a d) r4 r8 |
  \once \override Beam.positions = #'(2.9 . 2.2) f( a d) r r4 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
