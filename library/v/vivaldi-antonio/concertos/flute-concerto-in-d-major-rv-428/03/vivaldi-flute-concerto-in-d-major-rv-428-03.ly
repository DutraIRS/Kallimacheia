\version "2.26.0"

% Antonio Vivaldi, Concerto for Flute and String Orchestra, Op. 10, No. 3, RV 428, third movement, Allegro, printed pages 10 to 17.
% Places are the print's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-separator =
#(define-void-function (place) (string?)
   "Euterpes' own: how far right and up of its usual place the sign over the line beginning here stands, in staff spaces, or none. LilyPond does nothing."
   #t)
% euterpes-commands: end

#(set-global-staff-size 20)

\paper {
  paper-width = 254.00\mm
  paper-height = 330.20\mm
  left-margin = 29.78\mm
  right-margin = 22.01\mm
  top-margin = 10\mm
  bottom-margin = 40\mm
  indent = 9.75\mm
  short-indent = 0\mm
  ragged-right = ##f
  system-separator-markup = \markup \center-align \vcenter \combine \beam #2.6 #0.55 #0.55 \raise #0.9 \beam #2.6 #0.55 #0.55
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 10
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

flute = \fixed c' {
  \autoBreaksOff \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 6.35) (alignment-distances . (6.17 5.69 6.46 6.32 8.13 8.65)))
  \euterpes-bars "29.26 48.54 67.89 86.53 108.52"
  \euterpes-places "10.36 14.46 17.48 19.56 21.61 23.67 25.62 27.65 | 31.18 34.07 37.07 40.04 43.13 46.19 | 50.65 53.53 56.55 59.57 62.54 65.63 | 70.39 71.81 73.31 75.62 77.34 78.81 81.3 82.82 84.46 | 88.52 90.31 91.9 94.31 97.36 99.42 101.24 103.13 105.13 107.01"
  \once \override MultiMeasureRest.extra-offset = #'(-0.8 . 0) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-42.13 . 9.93) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "10"
  % facsimile only: end
  R1*3/4-\tweak extra-offset #'(-12.68 . 0.71) ^\markup \bold \fontsize #3 "Allegro" |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override Beam.positions = #'(-2.1 . -0.9) e'16-\tweak extra-offset #'(-1.51 . 0.38) \f fis'16 g'8 e'16 fis'16 g'8 e'16 fis'16 g'8 |
  \once \override Beam.positions = #'(-1.2 . -0.1) fis'16 g'16 a'8 a'4-\tweak extra-offset #'(0.06 . 0.37) \trill \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  % page 10, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.81) (Y-offset . 59.41) (alignment-distances . (5.93 5.93 5.93 5.9 8.19 8.62)))
  \euterpes-separator "none"
  \euterpes-bars "27.28 48.49 70.06 93.84 112.48"
  \euterpes-places "8.35 11.56 14.8 18.01 21.22 24.53 | 29.48 32.69 35.95 39.19 42.4 45.75 | 51.05 52.66 54.47 57.49 59.23 61.04 63.81 65.67 67.48 | 71.88 73.67 75.4 78.13 81.37 83.49 85.69 87.81 89.91 92.11 | 95.98 99.09 102.06 104.95 108.34"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override Beam.positions = #'(-2.1 . -1) e'16 fis'16 g'8 \once \override Beam.positions = #'(-2.1 . -1.1) e'16 fis'16 g'8 \once \override Beam.positions = #'(-2.1 . -0.9) e'16 fis'16 g'8 |
  \once \override Beam.positions = #'(-2 . -0.9) e'16 fis'16 g'8 g'4-\tweak extra-offset #'(0.27 . 0.3) \trill \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  % page 10, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.09) (Y-offset . 109.43) (alignment-distances . (5.93 6.02 6.75 6.73 8.09 8.55)))
  \euterpes-separator "1.14 -0.35"
  \euterpes-bars "23.49 43.99 61.63 81.55 96.46 112.55"
  \euterpes-places "8.42 9.66 11.21 13.45 15.02 16.59 18.6 20.24 21.81 | 25.59 27.07 28.66 30.91 33.67 35.5 37.34 39.12 40.9 42.69 | 46 48.65 51.33 54.06 56.81 59.43 | 63.53 64.93 66.4 68.77 71.38 73.2 75.07 76.78 78.44 80.23 | 83.64 86.44 89.15 93.03 | 98.54 100.9 103.13 105.59 107.95 110.25"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-1.2 . -0.3) fis'16 g'16 a'8 \once \override Beam.positions = #'(-1.2 . -0.2) fis'16 g'16 a'8 \once \override Beam.positions = #'(-1.2 . -0.2) fis'16 g'16 a'8 |
  \once \override Beam.positions = #'(-1.1 . -0.3) fis'16 g'16 a'8 a'4-\tweak extra-offset #'(0.2 . 0.09) \trill \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override Beam.positions = #'(-1.2 . -0.2) fis'16 g'16 a'8 a'4-\tweak extra-offset #'(0.2 . 0.02) \trill \once \override Rest.extra-offset = #'(-0.4 . 0) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1*3/4 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.28 . 0.09) \mark \markup \bold \fontsize #0.5 "I" a'4-\tweak extra-offset #'(-0.71 . 1.21) \p \once \override Dots.extra-offset = #'(0.4 . 0.1) fis'4.-\tweak extra-offset #'(0.2 . 0.66) \trill g'8 |
  % page 11, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.17) (Y-offset . 4.58) (alignment-distances . (6.09 5.9 5.85 6.18 8.17 8.46)))
  \euterpes-bars "21.88 37.44 52.8 67.27 81.96 96.84 112.67"
  \euterpes-places "8.43 10.74 13.11 15.33 17.45 19.96 | 24.07 26.29 28.66 30.88 33.24 35.56 | 39.89 42.13 44.67 46.91 49.63 | 54.7 56.95 59.03 61.2 63.38 65.69 | 69.46 71.59 73.76 76.03 78.15 80.32 | 84.27 86.43 88.63 90.76 92.95 95.15 | 99.55 101.76 104.05 106.11 108.41 110.55"
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(151.75 . 6.58) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "11"
  % facsimile only: end
  a'4 \once \override Dots.extra-offset = #'(0.4 . -0.1) fis'4.-\tweak extra-offset #'(0.28 . 0.57) \trill g'8 |
  \shape #'((0.51 . -0.37) (0.46 . -0.11) (0.17 . 0.21) (0.56 . 0.09)) Slur a'8( fis'8) \shape #'((0.18 . -0.23) (0.49 . -0.23) (0.51 . 0.21) (0.98 . -1.48)) Slur e'8( d'8) \shape #'((0.2 . -0.06) (0.45 . 0.09) (0.07 . -0.2) (0.1 . -0.15)) Slur a'8( b'8) |
  cis'2-\tweak extra-offset #'(0.57 . 0.28) \trill d'4 |
  a'4-\tweak extra-offset #'(0 . 0) \pp \once \override Dots.extra-offset = #'(0.3 . 0) fis'4.-\tweak extra-offset #'(0.21 . 0.78) \trill g'8 |
  a'4 \once \override Dots.extra-offset = #'(0.6 . -0.1) fis'4.-\tweak extra-offset #'(0.14 . 0.64) \trill g'8 |
  \shape #'((0.49 . -0.11) (0.53 . 0.07) (0.58 . 0.25) (0.6 . 0.06)) Slur \once \override Beam.positions = #'(-1.9 . -2.1) a'8( fis'8) \shape #'((0.37 . -0.04) (0.57 . -0.04) (0.49 . 0.11) (0.84 . -0.73)) Slur e'8( d'8) \shape #'((0.04 . -0.13) (0.18 . -0) (-0.27 . -0.34) (-0.35 . 0.06)) Slur a'8( b'8) |
  \shape #'((-0.15 . 0.15) (-0.2 . 0.1) (-0.5 . 0.15) (-0.85 . 0)) Slur \acciaccatura d'8 \once \override Dots.extra-offset = #'(0.5 . -0.1) cis'2.-\tweak extra-offset #'(0.36 . -0.24) \trill |
  % page 11, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.1) (Y-offset . 56.10) (alignment-distances . (6.2 5.76 5.74 6.24 8.14 8.45)))
  \euterpes-separator "-1.02 -0.33"
  \euterpes-bars "36.83 58.68 89.22 112.55"
  \euterpes-places "8.41 10.79 13.13 15.55 17.96 20.3 22.65 25.06 27.57 30.03 32.45 34.72 | 39.12 43.51 45.92 50.17 52.58 56.64 | 60.81 63.11 65.62 67.99 70.45 72.96 75.33 77.65 80.06 82.43 84.84 87.16 | 91.59 95.22 98.8 102.22 105.8 109.23"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) a'8-\tweak extra-offset #'(-0.1 . 0.3) -.-\tweak extra-offset #'(-0.84 . 0.35) \p a'8-\tweak extra-offset #'(0.1 . 0.1) -. a'8-. a'8-\tweak extra-offset #'(0.1 . 0.3) -. a'8-\tweak extra-offset #'(0.1 . 0.4) -. a'8-\tweak extra-offset #'(0.1 . 0.4) -. |
  \once \override Beam.positions = #'(0 . -2.4) d''8.[ a'16 \once \override Dots.extra-offset = #'(0.3 . 0) d''8. fis'16 \once \override Dots.extra-offset = #'(0.4 . 0) d''8. d'16] |
  \once \override Beam.positions = #'(0 . -0.2) d''16 a'16 b'16 cis''16 d''16 a'16 b'16 cis''16 d''16 \once \override Accidental.extra-offset = #'(-0.5 . 0) c''16 b'16 a'16 |
  b'4-\tweak extra-offset #'(0.14 . 0.07) \trill \once \override Rest.extra-offset = #'(-0.3 . 0) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 11, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.17) (Y-offset . 107.68) (alignment-distances . (6.51 5.83 5.86 5.85 8.22 8.5)))
  \euterpes-separator "-0.88 -0.12"
  \euterpes-bars "36.9 58.68 89.34 112.62"
  \euterpes-places "8.46 10.89 13.3 15.64 18.13 20.37 22.86 25.3 27.74 30.15 32.52 34.88 | 39.3 43.58 46.14 50.24 52.66 56.76 | 60.91 63.38 65.69 68.2 70.52 73.03 75.54 77.81 80.08 82.59 84.82 87.37 | 91.68 95.34 98.72 102.2 105.87 109.3"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.2) b'8-. b'8-\tweak extra-offset #'(0.1 . 0.3) -. b'8-. b'8-\tweak extra-offset #'(0.1 . 0.2) -. b'8-\tweak extra-offset #'(-0.1 . 0.3) -. b'8-\tweak extra-offset #'(-0.1 . 0.3) -. |
  \once \override Beam.positions = #'(0.1 . -2.2) \once \override Dots.extra-offset = #'(0.5 . -0.5) e''8.[ b'16 \once \override Dots.extra-offset = #'(0.6 . -0.5) e''8. \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis'16 \once \override Dots.extra-offset = #'(0.8 . -0.4) e''8. e'16] |
  e''16 b'16 cis''16 d''16 e''16 b'16 cis''16 d''16 e''16 d''16 cis''16 b'16 |
  cis''4-\tweak extra-offset #'(0.14 . 0.42) \trill \once \override Rest.extra-offset = #'(0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 12, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 4.92) (alignment-distances . (6.23 5.6 5.53 5.57 8.07 8.33)))
  \euterpes-bars "33.02 59.8 85.79 112.26"
  \euterpes-places "8.4 10.52 12.63 14.73 16.92 18.93 20.88 23.03 25.08 27.19 29.26 31.39 | 35.37 37.57 39.55 41.62 43.8 45.82 47.95 49.98 52.1 54.13 56.21 58.38 | 62 64.13 66.08 68.18 70.14 72.14 74.15 76.34 78.2 80.3 82.31 84.31 | 88.1 90.1 92.06 94.21 96.12 98.27 100.27 102.42 104.35 106.38 108.34 110.53"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Score.RehearsalMark.extra-offset = #'(-0.84 . -0.63) \mark \markup \bold \fontsize #0.5 "K" \once \override Beam.positions = #'(0.1 . 0.2) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-12.34 . 9.5) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "12"
  % facsimile only: end
  cis''16-\tweak extra-offset #'(-0.11 . 0.28) \p d''16 e''16 d''16 cis''16 d''16 cis''16 d''16 cis''16 d''16 e''16 cis''16 |
  \once \override Beam.positions = #'(0 . 0.1) b'16 cis''16 d''16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 d''16 b'16 |
  a'16 b'16 cis''16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 cis''16 a'16 |
  \once \override Beam.positions = #'(-1.1 . -0.3) \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis'16 a'16 b'16 a'16 gis'16 a'16 gis'16 a'16 gis'16 a'16 b'16 gis'16 |
  % page 12, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.02) (Y-offset . 56.68) (alignment-distances . (5.98 5.9 5.59 5.55 8.2 8.26)))
  \euterpes-separator "-0.88 -0.11"
  \euterpes-bars "35.35 64.63 93.84 112.26"
  \euterpes-places "8.43 10.79 12.99 15.28 17.65 19.87 22.14 24.5 26.7 29 31.27 33.58 | 37.42 39.79 42.01 44.3 46.53 48.79 51.14 53.55 55.72 58.11 60.34 62.58 | 66.65 68.88 71.1 73.47 75.69 77.96 80.23 82.55 84.77 87.14 89.26 91.77 | 96.29 99.6 103.18 107.96"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 a'16 gis'16 fis'16 gis'16 fis'16 gis'16 fis'16 gis'16 a'16 fis'16 |
  e'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  r16 e'16 fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 \once \override Beam.positions = #'(-2 . -1.9) a'16 e'16 a'16 b'16 cis''16 a'16 cis''16 d''16 |
  e''8 a'8 cis''4 b'4-\tweak extra-offset #'(0.28 . 0.63) \trill |
  % page 12, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.02) (Y-offset . 106.53) (alignment-distances . (6.71 6.23 6.71 6.47 8.26 9.21)))
  \euterpes-separator "-0.74 -0.15"
  \euterpes-bars "28.42 48.78 71.06 91.81 112.43"
  \euterpes-places "8.38 12.84 16.07 18.09 20.21 22.38 24.54 26.68 | 30.66 33.73 36.93 39.88 43.05 46.19 | 51.1 55.24 58.26 60.39 62.56 64.68 67.47 69.41 | 73.54 76.71 79.75 82.73 85.85 89.02 | 94.38 97.65 100.75 103.65 106.84 109.93"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Score.RehearsalMark.extra-offset = #'(-0.56 . -0.42) \mark \markup \bold \fontsize #0.5 "L" a'4-\tweak extra-offset #'(-0.51 . 0.35) \f \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  a'8 a'8 a'8 a'8 a'8 a'8 |
  % page 13, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.29) (Y-offset . 6.22) (alignment-distances . (5.87 5.95 5.86 5.97 8.14 8.37)))
  \euterpes-bars "29.54 47.75 69.96 87.93 111.79"
  \euterpes-places "8.41 11.59 13.38 15.21 17.1 18.93 20.82 22.75 24.58 26.46 28.35 | 31.54 34.43 37.18 40.08 42.71 45.49 | 49.79 52.69 54.62 56.26 58.05 59.83 61.57 63.41 65.29 67.12 68.77 | 71.96 74.95 77.48 80.26 82.96 85.72 | 90.11 93.05 94.79 97.21 98.9 100.69 102.38 104.26 106.09 107.78 109.76"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override Beam.positions = #'(-1 . -1.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(150.75 . 8.45) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "13"
  % facsimile only: end
  a'8 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis'16 a'16 \once \override Beam.positions = #'(-0.1 . -1.1) b'16 a'16 gis'16 fis'16 \once \override Beam.positions = #'(-0.1 . -1.1) b'16 a'16 gis'16 fis'16 |
  gis'8 gis'8 gis'8 gis'8 gis'8 gis'8 |
  \once \override Beam.positions = #'(-1.1 . -1.1) gis'8 fis'16 gis'16 \once \override Beam.positions = #'(-0.9 . -2.2) a'16 gis'16 fis'16 e'16 \once \override Beam.positions = #'(-0.8 . -1.9) a'16 gis'16 fis'16 e'16 |
  fis'8 fis'8 fis'8 fis'8 fis'8 fis'8 |
  fis'8 e'16 fis'16 \once \override Beam.positions = #'(-1 . -2.2) \once \override Accidental.extra-offset = #'(-0.3 . 0) gis'16 fis'16 e'16 d'16 gis'16 fis'16 e'16 d'16 |
  % page 13, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.14) (Y-offset . 55.64) (alignment-distances . (5.84 5.78 5.86 5.83 8.19 8.71)))
  \euterpes-separator "-0.55 0.2"
  \euterpes-bars "24.33 46.68 65.41 88.55 111.69"
  \euterpes-places "8.47 11.2 14.05 16.71 19.29 21.92 | 26.4 29.12 30.81 32.69 34.62 36.27 38.1 39.98 41.77 43.51 45.44 | 48.87 51.67 54.57 57.32 60.22 63.07 | 67.46 70.36 72.24 74.08 75.96 77.89 79.73 81.56 83.44 85.28 87.11 | 90.81 94.87 98.92 100.96 103.1 105.25 107.42 109.52"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) e'8 e'8 e'8 e'8 e'8 e'8 |
  \once \override Beam.positions = #'(-1.9 . -2) e'8 d'16 e'16 \once \override Beam.positions = #'(-1.3 . -2.8) fis'16 e'16 d'16 cis'16 \once \override Beam.positions = #'(-1.2 . -2.8) fis'16 e'16 d'16 cis'16 |
  \once \override Beam.positions = #'(-2.2 . -2.3) d'8 d'8 d'8 d'8 d'8 d'8 |
  d'8 cis'16 d'16 \once \override Beam.positions = #'(-2 . -3.1) e'16 d'16 cis'16 b16 e'16 d'16 cis'16 b16 |
  \once \override Score.RehearsalMark.extra-offset = #'(0.14 . 0) \mark \markup \bold \fontsize #0.5 "M" \once \override Stem.length = #6.4 cis'4 \once \override Rest.extra-offset = #'(0.9 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  % page 13, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.02) (Y-offset . 108.76) (alignment-distances . (5.83 5.81 6.74 6.27 8.1 9.2)))
  \euterpes-separator "-0.17 0.36"
  \euterpes-bars "32.66 62.75 89.53 111.67"
  \euterpes-places "8.34 12.49 16.53 20.69 24.75 28.88 | 35.36 41.23 45.21 48.26 51.35 54.23 57.26 60.11 | 65.5 69.59 73.54 77.67 81.75 85.81 | 92.28 96.43 100.67 106.26"
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  % page 14, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.12) (Y-offset . 6.09) (alignment-distances . (6.34 6.79 6.92 5.82 7.97 8.34)))
  \euterpes-bars "37.78 59.7 90.05 112.33"
  \euterpes-places "8.28 10.89 13.3 15.86 18.3 20.88 23.2 26 28.13 30.83 33.05 35.9 | 39.74 43.29 46.72 50.05 53.48 56.86 | 61.76 64.29 66.51 68.88 71.39 73.76 76.17 78.78 80.9 83.37 85.73 88.2 | 92.44 95.88 99.11 102.64 106.26 109.4"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-2.1 . -0.8) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-12.33 . 9.42) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "14"
  % facsimile only: end
  e'16-\tweak extra-offset #'(-0.06 . -0.4) \p a'16 cis''16 a'16 \once \override Beam.positions = #'(-2.1 . -0.7) e'16 a'16 cis''16 a'16 \once \override Beam.positions = #'(-1.9 . -0.9) e'16 a'16 cis''16 a'16 |
  \once \override Beam.positions = #'(-1.3 . -0.9) e'8 a'8 cis''8 e''8 cis''8 a'8 |
  \once \override Beam.positions = #'(-2.1 . -1) e'16 a'16 cis''16 a'16 \once \override Beam.positions = #'(-2.1 . -0.8) e'16 a'16 cis''16 a'16 \once \override Beam.positions = #'(-2.2 . -0.7) e'16 a'16 cis''16 a'16 |
  \once \override Beam.positions = #'(-1.4 . -0.9) e'8 a'8 cis''8 e''8 cis''8 a'8 |
  % page 14, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.07) (Y-offset . 59.34) (alignment-distances . (6.33 5.83 5.88 5.9 8.02 8.05)))
  \euterpes-separator "-0.79 0.08"
  \euterpes-bars "31.95 50.44 75.79 93.93 112.21"
  \euterpes-places "8.14 10.21 12.24 14.22 16.3 18.28 20.31 22.33 24.36 26.29 28.32 30.35 | 33.78 36.68 39.33 42.28 44.98 47.83 | 52.18 54.11 56.18 58.02 60.29 62.17 64.15 66.08 68.16 70.24 72.22 74.24 | 77.58 80.33 83.18 86.07 88.78 91.53 | 95.88 98.63 101.31 104.33 107.13 110.07"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2.1 . -1) e'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 b'16 gis'16 \once \override Beam.positions = #'(-2.1 . -0.9) e'16 gis'16 b'16 gis'16 \once \override Beam.positions = #'(-2 . -0.8) e'16 gis'16 b'16 gis'16 |
  \once \override Beam.positions = #'(-1.2 . -0.9) e'8 \once \override Accidental.extra-offset = #'(-0.3 . 0) gis'8 b'8 e''8 b'8 gis'8 |
  \once \override Beam.positions = #'(-2.1 . -0.7) e'16 \once \override Accidental.extra-offset = #'(-0.3 . 0) gis'16 b'16 gis'16 \once \override Beam.positions = #'(-2 . -0.7) e'16 gis'16 b'16 gis'16 \once \override Beam.positions = #'(-2.1 . -1) e'16 gis'16 b'16 gis'16 |
  \once \override Beam.positions = #'(-1.2 . -0.9) e'8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'8 b'8 e''8 b'8 gis'8 |
  cis''4 a'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  % page 14, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.17) (Y-offset . 109.52) (alignment-distances . (5.76 5.92 5.84 5.93 8 8.07)))
  \euterpes-separator "-0.95 -0.73"
  \euterpes-bars "30.64 59.94 84.22 112.29"
  \euterpes-places "8.3 11.52 13.79 16.27 19.82 22.14 24.46 29 | 32.66 34.89 37.3 39.67 41.87 44.31 46.48 49.14 51.26 53.58 55.85 58.02 | 62.03 65.38 67.68 70.04 73.5 75.84 78.21 82.36 | 86.33 88.39 90.47 92.79 95.08 97.28 99.5 101.67 103.87 106.07 108.38 110.56"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Score.RehearsalMark.extra-offset = #'(-0.78 . 0.07) \mark \markup \bold \fontsize #0.5 "N" \once \override Beam.positions = #'(-1.9 . -2) e'8.[ a'16 \once \override Dots.extra-offset = #'(0.3 . -0.2) e'8. a'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) e'8. a'16] |
  \once \override Beam.positions = #'(-2.2 . -0.4) e'16 fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 a'16 \once \override Beam.positions = #'(-2.2 . -0.3) e'16 fis'16 gis'16 a'16 \once \override Beam.positions = #'(-2 . -0.4) e'16 fis'16 gis'16 a'16 |
  \once \override Beam.positions = #'(-1.1 . -1.1) \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8.[ a'16 \once \override Dots.extra-offset = #'(0.1 . 0) fis'8. a'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) fis'8. a'16] |
  \once \override Beam.positions = #'(-1.2 . 0.1) fis'16 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis'16 a'16 b'16 \once \override Beam.positions = #'(-1.1 . 0) fis'16 gis'16 a'16 b'16 \once \override Beam.positions = #'(-1.2 . 0.1) fis'16 gis'16 a'16 b'16 |
  % page 15, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.21) (Y-offset . 6.36) (alignment-distances . (5.72 5.71 5.56 5.51 8.21 8.09)))
  \euterpes-bars "30.16 58.58 82.51 111.86"
  \euterpes-places "8.35 12.04 14.17 16.39 19.82 21.89 24.16 28.56 | 32.65 34.74 37.01 39.23 41.4 43.53 45.8 47.83 50.14 52.32 54.54 56.76 | 60.38 63.95 66.27 68.49 71.87 74.05 76.32 80.71 | 84.82 86.99 89.21 91.48 93.8 96.12 98.38 100.65 102.9 105.19 107.46 109.68"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-1 . -1.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(150.94 . 9.65) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "15"
  % facsimile only: end
  gis'8.[ b'16 \once \override Dots.extra-offset = #'(0.2 . 0) gis'8. b'16 \once \override Dots.extra-offset = #'(0.3 . 0.1) gis'8. b'16] |
  \once \override Beam.positions = #'(-0.9 . 0.2) \once \override Accidental.extra-offset = #'(-0.5 . -0.1) gis'16 a'16 b'16 cis''16 \once \override Beam.positions = #'(-1 . 0.2) gis'16 a'16 b'16 cis''16 \once \override Beam.positions = #'(-1.1 . 0.1) gis'16 a'16 b'16 cis''16 |
  \once \override Beam.positions = #'(0.1 . -0) \once \override Dots.extra-offset = #'(0.8 . -0.5) a'8.[ cis''16 \once \override Dots.extra-offset = #'(0.6 . -0.4) a'8. cis''16 \once \override Dots.extra-offset = #'(0.6 . -0.4) a'8. cis''16] |
  a'16 b'16 cis''16 d''16 a'16 b'16 cis''16 d''16 a'16 b'16 cis''16 d''16 |
  % page 15, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 55.59) (alignment-distances . (6.46 6.77 5.81 5.51 8.22 8.14)))
  \euterpes-separator "-0.71 -0.54"
  \euterpes-bars "25.54 48.51 67.72 89.96 111.86"
  \euterpes-places "8.33 11.06 12.8 14.56 17.41 19.22 20.93 24.1 | 27.9 29.41 31.19 32.93 34.72 36.46 38.1 39.79 41.77 43.31 45.1 46.89 | 50.61 52.97 54.83 56.52 59.27 61.06 62.78 65.31 | 69.7 71.37 73.18 74.97 76.61 78.35 80.04 81.75 83.34 85.18 86.87 88.56 | 92.01 93.68 95.27 96.99 98.68 100.22 101.91 103.63 105.32 106.96 108.5 110.29"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0 . -0.1) b'8.[ d''16 \once \override Dots.extra-offset = #'(-0.1 . -0.1) b'8. d''16 \once \override Dots.extra-offset = #'(0.2 . -0.1) b'8. d''16] |
  \once \override Beam.positions = #'(0 . 0.2) b'16 cis''16 d''16 e''16 b'16 cis''16 d''16 e''16 \once \override Beam.positions = #'(0.1 . 0.1) b'16 cis''16 d''16 e''16 |
  cis''4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \shape #'((0.45 . 0.23) (4.58 . 0.18) (-4.6 . 0.53) (-0.48 . -0.15)) Tie cis''2~-\tweak extra-offset #'(0 . -0.14) \trill cis''16 d''16 cis''16 d''16 |
  \shape #'((0.67 . 0.2) (2.86 . 0.13) (-2.27 . 0.56) (-0.08 . -0.22)) Tie a'2~-\tweak extra-offset #'(0.09 . -0.11) \trill a'16 b'16 a'16 b'16 |
  % page 15, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.14) (Y-offset . 107.90) (alignment-distances . (6.38 5.69 5.67 5.67 8.43 8.62)))
  \euterpes-separator "-0.74 -0.3"
  \euterpes-bars "30.02 53.73 75.22 88.43 112"
  \euterpes-places "8.28 10.26 12.05 13.84 15.65 17.48 19.37 21.15 22.94 24.87 26.7 28.73 | 31.9 33.83 35.64 37.4 39.31 41.24 43.03 44.81 46.7 48.53 50.32 52.1 | 55.86 58.48 60.36 62.58 65.48 67.41 69.15 71.95 73.79 | 77.6 81.27 85.14 | 90.56 93.63 95.71 97.79 101.02 103 105.08 108.22 110.39"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \shape #'((-0.77 . 0.47) (4.02 . 0.7) (-4.61 . 1.11) (0.18 . 0.19)) Tie e'2~-\tweak extra-offset #'(0 . 0.42) \trill e'16 fis'16 e'16 fis'16 |
  \shape #'((-0.21 . 0.07) (4.6 . 0.35) (-5.3 . 1) (-0.49 . -0.3)) Tie cis'2~-\tweak extra-offset #'(0.28 . 0.14) \trill cis'16 d'16 cis'16 d'16 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.07 . -0.07) \mark \markup \bold \fontsize #0.5 "O" \once \override Beam.positions = #'(2.5 . 3) a8 a16 b16 \once \override Beam.positions = #'(-2.9 . -2.6) cis'8 cis'16 d'16 e'8 e'16 fis'16 |
  g'4 fis'4 e'4 |
  d'8 b16 cis'16 d'8 d'16 e'16 \once \override Beam.positions = #'(-1.2 . -0.1) fis'8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 \once \override Accidental.extra-offset = #'(-0.3 . 0) ais'16 |
  % page 16, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.1) (Y-offset . 4.78) (alignment-distances . (5.86 5.83 6.38 5.91 8.18 8.55)))
  \euterpes-bars "17.9 37.71 52.92 73.06 91.79 112.55"
  \euterpes-places "8.64 12.17 15.64 | 19.78 22.5 24.24 25.93 28.63 30.28 31.92 34.62 36.75 | 39.49 42.15 44.49 48.26 50.84 | 54.81 59 62.02 63.93 65.83 67.72 69.61 71.61 | 74.99 77.84 80.66 83.44 86.4 89.26 | 93.71 97.85 100.85 102.76 104.71 106.73 108.65 110.62"
  \once \override Staff.KeySignature.extra-offset = #'(0.6 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-11.98 . 8.58) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "16"
  % facsimile only: end
  b'4 \once \override Accidental.extra-offset = #'(-0.6 . 0.1) a'!4 \once \override Accidental.extra-offset = #'(-0.5 . 0.1) g'!4 |
  \once \override Beam.positions = #'(-3 . -3.2) fis'8 b16 cis'16 d'8 d'16 e'16 \once \override Beam.positions = #'(-1.1 . -0.3) fis'8 \once \override Accidental.extra-offset = #'(-0.3 . 0) gis'16 \once \override Accidental.extra-offset = #'(-0.3 . 0) ais'16 |
  \once \override Beam.positions = #'(-2.2 . -3.1) b'8 b8 d'4 \once \override Beam.positions = #'(-2.5 . -3) cis'8-\tweak extra-offset #'(0.43 . 0.14) \trill b8 |
  \once \override Score.RehearsalMark.extra-offset = #'(0.32 . -0.14) \mark \markup \bold \fontsize #0.5 "P" \once \override Stem.length = #5.1 b4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 |
  R1*3/4 |
  R1*3/4 |
  % page 16, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.07) (Y-offset . 57.44) (alignment-distances . (5.88 5.83 6.57 5.91 8.19 8.77)))
  \euterpes-separator "-1.12 -0.01"
  \euterpes-bars "22.88 49.47 68.72 87.65 112.48"
  \euterpes-places "8.45 11.71 14.75 19.19 | 24.89 27.04 29.04 31.12 33.21 35.25 37.34 39.4 41.55 43.56 45.67 47.73 | 51.89 54.59 57.29 60.04 61.54 63.26 65.98 67.43 | 70.93 73.52 76.27 78.88 80.28 82.09 84.91 86.27 | 89.96 91.77 93.65 95.54 97.47 99.35 101.24 103.21 105.03 106.93 108.82 110.85"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  \shape #'((-0.35 . -0.04) (0.24 . 0.93) (-0.09 . 0.81) (0.49 . -0.13)) Tie a'4~-\tweak extra-offset #'(-1.31 . 0.32) \p \once \override Beam.positions = #'(-0 . -0) \once \override Dots.extra-offset = #'(0.3 . -0.3) a'8. d''16 \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.6 . -0.3) a'8. d''16 |
  \shape #'((-0.28 . 0.03) (0.28 . 0.88) (-0.05 . 0.83) (0.51 . 0.01)) Tie a'4~ \once \override Beam.positions = #'(0 . 0.1) \once \override Dots.extra-offset = #'(0.5 . -0.3) a'8.[ d''16 \once \override Dots.extra-offset = #'(0.8 . -0.5) a'8. d''16] |
  a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 \once \override Accidental.extra-offset = #'(-0.3 . 0.2) c''16 |
  % page 16, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.05) (Y-offset . 106.95) (alignment-distances . (5.88 5.83 5.88 6.36 8.49 8.43)))
  \euterpes-separator "-0.76 -0.09"
  \euterpes-bars "28.35 48.56 68.98 93.19 112.62"
  \euterpes-places "8.45 12.02 15.26 18.68 22.06 25.5 | 30.59 33.41 36.5 39.4 40.8 42.88 45.87 47.22 | 50.92 53.74 56.69 59.73 60.89 63.02 65.91 67.31 | 70.86 72.77 74.75 76.49 78.32 80.3 82.23 84.07 85.98 87.88 89.81 91.55 | 95.36 99.95 102.71 105.65 107.54 109.47 111.35"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) b'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \shape #'((-0.35 . 0.2) (0.26 . 1.18) (0.3 . 1.01) (0.91 . 0.09)) Tie b'4~ \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.3 . 0) b'8.[ e''16 \once \override Dots.extra-offset = #'(0.3 . 0) b'8. e''16] |
  \shape #'((-0.42 . 0.35) (0.97 . 0.91) (-0.61 . 0.93) (0.77 . 0.12)) Tie b'4~ \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) b'8.[ e''16 b'8. e''16] |
  b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 d''16 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.28 . 0.22) \mark \markup \bold \fontsize #0.5 "Q" cis''4 r8 a'8 b'16 a'16 b'16 a'16 |
  % page 17, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.07) (Y-offset . 5.98) (alignment-distances . (5.74 5.81 5.79 5.73 8.3 8.36)))
  \euterpes-bars "30.4 54.54 70.27 91.12 112.09"
  \euterpes-places "8.26 10.31 12.29 14.12 16.01 17.89 19.77 21.51 23.54 25.38 27.35 29.14 | 32.4 34.41 36.29 38.08 40.15 41.94 43.77 45.66 47.59 49.57 51.4 53.19 | 56.47 59.42 61.96 66.46 | 72.39 76.31 78.59 80.52 82.31 84.24 86.12 87.91 89.94 | 93.24 97.25 99.55 101.38 103.27 105.1 106.98 108.92 110.7"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(151.93 . 8.95) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "17"
  % facsimile only: end
  d''16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 |
  d''16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 |
  \once \override Beam.positions = #'(-0.5 . -2.3) d''8 d'8 fis'4 e'4-\tweak extra-offset #'(0.56 . 0.77) \trill |
  d'4 \once \override Rest.extra-offset = #'(0.6 . -0.1) r16 \once \override Beam.positions = #'(-2.1 . -2) e'16 d'16 e'16 \once \override Beam.positions = #'(-2.2 . -2.1) d'16 e'16 d'16 e'16 |
  d'4-\tweak extra-offset #'(0.43 . 0.14) \trill \once \override Rest.extra-offset = #'(0.6 . -0.1) r16 \once \override Beam.positions = #'(-1.1 . -1) g'16 fis'16 g'16 fis'16 g'16 fis'16 g'16 |
  % page 17, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.1) (Y-offset . 56.36) (alignment-distances . (5.72 5.74 5.68 5.71 8.34 8.5)))
  \euterpes-separator "-0.69 0.12"
  \euterpes-bars "27.07 45.87 71.13 96.46 112.17"
  \euterpes-places "8.16 12.35 14.44 16.17 18.15 20.04 21.97 23.85 25.59 | 29.07 33.29 36.12 38.77 40.66 42.49 44.42 | 47.66 49.59 51.62 53.5 55.67 57.56 59.59 61.52 63.64 65.62 67.55 69.44 | 73.06 75.09 76.97 78.95 80.98 83.01 84.98 86.92 88.95 90.93 93 94.93 | 98.62 101.5 104.51 108.63"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis'4-\tweak extra-offset #'(0.29 . 0.28) \trill \once \override Rest.extra-offset = #'(0.2 . -0.1) r16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 |
  a'4-\tweak extra-offset #'(0.21 . 0.35) \trill r8 a'8 b'16 a'16 b'16 a'16 |
  d''16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 |
  d''16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'16 |
  \once \override Beam.positions = #'(-1.1 . -2.3) d''8 d'8 fis'4-\tweak extra-offset #'(-4.39 . 1.52) ^\markup \bold \italic \fontsize #-1.9 "[Cad. ad lib.]" e'4-\tweak extra-offset #'(0.4 . 0.93) \trill |
  % page 17, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.17) (Y-offset . 108.55) (alignment-distances . (5.78 6.22 6.71 6.55 8.41 9.26)))
  \euterpes-separator "-0.79 0.13"
  \euterpes-bars "26.14 45.32 64.25 83.17 102.14 111.64"
  \euterpes-places "8.23 12.4 15.31 17.31 19.19 21.19 23.05 24.87 | 28.13 31.15 34.11 36.88 39.86 42.83 | 47.37 50.19 53.09 55.93 58.88 61.73 | 66.18 69.07 71.98 74.85 77.89 80.8 | 85.1 88.1 90.93 93.8 96.72 99.58 | 106.92"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'4 r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 \bar "|."
}

