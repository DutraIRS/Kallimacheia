\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 9 (Carl Fischer, 1905), printed page 14.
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
  left-margin = 9.48\mm
  right-margin = 9.48\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.82\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 14
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.1 \lower #4.0 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.24 \with-dimensions #'(0 . 0) #'(-4.24 . 0) \fill-line { \line { \hspace #0.66 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "9." } \fixed c' {
  \autoBreaksOff
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.40)) \euterpes-bars "33.82 58.89 88.81 119.46" \euterpes-places "9.12 11.31 12.62 14.3 15.69 17.51 19.05 21.45 23.06 25.03 26.56 28.02 29.34 30.72 32.4 | 35.03 37.14 38.75 40.35 41.59 43.2 44.88 46.48 48.38 49.84 51.3 53.12 54.58 55.97 57.5 | 60.2 62.17 63.63 65.16 67.65 69.11 71.51 73.12 75.31 76.99 78.01 80.34 83.19 85.09 87.42 | 89.98 92.09 94.65 96.32 98.73 100.12 102.6 104.35 105.66 108.07 110.41 112.31 115.01 116.61 118.36"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(1.7 . 1.9) \once \override Score.MetronomeMark.font-size = #2 \tempo "Allegro moderato." \autoBreaksOff c8(-\tweak extra-offset #'(-2.3 . 0.5) \mf g16) e_. f( d) b_. e_. \once \override Beam.positions = #'(-3.8 . -3.6) c'( g) e'^. c'^. b( g') f'^. d'^. |
  c'8( g'16) e'^. f'( d') b'^. e'^. \once \override Beam.positions = #'(-0.8 . -0.8) c''( g') e''^. c''^. b'( g'') f''^. d''^. \once \override BreathingSign.extra-offset = #'(-0.11 . 3.20) \breathe |
  c''8( g''16) e''^. f''( cis'') d''^. ais'^. b'( fis') g'^. e'^. f'( cis') d'^. ais^. |
  \once \override Beam.positions = #'(-3.2 . -1.9) b8( f''16) cis''^. \once \override Beam.positions = #'(-0.1 . -1.1) d''( ais') b'^. fis'^. g'( e') f'^. cis'^. \stemDown \once \override Beam.positions = #'(-3.0 . -4.0) d'( ais) b^. g^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.73)) \euterpes-bars "36.09 64.91 94.24 125.4" \euterpes-places "7.01 8.68 10.44 11.97 14.45 16.2 18.17 19.85 21.82 23.42 24.96 27 29.19 30.79 32.62 34.44 | 37.29 39.19 41.01 42.76 44.37 46.26 47.8 49.48 51.3 53.34 55.09 56.7 58.52 59.98 61.74 63.49 | 66.26 67.57 69.25 71.08 73.19 74.87 76.4 78.08 79.76 81.51 83.26 85.16 87.93 89.61 91.07 92.82 | 95.67 97.27 99.54 101.21 102.82 105.01 107.05 109.31 110.92 112.6 114.28 116.32 118.36 120.26 122.01 123.76"
  \stemNeutral \once \override Beam.positions = #'(4.2 . 4.3) c'!( e) e'_. g_. \once \override Beam.positions = #'(-2.8 . -3.9) g'( c') e'^. g^. \once \override Beam.positions = #'(4.3 . 4.3) c'( e) e'_. g-. \once \override Beam.positions = #'(-2.9 . -4.1) g'( c') e'^. g^. |
  f( b') d^. b'^. f( b') d^. b'^. f( b') d^. b'^. f( b') d^. b'^. \once \override BreathingSign.extra-offset = #'(0.02 . 1.31) \breathe |
  \once \override Beam.positions = #'(4.3 . 4.3) c'( e) e'_. g_. \once \override Beam.positions = #'(-3.2 . -4.2) g'( c') e'^. g^. \once \override Beam.positions = #'(4.2 . 4.3) c'( e) e'_. g_. \once \override Beam.positions = #'(-3.0 . -4.0) g'( c') e'^. g^. |
  \once \override Beam.positions = #'(-5.3 . -5.5) f( b') d^. b'^. \once \override Beam.positions = #'(-5.6 . -5.8) f( b') d^. b'^. \once \override Beam.positions = #'(-5.3 . -5.3) f( b') d^. b'^. \once \override Beam.positions = #'(-5.1 . -5.1) f( b') d^. b'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.59)) \euterpes-bars "34.59 63.67 90.85 125.59" \euterpes-places "6.13 6.93 8.61 10.14 12.99 15.76 18.39 19.63 21.31 22.99 24.59 26.2 29.12 30.21 31.96 33.42 | 35.76 37.29 40.06 41.81 42.54 44.22 45.9 48.75 50.06 51.23 54.07 56.63 58.09 59.33 61.01 62.25 | 64.73 66.41 67.35 70.05 72.9 74.14 76.4 79.03 80.49 81.73 82.61 85.09 87.35 88.59 89.46 | 93.04 95.67 96.76 99.02 101.51 104.13 105.15 106.61 109.31 111.28 113.84 115.3 117.92 119.24 121.94 124.49"
  c'16(-\tweak extra-offset #'(-0.4 . -0.5) \p e g c') ais( cis' fis') ais^. \once \override Beam.positions = #'(-3.1 . -1.9) b( d' fis' b') \once \override Beam.positions = #'(-3.4 . -4.4) ais'( ais) fis'( 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis) |
  \once \override Beam.positions = #'(-3.1 . -1.8) b( d' fis' b') d'( fis' b' fis'') d''( b') cis''( ais') b'( fis') ais'( fis') \once \override BreathingSign.extra-offset = #'(-0.70 . 1.50) \breathe |
  b'8( d''16) b'( \once \override Beam.positions = #'(-0.1 . -1.2) ais') cis''( b') fis'( eis') g'( fis') d'( cis') e'( d') b( |
  \once \override Beam.positions = #'(3.8 . 3.3) ais) cis'( b) fis( eis) g!( fis) b( \once \override Beam.positions = #'(-3.7 . -2.8) ais!) d'!( cis'!) g'( \once \override Beam.positions = #'(-1.1 . -0.1) fis') b'( ais') fis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.26)) \euterpes-bars "36.09 67.61 97.53 125.59" \euterpes-places "6.06 8.46 10.07 11.68 13.5 14.81 16.13 17.73 20.65 21.82 24.66 27.44 28.97 30.65 33.35 34.88 | 37.44 39.48 41.08 42.69 44.37 45.24 46.41 47.94 50.86 52.25 55.39 58.01 60.64 61.95 64.65 66.62 | 68.89 71.59 73.05 75.67 77.21 78.37 79.98 81.15 83.92 86.69 88.15 89.83 91.73 93.33 94.86 96.18 | 98.59 101.14 102.75 105.52 106.83 108 109.39 110.34 112.01 114.79 116.17 118.95 120.41 121.57 123.03 124.05"
  \once \override Beam.positions = #'(-3.8 . -4.5) b'16( fis b d' \once \override Beam.positions = #'(-1.9 . -3.1) b' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis' d' b \once \override Beam.positions = #'(-4.8 . -3.6) ais')^. fis( ais cis' \once \override Beam.positions = #'(-1.2 . 0.1) fis' ais' cis'' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis'') |
  \once \override Beam.positions = #'(-4.4 . -3.9) b' fis( b d' \once \override Beam.positions = #'(-2.0 . -2.9) b' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis' d' b \once \override Beam.positions = #'(-4.8 . -3.4) ais') fis( ais cis' \once \override Beam.positions = #'(-1.1 . -0.1) fis'! ais' bis' fis'') \once \override BreathingSign.extra-offset = #'(-0.48 . 2.80) \breathe |
  b'( ais' b' cis'' d'' cis'' d'' b') \once \override Beam.positions = #'(-2.2 . -1.3) fis'( eis' fis' ais' b' ais' b' fis') |
  \once \override Beam.positions = #'(-3.0 . -2.0) d'( cis' d' eis' f' eis' f' d') \once \override Beam.positions = #'(-3.6 . -3.0) b( ais b cis'! d' cis' d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.45)) \euterpes-bars "34.41 65.75 95.41 125.91" \euterpes-places "6.28 8.1 9.85 11.53 13.72 15.32 17.15 19.05 20.58 22.33 24.08 25.47 27.07 28.46 31.23 32.62 | 35.61 38.38 39.77 41.08 44.15 45.68 47.21 50.21 51.88 53.27 55.9 57.14 59.91 61.15 62.61 64.07 | 66.62 69.54 71.22 73.48 76.18 77.42 78.96 81.58 83.34 84.94 86.76 88.3 91 92.24 93.99 | 96.4 98.08 100.41 102.02 104.5 107.2 108.51 110.04 112.45 113.98 115.15 117.05 118.58 121.72 123.11 124.78"
  \once \override Beam.positions = #'(2.9 . 4.2) e( g-\tweak extra-offset #'(0.7 . -0.9) ^\markup { \fontsize #-1 \italic \bold "cresc." } b) e' \once \override Beam.positions = #'(-3.9 . -2.7) g( b e' g') \once \override Beam.positions = #'(-3.0 . -1.5) b( e' g' b') e''( d'' cis'' b') |
  a'( fis'' e'' d'' \once \override Beam.positions = #'(0.1 . -1.0) cis'' b' a' gis') \once \override Beam.positions = #'(-0.8 . -1.8) b'( a' g' e' \once \override Beam.positions = #'(3.6 . 2.9) cis' a g e) |
  \once \override Beam.positions = #'(2.3 . 3.2) d8 fis16(\p a eis gis fis a \once \override Beam.positions = #'(3.1 . 3.1) g b fis a eis gis fis a) |
  d16( a fis a eis gis fis a g! b fis a eis gis fis a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.00)) \euterpes-bars "36.23 65.16 95.56 125.81" \euterpes-places "7.08 7.88 10.58 13.57 14.96 16.71 18.39 20.07 21.75 23.28 24.74 27.44 29.41 32.04 33.64 35.25 | 37.22 40.06 41.45 43.35 45.02 46.63 47.8 49.48 51.08 54.15 55.46 57.06 58.67 60.28 61.88 63.56 | 66.48 69.11 70.71 73.19 75.96 77.64 79.18 82.02 83.63 85.09 86.84 88.37 91.22 92.6 94.28 | 96.69 99.32 100.85 102.38 104.72 107.56 109.24 110.7 113.25 115.08 116.54 118.14 119.24 122.01 123.25 124.71"
  g!16 e( dis-\tweak extra-offset #'(0.4 . 0.3) ^\markup { \italic "cresc." } fis e g fis a g b a cis' \once \override Beam.positions = #'(-3.1 . -2.7) b d'! cis' e' |
  \once \override Beam.positions = #'(-2.2 . -1.8) d' fis' e' g' \once \override Beam.positions = #'(-1.1 . -0.8) fis' a' g' b' a' cis'' b' d'' cis'' e'' a' cis'' |
  \once \override Beam.positions = #'(-0.9 . -1.3) d''8) fis'16(-\tweak extra-offset #'(-0.4 . 0.0) \p a' \once \override Beam.positions = #'(-2.1 . -1.3) eis' gis' fis' a' \once \override Beam.positions = #'(-1.2 . -1.0) g' b' fis' a' \once \override Beam.positions = #'(-2.3 . -1.1) eis' gis' fis' a') |
  \once \override Beam.positions = #'(-1.2 . -1.0) a'( fis'') 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis'( a' \once \override Beam.positions = #'(-2.3 . -1.1) eis' gis' fis' a' g' b' fis' a' \once \override Beam.positions = #'(-2.2 . -1.1) eis' gis' fis' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.51)) \euterpes-bars "37.33 69.25 97.49 125.92" \euterpes-places "7.3 8.68 10.22 11.89 14.3 17.29 18.46 19.85 22.55 24.08 26.34 29.19 30.94 32.55 34.15 35.9 | 39.48 41.3 42.84 44.37 47.21 48.75 50.28 52.03 53.71 55.31 58.23 60.28 61.81 63.63 66.11 67.86 | 70.49 72.97 74.72 76.99 79.76 80.93 82.75 84.65 85.96 87.64 89.25 90.78 92.68 94.21 96.03 | 98.22 99.97 102.75 104.64 106.54 109.31 110.85 112.45 114.13 115.44 116.76 118.07 119.89 121.57 122.96 124.49"
  fis( d fis a \once \override Beam.positions = #'(2.0 . 3.2) eis gis fis a \once \override Beam.positions = #'(3.0 . 3.9) g b e cis' \once \override Beam.positions = #'(4.0 . 4.8) fis d' d e') |
  \once \override Beam.positions = #'(2.0 . 2.9) cis( e g a \once \override Beam.positions = #'(-2.9 . -1.8) cis' e' g' a' e'' d'' cis'' b' a' g' fis' e' \once \override BreathingSign.extra-offset = #'(2.66 . 3.20) \breathe |
  d'8) fis16( d' \once \override Beam.positions = #'(-4.0 . -2.4) a fis' d' a' b' a' fis' d' b a fis e) |
  \once \override Beam.positions = #'(2.8 . 4.0) d( a fis d' \once \override Beam.positions = #'(-3.6 . -2.1) a fis' d' a' b' a' fis' d' b a fis d) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.55)) \euterpes-bars "34.52 63.74 94.9 125.81" \euterpes-places "7.37 9.19 10.29 13.5 15.69 17.51 18.83 20.58 22.26 24.08 25.98 27.44 28.9 30.43 32.11 33.28 | 36.71 38.68 39.7 42.76 44.59 46.26 47.94 49.62 51.3 52.91 54.51 55.82 57.5 59.33 60.79 62.46 | 65.89 67.5 70.05 73.05 74.87 77.64 78.66 80.12 82.82 84.28 85.89 87.57 89.03 91 92.46 93.99 | 96.98 98.88 101.29 104.35 106.25 109.02 109.97 111.65 113.33 115.01 116.76 118.14 119.82 121.28 122.89 124.42"
  \once \override Beam.positions = #'(2.8 . 3.7) cis16( a e cis' \once \override Beam.positions = #'(-3.9 . -2.8) a e' cis' a' \once \override Beam.positions = #'(-0.8 . -2.1) b' a' g' e' \once \override Beam.positions = #'(3.6 . 2.7) cis' a g e) |
  \once \override Beam.positions = #'(2.8 . 3.8) cis16( a e cis' \once \override Beam.positions = #'(-3.9 . -2.8) a e' cis' a' \once \override Beam.positions = #'(-0.8 . -1.9) b' a' g' e' \once \override Beam.positions = #'(3.6 . 2.3) cis' a g e) \once \override BreathingSign.extra-offset = #'(-0.70 . 1.38) \breathe |
  \once \override Beam.positions = #'(3.0 . 4.1) dis16( b fis dis' \once \override Beam.positions = #'(-3.1 . -2.0) b fis' dis' b' \once \override Beam.positions = #'(-0.2 . -1.2) c''! b' a' fis' \stemDown \once \override Beam.positions = #'(-3.1 . -4.3) dis' b a fis) |
  \stemNeutral \once \override Beam.positions = #'(3.0 . 4.1) dis16( b fis dis' \once \override Beam.positions = #'(-3.1 . -1.9) b fis' dis' b' c'' b' a' fis' dis' b a fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.46)) \euterpes-bars "34.26 65.57 95.34 125.55" \euterpes-places "6.06 7.81 9.19 11.02 13.35 15.18 16.64 18.46 20.07 22.11 23.86 25.61 28.09 29.99 31.01 32.62 | 35.46 37.22 39.84 41.67 43.64 46.63 48.09 49.77 51.3 52.98 54.8 56.55 58.67 60.79 62.32 64.07 | 66.7 68.45 70.13 71.88 73.7 75.38 76.99 78.81 81.07 82.97 84.79 86.69 88.22 90.27 92.02 94.06 | 97.71 99.17 101.14 103.55 104.94 106.61 108.36 110.04 111.58 113.47 115.01 116.68 118.65 120.55 122.45 123.98"
  \once \override Beam.positions = #'(3.4 . 4.7) e( b g e' b g' e' e'') e( b g e' b g' e' e'') |
  \once \override Beam.positions = #'(3.0 . 4.4) e( b gis e' b gis' e' e'') e( b gis e' \once \override Beam.positions = #'(-3.0 . -1.8) b gis' e' e'') \once \override BreathingSign.extra-offset = #'(-0.12 . 2.80) \breathe |
  \once \override Beam.positions = #'(-3.8 . -2.9) a( e' c' a') \once \override Beam.positions = #'(-3.7 . -2.4) a( c' e' a' c'' a' e' c') a( e' c' a) |
  gis( e' b gis') \once \override Beam.positions = #'(-3.8 . -2.4) gis( b e' gis' b' gis' e' b) gis( e' b gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.55)) \euterpes-bars "33.2 62.87 95.52 125.73" \euterpes-places "6.13 7.81 9.56 11.31 13.14 14.96 16.35 17.95 19.7 21.67 23.21 25.18 27 28.82 30.28 32.18 | 35.54 37.44 39.26 41.74 43.2 45.02 46.34 48.16 49.48 51.37 52.98 54.58 56.04 57.79 59.33 61.01 | 65.02 67.86 69.76 71.59 73.34 75.31 77.06 78.88 80.85 82.68 84.28 86.33 88.15 90.27 92.24 94.21 | 96.76 98.73 101.07 102.89 104.86 106.61 108.36 110.26 111.65 113.25 115.3 117.27 118.95 120.84 122.3 124.05"
  \once \override Beam.positions = #'(-3.8 . -2.7) a( e' c' a') \once \override Beam.positions = #'(-3.8 . -2.7) a( e' c' a') \once \override Beam.positions = #'(-3.8 . -2.7) a( e' c' a') \once \override Beam.positions = #'(-3.6 . -2.7) a( e' c' a') |
  \once \override Beam.positions = #'(-4.1 . -2.9) gis( e' b gis') \once \override Beam.positions = #'(-4.0 . -2.9) gis( e' b gis') gis( e' b gis') gis( e' b gis') \once \override BreathingSign.extra-offset = #'(-0.21 . 0.85) \breathe |
  \once \override Beam.positions = #'(-4.2 . -3.1) g!( f'! b g') \once \override Beam.positions = #'(-4.4 . -3.3) g( f' b g') g( f' b g') g( f' b g') |
  \once \override Beam.positions = #'(-4.0 . -2.4) g(\< b d' f' \once \override Beam.positions = #'(-1.0 . 0.1) g' b' d'' f'')\! d''(-\tweak extra-offset #'(-0.1 . 3.1) \p e'' c'' d'' b' c'' a' b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.41)) \euterpes-bars "34.7 63.92 93.37 125.66" \euterpes-places "6.35 7.95 9.63 11.31 12.84 14.89 16.64 18.39 19.92 21.75 23.42 25.47 27.51 29.41 31.16 32.76 | 35.9 38.82 40.43 42.11 43.71 45.68 47.51 50.21 51.66 53.78 55.46 57.14 58.96 60.64 62.61 | 65.09 67.72 69.25 71.08 72.68 74.65 76.04 77.79 79.54 81.58 83.12 85.16 86.98 88.74 91.22 | 94.79 97.35 99.1 101.07 103.48 105.37 107.49 109.61 111.72 113.62 115.74 117.85 119.75 122.23 123.98"
  \once \override Beam.positions = #'(-1.2 . -1.2) g'( a' f' g' \once \override Beam.positions = #'(-2.2 . -2.4) e' f' d' e' c' d' b c') a( g f d) |
  \once \override Beam.positions = #'(1.9 . 2.1) c8( g16) e_. f( d) b_. e_. \once \override Beam.positions = #'(-3.8 . -3.8) c'( g) e'^. c'^. \once \override Beam.positions = #'(-3.3 . -2.2) b( g') f'^. d'^. |
  c'8( g'16) e'^. \once \override Beam.positions = #'(-2.2 . -2.1) f'( d') b'^. e'^. \once \override Beam.positions = #'(-0.9 . -0.8) c''( g') e''^. c''^. b'( g'') f''^. d''^. |
  c''8( g''16) c'' \once \override Beam.positions = #'(-0.9 . -2.0) e''( g') c''^. e'^. \once \override Beam.positions = #'(-2.8 . -2.9) g'( c') c''^. e'^. \once \override Beam.positions = #'(-2.7 . -4.1) g'( c') e'^. g^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.90)) \euterpes-bars "28.79 57.25 85.09 113.73 124.35" \euterpes-places "6.2 7.44 8.9 10.07 12.04 13.21 14.81 16.13 17.66 19.05 20.8 21.96 23.72 24.81 26.42 27.44 | 29.41 32.47 34.01 36.78 38.31 39.62 41.01 43.64 45.24 48.02 49.62 51.15 52.83 54.29 55.31 56.34 | 58.16 59.62 62.25 64.95 66.48 67.94 69.47 71.44 73.7 76.4 77.86 79.32 80.93 81.95 83.26 84.36 | 85.82 88.88 90.41 93.33 94.94 96.32 97.78 100.56 102.09 104.79 106.25 107.71 109.24 109.9 111.06 112.23 | 114.71 121.86 123.1"
  \once \override Beam.positions = #'(4.5 . 4.3) c'16( e) e'_. g_. g'( c') e'^. g^. \once \override Beam.positions = #'(4.1 . 4.1) c'( e) e'_. g_. g'( c') e'^. g^. |
  \once \override Beam.positions = #'(0.9 . 2.3) c_. dis( e fis g b c' dis' e' fis' g' b' \once \override Beam.positions = #'(-2.0 . -3.0) c'' g' e' c') |
  \once \override Beam.positions = #'(0.9 . 2.3) c_. e( f! gis \once \override Beam.positions = #'(-3.7 . -2.7) a b c' dis' \once \override Beam.positions = #'(-1.3 . -0.4) e'! gis' a' b' \once \override Beam.positions = #'(-1.9 . -2.9) c'' a' e' c') |
  \stemUp c_. dis( e fis \stemNeutral \once \override Beam.positions = #'(-4.0 . -2.7) g b c' dis' \once \override Beam.positions = #'(-2.2 . -0.9) e' fis' g' b' \once \override Beam.positions = #'(-2.0 . -2.9) c'' g' e' c') |
  c2 \grace { \stemDown \once \override Beam.positions = #'(-4.4 . -2.9) e32^( g c' e' g' \stemNeutral } c''4) r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
