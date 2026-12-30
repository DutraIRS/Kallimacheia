\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 9 of this edition (Jul. Heinr. Zimmermann, 1898), pages 6 to 7 of the scan.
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
  right-margin = 9.96\mm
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
  \translate #'(45.87 . -158.33) \fontsize #3.55 \concat { \bold "B-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.87 . -10.48) \fontsize #3.55 \concat { \bold "B-dur." }
%}
% facsimile only: begin
  \translate #'(58.38 . -158.33) \fontsize #1.10 \concat { \bold "(Si" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.38 . -10.48) \fontsize #1.10 \concat { \bold "(Si" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.18)
  \override Staff.KeySignature.padding = #0.21
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.81))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.95))
%}
  \euterpes-bars "119.93" \euterpes-places "9.89 17.28 23.53 29.44 35.98 41.78 47.97 54.17 60.36 66.56 72.7 79.12 85.15 91.06 97.25 102.77 109.25 115.27"
  \once \override Staff.KeySignature.extra-offset = #'(0.45 . 0) \clef treble \key bes \major \once \omit Staff.TimeSignature \time 18/1 bes1^\tweak extra-offset #'(-8.59 . 0.95) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.88 . 0.91) \espressivo^\tweak extra-offset #'(1.02 . -0.14) \fermata d'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 1.82) \espressivo^\tweak extra-offset #'(-0.23 . -0.06) \fermata f'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 2.78) \espressivo^\tweak extra-offset #'(-0.17 . -0.06) \fermata bes'1_\tweak extra-offset #'(0.11 . 0.45) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.06 . -0.20) \fermata d''1^\tweak extra-offset #'(-0.11 . -0.06) \fermata f''1^\tweak extra-offset #'(0.23 . -0.20) \fermata bes''1^\tweak extra-offset #'(0.17 . -0.11) \fermata a''1
  % facsimile only: begin
  _\tweak extra-offset #'(3.91 . -6.07) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ^\tweak extra-offset #'(0.11 . -0.23) \fermata f''1^\tweak extra-offset #'(0.17 . -0.20) \fermata es''1^\tweak extra-offset #'(0.17 . -0.17) \fermata c''1^\tweak extra-offset #'(0.11 . 0.11) \fermata a'1^\tweak extra-offset #'(-0.11 . -0.09) \fermata f'1^\tweak extra-offset #'(-0.23 . 0.00) \fermata es'1^\tweak extra-offset #'(-0.17 . 0.00) \fermata c'1^\tweak extra-offset #'(-0.17 . -0.06) \fermata a1^\tweak extra-offset #'(0.06 . -0.06) \fermata f1^\tweak extra-offset #'(-0.40 . -0.17) \fermata bes1^\tweak extra-offset #'(-0.34 . -0.14) \fermata \bar "|." |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.68))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.89))
%}
  \euterpes-bars "47.08 84.41 120.88" \euterpes-places "11.24 14.61 16.84 19.18 21.52 23.8 25.91 28.36 30.65 33.1 35.21 37.55 39.84 42.35 44.69 | 49.02 52.22 54.33 56.67 59.24 61.47 63.58 65.92 68.37 70.6 72.94 75.16 77.39 79.61 81.95 | 86.41 89.49 91.66 94.11 96.22 98.56 100.96 103.36 105.47 107.69 109.81 112.37 114.49 116.65 118.88"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-0.9 . 0) \time 4/4 \once \override Beam.positions = #'(-2.9 . -2.1) bes8^\tweak extra-offset #'(-10.08 . 1.06) -\markup \fontsize #0.1 \bold "Diatonische Tonleiter." \shape #'((-0.6 . -0.3) (-1.6 . -0.5) (-6.9 . 0.7) (-0.7 . -0.2)) Slur c'16^( d' \once \override Beam.positions = #'(-1.7 . -0.4) es' f' g' a' bes' a' g' f' es' d' c' bes |
  \stemDown \once \override Beam.positions = #'(-2.6 . -1.8) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.74) \breathe \shape #'((0.1 . -1.2) (1.1 . 2.4) (0.8 . -0.0) (-0.2 . -1.1)) Slur d'16^( es'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.3) f' g' a' bes' \once \override Beam.positions = #'(-0.1 . -0.9) c'' bes' a' g' \once \override Beam.positions = #'(-1.6 . -2.6) f' es' d' c' |
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.7) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.80) \breathe \shape #'(((-0.0 . 0.1) (0.5 . 1.0) (-1.9 . -0.2) (-1.2 . 0.6)) ((0.9 . 0.0) (0.8 . -0.1) (0.1 . -0.2) (-0.2 . -0.0))) Slur es'16^( f'] \stemNeutral \once \override Beam.positions = #'(-0.9 . -0.1) g' a' bes' c'' \once \override Beam.positions = #'(0.1 . -0.7) d'' c'' bes' a' g' f' es' d'
  % facsimile only: begin
  ^\tweak extra-offset #'(1.50 . 6.90) -\markup \fontsize #-0.7 \bold "9"
  % facsimile only: end
  |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.54))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.99))
