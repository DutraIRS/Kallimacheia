\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 25 of this edition (Jul. Heinr. Zimmermann, 1898), pages 17 to 18 of the scan.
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

#(set-global-staff-size 20.00)

\paper {
  paper-width = 241.30\mm
  paper-height = 320.00\mm
  left-margin = 14.40\mm
  right-margin = 10.24\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
% facsimile only: begin
  \translate #'(27.61 . -58.54) \fontsize #-1.66 \concat { "*)" }
% facsimile only: end
%{ optimized only:
  \translate #'(27.61 . -10.48) \fontsize #-1.66 \concat { "*)" }
%}
% facsimile only: begin
  \translate #'(29.94 . -59.90) \fontsize #3.87 \concat { \bold "Etude für Chromatische Tonleiter." }
% facsimile only: end
%{ optimized only:
  \translate #'(29.94 . -11.84) \fontsize #3.87 \concat { \bold "Etude für Chromatische Tonleiter." }
%}
  \translate #'(0.17 . -173.59) \fontsize #-0.89 \override #'(line-width . 120.78) \justify-line { "*)" "Diese" "sehr" "nützliche" "Etude" "für" "Chromatische-Tonleiter," "muss" "im" "Anfang" "recht" "langsam" "geübt" "werden," "und" "muss" "auf" "egalität" "sehr" "ge-" }
  \translate #'(0.11 . -175.52) \fontsize #-0.63 \concat { "achtet werden." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.65)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.83)
  \override Staff.KeySignature.padding = #0.03
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  % the repeat signs and the wavy lines as the print draws them
  \override DoubleRepeatSlash.stencil = #ly:percent-repeat-interface::percent
  \override DoubleRepeatSlash.slope = #1.85
  \override DoubleRepeatSlash.thickness = #0.63
  \override DoubleRepeatSlash.dot-negative-kern = #0.33
  \override Glissando.style = #'trill
  \override Glissando.font-size = #-3.25
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.46))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.40))
%}
  \euterpes-bars "62.66 95.6 120.61" \euterpes-places "11.51 14.06 15.59 18.31 20.45 23.7 26.31 28.86 31.41 33.84 37.14 39.81 42.19 44.8 47.05 50.41 53.07 55.34 57.89 60.15 | 64.41 67.14 68.78 71.45 72.98 74.49 76.66 79.1 81.37 83.86 85.22 86.74 89.18 92.76 | 97.64 100.42 102.12 104.79 106.54 108.3 110.21 112.49 115.44 117.93"
  \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 \once \override Beam.positions = #'(1.8 . 1.8) \shape #'((0.0 . 0.0) (0.2 . 0.4) (-0.7 . 0.2) (-0.3 . 0.2)) Slur d32_( dis e eis) r8 \shape #'((0.0 . -0.1) (0.4 . 0.3) (-0.7 . 0.1) (-0.1 . 0.0)) Slur d32_( dis e eis) r8 \shape #'((-0.1 . -0.1) (0.3 . -0.0) (-0.0 . 0.2) (0.0 . 0.2)) Slur d32_( dis e eis) r8 \shape #'((-0.2 . 0.0) (0.2 . 0.3) (-0.8 . 0.1) (-0.2 . -0.1)) Slur d32_( dis e eis) r8 |
  \once \override Beam.positions = #'(1.2 . 2.1) \shape #'((-0.0 . 0.1) (0.3 . 0.2) (-1.1 . -0.2) (-0.4 . -0.1)) Slur d32*4/5_( dis e eis fis) r8 \repeat percent 3 { \once \override Beam.positions = #'(1.2 . 1.9) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) \shape #'((-0.0 . -0.0) (0.4 . 0.2) (-0.9 . 0.1) (-0.3 . 0.4)) Slur d32*4/5_( dis e eis fis) r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.2 . 2.8) \shape #'((-0.1 . -0.0) (-1.6 . 0.4) (0.6 . 0.5) (0.3 . 0.5)) Slur d32*4/6_( dis e eis fis g) r8 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.55))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.10))
