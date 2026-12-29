\version "2.26.0"

% Antonio Vivaldi, Concerto for Flute and String Orchestra, Op. 10, No. 3, RV 428, first movement, Allegro, printed pages 1 to 8.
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
  indent = 21.63\mm
  short-indent = 0\mm
  ragged-right = ##f
  system-separator-markup = \markup \center-align \vcenter \combine \beam #2.6 #0.55 #0.55 \raise #0.9 \beam #2.6 #0.55 #0.55
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 1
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
  \autoBreaksOff \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.9 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 28.67) (alignment-distances . (6.69 7.16 7.95 7.12 10.59 10.73)))
  \euterpes-bars "31.87 55.04 78.48 101.64"
  \euterpes-places "10.92 14.18 16.04 19.08 21.01 22.7 24.1 25.74 27.09 29.75 | 33.83 36.97 38.83 41.78 43.66 45.49 46.94 48.58 50.16 52.73 | 57.13 60.2 62.27 65.48 67.2 68.82 70.46 72.05 73.4 76.11 | 80.45 83.79 85.79 89.12 91.04 92.82 94.7 96.29 98.13"
  r2-\tweak extra-offset #'(-4.79 . 0.28) ^\markup \bold \fontsize #3 "Allegro" \once \override Rest.extra-offset = #'(0.2 . 0) r16 \once \override Beam.positions = #'(-2.1 . -1) d'16-\tweak extra-offset #'(-0.42 . -0.42) \f fis'16 a'16 d''4 |
  r2 \once \override Rest.extra-offset = #'(0.3 . -0.1) r16 \once \override Beam.positions = #'(-3.7 . -2.7) a16 cis'16 e'16 \once \override Stem.length = #7.6 a'4 |
  r2 \once \override Rest.extra-offset = #'(0.3 . 0) r16 \once \override Beam.positions = #'(-2.2 . -1.1) d'16 fis'16 a'16 d''4 |
  \once \override Rest.extra-offset = #'(0.1 . 0) r2 \once \override Rest.extra-offset = #'(0.1 . -0.2) r16 \once \override Beam.positions = #'(-3.5 . -2.4) a16 cis'16 e'16 \once \override Stem.length = #7.4 a'4 |
  % page 1, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.76) (Y-offset . 95.04) (alignment-distances . (6.72 6.74 7.31 7.31 9.78 9.81)))
  \euterpes-separator "none"
  \euterpes-bars "32.52 58.44 86.12 112.05"
  \euterpes-places "8.94 12.26 14.28 17.77 19.89 21.66 23.69 25.47 27.21 30.06 | 34.74 38.2 40.25 43.6 45.73 47.59 49.33 51.26 53 55.92 | 60.58 64.2 66.54 70.19 72.5 74.58 76.37 78.45 80.42 83.32 | 88.32 91.75 94.26 97.64 99.84 104.26 106.26 108.24 110.24"
  \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) r2 \once \override Rest.extra-offset = #'(0.1 . -0.1) r16 d'16 g'16 b'16 d''4 |
  \once \override Rest.extra-offset = #'(-0.1 . 0) r2 \once \override Rest.extra-offset = #'(0.2 . -0.1) r16 \once \override Beam.positions = #'(-2.8 . -1.9) cis'16 fis'16 a'16 cis''4 |
  r2 \once \override Rest.extra-offset = #'(0.1 . -0.1) r16 \once \override Beam.positions = #'(-3.1 . -1.8) b16 e'16 g'16 b'4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 2, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.12) (Y-offset . 3.13) (alignment-distances . (7.07 7.05 7.03 6.99 9.81 10.31)))
  \euterpes-bars "28.49 52.56 75.15 96.5 112.4"
  \euterpes-places "8.31 11.37 12.79 14.1 15.5 16.78 18.18 19.6 20.93 22.33 23.88 25.52 27.26 | 30.27 32.81 35.37 37.82 39.62 41.25 43.77 46.14 47.88 50.67 | 54.59 57.94 60.51 62.08 63.58 66.18 68.44 70.09 73.03 | 77.01 80.83 83.2 84.77 86.47 88.73 90.47 92.18 94.63 | 98.34 101.57 103.94 105.58 108.96 111.33"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-25.09 . 9.27) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "2"
  % facsimile only: end
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  R1 |
  R1 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.1 . 0.59) \mark \markup \bold \fontsize #0.5 "A" \shape #'((0.2 . 0.17) (0.61 . 0.37) (-0.46 . 0.2) (-0.05 . 0.14)) Tie a'4~-\tweak extra-offset #'(-0.21 . 0.11) _\markup \bold \italic \fontsize #0 "a piacimento" \once \override Beam.positions = #'(-0.1 . 0.2) \once \override Dots.extra-offset = #'(0.2 . -0.3) a'8. b'16 \shape #'((0.27 . 0.26) (0.67 . 0.41) (-0.56 . 0.34) (-0.16 . 0.24)) Tie a'4~ \once \override Beam.positions = #'(-0.2 . 0.2) \once \override Dots.extra-offset = #'(0.2 . -0.3) a'8. d''16 |
  % page 2, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 68.41))
  \euterpes-separator "-1.07 0.22"
  \euterpes-bars "31.52 75.94 112.26"
  \euterpes-places "6.28 10.43 12.6 15.02 17 19.03 23.47 25.59 27.62 29.94 | 33.41 35.73 37.81 39.98 42.01 44.23 46.4 48.53 50.56 52.3 53.89 55.53 57.03 58.77 60.26 61.91 63.5 65.09 66.73 68.28 69.92 71.56 73.35 74.9 | 77.84 79.53 81.03 82.72 84.26 85.86 87.4 89.14 90.69 92.38 94.02 95.61 97.25 98.85 100.39 102.08 103.58 107.92 110.97"
  \once \override Staff.KeySignature.extra-offset = #'(-1.3 . -0.1) \shape #'((0 . -0.02) (1.01 . 0.6) (-0.17 . 0.62) (0.84 . -0.14)) Tie a'4~ a'16 d''16 a'16 d''16 \shape #'((0.29 . -0.21) (1.03 . 0.31) (-0.82 . 0.14) (-0.07 . 0.03)) Tie a'4~ \once \override Beam.positions = #'(-0.2 . -0.1) a'16 d''16 a'16 d''16 |
  a'16 d''16 a'16 d''16 a'16 d''16 a'16 d''16 \once \override Beam.positions = #'(-0.9 . -0.9) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-0.9 . -0.8) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-0.9 . -0.9) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-1 . -0.9) a'32[ d''32 a'32 d''32] |
  \once \override Beam.positions = #'(-1 . -0.9) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-1 . -0.9) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-1 . -0.9) a'32[ d''32 a'32 d''32] \once \override Beam.positions = #'(-0.9 . -0.9) a'32[ d''32 a'32 d''32] \shape #'((-0.21 . 0.95) (0.12 . 1.19) (0.65 . 0.99) (0.98 . 0.57)) Tie d'4~ \once \override Beam.positions = #'(-2.3 . -1) d'8. d''16 |
  % page 2, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.1) (Y-offset . 81.75))
  \euterpes-separator "-0.86 -0.5"
  \euterpes-bars "28.57 59.37 91.98 112.26"
  \euterpes-places "6.23 10.91 15.21 17.67 22.55 26.56 | 30.91 35.83 39.98 42.45 47.37 49.64 51.38 53.07 54.62 56.4 58 | 61.67 65.29 68.62 72.09 75.43 80.11 82.53 84.12 85.86 87.6 89.24 90.93 | 94.26 97.54 100.78 103.97 107.15"
  \once \override Staff.KeySignature.extra-offset = #'(-1.3 . -0.2) \shape #'((0.15 . 0.09) (1.1 . 0.51) (-0.74 . 0.47) (0.21 . 0.28)) Tie a'4~-\tweak extra-offset #'(0.07 . -0.07) \trill \once \override Beam.positions = #'(-0.2 . 0.2) \once \override Dots.extra-offset = #'(0.6 . -0.6) a'8. d''16 \shape #'((0.6 . 0.98) (0.73 . 0.85) (0.29 . 1.06) (0.42 . 0.76)) Tie d'4~-\tweak extra-offset #'(0.36 . 0.28) \trill \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8. d''16 |
  \shape #'((0.32 . 0.21) (1.54 . 0.69) (-0.19 . 0.57) (1.04 . -0.36)) Tie \once \override Stem.length = #6.6 a'4~-\tweak extra-offset #'(0.14 . -0.14) \trill \once \override Dots.extra-offset = #'(0.6 . -0.4) a'8. d''16 \shape #'((-0.07 . 0.9) (1.02 . 1.18) (-0.03 . 1.22) (1.05 . 0.62)) Tie d'4~-\tweak extra-offset #'(0.37 . 0.31) \trill \once \override Beam.positions = #'(-2.8 . -0.4) d'16 e'32 fis'32 g'32 a'32 b'32 cis''32 |
  d''8 d''8 d''8 d''8 \shape #'((0.63 . 0.98) (1.07 . 0.83) (-0.6 . 0.82) (-0.16 . 0.79)) Tie d'4~-\tweak extra-offset #'(0.14 . 0.07) \trill \once \override Beam.positions = #'(-3.1 . -1.1) d'16 e'32 fis'32 g'32 a'32 b'32 cis''32 |
  d''8 d''8 d''8 d''8 d'2-\tweak extra-offset #'(0.1 . 0.07) \trill\fermata |
  % page 2, system 4
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.17) (Y-offset . 95.28) (alignment-distances . (7.19 7.26 7.95 7.62 9.87 11)))
  \euterpes-separator "-0.6 -0.22"
  \euterpes-bars "27.68 49.04 69.89 91.53 112.67"
  \euterpes-places "8.23 11.22 12.86 15.71 17.44 18.85 20.35 21.8 23.35 25.76 | 29.69 32.57 34.29 37.06 38.79 40.29 41.71 43.24 44.78 47.17 | 50.77 53.62 55.31 58.14 59.74 61.25 62.7 64.05 65.63 67.91 | 71.75 74.36 76.13 79.12 80.66 82.11 83.46 84.86 86.22 88.69 90.27 | 93.51 95.84 97.5 99.16 101.51 103.89 107.15 109.66 111.33"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Score.RehearsalMark.extra-offset = #'(-0.11 . -0.07) \mark \markup \bold \fontsize #0.5 "B" r2 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r16 \once \override Beam.positions = #'(-2.2 . -0.9) d'16-\tweak extra-offset #'(-0.35 . -0.49) \f fis'16 a'16 d''4 |
  r2 \once \override Rest.extra-offset = #'(0.2 . -0.1) r16 \once \override Beam.positions = #'(-3.6 . -2.4) a16 cis'16 e'16 a'4 |
  \once \override Rest.extra-offset = #'(-0.1 . 0) r2 r16 d'16 fis'16 a'16 d''4 |
  r2 r16 \once \override Beam.positions = #'(-3.7 . -2.5) a16 cis'16 e'16 a'8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 3, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 4.75) (alignment-distances . (5.86 5.9 5.86 5.84 8.11 8.54)))
  \euterpes-bars "31.33 53.25 77.84 111.79"
  \euterpes-places "8.3 11.4 13.42 15.5 18.52 21.46 24.14 26.65 29.26 | 33.37 35.83 38.49 40.95 43.41 45.97 48.48 51.04 | 55.24 57.75 60.46 62.97 65.62 67.36 69.08 70.91 72.67 75.48 76.63 | 79.82 81.66 83.44 85.23 87.16 89.83 90.93 92.86 94.6 96.36 98.22 100.15 101.7 103.14 104.69 106.19 107.63 109.18 110.73"
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) \once \override Rest.extra-offset = #'(0.1 . 0) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(152.75 . 9.21) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "3"
  % facsimile only: end
  r2 d'8-\tweak extra-offset #'(0.3 . 0.1) -.-\tweak extra-offset #'(-0.37 . 0.3) \p d'8-\tweak extra-offset #'(0.1 . 0) -. d'8-\tweak extra-offset #'(0.2 . 0.1) -. d'8-\tweak extra-offset #'(0.1 . 0) -. |
  \once \override Beam.positions = #'(-2 . -2.2) a'8 d'8-\tweak extra-offset #'(0.3 . 0.1) -. d'8-\tweak extra-offset #'(0.3 . 0) -. d'8-\tweak extra-offset #'(0.1 . 0.1) -. b'8 d'8-. d'8-\tweak extra-offset #'(0 . 0.1) -. d'8-. |
  cis''8 d'8-. d'8-\tweak extra-offset #'(0.1 . 0.1) -. d'8-. \shape #'((-0.49 . 0.45) (1.5 . 0.51) (-0.79 . 0.62) (1.2 . 0.51)) Tie d''4~ \once \override Beam.positions = #'(-1 . -2.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) d''8. d'16 |
  \shape #'((-0.63 . 0.49) (1.49 . 0.61) (-0.95 . 0.42) (1.17 . 0.35)) Tie d''4~ \once \override Beam.positions = #'(-1.1 . -2.3) \once \override Dots.extra-offset = #'(0.3 . -0.1) d''8. d'16 \shape #'((-0.63 . 0.3) (0.38 . 0.69) (0.19 . 0.61) (1.2 . 0.39)) Tie d''4~ \once \override Beam.positions = #'(-2.7 . -2.7) d''32[ d'32 e'32 fis'32] \once \override Beam.positions = #'(-1.1 . -0.7) g'32[ a'32 b'32 cis''32] |
  % page 3, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.14) (Y-offset . 55.54) (alignment-distances . (6.68 5.86 5.81 5.86 8.19 8.52)))
  \euterpes-separator "-0.74 -0.67"
  \euterpes-bars "33.73 57.23 84.65 111.79"
  \euterpes-places "8.31 11.3 12.94 15.84 17.53 19.2 20.72 22.33 24.05 25.21 26.46 27.77 29.07 30.38 31.58 32.84 | 35.49 38.39 40.08 42.83 44.47 46.16 47.73 49.4 50.99 52.73 54.32 55.92 | 59.23 60.72 62.29 63.93 65.62 67.22 68.91 70.53 72.14 73.74 75.23 76.88 78.57 80.11 81.75 83.37 | 86.58 88.15 89.77 91.34 93.1 94.67 96.29 97.86 99.43 101.14 102.66 104.23 105.8 107.37 108.89 110.44"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-1.1 . -2.2) d''8. d'16 \once \override Beam.positions = #'(-1.1 . -2.2) \once \override Dots.extra-offset = #'(0.1 . 0) d''8. d'16 \shape #'((-0.42 . 0.3) (0.39 . 0.49) (0.42 . 0.51) (1.23 . 0.34)) Tie d''4~ \once \override Beam.positions = #'(-2.8 . -2.8) d''32[ d'32 e'32 fis'32] \once \override Beam.positions = #'(-1.2 . -0.4) g'32[ a'32 b'32 cis''32] |
  \once \override Beam.positions = #'(-1 . -2.1) \once \override Dots.extra-offset = #'(0.1 . 0) d''8. d'16 \once \override Beam.positions = #'(-1.1 . -2.3) \once \override Dots.extra-offset = #'(0.1 . -0.1) d''8. d'16 d''4 r16 \once \override Beam.positions = #'(-1.2 . -0.1) fis'16 g'16 a'16 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.18 . -0.08) \mark \markup \bold \fontsize #0.5 "C" \once \override Beam.positions = #'(-2 . -2) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2.1 . -2) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.7) e'16 cis'16 e'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.7) e'16 cis'16 e'16 a'16 |
  \once \override Beam.positions = #'(-2 . -1.9) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2 . -2) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.7) e'16 cis'16 e'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.8) e'16 cis'16 e'16 a'16 |
  % page 3, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.24) (Y-offset . 108.95) (alignment-distances . (6.68 5.88 5.83 5.86 8.09 8.49)))
  \euterpes-separator "-0.5 -0.47"
  \euterpes-bars "33.06 59.63 86.24 111.98"
  \euterpes-places "8.31 9.85 11.45 13.09 14.59 16.08 17.76 19.22 20.84 22.38 24 25.5 27.04 28.59 30.13 31.68 | 35.06 36.92 38.39 39.94 41.53 43.03 44.52 46.14 47.61 49.23 50.8 52.4 53.89 55.36 56.89 58.53 | 61.62 63.79 65.19 66.81 68.23 69.8 71.33 72.92 74.46 75.98 77.46 79 80.45 82.04 83.54 85.13 | 88.37 89.8 91.27 92.72 94.31 95.73 97.3 98.8 100.3 101.82 103.34 104.89 106.33 107.83 109.33 110.92"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-1.3 . -2.2) fis'8 d'8 r16 \once \override Beam.positions = #'(-1.2 . -0.3) fis'16 g'16 a'16 \once \override Beam.positions = #'(-1.9 . -1.9) g'16 e'16 g'16 b'16 \once \override Beam.positions = #'(-1.9 . -1.9) g'16 e'16 g'16 b'16 |
  \once \override Beam.positions = #'(-2.1 . -2) fis'16 \once \override Accidental.extra-offset = #'(-0.1 . -0.1) dis'16 fis'16 b'16 \once \override Beam.positions = #'(-2.1 . -2) fis'16 dis'16 fis'16 b'16 \once \override Beam.positions = #'(-2 . -2) g'16 e'16 g'16 b'16 \once \override Beam.positions = #'(-1.9 . -1.9) g'16 e'16 g'16 b'16 |
  fis'16 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) dis'16 fis'16 b'16 \once \override Beam.positions = #'(-2 . -1.9) fis'16 dis'16 fis'16 b'16 \once \override Beam.positions = #'(-1 . -1.4) g'8 e'8 \once \override Rest.extra-offset = #'(0.1 . 0) r16 b'16 cis''16 b'16 |
  \once \override Beam.positions = #'(-1.1 . -1.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) ais'16 fis'16 ais'16 cis''16 ais'16 fis'16 ais'16 cis''16 \once \override Beam.positions = #'(-1.1 . -1.1) b'16 fis'16 b'16 d''16 \once \override Beam.positions = #'(-1.1 . -1) b'16 fis'16 b'16 d''16 |
  % page 4, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.1) (Y-offset . 5.34) (alignment-distances . (7.22 5.8 5.76 5.79 8.21 7.99)))
  \euterpes-bars "33.95 59.63 86.91 112.4"
  \euterpes-places "8.21 9.99 11.63 13.16 14.77 16.56 18.11 19.84 21.53 23.2 24.67 26.36 28 29.67 31.43 33.03 | 36.12 37.66 39.45 40.99 42.73 44.28 45.87 47.42 49.35 51.52 52.92 54.66 56.98 58.48 | 61.52 63.26 64.9 66.54 68.23 69.82 71.51 73.25 74.82 77.36 79.12 80.83 82.35 84.02 85.78 | 88.66 91.41 93.12 94.74 96.36 97.97 99.69 101.31 103.82 105.12 106.81 109.37 110.82"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-1.1 . -1) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-11.63 . 8.36) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "4"
  % facsimile only: end
  ais'16 fis'16 ais'16 cis''16 \once \override Beam.positions = #'(-1.1 . -1.1) ais'16 fis'16 ais'16 cis''16 \once \override Beam.positions = #'(-1.1 . -1.1) b'16 fis'16 b'16 d''16 \once \override Beam.positions = #'(-1.1 . -1.2) b'16 fis'16 b'16 d''16 |
  \once \override Beam.positions = #'(-0.4 . -1.3) \once \override Accidental.extra-offset = #'(-0.2 . -0.1) ais'8 fis'8 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Beam.positions = #'(-0.2 . -1.4) \once \override Dots.extra-offset = #'(0.2 . 0) d''8. fis'16 \once \override Beam.positions = #'(-0.2 . -1.2) \once \override Dots.extra-offset = #'(0.3 . 0) d''8. fis'16 |
  \once \override Beam.positions = #'(-0.2 . -1.4) \once \override Dots.extra-offset = #'(0.7 . 0.2) d''8. fis'16 \once \override Beam.positions = #'(-0.2 . -1.3) \once \override Dots.extra-offset = #'(0.3 . -0.1) d''8. fis'16 \once \override Beam.positions = #'(-2 . -1.2) e'8 e'16 fis'16 g'16 fis'16 g'16 fis'16 |
  e'8 e'16 fis'16 \once \override Beam.positions = #'(-1.1 . -2.1) g'16 fis'16 g'16 e'16 \once \override Beam.positions = #'(-0.3 . -1.8) \once \override Dots.extra-offset = #'(0.5 . -0.6) cis''8. e'16 \once \override Beam.positions = #'(-0.3 . -1.9) \once \override Dots.extra-offset = #'(0.5 . -0.5) cis''8. e'16 |
  % page 4, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.12) (Y-offset . 57.49) (alignment-distances . (6.56 5.71 5.79 5.74 8.09 7.99)))
  \euterpes-separator "-0.93 -0.59"
  \euterpes-bars "33.71 59.37 86.46 112.33"
  \euterpes-places "8.13 9.92 11.59 13.23 14.8 16.59 18.11 19.75 21.37 24.07 25.76 27.45 29.07 30.68 32.4 | 35.75 38.41 40.05 41.74 43.36 45.03 46.69 48.33 51.01 52.37 54.01 56.47 58.02 | 61.15 62.75 64.46 66.13 67.77 69.27 70.98 72.67 74.39 77.04 78.68 80.33 81.82 83.56 85.3 | 88.56 91.14 92.74 94.52 96.02 97.81 99.3 101.02 103.7 105.19 106.74 109.35 110.8"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-0.3 . -2.1) \once \override Dots.extra-offset = #'(0.4 . -0.5) cis''8. e'16 \once \override Beam.positions = #'(-0.1 . -1.9) \once \override Dots.extra-offset = #'(0.4 . -0.5) cis''8. e'16 d'8 d'16 e'16 fis'16 e'16 fis'16 e'16 |
  d'8 d'16 e'16 \once \override Beam.positions = #'(-2 . -2.2) fis'16 e'16 fis'16 d'16 \once \override Dots.extra-offset = #'(0.1 . -0.2) b'8. d'16 \once \override Beam.positions = #'(-1 . -2.2) \once \override Dots.extra-offset = #'(0.2 . -0.3) b'8. d'16 |
  \once \override Dots.extra-offset = #'(0.1 . -0.1) b'8. d'16 \once \override Beam.positions = #'(-1.1 . -2.3) \once \override Dots.extra-offset = #'(0.2 . -0.1) b'8. d'16 \once \override Beam.positions = #'(-2.9 . -2.6) cis'8 cis'16 d'16 e'16 d'16 e'16 d'16 |
  cis'8 cis'16 d'16 \once \override Beam.positions = #'(-2.1 . -2.7) e'16 d'16 e'16 cis'16 \once \override Beam.positions = #'(-1.3 . -3) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.6 . -0.4) ais'8. cis'16 \once \override Dots.extra-offset = #'(0.3 . -0.3) ais'8. cis'16 |
  % page 4, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.14) (Y-offset . 107.04) (alignment-distances . (5.73 5.73 6.53 6.54 8.19 9.06)))
  \euterpes-separator "-0.76 -0.32"
  \euterpes-bars "26.59 46.01 68.08 90.34 112.36"
  \euterpes-places "8.11 9.41 10.64 11.95 13.18 14.44 15.76 17.07 18.35 20.21 21.29 22.55 24.6 25.74 | 28.39 30.56 31.58 32.54 34.55 35.54 36.55 39.81 41.68 44.78 | 48.1 50.61 53.11 55.78 58.74 61.75 63.64 66.62 | 70.3 72.9 75.32 77.83 80.74 83.94 85.81 88.98 | 92.46 95.05 97.59 100.04 103.19 106.01 107.87 110.78"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-1.6 . -2.9) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.3 . -0.4) ais'8. cis'16 \once \override Dots.extra-offset = #'(0.3 . -0.5) ais'8. cis'16 \once \override Beam.positions = #'(-1.1 . -2.1) b'8. d'16 \once \override Beam.positions = #'(-1.1 . -2.2) \once \override Dots.extra-offset = #'(0.1 . 0) b'8. d'16 |
  \once \override Beam.positions = #'(-2.7 . -2.7) \once \override Dots.extra-offset = #'(0.2 . 0) cis'8.[ b'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) cis'8. \once \override Accidental.extra-offset = #'(-0.2 . -0.1) ais'16] b'4-\tweak extra-offset #'(-0.08 . 2.19) \f \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Score.RehearsalMark.extra-offset = #'(0.24 . -0.14) \mark \markup \bold \fontsize #0.5 "D" \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  R1 |
  % page 5, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.14) (Y-offset . 5.28) (alignment-distances . (5.91 6.45 5.93 6.6 8.12 9.31)))
  \euterpes-bars "31.47 56.06 74.6 93.53 111.93"
  \euterpes-places "8.28 10.94 13.58 16.59 18.49 20.23 22.91 24.72 26.53 29.12 | 34.02 38.05 40.7 42.64 44.61 47.2 49.09 51.03 53.61 | 57.68 60.02 62.29 64.32 66.59 68.62 70.84 73.01 | 76.83 78.95 81.17 83.3 85.42 87.65 89.72 91.94 | 95.37 97.54 99.62 101.7 103.73 105.75 108.02 110.1"
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(137.48 . 7.3) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "5"
  % facsimile only: end
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override Beam.positions = #'(-2.7 . -2.8) b8-\tweak extra-offset #'(0.4 . -0.1) -.-\tweak extra-offset #'(0.06 . 0.34) \p b8-\tweak extra-offset #'(0.2 . 0) -. b8-\tweak extra-offset #'(0.2 . 0) -. b8-\tweak extra-offset #'(0.3 . -0.1) -. \once \override Beam.positions = #'(-2.2 . -2.2) \once \override Accidental.extra-offset = #'(-0.1 . -0.1) c'8-\tweak extra-offset #'(0.3 . -0.1) -. c'8-\tweak extra-offset #'(0.6 . 0.1) -. c'8-\tweak extra-offset #'(0.3 . 0) -. c'8-. |
  \once \override Beam.positions = #'(-2.3 . -2.2) \once \override Accidental.extra-offset = #'(0 . -0.1) cis'!8-\tweak extra-offset #'(0.5 . 0) -. cis'8-\tweak extra-offset #'(0.3 . 0.1) -. cis'8-\tweak extra-offset #'(0.2 . 0) -. cis'8-\tweak extra-offset #'(0.2 . -0.1) -. d'8-\tweak extra-offset #'(0.4 . -0.1) -. d'8-\tweak extra-offset #'(0.2 . 0.1) -. d'8-\tweak extra-offset #'(0.3 . 0) -. d'8-\tweak extra-offset #'(0.3 . 0) -. |
  dis'8-\tweak extra-offset #'(0.1 . 0) -. dis'8-\tweak extra-offset #'(0.3 . -0.1) -. dis'8-\tweak extra-offset #'(0.3 . 0.1) -. dis'8-\tweak extra-offset #'(0.1 . 0) -. e'8-\tweak extra-offset #'(0.3 . 0.1) -. e'8-\tweak extra-offset #'(0.1 . 0.1) -. e'8-\tweak extra-offset #'(0.2 . 0.2) -. e'8-. |
  % page 5, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.07) (Y-offset . 58.23) (alignment-distances . (6.21 6.55 5.76 5.75 7.97 8.5)))
  \euterpes-separator "-0.64 -0.24"
  \euterpes-bars "31.26 59.73 85.62 111.76"
  \euterpes-places "8.28 10.84 13.45 16.15 18.9 20.93 22.7 24.46 26.27 29.14 | 33.11 35.25 36.99 38.78 40.47 43.29 45.9 47.69 49.62 51.31 53.04 54.73 56.57 58.36 | 61.6 63.67 65.41 67.19 69.03 70.82 72.6 74.34 76.06 79.29 81.27 84.34 | 87.57 89.75 91.43 93.2 95.08 96.7 98.39 100.22 101.88 104.5 107.1 109.66"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) eis'8-\tweak extra-offset #'(0 . 0.2) -. eis'8-\tweak extra-offset #'(0.1 . 0.1) -. eis'8-\tweak extra-offset #'(0.2 . 0.1) -. eis'8-\tweak extra-offset #'(0.1 . 0.1) -. \once \override Dots.extra-offset = #'(0.3 . 0) fis'4. \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis'8 |
  \once \override Dots.extra-offset = #'(0.3 . 0.2) fis'4. \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'8 fis'16 gis'16 fis'16 gis'16 fis'16 gis'16 fis'16 gis'16 |
  fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 gis'16 fis'16 gis'16 fis'16 gis'16 fis'2-\tweak extra-offset #'(0.28 . 0.28) \trill |
  r2 fis'8 fis'8 fis'8 fis'8 |
  % page 5, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.02) (Y-offset . 107.63) (alignment-distances . (5.76 5.65 5.79 5.68 8.33 8.48)))
  \euterpes-separator "-0.62 -0.14"
  \euterpes-bars "29.37 52.75 80.05 111.71"
  \euterpes-places "8.33 11.06 13.71 16.37 19.29 21.71 24.6 27.19 | 31.53 34.33 37.06 39.69 42.4 45.05 47.83 50.48 | 54.64 56.52 58.26 60.14 61.86 64.78 67.64 69.44 71.18 73.03 74.87 77.57 | 81.97 83.76 85.69 87.52 89.55 91.29 93.17 94.96 96.99 98.87 100.8 102.64 104.52 106.5 108.38 110.17"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-1 . -0.9) g'8 g'8 g'8 g'8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'8 gis'8 gis'8 gis'8 |
  a'8 a'8 a'8 a'8 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) ais'8 ais'8 ais'8 ais'8 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.03 . 0.43) \mark \markup \bold \fontsize #0.5 "E" \once \override Dots.extra-offset = #'(0.4 . 0) b'4. \once \override Stem.length = #8.7 cis''8 \once \override Dots.extra-offset = #'(0.3 . 0) b'4. \once \override Stem.length = #8.8 cis''8 |
  b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 |
  % page 6, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.21) (Y-offset . 5.18) (alignment-distances . (5.89 5.86 5.92 5.88 8.21 8.45)))
  \euterpes-bars "33.09 59.56 85.43 111.9"
  \euterpes-places "8.19 11.83 13.79 17.07 18.91 20.79 22.67 24.48 26.25 28.03 29.87 31.75 | 34.97 37.79 40.56 43.56 46.05 49.16 51.12 52.83 54.59 56.45 58.45 | 61.57 64.25 67.05 69.78 72.68 75.38 77.24 78.88 80.67 82.38 84.24 | 87.33 89.99 92.69 95.4 98.51 101.12 102.98 104.64 106.5 108.07 110.03"
  \once \override Staff.KeySignature.extra-offset = #'(0.6 . -0.1) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-11.56 . 8.82) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "6"
  % facsimile only: end
  b'2-\tweak extra-offset #'(0.5 . 0.35) \trill \once \override Rest.extra-offset = #'(0.2 . 0) r2 |
  \once \override Beam.positions = #'(-1 . -1) d''8 fis'8 b'8 d''8 \once \override Beam.positions = #'(-0.9 . -1.2) cis''8[ fis'16 g'16 a'16 g'16 a'16 fis'16] |
  \once \override Beam.positions = #'(-2 . -1.9) b'8 e'8 g'8 b'8 \once \override Beam.positions = #'(-2 . -2.1) a'8 d'16 e'16 \once \override Beam.positions = #'(-2 . -2.1) fis'16 e'16 fis'16 d'16 |
  \once \override Beam.positions = #'(-2.2 . -2.1) g'8 cis'8 e'8 g'8 \once \override Beam.positions = #'(-2.1 . -2.1) fis'8 d'16 e'16 fis'16 e'16 fis'16 d'16 |
  % page 6, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.12) (Y-offset . 56.27) (alignment-distances . (7.43 5.9 5.78 5.85 8.25 8.05)))
  \euterpes-separator "-0.29 -0.35"
  \euterpes-bars "31.99 48.94 69.46 89.5 111.81"
  \euterpes-places "8.16 10.65 12.19 13.81 15.43 17 18.52 20.16 21.61 23.03 24.75 26.17 27.79 29.38 31.07 | 33.87 37.01 40.3 43.44 44.93 46.57 48.02 | 50.9 54.21 55.56 57.15 58.89 60.31 63.57 65.22 66.81 68.45 | 71.15 74.53 76.08 77.58 79.07 80.81 83.76 85.45 86.94 88.49 | 91.31 93.61 95.78 97.13 98.68 100.13 101.72 103.89 106.26 107.76 109.3 110.9"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis'8 e'16 fis'16 \once \override Beam.positions = #'(-1.9 . -2) gis'16 fis'16 gis'16 e'16 \once \override Beam.positions = #'(-2.8 . -2.8) a'16 e'16 cis'16 e'16 \once \override Beam.positions = #'(-2.9 . -2.8) a'16 e'16 cis'16 e'16 |
  a'4-\tweak extra-offset #'(0.21 . 0.35) \trill a'4-\tweak extra-offset #'(0.36 . 0.28) \trill a'4-\tweak extra-offset #'(0.14 . 0.28) \trill r16 b'16 a'16 b'16 |
  \once \override Stem.length = #8.4 cis''4-\tweak extra-offset #'(0.36 . 0.28) \trill \once \override Stem.length = #8.4 cis''4-\tweak extra-offset #'(0.21 . 0.14) \trill cis''4-\tweak extra-offset #'(0.29 . 0.14) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r16 d''16 cis''16 d''16 |
  e''4-\tweak extra-offset #'(0.36 . 0.21) \trill e''4-\tweak extra-offset #'(0.28 . 0.28) \trill e''4-\tweak extra-offset #'(0.14 . 0.21) \trill r16 e''16 cis''16 e''16 |
  a'8 a'8 a'8 a'8 a'4-\tweak extra-offset #'(0.29 . 0) \trill \once \override Rest.extra-offset = #'(0.3 . -0.1) r16 cis''16 a'16 cis''16 |
  % page 6, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.1) (Y-offset . 109.75) (alignment-distances . (6.68 5.9 5.93 5.83 8.28 8)))
  \euterpes-separator "-0.69 -0.34"
  \euterpes-bars "30.61 57.11 84.6 111.98"
  \euterpes-places "8.25 10.82 13.28 15.11 16.44 18.06 19.6 22.02 24.67 26.12 27.69 29.79 | 32.37 34.14 35.88 37.18 38.87 40.46 41.86 43.6 44.96 46.69 48.09 49.83 51.57 53.07 54.47 56.25 | 58.81 60.48 62.07 63.84 65.57 67.17 68.81 70.4 71.83 73.57 75.25 76.87 78.56 80.3 81.75 83.44 | 86.34 88 89.65 91.31 93.05 94.55 96.04 97.88 99.38 101.23 102.83 104.37 106.04 107.63 109.18 110.77"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) e'8 e'8 e'8 e'8 e'4-\tweak extra-offset #'(0.36 . 0.42) \trill r16 \once \override Beam.positions = #'(-2 . -0.8) e'16 fis'16 \once \override Accidental.extra-offset = #'(-0.2 . 0) gis'16 |
  a'16 b'16 a'16 b'16 \once \override Beam.positions = #'(-1.1 . 0.3) a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 \once \override Beam.positions = #'(-0.1 . -0.2) a'16 b'16 a'16 b'16 |
  \shape #'((-1.41 . -0.82) (0.93 . 1.07) (-1.49 . 1.65) (0.85 . -0.33)) Tie a'4~ a'16 b'16 a'16 b'16 \shape #'((1.15 . 0.34) (5.97 . 0.69) (-3.51 . 0.89) (1.31 . -0.44)) Tie a'2~-\tweak extra-offset #'(0.57 . 0) \trill |
  \shape #'((-0.1 . -0.19) (4.31 . 0.78) (-3.66 . 0.83) (0.76 . -0.16)) Tie a'2~ a'4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r4 |
  % page 7, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.19) (Y-offset . 4.00) (alignment-distances . (6.87 5.88 5.88 5.83 8.31 8.36)))
  \euterpes-bars "33.21 58.32 86.96 111.74"
  \euterpes-places "8.16 9.76 11.3 13.14 14.68 16.23 17.8 19.46 21.06 22.7 24.15 25.84 27.45 29.02 30.62 32.4 | 35.28 37.81 40.36 42.88 45.56 47.66 49.09 50.85 52.27 53.89 55.51 57.22 | 60 61.76 63.4 65.14 66.66 68.52 70.17 71.9 73.52 75.62 77.38 79.05 80.74 82.43 84.14 85.86 | 88.71 91.41 94.02 96.36 98.84 100.64 102.25 103.92 105.63 107.25 108.89 110.58"
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2.1 . -2) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(152.32 . 8.9) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "7"
  % facsimile only: end
  fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2 . -2) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.7) e'16 cis'16 e'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.8) e'16 cis'16 e'16 a'16 |
  \once \override Score.RehearsalMark.extra-offset = #'(0.52 . -0.2) \mark \markup \bold \fontsize #0.5 "F" \once \override Beam.positions = #'(-1.3 . -2.2) fis'8-\tweak extra-offset #'(-0.79 . 0.47) \f d'8 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 fis'16-\tweak extra-offset #'(-0.3 . -0.12) \p \once \override Accidental.extra-offset = #'(-0.3 . -0.1) dis'16 fis'16 b'16 \once \override Beam.positions = #'(-2.1 . -1.9) fis'16 dis'16 fis'16 b'16 |
  \once \override Beam.positions = #'(-2 . -1.9) g'16 e'16 g'16 b'16 \once \override Beam.positions = #'(-2 . -2) g'16 e'16 g'16 b'16 \once \override Beam.positions = #'(-2.1 . -2.1) fis'16 \once \override Accidental.extra-offset = #'(-0.3 . 0) dis'16 fis'16 b'16 \once \override Beam.positions = #'(-2.1 . -2.1) fis'16 dis'16 fis'16 b'16 |
  \once \override Beam.positions = #'(-1.1 . -1.4) g'8-\tweak extra-offset #'(-0.73 . 1.29) \f e'8 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 \once \override Beam.positions = #'(-2 . -2) g'16-\tweak extra-offset #'(-0.16 . 0.37) \p e'16 g'16 b'16 \once \override Beam.positions = #'(-2 . -2) g'16 e'16 g'16 b'16 |
  % page 7, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.36) (Y-offset . 58.51) (alignment-distances . (5.83 5.81 5.78 5.84 8.16 8.51)))
  \euterpes-separator "-0.71 -0.28"
  \euterpes-bars "41.23 76.36 111.57"
  \euterpes-places "8.07 10.17 12.15 14.27 16.4 18.62 20.65 22.72 24.8 26.93 28.95 31.03 33.2 35.28 37.43 39.58 | 42.98 45.13 47.35 49.43 51.55 53.72 55.8 57.83 59.93 62.08 64.23 66.18 68.36 70.48 72.53 74.63 | 78.42 80.48 82.53 84.68 86.76 88.78 90.96 93.03 95.11 97.14 99.43 101.53 103.54 105.68 107.71 110.03"
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override Beam.positions = #'(-2.8 . -2.8) e'16 cis'16 e'16 a'16 \once \override Beam.positions = #'(-2.8 . -2.8) e'16 cis'16 e'16 a'16 \once \override Beam.positions = #'(-2 . -2) fis'16 d'16 fis'16 a'16 \once \override Beam.positions = #'(-2.1 . -2) fis'16 d'16 fis'16 a'16 |
  \once \override Beam.positions = #'(-3 . -3) d'16 b16 d'16 g'16 \once \override Beam.positions = #'(-3 . -3) d'16 b16 d'16 g'16 \once \override Beam.positions = #'(-2.7 . -2.8) e'16 cis'16 e'16 g'16 \once \override Beam.positions = #'(-2.8 . -2.7) e'16 cis'16 e'16 g'16 |
  \once \override Beam.positions = #'(-3.8 . -3.7) cis'16 a16 cis'16 fis'16 \once \override Beam.positions = #'(-3.6 . -3.5) cis'16 a16 cis'16 fis'16 \once \override Beam.positions = #'(-3 . -2.8) d'16 b16 d'16 fis'16 \once \override Beam.positions = #'(-2.9 . -2.8) d'16 b16 d'16 fis'16 |
  % page 7, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.55) (Y-offset . 107.27) (alignment-distances . (6.51 5.85 5.84 5.78 8.41 9.02)))
  \euterpes-separator "-0.4 -0.21"
  \euterpes-bars "41.11 76.39 111.67"
  \euterpes-places "8.05 10.07 12.25 14.42 16.42 18.48 20.65 22.68 24.85 26.88 28.88 31.08 33.3 35.28 37.43 39.53 | 43.13 45.11 47.35 49.43 51.6 53.63 55.85 57.74 60.09 62.13 64.18 66.26 68.26 70.44 72.51 74.68 | 78.53 80.58 82.51 84.75 86.81 88.88 91.01 93.04 95.22 97.28 99.36 101.41 103.44 105.54 107.57 109.74"
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0.1) \once \override Beam.positions = #'(-3.9 . -3.7) b16 g16 b16 e'16 \once \override Beam.positions = #'(-3.9 . -3.9) b16 g16 b16 e'16 \once \override Beam.positions = #'(-3.6 . -3.4) cis'16 a16 cis'16 e'16 \once \override Beam.positions = #'(-3.6 . -3.4) cis'16 a16 cis'16 e'16 |
  \once \override Score.RehearsalMark.extra-offset = #'(-0.07 . 0) \mark \markup \bold \fontsize #0.5 "G" \once \override Beam.positions = #'(-1.3 . -2.1) fis'8 d'8 r16 \once \override Beam.positions = #'(-3.7 . -2.5) a16 d'16 fis'16 \shape #'((-0.28 . -0.01) (0.93 . 0.67) (-0.58 . 0.48) (0.63 . 0.06)) Tie a'4~ \once \override Beam.positions = #'(-3.2 . -3.5) a'16 a16 b16 a16 |
  \shape #'((-0.49 . 0.14) (2.02 . 0.58) (-2.09 . 0.42) (0.42 . -0.01)) Tie a'4~ a'16 a16 b16 a16 \once \override Beam.positions = #'(-2.4 . -3.6) a'8 a8 \once \override Rest.extra-offset = #'(0.1 . 0) r16 d'16 fis'16 a'16 |
  % page 8, system 1
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.21) (Y-offset . 5.10) (alignment-distances . (6.48 5.81 5.83 5.81 8.09 8.48)))
  \euterpes-bars "35.3 61.06 86.79 111.71"
  \euterpes-places "8.12 9.97 11.63 13.42 15.18 16.87 18.56 20.3 22.04 23.68 25.32 27.06 28.75 30.59 32.32 33.97 | 37.33 38.94 40.78 42.44 44.28 46.71 49.47 51.13 52.99 54.63 56.42 58.88 | 62.99 65.79 68.59 71.34 74.09 76 77.89 79.55 81.56 84.19 | 88.77 91.67 94.49 97.13 100.03 102.73 104.18 106.04 108.86 110.21"
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \shape #'((-0.56 . 0.52) (1.43 . 0.73) (-0.86 . 0.59) (1.13 . 0.31)) Tie 
  % facsimile only: begin
  <>-\tweak extra-offset #'(-11.82 . 9.27) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "8"
  % facsimile only: end
  d''4~ d''16 d'16 e'16 d'16 \shape #'((-0.28 . 0.53) (1.5 . 0.63) (-0.65 . 0.52) (1.13 . 0.34)) Tie d''4~ d''16 d'16 e'16 d'16 |
  \once \override Beam.positions = #'(-1.1 . -2.1) d''8 d'8 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Accidental.extra-offset = #'(-0.2 . 0) f'8 \once \override Beam.positions = #'(-2.1 . -2.1) e'16 d'16 e'16 f'16 \once \override Beam.positions = #'(-1 . -1.1) g'8 f'8 |
  \once \override Accidental.extra-offset = #'(-0.3 . 0) f'8-\tweak extra-offset #'(0.42 . 0.3) \trill e'8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 f'8 \once \override Beam.positions = #'(-2 . -2) e'16 d'16 e'16 f'16 \once \override Beam.positions = #'(-1 . -1.3) g'8 f'8 |
  \once \override Accidental.extra-offset = #'(-0.5 . -0.1) f'8-\tweak extra-offset #'(0.27 . 0.3) \trill e'8 r8 e'8 \once \override Beam.positions = #'(-1 . -1) \once \override Dots.extra-offset = #'(0.3 . 0.1) \once \override Accidental.extra-offset = #'(-0.4 . 0) f'!8.[ g'16 \once \override Dots.extra-offset = #'(0.2 . -0.1) f'8. g'16] |
  % page 8, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.02) (Y-offset . 57.98) (alignment-distances . (5.71 5.71 5.74 5.77 8.02 8.04)))
  \euterpes-separator "-0.81 -0.46"
  \euterpes-bars "26.85 48.35 68.49 90.98 111.69"
  \euterpes-places "8.02 10.41 11.27 12.84 15.33 16.1 17.7 20.06 20.93 22.62 24.94 25.86 | 28.88 31.32 32.18 33.73 36.05 36.92 38.51 40.63 43.05 44.35 45.87 47.25 | 49.83 52.2 54.49 56.83 59.06 61.45 62.32 64.01 66.27 67.29 | 70.16 72.48 74.75 77.09 79.27 80.62 82.21 83.76 85.35 86.75 88.44 89.94 | 92.76 95.2 96.75 98.19 100.54 102.9 105.34 107.42 109.88"
  \once \override Staff.KeySignature.extra-offset = #'(-0 . -0.1) \shape #'((-0.63 . -0.77) (-0.22 . 0.33) (-0.89 . -0.64) (-0.68 . -0.94)) Slur \once \override Beam.positions = #'(-1.2 . -1.2) \once \override Accidental.extra-offset = #'(-0.4 . -0.1) \once \override Dots.extra-offset = #'(0.1 . 0.1) fis'!8.([ g'16) \shape #'((-0.63 . -0.77) (0.15 . -0) (-0.18 . -0.01) (0.21 . -1.94)) Slur fis'8.( a'16)] \shape #'((0.22 . -0.3) (0.34 . -0.05) (-0.72 . 0.08) (-0.8 . -0.45)) Slur \once \override Beam.positions = #'(-1 . -0.9) \once \override Dots.extra-offset = #'(0.2 . 0) g'8.([ a'16) \shape #'((0.11 . -0.17) (-0.14 . -0.13) (-0.41 . 0.1) (-0.86 . -0.27)) Slur \once \override Dots.extra-offset = #'(0.1 . -0.1) g'8.( a'16)] |
  \shape #'((0 . -0.33) (0.21 . 0.09) (-0.77 . -0.19) (-0.76 . -0.26)) Slur \once \override Beam.positions = #'(-0.9 . -1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) \once \override Dots.extra-offset = #'(0.1 . 0.1) gis'8.([ a'16) \shape #'((0.16 . -0.3) (0.48 . 0.31) (-0.44 . -0.05) (-0.54 . -0.49)) Slur \once \override Dots.extra-offset = #'(-0.1 . -0.1) gis'8.( b'16)] a'4 r16 a'16 b'16 a'16 |
  d''8-\tweak extra-offset #'(0.1 . 0.3) -. d''8-\tweak extra-offset #'(0.1 . 0.1) -. d''8-\tweak extra-offset #'(0.1 . 0.2) -. d''8-\tweak extra-offset #'(0.1 . 0.2) -. \once \override Beam.positions = #'(-1.9 . -2.1) \once \override Dots.extra-offset = #'(0.1 . 0.1) d''8.[ d'16 d''8. d'16] |
  d''8-\tweak extra-offset #'(0 . 0.1) -. d''8-\tweak extra-offset #'(0.2 . 0.4) -. d''8-\tweak extra-offset #'(0.1 . 0.3) -. d''8-\tweak extra-offset #'(0.2 . 0.3) -. d''16 d'16 d''16 d'16 d''16 d'16 d''16 d'16 |
  d''8 cis''16 b'16 a'8 g'8 \once \override Stem.length = #6.6 fis'4 e'4-\tweak extra-offset #'(0.13 . 0.09) \trill |
  % page 8, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.4) (Y-offset . 107.40) (alignment-distances . (6.07 6.14 6.05 6.07 8.43 9.73)))
  \euterpes-separator "-0.26 -0.41"
  \euterpes-bars "29.61 54.89 79.13 102.81 110.79"
  \euterpes-places "8 11.28 13.13 16.23 17.94 19.37 20.91 22.48 23.92 25.4 26.93 28.45 | 31.53 34.25 36.86 39.49 41.27 43.14 45.78 47.86 49.67 52.74 | 56.86 61.09 63.75 65.36 67.26 69.91 72 73.81 76.88 | 81.1 85.25 87.91 89.56 91.52 94.1 95.98 98.04 100.57 | 107.07"
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override Score.RehearsalMark.extra-offset = #'(-0.91 . -0.02) \mark \markup \bold \fontsize #0.5 "H" d'4-\tweak extra-offset #'(-1.11 . 0.24) \f \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-1.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1\fermata \bar "|."
}

