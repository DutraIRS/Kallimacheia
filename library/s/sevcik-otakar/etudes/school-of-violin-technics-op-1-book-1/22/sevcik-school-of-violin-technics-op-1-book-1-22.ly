\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 22 (G. Schirmer, 1905), pages 28 to 30 of the scan.
% Places are the scan's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-key-at-end =
#(define-void-function (places) (string?)
   "Euterpes' own: where the signs of the key that begins here stand at the end of the line before, in staff spaces from where it begins there. LilyPond does nothing."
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
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 15.14\mm
  right-margin = 0.00\mm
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
  \translate #'(54.61 . -86.52) \fontsize #3.89 "22."
% facsimile only: end
%{ optimized only:
  \translate #'(54.61 . -10.48) \fontsize #3.89 "22."
%}
% facsimile only: begin
  \translate #'(8.50 . -90.63) \fontsize #1.38 \override #'(line-width . 37.61) \justify-line { "Verschiedene" "Akkorde" "arpeggirt." }
% facsimile only: end
%{ optimized only:
  \translate #'(8.50 . -14.59) \fontsize #1.38 \override #'(line-width . 37.61) \justify-line { "Verschiedene" "Akkorde" "arpeggirt." }
%}
% facsimile only: begin
  \translate #'(68.61 . -90.85) \fontsize #1.59 \override #'(line-width . 35.84) \justify-line { "Arpeggios" "of" "Different" "Chords." }
% facsimile only: end
%{ optimized only:
  \translate #'(68.61 . -14.82) \fontsize #1.59 \override #'(line-width . 35.84) \justify-line { "Arpeggios" "of" "Different" "Chords." }
%}
% facsimile only: begin
  \translate #'(57.02 . -88.80) \override #'(thickness . 1.0) \draw-line #'(0 . -1.94)
% facsimile only: end
%{ optimized only:
  \translate #'(57.02 . -12.76) \override #'(thickness . 1.0) \draw-line #'(0 . -1.94)
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.7)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.72)
  \override Staff.KeySignature.padding = #0.07
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.18))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.15))
%}
  \euterpes-bars "34.08 61.13 86.07 112.04" \euterpes-places "6.05 9.3 11.53 14.04 17.58 19.58 21.92 24.03 26.08 28.71 30.82 32.99 | 35.16 38.3 40.35 42.86 45.83 47.89 49.83 51.88 53.88 56.16 58.1 59.99 | 62.27 64.38 66.38 68.55 70.95 72.72 74.94 76.94 79.11 81.22 83.16 84.93 | 87.21 89.1 91.21 93.66 95.66 97.89 99.89 101.83 103.99 106.28 108.33 110.1"
  \clef treble \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-6.2 . -5.3) \shape #'((-0.1 . 0.9) (-1.5 . -0.9) (-3.2 . 1.2) (0.1 . 0.1)) Slur c16^\tweak extra-offset #'(-0.2 . -3.4) -3_\tweak extra-offset #'(-0.3 . -0.4) \tenuto^([ es_\tweak extra-offset #'(-0.5 . -0.4) \tenuto \set stemRightBeamCount = #1 g_\tweak extra-offset #'(-0.3 . -0.3) \tenuto \set stemLeftBeamCount = #1 c' es' \set stemRightBeamCount = #1 g') \set stemLeftBeamCount = #1 \shape #'((0.9 . -0.1) (-0.6 . -0.4) (-0.7 . 2.1) (0.3 . 0.6)) Slur c''^\tweak extra-offset #'(0 . -0.3) -4^( g'^2 \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 c' g_\tweak extra-offset #'(-0.3 . -0.3) \tenuto es_\tweak extra-offset #'(-0.2 . -0.3) \tenuto)] \bar "" |
  \once \override Beam.positions = #'(-6.4 . -5.1) \shape #'((-0.0 . 0.4) (-1.0 . -0.4) (-1.5 . 1.2) (0.2 . 0.3)) Slur c16^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.00) e! \set stemRightBeamCount = #1 g \set stemLeftBeamCount = #1 c' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) e'!^\tweak extra-offset #'(0 . -1.5) \open \set stemRightBeamCount = #1 g') \set stemLeftBeamCount = #1 \shape #'((-0.0 . -0.1) (-2.1 . -0.3) (-1.7 . 2.7) (0.4 . 0.6)) Slur c''^( g' \set stemRightBeamCount = #1 e'^4 \set stemLeftBeamCount = #1 c' g e)] \bar "" |
  \once \override Beam.positions = #'(-6.3 . -5.3) \shape #'((-0.0 . 1.1) (-1.0 . 1.6) (1.0 . 2.2) (0.7 . 1.0)) Slur c16^([ e \set stemRightBeamCount = #1 a^\tweak extra-offset #'(-0.2 . -2) \open \set stemLeftBeamCount = #1 c' e'^\tweak extra-offset #'(0 . -2.3) \open \set stemRightBeamCount = #1 a' \set stemLeftBeamCount = #1 c''^4 a'^\tweak extra-offset #'(0.2 . -0.9) -3 \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0 . -0.3) -4 \set stemLeftBeamCount = #1 c' a^\tweak extra-offset #'(-0 . -1.4) -4 e)] \bar "" |
  \once \override Beam.positions = #'(-6.5 . -5.2) \shape #'((0.0 . 1.3) (-2.5 . -1.7) (-0.5 . 1.3) (0.8 . 1.2)) Slur c16^([ f \set stemRightBeamCount = #1 a^\tweak extra-offset #'(0.1 . -1.9) \open \set stemLeftBeamCount = #1 c' f' \set stemRightBeamCount = #1 a' \set stemLeftBeamCount = #1 c'' a' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 c' a^\tweak extra-offset #'(0 . -1.4) -4 f)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.89))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.27))
