\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 15 of this edition (Jul. Heinr. Zimmermann, 1898), pages 10 to 11 of the scan.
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
  right-margin = 10.28\mm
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
  \translate #'(45.85 . -133.81) \fontsize #3.63 \concat { \bold "E-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.85 . -10.48) \fontsize #3.63 \concat { \bold "E-dur." }
%}
% facsimile only: begin
  \translate #'(60.09 . -133.81) \fontsize #0.43 \concat { \bold "(Mi-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.09 . -10.48) \fontsize #0.43 \concat { \bold "(Mi-majeur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.53)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.17)
  \override Staff.KeySignature.padding = #0.02
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.87))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.54))
%}
  \euterpes-bars "119.72" \euterpes-places "12.99 18.33 23.94 29.85 35.29 40.85 46.3 52.54 58.44 63.89 69.73 75.41 81.19 87.21 92.94 98.16 103.78 109.11 114.78"
  \clef treble \key e \major \once \omit Staff.TimeSignature \time 19/1 e1^\tweak extra-offset #'(-11.35 . -0.19) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.14 . -0.06) \espressivo^\tweak extra-offset #'(-0.40 . -0.23) \fermata gis1_\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.11) \espressivo^\tweak extra-offset #'(0.23 . -0.23) \fermata b1_\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.91) \espressivo^\tweak extra-offset #'(0.17 . -0.17) \fermata e'1_\tweak extra-offset #'(-0.18 . 0.41) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.06) \fermata gis'1^\tweak extra-offset #'(-0.23 . 0.00) \fermata b'1^\tweak extra-offset #'(0.06 . -0.09) \fermata e''1^\tweak extra-offset #'(0.17 . -0.06) \fermata gis''1^\tweak extra-offset #'(-0.23 . -0.03) \fermata fis''1^\tweak extra-offset #'(-0.28 . -0.03) \fermata dis''1^\tweak extra-offset #'(0.06 . -0.17) \fermata b'1^\tweak extra-offset #'(0.00 . -0.20) \fermata a'1^\tweak extra-offset #'(0.06 . -0.03) \fermata fis'1^\tweak extra-offset #'(0.00 . 0.00) \fermata dis'1^\tweak extra-offset #'(-0.23 . -0.14) \fermata b1^\tweak extra-offset #'(-0.45 . -0.17) \fermata a1^\tweak extra-offset #'(0.06 . -0.06) \fermata fis1^\tweak extra-offset #'(0.00 . -0.23) \fermata dis1^\tweak extra-offset #'(-0.06 . -0.14) \fermata e1^\tweak extra-offset #'(-0.45 . -0.23) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.25))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.92))
%}
  \euterpes-bars "49.82 85.51 120.69" \euterpes-places "14.24 17.31 19.8 22.01 24.11 26.5 28.77 31.26 33.42 35.86 38.02 40.34 42.67 44.99 47.26 | 51.58 54.81 57.14 59.07 61.28 63.55 65.7 67.97 70.19 72.29 74.44 76.66 78.92 81.08 83.24 | 87.44 90.56 92.83 94.98 97.19 99.52 101.73 103.78 105.88 108.26 110.24 112.34 114.27 116.32 118.25"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \once \override Beam.positions = #'(1.2 . 2.2) e8^\tweak extra-offset #'(-13.03 . 0.10) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.1 . -0.7) (-2.5 . -0.6) (0.9 . 0.5) (-0.0 . -0.6)) Slur fis16^( gis \once \override Beam.positions = #'(-3.8 . -2.5) a b cis' dis' e' dis' cis' b \once \override Beam.positions = #'(2.7 . 1.5) a gis fis e |
  \once \override Beam.positions = #'(1.7 . 2.8) fis8) \shape #'((-0.2 . -0.2) (-2.6 . 0.5) (1.4 . 1.0) (0.4 . -1.1)) Slur gis16^( a b cis' dis' e' \once \override Beam.positions = #'(-1.1 . -2.3) fis' e' dis' cis' b a gis fis |
  \once \override Beam.positions = #'(2.1 . 3.1) gis8) \shape #'(((-0.2 . -0.8) (0.0 . 0.9) (1.4 . 0.7) (-0.6 . 1.1)) ((1.5 . 0.7) (0.9 . 0.1) (0.3 . 0.5) (-0.3 . 0.4))) Slur a16^( b \once \override Beam.positions = #'(-2.8 . -1.3) cis' dis' e' fis' gis' fis' e' dis' \stemDown \once \override Beam.positions = #'(-2.7 . -3.7) cis' b a gis |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.15))