violinOne = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8.[-\tweak extra-offset #'(-0.77 . -0.63) \f-\tweak extra-offset #'(-0.28 . 1.58) ^\markup \bold "Tutti" e'16 d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2.2 . -2.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8. e'16] a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-2 . -2.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-1.9 . -1.9) \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8.[ e'16 d'8. e'16] a,4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8. e'16] g8 g8 g8 g8 |
  \once \override Beam.positions = #'(-2.8 . -2.7) \once \override Dots.extra-offset = #'(0.3 . -0.1) cis'8.[ d'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) cis'8. d'16] fis8 fis8 fis8 fis8 |
  \once \override Beam.positions = #'(-3.1 . -3) \once \override Dots.extra-offset = #'(0.1 . -0.1) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) b8. cis'16] e8 e8 e8 e8 |
  \once \override Beam.positions = #'(2.9 . 2.9) \once \override Dots.extra-offset = #'(0.3 . -0.1) a8.[ b16 \once \override Dots.extra-offset = #'(0.3 . 0.1) a8. b16] \shape #'((-0.56 . -0.69) (0.33 . -0.98) (-0.47 . -1.04) (0.42 . -0.55)) Tie d4~ d16 e16 d16 e16 |
  % page 2, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \shape #'((-0.85 . -0.32) (-0.11 . -0.97) (0.09 . -0.83) (0.83 . -0.25)) Tie d4~ d16 e16 d16 e16 d16 e16 d16 e16 \once \override Beam.positions = #'(0.8 . 2.2) d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(2.3 . 2.2) a8 a8 \once \override Beam.positions = #'(-3.4 . -2) a8 a'16 g'16 \once \override Beam.positions = #'(-1.2 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.7 . -3.2) cis'8 b8 |
  a4-\tweak extra-offset #'(0.21 . -0.42) \trill \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1) a'16-\tweak extra-offset #'(-1.55 . -0.14) _\markup { \italic "più" \dynamic f } g'16 \once \override Beam.positions = #'(-1.1 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.6 . -3) cis'8 b8 |
  a4-\tweak extra-offset #'(0.36 . -0.37) \trill r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16-\tweak extra-offset #'(-0.36 . 0.28) \ff g'16 \once \override Beam.positions = #'(-1.2 . -2.1) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.8 . -3.5) a'8 a8 |
  d'4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-2 . -1.9) \once \override Dots.extra-offset = #'(0.3 . 0) d'8.[-\tweak extra-offset #'(-0.63 . -0.56) \f-\tweak extra-offset #'(-0.35 . 1.34) ^\markup \bold "Tutti" e'16 \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2 . -1.9) \once \override Dots.extra-offset = #'(0.5 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.4 . -0.1) d'8. e'16] \once \override Beam.positions = #'(-0.1 . 0.1) a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-2 . -1.9) \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-1.6 . -1.7) \once \override Dots.extra-offset = #'(0.1 . 0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] a,4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16 g'16 |
  \once \override Beam.positions = #'(-1.3 . -2.3) fis'8 e'16 d'16 cis'8 b8 \once \override Stem.length = #6.4 a4 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16 g'16 |
  % page 3, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) \once \override Beam.positions = #'(-1.3 . -2.4) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.6 . -3.5) a'8 a8 d'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  R1 |
  r2 fis'16-\tweak extra-offset #'(-0.32 . 0.57) \p-\tweak extra-offset #'(-0.42 . 0.77) ^\markup \bold "Solo" g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.2 . 0.3) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.27 . 0.16) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.27 . 0.09) \trill \once \override Rest.extra-offset = #'(0 . -0.1) r8 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) r2 fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.13 . 0.16) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  r2 fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.21 . 0.14) \trill r8 |
  a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 |
  a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 a'16 |
  % page 3, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.2 . 0.3) \trill r8 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 |
  b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 |
  b'16 b'16 b'16 b'16 b'16 b'16 b'16 b'16 g'16 a'16 g'16 a'16 g'8-\tweak extra-offset #'(0.35 . 0.21) \trill r8 |
  fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 |
  % page 4, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) fis'16 fis'16 fis'16 fis'16 \once \override Beam.positions = #'(-1.2 . -1.1) fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 fis'16 |
  fis'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 b'4-\tweak extra-offset #'(0.27 . 0.09) \trill b'4-\tweak extra-offset #'(0.27 . 0.09) \trill |
  b'16 cis''16 b'16 cis''16 b'16 cis''16 b'16 cis''16 \shape #'((-0.14 . 0.35) (4.44 . 0.8) (-3.32 . 0.88) (1.27 . 0.17)) Tie b'2~-\tweak extra-offset #'(0.06 . 0.37) \trill |
  b'2 a'4-\tweak extra-offset #'(0.27 . 0.09) \trill a'4-\tweak extra-offset #'(0.27 . 0.02) \trill |
  % page 4, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.2) \once \override Beam.positions = #'(-0.2 . -0.1) a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 \shape #'((-0.04 . -0.3) (4.68 . 0.17) (-4.75 . 0.44) (-0.03 . -0.1)) Tie \stemDown a'2~-\tweak extra-offset #'(0.42 . -0.47) \trill \stemNeutral |
  a'2 \once \override Stem.length = #7.4 g'4-\tweak extra-offset #'(0.27 . 0.09) \trill g'4-\tweak extra-offset #'(0.2 . 0.16) \trill |
  \once \override Beam.positions = #'(-1 . -0.9) g'16 a'16 g'16 a'16 g'16 a'16 g'16 a'16 \shape #'((0.31 . 0.25) (2.68 . 0.8) (-2.02 . 0.82) (0.35 . 0.09)) Tie g'2~-\tweak extra-offset #'(0.27 . 0.23) \trill |
  g'2 fis'4-\tweak extra-offset #'(0.27 . 0.23) \trill fis'4-\tweak extra-offset #'(0.27 . 0.37) \trill |
  % page 4, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2 . -2) e'16 fis'16 e'16 fis'16 e'16 fis'16 e'16 fis'16 d'8 d'8 d'8 d'8 |
  \once \override Beam.positions = #'(-2.2 . -2.3) cis'8 cis'8 cis'8 cis'8 \once \override Beam.positions = #'(-3 . -3) b8.[-\tweak extra-offset #'(-0.53 . 0.27) \f-\tweak extra-offset #'(0.07 . 0.66) ^\markup \bold "Tutti" cis'16 \once \override Dots.extra-offset = #'(0.1 . 0) b8. cis'16] |
  \once \override Beam.positions = #'(-0 . -0.1) b,8 b,8 b,8 b,8 \once \override Beam.positions = #'(-2.9 . -2.9) \once \override Dots.extra-offset = #'(0.3 . -0.1) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.2 . 0) b8. cis'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1 . -1) \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8. g'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1.1 . -1) \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.1 . 0) fis'8. g'16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-3.2 . -3.2) b8 b8 \once \override Beam.positions = #'(-3.3 . -2.1) b8 fis'16 e'16 \once \override Beam.positions = #'(-2.3 . -3.1) d'8 cis'16 b16 \once \override Beam.positions = #'(-2.3 . -3.1) fis'8 b8 |
  fis4 \once \override Rest.extra-offset = #'(0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.3 . -2) fis'16[ e'16] \once \override Beam.positions = #'(-2.7 . -3.6) d'8 cis'16 b16 \once \override Beam.positions = #'(-3.6 . -4.7) fis'8 fis8 |
  \once \override Beam.positions = #'(0.9 . 1) b,8-\tweak extra-offset #'(-1.11 . 0.36) \p-\tweak extra-offset #'(0.63 . 0.33) ^\markup \bold "Solo" cis8 d8 b,8 e8 d8 e8 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) c8 |
  \once \override Beam.positions = #'(3 . 3) a8 b8 a8 g8 \once \override Beam.positions = #'(1.9 . 1.9) fis8 e8 fis8 d8 |
  \once \override Beam.positions = #'(-3.2 . -3.6) b8 \once \override Accidental.extra-offset = #'(-0.3 . -0.2) c'8 b8 a8 g8 fis8 g8 e8 |
  % page 5, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2.7 . -2.9) \once \override Accidental.extra-offset = #'(-0.5 . -0.2) cis'!8 d'8 cis'8 b8 a'16 b'16 a'16 b'16 a'8-\tweak extra-offset #'(0.21 . 0.07) \trill r8 |
  a'16 b'16 a'16 b'16 a'8-\tweak extra-offset #'(0.21 . 0.21) \trill \once \override Rest.extra-offset = #'(-0.1 . 0) r8 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override Rest.extra-offset = #'(-0.3 . 0) r2 \once \override Beam.positions = #'(-1 . -1) \once \override Dots.extra-offset = #'(0.1 . -0.2) fis'8.[ a'16 \once \override Dots.extra-offset = #'(0.3 . -0) fis'8. a'16] |
  fis'16 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis'16 fis'16 gis'16 fis'16 gis'16 fis'16 gis'16 fis'4 r4 |
  % page 5, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.5 . 0) R1 |
  d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.42 . 0.07) \trill \once \override Rest.extra-offset = #'(0.1 . 0) r8 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.14 . 0.07) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 6, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0.1) \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.6 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8. e'16] \once \override Beam.positions = #'(-2.2 . -2.1) d'16 e'16 d'16 e'16 d'16 e'16 d'16 e'16 |
  d'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r2 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  r2 a'4-\tweak extra-offset #'(0.21 . 0.21) \trill a'4-\tweak extra-offset #'(0.36 . 0.14) \trill |
  a'4-\tweak extra-offset #'(0.14 . 0.14) \trill r16 b'16 a'16 b'16 cis''4-\tweak extra-offset #'(0.43 . 0.35) \trill cis''4-\tweak extra-offset #'(0.36 . 0.21) \trill |
  cis''4-\tweak extra-offset #'(0.43 . 0.14) \trill r16 \once \override Beam.positions = #'(0.1 . 0) d''16 cis''16 d''16 e''4-\tweak extra-offset #'(0.28 . 0.21) \trill e''4-\tweak extra-offset #'(0.28 . 0.14) \trill |
  e''4 r16 e''16 cis''16 e''16 \once \override Beam.positions = #'(-0.1 . -0.2) a'8 a'8 a'8 a'8 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) a'4-\tweak extra-offset #'(0.21 . 0.42) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.2) r16 \once \override Beam.positions = #'(-1.1 . 0.1) cis''16 a'16 cis''16 \once \override Beam.positions = #'(-2 . -2) e'8 e'8 e'8 e'8 |
  e'4-\tweak extra-offset #'(0.43 . 0.14) \trill \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.14 . -0.07) \trill \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.21 . 0.07) \trill \once \override Rest.extra-offset = #'(0.1 . -0.2) r8 |
  e'16 fis'16 e'16 fis'16 e'8-\tweak extra-offset #'(0.28 . 0.21) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Beam.positions = #'(-2.1 . -1.9) e'16 fis'16 e'16 fis'16 e'8-\tweak extra-offset #'(0.21 . 0.21) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  % page 7, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  a'8-\tweak extra-offset #'(-0.48 . 0.42) \f-\tweak extra-offset #'(0.35 . 0.7) ^\markup \bold "Tutti" a'8 a'8 a'8 b'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  R1 |
  b'8-\tweak extra-offset #'(-0.49 . 1.69) \f-\tweak extra-offset #'(0 . 0.53) ^\markup \bold "Tutti" b'8 b'8 b'8 b'4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r4 |
  % page 7, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.2) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 7, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  fis'16-\tweak extra-offset #'(-0.72 . 0.42) \p-\tweak extra-offset #'(-0.56 . 0.67) ^\markup \bold "Solo" g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.27 . 0.16) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 e'16 fis'16 e'16 fis'16 e'8-\tweak extra-offset #'(0.28 . 0.16) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  e'16 fis'16 e'16 fis'16 e'8-\tweak extra-offset #'(0.21 . 0.21) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(0.2 . 0.23) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  % page 8, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) fis'16 g'16 fis'16 g'16 fis'8-\tweak extra-offset #'(-0.01 . 0.23) \trill r8 fis'16 g'16 fis'16 g'16 \once \override Stem.length = #7.4 fis'8-\tweak extra-offset #'(0.35 . 0.3) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 |
  \once \override Accidental.extra-offset = #'(-0.4 . 0) f'16 g'16 f'16 g'16 \once \override Beam.positions = #'(-1.3 . -2.2) f'8-\tweak extra-offset #'(0.35 . 0.8) \trill d'8 \once \override Beam.positions = #'(-3.1 . -3) cis'16 b16 cis'16 d'16 \once \override Beam.positions = #'(-1.9 . -2.2) e'8 d'8 |
  \once \override Beam.positions = #'(-2 . -2.4) d'8-\tweak extra-offset #'(0.27 . 0.16) \trill cis'8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 d'8 \once \override Beam.positions = #'(-3 . -3) cis'16 b16 cis'16 d'16 \once \override Beam.positions = #'(-1.9 . -2.2) e'8 d'8 |
  d'8-\tweak extra-offset #'(0.21 . 0.07) \trill cis'8 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r2 |
  % page 8, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  R1 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.2 . -0.2) d'8.[-\tweak extra-offset #'(-0.87 . 0.03) \f-\tweak extra-offset #'(0.35 . 1.48) ^\markup \bold "Tutti" e'16 \once \override Dots.extra-offset = #'(0.1 . 0.1) d'8. e'16] d'16 e'16 d'16 e'16 \once \override Beam.positions = #'(-2.2 . -0.9) d'16 e'16 fis'16 g'16 |
  \once \override Beam.positions = #'(-2.6 . -3.4) a'8 a8 \once \override Beam.positions = #'(-3.6 . -2.7) a8 a'16 g'16 \once \override Beam.positions = #'(-1.4 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.7 . -3.2) cis'8 b8 |
  \once \override Stem.length = #6.4 a4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.3 . -1) a'16[-\tweak extra-offset #'(-0.17 . -0.07) _\markup { \italic "più" \dynamic f } g'16] \once \override Beam.positions = #'(-1.2 . -2.3) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.7 . -3.5) cis'8 b8 |
  \once \override Stem.length = #6.4 a4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1) a'16-\tweak extra-offset #'(-0.22 . 0.35) \ff g'16 \once \override Beam.positions = #'(-1.1 . -2.1) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.8 . -3.8) a'8 a8 |
  d'1\fermata \bar "|."
}