%}
  \euterpes-bars "33.5 74.4 109.99" \euterpes-places "6.11 8.16 11.19 13.87 16.27 19.18 21.75 23.86 26.2 28.25 30.37 32.36 | 34.65 38.3 41.44 44.52 46.8 50.06 53.37 56.39 58.9 60.96 63.3 65.24 67.41 69.52 71.46 73.29 | 75.51 77.74 79.91 82.82 85.22 87.33 89.15 92.01 94.29 96.35 98.23 100.23 102.17 104.22 106.05 107.99"
  \once \override Beam.positions = #'(-6.3 . -4.8) \shape #'((0.0 . -3.7) (-2.1 . -0.8) (-1.7 . 4.3) (0.4 . -3.4)) Slur c16^([ f \set stemRightBeamCount = #1 as \set stemLeftBeamCount = #1 c'^\tweak extra-offset #'(-0 . 5) \tenuto f'^\tweak extra-offset #'(0.7 . 3.8) \tenuto \set stemRightBeamCount = #1 as'^\tweak extra-offset #'(0.1 . 3) \tenuto \set stemLeftBeamCount = #1 c''^\tweak extra-offset #'(0.1 . -0.7) -4^\tweak extra-offset #'(-0 . 2) \tenuto as'^\tweak extra-offset #'(0.1 . -1.6) -3^\tweak extra-offset #'(-0 . 3) \tenuto \set stemRightBeamCount = #1 f'^\tweak extra-offset #'(-0.3 . 4.1) \tenuto \set stemLeftBeamCount = #1 c'^\tweak extra-offset #'(0.1 . 5.4) \tenuto as f)] \bar "" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(-6.4 . -6.0) \shape #'((0.1 . 0.8) (-2.2 . -2.2) (-4.2 . 1.8) (-0.0 . 2.5)) Slur c16^([ dis^\tweak extra-offset #'(-0.1 . -3.4) -4 fis \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a!^\tweak extra-offset #'(0.1 . -3.2) \open \set stemLeftBeamCount = #1 c' dis'^3 fis' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.40 . 0.17) a'! \set stemLeftBeamCount = #1 c''^\tweak extra-offset #'(0.1 . 0.7) -4 a'^\tweak extra-offset #'(0.1 . -0.9) -3 fis' \set stemRightBeamCount = #1 dis'^\tweak extra-offset #'(0.1 . -0.3) -3 \set stemLeftBeamCount = #1 c' a^\tweak extra-offset #'(0.1 . -1.4) \open fis dis^\tweak extra-offset #'(-0.1 . -3.2) -4)] \bar "" |
  \once \override Beam.positions = #'(-6.2 . -5.3) \shape #'((0.1 . 0.5) (-2.0 . -2.3) (-2.6 . 1.9) (0.3 . 0.9)) Slur c16^([ e g \set stemRightBeamCount = #1 bes \set stemLeftBeamCount = #1 c' e'^\tweak extra-offset #'(0.1 . -2.7) \open g' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.11 . 0.28) bes' \set stemLeftBeamCount = #1 c'' bes' g' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -0.2) -4 \set stemLeftBeamCount = #1 c' bes g e)] \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.70))
%}
  \euterpes-bars "24.12 40.84 55.14 69.43 84.5 112.56" \euterpes-places "8.73 11.36 13.24 14.95 17.87 19.58 21.52 23.23 | 25 27.68 29.85 31.56 34.42 36.19 38.13 39.84 | 41.84 43.66 45.49 47.32 48.97 50.8 52.63 54.17 | 56.11 57.93 59.82 61.47 63.13 64.95 66.95 68.49 | 70.38 72.15 75.06 76.71 78.54 80.19 81.73 83.28 | 85.73 88.81 91.49 94.46 96.35 98.97 101.71 103.37 105.25 107.02 108.9 110.5"
  \euterpes-key-at-end "-0.69 0.42" \key f \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-5.0 . -4.1) \shape #'((-0.2 . 0.6) (-0.5 . -1.9) (-1.2 . 0.9) (0.5 . 1.2)) Slur f16^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.06) as c' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 as' f' c' as)] \bar "" |
  \once \override Beam.positions = #'(-5.0 . -4.1) \shape #'((-0.1 . 1.2) (1.0 . 0.2) (0.3 . -0.4) (0.6 . 1.1)) Slur f16^([ a!^\tweak extra-offset #'(0 . -2.2) \open c' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 a'! f' c' a^\tweak extra-offset #'(0 . -1.4) -4)] \bar "" |
  \once \override Beam.positions = #'(-5.0 . -3.9) \shape #'((-0.4 . 1.4) (-0.7 . 0.2) (1.0 . 0.5) (0.3 . 0.9)) Slur f16^([ a^\tweak extra-offset #'(-0.3 . -1.7) \open d' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 a' f' d' a^\tweak extra-offset #'(-0 . -1.4) -4)] \bar "" |
  \once \override Beam.positions = #'(-4.8 . -3.2) \shape #'((0.1 . 1.2) (-0.4 . -1.5) (-1.0 . 1.4) (0.6 . 0.7)) Slur f16^([ bes d' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 bes' f' d' bes)] \bar "" |
  \once \override Beam.positions = #'(-4.9 . -3.2) \shape #'((-0.1 . 1.1) (0.2 . -0.6) (-0.2 . 0.7) (0.5 . 0.6)) Slur f16^([ bes des' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 bes' f' des' bes)] \bar "" |
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-4.7 . -4.2) \shape #'((0.0 . 0.7) (-1.1 . -1.2) (-1.6 . 1.7) (0.2 . 0.9)) Slur f16^([ gis^\tweak extra-offset #'(0.1 . -2.7) -3 b \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.34 . 0.06) d'! \set stemLeftBeamCount = #1 f'^1 gis'^\tweak extra-offset #'(-0.1 . -0.3) -2 \once \override Accidental.extra-offset = #'(-0.17 . 0.29) b' \set stemRightBeamCount = #1 gis' \set stemLeftBeamCount = #1 f' d' b gis)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.53))
%}
  \euterpes-bars "33.28 63.47 88.84 112.38" \euterpes-places "8.62 10.67 12.67 15.58 17.64 19.35 21.4 23.34 25.29 27.4 29.39 31.22 | 39.15 41.95 44.06 46.35 49.14 51.08 53.14 55.02 56.79 58.9 60.73 62.44 | 64.5 67.35 69.29 71.69 74.71 76.71 78.82 80.76 82.42 84.36 85.9 87.78 | 89.9 91.89 93.89 95.83 97.66 99.49 101.31 103.14 104.74 106.91 108.79 110.33"
  \once \override Beam.positions = #'(-4.8 . -3.8) \shape #'((-0.1 . 1.7) (-2.8 . -2.1) (-3.0 . 1.5) (0.2 . 1.8)) Slur f16^([ a^\tweak extra-offset #'(-0 . -1.3) \open c' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 f' a' c'' \set stemRightBeamCount = #1 a' \set stemLeftBeamCount = #1 f' es' c' a^\tweak extra-offset #'(-0.1 . -1.4) -4)] \bar "||" |
  \key bes \major \stemDown \once \override Beam.positions = #'(-6.8 . -5.8) \shape #'((-0.2 . 2.0) (0.3 . -0.6) (-1.4 . 0.9) (-0.0 . 2.0)) Slur bes,16_\tweak extra-offset #'(-0.1 . -2.5) \tenuto^([ des \set stemRightBeamCount = #1 f \set stemLeftBeamCount = #1 bes des' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 bes' f' \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 bes f des)] \bar "" |
  \once \override Beam.positions = #'(-7.0 . -6.1) \shape #'((0.1 . 1.5) (-1.8 . -1.2) (0.6 . 1.5) (0.3 . 0.8)) Slur bes,16^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d!^\tweak extra-offset #'(-0.1 . -3) \open \set stemRightBeamCount = #1 f \set stemLeftBeamCount = #1 bes \once \override Accidental.extra-offset = #'(-0.34 . 0.00) d'! \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 bes' f' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 bes f d^\tweak extra-offset #'(-0.1 . -3.3) -4)] \bar "" |
  \stemNeutral \once \override Beam.positions = #'(-7.0 . -5.7) \shape #'((-0.1 . 2.0) (-1.1 . -0.9) (0.7 . 0.2) (0.1 . 2.4)) Slur bes,16^([ d^\tweak extra-offset #'(0.1 . -3) \open \set stemRightBeamCount = #1 g \set stemLeftBeamCount = #1 bes d' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 bes' g' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 bes g d^\tweak extra-offset #'(0.1 . -3.4) -4)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.50))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.13))
