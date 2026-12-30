\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 13 of this edition (Jul. Heinr. Zimmermann, 1898), pages 9 to 10 of the scan.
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
  right-margin = 10.49\mm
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
  \translate #'(44.22 . -81.15) \fontsize #3.56 \concat { \bold "Es-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(44.22 . -10.48) \fontsize #3.56 \concat { \bold "Es-dur." }
%}
% facsimile only: begin
  \translate #'(58.49 . -81.15) \fontsize #1.43 \concat { \bold "(Mi" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.49 . -10.48) \fontsize #1.43 \concat { \bold "(Mi" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.49)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.98)
  \override Staff.KeySignature.padding = #0.22
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.25))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.58))
%}
  \euterpes-bars "120.1" \euterpes-places "11.31 17.45 23.25 28.82 34.61 39.84 45.92 51.32 57.46 62.75 68.37 74 79.97 85.77 91.45 97.19 103.1 108.56 114.36"
  \clef treble \key ees \major \once \omit Staff.TimeSignature \time 19/1 es1^\tweak extra-offset #'(-9.61 . 0.63) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.09 . -0.14) \espressivo^\tweak extra-offset #'(0.06 . -0.14) \fermata g1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 0.11) \espressivo^\tweak extra-offset #'(-0.34 . -0.25) \fermata bes1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 0.85) \espressivo^\tweak extra-offset #'(-0.40 . -0.25) \fermata es'1_\tweak extra-offset #'(-0.13 . 0.41) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.11 . 0.03) \fermata g'1^\tweak extra-offset #'(-0.17 . -0.06) \fermata bes'1^\tweak extra-offset #'(0.17 . -0.06) \fermata es''1^\tweak extra-offset #'(-0.17 . 0.03) \fermata g''1^\tweak extra-offset #'(0.11 . -0.11) \fermata f''1^\tweak extra-offset #'(-0.23 . 0.00) \fermata d''1^\tweak extra-offset #'(0.17 . -0.20) \fermata bes'1^\tweak extra-offset #'(0.11 . -0.17) \fermata as'1^\tweak extra-offset #'(0.11 . -0.11) \fermata f'1^\tweak extra-offset #'(-0.34 . -0.11) \fermata d'1^\tweak extra-offset #'(-0.34 . -0.08) \fermata bes1^\tweak extra-offset #'(-0.45 . -0.25) \fermata as1^\tweak extra-offset #'(-0.34 . -0.14) \fermata f1^\tweak extra-offset #'(-0.40 . -0.14) \fermata d1^\tweak extra-offset #'(-0.06 . -0.20) \fermata es1^\tweak extra-offset #'(0.17 . -0.20) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.20))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.53))
%}
  \euterpes-bars "47.91 84.8 120.61" \euterpes-places "12.79 15.74 18.24 20.46 22.68 24.84 27.34 29.67 31.94 34.16 36.55 38.59 40.81 43.31 45.58 | 49.9 53.2 55.36 57.69 59.96 62.12 64.62 66.56 69.06 71.22 73.49 75.76 78.15 80.14 82.81 | 86.73 90.09 92.3 94.41 96.57 98.78 101.17 103.39 105.43 107.71 109.92 111.97 114.3 116.46 118.79"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 es8^\tweak extra-offset #'(-11.63 . 0.62) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.5 . -0.3) (-1.5 . 0.7) (0.9 . 0.5) (-0.0 . -0.5)) Slur f16^( g \once \override Beam.positions = #'(-3.4 . -2.4) as bes c' d' es' d' c' bes \once \override Beam.positions = #'(2.7 . 1.5) as g f es |
  \once \override Beam.positions = #'(1.9 . 2.7) f8) \shape #'((-0.3 . -0.2) (-2.7 . -0.4) (-1.1 . 1.6) (-0.0 . -0.7)) Slur g16^( as bes c' d' es' \once \override Beam.positions = #'(-1.2 . -2.7) f' es' d' c' bes as g f |
  g8) \shape #'(((0.2 . -0.1) (0.8 . 0.6) (-0.7 . 0.6) (-0.1 . -0.3)) ((1.2 . -0.3) (1.0 . -0.5) (-0.4 . -0.3) (-0.3 . -0.2))) Slur as16^( bes \once \override Beam.positions = #'(-3.0 . -1.4) c' d' es' f' g' f' es' d' \once \override Beam.positions = #'(3.6 . 2.2) c' bes as g |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.52))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.85))
