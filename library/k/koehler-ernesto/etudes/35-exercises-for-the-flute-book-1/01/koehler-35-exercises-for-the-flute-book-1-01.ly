\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 1 (Carl Fischer, 1905), printed page 2.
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
  left-margin = 9.32\mm
  right-margin = 9.32\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.72\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 2
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.1 \lower #4.5 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.99 \with-dimensions #'(0 . 0) #'(-4.99 . 0) \fill-line { \line { \hspace #0.82 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(38.82 . -7.74) \bold \fontsize #7 "15"
  \translate #'(45.00 . -7.74) \fontsize #9 \override #'(line-width . 41.50) \justify-line { "Easy" "Exercises" }
  \translate #'(49.47 . -13.03) \bold \fontsize #4.2 \override #'(line-width . 26.08) \justify-line { "for" "the" "Flute." }
  \translate #'(102.44 . -19.44) \bold \fontsize #0.4 \override #'(line-width . 23.92) \justify-line { "ERNESTO" "KÖHLER." }
  \translate #'(105.35 . -22.94) \bold \fontsize #-0.4 \override #'(line-width . 16.17) \justify-line { "Op.33" "Book" "I." }
  % facsimile only: begin
  \translate #'(41.05 . -171.80) \bold \italic \fontsize #-1 \override #'(line-width . 44.18) \justify-line { "Published" "MCMV" "by" "Carl" "Fischer" "New" "York." }
  % facsimile only: end
}
\noPageBreak
\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "1." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.02)) \euterpes-bars "34.9 62.21 91.82 119.06" \euterpes-places "9.09 12.44 15.87 18.85 21.98 25.26 28.39 31.66 | 36.8 40.75 44.11 47.23 50.66 55.5 58.99 | 64.3 68.1 71.9 75.4 78.67 82.03 85.38 | 92.46 96.26 100.5 104.08 107.73 112.42 116.17"
  \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.8 . -0.2) \tempo "Allegro moderato." \autoBreaksOff \once \override Beam.positions = #'(-1.1 . 0.1) g'8(-\tweak extra-offset #'(0 . -0.5) _\markup { \italic "dolce." } a' b') c''^. \once \override Beam.positions = #'(0.1 . -0.9) e''( b' c'') g'^. |
  \once \override Beam.positions = #'(-1.8 . -3.6) a'( e' f') a^. e'4( d'8) r |
  \stemUp \once \override Beam.positions = #'(2.7 . 4.4) g( a g) e'_. \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.8) d'( a') g'4 |
  \once \override Beam.positions = #'(-1.9 . -3.1) fis'8( g' cis') d'^. e'4( c'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.49)) \euterpes-bars "30.02 53.79 77.04 98.86 126.13" \euterpes-places "6.56 10.21 13.04 16.02 18.63 21.83 24.44 27.42 | 31.81 34.79 38.07 40.75 44.11 47.91 50.55 | 55.73 58.48 61.54 64.3 67.13 70.26 73.46 | 79.64 83.14 85.98 88.66 91.64 95.88 | 100.36 103.63 106.84 109.89 113.77 116.97 120.4 123.67"
  \once \override Beam.positions = #'(-1.0 . 0.1) g'( a' b') c''^. \once \override Beam.positions = #'(0.2 . -1.1) e''( b' c'') g'^. |
  \once \override Beam.positions = #'(-1.8 . -3.4) a'( e' f') a^. e'4( d'8) r |
  \once \override Beam.positions = #'(-4.6 . -3.8) g( a g) e'^. \once \override Beam.positions = #'(-2.2 . -1.3) d'( a') g'4 |
  \once \override Beam.positions = #'(-1.2 . -0.2) fis'8( g' a') b'^. c''4^. r |
  \once \override Beam.positions = #'(-2.8 . -3.5) e'8( c' b) a^. \once \override Beam.positions = #'(-2.7 . -3.5) dis'( c' b) a^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.27)) \euterpes-bars "29.8 55.43 79.2 103.74 125.76" \euterpes-places "6.41 9.98 13.04 16.02 19.22 24.14 27.81 | 31.59 34.72 38.67 41.87 44.55 47.16 50.14 52.9 | 56.99 60.42 63.18 66.16 69.66 73.01 76.91 | 80.84 83.74 85.98 89.33 92.83 95.74 98.49 101.17 | 105.2 107.73 110.56 113.62 116.82 120.47 123.44"
  \once \override Beam.positions = #'(-2.0 . -0.8) e'( c'' b') a'^. a'4( gis'8) r |
  \once \override Beam.positions = #'(-0.0 . -1.2) b'( a' gis' f' \once \override Beam.positions = #'(-1.9 . -3.2) e' d' c' b |
  \once \override Beam.positions = #'(2.8 . 1.7) a gis f e) c'4( a8) r |
  \once \override Beam.positions = #'(-2.1 . -3.9) e'( c' b) a^. \once \override Beam.positions = #'(-2.6 . -3.9) dis'( c' b) a^. |
  \once \override Beam.positions = #'(-2.0 . -0.9) e'( c'' b') a'^. e''4( b'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.23)) \euterpes-bars "29.5 53.12 76.48 100.36 125.76" \euterpes-places "6.41 9.54 12.37 15.2 18.7 21.23 24.29 27.12 | 32.33 35.02 37.92 40.53 43.66 47.13 50.59 | 54.76 57.44 60.87 63.7 66.9 69.93 73.24 | 77.11 79.64 82.92 85.83 88.58 91.49 94.54 97.67 | 102.07 104.75 107.88 110.79 113.62 116.97 119.73 123.3"
  \once \override Beam.positions = #'(-0.8 . -2.0) c''( b' g') e'^. fis'( e' b) g^. |
  \once \override Beam.positions = #'(2.2 . 3.2) fis( g a) b_. e4 r8 e' |
  \once \override Beam.positions = #'(-1.9 . -1.9) g'( e' g' e') e4 r8 e' |
  \once \override Beam.positions = #'(-1.9 . -2.0) g'\<( e' g' e' \once \override Beam.positions = #'(-2.0 . -2.0) g' e' g' e'\!) |
  \once \override Beam.positions = #'(-1.3 . -0.2) g'(-\tweak extra-offset #'(-0.6 . 0) \f f' e'') d''^.-\tweak extra-offset #'(0 . 1.0) ^> b'^.-\tweak extra-offset #'(0 . 1.0) ^>\> g'^.-\tweak extra-offset #'(0 . 1.0) ^> f'^.-\tweak extra-offset #'(0 . 1.0) ^> d'^.-\tweak extra-offset #'(0 . 1.0) ^>\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.28)) \euterpes-bars "26.08 52.75 77.26 102.55 125.87" \euterpes-places "6.56 9.69 12.96 18.7 22.72 | 27.71 30.77 33.9 37.03 40.45 43.73 46.71 49.84 | 54.46 57.59 60.5 63.77 66.9 70.85 74.08 | 79.05 81.73 84.86 88.06 91.19 94.77 97.9 | 103.19 106.09 109.82 113.09 115.7 120.17 123.55"
  \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #-0.4 "allargando" \hspace #4.76 } \once \override TextSpanner.dash-period = #4.84 \once \override TextSpanner.dash-fraction = #0.196 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #1.27 \once \override TextSpanner.direction = #UP \once \override TextSpanner.extra-offset = #'(-0.09 . 0.26) b\startTextSpan r g4( \acciaccatura b8 a4 g) |
  \once \override Beam.positions = #'(-0.9 . 0.2) g'8\stopTextSpan(-\tweak extra-offset #'(0 . -0.8) ^\markup { \fontsize #0.4 \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN a' b') c''^. \once \override Beam.positions = #'(0.1 . -0.8) e''( b' c'') g'^. |
  \once \override Beam.positions = #'(-1.8 . -3.7) a'( e' f') a^. e'4( d'8) r |
  \once \override Beam.positions = #'(-4.2 . -3.5) g( a g) e'^. \once \override Beam.positions = #'(-2.3 . -1.2) d'( a') g'4 |
  \once \override Beam.positions = #'(-1.9 . -2.9) fis'8( g' cis') d'^. e'4( c'8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.96)) \euterpes-bars "29.58 51.7 74.2 101.96 125.8" \euterpes-places "6.78 9.83 12.81 15.35 18.18 21.23 24.36 27.34 | 30.99 33.9 36.51 39.41 42.39 46.19 48.91 | 53.64 56.17 59.38 61.99 65.04 67.5 70.63 | 77.11 79.87 83.74 86.57 88.88 91.94 96.11 99.01 | 103.63 107.36 110.71 113.69 116.75 120.02 123"
  \once \override Beam.positions = #'(-1.1 . 0.1) g'( a' b') c''^. \once \override Beam.positions = #'(0.1 . -1.0) e''( b' c'') g'^. |
  \once \override Beam.positions = #'(-1.9 . -3.4) a'( e' f') a^. e'4( d'8) r |
  \once \override Beam.positions = #'(-4.5 . -3.5) g( a g) e'^. d'( a') g'4 |
  \once \override Beam.positions = #'(-1.2 . 0.1) fis'8( g' f''!) d''^.-\tweak extra-offset #'(0.6 . 0) _\markup { \italic "rit." } b'^. g'^. f'^. d'^. |
  c'4_\markup { \italic "a tempo." } c''8( b') \once \override Beam.positions = #'(0.1 . -0.9) b'( a') a'( g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.59)) \euterpes-bars "30.7 55.06 79.76 101.88 125.76" \euterpes-places "6.48 10.21 13.11 16.24 18.92 22.65 25.48 28.39 | 32.33 35.24 37.92 40.83 43.66 46.19 48.87 51.85 | 56.62 60.27 63.25 65.64 68.54 72.04 74.73 77.48 | 81.13 84.78 87.62 90.45 93.58 96.33 99.76 | 104.15 107.06 109.74 112.57 115.33 118.16 121.07 123.75"
  \once \override Beam.positions = #'(-2.6 . -3.2) g'^. cis'( d' e' f' fis' a' g') |
  \once \override Beam.positions = #'(-3.0 . -1.8) e'( c') c''( b') \once \override Beam.positions = #'(-0.2 . -1.1) b'( a') a'( g') |
  \once \override Beam.positions = #'(-2.7 . -3.0) g'^. cis'( d' e' f' fis' a' g') |
  e'4 e''8( d'') d''( cis'') cis''( bes') |
  \once \override Beam.positions = #'(-0.3 . -1.3) bes'( a') a'( g') \once \override Beam.positions = #'(-1.1 . -2.0) g'( f') f'( e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.75)) \euterpes-bars "36.06 66.83 95.07 125.61" \euterpes-places "6.56 10.28 14.68 18.25 21.83 25.33 29.13 32.71 | 38.07 41.72 45.3 49.17 52.97 56.32 59.97 63.77 | 68.91 73.39 77.26 80.84 84.86 88.29 92.09 | 96.63 101.62 104.83 108.7 111.83 116.45 119.73 123.3"
  e'( d' cis' d' \once \override Beam.positions = #'(-1.3 . -0.3) g' f' b' a') |
  \once \override Beam.positions = #'(-0.9 . -2.9) a'( g' e' c' \once \override Beam.positions = #'(-3.0 . -2.0) b) g'( f' d' |
  c'4) \once \override Beam.positions = #'(-1.8 . -2.4) c''8^. c'-. \once \override Beam.positions = #'(-2.7 . -3.6) b'^. b^. a'^. a^. |
  \once \override Beam.positions = #'(-2.3 . -3.1) g'^. cis'( d' e' f' fis' a' g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.96)) \euterpes-bars "34.87 66.12 94.32 125.46" \euterpes-places "6.41 10.06 13.86 17.51 20.86 24.59 28.16 31.81 | 36.8 41.2 44.85 48.35 51.63 56.1 59.45 63.03 | 67.57 72.19 75.32 79.12 82.4 86.87 91.49 | 96.78 101.25 104.75 108.18 111.75 115.48 118.83 122.63"
  \once \override Beam.positions = #'(-2.8 . -2.7) e'( c') c''^. c'^. \once \override Beam.positions = #'(-2.6 . -3.6) b'^. b-. a'^. a^. |
  \once \override Beam.positions = #'(-1.9 . -2.4) g'^. cis'( d' e' f' fis' a' g') |
  e'4 \once \override Beam.positions = #'(-1.1 . -1.3) e''8^. e'^. \once \override Beam.positions = #'(-1.8 . -2.8) d''^. d'^. cis''^. cis'-. |
  \once \override Beam.positions = #'(-3.0 . -3.9) bes'^. bes^. a'^. a^. \once \override Beam.positions = #'(-3.7 . -4.5) g'^. g^. f'^. f-. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.02)) \euterpes-bars "34.42 63.18 94.62 125.69" \euterpes-places "6.48 10.21 14.3 17.81 21.16 24.59 27.86 31.29 | 36.51 39.56 43.06 46.56 49.84 52.97 56.47 60.87 | 65.04 68.84 72.42 76.22 80.09 83.67 87.69 91.12 | 96.56 100.13 103.63 106.91 111.6 115.33 119.06 122.56"
  \once \override Beam.positions = #'(-2.0 . -3.1) e'( d' cis' d') \once \override Beam.positions = #'(-1.3 . -0.3) g'( f') b'( a') |
  \once \override Beam.positions = #'(-0.9 . -2.4) a'( g' e' c' \once \override Beam.positions = #'(-4.0 . -3.7) b)[ g f'8.(\fermata b16)] |
  \once \override Beam.positions = #'(3.7 . 2.8) c'8_. e( g) a_. \once \override Beam.positions = #'(2.1 . 2.9) g_. e( g) a_. |
  \once \override Beam.positions = #'(2.2 . 3.8) g_. e( g) d'_. \once \override Beam.positions = #'(-4.2 . -2.5) c'^. g( c') f'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.75)) \euterpes-bars "32.71 59.68 87.09 114.96 125.8" \euterpes-places "6.71 10.28 13.48 16.47 19.97 23.32 26.6 29.73 | 34.2 37.18 40.83 44.25 47.16 50.21 53.34 56.32 | 60.94 63.9 67.8 71.08 74.28 77.78 80.84 84.11 | 89.11 91.79 94.99 98.49 102.48 106.06 109.45 113.03 | 116.75 121.6"
  \once \override Beam.positions = #'(-3.9 . -3.2) e'^. g( c') f'^. \once \override Beam.positions = #'(-3.9 . -2.9) e'^. g( c') f'^. |
  \once \override Beam.positions = #'(-3.2 . -1.9) e'^. c'( e') a'^. \once \override Beam.positions = #'(-2.3 . -0.9) g'^. e'( g') d''^. |
  c'' r g''^. e''^. \once \override Beam.positions = #'(-1.1 . -2.9) c''( g') e'^. c'-. |
  \once \override Beam.positions = #'(-5.2 . -3.0) g( e) e''^. c''^. \once \override Beam.positions = #'(-2.5 . -0.9) g'^. e'( g') c''^. |
  c'2 r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
