\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 21 of this edition (Jul. Heinr. Zimmermann, 1898), pages 14 to 15 of the scan.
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
  right-margin = 10.10\mm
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
  \translate #'(43.79 . -83.14) \fontsize #3.29 \concat { \bold "Des-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(43.79 . -10.48) \fontsize #3.29 \concat { \bold "Des-dur." }
%}
% facsimile only: begin
  \translate #'(59.92 . -83.14) \fontsize #0.84 \concat { \bold "(Re" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.92 . -10.48) \fontsize #0.84 \concat { \bold "(Re" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.85)
  \override Staff.KeySignature.padding = #-0.09
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.22))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.56))
%}
  \euterpes-bars "119.89" \euterpes-places "13.4 19.14 24.82 30.16 35.5 40.32 45.72 51.4 56.68 61.96 67.47 72.41 77.81 83.54 88.77 93.88 99.5 104.84 110.18 115.63"
  \clef treble \key des \major \once \omit Staff.TimeSignature \time 20/1 des1^\tweak extra-offset #'(-11.87 . 0.47) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . -0.23) \espressivo^\tweak extra-offset #'(0.11 . -0.23) \fermata f1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.14 . -0.06) \espressivo^\tweak extra-offset #'(-0.17 . -0.23) \fermata as1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 0.91) \espressivo^\tweak extra-offset #'(-0.11 . -0.17) \fermata des'1_\tweak extra-offset #'(-0.18 . 0.30) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.11) \fermata f'1^\tweak extra-offset #'(-0.23 . 0.00) \fermata as'1^\tweak extra-offset #'(0.17 . -0.14) \fermata des''1^\tweak extra-offset #'(0.17 . -0.06) \fermata f''1^\tweak extra-offset #'(-0.23 . -0.09) \fermata as''1^\tweak extra-offset #'(-0.06 . -0.17) \fermata ges''1^\tweak extra-offset #'(-0.23 . -0.20) \fermata es''1^\tweak extra-offset #'(-0.23 . -0.03) \fermata c''1^\tweak extra-offset #'(0.17 . -0.17) \fermata as'1^\tweak extra-offset #'(0.23 . -0.14) \fermata ges'1^\tweak extra-offset #'(-0.23 . 0.03) \fermata es'1^\tweak extra-offset #'(-0.11 . -0.06) \fermata c'1^\tweak extra-offset #'(0.06 . -0.28) \fermata as1^\tweak extra-offset #'(-0.11 . -0.34) \fermata ges1^\tweak extra-offset #'(-0.23 . -0.23) \fermata es1^\tweak extra-offset #'(-0.28 . -0.34) \fermata des1^\tweak extra-offset #'(-0.40 . -0.23) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.51))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.85))
%}
  \euterpes-bars "48.1 85.3 120.97" \euterpes-places "15.16 18.17 20.62 22.55 24.48 26.64 28.91 30.84 33.05 35.04 37.03 39.36 41.4 43.56 45.66 | 49.98 53.04 55.26 57.47 59.92 62.3 64.52 66.85 69.06 71.33 73.6 75.76 77.86 80.53 82.69 | 87.35 90.53 92.57 94.84 97 99.27 101.38 103.53 106.15 108.25 110.41 112.56 114.89 116.77 118.81"
  \once \override Staff.KeySignature.extra-offset = #'(0.34 . 0) \once \override Staff.TimeSignature.extra-offset = #'(1.2 . 0) \time 4/4 \once \override Beam.positions = #'(0.9 . 2.0) des8^\tweak extra-offset #'(-13.77 . 0.30) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.3 . 0.1) (-0.8 . -0.2) (3.6 . 1.0) (0.3 . 0.3)) Slur es16_( f \once \override Beam.positions = #'(2.3 . 3.6) ges as bes c' \stemUp \once \override Beam.positions = #'(3.8 . 2.7) des' c' bes as \stemNeutral \once \override Beam.positions = #'(2.1 . 0.9) ges f es des |
  es8) \shape #'((-0.2 . 0.1) (-2.6 . -0.0) (-3.9 . 1.1) (-0.5 . -0.6)) Slur f16^( ges \once \override Beam.positions = #'(-3.6 . -2.5) as bes c' des' es' des' c' bes \once \override Beam.positions = #'(2.6 . 1.1) as ges f es |
  \once \override Beam.positions = #'(1.8 . 2.9) f8) \shape #'(((-0.2 . -0.8) (-3.6 . -0.4) (0.5 . -0.3) (-0.6 . -0.4)) ((2.7 . 1.0) (2.0 . 0.4) (0.4 . 0.1) (-0.3 . 0.5))) Slur ges16^( as bes c' des' es' \once \override Beam.positions = #'(-1.2 . -2.7) f' es' des' c' \once \override Beam.positions = #'(2.8 . 1.7) bes as ges f |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.69))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.03))