%}
  \euterpes-bars "49.65 85.79 120.74" \euterpes-places "12.71 15.77 18.27 20.71 23.09 25.48 27.8 30.24 32.63 35.01 37.39 39.72 42.21 44.54 47.09 | 51.8 55.04 57.19 59.35 61.39 63.72 65.87 68.09 70.24 72.51 74.56 77 79.15 81.31 83.46 | 87.61 90.73 92.88 95.15 97.37 99.63 101.79 103.95 106.16 108.37 110.36 112.51 114.39 116.43 118.36"
  \once \override Staff.KeySignature.extra-offset = #'(0.31 . 0) \stemNeutral a8) \shape #'((-0.6 . -1.4) (0.8 . 1.9) (3.7 . -1.7) (0.3 . -0.5)) Slur b16^( cis' \once \override Beam.positions = #'(-2.3 . -1.3) dis' e' fis' gis' a' gis' fis' e' \once \override Beam.positions = #'(-2.2 . -3.3) dis' cis' b a |
  \once \override Beam.positions = #'(-2.9 . -1.9) b8) \shape #'((-0.3 . 0.1) (2.9 . 1.8) (2.3 . -1.3) (-0.0 . -0.2)) Slur cis'16^( dis'
  % facsimile only: begin
  _\tweak extra-offset #'(0.99 . -5.30) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  \once \override Beam.positions = #'(-1.4 . -0.3) e' fis' gis' a' \once \override Beam.positions = #'(0.1 . -1.2) b' a' gis' fis' e' dis' cis' b |
  cis'8) \shape #'(((-0.5 . -0.3) (0.1 . 0.0) (-3.4 . 0.2) (-0.6 . 0.9)) ((0.7 . 0.2) (0.5 . -0.0) (-0.2 . 0.2) (-0.2 . 0.1))) Slur dis'16^( e' \once \override Beam.positions = #'(-1.3 . -0.1) fis' gis' a' b' \once \override Beam.positions = #'(0.1 . -1.1) cis'' b' a' gis' \once \override Beam.positions = #'(-1.6 . -2.6) fis' e' dis' cis' |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.74))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.21))
%}
  \euterpes-bars "46.33 82.76 120.75" \euterpes-places "12.24 15.2 17.25 19.58 21.91 24.02 26.3 28.57 30.68 33.01 35.18 37.51 39.67 41.95 44.06 | 48.49 51.57 53.85 56.12 58.23 60.56 62.78 65 67.11 69.44 71.6 73.88 76.04 78.21 80.43 | 84.87 88.22 90.39 92.78 95.05 97.33 99.72 102 104.39 106.72 109 111.45 113.72 116.17 118.45"
  \once \override Staff.KeySignature.extra-offset = #'(-0.54 . 0) \once \override Beam.positions = #'(-2.1 . -1.3) dis'8) \shape #'((-0.3 . -0.1) (0.8 . 1.3) (1.2 . -0.8) (0.3 . 0.1)) Slur e'16^( fis' \once \override Beam.positions = #'(-1.0 . -0.2) gis' a' b' cis'' \once \override Beam.positions = #'(0.2 . -1.0) dis'' cis'' b' a' \once \override Beam.positions = #'(-1.1 . -2.2) gis' fis' e' dis' |
  e'8) \shape #'((-0.2 . -0.1) (0.8 . 1.3) (3.5 . -0.8) (0.2 . 0.1)) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.9 . -0.1) a' b' cis'' dis'' \once \override Beam.positions = #'(0.2 . -0.8) e'' dis'' cis'' b' a' gis' fis' e' |
  \once \override Beam.positions = #'(-1.0 . -0.3) fis'8) \shape #'(((0.0 . 0.2) (0.8 . 1.5) (0.8 . -0.7) (-0.2 . -0.4)) ((0.6 . 0.1) (0.4 . -0.1) (-0.2 . -0.0) (-0.2 . 0.1))) Slur gis'16^( a' \once \override Beam.positions = #'(-0.3 . 0.2) b' cis'' dis'' e'' fis'' e'' dis'' cis'' b' a' gis' fis'
  % facsimile only: begin
  ^\tweak extra-offset #'(0.93 . 3.61) -\markup \fontsize #-1.0 \bold "13"
  % facsimile only: end
  |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.95))