violinOne = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d'4-\tweak extra-offset #'(-0.56 . 0.35) \f-\tweak extra-offset #'(-0.49 . 0.29) ^\markup \bold "Tutti" r8 \once \override Beam.positions = #'(-2.9 . -3.2) cis'16 b16 a16 g16 fis16 e16 |
  d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  << { \once \override NoteColumn.force-hshift = #-1.65 a4-\tweak extra-offset #'(0.92 . -0.43) \f-\tweak extra-offset #'(1.83 . -0.07) ^\markup \bold "Solo" s2 } \\ { \shape #'((-0.21 . 0) (0.21 . 0.31) (0.38 . 0.16) (0.49 . -0.3)) Slur \once \override Beam.positions = #'(-3 . -2) cis'16^( d'16) e'8 \shape #'((0 . 0.12) (0.36 . 0.45) (0.36 . 0.14) (0.42 . -0.43)) Slur \once \override Beam.positions = #'(-2.9 . -1.9) cis'16^( d'16) e'8 \shape #'((0 . 0.3) (0.38 . 0.33) (0.48 . 0.22) (0.56 . -0.41)) Slur \once \override Beam.positions = #'(-2.9 . -1.9) cis'16^( d'16) e'8 } >> |
  \shape #'((0 . 0.07) (-0.13 . 0.11) (0.12 . 0.04) (-0.17 . 0.15)) Slur \once \override Beam.positions = #'(-2.2 . -1) d'16( e'16) fis'8 \once \override Beam.positions = #'(-2.2 . -3.2) fis'8-\tweak extra-offset #'(0.2 . 0.3) \trill cis'16-\tweak extra-offset #'(-0.28 . 0.57) ^\markup \bold "Tutti" b16 \once \override Beam.positions = #'(2.9 . 1.7) a16 g16 fis16 e16 |
  % page 10, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  << { \once \override NoteColumn.force-hshift = #-1.65 a4-\tweak extra-offset #'(1.27 . -0.14) ^\markup \bold "Solo" s2 } \\ { \shape #'((-0.15 . 0.28) (0.37 . 0.16) (0.62 . 0.67) (0.84 . -0.43)) Slur \once \override Beam.positions = #'(-3.2 . -1.9) cis'16^( d'16) e'8 \shape #'((-0.14 . 0.09) (0.2 . 0.24) (0.15 . 0.09) (0.19 . 0.14)) Slur \once \override Beam.positions = #'(-2.9 . -2) cis'16^( d'16) e'8 \shape #'((-0.07 . 0.26) (0.54 . 0.16) (0.81 . 0.7) (1.12 . -1.4)) Slur \once \override Beam.positions = #'(-2.8 . -1.7) cis'16^( d'16) e'8 } >> |
  \shape #'((-0.28 . 0.11) (0.05 . 0.35) (-0.03 . 0.15) (0 . 0.16)) Slur \once \override Beam.positions = #'(-2.8 . -1.9) cis'16( d'16) e'8 \stemDown \once \override Beam.positions = #'(-3.1 . -4.5) e'8-\tweak extra-offset #'(0.2 . 0.23) \trill g16-\tweak extra-offset #'(-0.42 . 0.21) ^\markup \bold "Tutti" fis16 \stemNeutral \once \override Beam.positions = #'(1 . -0.4) e16 d16 cis16 b,16 |
  \once \override Beam.positions = #'(-0.1 . 1.4) a,8 cis8 e8 fis8 g4 |
  % page 10, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) << { \once \override NoteColumn.force-hshift = #-1.65 fis4-\tweak extra-offset #'(1.34 . 0.28) ^\markup \bold "Solo" s2 } \\ { \shape #'((-0.21 . 0.11) (0.05 . 0.14) (0.16 . 0.05) (0.25 . -0)) Slur \once \override Beam.positions = #'(-2.2 . -1.1) d'16^( e'16) fis'8 \shape #'((0 . -0.08) (-0.07 . 0.16) (0.29 . -0.14) (0.05 . 0.01)) Slur \once \override Beam.positions = #'(-2.1 . -1.1) d'16^( e'16) fis'8 \shape #'((0 . -0.02) (-0.17 . -0.13) (-0.5 . -0.34) (-0.72 . 0.1)) Slur \once \override Beam.positions = #'(-2.1 . -0.9) d'16^( e'16) fis'8 } >> |
  \shape #'((-0.21 . 0.07) (-0.19 . 0.08) (-0.14 . 0.01) (-0.11 . 0)) Slur \once \override Beam.positions = #'(-2.2 . -1.2) d'16( e'16) fis'8 \once \override Beam.positions = #'(-2.3 . -3.1) fis'8-\tweak extra-offset #'(0.2 . 0.09) \trill cis'16-\tweak extra-offset #'(-0.56 . 0.28) ^\markup \bold "Tutti" b16 \once \override Beam.positions = #'(2.9 . 1.7) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.9 . 0.8) d8 a,8 d8 a,8 d8 a,8 |
  \shape #'((-0.35 . -0.07) (-0.23 . 0.02) (-0.35 . -0.12) (-0.4 . 0.13)) Slur \once \override Beam.positions = #'(-2.2 . -1.2) d'16(-\tweak extra-offset #'(-0.7 . -0) ^\markup \bold "Solo" e'16) fis'8 \once \override Beam.positions = #'(-2.4 . -3.2) fis'8-\tweak extra-offset #'(0.27 . 0.16) \trill cis'16-\tweak extra-offset #'(-0.42 . 0.49) ^\markup \bold "Tutti" b16 a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.2 . -0.2) d8 g,8 a,4-\tweak extra-offset #'(-0.07 . -0.07) \trill a,4 |
  \once \override Stem.length = #7.4 fis'4-\tweak extra-offset #'(-0.65 . -0.08) \p-\tweak extra-offset #'(-0.42 . 0.18) ^\markup \bold "Solo" \once \override Dots.extra-offset = #'(0.4 . 0) d'4.-\tweak extra-offset #'(0.2 . 0.02) \trill e'8 |
  % page 11, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) fis'4 \once \override Dots.extra-offset = #'(0.5 . -0.1) d'4.-\tweak extra-offset #'(0.36 . 0.21) \trill e'8 |
  \shape #'((0.02 . 0.03) (-0.13 . -0.24) (-0.5 . -0.27) (-0.75 . 0.02)) Slur fis'8( a'8) \shape #'((0.73 . -0.08) (0.28 . -0.26) (0.17 . -0.15) (-0.06 . 0.2)) Slur g'8( fis'8) \shape #'((0.2 . -0.1) (0.1 . 0.1) (0.35 . -0.17) (0.03 . -0.19)) Slur fis'8( g'8) |
  e'2-\tweak extra-offset #'(0.36 . 0.71) \trill fis'4 |
  fis'4-\tweak extra-offset #'(0.07 . -0.21) \pp \once \override Dots.extra-offset = #'(0.3 . 0) d'4.-\tweak extra-offset #'(0.21 . 0.28) \trill e'8 |
  fis'4 \once \override Dots.extra-offset = #'(0.2 . 0) d'4.-\tweak extra-offset #'(0.07 . 0.56) \trill e'8 |
  \shape #'((-0.14 . 0.01) (-0.27 . -0.3) (-0.63 . -0.2) (-0.86 . -0.08)) Slur fis'8( a'8) \shape #'((0 . -0.34) (-0.03 . -0.37) (-0.38 . -0.01) (-0.18 . 0.09)) Slur g'8( fis'8) \shape #'((0.11 . -0.31) (0.3 . -0.11) (-0.08 . -0.39) (-0.12 . -0.29)) Slur fis'8( g'8) |
  \shape #'((-0.2 . -0.1) (-0.25 . -0.15) (-0.5 . -0.15) (-0.85 . -0.25)) Slur \acciaccatura fis'8 \once \override Dots.extra-offset = #'(0.4 . -0.1) e'2.-\tweak extra-offset #'(0.21 . 0.14) \trill |
  % page 11, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis'16-\tweak extra-offset #'(-1.23 . 0.35) \p g'16 fis'16 g'16 fis'16 g'16 fis'16 g'16 fis'16 g'16 fis'16 g'16 |
  \shape #'((1.26 . 0.1) (5.58 . -0.29) (-4.77 . 0.5) (-0.45 . -0.55)) Tie \once \override Dots.extra-offset = #'(0.2 . -0.1) \once \override TrillSpanner.extra-offset = #'(-0.07 . -0.63) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-1.83 fis'2.~\startTrillSpan |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) fis'2.\stopTrillSpan |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 a'16 gis'16 a'16 gis'16 a'16 gis'16 a'16 \once \override Beam.positions = #'(-1 . -1.1) gis'16 a'16 gis'16 a'16 |
  \shape #'((-0.42 . 0.2) (7.28 . 0.1) (-7.31 . 0.82) (0.39 . 0.12)) Tie \once \override Accidental.extra-offset = #'(-0.5 . -0.1) \once \override Dots.extra-offset = #'(0.2 . 0.1) \once \override TrillSpanner.extra-offset = #'(-0.21 . 0.07) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-2.25 gis'2.~\startTrillSpan |
  \once \override Dots.extra-offset = #'(0.3 . 0.1) gis'2.\stopTrillSpan |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 12, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) a'8-\tweak extra-offset #'(-0.25 . -0.35) \p a'8 a'8 a'8 a'8 a'8 |
  \once \override Beam.positions = #'(0.1 . 0.1) a'8[ a'8] \once \override Beam.positions = #'(-0.9 . -1) \once \override Accidental.extra-offset = #'(-0.5 . 0.1) gis'8[ gis'8 gis'8 gis'8] |
  \once \override Beam.positions = #'(-0.9 . -0.9) \once \override Accidental.extra-offset = #'(-0.5 . 0.1) gis'8[ gis'8] \once \override Beam.positions = #'(-1.1 . -1.1) fis'8[ fis'8 fis'8 fis'8] |
  \once \override Beam.positions = #'(-1 . -1.2) fis'8[ fis'8] \once \override Beam.positions = #'(-1.9 . -2) e'8[ e'8 e'8 e'8] |
  % page 12, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-2 . -1.9) e'8[ e'8] \once \override Beam.positions = #'(-2.1 . -2.1) d'8[ d'8 d'8 d'8] |
  e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 |
  e'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(0 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  % page 12, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a'4-\tweak extra-offset #'(-0.49 . 0.56) \f r8 \once \override Beam.positions = #'(-1 . -1.4) \once \override Accidental.extra-offset = #'(-0.3 . 0) gis'16 fis'16 e'16 d'16 cis'16 b16 |
  \once \override Beam.positions = #'(-3.1 . -3) cis'8 a8 e'8 cis'8 cis''8 a'8 |
  e'4 \once \override Rest.extra-offset = #'(-0.2 . 0) r8 \once \override Beam.positions = #'(-2.3 . -2.7) d'16 cis'16 \once \override Beam.positions = #'(3 . 1.7) b16 a16 \once \override Accidental.extra-offset = #'(-0.6 . -0.1) gis16 fis16 |
  \once \override Beam.positions = #'(2.9 . 3.6) \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis8 e8 b8 gis8 d'8 b8 |
  e'8 e'8 e'8 e'8 e'8 e'8 |
  % page 13, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) d'4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  \once \override Beam.positions = #'(-2.2 . -2.1) d'8 d'8 d'8 d'8 d'8 d'8 |
  \once \override Stem.length = #6.6 cis'4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override Beam.positions = #'(-2.2 . -2.3) cis'8 cis'8 cis'8 cis'8 cis'8 cis'8 |
  \once \override Stem.length = #5.1 b4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 13, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.2) b8 b8 b8 b8 b8 b8 |
  a4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.3) r4 |
  \once \override Beam.positions = #'(2.1 . 2.2) a8 a8 a8 a8 a8 a8 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r4 |
  a'4 \once \override Rest.extra-offset = #'(1.1 . 0) r8 \once \override Beam.positions = #'(-0.9 . -1.3) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 \once \override Beam.positions = #'(-1.9 . -3.2) e'16 d'16 cis'16 b16 |
  % page 13, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override Beam.positions = #'(-3.5 . -3.8) cis'8 a8 cis'8 a8 cis'8 a8 |
  e'4 r8 \once \override Beam.positions = #'(-2.2 . -2.9) d'16 cis'16 \once \override Beam.positions = #'(3 . 1.8) b16 a16 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis16 fis16 |
  \once \override Beam.positions = #'(1.9 . 1.9) \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis8 e8 gis8 e8 gis8 e8 |
  \once \override Beam.positions = #'(2.2 . 0.9) a8 d8 e4-\tweak extra-offset #'(0.28 . 0.14) \trill e4 |
  % page 14, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a,4-\tweak extra-offset #'(-2.82 . 1.01) \p \shape #'((-0.28 . 0.34) (4.29 . -0.17) (-3.87 . 0.75) (0.7 . 0.01)) Tie \once \override TrillSpanner.extra-offset = #'(-0.07 . -0.85) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-2.07 e'2~\startTrillSpan-\tweak extra-offset #'(0.99 . -0.2) ^\markup \bold "Solo" |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) \once \override Stem.length = #7.4 e'2. |
  \shape #'((-2.68 . 1.54) (10.34 . 0.58) (-10.27 . 0.76) (2.75 . 1.55)) Tie \once \override Dots.extra-offset = #'(0.1 . 0.1) e'2.~ |
  e'2. |
  % page 14, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \shape #'((-0.34 . 0.39) (5.27 . 0.26) (-5.69 . 0.57) (-0.07 . 0.28)) Tie \once \override Dots.extra-offset = #'(0.1 . -0.1) \once \override TrillSpanner.extra-offset = #'(-0.07 . -0.56) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-3.38 e'2.~\stopTrillSpan\startTrillSpan |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) e'2. |
  \shape #'((-0.28 . 0.55) (8.7 . 0.12) (-9.63 . 1.18) (-0.65 . 0.48)) Tie \once \override Dots.extra-offset = #'(0.1 . -0.1) e'2.~ |
  \once \override Dots.extra-offset = #'(0.1 . -0.1) e'2.\stopTrillSpan |
  \once \override Beam.positions = #'(-1.9 . -2) e'8 a'8 e'8 a'8 e'8 a'8 |
  % page 14, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2 . -2.1) e'8 e'16 d'16 \once \override Beam.positions = #'(-2 . -2.2) e'8 e'16 d'16 e'4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(-1.2 . -2.1) fis'16 e'16 \once \override Beam.positions = #'(-1.1 . -2) fis'8 fis'16 e'16 fis'4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 15, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.9 . -1.2) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 gis'8 gis'16 fis'16 gis'4 |
  R1*3/4 |
  \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.3 . -1) a'16 \once \override Accidental.extra-offset = #'(-0.1 . -0.1) gis'16 \once \override Beam.positions = #'(0 . -0.9) a'8 a'16 gis'16 a'4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  % page 15, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 b'16 a'16 b'8 b'16 a'16 b'4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.4 . -1) a'16 \once \override Accidental.extra-offset = #'(-0.1 . -0.1) gis'16 \once \override Beam.positions = #'(-0.1 . -1) a'8 a'16 gis'16 a'8 a'8 |
  e'16 a'16 e'16 cis'16 e'16 a'16 e'16 cis'16 \once \override Stem.length = #8 a'8 r8 |
  e'16 a'16 e'16 cis'16 \once \override Beam.positions = #'(-2 . -2.6) e'16 a'16 e'16 cis'16 \once \override Stem.length = #8 a'8 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 |
  % page 15, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) e'16 a'16 e'16 cis'16 e'16 a'16 e'16 cis'16 a'8 r8 |
  e'16 a'16 e'16 cis'16 \once \override Beam.positions = #'(-1.8 . -2.7) e'16 a'16 e'16 cis'16 a'8 \once \override Rest.extra-offset = #'(0.3 . -0.1) r8 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  % page 16, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.6 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  b4-\tweak extra-offset #'(-0.28 . 0.42) \f-\tweak extra-offset #'(-0.14 . 0.31) ^\markup \bold "Tutti" r8 \once \override Beam.positions = #'(2.6 . 2.1) a16 g16 \once \override Beam.positions = #'(2.1 . 0.9) fis16 e16 d16 cis16 |
  \once \override Beam.positions = #'(1.9 . 2) b,8 fis8 b,8 fis8 b,8 fis8 |
  b4 r8 \once \override Beam.positions = #'(2.7 . 2.2) a16 g16 fis16 e16 d16 cis16 |
  % page 16, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override Beam.positions = #'(0 . 1.1) b,8 e8 fis4 fis4 |
  \once \override Beam.positions = #'(3.8 . 3.8) b,16 d'16 cis'16 b16 a16 b16 a16 g16 \once \override Beam.positions = #'(1.9 . 1.9) fis16 g16 fis16 e16 |
  fis'4-\tweak extra-offset #'(-1.14 . 0.35) \p-\tweak extra-offset #'(-0.14 . 0.42) ^\markup \bold "Solo" \once \override Stem.length = #6.6 fis'4 \once \override Stem.length = #6.4 fis'4 |
  fis'4 \once \override Stem.length = #6.6 fis'4 fis'4 |
  fis'4 fis'4 fis'4 |
  % page 16, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) g'4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'4 gis'4 gis'4 |
  \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis'4 gis'4 gis'4 |
  \once \override Accidental.extra-offset = #'(-0.2 . 0) gis'4 gis'4 gis'4 |
  a'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 17, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) fis'4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  fis'4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  fis'4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  fis'4 \once \override Rest.extra-offset = #'(0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 |
  fis'4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 17, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  \once \override Stem.length = #7.4 fis'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.3) r4 |
  fis'4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  \once \override Stem.length = #7.7 fis'4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  fis'4 r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 17, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'4-\tweak extra-offset #'(-0.97 . 0.21) \f-\tweak extra-offset #'(-0.14 . 0.42) ^\markup \bold "Tutti" r8 cis'16 b16 \once \override Beam.positions = #'(2.7 . 1.6) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.9 . 1.3) d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  a8 d'8 g8 e8 a8 a,8 |
  d8 d'8-\tweak extra-offset #'(-0.49 . 0.64) \ff g8 e8 a8 a,8 |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) d2. \bar "|."
}

