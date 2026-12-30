\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 26 of this edition (Jul. Heinr. Zimmermann, 1898), pages 18 to 19 of the scan.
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
  right-margin = 10.77\mm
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
  \translate #'(44.46 . -97.61) \fontsize #3.73 \concat { \bold "Intervallen-Etude." }
% facsimile only: end
%{ optimized only:
  \translate #'(44.46 . -10.48) \fontsize #3.73 \concat { \bold "Intervallen-Etude." }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.6)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.03)
  \override Staff.KeySignature.padding = #0.03
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.33))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.20))
%}
  \euterpes-bars "46.39 81.39 113.09 120.12" \euterpes-places "11.91 14.75 16.67 19.57 21.67 24.56 26.15 27.9 29.78 31.59 33.63 36.3 38.11 39.93 41.91 44.81 | 48.15 50.14 52.01 54.96 56.72 58.47 60.18 61.93 63.92 66.58 69.31 71.12 73.05 75.89 77.76 79.63 | 83.2 84.79 86.55 89.38 90.97 92.73 94.43 97.27 98.91 100.33 102.26 105.09 106.63 108.27 109.97 111.45 | 114.79 117.62"
  \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \once \override Beam.positions = #'(1.1 . 1.2) \shape #'((0.2 . 0.1) (-0.8 . 0.9) (1.4 . -1.2) (0.5 . 1.6)) Slur d16^\tweak extra-offset #'(-3.83 . 1.84) -\markup \fontsize #0.8 \bold "Moderato." _\tweak extra-offset #'(-0.34 . 0.32) \p_( es d e \once \override Beam.positions = #'(1.0 . 2.0) d eis d fis d g d gis d a d ais) |
  \shape #'((0.1 . -0.0) (-3.2 . 0.4) (1.6 . -0.9) (0.6 . 1.2)) Slur d16_( b d bis \once \override Beam.positions = #'(3.6 . 4.2) d cis' d d' \once \override Beam.positions = #'(3.7 . 4.7) d dis' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) d! e' \once \override Beam.positions = #'(4.7 . 5.5) d eis' d fis') |
  \shape #'((-0.5 . -1.1) (-1.5 . 0.9) (2.6 . -0.3) (0.1 . -0.1)) Slur d16^( g' d gis' \once \override Beam.positions = #'(-5.3 . -5.2) d a' d ais' \once \override Beam.positions = #'(-5.2 . -5.2) d b' d bis' \once \override Beam.positions = #'(-5.3 . -5.2) d cis'' d d'') |
  d''2^\tweak extra-offset #'(0.48 . 0.17) -> r^\tweak extra-offset #'(0.00 . -0.12) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.11))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.98))
%}
  \euterpes-bars "40.89 75.6 110.54 120.18" \euterpes-places "10.15 11.85 13.78 16.33 18.04 19.74 21.5 23.2 25.01 27.79 29.44 31.25 32.9 35.56 37.43 39.19 | 43.56 46.39 48.21 49.57 51.5 54.28 56.26 59.1 60.63 62.5 64.09 66.98 68.63 70.27 72.09 73.79 | 78.1 80.82 82.41 84.11 85.92 88.7 90.23 91.99 93.86 96.59 98.12 99.76 101.69 104.53 106.11 108.95 | 113.49 117.34"
  \shape #'((0.2 . 0.0) (-3.0 . 0.5) (1.6 . -0.7) (0.5 . 1.3)) Slur dis16_( e dis eis \once \override Beam.positions = #'(1.8 . 2.1) dis fis dis g dis gis dis a \once \override Beam.positions = #'(2.6 . 3.0) dis ais dis b) |
  \once \override Beam.positions = #'(2.9 . 3.4) \shape #'((-0.3 . 0.0) (-3.6 . 0.2) (3.0 . -0.3) (0.7 . 1.4)) Slur dis16_( bis dis cis' \once \override Beam.positions = #'(3.7 . 4.4) dis cisis' dis dis' \once \override Beam.positions = #'(4.4 . 5.0) dis e' dis eis' \once \override Beam.positions = #'(5.1 . 5.6) dis fis' dis g') |
  \once \override Beam.positions = #'(-5.1 . -5.1) \shape #'((-0.5 . 3.6) (0.3 . -6.4) (5.3 . -10.6) (0.1 . -0.1)) Slur dis16^( gis' dis a' \once \override Beam.positions = #'(-5.1 . -5.1) dis \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais' dis b' \once \override Beam.positions = #'(-5.1 . -5.1) dis bis' dis cis'' \once \override Beam.positions = #'(-5.1 . -5.0) dis \once \override Accidental.extra-offset = #'(-0.23 . -0.06) cisis'' dis dis'') |
  \once \override Accidental.extra-offset = #'(-0.34 . -0.17) dis''2^\tweak extra-offset #'(0.31 . 0.08) -> r^\tweak extra-offset #'(0.00 . -0.23) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.80))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.67))
