\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 5 of this edition (Jul. Heinr. Zimmermann, 1898), pages 4 to 5 of the scan.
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
  right-margin = 9.91\mm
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
  \translate #'(45.42 . -69.26) \fontsize #3.73 \concat { \bold "F-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.42 . -10.48) \fontsize #3.73 \concat { \bold "F-dur." }
%}
% facsimile only: begin
  \translate #'(59.80 . -69.26) \fontsize #0.49 \concat { \bold "(Fa-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.80 . -10.48) \fontsize #0.49 \concat { \bold "(Fa-majeur.)" }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.9)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.80))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.02))
%}
  \euterpes-bars "120.23" \euterpes-places "9.21 15.12 21.49 27.4 32.86 39.22 44.63 50.94 56.9 62.99 68.44 74.41 80.72 86.58 92.49 98.35 103.63 109.66 115.4"
  \clef treble \key f \major \once \omit Staff.TimeSignature \time 19/1 f1^\tweak extra-offset #'(-7.74 . -0.31) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . -0.03) \espressivo^\tweak extra-offset #'(-0.11 . -0.23) \fermata a1_\tweak font-size #4.2 -\tweak extra-offset #'(0.34 . 0.88) \espressivo^\tweak extra-offset #'(0.23 . -0.17) \fermata c'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . 1.91) \espressivo^\tweak extra-offset #'(-0.11 . -0.23) \fermata f'1_\tweak extra-offset #'(-0.24 . 0.47) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.23 . -0.09) \fermata a'1^\tweak extra-offset #'(0.23 . 0.12) \fermata c''1^\tweak extra-offset #'(-0.11 . -0.12) \fermata f''1^\tweak extra-offset #'(0.00 . 0.00) \fermata a''1^\tweak extra-offset #'(-0.11 . -0.09) \fermata g''1^\tweak extra-offset #'(-0.28 . 0.06) \fermata e''1^\tweak extra-offset #'(-0.40 . -0.00) \fermata c''1^\tweak extra-offset #'(0.11 . -0.12) \fermata bes'1^\tweak extra-offset #'(0.06 . -0.11) \fermata g'1^\tweak extra-offset #'(-0.23 . -0.00) \fermata e'1^\tweak extra-offset #'(-0.34 . 0.00) \fermata c'1^\tweak extra-offset #'(-0.34 . -0.06) \fermata bes1^\tweak extra-offset #'(-0.28 . -0.23) \fermata g1^\tweak extra-offset #'(0.00 . -0.23) \fermata e1^\tweak extra-offset #'(-0.45 . -0.23) \fermata f1^\tweak extra-offset #'(-0.45 . -0.11) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.89))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.11))
%}
  \euterpes-bars "37.12 64.98 92.83 121.03" \euterpes-places "10.63 13.19 14.89 16.71 18.36 19.84 21.6 23.31 24.96 26.83 28.42 30.13 31.66 33.31 35.19 | 38.66 41.27 42.98 44.57 46.27 47.98 49.57 51.16 52.81 54.63 56.22 57.93 59.52 61.34 62.99 | 66.62 69.13 70.83 72.42 74.13 75.83 77.48 79.13 80.84 82.6 84.13 86.01 87.54 89.08 90.79 | 94.54 97.1 98.8 100.51 102.04 103.63 105.39 107.21 108.98 110.68 112.27 114.04 115.63 117.39 119.27"
  \time 4/4 \once \override Beam.positions = #'(1.9 . 2.6) f8^\tweak extra-offset #'(-9.30 . -0.10) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.4 . 0.2) (0.4 . -0.4) (1.0 . 0.4) (-0.3 . -0.4)) Slur g16^( a bes c' d' e' \once \override Beam.positions = #'(-1.4 . -2.3) f' e' d' c' bes a g f |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.8) g8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 0.14) \breathe \shape #'((-0.1 . -0.2) (-2.5 . 0.3) (1.5 . 1.2) (0.3 . -1.0)) Slur a16^( bes] \stemNeutral c' d' e' f' g' f' e' d' \stemDown \once \override Beam.positions = #'(-2.7 . -4.0) c' bes a g |
  \once \override Beam.positions = #'(-3.2 . -2.5) a8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.82) \breathe \shape #'((0.1 . -0.1) (0.4 . 1.1) (0.0 . 1.3) (0.3 . 0.4)) Slur bes16^( c'] \stemNeutral d' e' f' g' \once \override Beam.positions = #'(-0.5 . -1.5) a' g' f' e' \once \override Beam.positions = #'(-2.1 . -3.1) d' c' bes a |
  \stemDown \once \override Beam.positions = #'(-3.1 . -2.3) bes8)[  \once \override BreathingSign.extra-offset = #'(-0.85 . -0.65) \breathe \shape #'(((-0.4 . -0.1) (-0.3 . 0.5) (-0.4 . 0.7) (-0.2 . 1.8)) ((1.3 . -0.2) (1.2 . -0.5) (-0.2 . -0.1) (-0.1 . -0.3))) Slur c'16^( d'] \stemNeutral e' f' g' a' \once \override Beam.positions = #'(-0.0 . -1.2) bes' a' g' f' e' d' c' bes |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.72))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.94))