%}
  \euterpes-bars "45.31 82.98 120.96" \euterpes-places "9.87 13.07 15.3 17.64 19.92 22.26 24.54 26.88 29.16 31.56 33.84 36.24 38.52 40.69 43.09 | 47.37 50.85 53.08 55.3 57.53 59.81 62.04 64.38 66.6 69.11 71.4 73.57 75.91 78.13 80.47 | 85.15 88.35 90.57 92.86 95.25 97.54 99.82 102.27 104.56 106.84 109.12 111.46 113.86 116.03 118.54"
  \once \override Staff.KeySignature.extra-offset = #'(-0.31 . 0) \stemDown \once \override Beam.positions = #'(-1.9 . -1.2) es'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . 0.03) \breathe \shape #'((-0.1 . -0.1) (1.0 . 0.7) (-1.1 . 0.1) (-0.0 . -0.0)) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.3) a' bes' c'' d'' \once \override Beam.positions = #'(0.2 . -0.7) es'' d'' c'' bes' a' g' f' es' |
  \stemDown \once \override Beam.positions = #'(-1.4 . -0.8) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.06) \breathe \shape #'((0.1 . -0.1) (1.2 . 0.4) (-3.4 . -0.0) (0.0 . -0.1)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.5 . -0.1) bes' c'' d'' es'' f'' es'' d'' c'' \once \override Beam.positions = #'(-0.7 . -1.2) bes' a' g' f' |
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.3) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.46) \breathe \shape #'(((-0.2 . -0.1) (0.6 . 1.3) (-1.3 . 0.4) (-0.3 . 0.3)) ((1.1 . -0.2) (0.9 . -0.3) (0.3 . -0.4) (0.0 . -0.2))) Slur a'16^( bes'] \stemNeutral c'' d'' es'' f'' \once \override Beam.positions = #'(0.8 . 0.2) g'' f'' es'' d'' \once \override Beam.positions = #'(-0.1 . -0.9) c'' bes' a' g' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.09))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.47))
%}
  \euterpes-bars "45.66 83.15 121.02" \euterpes-places "9.99 13.35 15.58 17.92 20.2 22.66 24.94 27.17 29.39 31.73 34.13 36.41 38.75 41.03 43.32 | 47.65 51.02 53.3 55.59 57.81 60.15 62.44 64.61 66.89 69.34 71.68 73.79 76.13 78.42 80.76 | 85.38 88.4 90.74 93.08 95.42 97.76 99.93 102.39 104.73 107.12 109.29 111.75 113.97 116.25 118.71"
  \stemDown \once \override Beam.positions = #'(-0.4 . 0.1) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.29 . 1.15) \breathe \shape #'((-0.1 . -0.1) (3.4 . 1.5) (0.9 . -1.0) (-0.1 . 0.0)) Slur bes'16^( c''] \stemNeutral d'' es'' f'' g'' \once \override Beam.positions = #'(0.8 . 0.6) a'' g'' f'' es'' d'' c'' bes' a' |
  \stemDown \once \override Beam.positions = #'(-0.3 . 0.0) bes'8)[  \once \override BreathingSign.extra-offset = #'(-0.29 . 1.38) \breathe \shape #'((-0.2 . -0.2) (3.2 . 1.4) (0.9 . 0.2) (0.1 . -0.1)) Slur c''16^( d''] \stemNeutral es'' f'' g'' a'' \once \override Beam.positions = #'(0.7 . 0.7) bes'' a'' g'' f'' \once \override Beam.positions = #'(0.3 . 0.2) es'' d'' c'' bes' |
  \stemDown \once \override Beam.positions = #'(-0.3 . -0.0) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . 1.15) \breathe \shape #'(((-0.2 . -0.2) (2.9 . 1.6) (0.3 . -0.5) (-0.7 . 0.0)) ((1.2 . -0.1) (0.9 . -0.3) (0.3 . -0.3) (0.0 . -0.2))) Slur bes'16^( c''] \stemNeutral d'' es'' f'' g'' \once \override Beam.positions = #'(0.9 . 0.5) a'' g'' f'' es'' d'' c'' bes' a' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.59))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.57))