%}
  \euterpes-bars "26.8 47.35 79.59 107.82" \euterpes-places "9.82 11.24 12.73 14.21 15.7 17.12 18.72 20.15 21.52 23.29 24.6 25.86 | 27.74 29.28 31.73 33.39 35.05 37.39 39.15 40.64 42.07 43.78 45.15 46.46 | 48.23 51.26 54.11 56.68 58.39 61.19 63.87 66.44 68.26 69.81 71.23 72.49 74.31 75.74 77.51 78.71 | 80.48 81.85 83.62 86.02 87.73 89.21 90.7 93.26 95.09 96.69 98.12 99.66 101.25 102.8 104.39 105.76"
  \once \override Beam.positions = #'(-6.9 . -5.3) \shape #'((-0.2 . 0.5) (-0.4 . -0.5) (1.0 . 1.2) (0.8 . -0.6)) Slur bes,16^([ es \set stemRightBeamCount = #1 g \set stemLeftBeamCount = #1 bes es' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 bes' g' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 bes g es)] \bar "" |
  \once \override Beam.positions = #'(-6.7 . -5.6) \shape #'((0.2 . 1.0) (0.4 . -1.0) (-1.6 . 1.7) (0.5 . 1.2)) Slur bes,16^([ es \set stemRightBeamCount = #1 ges \set stemLeftBeamCount = #1 bes es' \set stemRightBeamCount = #1 ges' \set stemLeftBeamCount = #1 bes' ges' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 bes ges es)] \bar "" |
  \once \omit Staff.TimeSignature \time 4/4 \stemDown \once \override Beam.positions = #'(-7.1 . -6.4) \shape #'((-0.1 . 1.0) (-3.1 . -3.8) (-2.0 . 3.0) (0.8 . 1.4)) Slur bes,16^([ cis^\tweak extra-offset #'(-0 . -4.3) -3 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) e \set stemRightBeamCount = #1 g! \set stemLeftBeamCount = #1 bes cis'^\tweak extra-offset #'(0.1 . -0.5) -2 e'^\tweak extra-offset #'(0 . -2.3) \open \set stemRightBeamCount = #1 g'! \set stemLeftBeamCount = #1 bes' g' e'^\tweak extra-offset #'(0.2 . -1.5) \open^\tweak extra-offset #'(0.2 . 1.1) \tenuto \set stemRightBeamCount = #1 cis' \set stemLeftBeamCount = #1 bes g e cis)] \bar "" |
  \stemNeutral \once \override Beam.positions = #'(-7.0 . -5.8) \shape #'((0.0 . 1.6) (-1.9 . -2.4) (-1.3 . 1.4) (0.5 . 1.6)) Slur bes,16^([ d^\tweak extra-offset #'(-0.1 . -3.9) \open f \set stemRightBeamCount = #1 as \set stemLeftBeamCount = #1 bes d' f' \set stemRightBeamCount = #1 as' \set stemLeftBeamCount = #1 bes' as' f' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 bes as f d)] \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.61))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.51))
%}
  \euterpes-bars "26.09 42.74 56.89 71.1 86.36 112.42" \euterpes-places "10.61 13.33 15.31 17.19 20.08 21.84 23.54 25.13 | 27.06 30.17 32.1 33.81 36.81 38.51 40.16 41.8 | 43.67 45.38 47.3 48.95 50.71 52.3 54.28 55.98 | 57.8 59.39 61.43 63.19 65.06 66.76 68.63 70.28 | 71.92 73.74 76.57 78.27 80.37 81.85 83.78 85.42 | 87.29 90.35 93.08 95.69 97.61 100.56 102.27 103.97 105.84 107.37 109.19 110.72"
  \euterpes-key-at-end "-0.48 0.57 1.64 2.99" \key es \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-5.5 . -4.7) \shape #'((0.0 . 2.0) (-0.0 . -1.2) (0.1 . 0.4) (0.3 . 2.2)) Slur es16^([ ges bes \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) ges' es' bes ges)] \bar "" |
  \once \override Beam.positions = #'(-5.5 . -4.6) \shape #'((0.1 . 0.9) (-0.9 . -2.3) (-1.2 . 1.0) (0.2 . 1.9)) Slur es16^([ \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g! bes \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! es' bes g)] \bar "" |
  \once \override Beam.positions = #'(-5.5 . -4.4) \shape #'((0.1 . 0.6) (2.7 . 1.0) (2.1 . -1.1) (0.6 . 1.9)) Slur es16^([ g c' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 g' es' c' g)] \bar "" |
  \once \override Beam.positions = #'(-5.5 . -4.1) \shape #'((-0.2 . 1.2) (0.9 . -0.7) (-0.4 . -0.1) (0.3 . 1.6)) Slur es16^([ as c' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 as' es' c' as)] \bar "" |
  \once \override Beam.positions = #'(-5.8 . -4.3) \shape #'((0.0 . 1.5) (-1.3 . -2.7) (-1.6 . 0.9) (0.6 . 1.8)) Slur es16^([ as ces' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 as' es' ces' as)] \bar "" |
  % facsimile only: begin
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-5.6 . -4.9) \shape #'((0.1 . 1.0) (2.0 . 0.3) (2.2 . 0.5) (0.9 . 1.9)) Slur es16^([ fis^\tweak extra-offset #'(-0.1 . -2.3) -2 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a^\tweak extra-offset #'(0 . -2.2) \open \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c'! \set stemLeftBeamCount = #1 es' fis' as' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 es' c' a^\tweak extra-offset #'(0 . -0.7) \open fis)] \bar "" |
  % facsimile only: end
  %{ optimized only:
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-5.6 . -4.9) \shape #'((0.1 . 1.0) (2.0 . 0.3) (2.2 . 0.5) (0.9 . 1.9)) Slur es16^([ fis^\tweak extra-offset #'(-0.1 . -2.3) -2 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a^\tweak extra-offset #'(0 . -2.2) \open \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c'! \set stemLeftBeamCount = #1 es' fis' a'! \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 es' c' a^\tweak extra-offset #'(0 . -0.7) \open fis)] \bar "" |
  %}
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.64))
%}
  \euterpes-bars "33.75 65.51 89.53 112.7" \euterpes-places "10.61 12.48 14.41 17.02 19.06 20.99 22.86 24.73 26.66 28.53 30.35 32.22 | 41.92 44.81 46.57 48.61 51.62 53.26 55.42 57.23 58.99 60.75 62.56 64.49 | 66.53 69.48 71.18 72.89 75.55 77.14 79.24 81.34 83.09 85.08 86.95 88.65 | 90.41 92.11 93.98 96.08 97.9 99.71 101.53 103.63 105.1 106.97 108.9 110.32"
  \once \override Beam.positions = #'(-5.2 . -3.9) \shape #'((0.2 . 1.4) (0.4 . 0.0) (0.7 . 1.0) (0.3 . 1.0)) Slur es16^([ g bes \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 es' g' bes' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 es' des' bes g)] \bar "||" |
  \key as \major \stemDown \once \override Beam.positions = #'(-7.4 . -6.7) \shape #'((0.3 . 2.1) (0.7 . -0.8) (0.8 . 0.6) (0.4 . 1.7)) Slur as,16^([ ces \set stemRightBeamCount = #1 es \set stemLeftBeamCount = #1 as ces' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 as' es' \set stemRightBeamCount = #1 ces' \set stemLeftBeamCount = #1 as es ces)] \bar "" |
  \once \override Beam.positions = #'(-7.3 . -6.6) \shape #'((0.0 . 2.5) (2.0 . 0.7) (2.9 . -1.1) (0.2 . 1.8)) Slur as,16^([ \once \override Accidental.extra-offset = #'(-0.40 . -0.06) c! \set stemRightBeamCount = #1 es \set stemLeftBeamCount = #1 as \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c'! \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 as' es' \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 as es c)] \bar "" |
  \once \override Beam.positions = #'(-7.5 . -6.4) \shape #'((0.1 . 2.0) (0.4 . -1.5) (-0.2 . 1.0) (0.7 . 1.4)) Slur as,16^([ c \set stemRightBeamCount = #1 f \set stemLeftBeamCount = #1 as c' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 as' f' \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 as f c)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.42))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.70))