violinTwo = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(-2.1 . -2.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8.[-\tweak extra-offset #'(-0.5 . -0.42) \f e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2 . -2.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-2 . -2.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . 0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2 . -2) d'8.[ e'16 d'8. e'16] a,4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8. e'16] g8 g8 g8 g8 |
  \once \override Beam.positions = #'(-2.7 . -2.7) \once \override Dots.extra-offset = #'(0.1 . -0.1) cis'8.[ d'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) cis'8. d'16] fis8 fis8 fis8 fis8 |
  \once \override Beam.positions = #'(-3 . -3.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) b8.[ cis'16 b8. cis'16] e8 e8 e8 e8 |
  \once \override Beam.positions = #'(2.9 . 3) \once \override Dots.extra-offset = #'(0.1 . -0.1) a8.[ b16 \once \override Dots.extra-offset = #'(0.3 . 0.1) a8. b16] \shape #'((-0.79 . -0.36) (0.14 . -0.92) (-0.61 . -0.88) (0.32 . -0.41)) Tie d4~ d16 e16 d16 e16 |
  % page 2, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \shape #'((-0.63 . -0.6) (0.01 . -0.76) (0.05 . -0.8) (0.69 . -0.27)) Tie d4~ d16 e16 d16 e16 d16 e16 d16 e16 \once \override Beam.positions = #'(0.9 . 2.1) d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(2.2 . 2.2) a8 a8 \once \override Beam.positions = #'(-3.6 . -2.3) a8 a'16 g'16 \once \override Beam.positions = #'(-1.3 . -2.2) fis'8 e'16 d'16 cis'8 b8 |
  a4-\tweak extra-offset #'(0.21 . -0.21) \trill r8 \once \override Beam.positions = #'(-0.1 . -0.9) a'16-\tweak extra-offset #'(-1.62 . -0.21) _\markup { \italic "più" \dynamic f } g'16 \once \override Beam.positions = #'(-1.3 . -2.3) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.7 . -3.3) cis'8-\tweak extra-offset #'(-0.56 . 0) \trill b8 |
  a4-\tweak extra-offset #'(0.29 . -0.3) \trill r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16-\tweak extra-offset #'(-0.36 . 0.28) \ff g'16 \once \override Beam.positions = #'(-1.2 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.7 . -3.7) a'8 a8 |
  d'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-1.9 . -1.9) \once \override Dots.extra-offset = #'(0.4 . 0.1) d'8.[-\tweak extra-offset #'(-0.56 . -0.42) \f e'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.2 . -0.1) d'8. e'16] a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-1.9 . -2) \once \override Dots.extra-offset = #'(0.3 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-1.9 . -1.9) \once \override Dots.extra-offset = #'(0 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . 0) d'8. e'16] a,4 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16 g'16 |
  \once \override Beam.positions = #'(-1.1 . -2.1) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.6 . -3.1) cis'8 b8 \once \override Stem.length = #6.6 a4 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -1.1) a'16 g'16 |
  % page 3, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-1.1 . -2.1) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.6 . -3.6) a'8 a8 d'4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  R1 |
  r2 d'16-\tweak extra-offset #'(-0.65 . -0.26) \p-\tweak extra-offset #'(0 . 0.7) ^\markup \bold "Solo" e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.06 . 0.09) \trill \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 |
  d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.18 . 0.06) \trill \once \override Rest.extra-offset = #'(-0.2 . 0) r8 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.11 . 0.06) \trill r8 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) r2 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.35 . 0.07) \trill r8 |
  r2 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.2 . 0.02) \trill r8 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  R1 |
  % page 3, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.21 . 0.07) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  r2 e'16 fis'16 e'16 fis'16 e'8-\tweak extra-offset #'(0.27 . 0.16) \trill \once \override Rest.extra-offset = #'(0 . -0.1) r8 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  % page 4, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override Rest.extra-offset = #'(-0.1 . 0) r2 cis'8 cis'16 d'16 \once \override Beam.positions = #'(-2.2 . -2.1) e'16 d'16 e'16 d'16 |
  cis'8 cis'16 d'16 e'16 d'16 e'16 d'16 e'4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r4 |
  % page 4, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) r2 \once \override Beam.positions = #'(-3.1 . -2.8) b8 b16 cis'16 \once \override Beam.positions = #'(-2.7 . -2.6) d'16 cis'16 d'16 cis'16 |
  b8 b16 cis'16 d'16 cis'16 d'16 cis'16 \once \override Stem.length = #6.4 d'4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override Rest.extra-offset = #'(-0.1 . 0) r2 e'8 e'16 fis'16 g'16 fis'16 g'16 fis'16 |
  \once \override Beam.positions = #'(-2.1 . -2) e'8 e'16 fis'16 \once \override Beam.positions = #'(-1.1 . -2) g'16 fis'16 g'16 e'16 \once \override Stem.length = #5.9 cis'4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  % page 4, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  r2 \once \override Beam.positions = #'(-2.9 . -2.8) b8.[-\tweak extra-offset #'(-2.12 . 1.34) \f cis'16 \once \override Dots.extra-offset = #'(0.1 . 0) b8. cis'16] |
  b,8 b,8 b,8 b,8 \once \override Beam.positions = #'(-2.9 . -2.9) \once \override Dots.extra-offset = #'(0.3 . 0) b8.[ cis'16 b8. cis'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1.1 . -1) \once \override Dots.extra-offset = #'(0.3 . 0) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) fis'8. g'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1.1 . -0.9) \once \override Dots.extra-offset = #'(0.2 . 0) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8. g'16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) b8 b8 \once \override Beam.positions = #'(-3.3 . -2.1) b8 fis'16 e'16 \once \override Beam.positions = #'(-2.4 . -3.1) d'8 cis'16 b16 \once \override Beam.positions = #'(-2.5 . -3.4) fis'8 b8 |
  fis4 r8 \once \override Beam.positions = #'(-1.2 . -2.1) fis'16 e'16 \once \override Beam.positions = #'(-2.4 . -3) d'8 cis'16 b16 \once \override Beam.positions = #'(-2.9 . -4.2) fis'8 fis8 |
  \once \override Beam.positions = #'(0.9 . 0.8) b,8-\tweak extra-offset #'(-1.13 . 0.42) \p-\tweak extra-offset #'(0.21 . -0.05) ^\markup \bold "Solo" cis8 d8 b,8 e8 d8 e8 \once \override Accidental.extra-offset = #'(-0.6 . -0.2) c8 |
  a8 b8 a8 g8 \once \override Beam.positions = #'(1.9 . 1.9) fis8 e8 fis8 d8 |
  \once \override Beam.positions = #'(-3.3 . -3.5) b8 \once \override Accidental.extra-offset = #'(-0.5 . -0.3) c'8 b8 a8 g8 fis8 g8 e8 |
  % page 5, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Accidental.extra-offset = #'(-0.6 . -0.1) cis'!8 d'8 cis'8 b8 fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 gis'16 fis'8-\tweak extra-offset #'(0.29 . 0.28) \trill r8 |
  fis'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'16 fis'16 gis'16 fis'8-\tweak extra-offset #'(0.28 . 0.35) \trill \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  r2 \once \override Beam.positions = #'(0 . -0.1) \once \override Dots.extra-offset = #'(0.5 . -0.6) a'8.[ cis''16 \once \override Dots.extra-offset = #'(0.3 . -0.6) a'8. cis''16] |
  a'16 b'16 a'16 b'16 a'16 b'16 a'16 b'16 a'4 r4 |
  % page 5, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.4 . 0) R1 |
  b16 cis'16 b16 cis'16 b8-\tweak extra-offset #'(0.21 . 0.07) \trill r8 b16 cis'16 b16 cis'16 b8-\tweak extra-offset #'(0.28 . 0) \trill r8 |
  R1 |
  % page 6, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-3 . -3.2) \once \override Dots.extra-offset = #'(0.2 . -0.1) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) b8. cis'16] b16 cis'16 b16 cis'16 b16 cis'16 b16 cis'16 |
  b4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.2) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  \once \override Beam.positions = #'(2.9 . 3) a16 b16 a16 b16 a8-\tweak extra-offset #'(0.14 . -0.49) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.2) r8 a16 b16 a16 b16 a8-\tweak extra-offset #'(0.28 . -0.63) \trill \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 |
  cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.14 . -0.07) \trill \once \override Rest.extra-offset = #'(0.2 . -0.2) r8 cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.28 . 0) \trill \once \override Rest.extra-offset = #'(0 . -0.1) r8 |
  % page 7, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  fis'8-\tweak extra-offset #'(-0.61 . 0.35) \f fis'8 fis'8 fis'8 \once \override Stem.length = #7.4 fis'4 r4 |
  R1 |
  g'8-\tweak extra-offset #'(-0.4 . 0.63) \f g'8 g'8 g'8 g'4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 7, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  R1 |
  % page 7, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  d'16-\tweak extra-offset #'(-0.65 . -0.05) \p-\tweak extra-offset #'(0.21 . 0.52) ^\markup \bold "Solo" e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.27 . 0.02) \trill \once \override Rest.extra-offset = #'(-0.3 . 0) r8 cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.35 . 0.02) \trill r8 |
  cis'16 d'16 cis'16 d'16 cis'8-\tweak extra-offset #'(0.29 . -0.02) \trill r8 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.28 . 0.07) \trill \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 |
  % page 8, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.07 . 0.14) \trill r8 d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.35 . 0.23) \trill \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 |
  d'16 e'16 d'16 e'16 d'8-\tweak extra-offset #'(0.27 . 0.16) \trill \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Rest.extra-offset = #'(-0.1 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 8, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override Beam.positions = #'(-2 . -2) d'8.[-\tweak extra-offset #'(-0.69 . -0) \f e'16 \once \override Dots.extra-offset = #'(0 . -0.1) d'8. e'16] d'16 e'16 d'16 e'16 \once \override Beam.positions = #'(-2.2 . -0.9) d'16 e'16 fis'16 g'16 |
  \once \override Beam.positions = #'(-2.7 . -3.4) a'8 a8 \once \override Beam.positions = #'(-3.6 . -2.5) a8 a'16 g'16 \once \override Beam.positions = #'(-1.3 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.8 . -3.2) cis'8 b8 |
  \once \override Stem.length = #6.6 a4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.2 . -0.9) a'16-\tweak extra-offset #'(-0.66 . 0) _\markup { \italic "più" \dynamic f } g'16 \once \override Beam.positions = #'(-1.1 . -2.2) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.5 . -3.1) cis'8 b8 |
  \once \override Stem.length = #6.4 a4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-0.1 . -0.7) a'16-\tweak extra-offset #'(-0.61 . 0.28) \ff g'16 \once \override Beam.positions = #'(-1.2 . -2.3) fis'8 e'16 d'16 \once \override Beam.positions = #'(-2.5 . -3.5) a'8 a8 |
  d'1\fermata \bar "|."
}