%}
  \euterpes-bars "33.11 60.05 89.08 120.78" \euterpes-places "9.24 11.91 13.33 15.76 17.07 18.43 20.92 22.32 24.37 27.32 30.44 | 34.65 37.2 38.61 41.05 42.36 43.72 46.21 47.57 48.97 51.25 54.26 57.54 | 61.69 64.36 65.78 68.1 69.46 70.88 73.26 74.62 77.12 78.57 80.51 83.51 86.58 | 90.78 93.45 94.86 97.3 98.78 100.25 102.8 104.22 106.77 108.36 110.25 112.15 115.32 118.27"
  \repeat percent 4 { \once \override Beam.positions = #'(2.1 . 2.7) \shape #'((0.0 . -0.1) (-0.7 . -0.2) (0.9 . 0.2) (0.6 . 0.5)) Slur d32*4/7_( dis e eis fis g gis) r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.9 . 3.3) \shape #'((-0.1 . 0.4) (-1.0 . 0.3) (0.4 . 0.1) (0.2 . 0.0)) Slur d32*4/8_( dis e eis fis g gis a) r8 } |
  \repeat percent 4 { \shape #'((-0.3 . -0.3) (-3.0 . 0.1) (2.3 . -0.6) (2.5 . 2.2)) Slur d32*4/9_( dis e eis fis g gis a ais) r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.8 . 4.0) \shape #'((0.0 . -0.1) (-0.7 . 0.2) (-2.5 . -0.1) (0.1 . -0.4)) Slur d32*6/10_( dis e eis fis g gis a ais b) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.78))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.94))
%}
  \euterpes-bars "42.58 80.4 120.72" \euterpes-places "9.53 12.08 13.61 16.16 17.58 19.11 21.72 23.19 25.8 27.1 29.77 31.49 33.45 36.73 39.91 | 44.34 47.06 48.65 51.2 52.73 54.32 57.1 58.69 61.52 63.11 65.61 67.19 69.19 71.1 74.27 77.62 | 82.67 85.28 86.81 89.36 90.89 92.37 95.2 96.85 99.46 101.1 103.77 105.18 107.74 109.68 111.7 114.98 118.22"
  \repeat percent 4 { \once \override Beam.positions = #'(1.8 . 3.8) \shape #'((0.1 . 0.5) (-1.7 . 0.5) (-3.3 . -0.2) (-0.2 . -0.7)) Slur d32*6/11_( dis e eis fis g gis a ais b bis) r16 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.7 . 4.2) \shape #'((-0.0 . 0.2) (-0.4 . -0.4) (2.7 . 0.7) (0.1 . 0.2)) Slur d32*6/12_( dis e eis fis g gis a ais b bis cis') r16 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.8 . 4.9) \shape #'((-0.3 . 0.4) (-1.9 . -0.6) (3.1 . 0.7) (0.4 . 0.4)) Slur d32*6/13_( dis e eis fis g gis a ais b bis cis' d'!) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.49))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.26))
%}
  \euterpes-bars "44.45 81.54 120.55" \euterpes-places "8.96 11.4 12.7 15.2 16.5 17.86 20.19 21.49 23.82 25.23 28.01 29.66 32.38 34.87 36.08 38.04 40.48 42.8 | 45.82 48.25 49.67 52.22 53.53 54.94 57.5 58.97 61.41 62.83 65.38 66.74 69.01 71.56 73.77 75.33 76.43 78.3 80.11 | 82.56 85.11 86.47 88.97 90.33 91.69 94.13 95.49 97.93 99.29 101.84 103.2 105.47 107.96 110.29 112.67 113.71 115.32 117.14 119.01"
  \repeat percent 4 { \once \override Beam.positions = #'(1.9 . 4.9) \shape #'((0.2 . 0.3) (-2.5 . -0.2) (-1.0 . 0.2) (-0.4 . -0.4)) Slur d32*6/14_( dis e eis fis g gis a ais b bis cis' d'! dis') r16 } |
  \repeat percent 4 { \once \override Beam.positions = #'(1.9 . 5.2) \shape #'((0.3 . 0.4) (-2.5 . -0.0) (-2.8 . -0.8) (0.0 . 0.0)) Slur d32*6/15_( dis e eis fis g gis a ais b bis cis' d'! dis' e'!) r16 } |
  \repeat percent 4 { \once \override Beam.positions = #'(2.2 . 5.3) \shape #'((-0.2 . 0.5) (-3.8 . -0.1) (0.3 . -0.3) (-0.5 . 0.0)) Slur d32*6/16_( dis e eis fis g gis a ais b bis cis' d'! dis' e'! eis') r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.78))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.16))
%}
  \euterpes-bars "55.06 102.18 120.72" \euterpes-places "9.58 12.02 13.55 16.05 17.63 19.22 21.72 23.25 25.74 27.27 29.71 31.36 33.68 36.06 38.61 41.17 42.7 44.41 46.26 49.21 52.33 | 56.87 59.25 60.67 63.11 64.36 65.95 68.33 69.74 72.24 73.71 75.92 77.51 79.89 82.16 84.54 86.81 88.46 90.89 92.21 94.12 97.01 99.84 | 104.16 108.76 110.98 113.11 116.01 118.61"
  \repeat percent 4 { \once \override Beam.positions = #'(2.7 . 5.7) \shape #'((0.3 . 0.7) (-3.4 . 0.6) (2.1 . -0.7) (0.2 . 0.2)) Slur d32*6/17_( dis e eis fis g gis a ais b bis cis' d'! \once \override Accidental.extra-offset = #'(0.23 . 0.00) dis' e'! eis' fis') r16 } |
  \repeat percent 4 { \once \override Beam.positions = #'(2.7 . 6.0) \shape #'((-0.1 . 0.5) (-3.9 . -0.3) (3.2 . -0.8) (0.3 . 0.2)) Slur d32*6/18_( dis e eis fis g gis a ais b bis cis' d'! dis' e'! eis' fis' g'!) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.44 \once \override Glissando.bound-details.left.padding = #0.43 \once \override Glissando.bound-details.right.Y = #0.80 \once \override Glissando.bound-details.right.padding = #-0.72 \once \override Beam.positions = #'(-5.8 . -3.9) \shape #'((-0.1 . 0.7) (0.5 . 2.8) (-0.1 . 0.4) (0.1 . 0.6)) Slur d32*3^\tweak extra-offset #'(0.08 . -0.14) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando gis'32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.78))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.77))
%}
  \euterpes-bars "35.84 64.24 92.48 120.46" \euterpes-places "9.64 16.67 20.2 23.58 27.72 31.8 | 38.27 45.48 48.78 51.99 56.24 60.55 | 66.51 73.66 77.08 80.34 84.54 88.62 | 94.86 101.89 105.09 108.24 112.49 116.69"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.69 \once \override Glissando.bound-details.left.padding = #0.50 \once \override Glissando.bound-details.right.Y = #2.71 \once \override Glissando.bound-details.right.padding = #0.62 \once \override Beam.positions = #'(-5.8 . -3.4) \shape #'((-0.2 . 0.4) (-0.0 . 0.8) (0.0 . 0.2) (0.3 . -0.2)) Slur d32*3^\tweak extra-offset #'(0.02 . -0.12) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando a'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.84 \once \override Glissando.bound-details.left.padding = #0.60 \once \override Glissando.bound-details.right.Y = #1.82 \once \override Glissando.bound-details.right.padding = #0.20 \shape #'((-0.4 . 0.3) (-0.3 . 1.1) (-0.3 . 0.6) (-0.1 . 0.3)) Slur d32*3^\tweak extra-offset #'(0.03 . -0.07) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \once \override Accidental.extra-offset = #'(-0.28 . -0.17) ais'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.60 \once \override Glissando.bound-details.left.padding = #0.27 \once \override Glissando.bound-details.right.Y = #3.07 \once \override Glissando.bound-details.right.padding = #0.45 \shape #'((-0.2 . 0.1) (-0.2 . -0.1) (-0.7 . -0.0) (0.3 . 0.1)) Slur d32*3^\tweak extra-offset #'(0.03 . -0.32) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando b'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.92 \once \override Glissando.bound-details.left.padding = #0.42 \once \override Glissando.bound-details.right.Y = #2.40 \once \override Glissando.bound-details.right.padding = #0.00 \shape #'((-0.2 . 0.0) (-0.3 . 0.8) (0.0 . 0.5) (0.2 . 0.6)) Slur d32*3^\tweak extra-offset #'(0.03 . -0.05) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando bis'32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.97))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.57))
%}
  \euterpes-bars "36.01 64.42 92.49 120.38" \euterpes-places "9.64 16.96 20.43 23.75 28.01 32.09 | 38.39 45.59 48.9 52.22 56.41 60.72 | 66.63 73.94 77.25 80.46 84.77 88.73 | 95.04 102.01 105.32 108.35 112.66 116.75"
  \once \override Staff.KeySignature.extra-offset = #'(-0.48 . 0) \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.55 \once \override Glissando.bound-details.left.padding = #0.16 \once \override Glissando.bound-details.right.Y = #3.91 \once \override Glissando.bound-details.right.padding = #0.52 \once \override Beam.positions = #'(-5.9 . -3.1) \shape #'((-0.1 . 0.4) (0.2 . 1.1) (0.1 . 0.1) (0.2 . 0.2)) Slur d32*3^\tweak extra-offset #'(0.02 . -0.11) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando cis''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.71 \once \override Glissando.bound-details.left.padding = #0.51 \once \override Glissando.bound-details.right.Y = #4.30 \once \override Glissando.bound-details.right.padding = #0.47 \shape #'((-0.2 . 0.1) (0.2 . 1.3) (0.1 . -0.0) (0.2 . 0.0)) Slur d32*3^\tweak extra-offset #'(0.08 . -0.45) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando d''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.91 \once \override Glissando.bound-details.left.padding = #0.98 \once \override Glissando.bound-details.right.Y = #3.17 \once \override Glissando.bound-details.right.padding = #-0.20 \shape #'((-0.3 . 0.4) (0.1 . 2.1) (0.1 . 0.5) (0.2 . 0.5)) Slur d32*3^\tweak extra-offset #'(0.08 . -0.23) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando dis''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.70 \once \override Glissando.bound-details.left.padding = #0.07 \once \override Glissando.bound-details.right.Y = #5.08 \once \override Glissando.bound-details.right.padding = #0.65 \once \override Beam.positions = #'(-5.9 . -3.1) \shape #'((-0.1 . 0.5) (0.4 . 2.4) (0.9 . 0.2) (0.3 . 0.2)) Slur d32*3^\tweak extra-offset #'(0.02 . -0.11) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando e''32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.52))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.72))
%}
  \euterpes-bars "30 52.45 75.19 98.04 120.04" \euterpes-places "9.75 14.69 17.48 20.01 23.52 26.98 | 32.15 37.2 39.76 42.63 46.03 49.61 | 54.6 59.82 62.45 65.2 68.77 72.34 | 77.51 82.79 85.24 88.16 91.57 95.08 | 100.14 105.01 107.81 110.56 113.79 117.25"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.13 \once \override Glissando.bound-details.left.padding = #0.38 \once \override Glissando.bound-details.right.Y = #3.67 \once \override Glissando.bound-details.right.padding = #-0.81 \once \override Beam.positions = #'(-5.7 . -3.1) \shape #'((-0.2 . -1.8) (-0.1 . 1.3) (1.0 . 0.5) (0.3 . 0.6)) Slur d32*3^\tweak extra-offset #'(-0.20 . 0.22) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \once \override Accidental.extra-offset = #'(-0.23 . -0.06) f''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.17 \once \override Glissando.bound-details.left.padding = #0.04 \once \override Glissando.bound-details.right.Y = #3.73 \once \override Glissando.bound-details.right.padding = #-0.50 \shape #'((-0.3 . -1.5) (-0.3 . -0.4) (0.3 . 0.9) (0.0 . 0.3)) Slur d32*3^\tweak extra-offset #'(0.19 . -0.16) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \once \override Accidental.extra-offset = #'(-0.23 . -0.17) fis''!32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.23 \once \override Glissando.bound-details.left.padding = #0.51 \once \override Glissando.bound-details.right.Y = #4.35 \once \override Glissando.bound-details.right.padding = #-0.81 \stemDown \once \override Beam.positions = #'(-5.8 . -3.3) \shape #'((-0.3 . -2.6) (-0.9 . -1.4) (-1.3 . -0.7) (-0.5 . 0.6)) Slur d32*3^\tweak extra-offset #'(0.03 . 0.12) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemNeutral \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g''!32*3
  % facsimile only: begin
  _\tweak extra-offset #'(-2.02 . -5.92) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-1.23 \once \override Glissando.bound-details.left.padding = #-0.15 \once \override Glissando.bound-details.right.Y = #4.47 \once \override Glissando.bound-details.right.padding = #-0.14 \stemDown \once \override Beam.positions = #'(-5.9 . -3.7) \shape #'((-0.4 . -2.3) (-0.4 . 1.4) (-0.4 . -0.5) (-0.1 . 0.3)) Slur d32*3^\tweak extra-offset #'(0.03 . -0.43) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemNeutral \once \override Accidental.extra-offset = #'(-0.23 . -0.11) gis''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #-0.64 \once \override Glissando.bound-details.left.padding = #-0.73 \once \override Glissando.bound-details.right.Y = #6.99 \once \override Glissando.bound-details.right.padding = #1.00 \stemDown \once \override Beam.positions = #'(-5.7 . -3.4) \shape #'((-0.3 . -2.9) (-0.2 . 1.0) (1.5 . -0.4) (1.1 . 0.4)) Slur d32*3^\tweak extra-offset #'(0.08 . -0.55) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemNeutral a''32*3) r16 } \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.99))
%}
  \euterpes-bars "44.01 71.29 99.48 120.75" \euterpes-places "9.76 12.93 15.82 17.7 20.17 22.91 25.98 29.04 30.97 33.39 36.69 40.6 | 46.68 49.85 52.69 54.5 57.45 59.36 61.87 65.21 68.56 | 73.11 75.94 78.66 80.42 83.37 84.96 87.16 90.17 93.4 96.86 | 101.52 107.02 109.14 111.27 114.44 117.96"
  \once \override Beam.positions = #'(-0.2 . -0.4) \shape #'((0.4 . 0.0) (0.7 . -0.3) (-0.6 . 0.1) (0.0 . 0.1)) Slur a''32
  % facsimile only: begin
  ^\tweak extra-offset #'(-9.00 . -0.73) -\markup \fontsize #-0.9 \bold "20"
  % facsimile only: end
  ^( gis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) g'' fis'') r8 \repeat percent 3 { \once \override Beam.positions = #'(-0.2 . -0.5) \shape #'((0.3 . 0.0) (0.5 . -0.2) (-0.8 . 0.1) (-0.1 . 0.2)) Slur a''32^( gis'' g'' fis'') r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(-0.1 . -0.5) \shape #'((0.3 . 0.0) (0.8 . 0.1) (-1.4 . 0.3) (-0.5 . 0.1)) Slur a''32*4/5^( gis'' g'' fis'' f'') r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(-0.1 . -0.5) \shape #'((-0.0 . 0.0) (-0.9 . -0.3) (0.3 . -0.3) (-0.1 . -0.1)) Slur a''32*4/6^( gis'' g'' fis'' f'' e'') r8 } |
  \repeat percent 4 { \once \override Beam.positions = #'(-0.4 . -0.8) \shape #'((-0.2 . 0.1) (-0.6 . -0.0) (-0.5 . 0.7) (0.3 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.01) -\markup \fontsize #-0.8 \italic "chrom." ^(es''32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.88))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.09))
%}
  \euterpes-bars "30.29 52.86 76.34 98.4 120.78" \euterpes-places "10.04 15.14 17.88 20.69 24.15 27.5 | 32.44 37.55 40.62 43.15 46.61 50.07 | 55.01 60.8 63.65 66.41 69.92 73.49 | 78.15 83.32 86.28 89.03 92.32 95.9 | 100.33 106.28 109.08 111.72 115.18 118.47"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.72 \once \override Glissando.bound-details.left.padding = #0.75 \once \override Glissando.bound-details.right.Y = #4.40 \once \override Glissando.bound-details.right.padding = #0.27 \once \override Beam.positions = #'(0.1 . -0.3) \shape #'((0.1 . 0.2) (-0.5 . -0.0) (-0.4 . 0.9) (0.3 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.08 . 0.02) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando d''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.01 \once \override Glissando.bound-details.left.padding = #0.44 \once \override Glissando.bound-details.right.Y = #4.10 \once \override Glissando.bound-details.right.padding = #0.40 \once \override Beam.positions = #'(0.1 . -0.3) \shape #'((0.2 . 0.1) (-0.1 . -0.2) (-0.3 . 0.4) (0.0 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.14 . -0.13) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando cis''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.20 \once \override Glissando.bound-details.left.padding = #0.34 \once \override Glissando.bound-details.right.Y = #4.66 \once \override Glissando.bound-details.right.padding = #-0.07 \once \override Beam.positions = #'(-0.1 . -0.3) \shape #'((0.2 . -0.1) (-0.1 . -0.3) (-0.8 . 0.9) (-0.0 . 0.3)) Slur a''32*3^\tweak extra-offset #'(0.14 . -0.24) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando c''32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.00 \once \override Glissando.bound-details.left.padding = #0.21 \once \override Glissando.bound-details.right.Y = #3.32 \once \override Glissando.bound-details.right.padding = #0.41 \once \override Beam.positions = #'(-0.3 . -0.8) \shape #'((0.1 . -0.2) (-0.7 . -0.4) (-0.9 . 1.1) (-0.1 . 0.4)) Slur a''32*3^\tweak extra-offset #'(0.03 . -0.26) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando b'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #5.71 \once \override Glissando.bound-details.left.padding = #0.52 \once \override Glissando.bound-details.right.Y = #4.03 \once \override Glissando.bound-details.right.padding = #-0.05 \once \override Beam.positions = #'(-0.3 . -0.8) \shape #'((0.1 . -0.1) (-0.3 . -0.1) (-0.6 . 0.8) (-0.1 . 0.2)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.18) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando bes'32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.01))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.83))
%}
  \euterpes-bars "29.95 53.26 75.55 98 120.78" \euterpes-places "9.87 14.86 17.54 20.3 23.75 27.16 | 32.04 38.34 41.13 43.83 47.24 50.69 | 55.07 60.8 63.42 66.18 69.75 72.87 | 77.53 82.97 85.6 88.47 91.98 95.1 | 99.99 106.28 108.74 111.61 115.01 118.13"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.45 \once \override Glissando.bound-details.left.padding = #0.67 \once \override Glissando.bound-details.right.Y = #2.53 \once \override Glissando.bound-details.right.padding = #0.60 \once \override Beam.positions = #'(-0.2 . -0.9) \shape #'((-0.1 . 0.1) (-0.4 . -0.2) (-0.8 . 1.1) (0.4 . 0.0)) Slur a''32*3^\tweak extra-offset #'(0.13 . -0.02) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando a'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #5.90 \once \override Glissando.bound-details.left.padding = #0.58 \once \override Glissando.bound-details.right.Y = #2.88 \once \override Glissando.bound-details.right.padding = #0.21 \once \override Beam.positions = #'(-0.3 . -1.3) \shape #'((0.1 . -0.3) (0.2 . 0.2) (0.3 . 0.4) (0.2 . 0.0)) Slur a''32*3^\tweak extra-offset #'(-0.03 . -0.23) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando gis'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.66 \once \override Glissando.bound-details.left.padding = #0.74 \once \override Glissando.bound-details.right.Y = #3.89 \once \override Glissando.bound-details.right.padding = #-0.55 \once \override Beam.positions = #'(-0.0 . -1.3) \shape #'((-0.3 . -0.2) (-0.1 . 0.5) (0.3 . 0.5) (0.3 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.02 . -0.20) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'!32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.67 \once \override Glissando.bound-details.left.padding = #1.12 \once \override Glissando.bound-details.right.Y = #2.39 \once \override Glissando.bound-details.right.padding = #0.05 \once \override Beam.positions = #'(-0.2 . -2.0) \shape #'((-0.2 . -0.1) (-0.7 . 0.4) (0.1 . 1.1) (0.2 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.13) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando fis'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #7.04 \once \override Glissando.bound-details.left.padding = #1.54 \once \override Glissando.bound-details.right.Y = #4.00 \once \override Glissando.bound-details.right.padding = #-1.41 \once \override Beam.positions = #'(-0.1 . -1.9) \shape #'((0.2 . -0.3) (-0.4 . 0.2) (-0.0 . 0.8) (-0.0 . 0.1)) Slur a''32*3^\tweak extra-offset #'(0.02 . -0.36) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando f'32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.95))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.87))