%}
  \euterpes-bars "46.5 82.87 120.87" \euterpes-places "12.12 15.2 17.3 19.58 21.97 24.13 26.41 28.69 30.79 33.01 35.18 37.45 39.67 41.95 44.23 | 48.49 51.74 53.9 56.18 58.29 60.73 62.9 65.12 67.28 69.61 71.66 73.94 76.04 78.38 80.48 | 84.87 88.22 90.5 92.89 95.17 97.39 99.67 102.06 104.5 106.78 109.06 111.45 113.84 116.23 118.56"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) \once \override Beam.positions = #'(-1.0 . -0.4) gis'8) \shape #'((-0.3 . 0.0) (2.8 . 1.0) (-1.9 . -0.8) (-0.8 . 1.1)) Slur a'16^( b' cis'' dis'' e'' fis'' gis'' fis'' e'' dis'' \once \override Beam.positions = #'(-0.2 . -1.0) cis'' b' a' gis' |
  \once \override Beam.positions = #'(-1.1 . -0.4) fis'8) \shape #'((-0.1 . 0.1) (-1.3 . 0.0) (-1.0 . 0.9) (0.1 . 0.0)) Slur gis'16^( a' \once \override Beam.positions = #'(-0.1 . 0.8) b' cis'' dis'' e'' \once \override Beam.positions = #'(0.4 . -0.0) fis'' e'' dis'' cis'' \once \override Beam.positions = #'(-0.4 . -1.1) b' a' gis' fis' |
  e'8) \shape #'(((-0.5 . -0.1) (0.4 . 1.8) (2.1 . -0.5) (-0.2 . 0.3)) ((0.7 . 0.3) (0.6 . 0.2) (-0.1 . -0.0) (-0.3 . 0.3))) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.7 . 0.1) a' b' cis'' dis'' \once \override Beam.positions = #'(0.2 . -0.4) e'' dis'' cis'' b' \once \override Beam.positions = #'(-0.6 . -1.6) a' gis' fis' e' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.37))
%}
  \euterpes-bars "46.62 82.87 120.84" \euterpes-places "12.24 15.25 17.42 19.69 22.03 24.19 26.41 28.63 30.79 33.13 35.29 37.51 39.67 42.18 44.34 | 48.67 51.85 54.19 56.35 58.57 60.85 63.12 65.34 67.51 69.73 71.77 74.17 76.27 78.43 80.71 | 85.15 88.34 90.67 93.06 95.45 97.67 99.89 102.28 104.73 106.95 109.11 111.5 113.84 116.29 118.56"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) dis'8) \shape #'((-0.5 . -0.3) (0.3 . -0.0) (-4.3 . 0.3) (-0.9 . 1.4)) Slur e'16^( fis' \once \override Beam.positions = #'(-1.2 . -0.1) gis' a' b' cis'' \once \override Beam.positions = #'(0.2 . -0.8) dis'' cis'' b' a' gis' fis' e' dis' |
  cis'8) \shape #'((-0.5 . -0.4) (0.5 . 0.6) (1.1 . 1.4) (0.3 . 0.5)) Slur dis'16^( e' \once \override Beam.positions = #'(-1.5 . -0.3) fis' gis' a' b' \once \override Beam.positions = #'(0.2 . -0.8) cis'' b' a' gis' \once \override Beam.positions = #'(-1.2 . -2.3) fis' e' dis' cis' |
  \once \override Beam.positions = #'(-2.8 . -2.1) b8) \shape #'(((-0.4 . -0.0) (0.5 . 0.4) (0.7 . 0.4) (-0.3 . 1.5)) ((1.1 . 0.5) (0.2 . 0.2) (0.1 . 0.5) (-0.4 . 0.4))) Slur cis'16^( dis' e' fis' gis' a' \once \override Beam.positions = #'(-0.2 . -1.3) b' a' gis' fis' \once \override Beam.positions = #'(-1.8 . -3.2) e' dis' cis' b |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.05))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.52))