%}
  \euterpes-bars "45.6 82.98 120.93" \euterpes-places "10.04 13.35 15.58 17.86 20.15 22.6 24.83 27.17 29.45 31.73 34.07 36.41 38.75 40.86 43.15 | 47.65 50.96 53.19 55.53 57.81 60.15 62.38 64.49 66.83 69.28 71.68 73.74 76.08 78.36 80.53 | 85.27 88.46 90.63 93.03 95.31 97.65 99.88 102.27 104.61 106.95 109.18 111.58 113.86 116.14 118.59"
  \stemDown \once \override Beam.positions = #'(-1.0 . -0.4) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . 0.45) \breathe \shape #'((-0.3 . -0.2) (0.7 . -0.2) (-3.5 . 1.6) (0.2 . 0.0)) Slur a'16^( bes'] \stemNeutral c'' d'' es'' f'' g'' f'' es'' d'' \once \override Beam.positions = #'(-0.3 . -1.0) c'' bes' a' g' |
  \stemDown \once \override Beam.positions = #'(-1.3 . -0.9) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.23) \breathe \shape #'((-0.3 . -0.1) (3.2 . 1.4) (0.9 . -1.0) (0.1 . 0.2)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.5 . 0.0) bes' c'' d'' es'' \once \override Beam.positions = #'(0.1 . -0.3) f'' es'' d'' c'' \once \override Beam.positions = #'(-0.5 . -1.1) bes' a' g' f' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -1.2) es'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . 0.06) \breathe \shape #'(((-0.4 . -0.4) (0.4 . 1.0) (0.4 . 0.3) (-0.6 . 0.6)) ((1.2 . 0.2) (0.7 . -0.3) (0.6 . 0.0) (-0.1 . -0.2))) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.9 . -0.1) a' bes' c'' d'' \once \override Beam.positions = #'(0.2 . -0.4) es'' d'' c'' bes' \once \override Beam.positions = #'(-0.8 . -1.5) a' g' f' es' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.91))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.83))
%}
  \euterpes-bars "45.71 83.04 121.02" \euterpes-places "10.1 13.47 15.64 17.92 20.37 22.66 24.94 27.28 29.56 31.73 34.19 36.58 38.87 41.03 43.32 | 47.77 51.14 53.42 55.7 57.93 60.27 62.55 64.66 66.89 69.34 71.62 73.74 76.3 78.36 80.64 | 85.32 88.58 90.74 93.08 95.42 97.71 99.93 102.33 104.56 107.07 109.18 111.58 113.86 116.08 118.59"
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.3) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.66) \breathe \shape #'((-0.1 . -0.2) (-1.2 . -0.4) (-1.2 . 0.9) (0.1 . 0.5)) Slur es'16^( f'] \stemNeutral \once \override Beam.positions = #'(-1.1 . -0.2) g' a' bes' c'' \once \override Beam.positions = #'(0.2 . -0.5) d'' c'' bes' a' g' f' es' d' |
  \stemDown \once \override Beam.positions = #'(-2.8 . -1.9) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.60) \breathe \shape #'((-0.4 . -0.4) (-1.4 . 1.0) (1.2 . 0.9) (0.4 . -0.1)) Slur d'16^( es'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.2) f' g' a' bes' \once \override Beam.positions = #'(0.1 . -1.1) c'' bes' a' g' \once \override Beam.positions = #'(-1.5 . -2.7) f' es' d' c' |
  \stemDown \once \override Beam.positions = #'(-3.1 . -2.2) bes8)[  \once \override BreathingSign.extra-offset = #'(-0.74 . -0.77) \breathe \shape #'(((-0.5 . -0.2) (0.4 . 0.6) (-1.4 . 0.8) (-0.5 . 1.3)) ((1.1 . -0.2) (0.9 . -0.5) (-0.2 . -0.1) (-0.1 . -0.2))) Slur c'16^( d'] \stemNeutral \once \override Beam.positions = #'(-1.5 . -0.6) es' f' g' a' \once \override Beam.positions = #'(0.1 . -1.1) bes' a' g' f' es' d' c' bes |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.27))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.52))