%}
  \euterpes-bars "46.61 83.83 120.75" \euterpes-places "11.25 14.49 16.82 18.93 21.31 23.53 25.8 28.08 30.52 32.68 34.95 37.17 39.5 41.78 44.11 | 48.43 52.06 54.11 56.55 58.66 61.1 63.26 65.48 67.75 70.02 72.18 74.46 76.56 79 81.28 | 85.71 88.55 91 93.21 95.37 97.7 99.92 102.25 104.41 106.68 109.07 111.17 113.45 115.89 118.16"
  \once \override Beam.positions = #'(-3.3 . -2.5) as8) \shape #'((-0.2 . -1.2) (0.9 . 0.8) (2.5 . 0.7) (0.2 . -0.9)) Slur bes16^( c' d' es' f' g' \once \override Beam.positions = #'(-0.0 . -1.6) as' g' f' es' \once \override Beam.positions = #'(-2.1 . -3.3) d' c' bes as |
  \once \override Beam.positions = #'(-2.8 . -2.0) bes8) \shape #'((-0.3 . -0.0) (0.9 . 0.8) (-0.6 . 0.7) (0.5 . 0.0)) Slur c'16^( d' \once \override Beam.positions = #'(-1.8 . -0.5) es' f' g' as' \once \override Beam.positions = #'(-0.2 . -1.4) bes' as' g' f' es' d' c' bes |
  c'8) \shape #'(((0.2 . 0.2) (3.1 . 0.9) (-1.2 . 0.6) (-0.3 . 1.1)) ((1.4 . 0.1) (1.1 . -0.1) (0.6 . -0.3) (-0.1 . -0.3))) Slur d'16^( es' \once \override Beam.positions = #'(-1.3 . -0.2) f' g' as' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' as' g' \once \override Beam.positions = #'(-1.6 . -2.6) f' es' d' c' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.16))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.49))
%}
  \euterpes-bars "46.61 83.89 120.75" \euterpes-places "11.37 14.61 16.99 19.04 21.37 23.59 25.8 28.02 30.52 32.68 35.01 37.29 39.5 41.83 44.11 | 48.65 52.12 54.22 56.61 58.77 61.16 63.37 65.65 67.81 70.14 72.3 74.51 76.79 79.12 81.39 | 85.77 88.78 91 93.27 95.54 97.93 100.09 102.36 104.47 106.8 109.07 111.23 113.56 115.89 118.28"
  \once \override Beam.positions = #'(-2.1 . -1.2) d'8) \shape #'((-0.3 . -0.2) (0.7 . 1.2) (2.2 . -0.7) (-0.2 . -0.2)) Slur es'16^( f' \once \override Beam.positions = #'(-1.0 . -0.1) g' as' bes' c'' \once \override Beam.positions = #'(0.1 . -0.8) d'' c'' bes' as' g' f' es' d' |
  es'8) \shape #'((-0.0 . -0.1) (1.0 . 1.1) (-1.0 . 0.6) (0.1 . -0.0)) Slur f'16^( g' \once \override Beam.positions = #'(-1.0 . 0.1) as' bes' c'' d'' \once \override Beam.positions = #'(0.2 . -0.5) es'' d'' c'' bes' as' g' f' es' |
  f'8) \shape #'(((-0.3 . -0.2) (0.4 . 0.3) (-1.3 . 0.5) (-0.4 . 0.1)) ((1.2 . 0.2) (0.9 . -0.1) (0.0 . -0.0) (-0.1 . 0.0))) Slur g'16^( as' \once \override Beam.positions = #'(-0.4 . 0.0) bes' c'' d'' es'' \once \override Beam.positions = #'(0.2 . -0.4) f'' es'' d'' c'' \once \override Beam.positions = #'(-0.6 . -1.1) bes' as' g' f' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.70))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.03))