%}
  \euterpes-bars "47.99 85.08 120.66" \euterpes-places "13.57 16.64 19.03 21.13 23.4 25.67 27.94 30.33 32.49 34.93 37.09 39.3 41.4 43.39 45.61 | 49.86 52.87 55.09 57.3 59.86 62.13 64.4 66.62 68.95 71.22 73.55 75.65 77.92 80.42 82.63 | 87.18 90.36 92.4 94.62 96.83 99.05 101.15 103.36 105.98 108.13 110.35 112.51 114.72 116.71 118.75"
  \once \override Staff.KeySignature.extra-offset = #'(0.25 . 0) ges8) \shape #'((-0.2 . -0.2) (-1.3 . 0.3) (2.5 . -0.7) (0.2 . -1.4)) Slur as16^( bes c' des' es' f' \once \override Beam.positions = #'(-1.4 . -2.4) ges' f' es' des' \stemDown \once \override Beam.positions = #'(-2.9 . -3.8) c' bes as ges |
  \stemNeutral as8) \shape #'((-0.1 . -0.9) (-1.1 . 0.9) (1.1 . 0.4) (0.1 . -0.8)) Slur bes16^( c' des' es' f' ges' as' ges' f' es' \once \override Beam.positions = #'(-2.4 . -3.4) des' c' bes as |
  \once \override Beam.positions = #'(-3.0 . -2.2) bes8) \shape #'(((-0.5 . -0.3) (-1.7 . 0.5) (-1.3 . 0.5) (-0.6 . 1.2)) ((2.7 . 0.5) (2.1 . 0.0) (0.5 . -0.2) (-0.1 . 0.2))) Slur c'16^( des' es' f' ges' as' \once \override Beam.positions = #'(-0.1 . -1.2) bes' as' ges' f' es' des' c' bes |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.66))
%}
  \euterpes-bars "48.1 85.19 120.83" \euterpes-places "13.69 16.81 19.08 21.24 23.46 25.84 28.17 30.5 32.6 35.04 37.26 39.41 41.69 43.62 45.89 | 49.98 52.99 55.26 57.59 59.92 62.19 64.52 66.73 69.06 71.28 73.66 75.82 78.09 80.53 82.75 | 87.29 90.47 92.63 94.73 96.95 99.1 101.26 103.53 106.15 108.19 110.41 112.56 114.78 116.65 118.81"
  \once \override Staff.KeySignature.extra-offset = #'(0.37 . 0) c'8) \shape #'((-0.1 . -1.1) (-1.1 . 0.7) (3.6 . -0.2) (0.3 . -1.1)) Slur des'16^( es' \once \override Beam.positions = #'(-1.8 . -0.5) f' ges' as' bes' \once \override Beam.positions = #'(-0.0 . -1.2) c'' bes' as' ges' f' es' des' c' |
  \once \override Beam.positions = #'(-1.9 . -1.4) des'8) \shape #'((-0.4 . -0.1) (-1.3 . 1.3) (1.1 . 0.2) (0.2 . 0.1)) Slur es'16^( f' \once \override Beam.positions = #'(-1.1 . -0.1) ges' as' bes' c'' \once \override Beam.positions = #'(0.1 . -0.8) des'' c'' bes' as' \once \override Beam.positions = #'(-1.0 . -2.1) ges' f' es' des' |
  es'8) \shape #'(((-0.4 . -0.3) (-1.6 . 0.3) (0.9 . 0.4) (-0.1 . 0.7)) ((2.9 . 0.1) (2.2 . -0.4) (0.5 . -0.5) (-0.1 . -0.1))) Slur f'16^( ges' \once \override Beam.positions = #'(-0.9 . -0.1) as' bes' c'' des'' \once \override Beam.positions = #'(0.2 . -0.7) es'' des'' c'' bes' as' ges' f' es' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.26))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.60))
