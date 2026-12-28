\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 7 (Carl Fischer, 1905), printed page 8.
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
  left-margin = 9.30\mm
  right-margin = 9.30\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.62\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 8
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.3 \lower #3.8 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.71 \with-dimensions #'(0 . 0) #'(-4.71 . 0) \fill-line { \line { \hspace #0.29 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "7." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.70)) \euterpes-bars "27.08 43.91 62.27 71.14 86.47 101.98 118.99" \euterpes-places "11.1 13.14 15.18 17.16 19.13 20.95 23.14 25.48 | 28.32 30.22 32.19 34.38 36.21 38.33 40.22 42.12 | 44.97 47.09 48.98 50.88 53.14 55.92 58.91 60.88 | 63.58 66.72 68.94 | 72.34 74.31 76.14 77.89 79.57 81.54 83.15 85.19 | 87.75 89.79 91.62 93.37 95.19 96.95 99.06 100.81 | 103.15 105.27 107.02 108.63 110.3 112.86 116 117.82"
  \time 2/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.5 . 0.3) \tempo "Allegretto." \autoBreaksOff \once \override Beam.positions = #'(1.3 . 2.3) d16(_>-\tweak extra-offset #'(-0.4 . -0.4) \p e f g a_> g f e) |
  \once \override Beam.positions = #'(1.2 . 2.3) d(_> e f g a_> g f e) |
  \once \override Beam.positions = #'(1.1 . 2.3) d(_> e f g a b cis' d') |
  e'4( a'8) r |
  \once \override Beam.positions = #'(-2.3 . -1.1) d'16(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.3 . -1.3) d'(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.2 . -1.7) d'(^>\< e' f' g' a' b' cis'' d'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.60)) \euterpes-bars "18.14 36.94 55.85 75.85 86.83 106.44 125.45" \euterpes-places "8.76 12.85 15.68 | 19.49 21.68 23.8 26.28 28.54 30.81 33 35.19 | 38.18 40.15 42.34 44.97 46.94 49.06 51.83 53.87 | 57.16 59.06 61.32 63.44 66.21 68.91 71.91 73.88 | 77.23 81.03 84.23 | 88.4 90.74 92.56 95.19 97.31 99.65 101.84 104.25 | 107.97 110.38 112.57 114.9 117.02 119.43 121.69 123.88"
  e''4(\! a'8) r |
  \once \override Beam.positions = #'(1.3 . 2.3) d16(_> e f g a_> g f e) |
  d(_> e f g a_> g f e) |
  \once \override Beam.positions = #'(1.2 . 2.3) d(_> e\< f g a b\! cis' d') |
  e'4( a'8) r |
  \once \override Beam.positions = #'(-2.3 . -1.3) d'16(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.6 . -1.2) d'(^> e' f' g' a'^> g' f' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.06)) \euterpes-bars "30.15 41.9 62.12 82.49 103.73 125.2" \euterpes-places "8.83 11.24 13.65 15.91 19.2 21.61 24.82 28.03 | 31.76 35.55 38.71 | 43.29 45.77 48.18 50.44 52.85 55.19 57.6 59.86 | 63.29 65.92 68.99 71.39 73.66 76.14 78.48 80.88 | 83.8 86.14 88.7 91.18 93.22 96.29 99.43 102.13 | 106.29 108.7 110.74 113.44 115.56 117.82 121.04 123.23"
  \once \override Beam.positions = #'(-2.3 . -1.2) d'(\< e' f' g' \once \override Beam.positions = #'(-1.0 . 0.0) gis' a' b' cis''!)\! |
  e''4( d''8) r |
  \once \override Beam.positions = #'(-1.8 . -1.8) bes'16(\p g' e' bes') \once \override Beam.positions = #'(-2.2 . -2.2) a'( f' d' a') |
  g'( e' cis' g') \once \override Beam.positions = #'(-3.4 . -3.4) f'( d' a f') |
  \once \override Beam.positions = #'(-4.0 . -4.0) e'( bes g e') d'( b gis d') |
  \once \override Beam.positions = #'(4.0 . 3.0) cis'\<( a e a \once \override Beam.positions = #'(-2.8 . -1.2) cis' e' gis'\! a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.65)) \euterpes-bars "27.67 47.34 66.14 87.93 106.8 125.61" \euterpes-places "9.05 11.46 13.8 16.13 18.69 21.02 23.36 25.77 | 28.98 31.03 34.02 36.21 38.76 40.81 43.36 45.41 | 48.4 50.81 53.29 55.63 57.89 60.3 62.42 64.75 | 68.84 70.88 74.17 76.29 79.28 81.47 83.73 85.92 | 88.91 91.47 93.66 95.85 97.75 100.52 102.64 104.83 | 107.82 109.79 111.98 114.39 116.44 118.85 121.11 123.66"
  \once \override Beam.positions = #'(-1.9 . -1.8) bes'(_-\tweak extra-offset #'(1.1 . -0.9) \p g' e' bes') \once \override Beam.positions = #'(-2.0 . -2.2) a'( f' d' a') |
  g'( e' cis' g') \once \override Beam.positions = #'(-3.4 . -3.4) f'( d' a f') |
  e'( bes g e') \once \override Beam.positions = #'(4.4 . 4.5) d'( bes e d') |
  \once \override Beam.positions = #'(3.0 . 2.8) cis'(-\tweak extra-offset #'(0.9 . 0) ^\markup { \fontsize #-1.6 \italic \bold "rall." } a gis a g a e a)-\tweak extra-offset #'(2 . 0) ^\markup { \italic "a tempo." } |
  \once \override Slur.extra-offset = #'(0.6 . 0.7) d(-\tweak extra-offset #'(-0.3 . 1.0) _>-\tweak extra-offset #'(0.3 . 1.3) \p e f g a_> g f e) |
  \once \override Beam.positions = #'(1.3 . 2.4) d(_> e f g a_> g f e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.08)) \euterpes-bars "29.13 39.49 58 76.61 96.47 107.6 125.83" \euterpes-places "9.2 11.75 14.02 16.35 18.98 21.83 24.82 26.94 | 30.66 34.31 36.74 | 40.95 43.07 45.55 47.38 49.86 51.98 54.31 56.36 | 59.35 61.47 63.95 65.99 68.33 70.59 72.78 74.83 | 77.82 79.86 81.91 84.17 86.36 89.13 92.35 94.46 | 97.89 101.91 104.81 | 108.99 111.4 113.52 115.78 117.82 120.16 122.35 124.39"
  \once \override Beam.positions = #'(1.2 . 2.3) d(_>\< e f g a b\! cis' d') |
  e'4( a'8) r |
  \once \override Beam.positions = #'(-2.3 . -1.1) d'16(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.3 . -1.1) d'(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.3 . -1.1) d'\<(^> e' f' g' a'^> b' cis''\! d'') |
  e''4( a'8) r |
  \once \override Beam.positions = #'(1.1 . 2.4) d16(_> e f g \once \override Beam.positions = #'(3.3 . 2.1) a_> g f e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.82)) \euterpes-bars "25.55 44.17 54.17 72.56 91.03 111.47 120.96" \euterpes-places "9.42 11.61 13.65 15.77 17.67 19.86 21.83 23.87 | 26.43 28.69 30.59 32.7 34.82 37.16 40.22 42.49 | 45.33 48.69 51.61 | 55.7 57.82 59.86 62.12 64.17 66.28 68.33 70.66 | 74.31 76.21 78.62 80.67 82.64 84.68 87.24 89.13 | 92.71 94.76 96.87 98.7 101.84 103.66 106.95 110.3 | 112.86 116.14 119"
  d(_> e f g a_> g f e) |
  d(_> e f g a b cis' d') |
  e'4( a'8) r |
  \once \override Beam.positions = #'(-2.3 . -1.3) d'16(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.4 . -1.2) d'(^> e' f' g' \once \override Beam.positions = #'(-0.8 . -1.9) a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.3 . -1.2) d'(^>\< e' f' g' \once \override Beam.positions = #'(-1.1 . -0.0) gis' a' b'\! cis'') |
  e''4( d''8) r |
  \key d \major \bar ".|:"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.70)) \euterpes-bars "28.18 38.69 58.91 69.42 81.76 97.82 108.84 125.31" \euterpes-places "10.15 12.26 14.09 17.45 19.35 21.54 23.87 26.06 | 29.64 33.36 36.19 | 40.52 42.05 44.17 47.82 50.01 52.34 55.04 57.31 | 60.37 64.09 66.98 | 72.49 75.34 79.42 | 84.39 86.58 88.84 91.03 92.78 95.78 | 99.28 102.2 106.58 | 110.67 113.81 116.22 118.26 120.67 123.44"
  \once \override Beam.positions = #'(-3.5 . -4.3) fis'16^>-\tweak extra-offset #'(-0.4 . 0) \p fis(-\tweak extra-offset #'(-0.4 . 0.2) _\markup { \italic "dolce:" } g gis \once \override Beam.positions = #'(-3.6 . -3.0) b a fis' d') |
  b'4( a'8) r |
  \once \override Beam.positions = #'(-4.2 . -4.7) fis'16^> fis( g gis \once \override Beam.positions = #'(-3.6 . -2.8) b a fis' d') |
  b'4( a'8) r |
  gis'( e''4) gis'8 |
  \once \override Beam.positions = #'(-1.3 . -0.8) g'!16( fis' g' a' \once \override Beam.positions = #'(-0.9 . -0.2) g'8) a' |
  fis' d''4 f'8 |
  e'16( dis' e' fis' \once \override Beam.positions = #'(-2.6 . -3.1) e'8) a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.45)) \euterpes-bars "28.54 39.02 58 68.26 89.72 107.97 125.85" \euterpes-places "10.44 12.63 14.38 17.67 20.08 22.34 24.67 26.72 | 29.86 33.8 36.33 | 40.37 42.56 44.46 47.6 50.08 52.05 54.09 56.21 | 59.42 63.07 65.55 | 71.1 73.37 75.34 78.26 81.4 83.59 85.41 88.48 | 92.2 94.24 96.14 98.19 100.38 102.42 104.39 106.44 | 109.28 111.55 113.66 115.93 118.85 120.74 122.64 124.47"
  \once \override Beam.positions = #'(-4.0 . -4.9) fis'16^> fis( g gis \once \override Beam.positions = #'(-3.8 . -3.2) b a fis'^. d') |
  b'4( a'8) r |
  \once \override Beam.positions = #'(-3.9 . -4.6) fis'16^> fis( g gis \once \override Beam.positions = #'(-3.8 . -3.0) b a fis' d') |
  b'4(-^ a'8) r |
  \once \override Beam.positions = #'(2.4 . 3.9) dis16(\< fis a c' dis' fis' a' c'')\! |
  cis''!(-\tweak extra-offset #'(-0.4 . 0.5) \f e'') a'( cis'') \once \override Beam.positions = #'(-2.8 . -2.8) e'( a') cis'( e') |
  d'( fis') b( d') \once \override Beam.positions = #'(3.7 . 4.7) gis( b) e( e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.44)) \euterpes-bars "27.59 40.52 59.13 72.71 90.52 108.73 126.15" \euterpes-places "10.73 13.8 16.06 18.4 20.44 23.51 25.62 | 28.98 31.97 35.04 38.54 | 42.12 44.82 46.79 49.93 51.98 55.12 57.16 | 60.74 63.61 67.16 70.88 | 74.24 76.94 79.13 81.4 83.22 86.58 88.62 | 91.98 95.05 97.16 99.28 101.03 104.39 106.58 | 110.01 113.08 115.49 117.31 120.52 122.42 124.61"
  \stemDown \once \override Beam.positions = #'(-4.0 . -3.4) a8 a16( cis' \stemNeutral \once \override Beam.positions = #'(-2.1 . -0.8) e' a' gis' b' |
  a'8) r e''8.( cis''16) |
  \once \override Beam.positions = #'(-2.9 . -3.6) a'8 a16( d' f' a' gis' b' |
  a'8 r \once \override Beam.positions = #'(0.1 . 0.1) f''8.)( d''16) |
  \once \override Beam.positions = #'(-3.2 . -3.8) a'8 a16( cis' \once \override Beam.positions = #'(-2.3 . -0.9) e' a' gis' b' |
  \once \override Beam.positions = #'(-3.1 . -4.2) a'8) a16( cis' e' a' gis' b' |
  \once \override Beam.positions = #'(-3.0 . -3.9) a'8) a16( cis' e' g'! fis' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.35)) \euterpes-bars "20.7 28.98 35.08 41.83 63 79.79 98.7 108.77 126.11" \euterpes-places "10.59 13.21 15.84 18.32 | 22.19 25.48 | 31.03 | 37.3 | 47.45 49.57 51.61 53.36 55.33 57.31 59.06 61.25 | 64.02 66.07 68.18 69.86 71.69 73.8 75.7 77.82 | 80.81 83 85.12 86.87 89.06 91.62 94.68 96.58 | 100.01 103.73 106.02 | 110.23 112.49 114.61 116.73 118.41 120.52 122.71 124.76"
  g'8)[ e'-\tweak extra-offset #'(1.9 . 0) _\markup { \italic "allargando." } cis' a] |
  g4 e |
  cis2 |
  a |
  \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.5 . 0) \tempo "Tempo I." \bar "||" \once \override Beam.positions = #'(1.2 . 2.2) d16(_>-\tweak extra-offset #'(0.36 . 0.7) \p e f g a_> g f e) |
  \once \override Beam.positions = #'(1.3 . 2.2) d(_> e f g a_> g f e) |
  \once \override Beam.positions = #'(1.2 . 2.2) d(_> e f g a b cis' d') |
  e'4( a'8) r |
  \once \override Beam.positions = #'(-2.2 . -1.1) d'16(^> e' f' g' a'^> g' f' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.29)) \euterpes-bars "26.5 46.61 57.23 75.7 94.28 115.41 126.07" \euterpes-places "9.49 11.97 13.87 15.99 18.1 20.44 22.63 24.6 | 27.96 30.15 32.27 34.6 36.57 39.64 42.63 44.68 | 48.03 51.76 54.3 | 58.69 60.59 62.93 65.19 67.23 69.5 71.69 73.95 | 76.72 78.99 81.1 83.44 85.41 87.53 89.72 92.2 | 95.7 97.82 99.94 102.2 104.54 107.75 110.82 113.22 | 117.02 120.89 123.85"
  d'(^> e' f' g' a'^> g' f' e') |
  \once \override Beam.positions = #'(-2.3 . -1.2) d'(^>\< e' f' g' a' b' cis'' d'')\! |
  e''4( a'8) r |
  \once \override Beam.positions = #'(1.2 . 2.2) \once \override Slur.extra-offset = #'(0.6 . 0.7) d16(-\tweak extra-offset #'(-0.3 . 1.0) _>-\tweak extra-offset #'(0.2 . 1.3) \p e f g a_> g f e) |
  d(_> e f g a_> g f e) |
  \once \override Beam.positions = #'(1.3 . 2.3) d(_> e f g a b cis' d') |
  e'4( a'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.79)) \euterpes-bars "27.96 47.41 68.33 87.35 107.82 126.15" \euterpes-places "9.64 11.83 14.02 16.43 18.83 21.24 23.43 26.13 | 29.42 31.68 33.87 36.28 38.69 41.03 43.36 45.7 | 48.69 51.83 54.31 56.72 59.06 61.39 63.58 65.99 | 69.86 73.15 75.92 78.4 80.81 83.15 85.63 | 89.06 92.05 93.88 96.36 99.14 101.4 103.73 106.07 | 109.21 112.93 115.12 117.46 119.72 122.2 124.54"
  d'16(^> e' f' g' a'^> g' f' e') |
  d'(^> e' f' g' a'^> g' f' e')-\tweak extra-offset #'(2.1 . -0.8) _\markup { \fontsize #-2 \italic \bold "dim." } |
  \once \override Beam.positions = #'(-2.2 . -3.6) d'(^> cis' bes a-\tweak extra-offset #'(1.6 . 1.6) _\markup { \italic "rit." } \once \override Beam.positions = #'(2.1 . 3.0) g f e a-\tweak extra-offset #'(2.8 . 0) _\markup { \italic "a tempo." } |
  \once \override Beam.positions = #'(1.2 . 2.1) d8) d16( f a) d( f a |
  d') f( a d' \once \override Beam.positions = #'(-3.5 . -3.8) f') a( d' f' |
  \once \override Beam.positions = #'(-3.3 . -4.3) a'8) f16( a \once \override Beam.positions = #'(4.2 . 4.6) d') f( a d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.64)) \euterpes-bars "26.02 42.27 58.29 74.39 90.78 98.33 117.53 125.01" \euterpes-places "9.56 11.61 14.02 15.84 18.1 20.37 22.27 24.31 | 27.3 30.22 32.27 34.46 36.79 38.47 40.44 | 43.65 46.06 48.4 50.66 52.71 54.68 56.72 | 59.5 62.27 64.39 66.5 68.69 70.66 72.85 | 75.41 78.18 80.37 82.56 84.53 86.94 88.99 | 92.05 95.05 | 99.65 102.79 104.68 106.95 108.84 111.11 113.15 115.27 | 118.99 122.29"
  \once \override Beam.positions = #'(-3.4 . -3.5) f') a( d' f' \once \override Beam.positions = #'(-2.2 . -2.2) a') d'( f' a' |
  d''8) d''16( a' \once \override Beam.positions = #'(-2.7 . -4.5) f' d' a f |
  \once \override Beam.positions = #'(0.7 . -0.2) d8) d''16( bes' \once \override Beam.positions = #'(-2.9 . -4.2) f' d' bes f |
  \once \override Beam.positions = #'(0.8 . -0.1) d8) d''16( a' \once \override Beam.positions = #'(-2.9 . -4.7) f' d' a f |
  \once \override Beam.positions = #'(0.6 . -0.2) d8) d''16( bes' \once \override Beam.positions = #'(-3.1 . -4.7) f' d' bes f |
  d4) r |
  \once \override Beam.positions = #'(-1.1 . -0.3) a'16(-\tweak extra-offset #'(-0.1 . 0.7) \f gis' a' d'') \once \override Beam.positions = #'(0.1 . -1.1) f''( d'' a' f') |
  d'4 r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