viola = \fixed c' {
  \clef alto \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(0 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.4) d'8.[-\tweak extra-offset #'(-0.5 . 0.28) \f e'16 \once \override Dots.extra-offset = #'(0.3 . -0.4) d'8. e'16] \once \override Beam.positions = #'(-2.3 . -2.4) d8 d8 d8 d8 |
  \once \override Beam.positions = #'(0 . 0) \once \override Dots.extra-offset = #'(0.6 . -0.4) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.5 . -0.6) d'8. e'16] \once \override Beam.positions = #'(1.9 . 2) a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(0 . -0.1) \once \override Dots.extra-offset = #'(0.4 . -0.3) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.4) d'8. e'16] \once \override Beam.positions = #'(-2.4 . -2.3) d8 d8 d8 d8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.6 . -0.3) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.4) d'8. e'16] a,4 \once \override Rest.extra-offset = #'(-0.4 . 0) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.7 . -0.1) \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.4) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.4 . -0.4) d'8. e'16] g8 g8 g8 g8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.2 . 0.1) cis'8.[ d'16 \once \override Dots.extra-offset = #'(0.3 . -0.1) cis'8. d'16] \once \override Beam.positions = #'(-2 . -2.1) fis8 fis8 fis8 fis8 |
  \once \override Beam.positions = #'(0.1 . 0) \once \override Dots.extra-offset = #'(0.8 . -0.5) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.5 . -0.4) b8. cis'16] \once \override Beam.positions = #'(-2.2 . -2.1) e8 e8 e8 e8 |
  \once \override Beam.positions = #'(-1 . -0.9) \once \override Dots.extra-offset = #'(0.5 . 0) a8.[ b16 \once \override Dots.extra-offset = #'(0.3 . -0.2) a8. b16] \shape #'((0.21 . 0.57) (0.9 . 0.69) (-0.99 . 0.95) (-0.31 . 0.69)) Tie d4~ d16 e16 d16 e16 |
  % page 2, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \shape #'((0.69 . 0.89) (0.89 . 0.78) (-0.29 . 0.73) (-0.09 . 0.65)) Tie d4~ d16 e16 d16 e16 d16 e16 d16 e16 d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(-2.9 . -4.1) a8 a,8 \once \override Beam.positions = #'(-4.2 . -3) a,8 a16 g16 \once \override Beam.positions = #'(-2 . -2.8) fis8 e16 d16 \once \override Beam.positions = #'(3 . 2.7) cis8 b,8 |
  a,4-\tweak extra-offset #'(0.14 . -0.28) \trill r8 a16-\tweak extra-offset #'(-2.7 . 0.35) _\markup { \italic "più" \dynamic f } g16 \once \override Beam.positions = #'(-1.9 . -2.8) fis8 e16 d16 cis8 b,8 |
  a,4-\tweak extra-offset #'(0.36 . 0) \trill \once \override Rest.extra-offset = #'(-0.1 . 0) r8 \once \override Beam.positions = #'(-0.9 . -1.2) a16-\tweak extra-offset #'(-0.57 . 0.21) \ff g16 \once \override Beam.positions = #'(-2.1 . -3) fis8 e16 d16 \once \override Beam.positions = #'(-2.9 . -4) a8 a,8 |
  d4 \once \override Rest.extra-offset = #'(-0.3 . 0.3) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.3 . -0.4) d'8.[-\tweak extra-offset #'(-0.98 . 0.37) \f e'16 \once \override Dots.extra-offset = #'(0.3 . -0.4) d'8. e'16] \once \override Beam.positions = #'(-2.3 . -2.2) d8 d8 d8 d8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.5) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.4 . -0.4) d'8. e'16] a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.5 . -0.3) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.6 . -0.5) d'8. e'16] \once \override Beam.positions = #'(-2.2 . -2.2) d8 d8 d8 d8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.2 . -0.3) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.3 . -0.5) d'8. e'16] a,4 \once \override Rest.extra-offset = #'(0 . -0.1) r8 \once \override Beam.positions = #'(-0.9 . -1.2) a16 g16 |
  \once \override Beam.positions = #'(-1.9 . -2.7) fis8 e16 d16 \once \override Beam.positions = #'(3.3 . 2.9) cis8 b,8 a,4 \once \override Rest.extra-offset = #'(0.2 . -0.1) r8 \once \override Beam.positions = #'(-1 . -1.4) a16 g16 |
  % page 3, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . 0.1) \once \override Beam.positions = #'(-2 . -3) fis8 e16 d16 \once \override Beam.positions = #'(-2.7 . -3.8) a8 a,8 d4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . 0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  R1 |
  d8-\tweak extra-offset #'(-0.65 . -0.05) \p-\tweak extra-offset #'(-1.48 . 0.42) ^\markup \bold "Solo" e8 fis8 d8 \once \override Beam.positions = #'(2.7 . 2.8) cis8 b,8 cis8 a,8 |
  d8 e8 fis8 d8 cis8 b,8 cis8 a,8 |
  % page 3, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . 0.2) \once \override Stem.length = #6.2 d4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 e8 fis8 g8 e8 |
  \once \override Accidental.extra-offset = #'(-0.1 . -0.1) dis8 cis8 dis8 b,8 \once \override Beam.positions = #'(-2 . -2.2) e8 fis8 g8 e8 |
  \once \override Beam.positions = #'(-2.9 . -2.9) \once \override Accidental.extra-offset = #'(-0.3 . -0.2) dis8 cis8 dis8 b,8 e4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override Beam.positions = #'(-1.9 . -2) fis8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) ais8 fis8 \stemDown \once \override Beam.positions = #'(-3.5 . -3.4) b,8 cis8 d8 b,8 \stemNeutral |
  % page 4, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-2 . -1.9) fis8 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) ais8 fis8 \stemDown \once \override Beam.positions = #'(-3.4 . -3.4) b,8 cis8 d8 b,8 \stemNeutral |
  \once \override Beam.positions = #'(-2.1 . -2) fis16 e16 fis16 g16 \once \override Beam.positions = #'(-2.1 . -3.2) fis16 e16 d16 cis16 \once \override Beam.positions = #'(2.2 . 2.3) b,8 b,8 b,8 b,8 |
  \once \override Beam.positions = #'(2.2 . 2.3) b,8 b,8 b,8 b,8 cis8 cis8 cis8 cis8 |
  \once \override Beam.positions = #'(-3.1 . -3.2) cis8 cis8 cis8 cis8 cis8 cis8 cis8 cis8 |
  % page 4, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \once \override Beam.positions = #'(-3.1 . -3.2) cis8 cis8 cis8 cis8 \once \override Beam.positions = #'(2.2 . 2.2) b,8 b,8 b,8 b,8 |
  \once \override Beam.positions = #'(2.2 . 2.1) b,8 b,8 b,8 b,8 \once \override Beam.positions = #'(2.2 . 2.2) b,8 b,8 b,8 b,8 |
  \once \override Beam.positions = #'(2.2 . 2.3) b,8 b,8 b,8 b,8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) ais,8 ais,8 ais,8 ais,8 |
  \once \override Accidental.extra-offset = #'(-0.4 . -0.1) ais,8 ais,8 ais,8 ais,8 fis8 fis8 fis8 fis8 |
  % page 4, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(2.1 . 2.1) b,8 b,8 b,8 b,8 |
  \once \override Beam.positions = #'(4.7 . 3.3) fis8 fis8 fis,8 fis,8 \once \override Beam.positions = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.5 . -0.4) b8.[-\tweak extra-offset #'(-0.66 . 1.15) \f cis'16 \once \override Dots.extra-offset = #'(0.3 . -0.4) b8. cis'16] |
  \once \override Beam.positions = #'(2.1 . 2.1) b,8 b,8 b,8 b,8 \once \override Beam.positions = #'(0.1 . 0) \once \override Dots.extra-offset = #'(0.1 . -0.5) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.6 . -0.5) b8. cis'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1.9 . -1.9) \once \override Dots.extra-offset = #'(0.5 . 0) fis8.[ g16 fis8. g16] |
  fis,8 fis,8 fis,8 fis,8 \once \override Beam.positions = #'(-2 . -1.9) \once \override Dots.extra-offset = #'(0.2 . 0) fis8.[ g16 \once \override Dots.extra-offset = #'(0.2 . 0.1) fis8. g16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(2.2 . 2.1) b,8 b,8 \once \override Beam.positions = #'(-3.5 . -2.9) b,8 fis16 e16 \once \override Beam.positions = #'(-2.9 . -3.8) d8 cis16 b,16 \once \override Beam.positions = #'(-2.8 . -3.7) fis8 b,8 |
  fis,4 r8 \once \override Beam.positions = #'(-1.9 . -2.3) fis16 e16 \once \override Beam.positions = #'(-2.9 . -3.7) d8 cis16 b,16 \once \override Beam.positions = #'(3.9 . 2.9) fis8 fis,8 |
  b,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.3 . 0) r2 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 5, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  \once \override Rest.extra-offset = #'(-0.2 . 0) r2 \once \override Beam.positions = #'(-1.9 . -1.9) fis8-\tweak extra-offset #'(-0.56 . 0.35) \p-\tweak extra-offset #'(-1.34 . -0.04) ^\markup \bold "Solo" \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis8 a8 fis8 |
  % page 5, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \once \override Beam.positions = #'(-2 . -2) e8 fis8 g8 fis8 \once \override Beam.positions = #'(-1.9 . -2.2) \once \override Accidental.extra-offset = #'(-0.2 . 0) eis8 fis8 \once \override Accidental.extra-offset = #'(-0.1 . 0) gis8 eis8 |
  \once \override Beam.positions = #'(-1.9 . -1.9) fis8 \once \override Accidental.extra-offset = #'(-0.1 . 0) gis8 a8 fis8 \once \override Beam.positions = #'(-2.7 . -3) e8 d8 e8 cis8 |
  d4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 r2 |
  R1 |
  % page 6, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  b8 b8 b8 b8 \once \override Beam.positions = #'(-1 . -1) a8 a8 a8 a8 |
  g8 g8 g8 g8 fis8 fis8 fis8 fis8 |
  \once \override Beam.positions = #'(-3.4 . -3.7) e8 e8 a,8 a,8 \once \override Beam.positions = #'(-2.3 . -2.3) d8 d8 d8 d8 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-2.3 . -2.3) d8 d8 d8 d8 cis8 cis8 cis8 cis8 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  R1 |
  % page 7, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) d8 e8 fis8 d8 cis8 b,8 cis8 a,8 |
  \once \override Beam.positions = #'(-2.3 . -2.2) d8-\tweak extra-offset #'(-1.34 . 0.21) \f d8 d8 d8 \once \override Beam.positions = #'(-2.9 . -3.6) \once \override Accidental.extra-offset = #'(-0.5 . -0.1) dis8-\tweak extra-offset #'(-0.37 . 0.44) \p-\tweak extra-offset #'(-0.21 . 0.49) ^\markup \bold "Solo" cis8 dis8 b,8 |
  e8 fis8 g8 e8 \once \override Beam.positions = #'(-2.8 . -3) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) dis8 cis8 dis8 b,8 |
  e8-\tweak extra-offset #'(-0.37 . 0.67) \f e8 e8 e8 e8-\tweak extra-offset #'(-0.44 . 0.09) \p-\tweak extra-offset #'(-0.35 . 0.49) ^\markup \bold "Solo" fis8 g8 e8 |
  % page 7, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) cis8 b,8 cis8 a,8 d8 e8 fis8 d8 |
  b,8 a,8 b,8 g,8 cis8 d8 e8 cis8 |
  a,8 g,8 a,8 fis,8 \once \override Beam.positions = #'(3.2 . 3.1) b,8 cis8 d8 b,8 |
  % page 7, system 3
  \once \override Beam.positions = #'(1.8 . 1.8) g,8 fis,8 g,8 e,8 a,8 b,8 cis8 a,8 |
  \once \override Stem.length = #6.4 d4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 8, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  d4-\tweak extra-offset #'(-0.23 . 0.44) \p \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 d8 \once \override Dots.extra-offset = #'(0.4 . 0) a,4. \once \override Stem.length = #6.3 d8 |
  \once \override Beam.positions = #'(-2.9 . -3.8) a8 a,8 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 d8 \once \override Dots.extra-offset = #'(0.3 . -0.1) \once \override Stem.length = #6.6 a,4. d8 |
  \once \override Beam.positions = #'(-3 . -3.9) a8 a,8 \once \override Rest.extra-offset = #'(-0.1 . 0) r8 a8 d'8 d'8 d'8 d'8 |
  % page 8, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Accidental.extra-offset = #'(-0.3 . -0.1) c'8 c'8 c'8 c'8 \once \override Accidental.extra-offset = #'(-0.3 . 0) bes8 bes8 bes8 bes8 |
  \once \override Beam.positions = #'(-2 . -2.3) e8 e8 d8 d8 \once \override Beam.positions = #'(-3.8 . -3.5) cis8 b,8 a,8 a8 |
  \once \override Beam.positions = #'(-2.1 . -2.4) fis8 e8 fis8 d8 \once \override Beam.positions = #'(-2 . -2.2) fis8 e8 fis8 d8 |
  \once \override Beam.positions = #'(-2.1 . -2.2) fis8 e8 fis8 d8 \once \override Beam.positions = #'(-2.1 . -2.3) fis8 e8 fis8 d8 |
  \once \override Beam.positions = #'(-2.1 . -3.9) fis8 g8 cis8 a,8 d8 g8 a8 a,8 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(-2.1 . -2.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) d8.[-\tweak extra-offset #'(-0.7 . 0.07) \f e16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d8. e16] d16 e16 d16 e16 \once \override Beam.positions = #'(-3 . -1.7) d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(-2.8 . -3.9) a8 a,8 \once \override Beam.positions = #'(-3.9 . -2.8) a,8 a16 g16 \once \override Beam.positions = #'(-2 . -2.7) fis8 e16 d16 \once \override Beam.positions = #'(3 . 2.6) cis8 b,8 |
  a,4 \once \override Rest.extra-offset = #'(-0.3 . -0) r8 \once \override Beam.positions = #'(-1 . -1.3) a16-\tweak extra-offset #'(-1.09 . 0.21) _\markup { \italic "più" \dynamic f } g16 \once \override Beam.positions = #'(-1.9 . -2.2) fis8 e16 d16 \once \override Beam.positions = #'(3 . 2.5) cis8 b,8 |
  \once \override Stem.length = #6.6 a,4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-0.9 . -1.3) a16-\tweak extra-offset #'(-0.53 . 0.21) \ff g16 \once \override Beam.positions = #'(-2 . -2.9) fis8 e16 d16 \once \override Beam.positions = #'(-2.7 . -3.8) a8 a,8 |
  d1\fermata \bar "|."
}