violinTwo = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d'4-\tweak extra-offset #'(-0.73 . 0.56) \f r8 \once \override Beam.positions = #'(-3 . -3.3) cis'16 b16 \once \override Beam.positions = #'(3 . 1.8) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(1 . 1.2) d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  a4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d'4 r8 \once \override Beam.positions = #'(-2.8 . -3.2) cis'16 b16 \once \override Beam.positions = #'(2.9 . 1.8) a16 g16 fis16 e16 |
  % page 10, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  a,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(0.2 . 0) r8 g16 fis16 \once \override Beam.positions = #'(0.9 . -0.2) e16 d16 cis16 b,16 |
  \once \override Beam.positions = #'(-0.1 . 1.4) a,8 cis8 e8 fis8 g4 |
  % page 10, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) fis4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r4 |
  d'4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 cis'16 b16 \once \override Beam.positions = #'(2.8 . 1.9) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.9 . 0.9) d8 a,8 d8 a,8 d8 a,8 |
  d'4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(-3 . -3.2) cis'16 b16 a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.1 . -0.2) d8 g,8 a,4-\tweak extra-offset #'(0 . -0.67) \trill a,4 |
  d4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  % page 11, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  % page 11, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'16-\tweak extra-offset #'(-0.84 . -0.21) \p-\tweak extra-offset #'(-0.14 . 0.84) ^\markup \bold "Solo" e'16 d'16 e'16 d'16 e'16 d'16 e'16 d'16 e'16 d'16 e'16 |
  \shape #'((-0.07 . 0.02) (7.88 . -0.04) (-7.6 . 0.39) (0.35 . -0.15)) Tie \once \override Dots.extra-offset = #'(0.2 . -0.1) \once \override TrillSpanner.extra-offset = #'(-0.21 . -0.77) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-1.83 d'2.~\startTrillSpan |
  d'2.\stopTrillSpan |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 |
  \shape #'((-0.07 . 0.48) (4.41 . 0.23) (-4.23 . 0.83) (0.25 . 0.09)) Tie \once \override Dots.extra-offset = #'(0.2 . -0.1) \once \override TrillSpanner.extra-offset = #'(-0.28 . -0.35) \once \override TrillSpanner.to-barline = ##f \once \override TrillSpanner.bound-details.right.padding = #-2.39 e'2.~\startTrillSpan |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) e'2.\stopTrillSpan |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  % page 12, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 12, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  cis'16 d'16 cis'16 d'16 cis'16 d'16 cis'16 d'16 cis'16 d'16 cis'16 d'16 |
  cis'4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(0 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  % page 12, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) a'4-\tweak extra-offset #'(-0.35 . 0.35) \f r8 \once \override Beam.positions = #'(-0.9 . -1.3) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 \once \override Beam.positions = #'(-2 . -3.2) e'16 d'16 cis'16 b16 |
  \once \override Beam.positions = #'(-3.2 . -3) cis'8 a8 e'8 cis'8 cis''8 a'8 |
  e'4 \once \override Rest.extra-offset = #'(-0.1 . 0) r8 \once \override Beam.positions = #'(-2.3 . -2.8) d'16 cis'16 \once \override Beam.positions = #'(3.1 . 1.8) b16 a16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis16 fis16 |
  \once \override Beam.positions = #'(2.9 . 3.3) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 e8 b8 gis8 d'8 b8 |
  \once \override Beam.positions = #'(-2.1 . -2.2) cis'8 cis'8 cis'8 cis'8 cis'8 cis'8 |
  % page 13, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) fis'4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  \once \override Beam.positions = #'(-3.2 . -3.1) b8 b8 b8 b8 b8 b8 |
  e'4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Beam.positions = #'(2.1 . 2.2) a8 a8 a8 a8 a8 a8 |
  \once \override Stem.length = #6.6 d'4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 13, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 gis8 gis8 gis8 gis8 gis8 |
  \once \override Stem.length = #6.3 cis'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  fis8 fis8 fis8 fis8 fis8 fis8 |
  b4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  \once \override Stem.length = #6.4 a4 \once \override Rest.extra-offset = #'(1.1 . -0.1) r8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis16 fis16 \once \override Beam.positions = #'(1.1 . -0.2) e16 d16 cis16 b,16 |
  % page 13, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) cis8 a,8 cis8 a,8 cis8 a,8 |
  e'4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-2.1 . -2.7) d'16 cis'16 \once \override Beam.positions = #'(2.9 . 1.5) b16 a16 \once \override Accidental.extra-offset = #'(-0.5 . 0) gis16 fis16 |
  \once \override Beam.positions = #'(1.9 . 1.9) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 e8 gis8 e8 gis8 e8 |
  a8 d8 e4-\tweak extra-offset #'(0.07 . 0) \trill e4 |
  % page 14, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) \stemDown \once \override Beam.positions = #'(-1.2 . -1.2) a,8-\tweak extra-offset #'(-0.11 . 0.48) \p-\tweak extra-offset #'(-1.41 . 0.35) ^\markup \bold "Solo" e'8 cis'8 e'8 cis'8 e'8 \stemNeutral |
  cis'4 \once \override Rest.extra-offset = #'(-0.4 . 0) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  cis'8 e'8 cis'8 e'8 cis'8 e'8 |
  \once \override Stem.length = #6.6 cis'4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  % page 14, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-3.1 . -3.2) b8 e'8 b8 e'8 b8 e'8 |
  b4 r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  b8 e'8 b8 e'8 b8 e'8 |
  b4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  cis'8 e'8 cis'8 e'8 cis'8 e'8 |
  % page 14, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-2.6 . -3.1) cis'8 cis'16 b16 cis'8 cis'16 b16 \once \override Stem.length = #6.6 cis'4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  r8 \once \override Beam.positions = #'(-2.2 . -2.8) d'16 cis'16 \once \override Beam.positions = #'(-2.1 . -2.9) d'8 d'16 cis'16 d'4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 15, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.9 . -2.1) e'16 d'16 e'8 e'16 d'16 e'4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  r8 \once \override Beam.positions = #'(-1.2 . -2.1) fis'16 e'16 \once \override Beam.positions = #'(-1.1 . -2) fis'8 fis'16 e'16 fis'4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  % page 15, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(-1 . -1.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 \once \override Beam.positions = #'(-1 . -1.2) gis'8 gis'16 fis'16 gis'4 |
  R1*3/4 |
  \once \override Rest.extra-offset = #'(-0.4 . -0.1) r8 \once \override Beam.positions = #'(0.1 . -0.2) cis''16 b'16 cis''8 cis''16 b'16 cis''8 cis''8 |
  \once \override Beam.positions = #'(-2.8 . -3.7) cis'16 e'16 cis'16 a16 cis'16 e'16 cis'16 a16 e'8 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 |
  cis'16 e'16 cis'16 a16 cis'16 e'16 cis'16 a16 e'8 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 |
  % page 15, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) cis'16 e'16 cis'16 a16 cis'16 e'16 cis'16 a16 e'8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  cis'16 e'16 cis'16 a16 \once \override Beam.positions = #'(-2.7 . -3.7) cis'16 e'16 cis'16 a16 e'8 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  % page 16, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  b4-\tweak extra-offset #'(-0.26 . 0.21) \f \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(2.7 . 2.2) a16 g16 \once \override Beam.positions = #'(2.1 . 0.8) fis16 e16 d16 cis16 |
  \once \override Beam.positions = #'(1.8 . 2) b,8 fis8 b,8 fis8 b,8 fis8 |
  b4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(2.8 . 2.2) a16 g16 fis16 e16 d16 cis16 |
  % page 16, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(0.1 . 1.1) b,8 e8 fis4 fis4 |
  \once \override Beam.positions = #'(3.4 . 3.7) b,16 d'16 cis'16 b16 a16 b16 a16 g16 fis16 g16 fis16 e16 |
  d'4-\tweak extra-offset #'(-1.17 . 0.54) \p-\tweak extra-offset #'(-0.28 . 0.35) ^\markup \bold "Solo" d'4 d'4 |
  \once \override Stem.length = #6.4 d'4 d'4 d'4 |
  d'4 d'4 d'4 |
  % page 16, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 r4 |
  e'4 e'4 e'4 |
  e'4 e'4 e'4 |
  e'4 e'4 e'4 |
  e'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 17, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) d'4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0) r4 |
  d'4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d'4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  d'4 \once \override Rest.extra-offset = #'(0.2 . -0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  \once \override Stem.length = #6.4 d'4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 17, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d'4 r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  d'4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  d'4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  d'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  % page 17, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) d'4-\tweak extra-offset #'(-1.04 . 0.35) \f r8 \once \override Beam.positions = #'(-2.8 . -3.2) cis'16 b16 \once \override Beam.positions = #'(2.6 . 1.7) a16 g16 fis16 e16 |
  d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  \once \override Beam.positions = #'(3.2 . 2.9) a8 d'8 g8 e8 a8 a,8 |
  \once \override Beam.positions = #'(3.4 . 3.2) d8 d'8-\tweak extra-offset #'(-0.43 . 0.64) \ff g8 e8 a8 a,8 |
  \once \override Dots.extra-offset = #'(0.2 . -0.3) d2. \bar "|."
}