%}
  \euterpes-bars "42.58 76.99 109.18 120.31" \euterpes-places "10.1 13.07 15.35 17.29 19.52 21.46 23.68 25.74 27.85 29.79 31.96 34.01 36.3 38.47 40.52 | 44.57 47.71 49.65 51.65 53.76 55.93 57.98 60.04 62.15 64.15 66.32 68.43 70.43 72.65 74.65 | 78.87 81.84 83.72 85.66 87.66 89.55 91.6 93.43 95.37 97.42 99.36 101.19 103.13 105.07 107.07 | 110.83 114 117.05"
  \stemDown \once \override Beam.positions = #'(-3.8 . -2.9) a8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.80) \breathe \shape #'((-0.3 . -1.0) (-1.2 . 0.9) (0.6 . -0.9) (-0.7 . -2.3)) Slur bes16^( c'] \stemNeutral d' es' f' g' \once \override Beam.positions = #'(-0.4 . -1.7) a' g' f' es' \once \override Beam.positions = #'(-2.2 . -3.6) d' c' bes a |
  \stemUp \once \override Beam.positions = #'(2.0 . 2.9) g8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.40) \breathe \shape #'((-0.2 . -0.7) (-2.7 . -1.2) (-7.8 . 1.1) (0.4 . -1.2)) Slur a16^( bes] \stemNeutral \once \override Beam.positions = #'(-2.8 . -1.4) c' d' es' f' g' f' es' d' \stemDown \once \override Beam.positions = #'(-2.6 . -3.8) c' bes a g |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.7) f8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.17) \breathe \shape #'((-0.3 . -0.2) (-2.7 . -0.0) (2.3 . 1.2) (0.1 . -0.1)) Slur g16^( a] \stemNeutral bes c' d' es' \once \override Beam.positions = #'(-1.4 . -2.7) f' es' d' c' bes a g f |
  bes4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.70))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.85))
%}
  \euterpes-bars "56.9 103.65 120.51" \euterpes-places "11.99 14.84 17.69 20.66 23.46 26.08 28.94 31.85 34.7 37.44 40.24 43.09 45.89 48.68 51.65 54.28 | 59.24 62.15 65 67.52 70.54 73.22 75.96 78.82 81.27 84.18 86.98 89.94 92.68 95.25 98.11 100.96 | 107.69 112.23 116.42"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-3.1 . -1.4) \shape #'((0.4 . -0.2) (0.9 . 0.1) (0.0 . -0.7) (-0.1 . -0.1)) Slur bes16^\tweak extra-offset #'(0.47 . 0.38) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-10.72 . -1.67) -\markup \fontsize #0.0 \bold "Accorde."  ^( d' f' bes') \shape #'((-0.1 . -0.1) (0.6 . 0.1) (-0.0 . -0.6) (0.0 . -0.2)) Slur d'^( f' bes' d'') \shape #'((-0.0 . 0.2) (1.3 . 0.7) (-0.0 . -0.5) (-0.0 . -0.0)) Slur f'^( bes' d'' f'') \shape #'((0.1 . 0.1) (1.4 . 0.4) (-0.7 . -0.7) (-0.1 . -0.1)) Slur bes'^( d'' f'' bes'') |
  \once \override Beam.positions = #'(0.1 . -1.3) \shape #'((0.2 . 0.0) (0.1 . -0.6) (-1.2 . 0.7) (0.0 . 0.2)) Slur f''16^( d'' bes' f') \once \override Beam.positions = #'(-0.3 . -2.1) \shape #'((-0.1 . -0.1) (-0.1 . -0.5) (-0.6 . 0.2) (0.1 . -0.2)) Slur d''^( bes' f' d') \once \override Beam.positions = #'(-1.1 . -3.1) \shape #'((0.3 . -0.1) (0.2 . -0.7) (-1.3 . 0.5) (-0.1 . 0.2)) Slur bes'^( f' d' bes) \shape #'((-0.0 . 0.1) (-0.0 . -0.5) (-1.3 . 0.8) (0.0 . 0.1)) Slur f'^( d' bes f) |
  }
  bes4 r r2 \bar ".|:-|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.43))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.60))