%}
  \euterpes-bars "43.71 77.18 109.11 120.16" \euterpes-places "12.52 15.48 17.25 19.47 21.52 23.39 25.39 27.38 29.37 31.36 33.24 35.4 37.57 39.5 41.72 | 45.59 48.72 50.6 52.59 54.59 56.69 58.74 61.02 63.12 65.23 67.16 69.1 71.09 73.2 75.25 | 78.78 81.85 83.84 85.83 87.83 89.82 91.7 93.46 95.51 97.33 99.38 101.26 103.19 105.13 106.84 | 110.88 114.55 117.42"
  \once \override Beam.positions = #'(-3.3 . -2.5) a8) \shape #'((-0.4 . -1.0) (0.4 . 1.1) (0.8 . -1.2) (-0.5 . -2.0)) Slur b16^( cis' dis' e' fis' gis' \once \override Beam.positions = #'(-0.1 . -1.3) a' gis' fis' e' \once \override Beam.positions = #'(-1.8 . -3.3) dis' cis' b a |
  gis8) \shape #'((-0.0 . -0.1) (-2.6 . -0.1) (-1.1 . 0.6) (-0.3 . -1.3)) Slur a16^( b \once \override Beam.positions = #'(-2.7 . -1.5) cis' dis' e' fis' \once \override Beam.positions = #'(-0.9 . -2.2) gis' fis' e' dis' \stemDown \once \override Beam.positions = #'(-2.6 . -4.0) cis' b a gis |
  \stemNeutral \once \override Beam.positions = #'(1.8 . 2.7) fis8) \shape #'((-0.2 . -0.1) (0.2 . 0.5) (-0.7 . 0.9) (-0.1 . -0.1)) Slur gis16^( a b cis' dis' e' \once \override Beam.positions = #'(-0.9 . -2.7) fis' e' dis' cis' b a gis fis |
  e4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.83))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.30))
%}
  \euterpes-bars "40.13 67.91 80.65 108.44 120.27" \euterpes-places "14 15.71 17.47 19.12 20.66 22.43 23.79 25.56 27.21 28.91 30.39 32.05 33.58 35.23 36.83 38.48 | 41.89 43.43 45.19 46.73 48.32 49.92 51.68 53.22 54.93 56.69 58.17 59.71 61.36 63.07 64.72 66.42 | 71.09 74.54 77.29 | 83.84 85.61 87.03 88.4 89.99 91.35 92.78 94.43 95.97 97.62 99.04 100.86 102.4 103.82 105.41 107.18 | 112.07 115.18 117.99"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.6 . 4.8) \shape #'((-0.2 . 0.1) (-0.5 . 0.5) (-0.9 . -0.9) (0.2 . 0.2)) Slur e16^\tweak extra-offset #'(-1.63 . -0.17) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-12.61 . -2.22) -\markup \fontsize #0.0 \bold "Accorde."  _( gis b e') \once \override Beam.positions = #'(-4.0 . -2.4) \shape #'((-0.3 . -0.1) (0.4 . 0.4) (0.4 . -0.4) (0.1 . -0.2)) Slur gis^( b e' gis') \once \override Beam.positions = #'(-3.0 . -1.3) \shape #'((-0.4 . -0.4) (0.3 . 0.5) (0.6 . -0.2) (0.3 . 0.1)) Slur b^( e' gis' b') \once \override Beam.positions = #'(-1.8 . -0.1) \shape #'((-0.2 . 0.0) (0.5 . 0.7) (0.6 . -0.2) (0.2 . 0.1)) Slur e'^( gis' b' e'') |
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((-0.1 . 0.3) (-0.9 . -0.0) (-0.8 . 1.3) (0.4 . -0.1)) Slur gis''16^( e'' b' gis') \once \override Beam.positions = #'(0.0 . -2.0) \shape #'((0.3 . 0.2) (-0.2 . -0.1) (-0.4 . 0.6) (0.3 . 0.0)) Slur e''^( b' gis' e') \shape #'((-0.1 . 0.1) (0.1 . 0.1) (0.3 . -0.0) (0.6 . -0.3)) Slur b'^( gis' e' b) \shape #'((-0.2 . 0.0) (-0.6 . -0.1) (-0.2 . 0.2) (0.0 . 0.3)) Slur gis'^( e' b gis) |
  }
  e4 r r2 |
  \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-5.0 . -3.1) \shape #'((-0.1 . 0.1) (0.7 . 0.4) (0.2 . -0.4) (0.2 . -0.0)) Slur e16^\tweak extra-offset #'(-0.15 . -0.16) -\markup \fontsize #-0.2 "4 mal." ^( gis b e' \stemNeutral \once \override Beam.positions = #'(-2.1 . -0.3) gis' b' e'' gis'') \once \override Beam.positions = #'(0.2 . -1.8) \shape #'((0.2 . 0.0) (0.0 . 0.1) (-0.4 . 1.0) (-0.4 . -0.2)) Slur gis''^( e'' b' gis' \stemDown \once \override Beam.positions = #'(-2.5 . -4.9) e' b gis e) |
  }
  \stemNeutral e4 r r2 \bar ".|:-|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.80))