%}
  \euterpes-bars "48.16 85.19 120.77" \euterpes-places "13.8 16.81 19.03 21.35 23.63 25.84 28.06 30.5 32.71 35.1 37.26 39.3 41.57 43.5 45.78 | 49.92 53.04 55.32 57.47 59.86 62.13 64.46 66.73 69.06 71.28 73.66 75.76 77.98 80.48 82.63 | 87.23 90.41 92.52 94.67 96.89 99.1 101.21 103.42 106.03 108.13 110.29 112.45 114.67 116.6 118.7"
  \once \override Staff.KeySignature.extra-offset = #'(0.37 . 0) f'8) \shape #'((-0.5 . -0.3) (-2.8 . 0.3) (-1.1 . 0.8) (-0.1 . -0.2)) Slur ges'16^( as' \once \override Beam.positions = #'(-0.5 . 0.0) bes' c'' des'' es'' \once \override Beam.positions = #'(0.1 . -0.4) f'' es'' des'' c'' \once \override Beam.positions = #'(-0.6 . -1.2) bes' as' ges' f' |
  \once \override Beam.positions = #'(-0.9 . -0.4) ges'8) \shape #'((-0.4 . -0.2) (0.8 . 2.0) (3.9 . -0.8) (0.5 . -0.1)) Slur as'16^( bes' \once \override Beam.positions = #'(-0.3 . 0.2) c'' des'' es'' f'' \once \override Beam.positions = #'(0.6 . 0.0) ges'' f'' es'' des'' \once \override Beam.positions = #'(0.1 . -0.9) c'' bes' as' ges' |
  as'8) \shape #'(((-0.4 . -0.2) (-1.6 . 0.6) (-1.0 . 0.6) (-0.2 . -0.3)) ((2.4 . -0.0) (1.8 . -0.9) (0.0 . -0.1) (-0.3 . -0.1))) Slur bes'16^( c'' des'' es'' f'' ges'' \once \override Beam.positions = #'(0.7 . 0.1) as'' ges'' f'' es'' des'' c'' bes' as' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.82))
%}
  \euterpes-bars "48.05 85.13 120.69" \euterpes-places "13.8 16.75 18.91 21.18 23.46 25.73 28.06 30.33 32.6 34.93 37.2 39.36 41.52 43.5 45.72 | 49.92 52.93 55.15 57.47 59.8 62.13 64.4 66.68 69 71.22 73.55 75.71 77.86 80.48 82.69 | 87.4 90.41 92.4 94.62 96.72 98.93 101.15 103.31 105.92 108.08 110.24 112.34 114.72 116.6 118.7"
  \once \override Staff.KeySignature.extra-offset = #'(0.37 . 0) \once \override Beam.positions = #'(-0.9 . -0.8) ges'8) \shape #'((-0.5 . -0.2) (0.5 . 1.4) (2.5 . -0.5) (0.3 . 0.1)) Slur as'16^( bes' \once \override Beam.positions = #'(-0.2 . 0.6) c'' des'' es'' f'' \once \override Beam.positions = #'(0.7 . -0.1) ges'' f'' es'' des'' \once \override Beam.positions = #'(-0.2 . -0.9) c'' bes' as' ges' |
  f'8) \shape #'((-0.5 . -0.2) (-1.6 . 1.4) (1.1 . 0.4) (0.3 . -0.2)) Slur ges'16^( as' \once \override Beam.positions = #'(-0.5 . 0.1) bes'
  % facsimile only: begin
  _\tweak extra-offset #'(0.71 . -6.87) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  c'' des'' es'' \once \override Beam.positions = #'(0.8 . -0.1) f'' es'' des'' c'' \once \override Beam.positions = #'(-0.4 . -1.2) bes' as' ges' f' |
  es'8) \shape #'(((-0.6 . -0.3) (-1.8 . 0.9) (-0.9 . 0.3) (-0.1 . 1.0)) ((1.7 . 0.2) (1.3 . -0.2) (0.9 . -0.3) (-0.2 . -0.2))) Slur f'16^( ges' \once \override Beam.positions = #'(-0.8 . 0.2) as' bes' c'' des'' \once \override Beam.positions = #'(0.8 . -0.1) es'' des'' c'' bes' as' ges' f' es' |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.86))