%}
  \euterpes-bars "29.89 50.59 80.51 106.69" \euterpes-places "11.63 13.33 15.03 16.68 18.32 20.02 21.89 23.37 24.73 26.2 27.57 29.04 | 30.74 32.27 35 36.81 38.46 40.9 42.65 44.07 45.32 46.68 48.21 49.74 | 51.44 53.94 56.61 59.05 60.52 62.9 65.57 68.18 69.77 71.07 72.66 74.02 75.78 77.03 78.61 79.75 | 81.28 82.81 84.4 86.72 88.43 89.96 91.72 94.1 95.63 97.1 98.58 99.94 101.36 102.83 104.19 105.33"
  \once \override Beam.positions = #'(-7.4 . -5.9) \shape #'((0.1 . 1.0) (1.4 . 0.9) (2.0 . -0.2) (0.2 . -0.1)) Slur as,16^([ des \set stemRightBeamCount = #1 f \set stemLeftBeamCount = #1 as des' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 as' f' \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 as f des)] \bar "" |
  \once \override Beam.positions = #'(-7.3 . -6.2) \shape #'((0.5 . 3.0) (-0.1 . -1.1) (0.3 . 1.8) (0.5 . 0.3)) Slur as,16^([ des \set stemRightBeamCount = #1 fes \set stemLeftBeamCount = #1 as des' \set stemRightBeamCount = #1 fes'^\tweak extra-offset #'(0.1 . -1.1) \open \set stemLeftBeamCount = #1 as' fes' \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 as fes des)] \bar "" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(-7.8 . -6.8) \shape #'((0.3 . 1.9) (1.0 . -0.6) (0.1 . -0.1) (0.5 . 2.2)) Slur as,16^([ b,^\tweak extra-offset #'(-0 . -4.3) -2 \once \override Accidental.extra-offset = #'(-0.28 . 0.06) d^\tweak extra-offset #'(0.1 . -3.2) \open \set stemRightBeamCount = #1 f! \set stemLeftBeamCount = #1 as b \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d' \set stemRightBeamCount = #1 f'! \set stemLeftBeamCount = #1 as' f' d' \set stemRightBeamCount = #1 b \set stemLeftBeamCount = #1 as f d^\tweak extra-offset #'(0.1 . -3.1) \open b,)] \bar "" |
  \once \override Beam.positions = #'(-7.5 . -6.4) \shape #'((0.3 . 1.9) (-2.3 . -4.6) (-3.1 . 3.1) (0.2 . 0.9)) Slur as,16^([ c es \set stemRightBeamCount = #1 ges \set stemLeftBeamCount = #1 as c' es' \set stemRightBeamCount = #1 ges' \set stemLeftBeamCount = #1 as' ges' es' \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 as ges es c)] \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.69))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.39))
%}
  \euterpes-bars "28.3 44.21 57.85 71.27 85.93 112.25" \euterpes-places "13.1 15.94 17.81 19.51 22.63 24.05 25.52 27.4 | 29.21 32.05 33.63 35.34 38.4 40.1 41.75 43.28 | 45.15 46.79 48.33 50.25 52.07 53.66 55.3 57 | 58.71 60.41 62.22 63.87 65.51 67.16 68.86 70.5 | 72.03 73.57 77.31 78.73 80.49 81.79 83.49 85.02 | 86.84 89.5 92 94.95 97.16 99.88 102.83 104.25 106.18 107.77 109.19 110.66"
  \euterpes-key-at-end "-0.66 0.06 1.03 1.94 2.97 4.01" \key des \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-5.8 . -5.0) \shape #'((0.0 . 2.0) (-0.7 . -1.2) (-0.5 . 2.1) (0.7 . 1.0)) Slur des16^([ fes as \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) fes'^\tweak extra-offset #'(0.1 . -0.9) \open des' as fes)] \bar "" |
  \once \override Beam.positions = #'(-6.1 . -5.1) \shape #'((0.4 . 1.5) (-1.1 . -2.5) (-0.8 . 1.1) (0.3 . 1.5)) Slur des16^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.11) f! as \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 f'! des' as f)] \bar "" |
  \once \override Beam.positions = #'(-6.0 . -4.8) \shape #'((0.1 . 0.6) (-1.2 . -1.5) (-0.8 . 1.6) (0.4 . 1.5)) Slur des16^([ f bes \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 f' des' bes f)] \bar "" |
  \stemNeutral \once \override Beam.positions = #'(-5.9 . -4.6) \shape #'((0.1 . 1.7) (2.3 . 0.6) (0.2 . -0.2) (0.5 . 1.0)) Slur des16^([ ges bes \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 ges' des' bes ges)] \bar "" |
  \once \override Beam.positions = #'(-6.1 . -4.8) \shape #'((-0.1 . 1.8) (2.3 . 2.1) (2.8 . -1.6) (0.7 . 0.8)) Slur des16^([ ges beses^\tweak extra-offset #'(0 . -2.1) \open \set stemRightBeamCount = #1 des' \set stemLeftBeamCount = #1 ges' des' beses^\tweak extra-offset #'(0.1 . -1.4) \open ges)] \bar "" |
  \once \omit Staff.TimeSignature \time 3/4 \stemDown \once \override Beam.positions = #'(-6.0 . -5.8) \shape #'((0.3 . 0.4) (-1.8 . -2.8) (-1.1 . 2.0) (0.5 . 1.2)) Slur des16^([ e g \set stemRightBeamCount = #1 bes! \set stemLeftBeamCount = #1 des' e'^\tweak extra-offset #'(0 . -1.9) \open \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.3) \open \set stemLeftBeamCount = #1 des' bes g e)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.00))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.13))