viola = \fixed c' {
  \clef alto \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d'4-\tweak extra-offset #'(-1.14 . 0.6) \f r8 \once \override Beam.positions = #'(0.1 . -0.3) cis'16 b16 \once \override Beam.positions = #'(-1 . -2.2) a16 g16 fis16 e16 |
  \stemUp \once \override Beam.positions = #'(3.2 . 3.8) d8 a,8 d8 a,8 d8 e8 \stemNeutral |
  \once \override Beam.positions = #'(-2.2 . -2.1) fis8 d8 fis8 d8 fis8 g8 |
  a4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d'4 r8 \once \override Beam.positions = #'(0.1 . -0.3) cis'16 b16 \once \override Beam.positions = #'(-1 . -2.2) a16 g16 fis16 e16 |
  % page 10, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \stemUp \once \override Beam.positions = #'(2.9 . 3.5) d8 a,8 d8 a,8 d8 e8 \stemNeutral |
  \once \override Beam.positions = #'(-2.4 . -2.2) fis8 d8 fis8 d8 fis8 g8 |
  a,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.3 . -2.2) g16 fis16 e16 d16 cis16 b,16 |
  \once \override Beam.positions = #'(-3.9 . -2.5) a,8 cis8 e8 fis8 g4 |
  % page 10, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  d'4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(0.2 . -0.2) cis'16 b16 a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(3.2 . 3.1) d8 a,8 d8 a,8 d8 a,8 |
  d'4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(0.1 . -0.2) cis'16 b16 a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(3.3 . 2.5) d8 g,8 a,4-\tweak extra-offset #'(0.12 . -0.45) \trill \once \override Stem.length = #6.6 a,4 |
  d4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  % page 11, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.6 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 11, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 12, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 12, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  % page 12, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a4-\tweak extra-offset #'(-0.21 . 1.71) \f r8 \once \override Beam.positions = #'(-1.4 . -2) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis16 fis16 \once \override Beam.positions = #'(-2.7 . -3.7) e16 d16 cis16 b,16 |
  cis8 a,8 e8 cis8 cis'8 a8 |
  e'4 \once \override Rest.extra-offset = #'(-0.1 . 0) r8 \once \override Beam.positions = #'(0.1 . -0.2) d'16 cis'16 b16 a16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis16 fis16 |
  \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis8 e8 b8 gis8 d'8 b8 |
  \once \override Beam.positions = #'(0.1 . -0.3) cis'8[ a8] \once \override Beam.positions = #'(-1 . -1) a8[ a8 a8 a8] |
  % page 13, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) b4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  b8 b8 b8 b8 b8 b8 |
  a4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 |
  \once \override Beam.positions = #'(-1 . -1) a8 a8 a8 a8 a8 a8 |
  \once \override Accidental.extra-offset = #'(-0.3 . 0) gis4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  % page 13, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override Accidental.extra-offset = #'(-0.5 . 0) gis8 gis8 gis8 gis8 gis8 gis8 |
  fis4 r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  fis8 fis8 fis8 fis8 fis8 fis8 |
  e4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r4 |
  a4 \once \override Rest.extra-offset = #'(1 . -0.1) r8 \once \override Beam.positions = #'(-1.5 . -2) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis16 fis16 \once \override Beam.positions = #'(-2.1 . -3.8) e16 d16 cis16 b,16 |
  % page 13, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(2.8 . 2.7) cis8 a,8 cis8 a,8 cis8 a,8 |
  e'4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(0.1 . -0.2) d'16 cis'16 \once \override Beam.positions = #'(-0.1 . -1.7) b16 a16 \once \override Accidental.extra-offset = #'(-0.3 . 0) gis16 fis16 |
  \once \override Beam.positions = #'(-2 . -2.2) \once \override Accidental.extra-offset = #'(-0.4 . 0) gis8 e8 gis8 e8 gis8 e8 |
  a8 d8 e4-\tweak extra-offset #'(0.21 . 0.07) \trill e,4 |
  % page 14, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(3.4 . 3.4) a,8-\tweak extra-offset #'(-1.29 . -0.54) \p-\tweak extra-offset #'(1.48 . -0.07) ^\markup \bold "Solo" b,8 cis8 d8 cis8 b,8 |
  a,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  \once \override Beam.positions = #'(3.5 . 3.7) a,8 b,8 cis8 d8 cis8 b,8 |
  a,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  % page 14, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-2.1 . -2.1) e8 fis8 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis8 a8 gis8 fis8 |
  e4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override Beam.positions = #'(-2.2 . -2) e8 fis8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 a8 gis8 fis8 |
  e4 \once \override Rest.extra-offset = #'(0 . 0.3) r4 \once \override Rest.extra-offset = #'(0 . 0.1) r4 |
  R1*3/4 |
  % page 14, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  % page 15, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 15, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 15, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  % page 16, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.6 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  b4-\tweak extra-offset #'(-0.57 . 1.84) \f r8 \once \override Beam.positions = #'(-1 . -1.3) a16 g16 \once \override Beam.positions = #'(-2 . -3.2) fis16 e16 d16 cis16 |
  \once \override Beam.positions = #'(-3.4 . -3.3) b,8 fis8 b,8 fis8 b,8 fis8 |
  b4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(-1 . -1.3) a16 g16 fis16 e16 d16 cis16 |
  % page 16, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . 0) \once \override Beam.positions = #'(-3.5 . -2.5) b,8 e8 fis4 fis,4 |
  \once \override Beam.positions = #'(-3.8 . -2.2) b,16 d'16 cis'16 b16 a16 b16 a16 g16 \once \override Beam.positions = #'(-2 . -2.2) fis16 g16 fis16 e16 |
  \once \override Beam.positions = #'(-2.2 . -2.2) d8-\tweak extra-offset #'(-0.84 . -0.21) \p-\tweak extra-offset #'(-0.14 . 0.6) ^\markup \bold "Solo" e8 fis8 e8 fis8 d8 |
  \once \override Beam.positions = #'(-2.3 . -2.2) d8 e8 fis8 e8 fis8 d8 |
  d4 d4 d4 |
  % page 16, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-1.2 . -1) g8 a8 b8 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) c'8 b8 a8 |
  \once \override Accidental.extra-offset = #'(-0.3 . 0) gis8 fis8 gis8 fis8 gis8 e8 |
  e8 fis8 \once \override Accidental.extra-offset = #'(-0.3 . 0) gis8 fis8 gis8 e8 |
  e4 e4 e4 |
  a4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 17, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(-0.5 . 0) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  a4 r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  a4 r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  % page 17, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) a4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  a4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  a4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  a4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  % page 17, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'4-\tweak extra-offset #'(-2.22 . 1.17) \f \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 cis'16 b16 \once \override Beam.positions = #'(-1.1 . -2.2) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(-3.5 . -3.3) d8 a,8 d8 a,8 d8 e8 |
  \once \override Beam.positions = #'(-2.3 . -2.2) fis8 d8 fis8 d8 fis8 g8 |
  \once \override Beam.positions = #'(-1 . -3.6) a8 d'8 g8 e8 a8 a,8 |
  \once \override Beam.positions = #'(-2.8 . -3.8) d8 d'8-\tweak extra-offset #'(-1.13 . 0.84) \ff g8 e8 a8 a,8 |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) d2. \bar "|."
}