bassi = \fixed c' {
  \clef bass \once \override Staff.KeySignature.extra-offset = #'(0.7 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(0.1 . 0) \once \override Dots.extra-offset = #'(0.2 . -0.1) d8.[-\tweak extra-offset #'(-0.57 . 0.21) \f e16 \once \override Dots.extra-offset = #'(0.1 . -0.2) d8. e16] \once \override Beam.positions = #'(-3.2 . -3.4) d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0 . -0) \once \override Dots.extra-offset = #'(0.1 . 0) d8.[ e16 \once \override Dots.extra-offset = #'(0.1 . -0.2) d8. e16] a,,8 a,,8 a,,8 a,,8 |
  \once \override Beam.positions = #'(0 . -0) \once \override Dots.extra-offset = #'(0.2 . -0.1) d8.[ e16 d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0 . 0) \once \override Dots.extra-offset = #'(0.2 . -0.1) d8.[ e16 \once \override Dots.extra-offset = #'(0 . -0.1) d8. e16] a,,4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \once \override Beam.positions = #'(0 . 0) \once \override Dots.extra-offset = #'(0.3 . 0.1) d8.[ e16 \once \override Dots.extra-offset = #'(0.6 . -0.1) d8. e16] g,8 g,8 g,8 g,8 |
  \once \override Beam.positions = #'(0 . -0) \once \override Dots.extra-offset = #'(0.6 . -0.5) cis8.[ d16 \once \override Dots.extra-offset = #'(0.6 . -0.4) cis8. d16] \once \override Beam.positions = #'(-2.1 . -2.2) fis,8 fis,8 fis,8 fis,8 |
  \once \override Beam.positions = #'(-1 . -1) \once \override Dots.extra-offset = #'(0.3 . 0.2) b,8.[ cis16 \once \override Dots.extra-offset = #'(0.1 . 0.1) b,8. cis16] \once \override Beam.positions = #'(-2.4 . -2.3) e,8 e,8 e,8 e,8 |
  \once \override Beam.positions = #'(-1 . -1) \once \override Dots.extra-offset = #'(0.3 . 0) a,8.[ b,16 \once \override Dots.extra-offset = #'(0.1 . -0.1) a,8. b,16] \shape #'((-0.37 . 0.5) (0.53 . 0.81) (-0.27 . 0.98) (0.64 . 0.49)) Tie d,4~ d,16 e,16 d,16 e,16 |
  % page 2, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \shape #'((-0.35 . 0.76) (0.18 . 0.95) (0.1 . 1.03) (0.63 . 0.76)) Tie d,4~ \once \override Beam.positions = #'(-3.1 . -3.2) d,16 e,16 d,16 e,16 d,16 e,16 d,16 e,16 \once \override Beam.positions = #'(-3.2 . -2.2) d,16 e,16 fis,16 g,16 |
  \once \override Beam.positions = #'(-3.2 . -4.7) a,8 a,,8 \once \override Beam.positions = #'(-4.5 . -3.1) a,,8 a,16 g,16 \once \override Beam.positions = #'(-2.6 . -3.4) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4-\tweak extra-offset #'(0.21 . 0.49) \trill r8 \once \override Beam.positions = #'(-1.2 . -1.9) a,16-\tweak extra-offset #'(-2.5 . 0.77) _\markup { \italic "più" \dynamic f } g,16 \once \override Beam.positions = #'(-2.5 . -3.4) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4-\tweak extra-offset #'(0.28 . 0.35) \trill r8 \once \override Beam.positions = #'(-1.2 . -1.7) a,16-\tweak extra-offset #'(-1.13 . 0.21) \ff g,16 \once \override Beam.positions = #'(-2.5 . -3.2) fis,8 e,16 d,16 \once \override Beam.positions = #'(-3.5 . -4.6) a,8 a,,8 |
  \once \override Stem.length = #6 d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Beam.positions = #'(0 . 0.1) \once \override Dots.extra-offset = #'(0.5 . 0) d8.[-\tweak extra-offset #'(-0.56 . 0.42) \f-\tweak extra-offset #'(0.21 . 1.18) ^\markup \bold "Tutti" e16 \once \override Dots.extra-offset = #'(0.1 . 0) d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.4 . 0) d8.[ e16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d8. e16] a,,8 a,,8 a,,8 a,,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.1) d8.[ e16 \once \override Dots.extra-offset = #'(0.3 . 0) d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.1) d8.[ e16 \once \override Dots.extra-offset = #'(0.3 . -0.1) d8. e16] a,,4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-1.1 . -1.7) a,16 g,16 |
  \once \override Beam.positions = #'(-2.5 . -3.3) fis,8 e,16 d,16 cis,8 b,,8 a,,4 \once \override Rest.extra-offset = #'(0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.3 . -2.1) a,16 g,16 |
  % page 3, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override Beam.positions = #'(-2.5 . -3.3) fis,8 e,16 d,16 \once \override Beam.positions = #'(-3 . -4.1) a,8 a,,8 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  R1 |
  R1 |
  R1 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  r2 \once \override Rest.extra-offset = #'(0.1 . 0.1) r4 r8 \once \override Stem.length = #7.6 d8-\tweak extra-offset #'(-0.44 . 0.37) \p-\tweak extra-offset #'(-5.5 . -1) ^\markup \bold "Solo" |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 \once \override Rest.extra-offset = #'(0.1 . 0) r2 |
  R1 |
  % page 3, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) r4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 b,8 e,4 r4 |
  R1 |
  r2 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r8 \once \override Stem.length = #6.4 e,8 |
  fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r2 |
  % page 4, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 4, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 4, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override Rest.extra-offset = #'(0.2 . 0) r2 \once \override Beam.positions = #'(-1 . -0.9) \once \override Dots.extra-offset = #'(0.4 . -0.1) b,8.[-\tweak extra-offset #'(-0.46 . 0.07) \f-\tweak extra-offset #'(0.63 . 2.46) ^\markup \bold "Tutti" cis16 \once \override Dots.extra-offset = #'(0.4 . -0.1) b,8. cis16] |
  \once \override Beam.positions = #'(1.9 . 1.9) b,,8 b,,8 b,,8 b,,8 \once \override Beam.positions = #'(-1 . -0.9) \once \override Dots.extra-offset = #'(0.3 . -0.1) b,8.[ cis16 \once \override Dots.extra-offset = #'(0.1 . 0) b,8. cis16] |
  fis,8 fis,8 fis,8 fis,8 \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) fis8.[ g16 \once \override Dots.extra-offset = #'(0.2 . -0.1) fis8. g16] |
  fis,8 fis,8 fis,8 fis,8 \once \override Beam.positions = #'(0 . 0.1) \once \override Dots.extra-offset = #'(0.3 . -0.1) fis8.[ g16 \once \override Dots.extra-offset = #'(0.3 . -0.1) fis8. g16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) b,8 b,8 b,8 fis16 e16 \once \override Beam.positions = #'(0.1 . -1) d8 cis16 b,16 fis8 b,8 |
  fis,4 r8 \once \override Beam.positions = #'(0.1 . -0.2) fis16 e16 \once \override Beam.positions = #'(0 . -1) d8 cis16 b,16 \once \override Stem.length = #11.2 fis8 \once \override Stem.length = #6.5 fis,8 |
  b,,4 \once \override Rest.extra-offset = #'(-0.6 . 0.3) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  R1 |
  % page 5, system 2
  \once \override Rest.extra-offset = #'(-0.2 . 0) r2 fis,4-\tweak extra-offset #'(-0.28 . 0.21) \p-\tweak extra-offset #'(-1.13 . 0.35) ^\markup \bold "Solo" \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  \once \override Stem.length = #6.6 fis,4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r4 fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 fis,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override Rest.extra-offset = #'(-0.3 . 0) r2 \once \override Stem.length = #6.4 fis,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 |
  % page 5, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  b,,4 \once \override Rest.extra-offset = #'(-0.1 . 0) r4 \once \override Stem.length = #6.3 b,,4 r4 |
  \once \override Stem.length = #6.6 b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 b,,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  % page 6, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \shape #'((-1.13 . -0.17) (2.29 . -1.35) (-2.67 . -1.31) (0.75 . -0.37)) Tie a,,1~ |
  a,,1 |
  \shape #'((-1.27 . -0.27) (3.1 . -1.68) (-3.34 . -1.53) (1.04 . -0.61)) Tie a,,1~ |
  a,,1 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.2) \shape #'((-0.56 . -0.21) (4.83 . -1.3) (-4.08 . -1.72) (1.34 . -0.32)) Tie a,,1~ |
  a,,1 |
  \shape #'((-1.48 . -0.46) (2.96 . -1.44) (-3.88 . -0.9) (0.56 . -0.48)) Tie a,,2~ \shape #'((0.5 . -0.31) (1.79 . 0.27) (-1.42 . 0.39) (-0.13 . -0.4)) Tie a,,4^~ \once \override Beam.positions = #'(-4.7 . -3.7) a,,16 a,16 e,16 cis,16 |
  \shape #'((0.31 . -0.51) (0.79 . 0.25) (-0.72 . 0.4) (-0.24 . -0.58)) Tie a,,4^~ \once \override Beam.positions = #'(-4.8 . -3.7) a,,16 a,16 e,16 cis,16 \shape #'((-0.11 . -0.06) (1.3 . -0.28) (-1.64 . 0.6) (-0.23 . -0.45)) Tie a,,4^~ \once \override Beam.positions = #'(-4.7 . -3.5) a,,16 a,16 e,16 cis,16 |
  % page 7, system 1
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0) \once \override Stem.length = #7.4 d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  d,8-\tweak extra-offset #'(-2.17 . 1.55) \f-\tweak extra-offset #'(0.07 . 0.42) ^\markup \bold "Tutti" d,8 d,8 d,8 \once \override Accidental.extra-offset = #'(-0.4 . -0.1) dis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override Beam.positions = #'(-2.2 . -2.3) e,8-\tweak extra-offset #'(-0.74 . -0.25) \f-\tweak extra-offset #'(0.14 . 0.15) ^\markup \bold "Tutti" e,8 e,8 e,8 \once \override Stem.length = #6.6 e,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r4 |
  % page 7, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 7, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  d,4-\tweak extra-offset #'(-0.15 . 0.98) \p \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 a,,4 r4 |
  a,,4 r4 \once \override Stem.length = #5.8 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  % page 8, system 1
  d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 \once \override Stem.length = #6.1 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  \once \override Stem.length = #6.2 d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  % page 8, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.2 . -0.1) \once \override Beam.positions = #'(-3 . -3) \once \override Dots.extra-offset = #'(0.2 . -0.1) d,8.[-\tweak extra-offset #'(-2.24 . 1.71) \f e,16 \once \override Dots.extra-offset = #'(0.2 . -0.1) d,8. e,16] d,16 e,16 d,16 e,16 \once \override Beam.positions = #'(-3.2 . -2) d,16 e,16 fis,16 g,16 |
  \once \override Beam.positions = #'(-3.2 . -4.3) a,8 a,,8 \once \override Beam.positions = #'(-4.5 . -3.1) a,,8 a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.1) fis,8 e,16 d,16 \once \override Beam.positions = #'(2.2 . 1.9) cis,8 b,,8 |
  a,,4 \once \override Rest.extra-offset = #'(-0.3 . -0.1) r8 \once \override Beam.positions = #'(-1.4 . -2.1) a,16-\tweak extra-offset #'(-1.16 . 0.84) _\markup { \italic "più" \dynamic f } g,16 \once \override Beam.positions = #'(-2.5 . -3.2) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Beam.positions = #'(-1.1 . -1.9) a,16-\tweak extra-offset #'(0.11 . 0.14) \ff g,16 \once \override Beam.positions = #'(-2.5 . -3.3) fis,8 e,16 d,16 \once \override Beam.positions = #'(-3.1 . -4.2) a,8 a,,8 |
  d,1\fermata \bar "|."
}

