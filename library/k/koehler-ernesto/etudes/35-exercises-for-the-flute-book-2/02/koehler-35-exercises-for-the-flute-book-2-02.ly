\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 2 (Carl Fischer, 1905), printed page 3.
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
  left-margin = 9.54\mm
  right-margin = 9.54\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.02\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 3
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #5.04 \with-dimensions #'(0 . 0) #'(-5.04 . 0) \fill-line { \line { \hspace #0.59 \bold \fontsize #-2.5 "9089_18" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "2." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.09)) \euterpes-bars "46.17 82.58 119.29" \euterpes-places "13.65 16.57 18.63 20.84 22.98 25.33 27.39 29.46 31.44 33.58 35.94 37.78 40.06 41.9 44.11 | 47.64 49.71 52.06 54.12 56.41 58.76 61.05 63.4 65.46 67.67 70.1 72.24 74.37 76.44 78.5 80.93 | 84.17 86.89 89.18 91.31 93.59 95.73 98.45 101.03 103.46 105.6 108.4 110.53 112.89 115.24 117.38"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \key a \major \once \override Score.MetronomeMark.extra-offset = #'(1.4 . 1.0) \once \override Score.MetronomeMark.font-size = #2 \tempo "Allegro moderato" \autoBreaksOff \set Staff.extraNatural = ##f r8-\tweak extra-offset #'(3.9 . -0.4) _\markup { \fontsize #-0.6 \italic \bold "tranquillo." } e''16( cis'' \once \override Beam.positions = #'(-0.0 . -0.9) d'' b' gis' b' a' e' cis' e' \once \override Beam.positions = #'(-3.0 . -2.3) d' cis' d' e') |
  cis'_( a e) cis'_( \once \override Beam.positions = #'(4.1 . 4.7) d' gis e) e'_( cis' a e) cis'_( \once \override Beam.positions = #'(4.0 . 4.7) d' gis e) e'( |
  cis'8) a''16( cis'' \once \override Beam.positions = #'(0.0 . -1.2) fis'' d'' gis' cis'' a' e' cis' e' \once \override Beam.positions = #'(-3.2 . -2.2) d' cis' d' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.82)) \euterpes-bars "49.85 84.9 125.22" \euterpes-places "10.9 12.81 14.95 17.97 19.88 22.9 24.89 27.1 29.09 31.44 34.17 37.19 40.28 43.23 45.07 48.16 | 51.4 53.98 56.26 59.35 61.27 63.25 65.39 68.04 69.81 71.94 74.96 76.95 78.72 81 83.21 | 87.04 89.99 91.75 94.77 97.57 99.56 102.58 105.01 107.88 109.94 113.03 116.05 118.41 120.4 123.56"
  cis'( a e eis \once \override Beam.positions = #'(2.2 . 4.0) fis fisis gis) d'_( cis' a e eis16 \once \override Beam.positions = #'(2.7 . 4.5) fis fisis gis) e'!( |
  cis'8) cis'16( b \once \override Beam.positions = #'(2.8 . 3.6) ais fis ais cis' \once \override Beam.positions = #'(-3.0 . -1.3) b) fis'( b' a'! \once \override Beam.positions = #'(-1.9 . -1.9) gis' e' fis' gis' |
  \once \override Beam.positions = #'(-3.1 . -4.0) a'!8) a16( gis \once \override Beam.positions = #'(1.8 . 2.8) fisis dis fisis ais gis) dis'( gis' fis'! \once \override Beam.positions = #'(-2.8 . -2.7) eis' cis' dis' eis'! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.58)) \euterpes-bars "47.2 85.71 125.55" \euterpes-places "11.41 14.43 17.16 20.4 22.9 25.04 27.03 29.31 31.44 33.8 36.3 38.66 40.94 43.3 45.36 | 49.93 53.17 56.33 58.39 60.16 62.44 64.95 67.01 68.85 71.58 73.93 76.51 78.79 80.85 83.42 | 87.53 90.13 92.71 94.7 97.13 99.78 102.06 104.93 107.51 110.02 112.74 115.24 117.53 120.47 123.34"
  \once \override Beam.positions = #'(-1.3 . -2.2) fis'8) fis'16( e'! \once \override Beam.positions = #'(-3.0 . -2.3) dis' b fis' e' \once \override Beam.positions = #'(-3.1 . -2.2) dis' b fis' e' \once \override Beam.positions = #'(-3.1 . -2.3) dis' b fis' e' |
  dis'8) e16(-\tweak extra-offset #'(-0.6 . 0.6) \p d' \stemUp \once \override Beam.positions = #'(4.7 . 4.6) gis fis' e d' \once \override Beam.positions = #'(4.8 . 4.8) gis-\tweak extra-offset #'(0.8 . -0.5) _\markup { \fontsize #-0.5 \italic "rall." } fis' e d' \stemDown \once \override Beam.positions = #'(-4.0 . -5.0) gis fis' e) r\fermata |
  r8 \stemNeutral e''16(-\tweak extra-offset #'(0.1 . -0.4) _\markup { \italic "a tempo." } cis'' \once \override Beam.positions = #'(-0.0 . -1.0) d'' b' gis' b' a' e' cis' e' \once \override Beam.positions = #'(-3.1 . -2.0) d' cis' d' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.27)) \euterpes-bars "46.83 82.66 125.48" \euterpes-places "11.34 13.48 15.83 18.11 20.69 22.83 25.11 27.54 29.82 32.03 34.24 36.52 38.66 40.65 42.93 45.14 | 48.45 51.69 53.83 56.19 58.39 60.16 62.81 65.17 67.45 69.81 71.87 74.23 76.14 78.28 80.19 | 83.87 85.86 88.14 91.31 93.23 96.76 98.97 101.03 103.09 105.23 108.32 111.49 114.65 117.75 120.25 123.49"
  cis'_( a e) cis'_( \once \override Beam.positions = #'(4.0 . 4.6) d' gis e) e'_( \once \override Beam.positions = #'(3.8 . 3.8) cis' a e) cis'_( \once \override Beam.positions = #'(4.0 . 4.7) d' gis e) e'( |
  \once \override Beam.positions = #'(-2.2 . -0.9) cis'8) a''16( cis'' \once \override Beam.positions = #'(0.0 . -0.8) fis'' d'' gis' cis'' a' e' cis' e' \once \override Beam.positions = #'(-3.0 . -2.2) d' cis' d' e') |
  cis'_( a e eis \once \override Beam.positions = #'(2.2 . 3.5) fis fisis gis) d'_( cis' a e eis \once \override Beam.positions = #'(2.4 . 4.7) fis fisis gis) e'!( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.57)) \euterpes-bars "50.07 91.27 125.85" \euterpes-places "11.71 14.95 17.23 19.22 22.39 24.52 26.58 29.9 32.33 35.57 37.7 39.76 43.08 45.95 48.16 | 51.69 54.71 57 59.2 62.15 64.36 67.31 70.47 72.68 75.7 77.69 80.04 83.06 86.16 89.25 | 92.93 95.95 98.9 101.99 103.98 105.96 108.03 109.87 111.86 114.07 116.27 118.34 120.25 122.17 124.15"
  \once \override Beam.positions = #'(-3.4 . -3.5) cis'8) a16( cis' \once \override Beam.positions = #'(-2.0 . -0.9) e' g' b' a' \once \override Beam.positions = #'(-1.1 . -2.2) g'! fis' eis' fis' a' c'' e''! d'' |
  \once \override Beam.positions = #'(-3.2 . -4.0) b'8) g16( b \once \override Beam.positions = #'(-2.2 . -0.9) d' f' a' g' f'! e' dis' e' \once \override Beam.positions = #'(-1.0 . 0.0) g' bes' d''! c'' |
  a'8) a'16( b'!-\tweak extra-offset #'(-2.9 . -0.4) _\markup { \fontsize #-0.6 \italic "incalzando." } \once \override Beam.positions = #'(0.0 . -0.1) c'' b' a' b' c'' b' a' b' c'' b' a' b' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.73)) \euterpes-bars "49.08 86.67 125.7" \euterpes-places "12.44 15.39 17.38 19.44 21.5 23.71 25.77 28.13 30.27 32.11 34.46 36.38 38.59 41.9 43.89 47.35 | 50.66 53.61 55.67 57.58 59.72 61.71 64.14 67.08 69.15 70.99 74.37 76.29 78.42 80.41 82.55 85.05 | 88 89.84 92.19 94.33 96.17 98.38 100.66 103.02 105.01 108.47 110.38 113.33 115.54 118.19 121.21 124.08"
  \once \override Beam.positions = #'(-1.8 . -2.3) c'') dis'(\< a' b' c'' b' a' b'\! \once \override Beam.positions = #'(-1.8 . -2.3) c'')\< dis'( a' b' c'' cis'' d'' dis'')\! |
  \once \override Beam.positions = #'(0.1 . -0.4) e''(-\tweak extra-offset #'(-1.19 . 0) \ff c'' a' b') \once \override Beam.positions = #'(-0.8 . -1.9) c''( a' e' gis'!) a'( e' c' d') \once \override Beam.positions = #'(-2.3 . -3.5) e'( c' b a) |
  \once \override Beam.positions = #'(-3.9 . -2.1) gis^. d''(\> b' gis' \once \override Beam.positions = #'(-1.9 . -3.9) e' d'-\tweak extra-offset #'(0.6 . 0.4) ^\markup { \fontsize #-2 \italic \bold "dim." } b gis\! \once \override Beam.positions = #'(1.0 . 1.0) e dis-\tweak extra-offset #'(1 . 0) _\markup { \italic "rit." } e eis \once \override Beam.positions = #'(2.9 . 4.8) fis g gis e'!) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.87)) \euterpes-bars "48.12 86.41 125.7" \euterpes-places "11.63 14.73 16.64 19.88 21.87 24.89 26.88 30.19 32.11 34.32 36.38 38.37 40.28 42.49 44.26 46.17 | 49.48 51.55 53.39 55.3 58.32 60.24 63.25 65.39 67.75 69.96 72.09 74.01 77.17 79.16 82.33 84.54 | 87.78 90.72 92.93 96.02 97.72 100.88 102.87 105.08 107.51 109.57 111.86 114.29 116.86 119.15 121.43 123.71"
  a(-\tweak extra-offset #'(-1.78 . 1.6) \p c' e' f' \once \override Beam.positions = #'(-2.5 . -1.7) e' dis' e' c'') a( c' e' f' \once \override Beam.positions = #'(-2.3 . -1.8) e' dis' e' c'') |
  \once \override Beam.positions = #'(-0.8 . -0.8) b'( a' gis' b') f'( e' dis' e') \stemDown \once \override Beam.positions = #'(-3.6 . -3.7) b( a gis b) \stemNeutral \once \override Beam.positions = #'(2.2 . 1.4) f( e dis e) |
  a( c' e' f' \once \override Beam.positions = #'(-2.3 . -1.9) e' dis' e' e'') \once \override Beam.positions = #'(-4.0 . -2.0) a( c' e' f' \once \override Beam.positions = #'(-1.8 . -1.7) e' dis' e' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.70)) \euterpes-bars "50.7 87.33 125.59" \euterpes-places "11.56 14.8 16.86 19 21.21 24.01 27.17 29.38 31.52 34.54 36.6 38.59 40.43 43.52 46.76 49.04 | 53.17 55.45 58.39 60.24 62.3 64.65 66.86 68.78 71.06 72.83 74.96 77.03 79.46 81.59 83.87 85.86 | 89.99 92.27 95.29 97.5 99.93 102.06 104.05 106.33 108.62 111.05 113.33 115.39 117.23 119.37 121.8 123.93"
  d''(-\tweak extra-offset #'(1.5 . -0.7) ^\markup { \italic "a tempo." } c'' b' d'') a'( g' fis'! g') d'( c' b d') \once \override Beam.positions = #'(2.9 . 2.7) a( g fis! g) |
  \once \override Beam.positions = #'(-2.9 . -1.3) c'( e' g' a' g' fis' g' e'') \once \override Beam.positions = #'(-3.0 . -1.4) c'( e' g' a' g' fis' g' e'') |
  \once \override Beam.positions = #'(-3.0 . -1.3) cis'!( e' g' a' \once \override Beam.positions = #'(-1.3 . -0.9) g' fis' g' e'') \once \override Beam.positions = #'(-3.0 . -1.2) cis'( e' g' a' g' fis' g' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.29)) \euterpes-bars "54.93 90.57 125.48" \euterpes-places "11.49 14.87 17.08 20.4 22.39 25.7 27.61 30.78 33.87 36.89 39.69 42.71 44.85 47.94 50 53.31 | 56.7 59.65 62.89 65.02 66.94 70.18 72.31 74.23 77.47 79.9 82.25 84.46 86.52 88.44 | 92.12 94.92 97.13 100 101.99 105.01 107 109.13 112.15 114.29 117.31 119.29 121.28 124.01"
  d'( f' a' bes' \once \override Beam.positions = #'(-1.2 . -0.1) a' gis'! a' f'') \once \override Beam.positions = #'(-2.1 . -0.3) dis'( fis' b' c'' b' ais' b' fis'') |
  \once \override Beam.positions = #'(-3.8 . -4.7) e''8 e16( gis! \once \override Beam.positions = #'(-3.1 . -1.9) b e' f' e' \once \override Beam.positions = #'(-0.1 . -1.2) b'8) e''16( gis' \once \override Beam.positions = #'(-1.8 . -3.1) b' e' gis' b |
  \once \override Beam.positions = #'(2.2 . 3.3) e8) e16( a c' e' f' e' a'8)-- e''16( a' c'' e' a' c'!) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.03)) \euterpes-bars "47.35 79.82 88.44 125.55" \euterpes-places "11.71 14.65 16.86 19.88 22.24 25.26 27.32 29.82 33.21 35.86 38.29 40.5 43.08 45.51 | 48.67 52.28 54.34 56.92 59.94 62.15 64.73 67.6 70.1 72.39 75.26 77.84 | 83.06 | 90.26 93.3 95.88 98.09 100.44 102.87 105.3 107.66 109.87 112.08 114.36 116.72 118.78 121.21 123.49"
  \once \override Beam.positions = #'(1.1 . 2.2) e8 e16( gis b e' f' e' \once \override Beam.positions = #'(-3.9 . -4.7) b'8) e16( gis-\tweak extra-offset #'(1.5 . 2) _\markup { \fontsize #-1 \italic \bold "diminuendo." } b e' f' e' |
  \once \override Beam.positions = #'(-1.1 . -2.2) b'8) f'16( e' \once \override Beam.positions = #'(-1.2 . -2.1) b'8) f'16( e' \once \override Beam.positions = #'(-1.1 . -2.1) b'8) f'16( e' \once \override Beam.positions = #'(-1.1 . -2.0) b'8)[ \once \override BreathingSign.extra-offset = #'(-0.69 . 1.70) \breathe f'16( e'] |
  b'1)\fermata |
  r8 e''16(-\tweak extra-offset #'(0.7 . -0.8) _\markup { \fontsize #0.6 \italic "a tempo." } cis'' \once \override Beam.positions = #'(0.1 . -1.0) d'' b' gis' b' a' e' cis' e' \once \override Beam.positions = #'(-3.2 . -2.2) d' cis' d' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.40)) \euterpes-bars "46.98 82.88 125.66" \euterpes-places "11.71 13.55 15.76 17.82 20.1 22.24 24.52 26.66 29.01 31 33.21 35.42 37.78 39.99 42.56 44.77 | 48.53 51.77 54.05 56.19 58.32 60.6 62.96 65.1 67.23 69.44 71.58 73.86 76.14 78.5 81 | 84.54 87.11 89.1 92.42 94.62 97.72 100.07 102.06 104.49 106.48 109.35 112.3 115.46 118.78 120.91 123.79"
  cis'( a e) cis'( d' gis e) e'( cis' a e) cis'( \once \override Beam.positions = #'(4.0 . 4.8) d' gis e) e'( |
  \once \override Beam.positions = #'(-2.2 . -1.0) cis'8) a''16( cis'' \once \override Beam.positions = #'(-0.2 . -1.2) fis'' d'' gis' cis'' a' e' cis' e' \once \override Beam.positions = #'(-3.1 . -2.3) d' cis' d' e') |
  cis'( a e eis \once \override Beam.positions = #'(2.3 . 4.2) fis fisis gis) d'( cis' a e eis \once \override Beam.positions = #'(2.6 . 4.5) fis fisis gis) e'!( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.91)) \euterpes-bars "38.92 71.21 97.94 125.7" \euterpes-places "11.49 13.33 14.8 17.75 18.92 20.62 22.53 24.67 26.36 27.98 30.85 32.47 33.87 35.64 37.41 | 40.13 42.05 43.59 46.47 49.19 50.59 53.46 55.15 57.95 59.43 62.15 64.88 65.98 67.38 70.03 | 72.46 74.23 76.88 79.68 80.93 82.7 84.09 85.57 87.11 88.88 90.28 91.97 93.45 95.36 96.76 | 100.44 102.21 105.01 106.19 107.95 109.13 111.19 112.59 114.14 115.76 117.75 119.74 121.36 123.2 125.14"
  cis'8) cis'16( b ais fis ais cis' \once \override Beam.positions = #'(-3.3 . -1.4) b) fis'( b' a'! \once \override Beam.positions = #'(-1.9 . -1.9) gis' e' fis' gis' |
  \once \override Beam.positions = #'(-3.4 . -4.4) a'8) a16( gis \once \override Beam.positions = #'(1.6 . 2.8) fisis dis fisis ais) gis( dis' gis' fis'! \once \override Beam.positions = #'(-2.2 . -2.4) eis' cis' dis' eis'! |
  \once \override Beam.positions = #'(-1.3 . -2.1) fis'8) fis'16( e'! \once \override Beam.positions = #'(-3.1 . -2.3) dis' b fis' e' \once \override Beam.positions = #'(-3.2 . -2.4) dis' b fis' e' \once \override Beam.positions = #'(-3.1 . -2.3) dis' b fis' e' |
  \once \override Beam.positions = #'(3.6 . 3.6) dis'8) e16(\p d' \stemUp \once \override Beam.positions = #'(4.4 . 4.4) gis fis' e d' \once \override Beam.positions = #'(4.3 . 4.3) gis fis' e d' \stemDown \once \override Beam.positions = #'(-3.9 . -4.6) gis fis' e) r\fermata |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.35)) \euterpes-bars "35.53 62.19 88.77 125.63" \euterpes-places "11.38 13.33 14.95 16.64 18.19 19.66 21.21 23.05 24.74 26.07 27.84 29.38 30.71 32.33 34.09 | 36.75 38.14 39.76 41.16 42.86 44.18 45.88 47.28 48.97 50.81 52.28 53.83 55.6 57.29 58.76 60.53 | 63.4 65.61 67.31 69.07 70.62 72.24 73.79 75.11 76.95 78.5 80.19 81.89 83.51 85.57 87.33 | 89.91 91.75 93.3 96.02 97.57 100.37 101.99 103.68 105.38 106.85 109.43 112 114.88 117.82 119.66 122.61 124.87"
  r8-\tweak extra-offset #'(-0.7 . -0.1) _\markup { \fontsize #0.6 \italic "a tempo." } \stemNeutral e''16( cis'' \once \override Beam.positions = #'(-0.3 . -1.0) d'' b' gis' b' a' e' cis' e' \once \override Beam.positions = #'(-3.0 . -2.1) d' cis' d' e') |
  cis'( a e) cis'( d' gis e) e'( cis' a e) cis'( \once \override Beam.positions = #'(4.0 . 4.7) d' gis e) e'( |
  \once \override Beam.positions = #'(-2.7 . -1.8) cis'8) a''16( cis'' \once \override Beam.positions = #'(-0.9 . -1.1) fis'' d'' gis' cis'' a' e' cis' e' \once \override Beam.positions = #'(-3.1 . -2.2) d' cis' d' e') |
  cis'( a e eis \once \override Beam.positions = #'(2.3 . 4.0) fis fisis-\tweak extra-offset #'(-2.2 . 0.1) _\markup { \fontsize #-2.5 \italic \bold "dim." } gis) d'( cis' a e eis \once \override Beam.positions = #'(3.5 . 5.5) fis fisis gis) e'!32 r\fermata |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.97)) \euterpes-bars "32.61 49.73 72.48 88.57 114.75 125.13" \euterpes-places "11.6 14.7 18.32 20.24 21.78 24.58 27.16 29.88 | 34.3 37.17 40.56 42.4 45.27 | 51.9 54.96 58.53 60.29 62.36 64.93 67.44 70.09 | 73.77 77.16 80.18 82.17 84.67 | 90.04 93.28 95.13 96.97 100.5 103.81 105.43 107.13 110.66 112.5 | 117.14 121.74"
  r4-\tweak extra-offset #'(-1.95 . 0) \f-\tweak extra-offset #'(-0.1 . 2.4) _\markup { \fontsize #-1 \italic "tranquillo." } r8. \stemUp \once \override Beam.positions = #'(3.9 . 4.3) a32( cis' \stemNeutral \once \override Beam.positions = #'(2.8 . 3.7) a8 gis fis cis') |
  fis4( \once \override Beam.positions = #'(3.4 . 4.5) e8.) cis'32( a) e'2~( |
  e'4) r8.-\tweak extra-offset #'(2.0 . 0.4) \p-\tweak extra-offset #'(2.9 . 1.9) _\markup { \fontsize #-1 \italic "(eco)" } \stemUp \once \override Beam.positions = #'(3.9 . 4.2) a32( cis' \stemNeutral \once \override Beam.positions = #'(2.8 . 3.7) a8 gis fis cis') |
  fis4( \once \override Beam.positions = #'(3.8 . 4.7) e8.)-\tweak extra-offset #'(0.0 . -0.2) _\markup { \fontsize #-0.6 \italic "sempre diminuendo e morendo." } cis'32( a) e'2~( |
  \once \override Beam.positions = #'(-3.2 . -4.0) e'8.) cis'32( a e'4~ e'8.) cis'32( a \once \override Beam.positions = #'(-3.1 . -4.2) e'8.) cis'32( a |
  a'2)\fermata r\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