%}
  \euterpes-bars "39.52 67.99 93.96 120.78" \euterpes-places "12.7 15.08 16.84 18.66 20.36 22 23.76 25.57 27.22 28.98 30.85 32.55 34.25 36.01 37.76 | 41.22 43.72 45.59 47.29 48.94 50.69 52.39 54.1 55.68 57.61 59.31 61.18 62.83 64.53 66.17 | 69.63 71.84 73.49 75.08 76.66 78.19 79.84 81.54 83.07 84.49 86.08 87.83 89.42 91.01 92.65 | 95.83 98.32 100.03 101.67 103.2 104.79 106.26 107.85 109.55 111.03 112.61 114.26 115.9 117.49 119.19"
  \once \override Beam.positions = #'(-2.1 . -1.2) des'8) \shape #'((-0.3 . -0.2) (1.7 . 2.2) (2.2 . -1.7) (0.0 . 0.1)) Slur es'16^( f' \once \override Beam.positions = #'(-0.9 . 0.1) ges' as' bes' c'' \once \override Beam.positions = #'(0.2 . -0.4) des'' c'' bes' as' ges' f' es' des' |
  c'8) \shape #'((-0.4 . -0.3) (1.7 . 1.2) (1.4 . 0.2) (0.3 . 0.4)) Slur des'16^( es' \once \override Beam.positions = #'(-1.1 . -0.0) f' ges' as' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' as' ges' \once \override Beam.positions = #'(-1.4 . -2.5) f' es' des' c' |
  \once \override Beam.positions = #'(-2.9 . -2.1) bes8) \shape #'((-0.2 . -0.1) (-0.2 . 0.5) (1.3 . 0.4) (0.2 . 0.9)) Slur c'16^( des' es' f' ges' as' \once \override Beam.positions = #'(-0.4 . -1.1) bes' as' ges' f' es' des' c' bes |
  \once \override Beam.positions = #'(-3.4 . -2.5) as8) \shape #'(((-0.4 . -0.2) (-2.8 . -0.4) (-1.7 . 1.2) (0.0 . 0.2)) ((1.6 . 0.2) (1.1 . -0.4) (-0.5 . 0.0) (-0.6 . -0.0))) Slur bes16^( c' \once \override Beam.positions = #'(-2.2 . -1.0) des' es' f' ges' \once \override Beam.positions = #'(-0.4 . -1.8) as' ges' f' es' \once \override Beam.positions = #'(-2.1 . -3.1) des' c' bes as
  % facsimile only: begin
  ^\tweak extra-offset #'(0.14 . 5.90) -\markup \fontsize #0.1 \bold "17"
  % facsimile only: end
  |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.58))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.67))
%}
  \euterpes-bars "43.78 76.49 111.31 120.04" \euterpes-places "12.82 15.76 17.92 19.79 21.55 23.76 25.63 27.61 29.6 31.75 33.51 35.67 37.71 39.52 41.56 | 45.53 48.48 50.47 52.28 54.32 56.19 58.35 60.28 62.26 64.47 66.34 68.5 70.54 72.64 74.62 | 78.42 81.48 83.47 85.4 87.61 89.42 91.58 93.79 95.94 97.98 100.37 102.58 104.62 106.72 108.93 | 113.18 117.26"
  \once \override Staff.KeySignature.extra-offset = #'(-0.26 . 0) ges8) \shape #'((-0.1 . -0.4) (-2.6 . -0.6) (-5.4 . 1.1) (-0.3 . -1.7)) Slur as16^( bes c' des' es' f' \once \override Beam.positions = #'(-1.0 . -2.3) ges' f' es' des' \stemDown \once \override Beam.positions = #'(-3.0 . -4.2) c' bes as ges |
  \stemNeutral \once \override Beam.positions = #'(1.8 . 2.7) f8) \shape #'((-0.2 . -0.3) (-1.4 . -0.4) (0.5 . 0.6) (-0.7 . -0.9)) Slur ges16^( as bes c' des' es' \once \override Beam.positions = #'(-1.2 . -2.7) f' es' des' c' bes as ges f |
  es8) \shape #'((-0.2 . 0.0) (-1.4 . 0.2) (0.2 . -0.1) (-0.9 . -1.9)) Slur f16^( ges as bes c' des' es' des' c' bes \once \override Beam.positions = #'(2.6 . 1.3) as ges f es |
  des2) r^\tweak extra-offset #'(0.00 . -0.34) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.60))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.67))