%}
  \euterpes-bars "43.33 76.06 111.56 120.29" \euterpes-places "10.27 13.16 14.75 17.41 19.23 21.04 22.69 25.64 27.17 28.87 30.68 33.29 34.94 36.69 38.4 41.4 | 44.92 46.68 48.49 50.19 51.84 54.45 56.49 58.13 59.72 62.5 65.11 66.81 68.46 70.27 72.09 74.75 | 77.93 79.86 81.73 84.68 86.26 88.14 90.18 93.13 95 96.81 98.8 100.73 102.77 105.77 107.59 109.52 | 113.66 117.68"
  \shape #'((0.2 . -0.0) (-0.9 . 0.3) (1.4 . 0.1) (0.3 . 1.5)) Slur e16_( f e fis e g e gis e a e ais e b e bis) |
  \once \override Beam.positions = #'(3.7 . 4.1) \shape #'((0.0 . -0.4) (-1.2 . -0.5) (-0.8 . 0.6) (-0.2 . -0.3)) Slur e16^( cis' e d' \once \override Beam.positions = #'(4.2 . 5.0) e dis' e e' \stemDown \once \override Beam.positions = #'(-4.7 . -4.6) e eis' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) e! fis' \stemNeutral \once \override Beam.positions = #'(-4.7 . -4.6) e g' e gis') |
  \once \override Beam.positions = #'(-4.7 . -4.6) \shape #'((-0.2 . -0.6) (-1.1 . 1.5) (3.2 . -1.6) (-0.3 . -0.2)) Slur e16^( a' e \once \override Accidental.extra-offset = #'(-0.23 . 0.00) ais' \once \override Beam.positions = #'(-4.7 . -4.6) e b' e bis' \once \override Beam.positions = #'(-4.7 . -4.6) e cis'' e d'' \once \override Beam.positions = #'(-4.7 . -4.7) e dis'' e e'') |
  e''2^\tweak extra-offset #'(0.48 . 0.17) -> r^\tweak extra-offset #'(0.17 . -0.29) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.25))
%}
  \euterpes-bars "42.2 77.87 111.73 120.12" \euterpes-places "10.15 11.85 13.56 16.33 17.98 20.76 22.57 24.22 26.15 28.98 30.57 32.27 34.09 36.81 38.51 40.38 | 44.75 47.7 49.23 51.95 53.77 56.55 58.3 60.91 62.56 64.15 65.85 68.8 70.5 73.16 74.81 76.51 | 80.14 82.97 84.34 86.04 87.63 90.4 91.94 93.58 95.17 96.64 98.46 101.12 102.77 105.43 107.99 110.48 | 114.4 117.97"
  \shape #'((0.4 . 0.3) (-0.8 . 0.5) (2.7 . -0.7) (0.4 . 1.1)) Slur eis16_( fis eis fisis eis gis eis a \once \override Beam.positions = #'(2.7 . 3.2) eis ais eis b eis bis eis cis') |
  \once \override Beam.positions = #'(3.4 . 4.2) \shape #'((-0.2 . -0.4) (-3.5 . -0.7) (2.6 . 0.7) (0.3 . -0.0)) Slur eis16^( d'! eis dis' \once \override Beam.positions = #'(4.1 . 4.8) eis disis' eis eis' \once \override Beam.positions = #'(-4.6 . -4.4) eis fis' eis \once \override Accidental.extra-offset = #'(-0.28 . 0.06) g'! \once \override Beam.positions = #'(-4.6 . -4.6) eis gis' eis a') |
  \once \override Beam.positions = #'(-4.7 . -4.7) \shape #'((-0.4 . 3.3) (1.4 . -5.0) (6.3 . -10.9) (0.3 . 0.1)) Slur eis16^( ais' eis b' \once \override Beam.positions = #'(-4.6 . -4.6) eis bis' eis cis'' \once \override Beam.positions = #'(-4.5 . -4.5) eis d'' eis dis'' \once \override Beam.positions = #'(-4.6 . -4.5) eis \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e''! eis! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) eis'') |
  eis''2^\tweak extra-offset #'(0.54 . 0.22) -> r^\tweak extra-offset #'(0.06 . -0.28) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.13))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.00))