%}
  \euterpes-bars "35.87 64.29 91.47 120.89" \euterpes-places "8.87 11.65 13.47 15.18 16.88 18.59 20.35 22.11 23.93 25.58 27.34 29.05 30.81 32.52 34.34 | 37.52 40.25 42.01 43.72 45.48 47.18 48.89 50.71 52.36 54 55.88 57.59 59.35 61.11 62.76 | 66.17 68.61 70.26 71.74 73.33 74.81 76.35 78.16 79.93 81.63 83.17 84.82 86.52 88.11 89.88 | 93.23 96.01 97.78 99.6 101.36 103.12 104.88 106.59 108.46 110.34 111.99 113.86 115.63 117.45 119.15"
  \stemDown \once \override Beam.positions = #'(-2.9 . -1.9) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.57) \breathe \shape #'((-0.2 . -0.1) (0.1 . 1.4) (0.9 . 0.1) (-0.4 . 0.3)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.4 . -0.2) f' g' a' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' a' g' \once \override Beam.positions = #'(-1.3 . -2.5) f' e' d' c' |
  \stemDown \once \override Beam.positions = #'(-2.0 . -1.3) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . -0.57) \breathe \shape #'((-0.1 . 0.0) (0.2 . 1.3) (1.5 . 0.2) (0.3 . 0.2)) Slur e'16^( f'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.1) g' a' bes' c'' \once \override Beam.positions = #'(0.2 . -0.5) d'' c'' bes' a' g' f' e' d' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -1.1) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . 0.00) \breathe \shape #'((-0.4 . -0.1) (1.6 . 1.9) (3.1 . -1.2) (0.1 . 0.1)) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.9 . -0.0) a' bes' c'' d'' \once \override Beam.positions = #'(0.2 . -0.5) e'' d'' c'' bes' a' g' f' e' |
  \stemDown \once \override Beam.positions = #'(-1.0 . -0.5) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.17) \breathe \shape #'(((-0.0 . 0.2) (1.8 . 1.9) (2.0 . -0.7) (-0.2 . 0.6)) ((1.6 . -0.1) (1.2 . -0.3) (0.4 . -0.3) (0.1 . -0.1))) Slur g'16^( a'] \stemNeutral bes' c'' d'' e'' \once \override Beam.positions = #'(0.6 . -0.1) f'' e'' d'' c'' \once \override Beam.positions = #'(-0.4 . -1.2) bes' a' g' f' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.89))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.11))
%}
  \euterpes-bars "36.04 64.46 91.64 121.08" \euterpes-places "8.98 11.71 13.53 15.29 17.05 18.76 20.52 22.23 24.16 25.81 27.51 29.22 30.87 32.69 34.45 | 37.69 40.42 42.24 44 45.71 47.35 49.06 50.88 52.64 54.35 56.11 57.76 59.52 61.4 63.04 | 66.28 68.84 70.49 72.03 73.5 75.04 76.69 78.45 80.15 81.92 83.39 84.93 86.58 88.28 89.99 | 93.46 96.07 97.83 99.77 101.47 103.23 105 106.82 108.64 110.51 112.27 114.04 115.8 117.5 119.27"
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.3) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . 0.96) \breathe \shape #'((-0.3 . -0.1) (-1.5 . 0.2) (0.0 . 1.1) (0.4 . 0.1)) Slur a'16^( bes'] \stemNeutral c'' d'' e'' f'' \once \override Beam.positions = #'(0.7 . 0.0) g'' f'' e'' d'' \once \override Beam.positions = #'(-0.2 . -0.9) c'' bes' a' g' |
  \stemDown \once \override Beam.positions = #'(-0.2 . 0.1) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 1.25) \breathe \shape #'((-0.1 . 0.1) (1.9 . 1.7) (2.3 . -0.9) (0.2 . 0.1)) Slur bes'16^( c''] \stemNeutral \once \override Beam.positions = #'(0.3 . 0.9) d'' e'' f'' g'' \once \override Beam.positions = #'(0.8 . 0.3) a'' g'' f'' e'' d'' c'' bes' a' |
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.3) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.63 . 1.08) \breathe \shape #'((-0.1 . -0.0) (-0.1 . 0.1) (-2.1 . 0.8) (-0.0 . 0.1)) Slur a'16^( bes'] \stemNeutral c'' d'' e'' f'' \once \override Beam.positions = #'(0.7 . 0.2) g'' f'' e'' d'' c'' bes' a' g' |
  \stemDown \once \override Beam.positions = #'(-1.3 . -0.8) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 0.40) \breathe \shape #'(((-0.1 . 0.0) (1.7 . 1.1) (-0.5 . 0.3) (-0.3 . 0.8)) ((1.6 . -0.0) (1.2 . -0.4) (0.2 . -0.2) (0.0 . -0.1))) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.5 . 0.1) bes' c'' d'' e'' f'' e'' d'' c'' \once \override Beam.positions = #'(-0.5 . -1.2) bes' a' g' f' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.03))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.25))