%}
  \euterpes-bars "48.65 84.54 120.04" \euterpes-places "14.23 16.5 18.54 20.92 22.85 25.01 27.05 29.32 31.53 33.63 35.72 37.82 39.92 42.24 44.4 46.55 | 50.47 52.45 54.49 56.7 58.8 61.18 63.05 65.49 67.65 69.8 71.84 74 76.04 78.19 80.29 82.39 | 86.3 88.46 90.78 92.99 95.04 97.42 99.23 101.5 103.65 105.58 107.68 109.78 112.05 113.92 116.07 118"
  \once \override Staff.TimeSignature.extra-offset = #'(0.5 . 0) \time 4/4 \once \override Beam.positions = #'(2.1 . 3.9) \shape #'((-0.3 . -0.0) (-0.5 . 0.2) (-0.8 . -0.4) (-0.1 . -0.1)) Slur des16^\tweak extra-offset #'(-1.45 . 0.67) -\markup \fontsize #-0.3 "4 mal."^\tweak extra-offset #'(-13.07 . -1.36) -\markup \fontsize #-0.0 \bold "Accorde."  _( f as des') \once \override Beam.positions = #'(-4.6 . -2.9) \shape #'((-0.3 . -0.0) (0.4 . 0.4) (0.4 . -0.1) (0.2 . 0.0)) Slur f^( as des' f') \once \override Beam.positions = #'(-3.4 . -1.9) \shape #'((-0.2 . -0.1) (0.1 . 0.2) (0.6 . -0.0) (0.5 . 0.1)) Slur as^( des' f' as') \shape #'((-0.2 . -0.2) (0.5 . 0.3) (0.4 . -0.4) (0.3 . -0.3)) Slur des'^( f' as' des'') |
  \shape #'((-0.3 . -0.1) (1.0 . 1.1) (1.0 . -0.3) (0.3 . 0.0)) Slur f'16^( as' des'' f'') \shape #'((0.1 . 0.1) (-0.2 . -0.3) (-1.1 . 0.9) (0.0 . 0.2)) Slur as''^( f'' des'' as') \once \override Beam.positions = #'(0.1 . -1.2) \shape #'((0.5 . -0.0) (-0.1 . -0.4) (-1.3 . 0.8) (-0.4 . 0.5)) Slur f''^( des'' as' f') \once \override Beam.positions = #'(-0.2 . -2.0) \shape #'((0.1 . 0.0) (-0.3 . -0.2) (-0.8 . 0.5) (-0.4 . 0.2)) Slur des''^( as' f' des') |
  \once \override Beam.positions = #'(-1.1 . -3.3) \shape #'((-0.1 . 0.0) (-0.5 . 0.1) (-0.6 . 0.6) (-0.5 . 0.5)) Slur as'16^( f' des' as) \once \override Beam.positions = #'(-2.2 . -4.4) \shape #'((0.2 . -0.0) (-0.2 . -0.4) (-1.2 . 1.2) (-0.1 . 0.1)) Slur f'^( des' as f) \once \override Beam.positions = #'(-3.3 . -1.3) \shape #'((-0.4 . 0.8) (-0.2 . 1.0) (1.1 . -1.0) (0.1 . 0.8)) Slur as^( des' f' as' \once \override Beam.positions = #'(-2.1 . -4.4) f' des' as f) \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.84))