%}
  \euterpes-bars "42.31 76.34 110.82 120.41" \euterpes-places "10.27 12.08 13.95 16.9 18.6 20.53 22.29 25.18 27 28.75 30.51 33.46 35.11 36.92 38.68 40.44 | 44.18 46.9 48.66 50.42 52.29 55.13 56.77 58.53 60.35 62.22 63.98 66.81 68.51 70.38 72.26 74.92 | 78.15 79.97 81.9 84.62 86.32 88.14 89.72 91.48 93.41 96.19 97.89 99.54 101.97 104.92 106.91 108.78 | 113.32 117.34"
  \shape #'((0.1 . 0.0) (-1.0 . -0.4) (2.7 . 0.2) (0.4 . 0.8)) Slur fis16_( g fis gis fis a fis ais fis b fis bis fis cis' fis d') |
  \stemDown \once \override Beam.positions = #'(-4.2 . -4.1) \shape #'((-0.4 . -0.2) (-2.4 . 1.2) (4.1 . -0.7) (0.6 . -0.6)) Slur fis16^( dis' fis e' \stemNeutral \once \override Beam.positions = #'(-4.3 . -4.2) fis eis' fis fis' fis g' fis gis' fis a' fis ais') |
  \shape #'((-0.7 . -1.3) (-3.7 . -0.4) (3.3 . -1.5) (-0.2 . -0.3)) Slur fis16^( b' fis bis' fis cis'' fis d'' fis \once \override Accidental.extra-offset = #'(-0.06 . -0.23) dis'' fis e'' fis eis'' fis fis'') |
  fis''2^\tweak extra-offset #'(0.25 . 0.17) -> r^\tweak extra-offset #'(0.00 . -0.23) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.10))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.97))
%}
  \euterpes-bars "43.56 77.47 111.67 120.29" \euterpes-places "10.21 13.21 14.97 17.41 18.77 21.33 23.14 24.84 26.88 29.83 31.7 33.46 35.22 37.04 39.02 42.03 | 45.26 47.19 49.17 52.06 53.6 55.41 57.51 59.32 61.2 63.8 65.9 67.72 69.48 72.37 74.07 75.89 | 79.46 82.12 83.94 85.7 87.68 89.38 91.2 94.2 96.08 97.95 99.71 102.77 104.3 106.06 107.99 109.91 | 113.49 117.4"
  \once \override Staff.KeySignature.extra-offset = #'(0.25 . 0) \shape #'((0.5 . 0.0) (-2.9 . 0.6) (2.3 . -0.7) (0.0 . 1.3)) Slur g16_( as g a \once \override Beam.positions = #'(2.7 . 3.1) g ais g b g bis g cis' \stemUp \once \override Beam.positions = #'(3.9 . 3.9) g d' g dis') |
  \stemNeutral \shape #'((-0.1 . -0.4) (-0.9 . 1.0) (3.2 . 0.3) (0.7 . -0.2)) Slur g16^( e' g eis' g fis' g
  % facsimile only: begin
  _\tweak extra-offset #'(0.48 . -1.74) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  g' g gis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g! a' g \once \override Accidental.extra-offset = #'(-0.23 . 0.00) ais' g b') |
  \shape #'((-0.7 . 2.9) (-0.1 . -5.5) (3.8 . -10.0) (-0.1 . -0.6)) Slur g16^( bis' g cis'' g d'' g dis'' g e'' g eis'' g fis'' g g'') |
  g''2^\tweak extra-offset #'(0.20 . 0.03) -> r^\tweak extra-offset #'(0.00 . -0.28) \fermata \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.05))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.97))