bassi = \fixed c' {
  \clef bass \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d4-\tweak extra-offset #'(-1.28 . 2) \f-\tweak extra-offset #'(0.56 . 0.19) ^\markup \bold "Tutti" r8 \once \override Beam.positions = #'(-0.2 . -1) cis16 b,16 \once \override Beam.positions = #'(-1.3 . -2.8) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(3.1 . 3.5) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  \once \override Beam.positions = #'(-3.1 . -2.9) fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  a,4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d4 r8 \once \override Beam.positions = #'(-0.2 . -1) cis16 b,16 \once \override Beam.positions = #'(-1.2 . -2.7) a,16 g,16 fis,16 e,16 |
  % page 10, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(2.9 . 3.4) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  \once \override Beam.positions = #'(-3.1 . -2.9) fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  a,,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 r4 |
  a,4 \once \override Rest.extra-offset = #'(0.4 . -0.1) r8 \once \override Beam.positions = #'(-1.9 . -2.2) g,16 fis,16 \once \override Beam.positions = #'(3.7 . 2.2) e,16 d,16 cis,16 b,,16 |
  \once \override Beam.positions = #'(2.3 . 3.9) a,,8 cis,8 e,8 fis,8 g,4 |
  % page 10, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1.1) cis16 b,16 \once \override Beam.positions = #'(-1.2 . -2.5) a,16 g,16 fis,16 e,16 |
  d,8 a,,8 d,8 a,,8 d,8 a,,8 |
  d4 \once \override Rest.extra-offset = #'(0.3 . 0) r8 \once \override Beam.positions = #'(-0.2 . -1) cis16 b,16 \once \override Beam.positions = #'(-1.2 . -2.6) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(3 . 2.1) d,8 g,,8 a,,4 a,,4 |
  d,8-\tweak extra-offset #'(-1.54 . 1.38) \p-\tweak extra-offset #'(-0.35 . 0.71) ^\markup \bold "Solo" d8 a,8 fis,8 d,8 \once \override Rest.extra-offset = #'(0.3 . 0) r8 |
  % page 11, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override Beam.positions = #'(-3.1 . -3.2) d,8 d8 a,8 fis,8 d,8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  d,4 \once \override Dots.extra-offset = #'(0.2 . -0.1) d4. g,8 |
  \once \override Beam.positions = #'(-4 . -4) a,8 a,,8 cis,8 a,,8 \once \override Stem.length = #6.1 d,4 |
  d,8-\tweak extra-offset #'(-0.56 . -0.21) \pp d8 a,8 fis,8 d,8 r8 |
  d,8 d8 a,8 fis,8 d,8 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  \once \override Stem.length = #6.2 d,4 \once \override Dots.extra-offset = #'(0.2 . -0.1) d4. g,8 |
  \once \override Beam.positions = #'(-1.1 . -2.4) a,8 b,8 a,8 g,8 fis,8 e,8 |
  % page 11, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) d,4-\tweak extra-offset #'(-0.56 . 1.13) \p \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(0 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override Stem.length = #6 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 |
  g,8 a,8 b,8 a,8 g,8 fis,8 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) e,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  e,4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 \once \override Rest.extra-offset = #'(0 . 0.1) r4 |
  e,4 r4 r4 |
  \once \override Beam.positions = #'(-1 . -1.3) a,8 b,8 cis8 b,8 a,8 \once \override Accidental.extra-offset = #'(-0.5 . -0.1) gis,8 |
  % page 12, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) a,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  % page 12, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1*3/4 |
  a,,4 a,4 a,,4 |
  a,,4 r4 r4 |
  a,,4 \once \override Stem.length = #6.6 e,4 e,,4 |
  % page 12, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a,4-\tweak extra-offset #'(-0.27 . 0.75) \f-\tweak extra-offset #'(-0.49 . 0.43) ^\markup \bold "Tutti" r8 \once \override Beam.positions = #'(-1.9 . -2.2) \once \override Accidental.extra-offset = #'(-0.4 . -0.2) gis,16 fis,16 \once \override Beam.positions = #'(3.6 . 2.1) e,16 d,16 cis,16 b,,16 |
  \once \override Beam.positions = #'(-4.3 . -4.1) cis,8 a,,8 e,8 cis,8 cis8 a,8 |
  e4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(0.1 . -0.3) d16 cis16 \once \override Beam.positions = #'(-1 . -2.2) b,16 a,16 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis,16 fis,16 |
  \once \override Beam.positions = #'(-2.2 . -2.1) \once \override Accidental.extra-offset = #'(-0.4 . -0.2) gis,8 e,8 b,8 gis,8 d8 b,8 |
  \once \override Beam.positions = #'(-0.1 . -1.1) cis8[ a,8] \once \override Beam.positions = #'(-0.9 . -1) a,8[ a,8 a,8 a,8] |
  % page 13, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) b,4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  b,8 b,8 b,8 b,8 b,8 b,8 |
  a,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  a,8 a,8 a,8 a,8 a,8 a,8 |
  \once \override Accidental.extra-offset = #'(-0.5 . -0.1) gis,4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0) r4 |
  % page 13, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis,8 gis,8 gis,8 gis,8 gis,8 gis,8 |
  fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  fis,8 fis,8 fis,8 fis,8 fis,8 fis,8 |
  e,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r4 |
  a,4 \once \override Rest.extra-offset = #'(1.3 . -0.1) r8 \once \override Beam.positions = #'(-1.9 . -2.2) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis,16 fis,16 \once \override Beam.positions = #'(3.7 . 2.1) e,16 d,16 cis,16 b,,16 |
  % page 13, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) cis,8 a,,8 cis,8 a,,8 cis,8 a,,8 |
  e4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 d16 cis16 \once \override Beam.positions = #'(-0.9 . -2.2) b,16 a,16 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) gis,16 fis,16 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.2) gis,8 e,8 gis,8 e,8 gis,8 e,8 |
  \once \override Beam.positions = #'(-2 . -3.1) a,8 d,8 e,4 e,,4 |
  % page 14, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) a,,4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  % page 14, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  \once \override Beam.positions = #'(-3.7 . -3.8) a,,8-\tweak extra-offset #'(-1.27 . -0.28) ^\markup \bold "Solo" a,8 a,,8 a,8 a,,8 a,8 |
  % page 14, system 3
  a,,4 a,,4 a,,4 |
  cis,4 cis,4 \once \override Stem.length = #6.3 cis,4 |
  d,4 d,4 d,4 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.1) \once \override Stem.length = #6 dis,4 \once \override Stem.length = #5.7 dis,4 \once \override Stem.length = #6.2 dis,4 |
  % page 15, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Stem.length = #5.7 e,4 \once \override Stem.length = #6.4 e,4 e,4 |
  \once \override Accidental.extra-offset = #'(-0.6 . -0.2) eis,4 eis,4 eis,4 |
  fis,4 \once \override Stem.length = #6.6 fis,4 fis,4 |
  fis,4 fis,4 fis,4 |
  % page 15, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis,4 gis,4 gis,4 |
  \once \override Accidental.extra-offset = #'(-0.4 . -0.2) gis,4 gis,4 gis,4 |
  \shape #'((-0.06 . 0.11) (3.86 . -1.04) (-2.91 . -0.8) (1.02 . -0.36)) Tie \once \override Dots.extra-offset = #'(0.1 . 0) a,,2.~ |
  \once \override Dots.extra-offset = #'(0.6 . -0.1) a,,2. |
  \shape #'(((-0.49 . -0.3) (3.69 . -1.63) (-4.25 . -1.05) (-0.07 . -0.56)) ((0 . -0.4) (0.49 . -0.69) (0.64 . -0.75) (1.12 . -0.34))) Tie \once \override Dots.extra-offset = #'(0.3 . -0.1) a,,2.~ |
  % page 15, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Dots.extra-offset = #'(0.4 . 0) a,,2. |
  \shape #'((-0.35 . -0.22) (4.91 . -1.42) (-4.7 . -0.81) (0.56 . -0.45)) Tie \once \override Dots.extra-offset = #'(0.5 . 0) a,,2.~ |
  a,,4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override Accidental.extra-offset = #'(-0.6 . 0) \once \override Dots.extra-offset = #'(0.3 . -0.1) ais,,2. |
  b,,2 r4 |
  % page 16, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override Stem.length = #6.6 b,,2 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  b,,2 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  b,,4 fis,4 fis,,4 |
  b,4-\tweak extra-offset #'(-0.45 . 1.73) \f-\tweak extra-offset #'(0.21 . 1.14) ^\markup \bold "Tutti" \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(-1.2 . -1.9) a,16 g,16 \once \override Beam.positions = #'(-2.1 . -3.5) fis,16 e,16 d,16 cis,16 |
  \once \override Beam.positions = #'(-3.9 . -4) b,,8 fis,8 b,,8 fis,8 b,,8 fis,8 |
  b,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r8 \once \override Beam.positions = #'(-1.2 . -1.6) a,16 g,16 fis,16 e,16 d,16 cis,16 |
  % page 16, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(2.7 . 3.6) b,,8 e,8 fis,4 fis,,4 |
  \once \override Beam.positions = #'(-4 . -2.2) b,,16 d16 cis16 b,16 \once \override Beam.positions = #'(-1.1 . -2.1) a,16 b,16 a,16 g,16 \once \override Beam.positions = #'(-2.2 . -2.9) fis,16 g,16 fis,16 e,16 |
  d,4-\tweak extra-offset #'(-0.98 . 0.78) \p \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  R1*3/4 |
  % page 16, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-1.2 . -1) g,8-\tweak extra-offset #'(-0.28 . -0) \p-\tweak extra-offset #'(-1.13 . 0.92) ^\markup \bold "Solo" a,8 b,8 \once \override Accidental.extra-offset = #'(-0.4 . -0.2) c8 b,8 a,8 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.2) gis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  a,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  % page 17, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d,4 \once \override Rest.extra-offset = #'(-0.7 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  \once \override Stem.length = #6 d,4 \once \override Rest.extra-offset = #'(-0.5 . 0) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d,4 a,4 a,,4 |
  d,4 r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  \once \override Stem.length = #5.1 d,4 r4 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 |
  % page 17, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Stem.length = #6 d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r4 |
  \once \override Stem.length = #6.1 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  \once \override Stem.length = #6.2 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  d,4 a,4 a,,4 |
  % page 17, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) d4-\tweak extra-offset #'(-0.61 . 0.42) \f-\tweak extra-offset #'(-0.28 . 0.34) ^\markup \bold "Tutti" \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.1 . -0.9) cis16 b,16 \once \override Beam.positions = #'(-1.2 . -2.4) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(3 . 3.3) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  \once \override Beam.positions = #'(-3 . -3) fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  \once \override Beam.positions = #'(-2.1 . -4.1) a,8 d8 g,8 e,8 a,8 a,,8 |
  \once \override Beam.positions = #'(-3.2 . -4.5) d,8 d8-\tweak extra-offset #'(-1.18 . 0.83) \ff g,8 e,8 a,8 a,,8 |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) d,2. \bar "|."
}