%}
  \euterpes-bars "46.49 83.66 120.55" \euterpes-places "11.14 14.44 16.71 18.76 21.14 23.3 25.58 27.91 30.35 32.45 34.73 37 39.33 41.55 43.94 | 48.43 52.06 54.05 56.5 58.71 61.04 63.2 65.48 67.69 69.91 72.13 74.34 76.62 78.95 81.28 | 85.6 88.5 90.83 93.1 95.32 97.65 99.86 102.02 104.24 106.63 108.9 111.06 113.39 115.78 118.05"
  \once \override Beam.positions = #'(-1.0 . -0.4) g'8) \shape #'((-0.3 . -0.2) (0.7 . 0.6) (0.9 . 0.3) (0.0 . 0.0)) Slur as'16^( bes' c'' d'' es'' f'' g'' f'' es'' d'' \once \override Beam.positions = #'(-0.2 . -1.0) c'' bes' as' g' |
  f'8) \shape #'((-0.5 . -0.3) (-1.6 . 0.8) (0.7 . 0.7) (-0.1 . 0.1)) Slur g'16^( as' \once \override Beam.positions = #'(-0.4 . 0.1) bes' c'' d'' es'' \once \override Beam.positions = #'(0.2 . -0.3) f'' es'' d'' c'' \once \override Beam.positions = #'(-0.8 . -1.1) bes' as' g' f' |
  \once \override Beam.positions = #'(-1.9 . -1.4) es'8) \shape #'(((-0.4 . -0.3) (-1.5 . 0.5) (-1.3 . 0.9) (-0.4 . 0.2)) ((1.3 . 0.1) (0.7 . -0.2) (0.8 . -0.2) (-0.2 . -0.3))) Slur f'16^( g' \once \override Beam.positions = #'(-1.1 . -0.2) as' bes' c'' d'' \once \override Beam.positions = #'(0.2 . -0.7) es'' d'' c'' bes' as' g' f' es' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.08))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.41))
%}
  \euterpes-bars "46.72 83.83 120.66" \euterpes-places "11.25 14.49 16.82 19.04 21.31 23.59 25.75 27.96 30.52 32.62 34.9 37.17 39.5 41.66 44.05 | 48.54 52.18 54.22 56.61 58.77 61.1 63.26 65.53 67.81 70.02 72.3 74.46 76.79 79.12 81.33 | 85.65 88.5 90.83 93.21 95.37 97.76 99.92 102.19 104.41 106.74 109.01 111.23 113.45 115.89 118.28"
  \once \override Beam.positions = #'(-2.1 . -1.3) d'8) \shape #'((-0.5 . -0.2) (0.6 . 1.0) (1.1 . -0.0) (0.4 . 0.0)) Slur es'16^( f' \once \override Beam.positions = #'(-1.1 . -0.1) g' as' bes' c'' \once \override Beam.positions = #'(0.2 . -0.8) d'' c'' bes' as' g' f' es' d' |
  c'8) \shape #'((-0.5 . -0.5) (2.9 . 2.0) (2.3 . -0.4) (0.1 . 0.1)) Slur d'16^( es' \once \override Beam.positions = #'(-1.2 . -0.2) f' g' as' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' as' g' \once \override Beam.positions = #'(-1.4 . -2.5) f' es' d' c' |
  \once \override Beam.positions = #'(-2.8 . -2.0) bes8) \shape #'(((-0.2 . -0.1) (-1.3 . 1.0) (2.4 . 0.5) (0.1 . 0.4)) ((1.1 . 0.8) (0.7 . 0.5) (0.4 . 0.3) (-0.5 . 0.4))) Slur c'16^( d' es' f' g' as' \once \override Beam.positions = #'(-0.0 . -1.2) bes' as' g' f' es' d' c' bes |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 166.68))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.01))
%}
  \euterpes-bars "43.99 77.3 109.75 119.87" \euterpes-places "11.14 14.15 16.14 18.3 20.46 22.51 24.55 26.71 28.93 30.98 33.14 35.24 37.4 39.5 41.83 | 45.87 49.05 51.04 53.2 55.3 57.35 59.51 61.38 63.37 65.42 67.47 69.28 71.16 73.15 75.37 | 79.29 81.96 84.01 86.05 87.98 89.86 92.08 93.95 95.94 97.82 99.69 101.68 103.67 105.72 107.59 | 111.57 114.95 117.82"
  as8) \shape #'((-0.5 . -1.0) (-1.3 . 0.9) (0.9 . -1.0) (-0.3 . -2.0)) Slur bes16^( c' \once \override Beam.positions = #'(-2.3 . -1.4) d' es' f' g' as' g' f' es' \once \override Beam.positions = #'(-2.2 . -3.1) d' c' bes as |
  g8) \shape #'((-0.2 . -0.2) (0.3 . 0.2) (-0.8 . 0.5) (-0.0 . -0.1)) Slur as16^( bes c' d' es'
  % facsimile only: begin
  _\tweak extra-offset #'(0.53 . -3.89) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  f' g' f' es' d' \stemDown \once \override Beam.positions = #'(-2.5 . -3.6) c' bes as g |
  \stemNeutral \once \override Beam.positions = #'(1.9 . 2.8) f8) \shape #'((-0.3 . -0.3) (0.2 . 0.3) (-0.5 . 1.0) (0.3 . -0.8)) Slur g16^( as bes c' d' es' \once \override Beam.positions = #'(-1.2 . -2.5) f' es' d' c' bes as g f |
  es4) r r2 \bar "|." |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.87))