%}
  \euterpes-bars "21.32 60.62 74.22 120.61" \euterpes-places "12.87 17.46 | 25.12 27.39 29.77 31.75 34.19 36.4 38.73 40.94 43.38 45.53 47.86 50.13 52.34 54.49 56.87 58.97 | 65.44 70.2 | 78.53 80.92 83.52 86.64 90.27 92.71 95.26 98.44 102.01 104.28 106.83 109.27 111.71 114.03 116.3 118.74"
  des2 r^\tweak extra-offset #'(-0.06 . -0.25) \fermata |
  \repeat volta 2 { \shape #'((-0.0 . -0.2) (-0.8 . -1.1) (-0.2 . -0.6) (-0.2 . -0.2)) Slur des16^\tweak extra-offset #'(-1.00 . -1.32) -\markup \fontsize #-0.3 "4 mal." ^( f as des' \once \override Beam.positions = #'(-1.2 . 0.2) f' as' des'' f'') \once \override Beam.positions = #'(0.6 . -1.3) \shape #'((-0.2 . -0.2) (-0.4 . 0.3) (0.3 . 0.6) (0.1 . 0.0)) Slur as''^( f'' des'' as' f' des' as f) |
  }
  des2 r |
  \repeat volta 2 { \once \override Beam.positions = #'(2.1 . 3.8) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.1 . -0.7) (-3.3 . -1.8) (-1.3 . 2.1) (0.2 . -3.4)) Slur d16^\tweak extra-offset #'(-0.60 . -0.85) -\markup \fontsize #-0.3 "4 mal." ^( f as ces' d' f' as' ces'' \once \override Beam.positions = #'(0.1 . 0.7) \once \override Accidental.extra-offset = #'(-0.34 . -0.11) d'' f'' as'' f'' d'' ces'' as' f') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.31))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.38))
%}
  \euterpes-bars "51.83 64.02 104.8 119.87" \euterpes-places "12.99 15.25 17.69 20.98 23.08 25.74 27.95 31.19 33.63 35.72 38.22 40.49 42.75 45.19 47.57 49.73 | 56.76 60.56 | 67.42 69.46 71.73 75.19 77.57 79.67 82.05 85.34 87.61 89.71 92.03 94.3 96.51 98.66 100.76 103.14 | 108.76 112.27 115.79"
  \once \override Beam.positions = #'(-2.1 . -0.4) \shape #'((-0.1 . 1.0) (1.5 . -0.3) (0.9 . -2.1) (0.0 . -0.2)) Slur d'16^( f' as' ces'' \once \override Beam.positions = #'(-1.0 . -2.7) as' f' d' ces' \once \override Beam.positions = #'(-3.6 . -2.2) as ces' d' f' \once \override Beam.positions = #'(4.0 . 2.2) d' ces' as f) |
  }
  \once \override Accidental.extra-offset = #'(-0.40 . -0.06) d2 r^\tweak extra-offset #'(-0.06 . -0.23) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 3.8) \shape #'((-0.2 . -0.2) (-2.8 . -3.0) (-4.1 . 3.5) (-0.2 . -0.2)) Slur es16^\tweak extra-offset #'(-0.54 . -0.73) -\markup \fontsize #-0.3 "4 mal." ^( ges as \once \override Accidental.extra-offset = #'(-0.23 . -0.11) c'! \once \override Beam.positions = #'(-1.8 . -0.2) es' ges' as' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) c''! \once \override Beam.positions = #'(0.1 . -1.0) es'' c'' as' ges' \once \override Beam.positions = #'(-2.1 . -3.7) es' c' as ges) |
  }
  \shape #'((0.1 . 0.1) (-0.2 . 0.3) (-0.6 . -0.0) (-0.5 . -0.3)) Slur f4_( as) des2^\tweak extra-offset #'(0.00 . -0.23) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.84))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.91))
%}
  \euterpes-bars "49.16 87.95 120.55" \euterpes-places "14.46 17.41 20.36 23.14 26.08 28.75 31.75 34.65 37.88 40.54 43.49 46.33 | 51.43 54.66 57.38 60.5 63.51 66.68 69.63 72.64 75.53 78.42 81.6 84.77 | 90.27 93.11 95.83 98.72 101.84 104.56 107.57 110.35 113.29 117.3"
  \once \override Staff.TimeSignature.extra-offset = #'(0.6 . 0) \time 3/4 \once \override Beam.positions = #'(1.8 . 2.5) \shape #'((-0.0 . -0.0) (-3.2 . -0.8) (3.6 . -0.6) (0.1 . -0.4)) Slur des16^( f es ges \once \override Beam.positions = #'(2.6 . 3.0) f as ges bes as c' bes des' |
  c'16 es' des' f' es' ges' f' as' \once \override Beam.positions = #'(-0.9 . -0.1) ges' bes' as' c'' |
  \once \override Beam.positions = #'(-0.3 . -0.0) bes' des'' c'' es'' des'' f'' es'' ges'' f''8) r |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.45))
%}
  \euterpes-bars "50.52 89.19 119.93" \euterpes-places "13.1 16.16 19.05 22.17 25.29 28.52 31.58 34.76 37.93 41.05 44 47.23 | 52.96 55.97 59.09 61.92 64.98 67.99 71.16 74 77 80.01 82.84 85.91 | 91.46 94.58 97.53 100.37 103.26 106.32 109.44 112.44 115.34"
  \once \override Beam.positions = #'(0.7 . 0.2) \shape #'((-0.2 . 0.1) (-3.7 . -2.2) (2.7 . 1.1) (-0.4 . -1.4)) Slur as''16^( f'' ges'' es'' f'' des'' es'' c'' des'' bes' c'' as' |
  bes'16 ges' as' f' \once \override Beam.positions = #'(-1.8 . -2.1) ges' es' f' des' \once \override Beam.positions = #'(-2.5 . -3.0) es' c' des' bes |
  \once \override Beam.positions = #'(3.8 . 3.0) c' as bes ges as f ges es des4) \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