upper = \fixed c' {
  \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d'4-\tweak extra-offset #'(-3.38 . 0.14) ^\markup \bold \fontsize #1.6 "Allegro"-\tweak extra-offset #'(-1.04 . 0.17) \f r8 cis'16 b16 \once \override Beam.positions = #'(2.7 . 1.8) a16 g16 fis16 e16 |
  d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  \once \override Stem.length = #6.5 <e cis a>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d'4 r8 \once \override Beam.positions = #'(-2.6 . -2.9) cis'16 b16 \once \override Beam.positions = #'(2.8 . 1.7) a16 g16 fis16 e16 |
  % page 10, system 2
  d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  <e cis a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  a4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 g16 fis16 \once \override Beam.positions = #'(1.1 . -0.1) e16 d16 cis16 b,16 |
  \once \override Beam.positions = #'(-0.2 . 1.2) a,8 cis8 e8 fis8 <g cis' a>4 |
  % page 10, system 3
  \once \override Stem.length = #5.3 <d a d'>4 r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  d'4 r8 cis'16 b16 \once \override Beam.positions = #'(2.7 . 1.8) a16 g16 fis16 e16 |
  \once \override Beam.positions = #'(0.8 . 0.8) d8 a,8 d8 a,8 d8 a,8 |
  d'4 \once \override Rest.extra-offset = #'(0.2 . 0) r8 cis'16 b16 a16 g16 fis16 e16 |
  d8 g,8 a,4 a,4 |
  \once \override Stem.length = #4.6 <fis d' a>4-\tweak extra-offset #'(-0.1 . -0.86) \p-\tweak extra-offset #'(-2.09 . -1.48) ^\markup \bold \fontsize #2.5 "I" \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 11, system 1
  \once \override Stem.length = #4.8 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  \once \override Stem.length = #5 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override Stem.length = #5.8 <e cis' a>4 \once \override Stem.length = #6.2 <e a>4 \once \override Stem.length = #6.2 <fis d a>4 |
  \once \override Stem.length = #5 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.3) r4 |
  \once \override Stem.length = #4.7 <fis d' a>4 r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Stem.length = #4.7 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override Stem.length = #6.4 <e cis a>4 \once \override Stem.length = #5.7 <e cis' a>4 \once \override Stem.length = #5.7 <e cis' a>4 |
  % page 11, system 2
  \once \override Stem.length = #5 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override Stem.length = #5.3 <fis d' a>4 \once \override Rest.extra-offset = #'(0 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  \once \override Stem.length = #4.8 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  <g d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Stem.length = #5.3 <gis e' b>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Accidental.extra-offset = #'(-0.2 . -0.1) \once \override Stem.length = #5.5 <gis e' b>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Stem.length = #5.5 <gis e' b>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override Stem.length = #5.8 <e cis' a>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  % page 12, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . 0) <e cis a>4-\tweak extra-offset #'(-2.47 . -0.51) ^\markup \bold \fontsize #2.5 "K" \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.3) r4 |
  R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  % page 12, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1*3/4 |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) \once \override Stem.length = #5.8 <e cis' a>2. |
  <e cis' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override Stem.length = #5.6 <e a cis'>4 \once \override Stem.length = #5.9 <e a cis'>4 \once \override Stem.length = #6.1 <e gis b>4 |
  % page 12, system 3
  \once \override Stem.length = #6.3 <e cis a>4-\tweak extra-offset #'(-1.19 . 0.22) \f-\tweak extra-offset #'(-2.12 . -0.55) ^\markup \bold \fontsize #2.5 "L" r8 \once \override Accidental.extra-offset = #'(-0.1 . -0.1) gis16 fis16 e16 d16 cis16 b,16 |
  \once \override Beam.positions = #'(2.9 . 3) cis8 a,8 e8 cis8 cis'8 a8 |
  e'4 r8 \once \override Beam.positions = #'(-2.6 . -2.9) d'16 cis'16 \once \override Beam.positions = #'(3 . 1.8) b16 a16 gis16 fis16 |
  \once \override Beam.positions = #'(3 . 3.5) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) gis8 e8 b8 gis8 d'8 b8 |
  \once \override Beam.positions = #'(4.2 . 3.6) <e' e a>8 <e cis' a>8 <e cis' a>4 \once \override Stem.length = #5.9 <e cis' a>4 |
  % page 13, system 1
  \once \override Stem.length = #4.9 <d' d a>4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  \once \override Stem.length = #5.1 <gis d'>4 \once \override Stem.length = #5.2 <gis d'>4 \once \override Stem.length = #5.1 <gis d'>4 |
  \once \override Accidental.extra-offset = #'(-0.2 . -0.1) \once \override Stem.length = #5.8 <gis e cis'>4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  <fis' fis cis'>4 \once \override Stem.length = #5.7 <fis cis'>4 \once \override Stem.length = #5.7 <fis cis'>4 |
  \once \override Stem.length = #6.1 <fis d b>4 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  % page 13, system 2
  <e' e b>4 \once \override Stem.length = #5.8 <e b>4 \once \override Stem.length = #5.8 <e b>4 |
  <e cis a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  \once \override Stem.length = #5.1 <d' d a>4 \once \override Stem.length = #6.5 <d a>4 \once \override Stem.length = #6.5 <d a>4 |
  <gis d b,>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override Stem.length = #6.1 a4-\tweak extra-offset #'(-3 . -0.54) ^\markup \bold \fontsize #2.5 "M" \once \override Rest.extra-offset = #'(0.7 . 0) r8 \once \override Accidental.extra-offset = #'(-0.2 . 0) gis16 fis16 \once \override Beam.positions = #'(1.1 . 0) e16 d16 cis16 b,16 |
  % page 13, system 3
  \once \override Beam.positions = #'(-0.1 . -0.2) cis8 a,8 cis8 a,8 cis8 a,8 |
  e'4 r8 \once \override Beam.positions = #'(-2.6 . -2.9) d'16 cis'16 \once \override Beam.positions = #'(2.9 . 1.8) b16 a16 gis16 fis16 |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) gis8 e8 gis8 e8 gis8 e8 |
  a8 d8 e4 e4 |
  % page 14, system 1
  <e cis a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  % page 14, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 14, system 3
  \once \override Dots.extra-offset = #'(0.2 . -0.2) \once \override Stem.length = #6.5 <e cis a>2.-\tweak extra-offset #'(-2.42 . -0.91) ^\markup \bold \fontsize #2.5 "N" |
  \once \override Dots.extra-offset = #'(0.2 . -0.6) \once \override Stem.length = #6.5 <e a>2. |
  \once \override Dots.extra-offset = #'(0.5 . -0.1) \once \override Stem.length = #6.2 <fis d a>2. |
  \once \override Dots.extra-offset = #'(0.4 . -0.3) \once \override Stem.length = #5.8 <fis b a>2. |
  % page 15, system 1
  \once \override Dots.extra-offset = #'(0.4 . -0.1) \once \override Stem.length = #6.2 <gis e b>2. |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.3 . 0.1) \once \override Stem.length = #5.7 <gis cis' b>2. |
  \once \override Dots.extra-offset = #'(0.3 . -0) \once \override Stem.length = #5.9 <fis cis' a>2. |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) \once \override Stem.length = #5.1 <d' d a>2. |
  % page 15, system 2
  \once \override Dots.extra-offset = #'(0.2 . -0.1) \once \override Stem.length = #6.2 <e d b>2. |
  \once \override Dots.extra-offset = #'(0.3 . -0) \once \override Stem.length = #6.1 <e d b>2. |
  \once \override Stem.length = #6.4 <e cis a>4 r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  R1*3/4 |
  R1*3/4 |
  % page 15, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  \once \override Stem.length = #6.4 <e cis a>4-\tweak extra-offset #'(-2.62 . -0.49) ^\markup \bold \fontsize #2.5 "O" \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override Accidental.extra-offset = #'(-0.3 . -0.1) \once \override Stem.length = #5.6 <e g! cis'>2 \once \override Stem.length = #5.3 <g cis' e'>4 |
  \once \override Stem.length = #4.5 <fis d' b>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  % page 16, system 1
  <fis d b>2 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 |
  <fis d b>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 |
  \once \override Stem.length = #5.2 <fis d' b>4 <fis d b>4 \once \override Accidental.extra-offset = #'(-0.1 . 0) <fis cis ais>4 |
  b4-\tweak extra-offset #'(-2.1 . -0.02) ^\markup \bold \fontsize #2.5 "P" \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(2.6 . 2.2) a16 g16 \once \override Beam.positions = #'(2 . 0.8) fis16 e16 d16 cis16 |
  \once \override Beam.positions = #'(1.8 . 1.8) b,8 fis8 b,8 fis8 b,8 fis8 |
  b4 r8 \once \override Beam.positions = #'(2.7 . 2.2) a16 g16 \once \override Beam.positions = #'(2 . 0.8) fis16 e16 d16 cis16 |
  % page 16, system 2
  b,8 e8 fis4 fis4 |
  b,16 d'16 cis'16 b16 a16 b16 a16 g16 fis16 g16 fis16 e16 |
  \once \override Stem.length = #5.1 <fis d' d a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 16, system 3
  <g' d' b>4-\tweak extra-offset #'(-0.48 . 0.62) \p \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  <e' e b>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  <e cis' a>4-\tweak extra-offset #'(-2.81 . -1.83) ^\markup \bold \fontsize #2.5 "Q" \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 17, system 1
  \once \override Stem.length = #5.2 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  \once \override Stem.length = #5.4 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.3) r4 |
  <a d' fis'>4 <a d' fis'>4 <g a cis' e'>4 |
  <fis d' a>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  \once \override Stem.length = #5.2 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 |
  % page 17, system 2
  <fis' d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 |
  \once \override Stem.length = #5.8 <fis' d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Stem.length = #4.4 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override Stem.length = #5.3 <fis d' a>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  <a d' fis'>4 <a d' fis'>4-\tweak extra-offset #'(-1.81 . 1.26) ^\markup \bold \italic "ritard." \once \override Stem.length = #5.3 <g a cis' e'>4 |
  % page 17, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) \once \override Stem.length = #5.4 <fis d' a>4-\tweak extra-offset #'(-0.43 . -0.91) \f r8 cis'16 b16 \once \override Beam.positions = #'(2.7 . 1.5) a16 g16 fis16 e16 |
  d8 a,8 d8 a,8 d8 e8 |
  fis8 d8 fis8 d8 fis8 g8 |
  \once \override Beam.positions = #'(3.5 . 3.2) a8 d'8 g8 e8 a8 a,8 |
  \once \override Beam.positions = #'(3.7 . 3.2) d8 d'8-\tweak extra-offset #'(-0.54 . 0.14) \ff g8 e8 a8 a,8 |
  \once \override Dots.extra-offset = #'(-0.1 . -0.3) d2. \bar "|."
}