%}
  \euterpes-bars "58.95 105.03 119.78" \euterpes-places "12.82 15.72 18.5 21.33 24.06 26.95 29.96 32.85 35.8 38.7 41.59 44.43 47.09 49.93 52.88 55.89 | 61.39 64.17 67.01 69.73 72.57 75.24 77.9 80.68 83.69 86.41 89.08 91.86 94.41 97.19 99.98 102.93 | 109.28 113.4 116.71"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-5.1 . -3.2) \shape #'((-0.3 . -0.4) (0.4 . 0.4) (-0.0 . -0.2) (0.2 . -0.0)) Slur es16^\tweak extra-offset #'(-0.54 . 1.33) -\markup \fontsize #-0.3 "4 mal."^\tweak extra-offset #'(-11.55 . -0.70) -\markup \fontsize #-0.0 \bold "Accorde."
  % facsimile only: begin
  ^\tweak extra-offset #'(-12.17 . 1.22) -\markup \fontsize #-0.4 \bold "12"
  % facsimile only: end
  ^( g bes es') \stemNeutral \once \override Beam.positions = #'(-4.2 . -2.1) \shape #'((-0.1 . -0.2) (0.6 . 0.7) (0.0 . -0.3) (0.2 . -0.0)) Slur g^( bes es' g') \once \override Beam.positions = #'(-3.2 . -1.1) \shape #'((-0.2 . -0.2) (0.5 . 0.3) (-0.7 . -0.3) (0.2 . -0.2)) Slur bes^( es' g' bes') \once \override Beam.positions = #'(-1.7 . -0.1) \shape #'((-0.1 . 0.2) (1.3 . 1.4) (0.6 . -0.5) (0.0 . -0.0)) Slur es'^( g' bes' es'') |
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((-0.1 . -0.1) (0.0 . -0.4) (-1.0 . 1.1) (0.4 . 0.1)) Slur g''16^( es'' bes' g') \once \override Beam.positions = #'(0.1 . -1.8) \shape #'((-0.0 . -0.1) (0.6 . -0.7) (-1.2 . 0.5) (0.1 . 0.1)) Slur es''^( bes' g' es') \shape #'((-0.1 . 0.0) (-0.1 . -0.6) (-1.3 . 0.6) (0.0 . -0.2)) Slur bes'^( g' es' bes) \shape #'((0.1 . -0.1) (0.1 . -0.6) (-1.3 . 0.4) (0.0 . -0.0)) Slur g'^( es' bes g) |
  }
  es4 r r2 \bar ".|:-||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.97))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.51))
%}
  \euterpes-bars "9.87 48.12 62.58 104.98 119.66" \euterpes-places "12.82 15.21 17.31 19.63 21.79 24 26.33 28.43 30.75 32.97 35.35 37.56 39.94 42.1 44.2 46.41 | 51.97 55.58 59.18 | 66.44 68.6 70.81 74.1 77.22 79.44 81.42 84.71 87.89 89.88 92.09 94.47 96.46 98.78 100.88 103.21 | 109.05 112.83 116.26"
  \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-4.8 . -2.8) \shape #'((-0.0 . -0.4) (0.7 . 0.3) (1.4 . -0.2) (-0.0 . -0.3)) Slur es16^\tweak extra-offset #'(-0.66 . 0.12) -\markup \fontsize #-0.3 "4 mal." ^( g bes es' \stemNeutral \once \override Beam.positions = #'(-2.1 . -0.1) g' bes' es'' g'') \once \override Beam.positions = #'(0.3 . -1.4) \shape #'((0.1 . -0.1) (-0.3 . 0.1) (-1.1 . 1.1) (-0.5 . 0.3)) Slur bes''^( g'' es'' bes' \once \override Beam.positions = #'(-2.2 . -4.0) g' es' bes g) |
  }
  es4 r r2 |
  \repeat volta 2 { \once \override Beam.positions = #'(2.6 . 4.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.2 . -0.4) (-0.2 . -0.3) (1.5 . -1.4) (-0.3 . -0.7)) Slur e16^\tweak extra-offset #'(-0.20 . -0.97) -\markup \fontsize #-0.3 "4 mal." ^( g bes des' \once \override Beam.positions = #'(-1.8 . -0.1) e' g' bes' des'') \once \override Beam.positions = #'(0.2 . -1.8) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.2 . -0.0) (0.9 . 0.1) (1.4 . -1.5) (-0.2 . -0.4)) Slur e''^( des'' bes' g' \once \override Beam.positions = #'(-2.2 . -4.0) e' des' bes g) |
  }
  e4 r r2 \bar ".|:-||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.60))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.14))