%}
  \euterpes-bars "31.71 62.99 76.69 87.8 99.17 112.42" \euterpes-places "13.05 14.52 16.11 18.43 19.97 21.27 22.57 23.94 25.58 27 28.7 30.29 | 49.86 52.41 53.88 55.42 58.08 59.44 60.97 62.28 | 63.7 66.31 67.78 69.08 72.03 73.23 74.76 75.89 | 77.48 78.78 80.26 81.68 82.92 84.29 85.82 87.01 | 88.6 89.84 91.38 92.85 94.27 95.63 97.05 98.47 | 99.88 101.36 103.85 105.22 106.8 108.16 109.58 110.94"
  \stemNeutral \once \override Beam.positions = #'(-5.8 . -4.7) \shape #'((-0.0 . 1.6) (-2.3 . -2.3) (-1.6 . 2.8) (0.4 . 0.5)) Slur des16^([ f as \set stemRightBeamCount = #1 ces' \set stemLeftBeamCount = #1 des' f' as' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 des' ces' as f)] \bar "||" |
  \once \override Staff.KeySignature.extra-offset = #'(1.65 . 0) \key fis \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-4.8 . -4.2) \shape #'((0.1 . 1.4) (-1.4 . -1.1) (-0.4 . 1.2) (0.1 . 1.3)) Slur fis16^([ a^\tweak extra-offset #'(-0 . -2.3) \open cis' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.17) a' fis' cis' a^\tweak extra-offset #'(0 . -1.3) -4)] \bar "" |
  \once \override Beam.positions = #'(-4.9 . -4.1) \shape #'((0.3 . 1.0) (-1.0 . -1.8) (-0.4 . 1.6) (0.2 . 1.1)) Slur fis16^([ ais!^\tweak extra-offset #'(-0 . -2.5) -4 cis' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 ais'! fis' cis' ais^\tweak extra-offset #'(0.1 . -1.4) -4)] \bar "" |
  \once \override Beam.positions = #'(-5.0 . -4.0) \shape #'((-0.1 . 0.3) (-1.1 . -0.4) (-0.3 . 1.0) (0.4 . 1.0)) Slur fis16^([ ais^\tweak extra-offset #'(-0.1 . -1.9) -4 dis' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 ais' fis' dis' ais^\tweak extra-offset #'(0.3 . -1.3) -4)] \bar "" |
  \once \override Beam.positions = #'(-5.0 . -3.5) \shape #'((-0.2 . -1.9) (-1.2 . -0.9) (-0.4 . 1.7) (0.5 . -1.1)) Slur fis16^([ b dis' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 b' fis' dis' b)] \bar "" |
  \once \override Beam.positions = #'(-4.8 . -3.6) \shape #'((0.2 . 1.0) (-0.2 . -1.0) (0.3 . 1.1) (0.7 . 0.5)) Slur fis16^([ b d' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 b' fis' d' b)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.31))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "38.31 61.65 91.12 112.14" \euterpes-places "14.41 17.02 19.8 22.18 23.94 26.6 29.55 31.14 32.78 34.32 35.96 37.55 | 39.31 42.09 43.79 46.17 47.87 50.31 52.01 53.71 55.53 57.12 58.82 60.24 | 71.75 74.08 75.66 77.14 79.86 81.51 82.92 84.46 86.04 87.69 89.05 90.41 | 91.83 94.27 95.97 97.33 100 101.76 103.51 104.88 106.24 107.82 109.19 110.6"
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-5.1 . -4.1) \shape #'((0.1 . 0.4) (-2.6 . -0.2) (0.3 . 0.7) (0.0 . 1.9)) Slur fis16^([ a^\tweak extra-offset #'(-0 . -1.7) -4 bis^\tweak extra-offset #'(-0.2 . -1.2) -1 \set stemRightBeamCount = #1 dis'! \set stemLeftBeamCount = #1 fis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a' bis' \set stemRightBeamCount = #1 a' \set stemLeftBeamCount = #1 fis' dis' bis a^\tweak extra-offset #'(-0 . -1.3) -4)] \bar "" |
  \once \override Beam.positions = #'(-5.0 . -4.1) \shape #'((-0.4 . 0.6) (-0.1 . 0.9) (-0.8 . 2.5) (0.3 . 2.5)) Slur fis16^([ ais!^\tweak extra-offset #'(-0.1 . -1.9) -4 cis' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0 . -2.3) \open \set stemLeftBeamCount = #1 fis' ais'! cis''^4 \set stemRightBeamCount = #1 ais'^\tweak extra-offset #'(0.1 . -0.8) -3 \set stemLeftBeamCount = #1 fis' e'^\tweak extra-offset #'(0.1 . -1.5) -4 cis' ais^\tweak extra-offset #'(0.1 . -1.5) -4)] \bar "||" |
  \once \override Staff.KeySignature.extra-offset = #'(-0.35 . 0) \key b \major \stemDown \once \override Beam.positions = #'(-7.1 . -6.1) \shape #'((-0.1 . 1.8) (0.6 . 0.7) (1.5 . -0.7) (0.4 . 1.5)) Slur b,16^([ d^\tweak extra-offset #'(0.1 . -2.8) \open \set stemRightBeamCount = #1 fis \set stemLeftBeamCount = #1 b \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 b' fis' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 b fis d^\tweak extra-offset #'(0.2 . -3.3) -4)] \bar "" |
  \once \override Beam.positions = #'(-7.1 . -6.0) \shape #'((0.3 . 2.8) (2.2 . 1.1) (1.8 . -0.9) (0.7 . 0.5)) Slur b,16^([ dis!^\tweak extra-offset #'(0.1 . -3.3) -4 \set stemRightBeamCount = #1 fis \set stemLeftBeamCount = #1 b dis'! \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 b' fis' \set stemRightBeamCount = #1 dis' \set stemLeftBeamCount = #1 b fis dis)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.47))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.16))