%}
  \euterpes-bars "11.55 53.23 68.99 106.39 120.16" \euterpes-places "15.54 17.64 19.75 22.82 26.07 28.23 30.45 33.41 36.43 38.59 40.7 42.8 45.19 47.24 49.12 51.34 | 58 61.73 65.22 | 72.17 74.22 76.27 79.35 81.22 83.22 85.15 88.22 90.22 92.15 94.2 96.19 98.19 100.23 102.28 104.28 | 109.8 113.27 116.51"
  \repeat volta 2 { \once \override Beam.positions = #'(2.1 . 4.4) \shape #'((-0.1 . -0.3) (1.0 . -0.1) (0.4 . -0.3) (-0.4 . -0.1)) Slur eis16^\tweak extra-offset #'(-0.49 . -0.28) -\markup \fontsize #-0.2 "4 mal." ^( gis b d' \once \override Beam.positions = #'(-1.8 . 0.0) eis' gis' b' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'') \once \override Beam.positions = #'(0.2 . -1.4) \shape #'((0.1 . 0.0) (-0.2 . -0.5) (-0.6 . 0.4) (-0.2 . -0.2)) Slur eis''^( d'' b' gis' eis' d' b gis) |
  }
  eis4 r r2 |
  \repeat volta 2 { \once \override Beam.positions = #'(2.5 . 3.9) \shape #'((-0.1 . -0.3) (-1.7 . -1.9) (-1.4 . 0.2) (0.2 . -0.4)) Slur fis16^\tweak extra-offset #'(-0.32 . -0.64) -\markup \fontsize #-0.2 "4 mal." ^( a b dis'! fis' a' b' dis''!) \once \override Beam.positions = #'(0.2 . -1.2) \shape #'((-0.1 . -0.0) (0.7 . -0.7) (-0.4 . -0.1) (-0.0 . 0.1)) Slur fis''^( dis'' b' a' fis' dis' b a) |
  }
  \shape #'((-0.5 . 0.5) (0.1 . 0.8) (0.4 . 0.3) (0.5 . 0.1)) Slur gis4^( b) e2^\tweak extra-offset #'(-0.06 . -0.34) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.24))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.71))
%}
  \euterpes-bars "40.64 66.6 94.14 120.16" \euterpes-places "14.29 15.88 17.64 19.3 20.95 22.54 24.02 25.67 27.09 28.91 30.68 32.27 33.87 35.46 37.05 38.76 | 42.29 43.94 45.48 47.13 48.84 50.32 52.08 53.56 55.21 56.92 58.57 60.22 61.87 64.64 | 68.08 69.61 71.38 72.8 74.62 76.04 77.64 79.17 80.88 82.53 84.24 85.72 87.48 89.02 90.73 92.38 | 95.91 97.45 99.21 100.63 102.28 103.93 105.64 107.18 109 110.25 111.9 113.15 114.92 118.09"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \shape #'((-0.2 . -0.3) (-0.3 . 0.2) (-2.9 . -0.9) (-0.6 . 0.2)) Slur e16^\tweak extra-offset #'(-13.02 . -0.52) -\markup \fontsize #-0.4 \bold "Terzen." ^( gis fis a \once \override Beam.positions = #'(3.1 . 3.8) gis b a cis' \once \override Beam.positions = #'(-3.1 . -2.3) b dis' cis' e' \once \override Beam.positions = #'(-2.1 . -1.4) dis' fis' e' gis' |
  \once \override Beam.positions = #'(-1.1 . -0.8) fis' a' gis' b' \once \override Beam.positions = #'(-0.9 . -0.3) a' cis'' b' dis'' cis'' e'' dis'' fis'' e''8) r |
  \once \override Beam.positions = #'(0.7 . 0.2) \shape #'((-0.2 . -0.3) (-0.7 . -0.5) (-0.7 . 1.7) (-0.7 . -0.7)) Slur gis''16^( e'' fis'' dis'' \once \override Beam.positions = #'(0.1 . -0.4) e'' cis'' dis'' b' \once \override Beam.positions = #'(-0.2 . -0.9) cis'' a' b' gis' \once \override Beam.positions = #'(-0.8 . -1.4) a' fis' gis' e' |
  fis' dis' e' cis' dis' b cis' a \once \override Beam.positions = #'(2.8 . 2.1) b gis a fis e8) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