lower = \fixed c' {
  \clef bass \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0.09) \time 3/4
  % page 10, system 1
  d4 r8 \once \override Beam.positions = #'(-0.4 . -1) cis16 b,16 a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(2.6 . 3) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  \once \override Beam.positions = #'(-2.9 . -3.1) fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  a,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  d4 r8 \once \override Beam.positions = #'(-0.3 . -1) cis16 b,16 \once \override Beam.positions = #'(-2 . -3) a,16 g,16 fis,16 e,16 |
  % page 10, system 2
  \once \override Beam.positions = #'(2.5 . 3.2) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  a,,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  a,4 \once \override Rest.extra-offset = #'(0.2 . 0) r8 \once \override Beam.positions = #'(-1.9 . -2.2) g,16 fis,16 \once \override Beam.positions = #'(2.9 . 1.8) e,16 d,16 cis,16 b,,16 |
  \once \override Beam.positions = #'(2.3 . 3.7) a,,8 cis,8 e,8 fis,8 g,4 |
  % page 10, system 3
  fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  d4 r8 \once \override Beam.positions = #'(-0.4 . -0.7) cis16 b,16 \once \override Beam.positions = #'(-1.7 . -2.6) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(2.6 . 2.5) d,8 a,,8 d,8 a,,8 d,8 a,,8 |
  d4 r8 \once \override Beam.positions = #'(-0.3 . -1) cis16 b,16 \once \override Beam.positions = #'(-1.9 . -2.7) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(2.7 . 2) d,8 g,,8 a,,4 a,,4 |
  d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.3) r4 |
  % page 11, system 1
  d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.3) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.3) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  a,,4 \once \override Stem.length = #6.2 cis,4 d,4 |
  d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  \once \override Stem.length = #6.2 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  a,,4 a,4 a,,4 |
  % page 11, system 2
  d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.3) r4 |
  \once \override Stem.length = #6.2 d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  g,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 11, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) e,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  e,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  e,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  a,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  % page 12, system 1
  a,4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.3) r4 |
  R1*3/4 |
  R1*3/4 |
  R1*3/4 |
  % page 12, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  a,,2 a,4 |
  a,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  a,,4 e,4 e,,4 |
  % page 12, system 3
  a,4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-1.9 . -2.2) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis,16 fis,16 \once \override Beam.positions = #'(3.4 . 2.1) e,16 d,16 cis,16 b,,16 |
  \once \override Beam.positions = #'(-4 . -3.8) cis,8 a,,8 e,8 cis,8 cis8 a,8 |
  e4 r8 \once \override Beam.positions = #'(0.1 . -0.2) d16 cis16 \once \override Beam.positions = #'(-1 . -2.3) b,16 a,16 gis,16 fis,16 |
  \once \override Beam.positions = #'(-2.2 . -2.1) \once \override Accidental.extra-offset = #'(-0.1 . 0) gis,8 e,8 b,8 gis,8 d8 b,8 |
  \once \override Beam.positions = #'(-0.2 . -1.1) cis8 a,8 a,4 a,4 |
  % page 13, system 1
  b,4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.7 . 0.2) r4 |
  b,4 b,4 b,4 |
  a,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  a,4 a,4 a,4 |
  \once \override Accidental.extra-offset = #'(-0.2 . 0) gis,4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  % page 13, system 2
  \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis,4 gis,4 gis,4 |
  fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  fis,4 fis,4 fis,4 |
  e,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  a,4 \once \override Rest.extra-offset = #'(0.6 . 0.1) r8 \once \override Beam.positions = #'(-1.8 . -2.2) \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis,16 fis,16 \once \override Beam.positions = #'(3 . 1.9) e,16 d,16 cis,16 b,,16 |
  % page 13, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . 0) cis,8 a,,8 cis,8 a,,8 cis,8 a,,8 |
  e4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(0.1 . -0.2) d16 cis16 \once \override Beam.positions = #'(-0.9 . -2.1) b,16 a,16 gis,16 fis,16 |
  \once \override Accidental.extra-offset = #'(-0.2 . 0) gis,8 e,8 gis,8 e,8 gis,8 e,8 |
  a,8 d,8 e,4 e,4 |
  % page 14, system 1
  a,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1*3/4 |
  R1*3/4 |
  % page 14, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  % page 14, system 3
  \once \override Dots.extra-offset = #'(0.1 . -0.2) a,,2. |
  \once \override Dots.extra-offset = #'(0.1 . 0.1) cis,2. |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) \once \override Stem.length = #6.2 d,2. |
  \once \override Dots.extra-offset = #'(0.4 . -0.1) dis,2. |
  % page 15, system 1
  \once \override Dots.extra-offset = #'(0.2 . 0) e,2. |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.2 . 0) eis,2. |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) fis,2. |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) fis,2. |
  % page 15, system 2
  \once \override Dots.extra-offset = #'(0.3 . 0.1) gis,2. |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) gis,2. |
  a,4 \once \override Rest.extra-offset = #'(0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1*3/4 |
  % page 15, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.4 . 0) R1*3/4 |
  a,,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 r4 |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.3 . -0.2) ais,,2. |
  b,,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 16, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . 0) b,2 \once \override Rest.extra-offset = #'(-0.6 . 0.2) r4 |
  b,,4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 |
  b,,4 fis,4 fis,,4 |
  b,4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.3 . -2) a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.6) fis,16 e,16 d,16 cis,16 |
  \once \override Beam.positions = #'(-3.9 . -4) b,,8 fis,8 b,,8 fis,8 b,,8 fis,8 |
  b,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r8 \once \override Beam.positions = #'(-1.4 . -2) a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.6) fis,16 e,16 d,16 cis,16 |
  % page 16, system 2
  \once \override Beam.positions = #'(2.7 . 3.4) b,,8 e,8 fis,4 fis,,4 |
  \once \override Beam.positions = #'(-4 . -2.8) b,,16 d16 cis16 b,16 \once \override Beam.positions = #'(-1.2 . -1.9) a,16 b,16 a,16 g,16 \once \override Beam.positions = #'(-2.2 . -3) fis,16 g,16 fis,16 e,16 |
  \once \override Stem.length = #6.1 d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.3) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1*3/4 |
  % page 16, system 3
  \once \override Beam.positions = #'(-1.3 . -1.1) g,8 a,8 b,8 \once \override Accidental.extra-offset = #'(-0.4 . 0.1) c8 b,8 a,8 |
  gis,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1*3/4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1*3/4 |
  a,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  % page 17, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0.1) d,4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  \once \override Stem.length = #6 d,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.5 . 0.2) r4 |
  d,4 a,4 a,,4 |
  d,4 r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 |
  % page 17, system 2
  d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  d,4 a,4 a,,4 |
  % page 17, system 3
  d,4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.3 . -0.8) cis16 b,16 \once \override Beam.positions = #'(-1.9 . -3) a,16 g,16 fis,16 e,16 |
  \once \override Beam.positions = #'(2.9 . 2.8) d,8 a,,8 d,8 a,,8 d,8 e,8 |
  \once \override Beam.positions = #'(-3 . -3) fis,8 d,8 fis,8 d,8 fis,8 g,8 |
  \once \override Beam.positions = #'(-2.7 . -4.6) a,8 d8 g,8 e,8 a,8 a,,8 |
  \once \override Beam.positions = #'(-3 . -4.6) d,8 d8 g,8 e,8 a,8 a,,8 |
  d,2. \bar "|."
}

\score {
  <<
    \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #4.23 "Fl." \override InstrumentName.extra-offset = #'(-3.2 . -0.01) } \flute
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.7 "Viol. I" \override InstrumentName.extra-offset = #'(-0.88 . 0.04) } \violinOne
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.7 "Viol. II" \override InstrumentName.extra-offset = #'(-0.36 . 0.04) } \violinTwo
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.7 "Viola" \override InstrumentName.extra-offset = #'(-1.94 . -0.04) } \viola
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.9 \override #'(baseline-skip . 2.1) \center-column { Vc. Bass } \override InstrumentName.extra-offset = #'(-2.23 . -0.35) } \bassi
    >>
    \new PianoStaff \with { instrumentName = \markup \fontsize #2.2 "Cemb." \override InstrumentName.extra-offset = #'(0.67 . 0.38) } <<
      \new Staff \with { } \upper
      \new Staff \with { } \lower
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override LeftEdge.space-alist.clef = #'(extra-space . 0.66) \override Clef.space-alist.key-signature = #'(minimum-space . 3.05) } \context { \Staff \override KeySignature.padding = #0 } }
}