%}
  \euterpes-bars "30.23 52.86 75.2 96.76 120.89" \euterpes-places "10.1 15.26 17.94 20.69 23.87 27.1 | 32.21 38.17 40.79 43.72 46.89 50.18 | 54.79 60.18 62.91 65.5 68.79 72.02 | 77.02 82.29 84.98 87.67 91.08 94.31 | 98.91 105.55 108.17 110.87 114.27 117.62"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.21 \once \override Glissando.bound-details.left.padding = #0.27 \once \override Glissando.bound-details.right.Y = #1.78 \once \override Glissando.bound-details.right.padding = #0.15 \once \override Beam.positions = #'(-0.2 . -1.9) \shape #'((-0.3 . -0.1) (-0.8 . 0.6) (0.5 . 1.1) (0.4 . 0.0)) Slur a''32*3^\tweak extra-offset #'(-0.04 . -0.30) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando e'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.82 \once \override Glissando.bound-details.left.padding = #0.62 \once \override Glissando.bound-details.right.Y = #3.42 \once \override Glissando.bound-details.right.padding = #-1.18 \once \override Beam.positions = #'(-0.3 . -2.2) \shape #'((0.3 . -0.1) (0.1 . 0.5) (0.3 . 0.5) (0.0 . 0.3)) Slur a''32*3^\tweak extra-offset #'(0.03 . -0.13) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando es'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.71 \once \override Glissando.bound-details.left.padding = #1.02 \once \override Glissando.bound-details.right.Y = #1.35 \once \override Glissando.bound-details.right.padding = #0.27 \once \override Beam.positions = #'(-0.3 . -2.2) \shape #'((0.2 . -0.3) (-0.1 . 0.4) (0.3 . 0.7) (0.3 . 0.2)) Slur a''32*3^\tweak extra-offset #'(-0.09 . -0.47) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando d'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.99 \once \override Glissando.bound-details.left.padding = #1.05 \once \override Glissando.bound-details.right.Y = #0.91 \once \override Glissando.bound-details.right.padding = #0.08 \once \override Beam.positions = #'(-1.1 . -2.7) \shape #'((0.2 . -0.3) (-0.6 . 0.3) (0.1 . 1.1) (0.1 . 0.2)) Slur a''32*3^\tweak extra-offset #'(0.14 . -0.47) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando cis'32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.65 \once \override Glissando.bound-details.left.padding = #0.78 \once \override Glissando.bound-details.right.Y = #2.36 \once \override Glissando.bound-details.right.padding = #-1.56 \once \override Beam.positions = #'(-0.8 . -2.9) \shape #'((0.4 . -0.1) (-0.3 . 0.3) (-0.3 . 1.0) (0.4 . -0.1)) Slur a''32*3^\tweak extra-offset #'(0.14 . -0.36) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando c'32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.82))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.74))
