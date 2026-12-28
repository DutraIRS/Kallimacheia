\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 2 (Carl Fischer, 1905), printed page 3.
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
  left-margin = 9.35\mm
  right-margin = 9.35\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 11.74\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 3
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.5 \bold \fromproperty #'page:page-number-string \hspace #1.3 } } % printed page number
  oddFooterMarkup = \markup \raise #5.40 \with-dimensions #'(0 . 0) #'(-5.40 . 0) \fill-line { \line { \hspace #0.90 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "2." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.45)) \euterpes-bars "37.12 62.94 91.36 117.93" \euterpes-places "10.43 14.04 17.42 20.79 23.95 27.17 30.63 33.78 | 38.88 42.04 45.42 48.79 52.47 55.85 58.93 | 64.56 68.09 71.46 74.77 78.29 81.52 85.05 88.43 | 93.23 96.54 101.04 104.57 107.87 111.17 114.55"
  \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.6 . 1.1) \tempo "Allegretto." \autoBreaksOff \once \override Beam.positions = #'(-4.5 . -2.9) g16(-\tweak extra-offset #'(0.0 . 0.2) _\markup { \fontsize #0.3 \italic \bold "energico." } b d' g' \once \override Beam.positions = #'(-1.9 . -3.3) b' g' d' b) |
  g( b) fis( b) \once \override Beam.positions = #'(3.3 . 3.0) g( b) d8_> |
  \once \override Beam.positions = #'(-3.4 . -1.9) b16( d' g' b' \once \override Beam.positions = #'(-0.9 . -2.4) d'' b' g' d') |
  \once \override Beam.positions = #'(-4.2 . -4.1) b( d') ais( d') \once \override Beam.positions = #'(-3.2 . -4.4) b( d') g8^> |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.88)) \euterpes-bars "34.19 61.4 86.78 100.33 125.36" \euterpes-places "9.01 12.84 15.61 19.29 21.84 25.9 28.83 31.68 | 35.51 39.41 42.19 45.87 48.57 52.62 55.25 58.1 | 63.21 66.43 69.21 72.06 74.99 78.44 81.3 84.07 | 88.28 92.9 96.31 | 102.02 105.62 108.47 111.32 114.18 117.25 120.18 123.18"
  fis16(_> f e es \once \override Beam.positions = #'(2.2 . 4.4) d fis a c') |
  fis'(^> f' e' es' \once \override Beam.positions = #'(-2.4 . -0.9) d' fis' a' c'') |
  fis''(_> d'' c'' a' \once \override Beam.positions = #'(-2.6 . -4.3) fis' d' c' a) |
  fis8 r d4^> |
  \once \override Beam.positions = #'(-4.9 . -2.8) g16( b d' g' \once \override Beam.positions = #'(-1.8 . -3.3) b' g' d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.49)) \euterpes-bars "28.08 51.35 73.04 99.16 125.25" \euterpes-places "8.86 11.56 14.19 16.97 19.29 22.29 24.92 | 29.58 32.58 35.21 37.91 40.61 43.39 46.17 48.79 | 53 55.32 59.08 61.86 64.56 67.03 69.89 | 74.69 77.99 80.92 83.85 86.78 89.86 93.76 96.61 | 101.87 105.62 108.85 111.7 115.6 118.76 122.66"
  g( b) fis( b) \once \override Beam.positions = #'(3.3 . 2.8) g( b) d8_> |
  \once \override Beam.positions = #'(-3.2 . -1.7) b16( e' g' b' \once \override Beam.positions = #'(-0.9 . -2.2) e'' b' g' e') |
  \once \override Beam.positions = #'(-4.1 . -4.2) b( e') ais( e') \once \override Beam.positions = #'(-3.3 . -4.5) b( e') g8^> |
  \once \override Beam.positions = #'(-5.2 . -3.1) fis16( b d' fis' b' d'' cis'' b' |
  ais'8) g''16( e'') \once \override Beam.positions = #'(-0.1 . -0.3) e''( cis'') cis''( ais'!) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.78)) \euterpes-bars "34.31 47.29 74.84 87.75 112.6 125.59" \euterpes-places "9.83 14.11 16.06 18.99 21.69 25 27.92 31.83 | 35.88 40.27 43.76 | 49.09 51.95 55.7 58.63 62.46 65.46 68.46 72.14 | 76.57 80.92 84.6 | 89.33 92.18 95.11 97.81 101.72 104.42 107.27 110.2 | 114.18 118.76 122.51"
  ais'(-> g'!) g'( e') e'( cis') cis'( ais) |
  b4 r8 b |
  \once \override Beam.positions = #'(4.0 . 2.8) c'16( b) dis( fis \once \override Beam.positions = #'(-4.3 . -3.3) a c' b dis') |
  c''4( \once \override Beam.positions = #'(-2.0 . -3.3) b'8) b |
  \once \override Beam.positions = #'(3.9 . 3.0) c'16( b) e( g b c' b e') |
  c''4( b'8) b' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.66)) \euterpes-bars "33.18 55.1 77.69 100.36 125.36" \euterpes-places "10.21 12.69 15.39 17.87 20.12 23.8 26.2 29.88 | 33.86 36.18 39.11 42.56 44.89 48.42 50.9 53.45 | 56.3 59.9 62.38 65.91 68.16 70.79 73.04 75.97 | 80.62 84.15 86.63 89.03 91.43 95.18 97.81 | 101.79 104.79 108.1 110.72 114.33 116.95 119.96 123.33"
  \once \override Beam.positions = #'(-1.2 . -2.2) ais'16( g') g'( e') \once \override Beam.positions = #'(-2.9 . -4.3) e'( cis') cis'( ais) |
  \once \override Beam.positions = #'(-1.9 . -3.2) g'( e') e'( cis') \once \override Beam.positions = #'(4.1 . 3.0) cis'( ais) ais( g) |
  e''(\f cis'') cis''( ais') ais'( g') g'( e') |
  \once \override Beam.positions = #'(4.3 . 2.9) dis'8_. eis16(\< fis \once \override Beam.positions = #'(2.0 . 3.3) g fis ais b)\! |
  \once \override Beam.positions = #'(4.1 . 3.0) c'( b) dis( fis \once \override Beam.positions = #'(-4.2 . -3.0) a c' b dis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.50)) \euterpes-bars "19.67 42.41 53.82 77.77 104.34 125.81" \euterpes-places "9.23 13.51 16.66 | 21.32 23.95 26.65 29.28 32.5 34.91 37.46 40.39 | 43.91 47.82 51.12 | 55.32 58.1 60.58 63.36 65.91 69.66 72.59 75.52 | 79.35 82.42 85.43 88.13 91.51 95.41 98.26 101.34 | 106.14 110.03 113.95 117.03 120.33 123.18"
  c''4( b'8) b |
  \once \override Beam.positions = #'(4.0 . 2.8) c'16( b) e( g b c' b e') |
  c''4( b'8) b' |
  a'16( g'') g''( e'') e''( cis'') cis''( a') |
  \once \override Beam.positions = #'(-0.9 . -2.1) a'( g') g'( e') \once \override Beam.positions = #'(-2.8 . -4.1) e'( cis') cis'( a) |
  d'8 r \once \override Beam.positions = #'(2.1 . 4.4) d16( fis a d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.24)) \euterpes-bars "29.05 49.17 74.62 84.71 101.57 114.14 126.09" \euterpes-places "9.16 11.86 14.41 16.97 19.52 21.99 24.17 26.5 | 30.48 33.96 37.16 40.76 43.46 46.47 | 50.67 53.67 56.83 59.68 62.83 65.76 68.91 71.84 | 76.19 81.07 | 86.63 90.76 94.43 98.26 | 103.44 107.35 110.87 | 116.8 121.76"
  \once \override Beam.positions = #'(-5.2 . -3.0) fis( a d' fis') \once \override Beam.positions = #'(-3.8 . -1.9) a( d' fis' a') |
  d''8 r \once \override Beam.positions = #'(-5.0 . -3.0) fis16( a d' fis') |
  \once \override Beam.positions = #'(-4.2 . -1.9) a( d' fis' a') \once \override Beam.positions = #'(-2.4 . -0.9) d'( fis' a' d'') |
  fis''4.( \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.4 "allargando." \hspace #3.51 } \once \override TextSpanner.dash-period = #4.73 \once \override TextSpanner.dash-fraction = #0.201 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-3.47 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.35 . 0.60) e''8\startTextSpan) |
  \once \override Beam.positions = #'(-0.2 . -2.1) c''([ a' fis' d')] |
  c' r a4( |
  e fis\stopTextSpan) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.09)) \euterpes-bars "31.9 52.4 75.82 98.79 125.51" \euterpes-places "8.93 11.79 14.86 17.64 20.42 22.82 26.12 29.05 | 33.48 36.41 38.81 41.59 44.44 47.14 49.69 | 54.05 56.98 59.53 62.16 64.93 67.79 70.79 73.57 | 77.47 80.02 83.92 86.63 89.48 92.56 95.71 | 100.36 103.89 106.75 110.65 113.35 117.1 120.11 123.11"
  \once \override Beam.positions = #'(-4.4 . -2.8) g16( b d' g' \once \override Beam.positions = #'(-1.9 . -3.3) b' g' d' b) |
  g( b) fis( b) \once \override Beam.positions = #'(3.2 . 3.0) g( b) d8_> |
  \once \override Beam.positions = #'(-3.4 . -1.8) b16( d' g' b' \once \override Beam.positions = #'(-1.0 . -2.3) d'' b' g' d') |
  \once \override Beam.positions = #'(-4.0 . -4.0) b( d') ais( d') \once \override Beam.positions = #'(-3.6 . -4.5) b( d') g8^> |
  fis16( f e es \once \override Beam.positions = #'(2.1 . 4.1) d fis a c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.02)) \euterpes-bars "34.76 58.74 72.89 99.84 125.7" \euterpes-places "9.08 12.76 15.99 19.89 23.12 26.65 29.5 32.35 | 36.26 39.18 42.11 44.81 47.89 50.6 53.37 56.3 | 60.43 64.37 68.01 | 75.07 77.92 81.15 84.3 87.15 90.31 93.16 96.69 | 101.64 105.02 108.4 112 115.23 118.61 122.13"
  fis'(-\tweak extra-offset #'(0 . 1.7) ^\markup { \fontsize #1 \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN f' e' es' \once \override Beam.positions = #'(-2.3 . -0.8) d' fis' a' c'') |
  \once \override Beam.positions = #'(0.1 . -0.3) fis''( d'' c'' a' \once \override Beam.positions = #'(-2.2 . -4.0) fis' d' c' a |
  fis8) r d4^> |
  \once \override Beam.positions = #'(-4.8 . -2.6) g16( b d' g' b' g' d' b) |
  g( b) fis( b) \once \override Beam.positions = #'(3.4 . 2.9) g( b) d8_> |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.78)) \euterpes-bars "30.93 53.37 78.22 102.8 125.7" \euterpes-places "9.23 11.94 14.86 17.49 20.27 22.97 25.45 28.23 | 32.65 35.21 38.96 41.59 44.59 47.22 49.84 | 54.87 58.55 61.33 65.01 67.41 70.26 73.04 75.97 | 79.72 82.35 84.9 88.35 91.06 94.73 97.29 100.06 | 104.49 107.2 109.97 112.6 115.68 118.53 121.16 124.09"
  \once \override Beam.positions = #'(-3.3 . -1.3) b16( d' g' b' \once \override Beam.positions = #'(-0.9 . -2.4) d'' b' g' d') |
  \once \override Beam.positions = #'(-3.8 . -4.0) b( d') ais( d') \once \override Beam.positions = #'(-3.5 . -4.7) b( d') g8^> |
  \once \override Beam.positions = #'(1.9 . 2.2) e16( dis e gis) a( gis a b) |
  c'( b c' dis') \once \override Beam.positions = #'(-2.2 . -1.0) e'( gis' a' c'') |
  b'( e'' d'' b' \once \override Beam.positions = #'(-2.0 . -4.6) g' d' b g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.13)) \euterpes-bars "31.94 55.47 79.05 102.54 125.51" \euterpes-places "9.08 11.79 15.09 17.94 20.87 23.5 26.57 29.2 | 33.55 37.23 40.39 44.29 46.92 49.99 52.77 | 57.05 60.73 63.66 67.41 69.96 73.87 76.34 | 80.62 84.53 87.38 91.36 94.06 97.29 99.84 | 103.97 107.95 110.8 114.48 117.1 120.93 123.33"
  \once \override Beam.positions = #'(-4.8 . -2.4) fis d''( c'' a' \once \override Beam.positions = #'(-2.1 . -4.0) fis' d' c' a) |
  \stemUp \once \override Beam.positions = #'(3.4 . 4.7) g8 b16( d') \stemNeutral \once \override Beam.positions = #'(4.4 . 3.5) ais( d') b( d) |
  \once \override Beam.positions = #'(-4.8 . -3.3) g8 b16( d' \once \override Beam.positions = #'(-4.3 . -3.1) ais b cis' d') |
  \once \override Beam.positions = #'(-1.1 . -0.0) g'8 b'16( d'') \once \override Beam.positions = #'(-0.9 . -2.2) ais'( d'') b'( d') |
  \once \override Beam.positions = #'(-1.1 . -0.1) g'8 b'16( d'' ais' b' cis'' d'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.26)) \euterpes-bars "27.25 46.28 66.06 85.58 94.21 115.83 125.02" \euterpes-places "9.31 13.06 15.09 18.54 20.49 23.42 25.37 | 28.9 32.65 34.53 37.68 39.64 42.71 44.44 | 47.82 51.42 53.15 56.45 58.4 61.55 63.88 | 67.71 71.69 73.57 76.57 78.29 81.52 83.77 | 87.15 90.85 | 95.79 98.41 100.66 103.14 106.22 108.85 111.1 113.58 | 117.48 121.58"
  g''8\< cis''16( d'' dis'' e'' eis'' fis''\! |
  g''8)-\tweak extra-offset #'(0.00 . 0.64) \> cis''16( d'' dis'' e'' eis''\! fis'' |
  \once \override Beam.positions = #'(-2.0 . -3.3) g''8) cis'16(\< d' \once \override Beam.positions = #'(-2.4 . -1.9) dis' e' eis' fis'\! |
  \once \override Beam.positions = #'(-2.3 . -3.0) g'8)\< cis'16( d' \once \override Beam.positions = #'(-2.4 . -2.0) dis' e' eis' fis'\! |
  g'4) r |
  \once \override Beam.positions = #'(-1.7 . -3.2) b'16(-\tweak extra-offset #'(-0.75 . 0) \ff g' d' b \once \override Beam.positions = #'(-4.2 . -2.8) ais b d' g') |
  g4 r\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
