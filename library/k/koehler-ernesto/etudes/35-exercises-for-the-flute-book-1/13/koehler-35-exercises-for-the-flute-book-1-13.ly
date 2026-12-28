\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 13 (Carl Fischer, 1905), printed page 14.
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
  left-margin = 9.13\mm
  right-margin = 9.13\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.25\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 14
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.3 \lower #3.6 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #6.03 \with-dimensions #'(0 . 0) #'(-6.03 . 0) \fill-line { \line { \hspace #1.18 \bold \fontsize #-2.5 "9088_15" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "13." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.88)) \euterpes-bars "29.79 44.22 66.5 98.42 119.37" \euterpes-places "12.22 17.38 20.47 23.64 27.03 | 32.77 36.82 40.14 | 45.73 48.97 52.65 56.19 59.58 62.96 | 68.41 74.31 78.8 81.74 85.06 87.93 90.73 93.3 96.03 | 100.01 105.9 109.14 112.53 115.77"
  \time 6/8 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.6 . 0.9) \tempo "Andantino." \autoBreaksOff fis'4(-\tweak extra-offset #'(1.1 . 1.3) _\markup { \italic "a guisa di Barcarola." }-\tweak extra-offset #'(-1.0 . -0.1) \p eis'8 \once \override Beam.positions = #'(-1.2 . -2.6) fis' d' b) |
  eis'4( g'8 fis'4.) |
  d''8( cis'' b' \once \override Beam.positions = #'(-1.8 . -3.3) fis' d' b) |
  cis'( \acciaccatura e'8 d'8. cis'16) \stemUp \once \override Beam.positions = #'(2.8 . 4.9) fis_. ais_. b_. cis'_. d'_. e'_. |
  \stemNeutral fis'4( eis'8 fis' d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.00)) \euterpes-bars "24.3 49.12 70.25 92.2 105.9 126.08" \euterpes-places "11.93 16.2 19.59 | 26.07 30.56 34.83 38.37 43.23 46.39 | 50.52 55.01 57.51 60.98 63.55 67.66 | 73.35 77.47 80.79 84.17 88.67 | 92.86 98.09 101.41 | 107.81 112.82 116.21 119.96 123.28"
  eis'4( g'8 fis'4.) |
  \once \override Beam.positions = #'(-3.0 . -1.8) cis'8^> dis'^>\< eis'^> \once \override Beam.positions = #'(-1.1 . -0.8) fis'^> gis'^> a'^>\! |
  \once \override Beam.positions = #'(-0.1 . -1.3) cis''8.( b'16 a' gis' fis'4) r8 |
  g'!4(-\tweak extra-offset #'(0.1 . 2.3) _\markup { \italic "un poco più agitato." }-\tweak extra-offset #'(-2.0 . 0.4) \mf fis'8 g' e' ais) |
  fis'4( eis'8 fis'4.) |
  e'4( dis'8 \once \override Beam.positions = #'(-2.2 . -4.2) e' cis' fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.12)) \euterpes-bars "22.9 41.76 60.46 80.71 95.22 112.93 126.15" \euterpes-places "10.68 15.32 18.34 | 24.3 28.65 31.96 35.35 38.44 | 43.74 47.65 51.18 54.2 57.66 | 61.79 67.53 70.62 74.89 78.13 | 83.22 88.08 91.91 | 96.69 101.11 104.13 107.3 110.46 | 115.62 119.23 122.47"
  d'4( cis'8 d'4.) |
  \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #0 "diminuendo" \hspace #2.47 } \once \override TextSpanner.dash-period = #6.00 \once \override TextSpanner.dash-fraction = #0.158 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #2.75 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(0.89 . 0.60) d'4\startTextSpan(-\tweak extra-offset #'(-0.5 . -0.4) \p cis'8 d' b g) |
  d'4\stopTextSpan( \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #0 "e" \hspace #5.92 } \once \override TextSpanner.dash-period = #6.00 \once \override TextSpanner.dash-fraction = #0.158 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-0.93 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(0.45 . -0.50) cis'8\startTextSpan d' b\stopTextSpan fis) |
  cis'4(-\tweak extra-offset #'(-0.7 . 0) _\markup { \fontsize #-1 \italic \bold "rall." } bis8 cis') eis'^> b'^> |
  ais'4.~ ais'4\fermata fis8 |
  fis'4(-\tweak extra-offset #'(-0.9 . 0) _\markup { \italic "a tempo." } eis'8 fis' d' b) |
  eis'4( g'8 fis'4.) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.82)) \euterpes-bars "28.43 55.34 72.32 86.01 106.71 125.56" \euterpes-places "10.75 13.84 16.86 19.74 22.76 25.92 | 30.27 34.98 38.51 41.39 44.33 46.32 48.53 50.89 53.24 | 57 61.12 64.29 67.16 70.11 | 74.97 78.65 81.6 | 87.71 91.61 95.37 98.31 101.18 104.13 | 108.55 112.23 114 115.91 118.2 122.3"
  d''8( cis'' b' fis' d' b) |
  cis'(^. \acciaccatura e'8 d'8. cis'16) \stemUp \once \override Beam.positions = #'(2.9 . 4.8) fis_. ais_. b_. cis'_. d'_. e'_. |
  \stemNeutral fis'4( eis'8 fis' d' b) |
  eis'4( g'8 fis'4.) |
  \once \override Beam.positions = #'(-1.2 . -0.3) fis'8^>-\tweak extra-offset #'(-0.4 . 0.1) _\markup { \fontsize #0.4 \italic "stentato." } gis'^> ais'^> b'^> cis''^> d''^>-\tweak extra-offset #'(3 . 0) _\markup { \fontsize #-1 \italic \bold "diminuendo." } |
  fis''8.( e''16 d'' cis'' b'4) r8\fermata |
  \time 2/4 \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.15)) \euterpes-bars "39.8 67.38 96.1 125.85" \euterpes-places "13.03 16.42 19.88 22.9 27.32 30.56 33.73 36.89 | 41.53 44.92 48.16 51.4 54.94 58.1 61.42 64.66 | 69.37 72.46 75.7 79.02 83.44 86.82 89.84 93.01 | 98.02 101.18 104.79 108.25 112.53 116.28 119.96 123.13"
  fis'16(-\tweak extra-offset #'(-4.1 . 0.3) ^\markup { \fontsize #2 \bold "Più mosso." }-\tweak extra-offset #'(-0.60 . 0.60) _\markup { \fontsize #0.4 \italic "con grazia." } d' b fis' \once \override Beam.positions = #'(-3.1 . -3.1) eis' d' b eis' |
  \once \override Beam.positions = #'(-3.3 . -3.0) fis' d' b) d''^> \once \override Beam.positions = #'(-0.0 . -1.1) cis''^> b'^> a'^> g'^> |
  \once \override Beam.positions = #'(-3.0 . -3.2) fis'( d' b fis' \once \override Beam.positions = #'(-3.2 . -3.0) eis' d' b eis' |
  \once \override Beam.positions = #'(-3.3 . -2.8) fis' d' b) b'^> ais'^> b'^> cis''^> d''^> |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.81)) \euterpes-bars "30.71 56.23 78.8 101.66 126.22" \euterpes-places "11.05 13.62 16.27 18.71 21.21 24.01 26.44 28.79 | 33.29 35.79 39.03 42.79 45.14 47.79 50.96 54.2 | 57.66 61.2 63.63 66.06 68.86 71.21 73.94 76.66 | 80.34 83.51 86.38 89.7 92.05 94.48 97.21 99.71 | 105.09 107.44 110.1 112.89 116.21 118.71 121.58 124.01"
  \once \override Beam.positions = #'(-1.2 . -2.2) e''( g' e' d'' \once \override Beam.positions = #'(-2.2 . -3.0) cis'' e' cis' b' |
  \once \override Beam.positions = #'(-3.0 . -3.8) ais' cis' ais) gisis'^> ais'^> b'^> ais'^> g'^> |
  fis'( ais fis fis' \once \override Beam.positions = #'(-4.1 . -4.3) e' ais fis e' |
  d' ais e) bis^> cis'-\tweak extra-offset #'(-0.1 . -0.2) _\markup { \italic "un  poco" }^> e'^> d'^> cis'-\tweak extra-offset #'(2.4 . 1.3) _\markup { \italic "rit." }^> |
  \acciaccatura b8 fis'16(-\tweak extra-offset #'(1.3 . 0.3) _\markup { \italic "a tempo." } d' b fis' eis' d' b eis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.70)) \euterpes-bars "31.59 54.35 77.32 99.71 126.37" \euterpes-places "11.12 13.92 16.5 18.93 21.5 24.3 26.81 29.24 | 33.07 35.72 38.59 40.8 44.26 46.98 49.49 52.14 | 55.97 58.25 60.9 63.63 67.38 69.89 72.24 75.04 | 79.17 81.89 84.84 87.12 89.7 92.2 95.07 97.8 | 102.73 105.38 108.7 111.57 114.37 117.24 120.18 124.01"
  \once \override Beam.positions = #'(-3.3 . -2.9) fis' d' b) d''^> \once \override Beam.positions = #'(0.0 . -1.1) cis''^> b'^> a'^> g'^> |
  fis'( d' b fis' eis' d' b eis' |
  fis' d' b) b'^> ais'^> b'^> cis''^> d''^> |
  \once \override Beam.positions = #'(-0.9 . -2.1) e''( g' e' d'' \once \override Beam.positions = #'(-2.0 . -2.9) cis'' e' cis' b' |
  \once \override Beam.positions = #'(-2.8 . -3.7) ais' cis' ais) gisis'^> \once \override Beam.positions = #'(-0.2 . -1.0) ais'^> b'^> ais'^> g'^> |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.75)) \euterpes-bars "33.73 59.61 83.99 102.95 126" \euterpes-places "10.83 14.8 17.45 20.4 23.05 25.63 28.57 31.59 | 35.35 39.03 41.61 45.36 48.75 51.62 54.86 57.51 | 60.98 64.07 66.43 70.11 72.98 75.63 78.43 81.15 | 85.5 89.55 92.27 95 97.8 100.74 | 104.2 107 109.58 112.53 115.25 118.2 120.92 123.57"
  \once \override Beam.positions = #'(-4.1 . -4.3) fis'( ais fis fis' \once \override Beam.positions = #'(-4.0 . -4.3) e' ais fis e' |
  \once \override Beam.positions = #'(4.2 . 3.1) d' ais e) bis^> cis'^> e'^> d'^> cis'^> |
  b( fis d ais b fis d ais |
  \once \override Beam.positions = #'(-3.0 . -3.1) b8.) b16^> cis'^> d'^> e'^> fis'^> |
  \once \override Beam.positions = #'(-2.8 . -3.2) g'( d' b fis' g' d' b fis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.65)) \euterpes-bars "31.89 54.79 77.43 101.15 125.93" \euterpes-places "10.97 13.84 15.98 18.78 21.5 24.23 27.03 29.75 | 33.29 35.94 38.59 41.76 44.7 47.06 50 52.58 | 56.04 58.55 61.56 64.95 67.68 70.03 72.83 75.56 | 78.94 81.52 84.91 88.44 91.02 93.97 96.4 98.9 | 102.51 105.31 108.84 112.3 114.81 117.39 120.18 123.87"
  g' d' b fis' g' b') a'^> g'^> |
  \once \override Beam.positions = #'(-2.8 . -3.3) fis'( d' b eis' \once \override Beam.positions = #'(-2.7 . -3.1) fis' d' b eis' |
  \once \override Beam.positions = #'(-2.6 . -3.2) fis' d' b eis' fis' b') a'^> g'^> |
  \once \override Beam.positions = #'(-3.1 . -3.7) fis'( cis' ais eis' \once \override Beam.positions = #'(-3.0 . -3.7) fis' cis' ais eis' |
  \once \override Beam.positions = #'(-3.1 . -3.8) fis' cis' ais eis' \once \override Beam.positions = #'(-1.1 . -2.1) fis' cis'') fis'^> e'^> |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.85)) \euterpes-bars "33.58 59.25 80.93 103.28 125.85" \euterpes-places "10.97 13.77 16.86 20.47 22.83 25.77 28.5 31.3 | 35.27 38.59 41.24 43.96 47.35 50 53.54 56.26 | 59.87 62.67 65.25 67.9 70.62 73.42 76 78.58 | 82.41 85.2 87.71 90.21 93.01 95.66 98.39 101.18 | 104.87 107.52 110.02 113.56 116.13 118.93 121.51 123.87"
  d'(-\tweak extra-offset #'(0.00 . -0.95) \< cis' b ais b ais b ais |
  \once \override Beam.positions = #'(-3.0 . -2.7) b bis cis' d' \once \override Beam.positions = #'(-2.3 . -1.8) dis' e' eis'\! fis') |
  \once \override Beam.positions = #'(-2.1 . -3.0) g'( d' b fis' g' d' b fis' |
  g' d' b fis' g' b') a'^> g'^> |
  fis'( d' b eis' \once \override Beam.positions = #'(-2.7 . -3.2) fis' d' b eis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.44)) \euterpes-bars "32.55 55.53 79.61 103.36 126" \euterpes-places "11.27 13.92 16.35 19.96 22.46 25.26 27.91 30.34 | 33.88 36.31 39.77 42.86 45.22 47.87 50.37 52.95 | 57 59.5 62.74 66.2 68.78 72.17 74.6 77.03 | 81.45 83.88 86.68 90.51 93.08 95.66 98.24 100.74 | 105.16 107.59 110.1 113.92 116.43 119.08 121.66 124.23"
  fis' d' b eis' fis' b') a'^> g'^> |
  \once \override Beam.positions = #'(-3.1 . -3.5) fis'( cis' ais eis' \once \override Beam.positions = #'(-3.2 . -3.7) fis' cis' ais eis' |
  \once \override Beam.positions = #'(-3.3 . -4.1) fis' cis' ais eis' fis') e'^> d'^> cis'^> |
  b( fis d ais \once \override Beam.positions = #'(2.9 . 2.5) b fis d ais |
  b_> g e ais \once \override Beam.positions = #'(3.1 . 2.8) b g e ais |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.00)) \euterpes-bars "37.89 66.61 96.84 125.97" \euterpes-places "11.49 14.58 17.82 22.09 24.96 28.57 31.74 34.98 | 39.77 42.93 46.25 50.44 53.76 56.78 59.94 63.48 | 68.41 71.65 75.12 79.68 82.85 86.53 89.62 94.04 | 98.39 101.77 105.38 109.73 113.11 116.58 119.67 122.91"
  b fis d ais b fis d ais |
  b_> g e ais \once \override Beam.positions = #'(3.0 . 2.8) b g e ais |
  b fis d ais b fis d ais! |
  \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #0 "stringendo." \hspace #1.78 } \once \override TextSpanner.dash-period = #5.78 \once \override TextSpanner.dash-fraction = #0.164 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-1.96 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(0.01 . 0.29) b\startTextSpan fis d ais \once \override Beam.positions = #'(2.9 . 2.6) b fis d cis'\stopTextSpan |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.93)) \euterpes-bars "36.16 61.93 82.92 102.22 113.59 125.01" \euterpes-places "11.27 14.14 17.31 20.77 23.79 26.44 29.6 33.73 | 37.93 40.65 43.67 46.76 49.49 52.73 55.45 59.5 | 63.55 66.9 70.4 73.27 77.4 80.27 | 84.54 87.27 90.14 94.19 96.69 99.14 | 103.94 107.44 110.74 | 115.1 118.5 121.9"
  \once \override Beam.positions = #'(-4.5 . -4.3) \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "" \hspace #0.50 } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.dash-period = #7.54 \once \override TextSpanner.dash-fraction = #0.126 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #1.37 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.82 . 1.20) d'\startTextSpan b fis eis' \once \override Beam.positions = #'(-3.2 . -2.9) fis' d' b ais' |
  \once \override Beam.positions = #'(-2.2 . -2.1) b' fis' d' cis'' d'' b' fis' eis'' |
  fis''8) r cis''16( d'') ais'( b') |
  fis'( g') r8 \once \override Beam.positions = #'(-3.9 . -3.2) ais16( fis') r8 |
  r4\stopTextSpan b'8-\tweak extra-offset #'(-0.0 . 0.5) \p r |
  b r r4 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