%}
  \euterpes-bars "33.24 53.77 76.52 112.82" \euterpes-places "13.67 15.43 16.9 18.55 20.36 22.01 23.65 25.58 27.34 29.1 30.74 32.33 | 34.15 35.68 37.44 39.31 41.01 42.54 44.3 46.11 47.87 49.52 51.22 52.86 | 54.68 56.44 59.22 60.97 62.79 65.51 67.33 68.91 70.33 72.37 73.91 75.61 | 77.42 80.15 83.15 86.04 88.03 90.7 93.59 96.42 98.3 100 101.87 103.8 105.61 107.31 109.07 110.83"
  \once \override Staff.KeySignature.extra-offset = #'(0.44 . 0) \stemNeutral \once \override Beam.positions = #'(-7.0 . -5.9) \shape #'((-0.0 . 0.3) (-1.4 . -1.9) (-2.2 . 1.5) (0.4 . 2.2)) Slur b,16^([ dis^\tweak extra-offset #'(-0 . -3.4) -4 \set stemRightBeamCount = #1 gis \set stemLeftBeamCount = #1 b dis' \set stemRightBeamCount = #1 gis' \set stemLeftBeamCount = #1 b' gis' \set stemRightBeamCount = #1 dis' \set stemLeftBeamCount = #1 b gis dis^\tweak extra-offset #'(0.2 . -3.4) -4)] \bar "" |
  \once \override Beam.positions = #'(-7.0 . -5.6) \shape #'((0.1 . 0.6) (1.7 . 1.5) (2.5 . 0.4) (0.7 . 0.8)) Slur b,16^([ e \set stemRightBeamCount = #1 gis \set stemLeftBeamCount = #1 b e'^\tweak extra-offset #'(0 . -2) \open \set stemRightBeamCount = #1 gis' \set stemLeftBeamCount = #1 b' gis' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(-0 . -1.5) -4 \set stemLeftBeamCount = #1 b gis e)] \bar "" |
  \once \override Beam.positions = #'(-7.3 . -5.6) \shape #'((0.0 . 1.1) (0.6 . -0.0) (1.2 . 0.8) (0.6 . 0.1)) Slur b,16^([ e \set stemRightBeamCount = #1 g \set stemLeftBeamCount = #1 b e'^\tweak extra-offset #'(0.1 . -1.9) \open \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 b' g' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.2 . 0) -4 \set stemLeftBeamCount = #1 b g e)] \bar "" |
  \once \omit Staff.TimeSignature \time 4/4 \stemDown \once \override Beam.positions = #'(-7.3 . -6.1) \shape #'((0.0 . 1.2) (-0.7 . -0.4) (-3.0 . 1.1) (0.0 . 2.3)) Slur b,16^([ d^\tweak extra-offset #'(0.1 . -3.4) -4 eis^\tweak extra-offset #'(-0.1 . -3.4) -1 \set stemRightBeamCount = #1 gis! \set stemLeftBeamCount = #1 b \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d' eis'^4 \set stemRightBeamCount = #1 gis'! \set stemLeftBeamCount = #1 b' gis' eis'^4 \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 b gis eis d^\tweak extra-offset #'(-0 . -3.4) -4)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.91))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.60))
%}
  \euterpes-bars "47.08 70.45 85.51 98.3 112.42" \euterpes-places "13.33 16.22 18.04 20.87 22.91 25.75 27.85 30.63 32.61 34.66 36.47 38.34 39.99 41.8 43.45 45.21 | 55.87 58.59 60.29 61.94 64.77 66.36 68.01 69.48 | 71.41 74.08 75.72 77.31 79.98 81.56 83.21 84.57 | 86.44 87.97 89.56 91.15 92.91 94.44 96.14 97.5 | 99.09 100.62 102.49 103.97 105.61 107.14 109.02 110.6"
  \stemNeutral \once \override Beam.positions = #'(-7.0 . -6.0) \shape #'((-0.2 . 1.0) (-1.0 . -0.8) (-3.1 . 2.1) (-0.4 . 2.1)) Slur b,16^([ dis!^\tweak extra-offset #'(-0 . -3.4) -4 fis \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a^\tweak extra-offset #'(0 . -2.1) \open \set stemLeftBeamCount = #1 b dis'! fis' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a' \set stemLeftBeamCount = #1 b' a' fis' \set stemRightBeamCount = #1 dis' \set stemLeftBeamCount = #1 b a^\tweak extra-offset #'(-0.1 . -1.6) -4 fis dis^\tweak extra-offset #'(0 . -3.2) -4)] \bar "||" |
  \once \override Staff.KeySignature.extra-offset = #'(-0.5 . 0) \key e \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-5.5 . -4.4) \shape #'((-0.0 . 0.5) (-1.5 . -1.4) (0.3 . 2.3) (0.4 . 0.5)) Slur e16^([ \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g b \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.6) \open \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g' e'^\tweak extra-offset #'(-0 . -1) -4 b g)] \bar "" |
  \once \override Beam.positions = #'(-5.4 . -4.5) \shape #'((0.2 . 0.8) (-1.1 . -0.8) (0.7 . 1.7) (0.5 . 0.3)) Slur e16^([ gis! b \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.5) \open \set stemLeftBeamCount = #1 gis'! e'^\tweak extra-offset #'(-0 . -1.2) -4 b gis)] \bar "" |
  \once \override Beam.positions = #'(-5.7 . -4.3) \shape #'((0.2 . 0.3) (0.0 . 1.4) (0.9 . 1.4) (0.8 . 0.8)) Slur e16^([ gis cis' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1) \open \set stemLeftBeamCount = #1 gis' e'^\tweak extra-offset #'(0 . -0.9) -4 cis' gis)] \bar "" |
  \once \override Beam.positions = #'(-5.6 . -3.9) \shape #'((-0.2 . 2.2) (-0.6 . 0.8) (0.7 . 0.5) (0.0 . 0.9)) Slur e16^([ a^\tweak extra-offset #'(0 . -1.2) \open cis' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(-0.1 . -1.7) \open \set stemLeftBeamCount = #1 a' e'^\tweak extra-offset #'(0.1 . -1.3) -4 cis' a^\tweak extra-offset #'(0.2 . 1) \tenuto)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.02))
%}
  \euterpes-bars "26.54 54.25 79.98 112.53" \euterpes-places "12.19 13.78 16.56 18.32 20.31 22.06 23.94 25.64 | 27.45 30.12 33.01 36.07 38.17 41.01 44.24 46 47.7 49.35 51.33 53.37 | 55.3 58.02 60.01 62.73 64.43 67.33 68.86 70.5 72.32 74.3 76.17 77.93 | 88.65 91.38 93.3 95.46 98.24 99.88 101.93 103.74 105.33 107.31 109.07 110.6"
  \once \override Beam.positions = #'(-5.3 . -4.2) \shape #'((-0.4 . 2.4) (-1.2 . -0.1) (0.2 . 0.3) (0.2 . 2.2)) Slur e16^([ a^\tweak extra-offset #'(-0 . -0.9) \open \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(-0.1 . -1.7) \open \set stemLeftBeamCount = #1 a' e'^\tweak extra-offset #'(0.1 . -1.3) -4 c' a^\tweak extra-offset #'(-0.1 . -1.4) -4)] \bar "" |
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-5.7 . -4.4) \shape #'((0.3 . 1.0) (-0.8 . -0.5) (0.3 . 2.5) (0.4 . 0.8)) Slur e16^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g ais^\tweak extra-offset #'(0 . -2.2) -4 \set stemRightBeamCount = #1 cis'! \set stemLeftBeamCount = #1 e'^4 g' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) ais'^\tweak extra-offset #'(0 . -0.7) -3 \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.6) -4 cis' ais^\tweak extra-offset #'(-0 . -1.4) -4 g)] \bar "" |
  \once \override Beam.positions = #'(-5.5 . -4.3) \shape #'((0.0 . 0.4) (-1.0 . -0.8) (-1.0 . 2.1) (0.3 . 0.4)) Slur e16^([ gis! b \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.8) \open gis'! b' \set stemRightBeamCount = #1 gis' \set stemLeftBeamCount = #1 e'^4 d' b gis)] \bar "||" |
  \key a \major \stemDown \once \override Beam.positions = #'(-7.5 . -6.3) \shape #'((0.4 . 2.0) (2.3 . 1.2) (2.5 . 0.1) (0.7 . 0.3)) Slur a,16^([ c \set stemRightBeamCount = #1 e \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0.2 . -2.4) \open \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(-0.1 . -1.7) \open \set stemLeftBeamCount = #1 a' e'^\tweak extra-offset #'(0.2 . -1.4) -4 \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0 . -1.3) -4 e c)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.00))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.69))