%}
  \euterpes-bars "9.02 52.06 65.58 105.48 120.36" \euterpes-places "12.67 15.52 17.64 20.95 24.14 26.14 28.54 31.56 33.67 35.84 37.9 40.29 42.46 44.69 46.86 49.99 | 56.56 61.46 | 68.94 70.94 73.22 76.48 78.59 80.87 82.81 86.01 88.18 90.4 92.4 94.57 96.68 98.85 101.13 103.36 | 109.35 113.57 117.23"
  \repeat volta 2 { \once \override Beam.positions = #'(-3.0 . -1.5) \shape #'((-1.6 . -1.2) (5.5 . 1.7) (1.4 . -3.8) (-0.7 . 1.9)) Slur b16^\tweak extra-offset #'(-0.44 . -0.74) -\markup \fontsize #-0.2 "4 mal." ^( d' f' as' \once \override Beam.positions = #'(-0.9 . 0.2) \once \override Accidental.extra-offset = #'(-0.29 . 0.00) b' d'' f'' as'' \once \override Beam.positions = #'(-0.1 . -1.5) f'' d'' b' as' f' d' b as) |
  }
  \once \override Accidental.extra-offset = #'(-0.34 . 0.00) b2 r^\tweak extra-offset #'(0.00 . -0.17) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(-2.6 . -1.3) \shape #'((-0.4 . -0.2) (2.9 . -0.8) (-1.5 . 0.1) (-0.1 . 0.8)) Slur c'16^\tweak extra-offset #'(-0.15 . -0.71) -\markup \fontsize #-0.2 "4 mal." ^( es' f' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) a'! \once \override Beam.positions = #'(-1.1 . 0.2) c'' es'' f'' a''! \once \override Beam.positions = #'(-0.1 . -1.4) f'' es'' c'' a' f' es' c' a) |
  }
  \shape #'((-0.4 . 1.2) (-0.5 . 0.6) (0.6 . 0.7) (0.2 . -0.3)) Slur f4^( f') bes2^\tweak extra-offset #'(-0.17 . -0.29) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.96))
%}
  \euterpes-bars "76.19 121.05" \euterpes-places "11.99 15.92 20.03 23.97 28.14 32.02 36.13 39.95 44 47.88 51.88 56.04 60.15 63.98 68.09 72.02 | 79.33 83.32 87.38 91.31 95.2 99.42 103.47 107.41 111.46 117.03"
  \time 4/4 \once \override Beam.positions = #'(-3.2 . -2.4) \shape #'((-0.3 . -0.5) (-3.7 . 1.0) (4.2 . 1.4) (0.4 . -0.1)) Slur bes16^\tweak extra-offset #'(-10.72 . 1.10) -\markup \fontsize #-0.4 \bold "Terzen." ^( d' c' es' \once \override Beam.positions = #'(-2.2 . -1.6) d' f' es' g' \once \override Beam.positions = #'(-1.3 . -0.8) f' a' g' bes' \once \override Beam.positions = #'(-0.4 . 0.1) a' c'' bes' d'') |
  \once \override Beam.positions = #'(-0.4 . -0.3) \shape #'((-0.2 . -0.2) (1.0 . 1.2) (4.2 . 0.1) (0.7 . 0.3)) Slur c''^( es'' d'' f'' es'' g'' f'' a'' bes''4) r |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.36))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.12))
%}
  \euterpes-bars "68.26 120.31" \euterpes-places "10.22 13.93 17.58 21.06 24.65 28.36 31.79 35.5 38.98 42.63 46.29 49.99 53.42 57.07 60.78 64.43 | 70.77 74.31 77.9 81.44 84.81 88.4 91.83 95.14 98.79 102.27 106.04 109.41 112.6 117.03"
  \once \override Beam.positions = #'(0.7 . 0.2) \shape #'((-0.3 . -0.3) (-4.1 . -0.5) (2.0 . 1.1) (0.2 . -0.4)) Slur bes''16^( g'' a'' f'' g'' es'' f'' d'' es'' c'' d'' bes' \once \override Beam.positions = #'(-0.3 . -0.9) c'' a'
  % facsimile only: begin
  _\tweak extra-offset #'(0.93 . -7.43) -\markup \fontsize #-2.1 "Z. 2761"
  % facsimile only: end
  bes' g') |
  \shape #'((-0.2 . -0.1) (-2.6 . 0.1) (3.1 . 0.2) (-0.2 . -0.1)) Slur a'^( f' g' es' f' d' es' c' d' bes c' a bes8) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