%}
  \euterpes-bars "46.5 84.25 121.06" \euterpes-places "9.1 12.39 14.72 17.34 19.78 22 24.56 26.83 29.28 31.89 34.39 36.72 39.11 41.38 43.89 | 48.66 51.96 54.18 56.56 59.06 61.45 63.67 65.94 68.22 70.43 72.76 75.1 77.26 79.64 81.8 | 86.52 89.7 92.09 94.37 96.53 98.8 101.13 103.35 105.68 108.07 110.28 112.33 114.55 116.59 118.81"
  \stemDown \once \override Beam.positions = #'(-2.0 . -1.1) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . -0.06) \breathe \shape #'((-0.6 . -0.4) (0.7 . 1.9) (0.8 . -0.1) (0.1 . 0.1)) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.7 . 0.2) a' bes' c'' d'' \once \override Beam.positions = #'(0.3 . -0.5) e'' d'' c'' bes' a' g' f' e' |
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.2) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.57) \breathe \shape #'((-0.2 . -0.3) (-1.4 . 0.5) (-1.9 . 0.4) (-0.7 . 1.1)) Slur e'16^( f'] \stemNeutral \once \override Beam.positions = #'(-0.9 . 0.2) g' a' bes' c'' \once \override Beam.positions = #'(0.2 . -0.8) d'' c'' bes' a' g' f' e' d' |
  \stemDown \once \override Beam.positions = #'(-2.6 . -1.6) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . -0.63) \breathe \shape #'(((-0.6 . -0.6) (2.4 . 1.9) (2.9 . -1.0) (-0.3 . 1.2)) ((1.4 . 0.1) (1.0 . -0.3) (0.6 . -0.3) (-0.2 . -0.2))) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.2) f' g' a' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' a' g' \once \override Beam.positions = #'(-1.4 . -2.4) f' e' d' c' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.03))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.25))
%}
  \euterpes-bars "41.67 76.57 110.23 120.23" \euterpes-places "8.93 12.11 14.27 16.43 18.48 20.86 22.85 24.73 26.83 29.05 31.04 33.31 35.42 37.52 39.51 | 43.94 47.07 49.17 51.33 53.27 55.43 57.53 59.58 61.74 64.01 66.11 68.1 70.21 72.31 74.3 | 78.51 81.8 83.79 85.9 88.06 90.16 92.32 94.25 96.19 98.18 100.28 102.44 104.49 106.25 108.41 | 112.5 116.76"
  \stemDown \once \override Beam.positions = #'(-3.1 . -2.2) bes8)[  \once \override BreathingSign.extra-offset = #'(-0.28 . -0.76) \breathe \shape #'((-0.3 . -0.0) (0.4 . 0.9) (-1.4 . 0.7) (-0.4 . 0.7)) Slur c'16^( d'] \stemNeutral e' f' g' a' bes' a' g' f' \once \override Beam.positions = #'(-1.5 . -2.7) e' d' c' bes |
  \stemDown \once \override Beam.positions = #'(-3.6 . -2.6) a8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.76) \breathe \shape #'((-0.2 . -0.6) (0.7 . 1.6) (0.7 . -0.7) (-0.5 . -2.7)) Slur bes16^( c'] \stemNeutral \once \override Beam.positions = #'(-2.2 . -1.0) d' e' f' g' \once \override Beam.positions = #'(-0.2 . -1.8) a' g' f' e' \once \override Beam.positions = #'(-2.2 . -3.5) d' c' bes a |
  \stemUp \once \override Beam.positions = #'(2.0 . 2.9) g8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.48) \breathe \shape #'((-0.4 . -0.7) (-2.9 . -1.0) (-3.2 . 1.6) (-0.1 . -0.7)) Slur a16^( bes] \stemNeutral \once \override Beam.positions = #'(-2.6 . -1.5) c' d' e' f' g' f' e' d' \stemDown \once \override Beam.positions = #'(-2.7 . -3.9) c' bes a g |
  \stemNeutral f2) r \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.02))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.24))
