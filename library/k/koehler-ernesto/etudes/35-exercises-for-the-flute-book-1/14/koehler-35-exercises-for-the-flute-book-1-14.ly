\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 14 (Carl Fischer, 1905), printed page 15.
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
  left-margin = 9.29\mm
  right-margin = 9.29\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.15\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 15
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.2 \bold \fromproperty #'page:page-number-string \hspace #0.4 } } % printed page number
  oddFooterMarkup = \markup \raise #5.36 \with-dimensions #'(0 . 0) #'(-5.36 . 0) \fill-line { \line { \hspace #0.36 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "14." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.29)) \euterpes-bars "39.94 66.35 93.52 119.85" \euterpes-places "12.98 14.59 16.34 18.09 20.28 21.74 23.2 24.95 26.48 28.23 30.49 32.1 33.63 35.45 36.84 38.59 | 41.21 42.82 44.13 45.96 48.29 49.6 50.99 52.59 54.13 55.73 57.85 59.23 60.69 62.15 63.54 65.14 | 67.33 68.79 70.39 72.07 74.04 75.57 77.1 78.71 80.31 81.92 83.38 85.13 87.54 89.21 90.45 92.2 | 94.83 96.44 97.89 99.35 101.03 102.64 103.88 105.34 106.94 108.54 110.3 111.32 114.02 115.69 117.15 118.68"
  \time 4/4 \clef treble \key a \major \once \override Score.MetronomeMark.extra-offset = #'(0.7 . 0.5) \once \override Score.MetronomeMark.font-size = #2 \tempo "Allegro." \once \override Beam.positions = #'(3.9 . 4.3) e16_>(-\tweak extra-offset #'(-2.0 . 1.9) \f cis' a cis' \once \override Beam.positions = #'(-3.5 . -4.4) cis'' cis' a cis' \once \override Beam.positions = #'(4.0 . 4.1) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.8 . 4.0) e_> cis' fis_> cis') |
  \once \override Beam.positions = #'(4.0 . 4.1) e_>( cis' a cis' \once \override Beam.positions = #'(-3.7 . -4.3) cis'' cis' a cis' e_> cis' dis_> cis' e_> cis' fis_> cis') |
  \once \override Beam.positions = #'(3.7 . 4.1) e_>( cis' a cis' \once \override Beam.positions = #'(-3.6 . -4.6) cis'' cis' a cis') \once \override Beam.positions = #'(3.8 . 4.2) e_>( cis' a cis' e'' cis' a cis') |
  fis''( e'' cis'' a') \once \override Beam.positions = #'(-1.9 . -3.1) b'( a' e' cis') \once \override Beam.positions = #'(4.6 . 3.7) d'( cis' a e \once \override Beam.positions = #'(2.7 . 4.1) dis e a cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.49)) \euterpes-bars "37.6 65.18 94.03 126.05" \euterpes-places "11.23 12.91 14.37 16.05 17.87 19.26 20.86 22.54 23.85 25.82 27.65 29.25 30.86 32.68 34.07 35.82 | 38.66 40.05 41.87 43.48 45.74 46.98 48.51 50.26 51.57 53.25 55.44 57.12 58.87 60.47 61.93 63.54 | 66.24 67.69 69.3 70.9 73.17 74.7 76.38 78.27 80.02 81.55 83.45 85.27 87.61 89.21 90.82 92.5 | 95.41 97.16 98.77 100.59 102.34 104.02 105.85 107.67 109.27 111.17 112.92 115.62 117.52 120.51 122.33 124.3"
  \once \override Beam.positions = #'(-4.3 . -5.0) d'( b gis b \once \override Beam.positions = #'(-3.8 . -4.7) d'' b gis b e_> b dis_> b e_> b fis_> b) |
  e_>( b gis b \once \override Beam.positions = #'(-3.5 . -4.6) d'' b gis b \once \override Beam.positions = #'(2.1 . 3.0) e_> b dis_> b e_> b fis_> b) |
  e_>( b gis b \once \override Beam.positions = #'(-3.8 . -4.6) d'' b gis b) e_>( b gis b \once \override Beam.positions = #'(-3.7 . -4.5) fis'' b gis b) |
  gis''( fis'' e'' d'' \once \override Beam.positions = #'(-1.0 . -2.4) b' gis' e' d' \once \override Beam.positions = #'(3.1 . 1.9) b gis e dis \once \override Beam.positions = #'(1.2 . 2.2) e eis fis gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.36)) \euterpes-bars "38.44 67.66 95.82 125.72" \euterpes-places "11.09 12.98 14.22 15.98 17.94 19.18 20.79 22.61 24.15 26.19 28.38 30.05 31.37 33.04 34.87 36.77 | 39.61 41.36 43.11 44.79 47.56 48.95 50.41 52.16 53.69 55.44 57.63 59.38 61.2 62.44 64.05 65.94 | 69.15 70.69 72.22 74.11 76.23 78.05 79.51 81.04 82.5 84.25 86.66 88.34 89.94 91.33 93.08 94.76 | 96.87 98.48 100.01 101.91 103.95 105.34 106.94 108.62 110.3 112.26 114.6 116.35 118.32 120.07 122.04 123.94"
  \once \override Beam.positions = #'(3.1 . 4.1) a( e a cis' \once \override Beam.positions = #'(-3.4 . -4.4) cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.8 . 4.1) e_> cis' a_> cis') |
  \once \override Beam.positions = #'(3.9 . 4.0) e_>( cis' a cis' \once \override Beam.positions = #'(-3.8 . -4.5) cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.7 . 4.1) e_> cis' a_> cis') |
  \once \override Beam.positions = #'(3.6 . 3.8) fis_>( cis' a cis' \once \override Beam.positions = #'(-3.4 . -4.3) cis'' cis' a cis' fis_> cis' eis_> cis' \once \override Beam.positions = #'(3.9 . 3.8) fis_> cis' a_> cis') |
  \once \override Beam.positions = #'(3.8 . 3.9) fis_>( cis' a cis' \once \override Beam.positions = #'(-3.3 . -4.2) cis'' cis' a cis' fis_> cis' eis_> cis' \once \override Beam.positions = #'(3.8 . 3.9) fis_> cis' a_> cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.62)) \euterpes-bars "38.26 62.3 95.23 125.91" \euterpes-places "11.09 12.98 14.81 16.34 18.09 20.72 22.18 23.63 25.09 27.5 28.96 30.64 32.53 33.99 35.74 37.57 | 39.54 41.29 42.97 44.42 46.03 48.51 50.11 51.65 52.81 55.22 56.75 58.07 59.89 61.07 | 64.92 68.13 69.59 71.05 72.95 75.06 76.45 79.04 80.32 82.87 84.4 85.71 88.27 90.67 92.35 94.1 | 97.46 100.08 101.83 103.58 105.34 107.96 109.57 112.16 113.4 115.99 117.37 118.76 121.6 123.74"
  d( cis\< d fis \once \override Beam.positions = #'(-4.2 . -3.3) b ais b d' \once \override Beam.positions = #'(-2.2 . -1.9) fis' eis' fis' b' d'' cis'' d'' fis'')\! |
  d( cis d fis \once \override Beam.positions = #'(-4.3 . -3.8) b ais b\< d' \once \override Beam.positions = #'(-2.2 . -1.9) fis' eis' fis' b'\! d''8) r |
  \once \override Beam.positions = #'(1.1 . 2.1) dis16( cisis dis fis \once \override Beam.positions = #'(-4.6 . -3.6) b ais b dis' \once \override Beam.positions = #'(-2.1 . -1.9) fis' eis' fis' b' dis'' cisis'' dis'' fis'') |
  dis( cisis\< dis fis \once \override Beam.positions = #'(-4.4 . -3.5) b ais b dis' \once \override Beam.positions = #'(-2.2 . -1.1) fis' eis' fis' b' dis''8)\! r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.11)) \euterpes-bars "39.87 67.95 98.08 125.47" \euterpes-places "11.38 14.08 15.54 17.22 18.89 20.64 22.32 23.85 25.6 27.36 29.03 30.49 32.46 34.14 36.69 38.44 | 41 43.7 45.23 46.83 48.36 50.19 51.72 53.32 54.86 56.31 57.99 59.52 60.69 62.3 64.7 66.38 | 69.01 71.71 73.24 74.7 76.3 79 80.68 82.36 84.33 87.03 88.48 89.94 91.48 94.03 95.63 97.24 | 99.06 101.61 103.22 104.75 106.36 107.96 109.71 111.1 112.85 114.38 116.28 117.95 119.49 122.26 123.94"
  e''16( dis'' e'' gis'') \once \override Beam.positions = #'(-0.8 . -0.9) b'( e'') gis'( b') \once \override Beam.positions = #'(-1.2 . -0.2) a'( gis' a' cis'') fis'( a') dis'( fis') |
  \once \override Beam.positions = #'(-2.3 . -1.9) e'( dis' e' gis') \once \override Beam.positions = #'(-4.1 . -4.3) b( e') gis( b) \once \override Beam.positions = #'(3.1 . 4.1) a( gis a cis') \once \override Beam.positions = #'(2.9 . 2.8) fis( a) dis( fis) |
  \once \override Beam.positions = #'(2.0 . 2.3) e( dis e gis b ais b gis) e'( dis'\< e' gis' b' ais' b'\! gis' |
  e''8)\noBeam dis'16(-\tweak extra-offset #'(-0.8 . 0.4) _\markup \italic "allargando." e' dis' e' dis' e' \once \override Beam.positions = #'(-1.9 . -1.9) dis' e' dis' e' dis' e' eis' fis') | \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.35)) \euterpes-bars "37.02 61.97 92.79 126.16" \euterpes-places "12.33 14.3 15.83 17.07 18.46 19.55 20.64 21.67 23.2 24.87 26.7 28.23 29.62 31 31.95 32.97 34.21 35.45 | 38.01 39.54 41.14 42.6 44.21 45.59 47.27 48.87 50.48 51.65 53.25 54.93 56.46 57.7 59.38 60.91 | 63.24 65.8 67.48 68.93 70.54 71.71 72.87 73.97 75.86 77.76 80.31 82.07 83.38 84.98 86.22 87.17 88.85 90.67 | 94.17 97.75 99.79 102.13 103.88 106.65 108.76 110.44 112.26 115.18 117.23 119.12 121.16 122.92 124.74"
  \key c \major \once \override Beam.positions = #'(-1.8 . -1.8) g'!8-\tweak extra-offset #'(-1.1 . -0.4) \p-\tweak extra-offset #'(0.3 . 2.1) _\markup \italic "dolce." e'16^. g'^. \once \override Beam.positions = #'(-2.7 . -4.8) e'32( g' e' c' g16 e) \once \override Beam.positions = #'(-1.2 . -2.0) a'8 e'16^. g'^. \once \override Beam.positions = #'(-3.7 . -5.8) e'32( g' e' c' g16 e) |
  \once \override Beam.positions = #'(-2.2 . -1.1) g'^. e'( g') e''^> \once \override Beam.positions = #'(-1.9 . -1.9) d''^> e'( g') d''^> \once \override Beam.positions = #'(-1.8 . -1.9) c''^> e'( g') c''^> \once \override Beam.positions = #'(-2.6 . -2.7) b'^> c'( f') b'^> |
  \once \override Beam.positions = #'(-0.8 . -1.2) b'8^. gis'16^. a'^. \once \override Beam.positions = #'(-3.1 . -5.4) f'32( gis' f' d' a16 f) \once \override Beam.positions = #'(-1.2 . -2.3) a'8^. e'16^. f'^. \stemDown \once \override Beam.positions = #'(-4.6 . -6.7) d'32( f' d' a f16 d) |
  \stemNeutral g8_. fis16( g b d' f'! g' b' d'' f''! e'' d'' c'' b' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.63)) \euterpes-bars "34.98 63.54 94.61 125.72" \euterpes-places "6.64 8.9 10.58 12.33 13.79 15.1 16.41 17.87 19.48 21.59 23.63 25.46 26.7 28.16 29.32 30.56 31.95 33.63 | 36.11 37.49 39.1 40.78 42.67 43.99 45.81 48.44 50.11 51.64 53.47 56.1 57.55 58.94 60.47 62.52 | 65.72 67.69 69.37 70.98 72.36 73.38 74.48 75.65 77.18 79.58 82.58 84.18 85.49 86.88 87.9 88.41 90.75 93.23 | 95.71 97.6 100.37 103.22 104.68 106.21 108.76 110.51 112.19 113.87 116.42 118.17 119.92 121.75 124.16"
  \once \override Beam.positions = #'(-1.9 . -1.9) g'8 e'16^. g'^. \once \override Beam.positions = #'(-4.0 . -5.7) e'32( g' e' c' g16 e) \once \override Beam.positions = #'(-1.9 . -2.0) a'8 e'16^. g'^. \once \override Beam.positions = #'(-4.0 . -5.5) e'32( g' e' c' g16 e) |
  \once \override Beam.positions = #'(-2.2 . -1.2) g'^. e'( g') e''^> \once \override Beam.positions = #'(-1.9 . -1.9) e''^> e'( g') cis''^> \once \override Beam.positions = #'(-3.8 . -3.7) cis''^> a( cis') bes'^> \once \override Beam.positions = #'(-3.5 . -3.6) a'^> a( cis') g'^> |
  \once \override Beam.positions = #'(-2.1 . -2.1) f'!8^. d'16^. f'^. \stemDown \once \override Beam.positions = #'(-4.8 . -6.4) d'32( f' d' a f16 d) \stemNeutral fis'8^. dis'16^. fis' \stemDown \once \override Beam.positions = #'(-4.4 . -6.1) dis'32( fis' dis' a fis16 dis) |
  \stemNeutral \once \override Beam.positions = #'(3.2 . 4.2) e8[( a16 cis'] \once \override Beam.positions = #'(-2.1 . -1.0) \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "rall." \hspace #3.34 } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.dash-period = #7.26 \once \override TextSpanner.dash-fraction = #0.131 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-0.98 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(0.31 . 1.90) fis'\startTextSpan[ e' a' fis''] \once \override Beam.positions = #'(-0.1 . -1.3) e''[ d'' b' gis'] \once \override Beam.positions = #'(-3.3 . -4.9) e' d' b gis\stopTextSpan) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.18)) \euterpes-bars "36.25 63.54 94.47 126.02" \euterpes-places "11.09 12.77 14.15 15.83 17.8 18.89 20.43 22.18 23.42 24.95 27.36 28.67 30.05 31.51 32.97 34.72 | 37.35 38.95 40.56 42.45 44.5 45.96 47.42 49.09 50.41 52.3 54.35 55.95 57.48 58.8 60.4 62.15 | 64.56 66.24 67.77 69.45 71.56 73.46 75.28 77.18 78.78 80.75 82.5 84.47 86.73 88.56 90.31 92.72 | 95.78 97.6 99.57 101.32 103.58 105.48 107.01 108.76 110.73 112.7 114.38 115.99 118.83 120.65 122.55 124.45"
  \key a \major a(\f-\tweak extra-offset #'(1.5 . 1.9) _\markup \italic "a tempo." e a cis' cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' fis_> cis') |
  \once \override Beam.positions = #'(3.8 . 4.0) e_>( cis' a cis' \once \override Beam.positions = #'(-3.6 . -4.5) cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' dis_> cis' \once \override Beam.positions = #'(4.0 . 4.0) e_> cis' fis_> cis') |
  \once \override Beam.positions = #'(3.8 . 4.0) e_>( cis' a cis' \once \override Beam.positions = #'(-3.6 . -4.6) cis'' cis' a cis') \once \override Beam.positions = #'(4.1 . 4.2) e_>( cis' a cis' e'' cis' a cis') |
  \once \override Beam.positions = #'(0.1 . -0.3) fis''( e'' cis'' a') \once \override Beam.positions = #'(-1.7 . -3.3) b'( a' e' cis') \once \override Beam.positions = #'(4.4 . 2.9) d'( cis' a e \once \override Beam.positions = #'(2.4 . 4.3) dis e a cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.39)) \euterpes-bars "36.36 63.9 94.54 126.12" \euterpes-places "11.31 12.69 14.08 15.76 17.87 19.11 20.57 22.32 23.63 25.09 27.28 28.81 30.05 31.66 33.19 34.87 | 37.42 39.17 40.78 42.53 44.64 46.03 47.56 49.24 50.55 52.38 54.42 55.95 57.48 59.09 60.55 62.37 | 64.85 66.45 67.77 69.59 71.85 73.75 75.35 77.25 78.78 80.75 82.65 84.62 87.03 88.78 90.67 92.72 | 95.85 97.97 99.72 101.54 103.88 105.7 107.23 108.91 110.81 112.85 114.16 117.01 118.68 121.46 122.99 124.74"
  \once \override Beam.positions = #'(-3.9 . -4.8) d'( b gis b \once \override Beam.positions = #'(-3.8 . -4.6) d'' b gis b e_> b dis_> b e_> b fis_> b) |
  e_>( b gis b \once \override Beam.positions = #'(-3.7 . -4.7) d'' b gis b e_> b dis_> b e_> b fis_> b) |
  e_>( b gis b \once \override Beam.positions = #'(-3.6 . -4.8) d'' b gis b) e( b gis b \once \override Beam.positions = #'(-3.6 . -4.6) fis'' b gis b) |
  gis''( fis'' e'' d'' \once \override Beam.positions = #'(-1.3 . -2.4) b' gis' e' d' \once \override Beam.positions = #'(3.1 . 1.8) b gis e dis \once \override Beam.positions = #'(2.0 . 2.3) e eis fis gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.32)) \euterpes-bars "36.29 63.54 94.54 126.05" \euterpes-places "11.23 12.77 14.15 15.68 17.87 19.11 20.43 22.18 23.49 25.17 27.14 28.67 29.91 31.44 33.04 34.87 | 37.35 38.95 40.56 42.38 44.5 46.03 47.71 49.09 50.41 52.23 54.2 55.8 57.63 58.94 60.55 62.15 | 64.63 66.31 68.06 69.74 71.71 73.68 75.35 77.1 78.78 80.75 82.65 84.55 86.73 88.63 90.53 92.72 | 95.71 97.97 99.72 101.61 103.73 105.34 107.01 108.84 110.95 112.63 115.33 116.79 118.54 120.43 122.33 124.3"
  \once \override Beam.positions = #'(2.7 . 3.7) a( e a cis' \once \override Beam.positions = #'(-3.6 . -4.2) cis'' cis' a cis' \once \override Beam.positions = #'(3.6 . 3.8) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.8 . 4.0) e_> cis' a cis') |
  \once \override Beam.positions = #'(3.6 . 4.0) e_>( cis' a cis' \once \override Beam.positions = #'(-3.5 . -4.3) cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 3.9) e_> cis' dis_> cis' \once \override Beam.positions = #'(3.6 . 3.9) e_> cis' a cis') |
  \once \override Beam.positions = #'(3.8 . 4.0) fis_>( cis' a cis' \once \override Beam.positions = #'(-3.1 . -4.1) cis'' cis' a cis' \once \override Beam.positions = #'(3.8 . 4.0) fis_> cis' eis_> cis' \once \override Beam.positions = #'(3.8 . 4.1) fis_> cis' a_> cis') |
  \once \override Beam.positions = #'(3.7 . 4.0) fis_>( cis' a cis' \once \override Beam.positions = #'(-3.5 . -4.0) cis'' cis' a cis' \once \override Beam.positions = #'(3.9 . 4.0) fis_> cis' eis_> cis' \once \override Beam.positions = #'(3.8 . 4.0) fis_> cis' a_> cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.49)) \euterpes-bars "38.99 65.07 95.82 125.98" \euterpes-places "11.6 13.2 14.74 16.19 17.87 20.28 21.96 23.56 25.02 27.57 29.11 30.71 32.46 34.07 35.74 37.49 | 40.12 41.73 43.4 45.01 46.9 49.53 50.92 52.38 53.91 56.39 57.99 59.6 61.57 63.27 | 67.26 69.88 71.56 72.95 74.55 75.94 77.47 79.95 81.85 84.18 85.64 87.17 89.8 91.26 92.86 94.54 | 97.97 100.37 101.98 103.58 105.34 106.87 108.33 110.88 112.7 115.33 116.86 118.61 121.16 123.51"
  d( cis d fis b ais b\< d' \once \override Beam.positions = #'(-2.2 . -1.9) fis' eis' fis' b' d''\! cis'' d'' fis'') |
  d( cis d fis \once \override Beam.positions = #'(-4.3 . -3.9) b ais\< b d' \once \override Beam.positions = #'(-2.3 . -1.9) fis' eis' fis' b'\! d''8) r |
  \once \override Beam.positions = #'(1.1 . 2.1) dis16( cisis\< dis fis a gis a c'! fis' eis' fis' a' \once \override Beam.positions = #'(-0.3 . 0.1) c''! b' c'' fis'')\! |
  dis\<( cisis dis fis a gis a c'! fis' eis' fis' a'\! dis''8) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.83)) \euterpes-bars "43.62 76.52 110.44 124.7" \euterpes-places "10.94 13.79 15.98 18.16 20.06 21.81 23.85 25.75 28.6 30.49 32.53 34.43 36.25 38.01 39.83 41.58 | 45.08 46.9 48.87 50.92 53.25 54.93 57.26 59.31 61.42 63.32 65.07 66.97 68.93 70.9 72.73 74.77 | 77.76 79.73 81.55 83.52 85.35 88.34 90.09 92.06 94.03 96.14 97.89 99.65 101.47 104.46 106.5 108.69 | 111.97 115.18 117.62 121.59"
  \once \override Beam.positions = #'(-0.3 . 0.1) e''16(-\tweak extra-offset #'(-0.5 . 0.8) \f dis'' e'' a'') cis''( e'') a'( cis'') \once \override Beam.positions = #'(-0.3 . 0.1) d''!( cis'' d'' fis'') \once \override Beam.positions = #'(-0.2 . -1.1) b'( d'') gis'( b') |
  \once \override Beam.positions = #'(-1.3 . -0.2) a'( gis' a' cis'') \once \override Beam.positions = #'(-2.1 . -3.0) e'( a') cis'( e') \once \override Beam.positions = #'(-3.5 . -2.3) d'( cis' d' fis') \once \override Beam.positions = #'(-4.2 . -4.2) b( d') gis( b) |
  \once \override Beam.positions = #'(2.9 . 3.8) a(-\tweak extra-offset #'(0.00 . -1.18) \< gis a cis' \once \override Beam.positions = #'(-2.1 . -3.0) e' dis' e' cis') \once \override Beam.positions = #'(-1.3 . -0.3) a'( gis' a' cis'' e'' dis'' e'' cis'') |
  a''8^>\! r r4 r2 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