%}
  \euterpes-bars "30.46 53.54 75.72 98.34 120.89" \euterpes-places "10.1 15.03 17.82 20.47 23.87 27.33 | 32.27 38.34 40.85 43.72 47.07 50.41 | 55.35 60.69 63.48 66.35 69.75 73.1 | 77.81 83.66 86.22 89.26 92.32 95.5 | 100.56 106.46 108.85 111.66 114.84 118.24"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.62 \once \override Glissando.bound-details.left.padding = #0.80 \once \override Glissando.bound-details.right.Y = #-0.55 \once \override Glissando.bound-details.right.padding = #0.42 \shape #'((-0.1 . 0.1) (-2.2 . 0.5) (-0.2 . 1.6) (0.5 . -1.5)) Slur a''32*3^\tweak extra-offset #'(0.02 . -0.12) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando b32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.86 \once \override Glissando.bound-details.left.padding = #1.23 \once \override Glissando.bound-details.right.Y = #1.91 \once \override Glissando.bound-details.right.padding = #-1.22 \once \override Beam.positions = #'(-2.2 . -3.6) \shape #'((-0.1 . 0.1) (-1.3 . 0.6) (-0.5 . 1.9) (0.4 . -0.3)) Slur a''32*3^\tweak extra-offset #'(0.02 . -0.07) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando bes32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.72 \once \override Glissando.bound-details.left.padding = #0.79 \once \override Glissando.bound-details.right.Y = #0.04 \once \override Glissando.bound-details.right.padding = #0.22 \once \override Beam.positions = #'(-2.4 . -4.0) \shape #'((0.4 . -0.1) (-0.3 . 0.0) (0.5 . -0.0) (0.6 . -2.1)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.41) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando a32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.83 \once \override Glissando.bound-details.left.padding = #1.11 \once \override Glissando.bound-details.right.Y = #1.15 \once \override Glissando.bound-details.right.padding = #-1.29 \once \override Beam.positions = #'(-2.4 . -4.5) \shape #'((0.2 . 0.0) (-2.2 . 0.4) (-0.1 . 2.1) (0.3 . -1.3)) Slur a''32*3^\tweak extra-offset #'(0.03 . -0.29) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando gis32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #7.27 \once \override Glissando.bound-details.left.padding = #1.46 \once \override Glissando.bound-details.right.Y = #1.37 \once \override Glissando.bound-details.right.padding = #-1.42 \once \override Beam.positions = #'(-2.2 . -4.3) \shape #'((0.5 . -0.1) (0.1 . -0.1) (0.2 . -0.2) (0.4 . -1.3)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.41) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando g!32*3) r16 } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.17))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.09))