%}
  \euterpes-bars "43.03 75.73 86.92 119.62" \euterpes-places "10.18 12.39 14.44 16.49 18.82 20.75 22.91 25.01 26.95 29.05 31.32 33.31 35.36 37.41 39.4 41.33 | 44.91 46.79 48.72 50.59 52.47 54.57 56.45 58.15 60.2 62.13 64.01 65.89 67.93 69.87 71.68 73.79 | 79.3 83.5 | 90.16 91.92 93.85 95.73 97.44 99.14 100.9 102.72 104.83 106.59 108.41 110.23 112.22 114.15 115.97 118.01"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.4 . -2.8) \shape #'((-0.1 . 0.0) (0.6 . 0.8) (0.3 . -0.3) (0.1 . -0.1)) Slur f16^\tweak extra-offset #'(-8.91 . 1.38) -\markup \fontsize #0.0 \bold "Accorde." ^( a^\tweak extra-offset #'(-0.37 . -0.70) -\markup \fontsize #-0.2 "4 mal." c' f') \once \override Beam.positions = #'(-3.4 . -1.9) \shape #'((-0.3 . -0.4) (0.4 . 0.7) (0.4 . -0.2) (0.2 . -0.1)) Slur a^( c' f' a') \shape #'((0.1 . -0.0) (0.7 . 0.6) (-0.1 . -0.3) (0.1 . -0.1)) Slur c'^( f' a' c'') \once \override Beam.positions = #'(-1.1 . -0.0) \shape #'((-0.2 . -0.2) (0.4 . 0.6) (0.3 . -0.3) (-0.0 . -0.2)) Slur f'^( a' c'' f'') |
  \once \override Beam.positions = #'(0.1 . -0.3) \shape #'((-0.0 . -0.1) (-0.4 . -0.4) (-1.1 . 0.9) (-0.0 . 0.2)) Slur a''16^( f'' c'' a') \shape #'((0.4 . -0.1) (-0.1 . -0.5) (-0.9 . 0.7) (0.1 . 0.1)) Slur f''^( c'' a' f') \once \override Beam.positions = #'(-0.7 . -2.7) \shape #'((0.4 . -0.2) (-0.6 . -0.5) (-1.0 . 0.8) (-0.1 . 0.4)) Slur c''^( a' f' c') \once \override Beam.positions = #'(-1.1 . -3.4) \shape #'((0.2 . -0.1) (-0.2 . -0.3) (-0.6 . 0.4) (-0.0 . -0.1)) Slur a'^( f' c' a) |
  }
  f2 r |
  \repeat volta 2 { \once \override Beam.positions = #'(-4.1 . -2.2) \shape #'((-0.1 . 0.0) (-0.1 . -0.7) (-0.4 . -0.1) (-0.1 . 0.0)) Slur f16^\tweak extra-offset #'(-0.38 . -0.68) -\markup \fontsize #-0.2 "4 mal." ^( a c' f' \once \override Beam.positions = #'(-1.2 . 0.4) a' c'' f'' a'') \once \override Beam.positions = #'(-0.0 . -1.2) \shape #'((0.1 . 0.1) (0.8 . -0.5) (-0.2 . 0.2) (0.3 . -0.0)) Slur f''^( c'' a' f' \once \override Beam.positions = #'(-1.8 . -3.1) a' f' c' a) |
  }
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.01))
%}
  \euterpes-bars "16.77 58.96 71.17 106.82 120.12" \euterpes-places "10.01 13.18 | 20.75 22.85 24.84 28.08 31.15 33.14 35.19 38.43 41.33 43.54 45.88 47.87 50.99 52.92 55.14 57.13 | 63.67 67.93 | 74.64 77.43 79.47 81.41 83.22 86.12 88 90.05 91.75 93.8 95.79 97.66 99.65 101.53 103.46 105.34 | 110.45 113.64 116.65"
  f2 r^\tweak extra-offset #'(-0.06 . -0.23) \fermata |
  \repeat volta 2 { \shape #'((-0.5 . -0.0) (0.2 . 1.6) (-0.0 . 0.7) (0.3 . 0.6)) Slur fis16^( a c' es' \once \override Beam.positions = #'(-2.0 . -0.2) fis' a' c'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) es'') \once \override Beam.positions = #'(0.2 . -0.9) \shape #'((-0.2 . 0.2) (-0.3 . 0.3) (-0.4 . 0.8) (0.1 . 0.0)) Slur fis''^( es'' c'' a' \once \override Beam.positions = #'(-1.9 . -3.1) fis'! es' c' a
  % facsimile only: begin
  _\tweak extra-offset #'(0.88 . -5.34) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ) |
  }
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis2 r^\tweak extra-offset #'(-0.11 . -0.06) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(-3.6 . -1.9) \shape #'((-0.3 . -0.1) (-0.9 . -0.2) (0.0 . 0.4) (-0.0 . -0.0)) Slur g16^\tweak extra-offset #'(-0.66 . -0.46) -\markup \fontsize #-0.2 "4 mal." ^( bes! c' e' \once \override Beam.positions = #'(-1.4 . 0.2) g' bes'! c'' e'') \once \override Beam.positions = #'(0.9 . -0.5) \shape #'((-0.2 . -0.0) (-2.4 . -0.2) (-2.7 . 2.0) (-0.3 . -0.1)) Slur g''^( e'' c'' bes' \once \override Beam.positions = #'(-1.3 . -2.8) g' e' c' bes) |
  }
  \shape #'((0.3 . 0.8) (0.0 . 0.7) (0.4 . 0.1) (0.1 . -0.1)) Slur g4^( c') f2^\tweak extra-offset #'(-0.17 . -0.34) \fermata \bar "|." |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.94))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.26))
