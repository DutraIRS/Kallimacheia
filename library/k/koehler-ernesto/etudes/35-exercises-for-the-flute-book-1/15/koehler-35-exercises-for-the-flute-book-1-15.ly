\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 15 (Carl Fischer, 1905), printed page 16.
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
  left-margin = 10.20\mm
  right-margin = 10.20\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.71\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 16
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.1 \lower #3.9 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.12 \with-dimensions #'(0 . 0) #'(-5.12 . 0) \fill-line { \line { \hspace #0.95 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "15." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.82)) \euterpes-bars "17.92 48.99 82.28 118.01" \euterpes-places "13.55 | 20.32 23.75 27.53 31.1 35.04 38.68 42.47 46.18 | 50.84 55.07 58.57 62.43 66.8 70.8 74.74 78.74 | 84.21 88.8 93.68 98.12 102.35 106.13 110.43 114.58"
  \time 2/4 \clef treble \key e \major \once \override Score.MetronomeMark.font-size = #3 \once \override Score.MetronomeMark.extra-offset = #'(-0.3 . 0.3) \tempo "Moderato." \autoBreaksOff \partial 8 b'8(-\tweak extra-offset #'(-0.4 . 0.3) _\markup { \fontsize #1.3 \italic "risoluto." } |
  gis''16) gis''( e'') e''( \once \override Beam.positions = #'(0.0 . -1.1) b') b'( gis') gis'( |
  b') b'( a') a'( \once \override Beam.positions = #'(-1.8 . -2.2) fis') fis'( dis') dis'( |
  \once \override Beam.positions = #'(-3.1 . -3.2) b) b( bis) bis( cis') cis'( dis') dis'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.02)) \euterpes-bars "34.64 64.47 93.31 124.93" \euterpes-places "12.82 16.54 20.18 23.82 27.02 31.32 | 37.08 40.43 44.07 47.2 50.92 54.41 57.4 61.19 | 66.29 69.64 73.57 77.14 80.57 84.06 87.56 90.98 | 95.06 98.92 103.29 107.08 110.58 114.66 118.44 121.87"
  \once \override Beam.positions = #'(-2.1 . -3.2) e' dis' e' b \once \override Beam.positions = #'(-0.9 . -0.2) gis'8) b'( |
  \once \override Beam.positions = #'(0.3 . -0.1) gis''16) gis''( e'') e''( \once \override Beam.positions = #'(-0.1 . -1.2) b') b'( gis') gis'( |
  b') b'( a') a'( \once \override Beam.positions = #'(-1.8 . -2.3) fis') fis'( dis') dis'( |
  \once \override Beam.positions = #'(-3.0 . -2.9) b) b( bis) bis( cis') cis'( dis') dis'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.76)) \euterpes-bars "24.73 51.1 76.16 103.18 124.78" \euterpes-places "12.75 17.7 21.56 | 26.66 29.87 33 36.42 40.36 42.98 45.67 48.73 | 52.59 55.73 59.15 62.14 65.27 67.82 70.95 73.79 | 78.02 81.29 84.94 87.78 91.49 94.77 97.46 101.11 | 104.75 109.12 111.81 114.73 117.93 121.65"
  e'4) r8 gis'( |
  fis'16) fis'( gis') gis'( bis') bis'( e'') e''( |
  \once \override Beam.positions = #'(0.0 . -1.0) dis'') dis''( gis') gis'( \once \override Beam.positions = #'(-1.3 . -2.2) fis') fis'( dis') dis'( |
  \once \override Beam.positions = #'(2.5 . 3.2) gis) gis( bis) bis( dis') dis'( e') e'( |
  \once \override Beam.positions = #'(-3.3 . -2.8) cis' bis cis' gis' cis''8) fis'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.00)) \euterpes-bars "41.74 70.77 100.31 124.78" \euterpes-places "12.75 16.46 19.89 23.38 28.04 31.61 34.38 38.1 | 43.56 47.06 50.55 54.34 57.47 60.75 64.18 67.6 | 72.99 76.34 80.27 83.62 87.49 90.62 93.9 97.32 | 102.78 106.06 109.41 112.83 116.11 120.92"
  e'16) e'( fis') fis'( ais') ais'( dis'') dis''( |
  \once \override Beam.positions = #'(-0.2 . -1.2) cis'') cis''( fis') fis'( \once \override Beam.positions = #'(-1.9 . -3.2) e') e'( cis') cis'( |
  \once \override Beam.positions = #'(1.9 . 3.2) fis) fis( ais) ais( cis') cis'( dis') dis'( |
  b a b fis' \once \override Beam.positions = #'(-2.7 . -4.0) b'8) fis( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.72)) \euterpes-bars "40.57 66.62 97.03 124.38" \euterpes-places "12.67 16.39 19.89 23.53 26.73 30.52 34.09 37.66 | 42.25 46.69 50.04 53.47 57.91 62.5 | 68.18 71.82 75.17 78.82 82.39 86.03 89.96 93.6 | 99.29 104.09 107.74 111.6 115.24 120.12"
  b16) b( cis') cis'( b) b( fis) fis( |
  b ais b ais \once \override Beam.positions = #'(-3.0 . -2.3) b8) fis'( |
  b'16) b'( cis'') cis''( \once \override Beam.positions = #'(-0.1 . -1.1) b') b'( fis') fis'( |
  b' ais' b' ais' b'8) b'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.74)) \euterpes-bars "37.84 63.59 95.06 125" \euterpes-places "12.89 17.63 21.42 25.35 28.92 33.51 | 39.34 44.22 47.86 51.72 55.14 59.66 | 65.27 69.78 73.43 77.07 80.78 84.72 88.43 91.71 | 96.74 101.33 104.6 107.95 111.01 114.58 118.01 122.16"
  fis''16 eis'' fis'' eis'' fis''8) b'( |
  fis''16 eis'' fis'' eis'' fis''8) b' |
  fis''16( eis'' fis'' eis'' \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0.4 "allargando." \hspace #1.07 } \once \override TextSpanner.dash-period = #8.10 \once \override TextSpanner.dash-fraction = #0.117 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-3.83 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.79 . 0.68) fis''\startTextSpan eis'' fis'' eis'' |
  fis'' eis'' fis'' eis'' fis'' eis'' fis'' fisis''\stopTextSpan |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.85)) \euterpes-bars "39.92 67.53 98.78 124.96" \euterpes-places "12.82 16.61 20.32 23.89 26.95 30.23 33.36 37.15 | 41.81 45.24 48.37 51.43 54.92 58.35 61.48 64.9 | 68.98 72.7 77.36 80.86 84.43 87.92 91.64 95.06 | 100.31 104.09 108.1 111.96 115.68 120.56"
  \once \override Beam.positions = #'(0.1 . -0.2) gis'')-\tweak extra-offset #'(0.6 . -1.3) ^\markup { \italic "a tempo." } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN gis''( e'') e''( \once \override Beam.positions = #'(-0.0 . -1.2) b') b'( gis') gis'( |
  b') b'( a') a'( \once \override Beam.positions = #'(-1.8 . -2.4) fis') fis'( dis') dis'( |
  \once \override Beam.positions = #'(-3.2 . -3.1) b) b( bis) bis( cis') cis'( dis') dis'( |
  e' dis' e' b \once \override Beam.positions = #'(-0.8 . -0.0) gis'8) b'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.98)) \euterpes-bars "40.5 69.42 98.41 124.74" \euterpes-places "12.67 16.46 20.03 23.75 27.02 30.16 33.58 37.15 | 42.18 45.6 49.32 52.23 55.94 59.59 62.86 66.43 | 71.02 74.59 77.94 81.58 85.01 88.51 91.71 95.21 | 99.72 104.31 107.66 111.23 115.02 118.23 121.5"
  gis''16) gis''( e'') e''( \once \override Beam.positions = #'(0.0 . -1.2) b') b'( gis') gis'( |
  b') b'( a') a'( \once \override Beam.positions = #'(-1.8 . -2.2) fis') fis'( dis') dis'( |
  b) b( a) a( \once \override Beam.positions = #'(2.6 . 3.4) fis) fis( b) b( |
  e8) gis'16( dis' fis' e' dis' cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.71)) \euterpes-bars "40.94 69.75 99.87 124.82" \euterpes-places "13.04 16.75 20.91 24.33 27.97 31.03 34.53 37.81 | 42.61 46.04 49.53 52.81 56.67 59.88 63.52 67.02 | 71.39 74.66 78.82 82.39 86.9 90.03 93.53 96.66 | 101.25 105.26 108.83 112.4 115.68 118.95 122.3"
  \once \override Beam.positions = #'(-3.7 . -2.9) cis'( b bis a' \once \override Beam.positions = #'(-3.3 . -2.5) cis' a' dis' a' |
  gis' e') b( gis' \once \override Beam.positions = #'(-2.6 . -3.0) dis' fis' e' cis') |
  cis'( b ais b a b fis b |
  \once \override Beam.positions = #'(-3.1 . -2.7) b8) gis'16^. dis'^. fis'( e') dis'^. cis'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.16)) \euterpes-bars "39.55 67.6 96.95 124.64" \euterpes-places "12.89 16.61 20.25 22.95 26.59 29.87 33.22 36.57 | 41.16 44.43 47.86 50.84 54.49 57.91 61.26 64.83 | 69.2 72.26 76.49 79.98 83.77 87.27 90.54 93.9 | 98.63 101.76 105.33 108.54 112.4 115.75 118.81 122.23"
  \once \override Beam.positions = #'(-3.5 . -2.8) cis'( b) dis'^. cis''^. \once \override Beam.positions = #'(-2.2 . -2.1) fis'^. a'^. dis'^. b'^. |
  gis'( e') b^. gis'^. \once \override Beam.positions = #'(-2.6 . -3.0) dis'( fis') e'^. cis'^. |
  \once \override Beam.positions = #'(-3.5 . -4.1) cis'( b) ais^. b^. a_. b_. fis_. b_. |
  \once \override Beam.positions = #'(3.0 . 4.8) e( gis b e' \once \override Beam.positions = #'(-1.9 . -4.1) gis' e' b gis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.11)) \euterpes-bars "34.75 68.87 91.13 124.42" \euterpes-places "12.82 16.61 20.76 24.99 29.21 | 36.86 41.01 45.02 48.88 53.25 57.04 61.12 65.05 | 70.44 74.3 78.31 82.17 86.03 | 92.88 96.66 100.89 104.53 108.61 112.76 116.48 120.48"
  \once \override Beam.positions = #'(-3.1 . -0.8) b e' gis' b' gis'4)^> |
  \once \override Beam.positions = #'(-4.3 . -2.0) gis16( b e' gis' \once \override Beam.positions = #'(-1.1 . -3.0) b' gis' e' b |
  \once \override Beam.positions = #'(-2.1 . -0.4) e' gis' b' e'' b'4) |
  gis''16~ gis''( e'') e''( \once \override Beam.positions = #'(0.0 . -1.2) b') b'( gis') gis'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.90)) \euterpes-bars "42.32 73.75 84.64 114.07 123.87" \euterpes-places "13.04 16.75 20.54 24.11 27.9 31.47 35.26 39.19 | 44.07 47.86 51.65 55 59.88 63.16 67.02 70.37 | 75.17 79.92 | 86.32 89.74 93.17 96.59 101.03 104.17 107.44 110.87 | 115.53 120.43"
  \once \override Beam.positions = #'(0.0 . -1.3) b') b'( gis') gis'( \once \override Beam.positions = #'(-2.0 . -3.3) e') e'( b) b( |
  \once \override Beam.positions = #'(2.5 . 3.2) gis) gis( b) b( \once \override Beam.positions = #'(-2.3 . -1.0) e') e'( gis') gis'( |
  e4) r |
  \once \override Beam.positions = #'(1.1 . 2.2) e16\<( dis e gis b e' gis' b' |
  e''4\!) r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
