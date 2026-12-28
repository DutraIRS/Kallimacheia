\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 6 (Carl Fischer, 1905), printed page 7.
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
  left-margin = 9.12\mm
  right-margin = 9.12\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.16\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 7
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.7 \bold \fromproperty #'page:page-number-string \hspace #0.8 } } % printed page number
  oddFooterMarkup = \markup \raise #5.19 \with-dimensions #'(0 . 0) #'(-5.19 . 0) \fill-line { \line { \hspace #1.40 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "6." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.57)) \euterpes-bars "34.87 62.62 89.92 119.77" \euterpes-places "11.27 15.64 18.74 22.07 25.16 28.78 31.88 | 36.38 39.41 42.58 45.68 49.15 52.62 55.94 59.11 | 64.35 68.85 72.47 75.94 79.7 83.17 86.71 | 91.95 95.42 98.96 102.36 105.9 109.51 112.83 116.6"
  \time 4/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.6 . 1.3) \tempo "Allegro." \autoBreaksOff r4-\tweak extra-offset #'(2.4 . -0.9) _\markup { \italic "deciso" } \once \override Beam.positions = #'(-2.7 . -2.0) b8( b') e'([ e'')] \once \override Beam.positions = #'(-1.1 . -0.2) fis'([ fis'')] |
  \once \override Beam.positions = #'(-1.0 . -0.1) g'( g'') e''^. b'^. g'^. e'^. b^. g^. |
  e4 \once \override Beam.positions = #'(-3.1 . -2.1) b8( b') e'([ e'')] \once \override Beam.positions = #'(-2.1 . -1.2) d'([ d'')] |
  \once \override Beam.positions = #'(-3.0 . -1.8) c'( c'') a'^. e'^. \once \override Beam.positions = #'(-3.5 . -3.6) c'^. a^. b^. c'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.10)) \euterpes-bars "30.7 54.5 78.96 102.24 126.3" \euterpes-places "9 13.14 15.94 18.97 21.47 24.94 28.26 | 32.47 35.13 37.56 41.25 43.91 46.71 49.59 52.32 | 55.94 60.29 64.06 66.64 69 72.76 76.38 | 80.73 83.24 85.97 88.7 91.43 94.09 97.12 99.48 | 103.76 107.67 110.99 114.68 117.26 120.73 123.76"
  d4 \once \override Beam.positions = #'(-4.3 . -3.4) fis8( fis') \once \override Beam.positions = #'(-3.9 . -3.0) g([ g')] \once \override Beam.positions = #'(-3.8 . -2.9) gis([ gis')] |
  \once \override Beam.positions = #'(-3.6 . -2.9) a([ a')] \once \override Beam.positions = #'(1.0 . 0.4) d[_. cis]_. \once \override Beam.positions = #'(0.9 . 2.1) d_. e_. fis_. g_. |
  a4 \once \override Beam.positions = #'(-3.9 . -3.0) gis8( gis') \once \override Beam.positions = #'(-3.6 . -2.9) a([ a')] \once \override Beam.positions = #'(-3.5 . -2.6) ais([ ais')] |
  \once \override Beam.positions = #'(-3.3 . -1.2) b( b') g'^. e''^. \once \override Beam.positions = #'(-0.2 . -1.8) d''^. b'^. g'^. e'^. |
  d'4 \once \override Beam.positions = #'(-3.2 . -2.1) b8( b') \once \override Beam.positions = #'(-1.4 . -0.9) e'([ e'')] \once \override Beam.positions = #'(-1.2 . -0.4) fis'([ fis'')] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.22)) \euterpes-bars "32.4 54.2 78.85 101.91 126.27" \euterpes-places "9 11.88 14.76 17.93 20.81 23.84 26.57 29.96 | 34.02 38.15 41.25 43.84 46.42 49.07 51.73 | 56.16 58.89 61.55 64.2 67.97 70.33 73.43 76.01 | 80.59 84.5 87.67 90.25 92.76 96.01 99.03 | 103.61 106.19 109.51 112.39 115.27 117.85 120.66 123.54"
  \once \override Beam.positions = #'(-1.1 . 0.1) g'( g'') e''^. b'^. g'^. e'^. b^. g^. |
  e4 \once \override Beam.positions = #'(-3.0 . -2.3) b8( b') \once \override Beam.positions = #'(-1.2 . -0.8) e'([ e'')] d'([ d'')] |
  \once \override Beam.positions = #'(-2.3 . -1.8) c'([ c'')] g'[^. fis']^. \once \override Beam.positions = #'(-2.1 . -0.3) eis'^. fis'^. a'^. c''^. |
  e''4 \once \override Beam.positions = #'(-4.0 . -3.0) fis8( fis') \once \override Beam.positions = #'(-3.5 . -2.7) a([ a')] \once \override Beam.positions = #'(-2.4 . -1.4) c'([ c'')] |
  \once \override Beam.positions = #'(-3.1 . -2.4) b([ b')] b[^. e']^. \once \override Beam.positions = #'(-1.1 . 0.1) g'^. b'^. e''^. g''^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.93)) \euterpes-bars "30.26 49.52 74.42 97.34 126.27" \euterpes-places "9 13.06 16.09 18.82 21.84 24.94 27.9 | 31.81 35.5 38.82 42.51 46.93 | 51.07 54.09 57.04 61.1 63.83 66.56 69.44 72.03 | 75.86 79.18 82.58 85.83 88.78 91.21 94.24 | 98.81 102.8 106.12 110.33 113.57 116.75 120.14 123.39"
  b4 \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.7 "rall." \hspace #-0.07 } \once \override TextSpanner.dash-period = #7.27 \once \override TextSpanner.dash-fraction = #0.131 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #0.33 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(0.61 . 0.29) a8\startTextSpan( b) \once \override Beam.positions = #'(2.5 . 3.3) g([ b)] fis([ b)] |
  e r b'4 e''4.( es''8\stopTextSpan) |
  \once \override Beam.positions = #'(-0.9 . -1.2) d''-\tweak extra-offset #'(0.5 . -0.1) _\markup { \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN fis'( g' gis' \once \override Beam.positions = #'(0.0 . -1.2) a' b' a' fis' |
  d'4) \once \override Beam.positions = #'(-0.4 . -1.2) d''8( fis') \once \override Beam.positions = #'(-1.0 . -1.2) cis''([ e')] \once \override Beam.positions = #'(-1.3 . -2.2) b'([ d')] |
  \once \override Beam.positions = #'(-2.6 . -3.2) b'^> cis'( d' dis' \once \override Beam.positions = #'(-1.8 . -3.0) e' fis' e' cis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.78)) \euterpes-bars "30.96 55.02 76.93 101.17 126.08" \euterpes-places "8.93 13.06 16.6 18.89 21.47 25.02 28.93 | 32.47 36.09 38.89 42.29 44.94 47.89 50.55 53.28 | 56.6 60.22 62.8 65.97 68.41 71.8 74.46 | 78.45 81.25 83.98 87.6 89.88 92.32 95.71 98.22 | 102.5 104.86 107.37 110.84 113.57 116.89 119.85 123.46"
  a4) \once \override Beam.positions = #'(-2.9 . -3.9) gis'8( gis) \once \override Beam.positions = #'(-2.6 . -3.1) a'([ a)] \once \override Beam.positions = #'(-2.4 . -3.3) ais'([ ais)] |
  \once \override Beam.positions = #'(-1.8 . -2.3) b'^> cis'( d' dis' \once \override Beam.positions = #'(-1.9 . -2.8) e' fis' e' cis' |
  a4) \once \override Beam.positions = #'(-2.7 . -3.3) a'8( a) \once \override Beam.positions = #'(-2.9 . -3.3) gis'([ a)] \once \override Beam.positions = #'(-2.8 . -3.6) g'([ a)] |
  \once \override Beam.positions = #'(-3.6 . -4.6) fis' fis^. g^. gis^. \once \override Beam.positions = #'(-3.6 . -2.6) a^. b^. cis'-. d'^. |
  \once \override Beam.positions = #'(-2.0 . -0.8) e'^.\< fis'^. g'!^. gis'^. a'^. ais'^. b'^.\! cis''^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.98)) \euterpes-bars "30 51.18 74.98 99.44 126.34" \euterpes-places "9.3 12.1 14.46 17.56 20.37 22.95 25.68 28.49 | 31.14 34.76 37.27 40.37 44.06 45.98 49.15 | 52.54 55.27 57.71 61.25 63.69 66.42 69.29 72.03 | 76.6 80.29 83.09 87.08 91.14 93.72 96.6 | 101.17 104.27 108.33 112.02 114.83 117.85 120.73 123.17"
  \once \override Beam.positions = #'(-0.8 . -1.2) d''^>-\tweak extra-offset #'(0.0 . 0.7) \p fis'( g'! gis' \once \override Beam.positions = #'(-0.1 . -1.2) a'! b' a' fis' |
  d'4) \once \override Beam.positions = #'(-1.8 . -2.2) d''8( d') \once \override Beam.positions = #'(-1.3 . -2.2) cis''([ cis')] \once \override Beam.positions = #'(-2.3 . -3.0) b'([ b)] |
  \once \override Beam.positions = #'(-1.8 . -2.3) d''^> d'( e' eis' \once \override Beam.positions = #'(-1.0 . -2.2) fis' g' fis' d' |
  b4) \once \override Beam.positions = #'(-1.3 . -2.1) d''8( d') cis''([ cis')] \once \override Beam.positions = #'(-2.2 . -3.0) b'([ b)] |
  \once \override Beam.positions = #'(-2.7 . -3.3) fis'' b( c'! cis' \once \override Beam.positions = #'(-2.0 . -4.4) e' d' b fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.50)) \euterpes-bars "29.26 53.95 72.65 88.59 105.6 126.23" \euterpes-places "9.22 13.5 15.72 19.26 22.51 24.94 27.53 | 32.18 34.54 38.01 40.07 43.1 45.02 48.34 51.73 | 55.42 58.08 61.25 63.46 65.9 70.62 | 74.39 76.66 79.55 82.87 85.75 | 90.03 92.73 95.2 99.63 102.65 | 107.3 112.1 115.42 118.15 121.54 124.13"
  d4 \once \override Beam.positions = #'(-4.0 . -3.1) fis8( fis') \stemDown \once \override Beam.positions = #'(-4.6 . -3.3) eis([ eis')] \stemNeutral \once \override Beam.positions = #'(-4.2 . -3.2) fis([ fis')] |
  \stemUp \once \override Beam.positions = #'(0.5 . 2.1) cis''^> fis( eis fis \stemNeutral \once \override Beam.positions = #'(2.3 . 3.6) g fis ais cis' |
  \once \override Beam.positions = #'(-1.9 . -1.8) e' fis' eis'_\markup { \italic "rall." } fis') d''4.( cis''8) |
  b'-\tweak extra-offset #'(-0.1 . 0.2) _\markup { \italic "a tempo." } r b4( d'-\tweak extra-offset #'(1.7 . 2.2) _\markup { \italic "dolce." } fis' |
  b'8) r b4( dis' a') |
  b'4.( ais'8 a' fis' dis' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.95)) \euterpes-bars "27.78 50.48 76.12 99.85 126.23" \euterpes-places "9.22 12.96 16.24 20.66 24.5 | 29.22 33.95 36.6 39.63 42.21 45.31 47.67 | 52.25 54.9 57.93 60.88 64.06 67.23 69.66 73.13 | 77.41 81.99 85.01 87.67 90.7 93.94 96.6 | 101.62 104.79 108.11 110.92 114.09 117.11 120.44 123.09"
  a r fis4( dis \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(3.2 . 0) \tempo "Tempo I." \stemUp b) |
  \stemNeutral e \once \override Beam.positions = #'(-3.1 . -2.1) b8( b') \once \override Beam.positions = #'(-1.3 . -0.9) e'([ e'')] \once \override Beam.positions = #'(-1.2 . -0.8) fis'([ fis'')] |
  \once \override Beam.positions = #'(-1.0 . 0.1) g'( g'') e''^. b'^. g'^. e'^. b^. g^. |
  e4 \once \override Beam.positions = #'(-3.2 . -2.3) b8( b') \once \override Beam.positions = #'(-1.3 . -0.3) e'([ e'')] d'([ d'')] |
  \once \override Beam.positions = #'(-3.1 . -1.9) c'( c'') a'^. e'^. \once \override Beam.positions = #'(-3.5 . -3.4) c'^. a^.-\tweak extra-offset #'(2.4 . 6.1) ^\markup { \fontsize #-0.5 \italic "dim." } b^. c'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.15)) \euterpes-bars "32.4 56.27 81.62 106.05 126.38" \euterpes-places "9.59 13.95 16.83 19.63 22.73 25.9 29.59 | 33.95 36.53 39.55 43.24 45.83 48.41 51.14 54.17 | 57.63 61.92 65.46 68.56 71.51 74.68 78.45 | 83.61 86.27 89.15 92.1 94.98 97.78 100.51 103.09 | 107.6 110.99 113.35 116.08 118.89 121.47 123.83"
  d4 \once \override Beam.positions = #'(-4.3 . -3.4) fis8( fis') \once \override Beam.positions = #'(-4.1 . -2.9) g([ g')] \once \override Beam.positions = #'(-4.0 . -2.8) gis([ gis')] |
  \once \override Beam.positions = #'(-3.6 . -2.9) a([ a')] \once \override Beam.positions = #'(0.9 . 0.3) d[_. cis]_. \once \override Beam.positions = #'(1.2 . 2.2) d_. e_. fis_. g_. |
  a4 \once \override Beam.positions = #'(-4.0 . -3.1) gis8( gis') \once \override Beam.positions = #'(-3.6 . -2.8) a([ a')] \once \override Beam.positions = #'(-3.9 . -2.8) ais([ ais')] |
  \once \override Beam.positions = #'(-3.1 . -1.0) b( b') g'^. e''^. \once \override Beam.positions = #'(-0.3 . -1.8) d''^. b'^. g'^. e'^. |
  d'4 \once \override Beam.positions = #'(-3.1 . -2.6) b8( b') \once \override Beam.positions = #'(-1.3 . -0.8) e'([ e'')] \once \override Beam.positions = #'(-1.3 . -0.8) fis'([ fis'')] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.74)) \euterpes-bars "32.99 55.72 80.14 102.54 126.12" \euterpes-places "9.37 12.99 15.57 18.52 21.99 24.8 27.6 30.63 | 34.54 38.6 41.55 44.57 46.93 50.03 53.13 | 57.27 60.14 62.95 65.83 69.59 72.62 75.35 78 | 81.69 85.97 88.63 91.51 94.46 97.49 100.07 | 103.98 106.78 109.66 112.54 115.2 117.93 120.73 123.39"
  \once \override Beam.positions = #'(-0.9 . 0.2) g'( g'') e''^. b'^. g'^. e'^. b^. g^. |
  e4-\tweak extra-offset #'(1.1 . -1.2) _\markup { \fontsize #1.5 \bold "Più mosso." } \once \override Beam.positions = #'(-2.8 . -2.2) b8( b') \once \override Beam.positions = #'(-1.2 . -0.8) e'([ e'')] \once \override Beam.positions = #'(-2.2 . -1.3) d'([ d'')] |
  \once \override Beam.positions = #'(-2.9 . -1.3) c'( c'') g'^. fis'^. \once \override Beam.positions = #'(-2.0 . -0.2) eis'^. fis'^. a'^. c''^. |
  e''4 \once \override Beam.positions = #'(-4.1 . -3.2) fis8( fis') \once \override Beam.positions = #'(-3.4 . -2.8) a([ a')] \once \override Beam.positions = #'(-2.4 . -1.9) c'([ c'')] |
  \once \override Beam.positions = #'(-3.0 . -2.2) b([ b')] b[^. e']^. \once \override Beam.positions = #'(-0.9 . 0.2) g' b' e'' g'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.51)) \euterpes-bars "34.79 64.39 95.42 126.34" \euterpes-places "9.67 14.17 17.78 21.11 24.5 27.75 31.29 | 36.6 39.78 43.32 46.49 50.11 53.43 57.63 61.1 | 66.12 69.15 72.62 76.67 81.55 85.01 89 92.39 | 97.56 100.95 104.2 107.6 111.21 114.68 118.52 123.17"
  b4 a8(-\tweak extra-offset #'(-0.5 . -0.7) _\markup { \fontsize #-1 \italic \bold "rall." } b) g([ b)] fis([ b)] |
  \stemDown \once \override Beam.positions = #'(-4.8 . -3.1) e( g b e' \stemNeutral \once \override Beam.positions = #'(-1.0 . -2.3) g' fis' e' dis' |
  \once \override Beam.positions = #'(-1.2 . -0.2) fis') c''( b' ais' \once \override Beam.positions = #'(-2.3 . -1.9) a' fis' dis' b') |
  \stemDown \once \override Beam.positions = #'(-4.9 . -3.2) e( g b e' \stemNeutral \once \override Beam.positions = #'(-1.1 . -2.1) g' fis' e' dis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.48)) \euterpes-bars "39.78 69.11 98 126.12" \euterpes-places "9.59 13.06 16.53 21.18 25.39 28.85 33.21 36.75 | 41.1 44.2 47.67 51.58 55.86 59.18 62.65 66.34 | 70.99 74.17 78 80.73 85.23 87.89 91.21 94.9 | 99.77 103.09 106.41 109.22 113.5 117.56 120.36 123.46"
  \once \override Beam.positions = #'(-2.7 . -3.7) fis') c'( b ais a fis dis b) |
  \once \override Beam.positions = #'(2.2 . 4.4) e( g b e' \once \override Beam.positions = #'(-2.1 . -3.1) dis' fis' b' b) |
  \once \override Beam.positions = #'(2.2 . 4.0) e( g b e' dis' fis' b' b) |
  \once \override Beam.positions = #'(1.3 . 2.3) e( dis e g) \once \override Beam.positions = #'(-3.8 . -3.1) b( ais b e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.27)) \euterpes-bars "35.87 66.45 96.08 115.6 124.94" \euterpes-places "9.59 13.14 16.38 19.33 22.8 27.01 29.89 33.28 | 37.56 41.03 44.43 47.6 50.4 54.02 58 61.55 | 67.15 70.99 74.53 78.3 81.69 85.6 88.92 92.54 | 98 102.49 106.49 111.14 | 116.3 121"
  g'( fis' g' b') e''( dis'' e'' g'') |
  \once \override Beam.positions = #'(-0.8 . -0.9) b'( e'') g'( b') \once \override Beam.positions = #'(-3.1 . -3.1) e'( g') b( e') |
  \once \override Beam.positions = #'(-1.9 . -1.9) g'( b') e'( g') b( e') g( b) |
  e4 r e'4. e'8 |
  e'2 r\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