%}
  \euterpes-bars "36.75 61.97 86.04 112.82" \euterpes-places "11.12 14.12 16.34 18.6 21.67 23.54 25.75 27.68 29.83 31.99 33.81 35.62 | 37.89 40.16 42.14 44.75 46.91 48.55 50.65 52.81 54.73 57.06 58.99 60.86 | 63.07 65.17 67.21 69.25 71.18 73.06 74.98 77.2 78.9 81.17 83.15 84.97 | 87.12 88.94 92 94.21 96.2 98.98 100.96 102.95 104.7 106.86 108.96 110.72"
  \once \override Beam.positions = #'(-6.95 . -5.95) \shape #'((0.3 . 1.1) (-1.6 . -1.3) (0.7 . 1.7) (0.5 . 1.3)) Slur a,16^([ \once \override Accidental.extra-offset = #'(-0.23 . -0.12) cis! \set stemRightBeamCount = #1 e \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0 . -2.3) \open cis'! \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1.7) \open \set stemLeftBeamCount = #1 a' e'^\tweak extra-offset #'(0.2 . -1.3) -4 \set stemRightBeamCount = #1 cis' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0.2 . 1) \tenuto e cis)] \bar "" |
  \once \override Beam.positions = #'(-7.05 . -5.95) \shape #'((0.3 . 1.1) (0.7 . 1.2) (0.6 . 0.0) (0.2 . 1.3)) Slur a,16^([ cis \set stemRightBeamCount = #1 fis \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0 . -2.1) \open cis' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 a' fis' \set stemRightBeamCount = #1 cis' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0 . -1.4) -4 fis cis)] \bar "" |
  \once \override Beam.positions = #'(-7.25 . -5.35) \shape #'((0.1 . 2.0) (0.6 . 0.8) (0.6 . -0.9) (-0.0 . 2.4)) Slur a,16^([ d^\tweak extra-offset #'(0.1 . -3.9) \open \set stemRightBeamCount = #1 fis \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0 . -2) \open d' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 a' fis' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0 . -1.6) -4 fis d^\tweak extra-offset #'(0 . -3.4) -4)] \bar "" |
  \once \override Beam.positions = #'(-7.15 . -5.75) \shape #'((-0.0 . 2.6) (4.3 . 2.0) (2.4 . -2.2) (0.4 . 1.0)) Slur a,16^([ d^\tweak extra-offset #'(0.1 . -3) \open \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0 . -2.1) \open d' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f' \set stemLeftBeamCount = #1 a' f' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0.1 . -1.7) -4 f d^\tweak extra-offset #'(0.1 . 0.9) \tenuto)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.53))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.22))
%}
  \euterpes-bars "58.88 107.2" \euterpes-places "11.4 15.03 19.11 22.74 26.15 29.72 33.52 36.02 38.51 41.18 44.01 46.79 49.57 52.18 54.96 57.51 | 60.24 63.87 66.93 70.39 73.28 76.86 79.75 83.15 85.93 88.31 91.21 93.64 96.54 99.15 101.76 104.31"
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(-7.5 . -6.3) \shape #'((0.4 . 1.3) (3.1 . 0.3) (-1.8 . 0.8) (0.4 . 0.6)) Slur a,16^([ \once \override Accidental.extra-offset = #'(-0.40 . -0.12) c \once \override Accidental.extra-offset = #'(-0.28 . -0.12) dis^\tweak extra-offset #'(-0 . -3.4) -4 \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) fis! \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(-0 . -2.3) -4 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c' dis'^\tweak extra-offset #'(-0.4 . -0.4) -3 \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 a' fis' dis'^\tweak extra-offset #'(-0 . -1.4) -3 \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0 . -1.6) -4 fis dis^\tweak extra-offset #'(-0 . -3.4) -4 c)] \bar "" |
  \once \override Beam.positions = #'(-7.4 . -6.3) \shape #'((0.2 . 0.6) (0.0 . -0.2) (-1.3 . 1.6) (0.8 . 1.2)) Slur a,16^([ \once \override Accidental.extra-offset = #'(-0.34 . -0.17) cis! e \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0.1 . -2) \open cis'! e'^\tweak extra-offset #'(0.1 . -1.7) \open \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g' \set stemLeftBeamCount = #1 a' g' e'^\tweak extra-offset #'(0 . -1.3) -4 \set stemRightBeamCount = #1 cis' \set stemLeftBeamCount = #1 a^\tweak extra-offset #'(0 . -1.6) -4 g e cis)] \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.67))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.43))
%}
  \euterpes-bars "29.9 51.83 71.49 91.18 112.86" \euterpes-places "9.31 12.9 15.2 17.73 21.37 23.84 26.03 28.61 | 31.19 34.67 37.19 39.71 43.42 45.83 48.13 50.48 | 53.18 55.59 58 60.47 63.1 65.52 68.1 70.17 | 72.81 75.22 77.8 80.04 82.68 85.04 87.34 89.97 | 92.39 94.85 98.16 100.69 103.27 105.85 108.15 110.56"
  \once \override Staff.KeySignature.extra-offset = #'(-0.27 . 0) \key d \major \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(-5.8 . -4.9) \shape #'((-0.7 . 1.2) (-1.7 . -0.5) (0.5 . 0.4) (0.1 . 1.6)) Slur d16^\tweak extra-offset #'(-0.1 . -2.9) \open^([ f a \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.39 . -0.11) f' d' a^\tweak extra-offset #'(-0 . -1.4) -4 f)] \bar "" |
  \once \override Beam.positions = #'(-5.7 . -5.0) \shape #'((0.3 . 1.9) (-0.8 . -1.4) (-0.5 . 0.6) (0.3 . 1.3)) Slur d16^([ fis! a^\tweak extra-offset #'(-0 . -2) \open \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.22 . -0.16) fis'! d' a^\tweak extra-offset #'(0.1 . -1.6) -4 fis)] \bar "" |
  \once \override Beam.positions = #'(-5.9 . -5.4) \shape #'((-0.4 . 1.5) (-2.2 . -0.4) (-0.3 . 0.8) (0.4 . 1.6)) Slur d16^\tweak extra-offset #'(0 . -2.9) \open^([ fis b \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 fis' d' b fis)] \bar "" |
  \stemNeutral \once \override Beam.positions = #'(-5.7 . -4.7) \shape #'((0.1 . 2.0) (0.2 . -0.0) (-0.0 . -0.1) (0.3 . 1.2)) Slur d16^([ g b \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 g' d' b g)] \bar "" |
  \once \override Beam.positions = #'(-5.8 . -4.6) \shape #'((0.5 . 1.5) (-0.4 . -1.3) (-1.5 . 1.0) (0.4 . 0.9)) Slur d16^([ g bes \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 g' d' bes g)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.68))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.44))