%}
  \euterpes-bars "29.72 52.86 74.01 97.1 120.07" \euterpes-places "10.15 15.14 17.82 20.35 23.7 26.93 | 32.04 37.94 40.62 43.21 46.55 49.79 | 54.84 59.72 62.59 65.46 68.33 71.2 | 78.72 82.29 85.2 87.96 91.08 94.59 | 99.2 105.15 108 110.64 114.1 117.45"
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.47 \once \override Glissando.bound-details.left.padding = #0.88 \once \override Glissando.bound-details.right.Y = #-1.04 \once \override Glissando.bound-details.right.padding = #0.01 \once \override Beam.positions = #'(-2.5 . -5.0) \shape #'((0.4 . -0.3) (-1.1 . 0.1) (0.4 . 0.4) (0.5 . -2.6)) Slur a''32*3^\tweak extra-offset #'(-0.03 . -0.62) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando fis32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.75 \once \override Glissando.bound-details.left.padding = #0.94 \once \override Glissando.bound-details.right.Y = #0.39 \once \override Glissando.bound-details.right.padding = #-1.17 \once \override Beam.positions = #'(-2.5 . -4.9) \shape #'((0.2 . -0.1) (-1.0 . 0.3) (0.4 . 1.5) (0.4 . -2.1)) Slur a''32*3^\tweak extra-offset #'(0.20 . -0.40) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando f32*3) r16 } |
  % facsimile only: begin
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.95 \once \override Glissando.bound-details.left.padding = #1.17 \once \override Glissando.bound-details.right.Y = #-2.09 \once \override Glissando.bound-details.right.padding = #1.08 \once \override Beam.positions = #'(-2.7 . -5.2) \shape #'((0.1 . -0.2) (1.4 . -0.8) (1.0 . -2.1) (0.6 . -3.4)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.34) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemDown e32*3) s16 } |
  % facsimile only: end
  %{ optimized only:
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.95 \once \override Glissando.bound-details.left.padding = #1.17 \once \override Glissando.bound-details.right.Y = #-2.09 \once \override Glissando.bound-details.right.padding = #1.08 \once \override Beam.positions = #'(-2.7 . -5.2) \shape #'((0.1 . -0.2) (1.4 . -0.8) (1.0 . -2.1) (0.6 . -3.4)) Slur a''32*3^\tweak extra-offset #'(0.08 . -0.34) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemDown e32*3) r16 } |
  %}
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #7.02 \once \override Glissando.bound-details.left.padding = #1.78 \once \override Glissando.bound-details.right.Y = #3.26 \once \override Glissando.bound-details.right.padding = #-4.34 \stemNeutral \once \override Beam.positions = #'(-3.6 . -5.7) \shape #'((-0.1 . 0.3) (1.7 . -0.7) (1.2 . -3.2) (0.5 . -4.8)) Slur a''32*3^\tweak extra-offset #'(-0.09 . -0.34) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemDown es32*3) r16 } |
  \repeat percent 4 { \once \override Glissando.bound-details.left.Y = #6.79 \once \override Glissando.bound-details.left.padding = #1.11 \once \override Glissando.bound-details.right.Y = #-2.24 \once \override Glissando.bound-details.right.padding = #0.24 \stemNeutral \once \override Beam.positions = #'(-2.6 . -6.0) \shape #'((0.0 . 0.0) (1.3 . -0.7) (0.7 . -1.1) (0.3 . -2.5)) Slur a''32*3^\tweak extra-offset #'(0.02 . -0.40) -\markup \fontsize #-0.8 \italic "chrom." ^(\glissando \stemDown d32*3) r16 } \once \override Score.TextMark.extra-offset = #'(-0.62 . -0.40) \once \override Score.TextMark.self-alignment-X = #CENTER \textEndMark \markup \fontsize #2.5 \musicglyph "scripts.ufermata" \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
