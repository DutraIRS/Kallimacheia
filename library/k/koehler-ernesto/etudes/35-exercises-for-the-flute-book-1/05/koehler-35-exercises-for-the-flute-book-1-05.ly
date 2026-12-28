\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 5 (Carl Fischer, 1905), printed page 6.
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
  left-margin = 9.57\mm
  right-margin = 9.57\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.45\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 6
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.3 \lower #4.6 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.07 \with-dimensions #'(0 . 0) #'(-5.07 . 0) \fill-line { \line { \hspace #1.82 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "5." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.32)) \euterpes-bars "13.66 29.16 42.31 58.4 70.38 85.09 100.06 118.54" \euterpes-places "10.68 | 15.62 19.47 22.01 23.97 26.73 | 29.78 33.41 36.24 38.35 40.24 | 43.8 46.63 48.45 50.77 53.17 56.15 | 60.14 64.5 67.48 | 71.91 75.9 78.16 80.63 82.95 | 85.71 89.92 92.76 94.86 97.26 | 101.4 104.67 106.85 109.53 112.15 115.64"
  \time 4/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.8 . 0.7) \tempo "Allegretto." \autoBreaksOff \partial 4 d'4-\tweak extra-offset #'(-0.4 . -0.6) _\markup { \fontsize #-0.4 \italic "marziale." } |
  b'2 \once \override Beam.positions = #'(-0.9 . -2.1) a'8( g') fis'^. e'^. |
  e'2 d'8( b) g^. e'^. |
  d'( cis') d'^. g'^. fis'4 e''^> |
  d''2(^> b'4) d' |
  b'2 \once \override Beam.positions = #'(-1.0 . -2.0) a'8( g') fis'^. e'^. |
  e'2 d'8( b) g^. e'^. |
  \once \override Beam.positions = #'(-2.2 . -3.5) d'( cis') b^. a^. a'4 cis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.66)) \euterpes-bars "23.9 38.5 51.43 67.84 78.55 91.59 106.74 125.48" \euterpes-places "9.22 13.36 15.4 17.29 19.47 21.57 | 25.57 28.84 31.02 33.27 35.16 | 39.22 42.85 44.89 47.29 48.96 | 53.02 55.93 57.96 59.92 62.61 65.01 | 69.37 73.14 75.9 | 80.12 83.53 85.78 88.25 90.43 | 93.7 97.62 100.09 102.42 104.81 | 108.01 111.64 114.04 116.51 119.12 122.46"
  d'4. d'8 \once \override Beam.positions = #'(-2.1 . -0.9) e'( fis' g' a') |
  b'2 \once \override Beam.positions = #'(-0.8 . -1.9) a'8( g') fis'^. e'^. |
  e'2 \once \override Beam.positions = #'(-4.0 . -3.3) d'8( b) g^. e'^. |
  \once \override Beam.positions = #'(-3.2 . -2.2) d'( cis') d'^. g'^. fis'4 e''^> |
  d''2(^> b'4) d' |
  b'2 \once \override Beam.positions = #'(-0.9 . -1.9) a'8( g') fis'^. e'^. |
  e'2 \once \override Beam.positions = #'(-3.1 . -4.3) d'8( b) g^. e'^. |
  \once \override Beam.positions = #'(-3.3 . -2.3) d'( cis') d'^. g'^. fis'4 d'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.28)) \euterpes-bars "29.78 56.73 80.99 105.25 125.59" \euterpes-places "9.3 13.95 17 20.34 23.32 26.95 | 31.23 34.43 37.7 40.82 44.74 47.72 50.77 53.82 | 58.18 61.52 64.06 67.33 70.75 73.58 76.41 78.81 | 82.3 85.35 87.89 90.65 93.55 96.68 100.16 102.71 | 106.77 110.41 113.09 115.78 118.83 122.46"
  g'4. g'8-\tweak extra-offset #'(2.4 . 0) _\markup { \italic "dolce." } \once \override Beam.positions = #'(-1.4 . -0.3) fis'( g' a' ais') |
  \once \override Beam.positions = #'(-0.8 . -2.2) b'^> g'( e') g'( \once \override Beam.positions = #'(-0.9 . -0.8) ais')^> g'( b')^> g'( |
  \once \override Beam.positions = #'(-0.8 . -2.2) b')^> g'( e') g'( \once \override Beam.positions = #'(-0.8 . -0.9) ais')^> g'( b')^> g'^. |
  \once \override Beam.positions = #'(-0.0 . -1.0) c''( b'\> a' g' \once \override Beam.positions = #'(-1.8 . -3.1) fis' e' dis'\! c') |
  b(\< ais b fis')\! g'4( e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.71)) \euterpes-bars "33.7 59.49 85.85 99.73 125.3" \euterpes-places "8.86 12.28 15.33 18.38 22.52 25.49 28.4 31.45 | 35.23 38.13 41.11 43.94 48.08 51.14 53.97 56.8 | 61.09 63.85 66.9 69.66 73.51 76.27 80.33 83.31 | 87.31 91.08 94.93 | 101.69 104.81 108.01 110.77 113.89 117.16 119.7 122.75"
  \once \override Beam.positions = #'(-0.9 . -2.1) b'8^> g'( e') g'( \once \override Beam.positions = #'(-0.8 . -0.9) ais')^> g'( b')^> g'( |
  \once \override Beam.positions = #'(-0.9 . -1.9) b')^> g'( e') g'( \once \override Beam.positions = #'(-0.9 . -0.9) ais')^> g'( b')^> g'^. |
  \once \override Beam.positions = #'(0.0 . -1.2) d''(\> c'' a' fis' \once \override Beam.positions = #'(-2.2 . -1.8) dis' e'\! eis' fis') |
  b4 b' e'2 |
  b'8^> g( e g) ais'(^> g) b'(^> g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.88)) \euterpes-bars "31.6 55.35 75.4 100.06 125.26" \euterpes-places "9.15 12.2 14.89 17.72 21.28 24.11 26.73 29.27 | 32.9 35.52 38.42 41.18 43.65 46.34 50.19 53.1 | 57.31 60.43 63.19 65.73 68.35 72.34 | 76.99 79.54 82.95 85.49 89.2 92.17 94.86 97.55 | 101.69 105.25 108.52 111.2 113.89 116.72 120.43 123.04"
  \once \override Beam.positions = #'(-3.7 . -4.8) b'^> g( e g) \once \override Beam.positions = #'(-3.9 . -3.9) ais'(^> g) b'(^> g) |
  \once \override Beam.positions = #'(0.1 . -0.8) c''(\> b' a' g' \once \override Beam.positions = #'(-1.8 . -3.0) fis' e'\! dis' c') |
  b(\< ais b fis')\! g'4( e') |
  \once \override Beam.positions = #'(-3.4 . -5.1) b'8^> g( e g) \once \override Beam.positions = #'(-3.3 . -3.8) ais'([^> g)] \once \override Beam.positions = #'(-3.1 . -3.8) b'([^> g)] |
  \once \override Beam.positions = #'(-3.6 . -5.0) b'^> gis( eis gis) \once \override Beam.positions = #'(-3.1 . -3.8) b'([^> gis)] \once \override Beam.positions = #'(-3.0 . -3.7) cis''([^> gis)] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.79)) \euterpes-bars "27.09 44.27 61.52 74.89 92.86 107.79 124.93" \euterpes-places "8.72 11.11 13.58 15.98 18.09 20.19 22.23 24.48 | 28.76 31.09 33.48 36.54 38.93 41.73 | 45.76 48.96 51.28 53.68 55.86 58.78 | 62.9 66.1 69 72 | 76.12 79.17 81.5 84.11 87.09 90.28 | 95.52 99.22 102.42 105.57 | 109.32 112.44 114.84 117.23 119.63 123.03"
  \once \override Beam.positions = #'(-0.3 . -2.1) d''(-\tweak extra-offset #'(-0.33 . 0) \f a'\> fis' d' \once \override Beam.positions = #'(-3.9 . -4.8) a fis\! d) b'^. |
  \once \override Beam.positions = #'(-1.0 . -3.0) a'( g' e' cis' d'4) r |
  \once \override Beam.positions = #'(-3.0 . -2.1) d'8(\< cis') d'^. fis'^.\! a'4^. r |
  a4.( fis8) d4 r |
  \once \override Beam.positions = #'(-3.2 . -2.2) d'8(\< cis') d'^. g'^.\! bes'4 r |
  bes4.( g8) d4 r |
  \once \override Beam.positions = #'(-3.0 . -2.1) d'8( cis')-\tweak extra-offset #'(2.2 . 0.7) _\markup { \italic "rit." } d'^. fis'^. a'4^. r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.65)) \euterpes-bars "25.28 39.26 52.7 69.22 80.08 93.74 108.41 125.48" \euterpes-places "8.86 11.84 14.31 16.34 18.74 23.03 | 26.73 30.51 32.83 35.01 37.19 | 40.75 44.31 46.12 48.45 50.48 | 53.97 56.95 59.05 61.3 63.34 66.32 | 70.96 74.6 77.57 | 81.79 84.84 86.8 89.12 91.38 | 95.37 99.22 101.62 104.01 106.12 | 109.82 113.17 115.42 117.38 119.48 122.46"
  \once \override Beam.positions = #'(-2.8 . -2.0) d'8(-\tweak extra-offset #'(-0.6 . 0) _\markup { \fontsize #-2 \italic \bold "dim." } cis') d'^. fis'^. a'4.(\fermata \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(3.4 . 0.0) \tempo "Tempo I." ais'8) |
  b'2 \once \override Beam.positions = #'(-0.8 . -1.9) a'8( g') fis'^. e'^. |
  e'2 d'8( b) g^. e'^. |
  \once \override Beam.positions = #'(-2.4 . -1.9) d'( cis') d'^. g'^. fis'4 e''^> |
  d''2(^> b'4) d' |
  b'2 \once \override Beam.positions = #'(-0.8 . -1.9) a'8( g') fis'^. e'^. |
  e'2 d'8( b) g^. e'^. |
  d'( cis') d'^. g'^. fis'4 d'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.48)) \euterpes-bars "30.4 54.19 77.28 101.47 125.37" \euterpes-places "9.15 12.78 15.83 19.18 22.15 24.99 27.89 | 32.47 35.3 38.06 40.75 43.44 46.12 48.96 52.01 | 55.64 59.78 62.76 66.46 69.44 71.98 74.67 | 78.95 82.22 85.13 87.89 90.79 93.12 96.39 98.86 | 103.14 106.92 111.06 114.04 116.94 119.85 122.68"
  g'^. b8(-\tweak extra-offset #'(-0.8 . 0) \p c'! \once \override Beam.positions = #'(-3.0 . -2.0) cis' d' e' d') |
  b' b( d' b) \once \override Beam.positions = #'(-3.9 . -3.0) g^. b( d' b) |
  d4 \once \override Beam.positions = #'(-3.3 . -2.8) b8( c' \once \override Beam.positions = #'(-2.9 . -2.2) cis' d' e' d') |
  \once \override Beam.positions = #'(-2.9 . -2.9) fis'^. c'!( d' c') \once \override Beam.positions = #'(-3.5 . -2.8) a c'( d' c') |
  fis4 \once \override Beam.positions = #'(0.7 . -0.1) d8(\< cis \once \override Beam.positions = #'(1.1 . 2.3) d e fis g)\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.30)) \euterpes-bars "30.22 52.52 78.16 101.54 125.37" \euterpes-places "9.01 12.78 16.27 18.59 21.79 24.7 27.31 | 31.74 35.01 38.35 41.77 44.16 47.14 49.76 | 53.97 57.02 60.72 63.48 66.53 69.73 73 75.76 | 79.61 83.39 85.93 90.07 92.83 95.88 98.93 | 103.14 106.05 108.88 111.64 114.62 117.52 120.07 123.04"
  a4 \once \override Beam.positions = #'(1.9 . 1.3) fis8-\tweak extra-offset #'(0.00 . -0.61) \<( eis fis g\! a b) |
  c'4 \once \override Beam.positions = #'(2.7 . 2.2) a8( gis \once \override Beam.positions = #'(-3.6 . -2.6) a b c' d') |
  \once \override Beam.positions = #'(-2.3 . -3.0) e'( d'\< cis' d' \once \override Beam.positions = #'(-2.3 . -1.7) dis' e' eis'\! fis' |
  g'4) b8( c' \once \override Beam.positions = #'(-2.8 . -2.1) cis' d' e' d') |
  b' b( d' b) \once \override Beam.positions = #'(-4.0 . -2.9) g^. b( d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.84)) \euterpes-bars "31.27 55.89 79.21 102.16 125.66" \euterpes-places "9.37 13.07 16.2 19.54 22.66 25.86 28.76 | 32.76 36.54 39.15 42.2 44.74 47.72 50.63 53.68 | 57.09 61.09 64.72 67.7 70.89 73.8 76.85 | 80.48 83.97 88.11 91.16 94.06 97.19 99.95 | 103.51 107.28 110.99 114.69 117.67 120.57 123.26"
  d4 b8( c' \once \override Beam.positions = #'(-3.2 . -2.0) cis' d' e' d') |
  \once \override Beam.positions = #'(-3.0 . -3.0) fis'^. c'!( d' c') \once \override Beam.positions = #'(-3.9 . -2.9) a c'( d' c') |
  fis4 \once \override Beam.positions = #'(0.8 . 0.2) d8_(\< cis \once \override Beam.positions = #'(0.8 . 2.3) d e\! fis g) |
  a4 \once \override Beam.positions = #'(2.0 . 1.3) fis8_(\< eis fis g\! a b) |
  c'4 \once \override Beam.positions = #'(2.7 . 2.2) a8( gis \once \override Beam.positions = #'(-3.9 . -2.7) a\< b c' d')\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.24)) \euterpes-bars "31.2 52.3 76.99 99.55 125.8" \euterpes-places "9.44 12.06 15.4 17.72 20.99 23.24 26.37 28.55 | 32.83 36.39 39.08 42.42 45.25 47.79 50.63 | 54.55 57.53 59.92 62.54 66.17 68.71 72.05 74.45 | 78.66 82.95 85.85 89.27 91.52 94.28 97.19 | 102.27 105.25 108.37 110.99 114.47 117.23 120.72 123.41"
  \once \override Beam.positions = #'(-2.3 . -3.2) e'(\< d' cis' d' \once \override Beam.positions = #'(-2.1 . -1.9) dis' e' eis' fis')\! |
  g'4 \once \override Beam.positions = #'(-3.2 . -2.9) b8( c'! \once \override Beam.positions = #'(-3.1 . -2.4) cis' d' e' d') |
  \once \override Beam.positions = #'(3.7 . 1.8) c'!_( a fis d) \once \override Beam.positions = #'(0.9 . 1.8) dis_( e eis fis) |
  g4 b'8( c'' cis'' d'' e'' d'') |
  c''!( a' fis' d') \once \override Beam.positions = #'(-2.2 . -1.8) dis'( e' eis' fis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.99)) \euterpes-bars "30.62 54.69 76.99 100.53 114.8 125.26" \euterpes-places "9.08 12.86 15.62 18.38 21.35 24.91 28.04 | 32.03 34.94 37.84 41.11 43.65 46.27 49.25 52.15 | 56.44 60.21 63.48 66.03 68.93 71.76 74.6 | 78.66 81.5 84.33 87.16 89.92 92.83 95.59 98.28 | 102.05 105.39 108.81 112.22 | 116.72 121.04"
  g'4) d8_( g) g_([ b)] \once \override Beam.positions = #'(-3.5 . -2.6) b([ d')] |
  \once \override Beam.positions = #'(-3.2 . -4.0) g'( g) g( b) b( d') d'( g') |
  b'4 \once \override Beam.positions = #'(-3.2 . -2.3) b8( d') \once \override Beam.positions = #'(-2.4 . -0.9) d'( g') g'( b') |
  d''( d') d'( g') \once \override Beam.positions = #'(-1.0 . 0.2) g'( b') b'( d'') |
  g''4 r d'^> b'^> |
  g2\fermata r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