%}
  \euterpes-bars "10.16 54.08 71.15 120.23" \euterpes-places "13.33 15.77 18.33 21.73 24.17 26.44 29.05 32.63 35.01 37.5 39.94 42.27 44.94 47.32 49.7 52.03 | 57.82 62.13 66.33 | 80.91 83.35 85.73 88.17 90.39 93.05 95.55 97.88 100.32 102.7 105.08 107.52 110.02 112.51 114.95 117.62"
  \repeat volta 2 { \shape #'((0.1 . -0.5) (1.3 . 0.2) (1.6 . -0.8) (-0.1 . -0.3)) Slur f16^\tweak extra-offset #'(-0.43 . -0.82) -\markup \fontsize #-0.3 "4 mal." ^( as bes d'! f' as' bes' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d''!) \once \override Beam.positions = #'(0.2 . -1.1) \shape #'((-0.1 . -0.2) (0.0 . -0.4) (-0.5 . -0.3) (-0.1 . 0.0)) Slur f''^( d'' bes' as' f' d' bes as) |
  }
  \shape #'((0.2 . 0.0) (-0.3 . 0.3) (0.3 . -0.3) (0.1 . 0.2)) Slur f4_( \stemUp bes) \stemNeutral es2^\tweak extra-offset #'(7.11 . 0.16) -\markup \fontsize #-0.4 \bold "Terzen." ^\tweak extra-offset #'(-0.06 . -0.14) \fermata \bar "||" |
  \key ees \major \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \shape #'((0.1 . 0.1) (1.4 . 0.5) (0.6 . -0.4) (-0.4 . -0.2)) Slur es16^( g f as g bes as c' \once \override Beam.positions = #'(-2.9 . -2.4) bes d' c' es' \once \override Beam.positions = #'(-2.3 . -1.8) d' f' es' g') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.67))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.21))
%}
  \euterpes-bars "45.9 85.11 119.44" \euterpes-places "11.01 13.33 15.83 17.99 20.26 22.58 25.02 27.29 29.56 31.94 34.33 36.65 39.04 42.76 | 47.66 50.04 52.26 54.58 57.08 59.24 61.62 64.12 66.33 68.77 70.98 73.31 75.63 78.02 80.4 82.61 | 87.15 89.42 91.63 93.79 95.89 98.1 100.43 102.59 104.68 106.95 109.28 111.38 113.48 116.81"
  \shape #'((-0.0 . -0.1) (-1.0 . 0.1) (1.7 . 0.2) (0.2 . -0.0)) Slur f'16^( as' g' bes' \once \override Beam.positions = #'(-0.5 . -0.1) as' c'' bes' d'' c'' es'' d'' f'' es''8) r |
  \shape #'((-0.0 . -0.2) (-1.3 . -0.3) (2.0 . -0.3) (-0.0 . -0.2)) Slur f''16^( d'' es'' c'' \once \override Beam.positions = #'(-0.4 . -0.9) d'' bes' c'' as' \once \override Beam.positions = #'(-1.0 . -1.3) bes' g' as' f' \once \override Beam.positions = #'(-1.8 . -2.1) g' es' f' d') |
  \once \override Beam.positions = #'(-2.5 . -3.1) \shape #'((-0.3 . -0.2) (-1.5 . -0.1) (2.0 . -0.8) (-0.4 . -0.7)) Slur es'^( c' d' bes c' as bes g as f d bes es8) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