%}
  \euterpes-bars "43.78 76.74 112.69" \euterpes-places "9.2 12.68 16.21 19.91 22.55 26.03 29.9 32.48 35.11 37.58 40.22 42.52 | 45.04 48.58 51.16 54.69 57.22 60.64 62.82 65.35 67.87 70.17 72.47 74.72 | 82.51 85.77 88.12 90.42 93.84 96.2 98.61 100.86 103.27 105.79 108.09 110.34"
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(-6.1 . -5.3) \shape #'((0.2 . 0.6) (-1.9 . -0.1) (-0.4 . 2.9) (0.5 . 1.0)) Slur d16^([ f \once \override Accidental.extra-offset = #'(-0.34 . 0.00) gis^\tweak extra-offset #'(-0 . -2.6) -3 \set stemRightBeamCount = #1 b! \set stemLeftBeamCount = #1 d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) f' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gis'^\tweak extra-offset #'(-0.1 . -0.7) -2 \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 d' b gis^\tweak extra-offset #'(-0.1 . -2.3) -3 f)] \bar "" |
  \once \override Beam.positions = #'(-6.1 . -5.2) \shape #'((0.2 . 1.6) (1.1 . 1.0) (1.8 . 0.6) (0.5 . 1.2)) Slur d16^([ fis! a^\tweak extra-offset #'(0 . -1.6) \open \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fis'! a' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 d' c' a^\tweak extra-offset #'(-0 . -1.3) -4 fis)] \bar "||" |
  \key g \major \stemDown \once \override Beam.positions = #'(-7.7 . -6.9) \shape #'((0.8 . 3.1) (-0.1 . -1.3) (0.5 . 1.0) (0.6 . 2.0)) Slur g,16^([ bes, \set stemRightBeamCount = #1 d^\tweak extra-offset #'(0.1 . -3) \open \set stemLeftBeamCount = #1 g \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 g' d' \set stemRightBeamCount = #1 bes \set stemLeftBeamCount = #1 g d^\tweak extra-offset #'(0 . -3.4) -4 bes,)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.42))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.18))
%}
  \euterpes-bars "43 76.82 112.52" \euterpes-places "8.64 12.4 15.03 17.95 21.88 24.57 27.6 30.12 32.87 35.84 38.65 41.45 | 44.54 47.12 49.7 53.06 56.09 58.73 61.25 64.17 66.92 70 73.03 75.45 | 78.19 81.22 84.03 86.83 89.19 91.6 94.57 97.77 100.86 104 107.03 109.61"
  \once \override Beam.positions = #'(-8.2 . -7.1) \shape #'((0.4 . 1.5) (1.6 . 2.1) (2.9 . -0.3) (0.3 . 0.9)) Slur g,16^([ \once \override Accidental.extra-offset = #'(-0.34 . -0.17) b,! \set stemRightBeamCount = #1 d^\tweak extra-offset #'(-0.1 . -2.9) \open \set stemLeftBeamCount = #1 g b! \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 g' d' \set stemRightBeamCount = #1 b \set stemLeftBeamCount = #1 g d^\tweak extra-offset #'(-0.1 . -3.5) -4 b,)] \bar "" |
  \once \override Beam.positions = #'(-8.3 . -7.1) \shape #'((-0.6 . 0.3) (-1.4 . 1.6) (1.3 . 1.1) (-0.0 . 0.7)) Slur g,16^([ b, \set stemRightBeamCount = #1 e \set stemLeftBeamCount = #1 g b \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(-0.1 . -1) \open \set stemLeftBeamCount = #1 g' e'^\tweak extra-offset #'(-0 . -1) -4 \set stemRightBeamCount = #1 b \set stemLeftBeamCount = #1 g e b,)] \bar "" |
  \once \override Beam.positions = #'(-8.0 . -6.6) \shape #'((0.2 . 2.1) (-1.7 . -0.7) (-2.3 . 2.9) (0.3 . 0.3)) Slur g,16^([ c \set stemRightBeamCount = #1 e \set stemLeftBeamCount = #1 g c' \set stemRightBeamCount = #1 e'^\tweak extra-offset #'(0.1 . -1) \open \set stemLeftBeamCount = #1 g' e'^\tweak extra-offset #'(0 . -1) -4 \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 g e c)] \bar "" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.23))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.99))
%}
  \euterpes-bars "31.41 69.39 104.45 111.51" \euterpes-places "8.58 10.43 13.13 14.81 16.66 19.3 21.15 23 24.85 27.04 28.89 30.57 | 32.25 35.39 38.59 41.4 43.64 46.61 49.7 52.62 54.75 56.71 58.79 60.86 62.82 64.62 66.64 68.43 | 70.34 73.26 74.94 77.46 79.6 82.57 84.36 87.28 89.3 91.26 93.17 95.02 96.82 98.72 100.58 102.2 | 107.76"
  \once \override Beam.positions = #'(-7.8 . -6.3) \shape #'((-0.0 . 2.0) (-0.7 . -0.5) (-0.5 . 1.8) (0.5 . 0.7)) Slur g,16^([ c \set stemRightBeamCount = #1 es \set stemLeftBeamCount = #1 g c' \set stemRightBeamCount = #1 es' \set stemLeftBeamCount = #1 g' es' \set stemRightBeamCount = #1 c' \set stemLeftBeamCount = #1 g es c)] \bar "" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(-8.0 . -7.1) \shape #'((0.3 . 1.5) (-1.2 . -1.1) (1.0 . 2.6) (4.5 . 0.3)) Slur g,16^([ \once \override Accidental.extra-offset = #'(-0.22 . -0.22) bes, cis^\tweak extra-offset #'(-0.1 . -4.2) -3 \set stemRightBeamCount = #1 e! \set stemLeftBeamCount = #1 g bes \once \override Accidental.extra-offset = #'(-0.22 . -0.06) cis' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) e'!^\tweak extra-offset #'(0.1 . -1.1) \open \set stemLeftBeamCount = #1 g' e'^\tweak extra-offset #'(0 . -0.7) \open cis' \set stemRightBeamCount = #1 bes \set stemLeftBeamCount = #1 g e) cis^\tweak extra-offset #'(-0 . -4.2) -3 bes,] \bar "" |
  \once \override Beam.positions = #'(-8.2 . -7.3) \shape #'((0.4 . 2.5) (0.2 . 1.6) (1.3 . 1.2) (3.7 . -0.7)) Slur g,16^([ \once \override Accidental.extra-offset = #'(-0.28 . -0.22) b,! d^\tweak extra-offset #'(0.1 . -2.9) \open \set stemRightBeamCount = #1 f \set stemLeftBeamCount = #1 g b! d' \set stemRightBeamCount = #1 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) f' \set stemLeftBeamCount = #1 g' f' d' \set stemRightBeamCount = #1 b \set stemLeftBeamCount = #1 g f) d^\tweak extra-offset #'(-0.1 . -3.5) -4 b,] |
  \stemNeutral c1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