upper = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(-2.1 . -2) d'8.[-\tweak extra-offset #'(-0.53 . -0.53) \f-\tweak extra-offset #'(-3.48 . 0.03) ^\markup \bold \fontsize #1.6 "Allegro" e'16 \once \override Dots.extra-offset = #'(-0.1 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2.1 . -2.1) \once \override Dots.extra-offset = #'(0.1 . -0.2) d'8.[ e'16 d'8. e'16] \once \override Beam.positions = #'(-0.2 . -0.2) a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-2.1 . -2.2) \once \override Dots.extra-offset = #'(-0.2 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(-0.1 . -0.2) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2 . -2) \once \override Dots.extra-offset = #'(-0.1 . -0.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(-0.2 . 0) d'8. e'16] a,4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) \once \override Beam.positions = #'(-2.2 . -2.1) d'8.[ e'16 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16] g8 g8 g8 g8 |
  \once \override Beam.positions = #'(-2.6 . -2.8) \once \override Dots.extra-offset = #'(0 . -0.2) cis'8.[ d'16 cis'8. d'16] fis8 fis8 fis8 fis8 |
  \once \override Beam.positions = #'(-2.9 . -2.9) \once \override Dots.extra-offset = #'(0.2 . -0.2) b8.[ cis'16 b8. cis'16] e8 e8 e8 e8 |
  \once \override Beam.positions = #'(2.9 . 2.9) \once \override Dots.extra-offset = #'(0.2 . -0.2) a8.[ b16 \once \override Dots.extra-offset = #'(-0.1 . -0.1) a8. b16] <fis, d a,>2 |
  % page 2, system 1
  \once \override Dots.extra-offset = #'(0.5 . -0.3) <fis, d a,>2. \once \override Beam.positions = #'(1 . 2.1) d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(2.2 . 1.2) a8[ a,8] \once \override Beam.positions = #'(1.1 . 2.2) a,8[ <cis e a>8] << { \once \override Beam.positions = #'(3.5 . 2.8) <d a d'>8 <g a>8 <g a>4 } \\ { s8 \once \override Beam.positions = #'(-5.6 . -5.3) cis16 d16 \once \override Beam.positions = #'(-4.9 . -5.3) e8 d8 } >> |
  <cis g a>4 r8 <cis e a>8 << { \once \override Beam.positions = #'(3.5 . 2.8) <d a d'>8 <g a>8 <g a>4 } \\ { s8 \once \override Beam.positions = #'(-5.7 . -5.3) cis16 d16 \once \override Beam.positions = #'(-4.6 . -5.3) e8 d8 } >> |
  \once \override Stem.length = #6.5 <cis g a>4 r8 \once \override Stem.length = #7.4 <e a cis'>8 << { <a d'>4 \once \override Beam.positions = #'(3.3 . 2.9) d'8 cis'8 } \\ { \once \override Beam.positions = #'(-5 . -4.4) d8 e16 fis16 <e a>4 } >> |
  <fis d' d a>4-\tweak extra-offset #'(-2.15 . -1.22) ^\markup \bold \fontsize #2.5 "A" \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(-2.1 . -2.1) d'8.[-\tweak extra-offset #'(-1.12 . -0.86) \f-\tweak extra-offset #'(-1.94 . 0.18) ^\markup \bold \fontsize #2.5 "B" e'16 \once \override Dots.extra-offset = #'(0 . -0.1) d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2.1 . -2.1) d'8.[ e'16 d'8. e'16] \once \override Beam.positions = #'(-0.2 . -0.1) a,8 a,8 a,8 a,8 |
  \once \override Beam.positions = #'(-2.1 . -2.1) \once \override Dots.extra-offset = #'(0.2 . -0.2) d'8.[ e'16 d'8. e'16] d8 d8 d8 d8 |
  \once \override Beam.positions = #'(-2.1 . -2.1) \once \override Dots.extra-offset = #'(0 . -0.2) d'8.[ e'16 d'8. e'16] a,4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 <e cis a>8 |
  << { \once \override Beam.positions = #'(3.5 . 2.9) <d a d'>8[ <g a>8] <g a>4 } \\ { s8 \once \override Beam.positions = #'(-5.7 . -5.2) cis16 d16 \once \override Beam.positions = #'(-4.9 . -5.3) e8 d8 } >> <cis g a>4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Stem.length = #7.1 <e a cis'>8 |
  % page 3, system 1
  << { <a d'>4 \once \override Beam.positions = #'(3.3 . 3) d'8 cis'8 } \\ { \shape #'((-0.14 . 0.31) (0.13 . 0.59) (-0.56 . 0.12) (0.02 . 0.48)) Slur \once \override Beam.positions = #'(-4.9 . -4.1) d8( e16 fis16) <e a>4 } >> \once \override Stem.length = #5.2 <d fis a d'>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override Rest.extra-offset = #'(0.3 . 0) r2 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r8 <fis a>8-\tweak extra-offset #'(-0.9 . -0.14) \p |
  \once \override Stem.length = #4.9 <fis d' a>4-\tweak extra-offset #'(-2.48 . -1.24) ^\markup \bold \fontsize #2.5 "C" \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  % page 3, system 3
  r4 r8 \once \override Stem.length = #7.8 <fis d b>8 \once \override Stem.length = #5.5 <g e' b>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  R1 |
  \once \override Rest.extra-offset = #'(-0.1 . 0) r2 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 <g e b,>8 |
  <fis cis ais,>4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r2 |
  % page 4, system 1
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  % page 4, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 4, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override Rest.extra-offset = #'(0.3 . 0) r2 \once \override Beam.positions = #'(-3.1 . -3.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) b8.[-\tweak extra-offset #'(-0.79 . 0.29) \f cis'16 b8. cis'16] |
  b,8-\tweak extra-offset #'(-2.58 . 0.07) ^\markup \bold \fontsize #2.5 "D" b,8 b,8 b,8 \once \override Beam.positions = #'(-3 . -3) \once \override Dots.extra-offset = #'(0.2 . -0.1) b8.[ cis'16 \once \override Dots.extra-offset = #'(0.2 . -0.1) b8. cis'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1 . -1.1) \once \override Dots.extra-offset = #'(0.2 . 0.1) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.1 . 0) fis'8. g'16] |
  fis8 fis8 fis8 fis8 \once \override Beam.positions = #'(-1 . -1) fis'8.[ g'16 \once \override Dots.extra-offset = #'(0.1 . -0.2) fis'8. g'16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) \once \override Beam.positions = #'(-3 . -3) b8[ b8] \once \override Beam.positions = #'(-3.1 . -3.5) b8[ \once \override Accidental.extra-offset = #'(-0.1 . -0.1) <ais cis' fis'>8] << { <d' fis'>4 } \\ { \once \override Beam.positions = #'(-3 . -3) b8 ais16 b16 } >> \once \override Beam.positions = #'(-3.2 . -2.7) <ais cis' fis'>8 <b d' fis'>8 |
  \once \override Accidental.extra-offset = #'(-0.2 . -0.1) <ais cis' fis'>4 r8 <ais cis' fis'>8 << { <d' fis'>4 } \\ { \once \override Beam.positions = #'(-3 . -3.1) b8 ais16 b16 } >> \once \override Beam.positions = #'(-2.8 . -3.4) <b d' fis'>8 <ais cis' fis'>8 |
  \once \override Stem.length = #5.2 <fis d' b>4 \once \override Rest.extra-offset = #'(-0.6 . 0.1) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  % page 5, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . 0) \once \override Rest.extra-offset = #'(-0.2 . 0) r2 <fis cis a,>4-\tweak extra-offset #'(-1.35 . 0.78) \p \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  <fis cis a,>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 <fis cis a,>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  <fis cis a,>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 <fis cis a,>4 \once \override Rest.extra-offset = #'(-0.5 . 0.1) r4 |
  \once \override Rest.extra-offset = #'(-0.2 . 0) r2 <fis cis a,>4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  % page 5, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  <fis d b>4-\tweak extra-offset #'(-2.34 . -1.16) ^\markup \bold \fontsize #2.5 "E" \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  % page 6, system 1
  \once \override Stem.length = #6 <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 \once \override Stem.length = #6 <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 |
  \once \override Stem.length = #5.9 <fis d b>4 \once \override Rest.extra-offset = #'(-0.3 . 0) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  R1 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 7, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  \once \override Stem.length = #6.4 <d fis a>4-\tweak extra-offset #'(-2.06 . -0.77) ^\markup \bold \fontsize #2.5 "F" \once \override Stem.length = #6.4 <d fis a>4 \once \override Stem.length = #6.2 <b, fis b>4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override Stem.length = #6.5 <g e b,>4 \once \override Stem.length = #6.4 <g e b,>4 \once \override Stem.length = #6.2 <g e b>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 7, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 7, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . 0) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  <fis, a, d>4-\tweak extra-offset #'(-0.31 . 0.43) \p-\tweak extra-offset #'(-2.62 . -0) ^\markup \bold \fontsize #2.5 "G" \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Stem.length = #6.5 <a, cis e>4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  <e cis a,>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 <fis, d a,>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  % page 8, system 1
  <fis d a,>4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 <fis d a,>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 |
  <fis d a,>4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.1 . 0) r2 |
  R1 |
  R1 |
  % page 8, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . 0) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0) \once \override Beam.positions = #'(0.9 . 1) \once \override Dots.extra-offset = #'(0.1 . -0.2) d8.[-\tweak extra-offset #'(-0.34 . -0.58) \f-\tweak extra-offset #'(-1.97 . 0.12) ^\markup \bold \fontsize #2.5 "H" e16 \once \override Dots.extra-offset = #'(0.2 . -0.3) d8. e16] d4 d16 e16 fis16 g16 |
  \once \override Beam.positions = #'(2.3 . 1.2) a8[ a,8] \once \override Beam.positions = #'(1.2 . 2.1) a,8[ <cis e a>8] << { \once \override Beam.positions = #'(3.7 . 3.2) <d a d'>8[ <g a>8] <g a>4 } \\ { s8 \once \override Beam.positions = #'(-5.5 . -5.1) cis16 d16 \once \override Beam.positions = #'(-4.7 . -5.2) e8 d8 } >> |
  \once \override Stem.length = #6.5 <cis g a>4 r8 <cis e a>8-\tweak extra-offset #'(-2.04 . -0.06) _\markup { \italic "più" \dynamic f } << { \once \override Beam.positions = #'(3.7 . 3.1) <d a d'>8[ <g a>8] <g a>4 } \\ { s8 \once \override Beam.positions = #'(-5.8 . -5.2) cis16 d16 \once \override Beam.positions = #'(-4.7 . -5.1) e8 d8 } >> |
  \once \override Stem.length = #6.5 <cis g a>4 r8 <e a cis'>8-\tweak extra-offset #'(-0.16 . -0.47) \ff << { <a d'>4 d'8 cis'8 } \\ { \once \override Beam.positions = #'(-5.1 . -4.3) d8 e16 fis16 <e a>4 } >> |
  <d fis a d'>1\fermata \bar "|."
}