%}
  \euterpes-bars "42.16 78.99 112.81 120.42" \euterpes-places "9.7 11.52 13.39 16.23 17.93 19.8 21.62 24.46 26.39 28.2 30.02 31.84 33.76 36.77 38.42 40.52 | 44.72 47.55 49.31 51.07 53.23 55.9 58.68 61.51 63.39 65.32 67.13 69.69 71.33 72.98 74.79 77.35 | 81.55 83.42 84.95 86.71 88.53 91.25 92.95 94.71 96.41 99.31 100.9 102.54 104.47 107.08 108.84 111.51 | 114.97 117.92"
  \once \override Staff.KeySignature.extra-offset = #'(-0.43 . 0) \shape #'((-0.0 . 0.0) (-3.4 . 0.3) (3.8 . -0.3) (0.6 . 1.1)) Slur gis16_( a gis ais gis b gis bis \once \override Beam.positions = #'(3.6 . 4.0) gis cis' gis d' \stemUp \once \override Beam.positions = #'(4.0 . 4.5) gis dis' gis e') |
  \stemNeutral \shape #'((-0.4 . -0.8) (-1.2 . 1.9) (1.3 . -0.9) (0.1 . -0.6)) Slur gis16^( eis' gis fis' gis \once \override Accidental.extra-offset = #'(-0.23 . 0.11) g'! gis! gis' gis a' gis ais' gis b' gis bis') |
  \shape #'((1.3 . 0.8) (4.0 . 1.8) (1.3 . -0.5) (-0.3 . -0.6)) Slur gis16^( cis'' gis d'' gis \once \override Accidental.extra-offset = #'(-0.23 . -0.11) dis'' gis e'' gis \once \override Accidental.extra-offset = #'(-0.23 . 0.00) eis'' gis fis'' gis \once \override Accidental.extra-offset = #'(-0.23 . -0.06) fisis'' gis gis'') |
  gis''2^\tweak extra-offset #'(0.17 . 0.05) -> r
  % facsimile only: begin
  ^\tweak extra-offset #'(1.30 . 3.36) -\markup \fontsize #-0.9 \bold "21"
  % facsimile only: end
  ^\tweak extra-offset #'(0.00 . -0.23) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.22))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.14))
%}
  \euterpes-bars "41.65 75.08 110.32 120.47" \euterpes-places "9.65 12.31 14.19 16.91 18.5 21.22 22.76 24.51 26.22 27.86 29.68 32.29 34.05 35.92 37.62 40.23 | 43.47 45.11 46.93 48.75 50.56 53.12 54.93 56.69 58.22 61 63.67 65.15 67.02 69.8 71.33 72.98 | 76.84 78.65 80.75 83.59 85.58 87.5 89.49 92.33 94.26 96.07 97.95 99.93 101.8 104.76 106.63 108.56 | 112.76 117.01"
  \once \override Staff.KeySignature.extra-offset = #'(-0.43 . 0) \stemDown \once \override Beam.positions = #'(-3.6 . -3.6) \shape #'((-0.3 . 0.6) (-3.4 . 1.5) (3.5 . -0.8) (-0.0 . -0.5)) Slur a16^( bes a b \once \override Beam.positions = #'(-3.6 . -3.6) a bis a cis' \stemNeutral a d' a dis' a e' a eis') |
  \shape #'((-0.2 . -0.8) (-1.2 . 1.1) (2.3 . -0.3) (-0.3 . -0.1)) Slur a16^( fis' a g' a gis' a a' a ais' a! b' a bis' a cis'') |
  \shape #'((-0.5 . -1.2) (-2.6 . 0.4) (3.0 . -0.7) (-0.5 . -0.3)) Slur a16^( d'' a dis'' a e'' a eis'' a fis'' a g'' a gis'' a a'') |
  a''2^\tweak extra-offset #'(0.23 . 0.06) -> r^\tweak extra-offset #'(-0.06 . -0.23) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.52))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.44))
