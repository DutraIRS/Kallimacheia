\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 11 (Carl Fischer, 1905), printed page 16 to 17.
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
  left-margin = 9.92\mm
  right-margin = 9.92\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.31\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 16
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #3.2 \lower #2.8 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.07 \with-dimensions #'(0 . 0) #'(-4.07 . 0) \fill-line { \line { \hspace #1.81 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.8 \bold \fromproperty #'page:page-number-string \hspace #0.4 } } % printed page number
  oddFooterMarkup = \markup \raise #5.71 \with-dimensions #'(0 . 0) #'(-5.71 . 0) \fill-line { \line { \hspace #1.02 \bold \fontsize #-2.5 "9089_18" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "11." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.01)) \euterpes-bars "64.09 118.69" \euterpes-places "12.32 14.2 17.32 19.2 21.16 22.9 24.71 26.67 28.55 30.65 32.61 34.42 36.52 39.42 41.23 42.9 45.58 48.04 49.64 52.68 55.65 57.1 59.78 62.17 | 65.22 67.03 69.35 72.46 74.35 76.3 79.27 81.45 83.48 85.65 87.82 90.43 92.61 95.14 97.17 99.2 101.59 103.55 105.8 108.26 110.43 112.68 114.85 116.81"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 12/8 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.0 . 1.0) \tempo "Moderato." \autoBreaksOff fis16( g gis b a fis' \once \override Beam.positions = #'(-4.3 . -3.1) e' d' a d' fis' b' a' dis' fis' e' bis d' \once \override BreathingSign.extra-offset = #'(-1.28 . 0.77) \breathe \once \override Beam.positions = #'(4.3 . 3.0) cis' gis! b a g e) |
  \once \override Beam.positions = #'(2.9 . 5.5) d( fis g gis16 a e' \once \override Beam.positions = #'(-5.0 . -3.6) d' fis a cis' d' g'! \once \override Beam.positions = #'(-4.1 . -2.8) fis' a cis' d' fis' b' \once \override Beam.positions = #'(-2.1 . -4.7) a' g' e' cis' a 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.58)) \euterpes-bars "68.73 125.11" \euterpes-places "10.29 12.83 16.3 18.41 20.72 23.12 25.51 27.83 30.14 32.46 34.85 37.1 39.56 42.9 45.14 47.32 49.64 52.9 55.07 57.32 59.85 62.03 64.27 66.45 | 70.14 72.46 74.78 76.96 79.06 81.38 83.84 87.34 89.27 91.52 93.91 97.17 99.35 101.52 103.91 106.16 108.55 111.08 113.19 115.51 118.77 121.01 123.4"
  \once \override Beam.positions = #'(-5.5 . -3.9) fis( g gis-\tweak extra-offset #'(1.3 . 3.4) ^\markup { \italic "ben legato." } b a fis' \once \override Beam.positions = #'(-4.1 . -2.8) e' d' a d' fis' b' \once \override Beam.positions = #'(-2.0 . -4.7) a' gis' e' d' b gis! \once \override Beam.positions = #'(2.9 . 4.3) e d e gis cis' b) |
  \once \override Beam.positions = #'(-4.5 . -2.1) a\<( cis' e' a' cis'' e''\! \once \override Beam.positions = #'(-2.3 . -4.0) a''8)[ r16 a( b a]-\tweak extra-offset #'(0.5 . 0.7) _\markup { \italic "dim." } \once \override Beam.positions = #'(2.9 . 3.3) gis a-\tweak extra-offset #'(1.4 . -2.0) _\markup { \italic "e" } gis a-\tweak extra-offset #'(0.2 . -1.5) _\markup { \italic "rit." } b a gis a gis g a g |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.24)) \euterpes-bars "70.72 124.85" \euterpes-places "10.14 12.25 15.72 18.04 20.36 23.04 25.43 27.46 29.85 32.17 34.49 36.96 39.2 42.61 44.71 46.88 49.85 52.68 54.78 58.04 61.3 63.19 66.59 68.77 | 71.96 74.2 76.38 79.49 81.67 84.13 86.88 89.06 91.45 93.55 95.87 99.13 101.09 102.9 104.93 106.88 109.13 111.08 113.19 115.29 117.17 119.2 121.23 123.48"
  \once \override Beam.positions = #'(-5.0 . -3.7) fis-\tweak extra-offset #'(-1.0 . 0.6) ^\markup { \italic "a tempo." } g gis b a fis' \once \override Beam.positions = #'(-3.7 . -2.8) e' d' a d' fis' b' \once \override Beam.positions = #'(-2.1 . -3.2) a' dis' fis' e' bis d' \once \override Beam.positions = #'(4.3 . 2.9) cis' gis!16 b a g e)_. |
  \once \override Beam.positions = #'(2.1 . 4.8) d( fis g gis a e' \once \override Beam.positions = #'(-4.9 . -3.6) d' fis a cis' d' g'! \once \override Beam.positions = #'(-4.2 . -2.8) fis' a cis' d' fis' b' \once \override Beam.positions = #'(-2.0 . -4.5) a' g' e' cis' a 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.76)) \euterpes-bars "74.71 125.36" \euterpes-places "10.72 13.41 16.81 18.99 21.67 24.06 26.23 28.84 31.09 33.55 35.87 38.41 40.72 43.91 46.09 48.48 52.03 55.07 58.26 61.23 64.56 66.81 70.29 72.53 | 76.16 78.33 81.01 83.4 85.43 88.04 90.51 93.11 95.22 97.39 99.49 101.66 103.91 106.08 108.4 110.58 112.82 115 117.17 120.39 123.26"
  \once \override Beam.positions = #'(-5.9 . -3.9) fis( g gis b a fis' \once \override Beam.positions = #'(-4.1 . -3.0) e' d' a d' fis' b' \once \override Beam.positions = #'(-2.6 . -3.1) a' dis' fis' e' bis d' \once \override Beam.positions = #'(4.4 . 3.0) cis'! gis! b a g e) |
  \once \override Beam.positions = #'(-6.3 . -3.5) d( fis a d' fis' a') \once \override Beam.positions = #'(-5.3 . -2.6) fis( a d' fis' a' d'') \once \override Beam.positions = #'(-0.3 . -1.2) fis''( d'' a' fis' a' d'') d'8[ r d'] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.31)) \euterpes-bars "66.88 125.29" \euterpes-places "10.65 13.04 15.36 17.39 19.78 21.88 24.06 26.59 28.91 31.45 33.62 35.94 38.26 40.72 43.26 45.58 47.68 50.29 53.4 55.51 58.04 60.22 62.39 64.93 | 69.42 72.68 74.93 77.1 79.49 82.75 85.14 87.46 89.85 92.03 94.13 96.45 98.4 101.16 103.26 105.43 107.9 110.07 112.39 114.35 116.74 119.06 121.01 123.33"
  \once \override Beam.positions = #'(5.6 . 3.3) b16(_> fis' d' b fis d) \once \override Beam.positions = #'(6.0 . 3.9) b(_> g' d' b fis d) \once \override Beam.positions = #'(5.8 . 3.7) b(_> fis' d' b fis d) \once \override Beam.positions = #'(-3.8 . -6.1) b(^> b' d' b fis d) |
  \stemDown \once \override Beam.positions = #'(-4.4 . -6.9) ais( ais' e' ais e cis!) \stemNeutral \once \override Beam.positions = #'(-5.3 . -3.4) fis( g' fis' e' d' cis' b ais g fis e d) \once \override Beam.positions = #'(3.1 . 5.2) cis( ais e cis' ais fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.25)) \euterpes-bars "67.14 125.36" \euterpes-places "10.58 12.97 15.43 17.83 20.22 22.61 24.78 27.17 29.71 32.1 34.42 36.81 38.91 41.3 43.4 45.87 48.4 50.58 53.84 55.87 58.69 60.8 62.97 65.36 | 68.48 71.81 73.91 76.01 79.35 81.59 83.98 86.09 88.4 91.52 93.77 95.94 98.48 101.01 103.11 105.43 107.75 110.07 112.32 114.56 116.81 119.49 121.59 123.77"
  \once \override Beam.positions = #'(5.5 . 3.7) b(_> fis' d' b fis d) \once \override Beam.positions = #'(6.1 . 3.7) b( g' d' b fis d) \once \override Beam.positions = #'(4.4 . 2.5) b( fis' d' b fis d) \once \override Beam.positions = #'(-5.9 . -2.8) e( g b e' g' e'') |
  \once \override Beam.positions = #'(-5.4 . -2.5) fis( ais cis' fis' ais' fis'') b'( d'' b' ais'! cis'' ais') b'( d'' cis'' b' ais' b' \once \override Beam.positions = #'(-1.9 . -4.1) g' fis' e' d' cis' ais |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.48)) \euterpes-bars "65.58 125.14" \euterpes-places "10.29 13.3 15.94 18.26 20.58 23.04 25.36 27.54 30.07 32.32 34.78 37.97 40.36 42.61 44.93 47.03 49.56 51.88 54.27 56.52 58.91 61.3 63.77 | 68.19 70.36 72.53 75 77.53 79.71 82.1 84.71 87.03 89.49 91.74 94.27 96.45 98.84 101.23 103.55 106.01 108.19 110.65 112.97 115.51 117.68 121.16 123.26"
  \once \override Beam.positions = #'(3.3 . 2.0) b8)[ r16 d( cis d)] \once \override Beam.positions = #'(3.4 . 4.6) d( b fis) fis( d' b) \once \override Beam.positions = #'(-3.3 . -2.2) b( fis' d') d'( b' fis') \once \override Beam.positions = #'(-1.1 . -0.8) fis'( d'' b') b'( fis'' b') |
  ais'( e'' fis'' g'' e'' cis'') \once \override Beam.positions = #'(-0.8 . -2.1) ais'( e'' cis'' ais' g' e') \once \override Beam.positions = #'(-3.2 . -1.3) cis'( ais' b'\( cis'' ais'\) g') \once \override Beam.positions = #'(-3.3 . -3.9) e'( d' cis' b ais fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.10)) \euterpes-bars "67.02 125.24" \euterpes-places "10.61 12.93 14.96 16.99 19.23 21.26 24.38 26.26 28.43 30.61 33.87 35.9 38.65 40.97 42.93 44.96 48.22 50.46 53.22 55.32 57.71 59.88 63.07 65.1 | 68.29 70.75 73.14 75.46 77.64 79.59 82.93 85.1 87.2 89.66 92.64 94.59 96.77 99.09 102.35 104.52 106.4 108.65 111.55 114.81 116.62 119.01 121.19 123.29"
  \once \override Beam.positions = #'(3.0 . 3.0) b( d cis) d( b fis) \once \override Beam.positions = #'(-5.4 . -2.9) fis( d' b) b( ais' b') \once \override Beam.positions = #'(3.4 . 4.7) dis( b fis) fis( dis' b) b( fis' dis') dis'( ais'! b') |
  \once \override Beam.positions = #'(3.5 . 5.1) e( b g) g( e' b) b( g' e') e'( dis'') e'' \once \override Beam.positions = #'(3.5 . 5.0) e( b gis) gis( e' b) \once \override Beam.positions = #'(-3.9 . -2.0) b( gis' e') e'( dis'' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.65)) \euterpes-bars "66.47 125.31" \euterpes-places "10.89 12.85 15.75 19.01 21.4 23.5 25.89 28.21 30.24 33.57 35.53 37.85 40.09 42.56 44.66 46.76 49.01 51.4 53.57 56.04 57.85 60.09 62.41 64.51 | 69.01 71.18 73.28 76.54 79.01 81.18 83.28 85.45 87.85 91.03 93.14 95.45 97.7 100.02 102.41 104.58 106.83 109.15 111.61 113.86 116.47 118.79 121.11 123.57"
  \once \override Beam.positions = #'(-3.8 . -2.9) a16(-\tweak extra-offset #'(-0.4 . -0.3) _\markup { \italic "dolce." } e' c' c'' e' c') \once \override Beam.positions = #'(-4.2 . -3.6) a( e' c'') gis( e' b') \once \override Beam.positions = #'(-4.6 . -3.6) a( e' c' c'' e' c') \once \override Beam.positions = #'(-4.8 . -3.0) b( e' e'') b( e' d'') |
  \once \override Beam.positions = #'(-2.2 . -2.2) c''( a' e' c' c'' a') \once \override Beam.positions = #'(-4.1 . -4.5) b'( e' b gis b' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  gis') \once \override Beam.positions = #'(-3.8 . -3.8) a'( e' c' a a' e') \once \override Beam.positions = #'(-5.4 . -5.4) b' e( fis gis a b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.05)) \euterpes-bars "67.4 125.27" \euterpes-places "11.17 13.78 16.68 19.51 21.83 24 26.1 28.42 30.67 33.85 36.03 38.35 40.52 42.84 45.09 47.4 49.29 51.83 54.36 56.54 58.64 60.96 63.42 65.74 | 68.93 71.03 73.27 75.52 78.06 80.01 83.2 85.38 87.77 89.94 92.4 94.72 96.97 99.22 101.53 103.93 106.53 109 111.46 113.85 116.24 118.78 121.17 123.49"
  \once \override Beam.positions = #'(-4.4 . -3.1) a( e' cis'! cis''! e' cis') \once \override Beam.positions = #'(-4.8 . -4.1) a( e' cis'') gis( e' b') \once \override Beam.positions = #'(-4.7 . -3.2) a( e' cis' cis'' e' cis') \once \override Beam.positions = #'(-4.9 . -4.7) b( e' d'') gis( e' b') |
  a'( cis' a e a' e') \once \override Beam.positions = #'(-5.4 . -5.4) gis'( d' b d gis' d') \once \override Beam.positions = #'(-4.1 . -3.9) e'( d' gis' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  gis cis'' b') b'( a' fis'' e'' cis'' b') |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.12)) \euterpes-bars "66.56 124.79" \euterpes-places "10.27 12.68 15.16 17.27 19.67 22.01 24.05 27.33 29.58 32.06 34.25 36.8 38.91 41.75 44.01 46.56 48.68 51.15 53.41 55.67 57.93 60.19 62.37 64.49 | 67.84 69.52 72.72 74.76 76.66 79.79 81.98 84.89 87 89.99 92.1 94.22 97.35 100.12 102.09 105 107.84 109.81 112 114.33 116.3 118.56 121.25 123.51"
  \once \override Beam.positions = #'(-3.0 . -5.8) a'( cis' e' a cis' e) \once \override Beam.positions = #'(-6.3 . -4.0) e( gis b') gis( b cis'') \once \override Beam.positions = #'(-3.1 . -5.3) b'( dis' fis' b dis' fis) \once \override Beam.positions = #'(-6.2 . -4.0) 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  dis( fis b' a' dis' b) |
  \once \override Beam.positions = #'(5.1 . 3.0) e'( e eis fis g gis \once \override Beam.positions = #'(-4.8 . -3.5) a ais b bis cis' d' \once \override Beam.positions = #'(-2.4 . -2.0) dis' e'! fis' g'! b'! e' \once \override Beam.positions = #'(-3.1 . -5.5) g' cis' e' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  a g 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.40)) \euterpes-bars "64.92 124.89" \euterpes-places "10.2 12.68 15.08 17.12 19.6 21.93 24.26 26.45 28.64 31.19 33.37 35.71 37.96 40.08 42.41 44.81 47.07 49.33 51.74 53.99 56.33 58.44 60.77 63.25 | 67.4 69.88 72.87 75.86 77.9 80.81 83.72 86.13 88.39 90.72 93.05 94.95 97.57 100.05 102.23 104.78 106.9 109.01 111.78 113.96 116.22 118.19 120.38 123.15"
  \once \override Beam.positions = #'(3.8 . 5.8) d( fis b a fis' e' \once \override Beam.positions = #'(-2.4 . -0.8) d' fis' b' a' fis'' e'') d''( a'') a'( fis'') fis'( d'') \once \override Beam.positions = #'(-3.8 . -3.6) d'( a') a( fis' e' d') |
  \once \override Beam.positions = #'(-5.8 . -2.9) es( g bes es' g' bes' \once \override Beam.positions = #'(-2.0 . -5.6) es'')( bes' g' es' bes g) \once \override Beam.positions = #'(-6.9 . -4.0) cis!( g a e' g' a') \once \override Beam.positions = #'(-2.9 . -6.2) e''( g' e' a g e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.28)) \euterpes-bars "67.15 125" \euterpes-places "10.49 12.75 15.23 17.71 20.04 22.15 25.43 27.91 30.17 32.5 34.83 37.24 39.64 41.9 44.3 46.56 48.97 51.3 53.48 55.96 58.37 60.77 63.03 65.43 | 68.5 70.97 73.23 75.56 78.11 80.52 82.78 85.11 87.37 90.06 92.25 95.46 97.57 100.27 102.38 104.93 107.04 109.45 111.85 114.33 116.44 118.7 121.03 123.36"
  \once \override Beam.positions = #'(4.1 . 5.6) d( fis b a fis' e' \once \override Beam.positions = #'(-2.3 . -0.8) d' fis' b' a' fis'' e'') \once \override Beam.positions = #'(-1.1 . -1.2) d''( a'') a'( fis'') fis'( d'') \once \override Beam.positions = #'(-3.5 . -4.2) d'( a') a( fis') g( e') |
  \once \override Beam.positions = #'(0.1 . -1.2) e''( g'') b'( e'') g'( b') \once \override Beam.positions = #'(-3.1 . -4.3) e'( g') b( e') g( bes) \once \override Beam.positions = #'(-5.3 . -3.5) a( fis a fis' e' d') \once \override Beam.positions = #'(-3.85 . -3.85) a'( a d' fis' e' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.72)) \euterpes-bars "66.75 125.08" \euterpes-places "10.27 12.68 15.23 17.42 19.89 22.08 24.34 26.96 29.37 31.77 34.03 36.29 38.62 40.88 43.57 45.83 48.17 50.64 52.83 55.16 57.27 59.9 62.23 64.56 | 68.42 70.61 72.87 75.2 77.75 80.08 82.49 84.74 87.22 89.34 91.74 94.22 96.33 98.95 101.21 103.4 105.66 108.14 110.61 112.94 115.28 117.97 120.52 123.15"
  \once \override Beam.positions = #'(-4.2 . -2.7) cis'( a e' g' fis' e' \once \override Beam.positions = #'(-3.8 . -3.6) a') a( cis' e' d' cis' \once \override Beam.positions = #'(-5.0 . -4.0) d') a( fis a fis' d' \once \override Beam.positions = #'(4.1 . 5.3) cis') e( g a cis' e') |
  \once \override Beam.positions = #'(-4.7 . -4.3) d'( a fis a fis' d' \once \override Beam.positions = #'(-3.3 . -1.1) cis') e'( g' a' cis'' e'') \once \override Beam.positions = #'(-0.9 . -2.4) g''( e'' cis'' a' g' e' \once \override Beam.positions = #'(3.4 . 1.8) cis' a g e d cis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.61)) \euterpes-bars "67.84 125.08" \euterpes-places "10.35 12.53 14.57 16.76 18.95 20.91 23.83 26.01 28.2 30.53 32.72 34.68 36.94 39.71 42.41 44.16 47.36 50.28 52.03 55.09 58.22 60.19 63.32 65.8 | 69.22 71.34 73.52 76.51 78.92 81.1 84.31 86.42 88.75 91.01 93.27 96.55 98.59 100.78 103.03 105.15 107.7 109.81 112 114.26 116.44 118.7 120.96 123.15"
  \once \override Beam.positions = #'(3.6 . 5.9) d( fis g b a fis' \once \override Beam.positions = #'(-4.0 . -3.0) e' d' a d' fis' b' \once \override Beam.positions = #'(-2.6 . -3.2) a' dis' fis' e' bis d' \once \override Beam.positions = #'(4.4 . 3.0) cis' gis b a g e) |
  \once \override Beam.positions = #'(2.8 . 5.3) d( fis g gis a e' \once \override Beam.positions = #'(-4.8 . -3.4) d' fis a cis' d' g'! \once \override Beam.positions = #'(-4.1 . -2.5) fis' a cis' d' fis' b' \once \override Beam.positions = #'(-2.0 . -5.0) a' g' e' cis' a 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.72)) \euterpes-bars "66.93 124.64" \euterpes-places "9.84 12.1 15.52 17.71 19.89 22.37 24.56 26.82 29.07 31.26 33.52 35.85 38.04 41.46 43.65 45.83 48.38 51.52 53.41 55.74 58.29 60.41 62.67 65.07 | 68.28 70.61 73.16 75.71 78.11 80.81 83.07 86.31 88.9 91.01 93.27 96.48 98.81 101.14 103.33 105.58 108.06 110.54 112.65 114.84 117.9 120.3 122.56"
  \once \override Beam.positions = #'(-5.7 . -3.9) fis( g gis b a fis' \once \override Beam.positions = #'(-3.9 . -2.8) e' d' a d' fis' b' \once \override Beam.positions = #'(-2.0 . -4.6) a' gis' e' d' b gis! \once \override Beam.positions = #'(2.7 . 4.3) e d e gis cis' b) |
  \once \override Beam.positions = #'(-4.5 . -1.9) a( cis' e' a' cis'' e'' \once \override Beam.positions = #'(-3.1 . -4.4) a''8)[ r16 a( b a]-\tweak extra-offset #'(1.3 . 2.0) _\markup { \italic "dim. e rit." } gis a gis a b a gis a gis g a g |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.34)) \euterpes-bars "69.59 125.19" \euterpes-places "10.49 12.46 15.59 18 20.11 22.37 24.77 26.96 29.44 31.7 34.17 36.36 38.69 41.61 43.94 46.05 49.04 52.17 54.07 57.06 60.04 62.3 65.36 67.69 | 70.75 72.87 74.98 78.19 80.3 82.49 85.55 87.81 90.14 92.47 94.58 97.5 99.46 101.94 104.35 106.53 108.79 110.69 112.8 115.35 117.24 119.36 121.4 123.73"
  \once \override Beam.positions = #'(-5.6 . -4.0) fis-\tweak extra-offset #'(-0.2 . -1.2) ^\markup { \fontsize #0.6 \italic "a tempo." } g gis b a fis' \once \override Beam.positions = #'(-4.4 . -3.3) e' d' a d' fis' b' a' dis' fis' e' bis d' \once \override Beam.positions = #'(4.5 . 3.1) cis' gis! b a g e) |
  \once \override Beam.positions = #'(3.0 . 5.2) d^( fis g gis a e') \once \override Beam.positions = #'(-5.0 . -3.2) d' fis a cis' d' g'! \once \override Beam.positions = #'(-4.4 . -2.9) fis' a cis' d' fis' b' \once \override Beam.positions = #'(-1.9 . -4.5) a' g' e' cis' a 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  g |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.82)) \euterpes-bars "67.69 124.82" \euterpes-places "10.13 12.53 15.74 18 20.26 22.73 25.21 27.11 29.15 31.62 33.88 36.22 38.47 40.66 44.08 46.42 48.6 50.72 53.19 55.67 57.71 60.77 62.96 65.36 | 69.37 71.19 73.74 76.07 78.33 80.66 82.85 85.11 87.51 89.63 91.96 94.07 96.33 98.81 101.29 103.62 105.88 108.35 110.9 113.09 115.35 117.9 120.67 123.15"
  \once \override Beam.positions = #'(-5.5 . -3.9) fis( g gis b a fis' \once \override Beam.positions = #'(-4.3 . -2.8) e' d' a d' fis' b') \once \override Beam.positions = #'(-1.0 . -2.2) a'( e'') g'!( b') e'( g') \once \override Beam.positions = #'(-4.0 . -4.3) cis'( e') a( ais b cis') |
  \once \override Beam.positions = #'(-4.1 . -4.1) d'( a d' a' d' a) \once \override Beam.positions = #'(-4.0 . -4.0) e'( a e' a' e' a) \once \override Beam.positions = #'(-4.3 . -4.1) fis'( a fis' a' fis' a) \once \override Beam.positions = #'(-4.0 . -4.3) e'( a e' a' e' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.52)) \euterpes-bars "66.64 125.04" \euterpes-places "10.06 12.97 15.16 17.42 19.75 22.22 24.56 26.96 29.22 31.77 33.96 36.43 38.84 40.95 43.57 45.76 48.02 50.64 52.97 55.38 57.71 59.9 62.37 64.85 | 68.5 70.9 73.3 75.56 78.04 80.66 83.94 86.2 88.61 91.01 93.05 95.82 98.15 100.19 102.38 104.86 107.04 109.45 111.78 114.11 116.3 118.56 120.96 123.29"
  \once \override Beam.positions = #'(-5.2 . -5.5) d'( a d a' d' a) \once \override Beam.positions = #'(-5.2 . -5.2) e'( a e a' e' a) \once \override Beam.positions = #'(-4.7 . -4.9) fis'( a fis a' fis' a) \once \override Beam.positions = #'(-5.2 . -5.1) e'( a e a' e' a) |
  \once \override Beam.positions = #'(4.5 . 3.1) d'( d fis b a fis) \once \override Beam.positions = #'(-4.1 . -4.1) e'( d' a) g'( fis' d') \once \override Beam.positions = #'(-1.3 . -0.9) b'( a' fis') e''( d'' a') \once \override Beam.positions = #'(-0.8 . -2.2) g''( fis'' d'' a' fis' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.47)) \euterpes-bars "105.22 123.69" \euterpes-places "9.98 14.35 18.22 22.22 26.16 30.31 34.25 38.18 42.12 45.76 49.99 54.07 57.78 61.5 65.58 69.66 73.6 77.24 81.39 85.47 89.26 93.27 96.84 101.5 | 107.12 112.64 118.16"
  \once \override Beam.positions = #'(-1.9 . -4.5) e''( d'' a' fis' d' a) \once \override Beam.positions = #'(-1.8 . -5.5) b'( a' fis' d' a fis) \once \override Beam.positions = #'(-2.9 . -6.8) g'( fis' d' a fis d) e'( d' a) g'( fis' d') |
  \partial 1 d''4 r r2 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