lower = \fixed c' {
  \clef bass \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.05 . -0.05) \time 4/4
  % page 1, system 1
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.1 . 0) d8.[ e16 d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0 . -0.1) \once \override Dots.extra-offset = #'(0 . -0.2) d8.[ e16 d8. e16] a,,8 a,,8 a,,8 a,,8 |
  \once \override Beam.positions = #'(0.1 . -0) \once \override Dots.extra-offset = #'(0.1 . 0.1) d8.[ e16 d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0.1 . -0) d8.[ e16 d8. e16] a,,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  % page 1, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) \once \override Beam.positions = #'(0.1 . 0.1) d8.[ e16 d8. e16] g,8 g,8 g,8 g,8 |
  \once \override Beam.positions = #'(-0.1 . -0.1) \once \override Dots.extra-offset = #'(0.2 . -0.1) cis8.[ d16 \once \override Dots.extra-offset = #'(0.2 . -0.1) cis8. d16] fis,8 fis,8 fis,8 fis,8 |
  \once \override Beam.positions = #'(-0.9 . -0.9) b,8.[ cis16 \once \override Dots.extra-offset = #'(0.1 . -0.1) b,8. cis16] \once \override Beam.positions = #'(-2.3 . -2.2) e,8 e,8 e,8 e,8 |
  \once \override Beam.positions = #'(-0.9 . -0.9) a,8.[ b,16 \once \override Dots.extra-offset = #'(-0.1 . -0.1) a,8. b,16] <d, d,,>2 |
  % page 2, system 1
  \once \override Dots.extra-offset = #'(0.4 . -0.2) \once \override Stem.length = #6 <d, d,,>2. \once \override Beam.positions = #'(-3 . -1.9) d,16 e,16 fis,16 g,16 |
  \once \override Beam.positions = #'(-3.4 . -4) a,8 a,,8 \once \override Beam.positions = #'(-4.3 . -3) a,,8 a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.1) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4 r8 \once \override Beam.positions = #'(-1.2 . -1.7) a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.1) fis,8 e,16 d,16 \once \override Beam.positions = #'(2.2 . 1.9) cis,8 b,,8 |
  a,,4 \once \override Rest.extra-offset = #'(-0.2 . -0.1) r8 \once \override Beam.positions = #'(-1.2 . -2) a,16 g,16 \once \override Beam.positions = #'(-2.3 . -3) fis,8 e,16 d,16 \once \override Beam.positions = #'(-3.5 . -4.3) a,8 a,,8 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 r2 |
  % page 2, system 2
  \set Staff.keepAliveInterfaces = #'(note-head-interface)
  R1 |
  R1 |
  R1 |
  % page 2, system 3
  R1 |
  R1 |
  R1 |
  R1 |
  % page 2, system 4
  \set Staff.keepAliveInterfaces = #'(note-head-interface multi-measure-interface)
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override Beam.positions = #'(0.1 . 0.1) d8.[ e16 d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.2 . 0.1) d8.[ e16 d8. e16] a,,8 a,,8 a,,8 a,,8 |
  \once \override Beam.positions = #'(0.1 . 0.1) d8.[ e16 d8. e16] d,8 d,8 d,8 d,8 |
  \once \override Beam.positions = #'(0.1 . 0) d8.[ e16 d8. e16] a,,4 \once \override Rest.extra-offset = #'(0.2 . 0) r8 \once \override Beam.positions = #'(-1.3 . -2) a,16 g,16 |
  \once \override Beam.positions = #'(-2.5 . -3.1) fis,8 e,16 d,16 cis,8 b,,8 a,,4 r8 \once \override Beam.positions = #'(-1.2 . -2) a,16 g,16 |
  % page 3, system 1
  \shape #'((-0.58 . 0.41) (-0.4 . 0.82) (0.64 . 0.83) (0.82 . 0.46)) RepeatTie \once \override Beam.positions = #'(-2.6 . -3.2) fis,8
  % facsimile only: begin
  \repeatTie
  % facsimile only: end
  \shape #'((-0.1 . -0.02) (0.43 . 0.45) (-0.1 . -0.18) (-0.18 . 0.24)) Slur e,16( d,16 \once \override Beam.positions = #'(-3.4 . -4.3) a,8) a,,8 d,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  % page 3, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0) \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  \once \override Rest.extra-offset = #'(0.2 . 0) r2 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 r8 \once \override Stem.length = #7.8 d8 |
  d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  % page 3, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.1 . -0.1) \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 r8 b,8 e,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  R1 |
  \once \override Rest.extra-offset = #'(0.1 . 0) r2 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 r8 e,8 |
  fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 r2 |
  % page 4, system 1
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.4 . 0) R1 |
  % page 4, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  R1 |
  % page 4, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override Rest.extra-offset = #'(0.3 . 0) r2 \once \override Beam.positions = #'(-0.9 . -0.9) \once \override Dots.extra-offset = #'(0.1 . -0.1) b,8.[ cis16 b,8. cis16] |
  b,,8 b,,8 b,,8 b,,8 \once \override Beam.positions = #'(-0.9 . -0.9) b,8.[ cis16 b,8. cis16] |
  fis,8 fis,8 fis,8 fis,8 \once \override Beam.positions = #'(0.1 . 0.1) \once \override Dots.extra-offset = #'(0.3 . 0.1) fis8.[ g16 fis8. g16] |
  fis,8 fis,8 fis,8 fis,8 \once \override Beam.positions = #'(0.1 . 0.1) fis8.[ g16 fis8. g16] |
  % page 5, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . 0) b,8 b,8 b,8 fis16 e16 d8 cis16 b,16 fis8 b,8 |
  fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0) r8 fis16 e16 \once \override Beam.positions = #'(0 . -0.9) d8 cis16 b,16 \once \override Beam.positions = #'(-1.3 . -2.2) fis8 fis,8 |
  b,,4 \once \override Rest.extra-offset = #'(-0.7 . 0.1) r4 r2 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  % page 5, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0) r2 fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 |
  fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 \once \override Stem.length = #6.4 fis,4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 |
  fis,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 fis,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  \once \override Rest.extra-offset = #'(-0.3 . 0) r2 fis,4 \once \override Rest.extra-offset = #'(-0.4 . 0.3) r4 |
  % page 5, system 3
  \once \override MultiMeasureRest.extra-offset = #'(-0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  b,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 |
  b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.1) r4 b,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.3) r4 |
  % page 6, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) b,,4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 b,,4 \once \override Rest.extra-offset = #'(-0.4 . 0.1) r4 |
  b,,4 \once \override Rest.extra-offset = #'(-0.4 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  % page 6, system 2
  \once \override Staff.KeySignature.extra-offset = #'(-0.3 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.6 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  % page 6, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.2 . -0.1) \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.1 . 0) R1 |
  % page 7, system 1
  \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  d,,4 d,4 \once \override Accidental.extra-offset = #'(-0.1 . 0) dis,4 \once \override Rest.extra-offset = #'(-0.1 . 0.3) r4 |
  \once \override MultiMeasureRest.extra-offset = #'(-0.2 . 0) R1 |
  e,,4 e,4 \once \override Stem.length = #6.5 e,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.3) r4 |
  % page 7, system 2
  \once \override MultiMeasureRest.extra-offset = #'(-0.5 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  % page 7, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.4 . -0) \once \override MultiMeasureRest.extra-offset = #'(-0.7 . 0) R1 |
  \once \override Stem.length = #6.1 d,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 a,,4 \once \override Rest.extra-offset = #'(-0.1 . 0.2) r4 |
  a,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.1) r4 d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.3) r4 |
  % page 8, system 1
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . 0) d,,4 \once \override Rest.extra-offset = #'(-0.3 . 0.2) r4 d,4 \once \override Rest.extra-offset = #'(-0.1 . 0.1) r4 |
  d,,4 \once \override Rest.extra-offset = #'(-0.2 . 0.2) r4 \once \override Rest.extra-offset = #'(-0.2 . 0) r2 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.3 . 0) R1 |
  % page 8, system 2
  R1 |
  R1 |
  R1 |
  \once \override MultiMeasureRest.extra-offset = #'(0.2 . 0) R1 |
  R1 |
  % page 8, system 3
  \once \override Staff.KeySignature.extra-offset = #'(-0.1 . -0) \once \override Beam.positions = #'(-2.9 . -3) d,8.[ e,16 d,8. e,16] d,4 \once \override Beam.positions = #'(-3 . -1.9) d,16 e,16 fis,16 g,16 |
  \once \override Beam.positions = #'(-3.2 . -4.2) a,8 a,,8 \once \override Beam.positions = #'(-4.3 . -3) a,,8 a,16 g,16 \once \override Beam.positions = #'(-2.4 . -3) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4 r8 \once \override Beam.positions = #'(-1.3 . -1.7) a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3.1) fis,8 e,16 d,16 cis,8 b,,8 |
  a,,4 r8 \once \override Beam.positions = #'(-1.2 . -2) a,16 g,16 \once \override Beam.positions = #'(-2.5 . -3) fis,8 e,16 d,16 \once \override Beam.positions = #'(-3.7 . -4.4) a,8 a,,8 |
  <d, d,,>1\fermata \bar "|."
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.16 . -6.32) \fontsize #9.09 "Concerto"
  \translate #'(56.07 . -11.17) \fontsize #1.95 "for"
  \translate #'(37.54 . -15.90) \fontsize #3.82 "Flute and String Orchestra"
  \translate #'(79.23 . -24.76) \bold \fontsize #0.28 "Antonio Vivaldi, Op. 10, No. 3"
  % facsimile only: begin
  \translate #'(111.86 . -0.89) \bold \fontsize #3 "1"
  % facsimile only: end
}
\noPageBreak
\score {
  <<
    \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.9 "Flute" \override InstrumentName.extra-offset = #'(-2.04 . 0.11) } \flute
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 \RemoveAllEmptyStaves instrumentName = \markup \fontsize #3.9 "Violin I" \override InstrumentName.extra-offset = #'(-0.49 . 0.18) } \violinOne
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 \RemoveAllEmptyStaves instrumentName = \markup \fontsize #3.9 "Violin II" \override InstrumentName.extra-offset = #'(0.35 . 0.14) } \violinTwo
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 \RemoveAllEmptyStaves instrumentName = \markup \fontsize #3.75 "Viola" \override InstrumentName.extra-offset = #'(-2.43 . 0.95) } \viola
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 \RemoveAllEmptyStaves instrumentName = \markup \fontsize #3.6 \override #'(baseline-skip . 2.81) \center-column { Violoncello Bass } \override InstrumentName.extra-offset = #'(2.08 . 0.04) } \bassi
    >>
    \new PianoStaff \with { instrumentName = \markup \fontsize #1.76 \override #'(baseline-skip . 3.05) \center-column { \fontsize #0.35 Cembalo \italic \fontsize #-0.6 "⟦Pianoforte⟧" } \override InstrumentName.extra-offset = #'(0.29 . 0.19) } <<
      \new Staff \with { \RemoveAllEmptyStaves } \upper
      \new Staff \with { \RemoveAllEmptyStaves } \lower
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override LeftEdge.space-alist.clef = #'(extra-space . 0.66) \override Clef.space-alist.key-signature = #'(minimum-space . 3.05) } \context { \Staff \override KeySignature.padding = #0 } }
}