%}
  \euterpes-bars "37.96 66.91 93.63 120.53" \euterpes-places "9.48 12.2 13.62 16.12 17.59 20.09 21.39 23.04 24.4 26.1 27.35 29.85 31.1 32.74 33.71 36.55 | 39.44 41.03 42.5 45.17 46.53 48.12 49.48 50.96 52.38 54.93 57.37 58.73 60.32 62.82 64.12 65.77 | 67.81 69.74 71.05 73.43 74.74 76.38 77.69 80.18 81.32 82.85 84.21 86.6 87.85 89.43 90.51 92.21 | 95.11 97.55 99.31 101.18 102.6 105.04 106.06 107.65 108.84 110.83 112.02 114.23 115.2 116.96 118.6"
  \once \override Staff.KeySignature.extra-offset = #'(-0.26 . 0) \once \override Beam.positions = #'(1.0 . 1.1) \shape #'((-0.2 . -0.0) (-3.4 . 1.2) (-2.0 . -0.6) (0.4 . 1.1)) Slur d16_( es d e \once \override Beam.positions = #'(1.8 . 2.0) d eis d fis d g d gis d a d ais) |
  \shape #'((-0.0 . -0.1) (-2.4 . 0.4) (1.6 . -0.7) (0.3 . 1.1)) Slur d16_( b d bis \once \override Beam.positions = #'(3.6 . 4.0) d cis' d d' \once \override Beam.positions = #'(4.1 . 4.5) d dis' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) d! e' \once \override Beam.positions = #'(4.6 . 5.0) d eis' d fis') |
  \once \override Beam.positions = #'(-4.8 . -4.7) \shape #'((0.0 . -0.9) (-1.0 . 0.4) (0.1 . 0.6) (-0.1 . 0.1)) Slur d16^( g' d gis' \once \override Beam.positions = #'(-4.8 . -4.7) d a' d ais' \once \override Beam.positions = #'(-4.7 . -4.7) d b' d bis' \once \override Beam.positions = #'(-4.8 . -4.7) d cis'' d d'') |
  \once \override Beam.positions = #'(-4.8 . -4.7) \shape #'((-0.3 . 3.1) (1.1 . -3.4) (3.8 . -6.6) (-0.3 . -0.3)) Slur d^( dis'' d! e'' \once \override Beam.positions = #'(-4.8 . -4.8) d \once \override Accidental.extra-offset = #'(-0.23 . -0.11) eis'' d fis'' \stemDown \once \override Beam.positions = #'(-4.8 . -4.7) d \stemNeutral g'' \stemDown d \stemNeutral gis'' \stemDown \once \override Beam.positions = #'(-4.7 . -4.7) d \stemNeutral a'') a''8^\tweak extra-offset #'(-0.06 . -0.03) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.73))
%}
  \euterpes-bars "36.38 64.81 92.44 120.59" \euterpes-places "9.59 12.09 13.73 15.95 17.53 18.73 20.2 22.36 23.83 25.2 26.73 29.22 30.64 31.84 33.31 35.01 | 37.74 40.12 41.54 42.84 44.55 46.48 48.07 49.26 50.9 53.29 54.76 56.97 58.39 59.76 61.17 63.39 | 66.22 67.53 69 71.56 73.03 74.34 75.76 77.12 78.71 80.92 82.51 84.1 85.63 88.19 89.49 91.02 | 93.8 96.64 99.14 99.99 101.98 103.22 105.55 107.76 109.58 110.49 112.3 114.52 116.33 117.3 118.83"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) \shape #'((-0.1 . -0.2) (-3.3 . -1.0) (2.6 . 0.1) (0.4 . -0.8)) Slur a''16^( gis'' a'' g'' a'' fis'' a'' f'' a'' e'' a'' es'' a'' d'' a'' cis'') |
  \shape #'((-0.2 . -0.3) (-1.5 . -0.9) (3.4 . -0.4) (0.4 . -1.0)) Slur a''16^( \once \override Accidental.extra-offset = #'(-0.23 . -0.11) c'' a'' b' a'' bes' a'' a' a'' gis' a'' g' a'' fis' a'' f') |
  \shape #'((-0.1 . -0.3) (-3.2 . -1.1) (1.7 . 0.5) (0.4 . -0.7)) Slur a''16^( e' a'' es' a'' d' a'' cis' \once \override Beam.positions = #'(-2.5 . -3.1) a'' c' a'' b \once \override Beam.positions = #'(-3.2 . -3.6) a'' bes a'' a) |
  \once \override Beam.positions = #'(-3.5 . -3.8) \shape #'((-0.4 . -0.3) (-3.5 . -0.6) (2.8 . 0.2) (0.6 . -0.4)) Slur a''^( as \once \override Accidental.extra-offset = #'(-0.28 . -0.11) a''! g \once \override Beam.positions = #'(-4.8 . -4.8) a'' \stemDown fis \stemNeutral a'' \stemDown \once \override Accidental.extra-offset = #'(-0.23 . -0.17) f \stemNeutral \once \override Beam.positions = #'(-5.1 . -5.1) a'' \stemDown e \stemNeutral a'' \stemDown es \stemNeutral \once \override Beam.positions = #'(-5.4 . -5.4) a'' \stemDown d) d8^\tweak extra-offset #'(0.45 . -0.06) ->^\tweak extra-offset #'(-0.06 . -0.14) \fermata \bar "||" |
  }
  \layout { \context { \Score \omit BarNumber } }
}
