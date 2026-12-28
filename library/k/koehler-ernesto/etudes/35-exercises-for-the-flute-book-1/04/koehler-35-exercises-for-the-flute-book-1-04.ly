\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 4 (Carl Fischer, 1905), printed page 5.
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
  left-margin = 9.44\mm
  right-margin = 9.44\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.34\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 5
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.6 \bold \fromproperty #'page:page-number-string \hspace #0.9 } } % printed page number
  oddFooterMarkup = \markup \raise #5.06 \with-dimensions #'(0 . 0) #'(-5.06 . 0) \fill-line { \line { \hspace #1.24 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "4." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.45)) \euterpes-bars "31.03 51.41 74.23 95.41 119.03" \euterpes-places "9.01 13.52 16.71 20.49 24.13 27.69 | 32.99 37.35 40.69 44.11 47.6 | 53.12 57.26 60.6 63.87 67.29 71.36 | 76.08 80.52 83.93 87.2 91.63 | 97.37 101.59 105.44 109.22 112.49 116.05"
  \time 6/8 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.9 . 0.6) \tempo "Allegretto vivo." \autoBreaksOff \once \override Beam.positions = #'(-2.2 . -2.2) e'8(-\tweak extra-offset #'(0.0 . -0.8) \p dis' e' c'' b' a') |
  b'( ais' b' e''4) r8 |
  \once \override Beam.positions = #'(-2.2 . -2.2) e'(^> dis' e' \once \override Beam.positions = #'(-1.2 . -2.4) f' e' d' |
  b gis e) f4( e8) |
  \once \override Beam.positions = #'(-2.3 . -2.2) e'(^> dis' e' c'' b' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.74)) \euterpes-bars "24.2 46.22 65.07 85.82 103.51 125.61" \euterpes-places "6.39 10.75 13.66 17.37 21.12 | 26.01 29.5 32.63 36.84 40.62 43.89 | 47.89 51.59 55.66 58.79 62.59 | 67.07 70.63 73.54 76.52 79.93 82.77 | 87.35 91.27 94.47 97.23 101.2 | 105.88 109.95 113 115.98 119.39 122.66"
  b'( ais' b' gis''4^.) r8 |
  b(_> ais b \once \override Beam.positions = #'(-1.2 . -1.2) gis' fis' gis') |
  \once \override Beam.positions = #'(-2.7 . -3.1) a'( cis' dis' e'4) r8 |
  e'(^>-\tweak extra-offset #'(-0.4 . -1.4) \p dis' e' c'' b' a') |
  b'( ais' b' e''4^.) r8 |
  \once \override Beam.positions = #'(-2.3 . -2.2) e'(^> dis' e' \once \override Beam.positions = #'(-1.2 . -2.3) f' e' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.68)) \euterpes-bars "24.42 44.62 63.95 85.6 103.99 125.86" \euterpes-places "6.69 10.75 14.1 17.44 21.15 | 26.01 30.16 33.21 36.62 38.88 42.15 | 46.43 50.65 53.56 57.19 61.23 | 65.76 69.54 72.67 76.45 80.59 83.13 | 87.27 91.42 95.63 98.54 101.86 | 105.8 110.02 112.85 116.56 119.83 122.88"
  b gis e) f4_( e8) |
  \once \override Beam.positions = #'(-2.2 . -2.2) e'(^> dis' e' c'' b' a') |
  b'( ais' b' gis''4)^. r8 |
  b(_> ais b \once \override Beam.positions = #'(-1.1 . -1.1) gis' fis' gis') |
  \once \override Beam.positions = #'(-2.4 . -3.1) a'( cis' dis' e'4) r8 |
  e(^>-\tweak extra-offset #'(-0.3 . -0.1) \f dis e \once \override Beam.positions = #'(-4.2 . -2.7) gis b f') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.66)) \euterpes-bars "22.82 44 62.02 83.42 103.84 125.57" \euterpes-places "6.47 10.29 13.81 17.66 20.78 | 24.42 28.49 31.83 35.17 38.44 41.2 | 45.49 49.23 52.54 56.46 59.51 | 64.46 67.44 70.34 74.41 78.19 80.88 | 84.95 88.8 92.51 95.27 98.46 101.37 | 106.38 110.45 113.29 116.34 119.76 123.1"
  e'4 r8 e''(-\tweak extra-offset #'(0.2 . 0.6) \p dis'' e'') |
  e(\f dis e \once \override Beam.positions = #'(-3.6 . -2.4) a c' f') |
  e'4 r8 e''(\p dis'' e'') |
  dis''(^> c'' a' \once \override Beam.positions = #'(-1.9 . -3.0) fis'^> dis' c') |
  \once \override Beam.positions = #'(2.9 . 1.8) a(^> fis dis \once \override Beam.positions = #'(2.8 . 4.0) fis^> a c') |
  \once \override Beam.positions = #'(-2.3 . -0.9) dis'(^> fis' a' c''^> b' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.84)) \euterpes-bars "23.04 43.31 63.22 83.6 102.79 125.86" \euterpes-places "7.99 10.75 13.59 16.86 20.38 | 24.42 28.56 31.39 34.95 38.15 41.35 | 44.91 48.54 51.81 55.15 58.06 61.11 | 64.75 67.87 71.21 74.63 77.46 80.59 | 84.22 87.93 90.98 93.74 96.57 99.19 | 105.51 109.51 112.42 115.69 119.32 123.32"
  \once \override Beam.positions = #'(-1.0 . -0.1) gis'^> a' b') e'4 r8 |
  \once \override Beam.positions = #'(1.3 . 1.4) e(\f dis e \once \override Beam.positions = #'(-4.1 . -2.8) gis b f') |
  \once \override Beam.positions = #'(-2.2 . -2.1) e'(\> dis' e'\! \once \override Beam.positions = #'(-1.0 . 0.1) gis' b' e'') |
  e(-\tweak extra-offset #'(-0.59 . 0) \f dis e \once \override Beam.positions = #'(-3.4 . -2.3) a c' f') |
  \once \override Beam.positions = #'(-2.1 . -2.1) e'\>( dis' e'\! a' c'' e'') |
  fis''(\> dis'' c'' \once \override Beam.positions = #'(-0.9 . -2.3) a'\! fis' dis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.84)) \euterpes-bars "26.12 47.02 68.23 86.84 106.31 125.97" \euterpes-places "7.85 10.9 13.59 16.64 19.69 23.47 | 27.61 30.74 34.44 38.15 41.2 44.25 | 48.54 52.03 55.81 59.01 63 66.05 | 69.91 73.76 76.95 80.3 83.8 | 89.6 92.94 96.65 99.7 103.07 | 108.27 111.69 115.83 118.67 122.87"
  \once \override Beam.positions = #'(-1.2 . -0.0) fis'^(\> a' c''\! a' fis' dis') |
  \once \override Beam.positions = #'(3.7 . 2.1) c'( a fis \once \override Beam.positions = #'(1.9 . 2.9) dis fis a) |
  \once \override Beam.positions = #'(-3.1 . -1.9) c'( dis' fis' a' gis' fis') |
  e'(\< fis' g' gis'4)\! r8 |
  \once \override Beam.positions = #'(-1.1 . -0.2) gis'(\< a' ais'\! b'4) r8 |
  \once \override Beam.positions = #'(-3.3 . -2.7) b(-\tweak extra-offset #'(0.3 . 0.4) \p c' cis' d'4) r8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.35)) \euterpes-bars "22.82 43.89 64.38 85.09 103.44 125.53" \euterpes-places "6.61 11.12 14.24 18.38 | 24.56 27.61 31.61 34.66 37.86 41.13 | 45.42 48.83 52.68 55.81 58.86 61.84 | 66.13 70.05 73.54 76.45 79.21 82.48 | 86.84 90.18 93.23 96.57 99.91 | 105.15 109.22 112.78 115.83 118.81 122.59"
  d'(\( dis' e') f'!4.~ |
  \once \override Beam.positions = #'(-1.1 . -2.2) f'8\)-\tweak extra-offset #'(-0.5 . 0.1) _\markup { \fontsize #-0.4 \italic "allarg." } e'( dis' \once \override Beam.positions = #'(-1.4 . -2.2) f' e' dis' |
  \once \override Beam.positions = #'(-1.1 . -2.2) f'_\markup { \fontsize #-2 \italic \bold "dim." } e' dis' \once \override Beam.positions = #'(-1.1 . -2.2) f' e' dis')-\tweak extra-offset #'(2.6 . 0.7) ^\markup { \italic "a tempo." } |
  \once \override Beam.positions = #'(-2.2 . -2.2) e'(^>-\tweak extra-offset #'(0.3 . -0.4) \p dis' e' c'' b' a') |
  \once \override Beam.positions = #'(-0.1 . -0.3) b'(\( ais' b') e''4\)^. r8 |
  \once \override Beam.positions = #'(-2.2 . -2.2) e'(^> dis' e' \once \override Beam.positions = #'(-1.2 . -2.2) f' e' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.43)) \euterpes-bars "26.05 48.29 67.07 89.96 125.71" \euterpes-places "7.05 11.63 14.82 18.02 21.95 | 28.12 31.9 35.24 38.51 41.93 45.34 | 49.85 53.41 56.75 59.73 63.44 | 68.74 71.58 75.94 80.37 83.49 87.27 | 96.28 99.99 102.75 105.15 107.91 110.38 112.78 115.4 118.16 120.77 123.46"
  b( gis e) f4(^> e8) |
  \once \override Beam.positions = #'(-2.1 . -2.2) e'(^> dis' e' c'' b' a') |
  b'( ais' b') f''4 r8 |
  \once \override Beam.positions = #'(-1.9 . -2.2) e'' \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-1 "rall." \hspace #2.63 } \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.dash-period = #6.76 \once \override TextSpanner.dash-fraction = #0.141 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #4.17 \once \override TextSpanner.direction = #UP \once \override TextSpanner.extra-offset = #'(1.61 . -2.44) e'\startTextSpan^> fis'^> \once \override Beam.positions = #'(-1.1 . -0.0) gis'( c''8.)\fermata b'16 |
  \key a \major \bar "||" \once \override Beam.positions = #'(-5.3 . -3.8) a'8\stopTextSpan-\tweak extra-offset #'(-1.7 . 1.7) ^\markup { \fontsize #2 \bold "Più moderato." }-\tweak extra-offset #'(-0.60 . -2.80) ^\markup { \italic "a tempo." } e16( a cis' fis') e'(^> cis') fis'(^> cis') e'(^> cis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.17)) \euterpes-bars "39.86 68.67 98.68 125.57" \euterpes-places "11.26 15.41 17.66 20.27 22.6 25 27.25 29.87 32.48 34.81 37.21 | 41.49 44.76 47.38 49.92 52.25 54.72 57.04 59.44 61.77 63.87 66.56 | 70.27 73.54 75.86 78.26 80.81 83.35 86.98 89.09 91.71 94.18 96.43 | 100.43 103.48 105.73 107.98 110.24 112.63 114.81 116.99 119.25 121.64 123.97"
  \once \override Beam.positions = #'(-5.4 . -4.1) a'8 e16\<( a cis' fis') \once \override Beam.positions = #'(-4.1 . -2.9) e'( cis' a\! cis' e' a') |
  \once \override Beam.positions = #'(-5.3 . -4.0) cis''8 e16( a cis' fis') e'(^> cis') fis'(^> cis') e'(^> cis') |
  \once \override Beam.positions = #'(-5.5 . -4.2) a'8 e16( a cis' fis') \once \override Beam.positions = #'(-2.4 . -1.0) e'(\< dis' e' a' cis'' e'')\! |
  \once \override Beam.positions = #'(-5.2 . -4.2) d''8 e16( gis b e') d'(^> b) e'(^> b) d'(^> b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.10)) \euterpes-bars "39.89 68.67 96.87 125.28" \euterpes-places "11.99 15.33 17.66 20.06 22.6 25 27.03 29.87 32.41 34.73 37.35 | 41.42 44.91 47.45 49.85 52.03 54.65 57.12 59.3 61.55 63.95 66.35 | 70.34 73.54 75.79 78.19 80.66 82.99 85.53 87.64 90.11 92.29 94.76 | 98.61 101.59 103.84 106.46 108.56 110.82 113.43 115.9 118.3 120.63 123.1"
  \once \override Beam.positions = #'(-4.9 . -3.8) gis'8 e16( gis\< b e') \once \override Beam.positions = #'(-4.5 . -3.5) d'( b gis b\! d' e') |
  \once \override Beam.positions = #'(-5.3 . -4.0) b'8 e16( gis b e') \once \override Beam.positions = #'(-3.3 . -3.3) d'(^> b) e'(^> b) d'(^> b) |
  \once \override Beam.positions = #'(-4.7 . -5.5) gis'8 e16( gis b e') \once \override Beam.positions = #'(4.1 . 2.9) d'( b gis e fis gis) |
  \once \override Beam.positions = #'(-3.1 . -1.2) a8 e''16( cis'')\> cis''( a') \once \override Beam.positions = #'(-1.9 . -4.0) a'( e') e'( cis')\! cis'( a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.67)) \euterpes-bars "41.6 71.14 105.22 125.86" \euterpes-places "12.5 14.82 18.02 20.13 22.16 24.85 27.69 29.94 31.9 34.44 36.7 39.17 | 43.16 46.36 49.05 51.67 53.99 56.39 58.93 61.77 64.46 66.27 68.67 | 73.03 75.72 78.77 81.53 84 86.47 89.82 91.56 94.39 97.01 99.92 102.32 | 106.97 110.74 113.29 116.05 118.52 121.57"
  gis(_> b) dis(_> b) e(_> b) eis(_> b) fis(_> b) gis(_> b) |
  a8 e''16\>( cis'') cis''( a') \once \override Beam.positions = #'(-1.9 . -4.2) a'( e') e'( cis') cis'\!( a) |
  gis( b) dis(_> b) e(_> b) eis(_> b) fis(_> b) gis(_> b) |
  a8 a16(\p cis' fis' cis') e'4.~( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.35)) \euterpes-bars "30.23 59.37 86.47 109.51 124.48" \euterpes-places "12.28 15.55 18.31 20.64 23.11 25.36 | 32.05 35.68 38.22 40.33 42.51 45.42 49.2 52.03 54.79 57.41 | 60.68 63.87 66.56 68.82 71.29 73.68 77.68 79.64 81.46 84.15 | 87.93 91.86 95.34 97.59 99.84 102.32 104.71 106.97 | 111.04 114.54 118.24 122.14"
  \once \override Beam.positions = #'(-2.7 . -2.8) e'8) cis'16( e' b' e' a'4.~) |
  \once \override Beam.positions = #'(-1.9 . -1.8) a'8 e'16( a' d'' a') \once \override Beam.positions = #'(-1.1 . -1.1) cis''8^. f'16( a' d'' a') |
  \once \override Beam.positions = #'(-1.9 . -1.9) cis''8 e'16( a' d'' a') \once \override Beam.positions = #'(-1.2 . -1.2) cis''8^. f'16( a' d'' a')-\tweak extra-offset #'(2.6 . -0.3) \f-\tweak extra-offset #'(4.7 . 2.9) _\markup { \italic \bold "risoluto." } |
  cis''4 r8 \once \override Beam.positions = #'(-1.8 . -3.9) e'16( e'') cis''^. a'^. e'^. cis'^. |
  a4 r8 r4 r8 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