%}
  \euterpes-bars "35.82 60.24 86.54 112.83 119.75" \euterpes-places "10.26 11.96 13.6 15.19 16.72 18.42 19.89 21.59 23.12 24.82 26.35 27.94 29.47 31.06 32.7 34.29 | 37.46 39.05 40.58 42.05 43.86 45.45 46.87 48.57 50.04 51.68 53.16 54.8 56.5 58.81 | 61.77 63.36 65.06 66.42 68.12 69.59 71.35 72.65 74.35 75.94 77.7 79 80.7 82.06 83.76 85.35 | 88.29 89.65 91.3 92.83 94.53 95.83 97.53 99.12 100.65 102.12 103.71 105.18 106.88 108.3 110.05 111.41 | 114.42 117.48"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \once \override Beam.positions = #'(2.5 . 2.9) \shape #'((0.4 . -0.3) (0.4 . -0.9) (0.1 . -0.7) (-0.0 . -0.2)) Slur f16^\tweak extra-offset #'(-9.05 . -1.14) -\markup \fontsize #-0.4 \bold "Terzen." ^( a g bes a c' bes d' c' e' d' f' e' g' f' a') |
  \once \override Beam.positions = #'(-0.9 . -0.3) \shape #'((-0.2 . -0.3) (-0.1 . 1.0) (1.9 . -0.5) (0.1 . -0.1)) Slur g'^( bes' a' c'' \once \override Beam.positions = #'(-0.3 . 0.0) bes' d'' c'' e'' d'' f'' e'' g'') f''8^\tweak extra-offset #'(-0.06 . -0.14) \fermata r |
  \shape #'((0.6 . 0.2) (1.8 . -0.2) (-0.3 . 0.8) (0.2 . 0.0)) Slur g''16^( e'' f'' d'' \once \override Beam.positions = #'(-0.1 . -0.8) e'' c'' d'' bes' \once \override Beam.positions = #'(-0.8 . -1.1) c'' a' bes' g' a' f' g' e') |
  \once \override Beam.positions = #'(-1.8 . -2.5) \shape #'((-0.1 . -0.2) (-0.0 . 1.4) (-0.5 . 1.4) (0.1 . -1.4)) Slur f'16^( d' e' c' d' bes c' a \once \override Beam.positions = #'(3.0 . 2.2) bes g a f g d e c |
  f2) r
  % facsimile only: begin
  ^\tweak extra-offset #'(2.49 . 5.67) -\markup \fontsize #-0.2 \bold "7"
  % facsimile only: end
  \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
