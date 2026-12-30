\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 14 of this edition (Jul. Heinr. Zimmermann, 1898), page 10 of the scan.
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
  right-margin = 11.05\mm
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
  \translate #'(45.22 . -72.02) \fontsize #3.94 \concat { \bold "C-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.22 . -10.48) \fontsize #3.94 \concat { \bold "C-moll." }
%}
% facsimile only: begin
  \translate #'(60.03 . -72.02) \fontsize #0.15 \concat { \bold "(Do-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.03 . -10.48) \fontsize #0.15 \concat { \bold "(Do-mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.46)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.22)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.49))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.94))
%}
  \euterpes-bars "119.44" \euterpes-places "11.69 17.14 22.58 27.8 33.08 38.58 43.24 48.97 54.19 59.52 64.91 71.09 76.66 81.88 87.44 93.62 99.07 104.17 109.62 114.84"
  \clef treble \key c \minor \once \omit Staff.TimeSignature \time 20/1 c1^\tweak extra-offset #'(-10.22 . 0.29) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.03 . -0.20) \espressivo^\tweak extra-offset #'(-0.23 . -0.17) \fermata es1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . -0.23) \espressivo^\tweak extra-offset #'(-0.23 . -0.23) \fermata g1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 0.00) \espressivo^\tweak extra-offset #'(-0.40 . -0.12) \fermata c'1_\tweak extra-offset #'(-0.23 . 0.38) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.17) \fermata es'1^\tweak extra-offset #'(-0.28 . -0.17) \fermata g'1^\tweak extra-offset #'(-0.23 . -0.00) \fermata c''1^\tweak extra-offset #'(0.20 . -0.00) \fermata es''1^\tweak extra-offset #'(-0.23 . 0.06) \fermata g''1^\tweak extra-offset #'(0.00 . -0.06) \fermata f''1^\tweak extra-offset #'(0.17 . -0.09) \fermata d''1^\tweak extra-offset #'(0.11 . -0.20) \fermata b'1^\tweak extra-offset #'(0.06 . -0.69) \fermata g'1^\tweak extra-offset #'(-0.14 . -0.06) \fermata f'1^\tweak extra-offset #'(-0.23 . 0.09) \fermata d'1^\tweak extra-offset #'(-0.34 . -0.12) \fermata \once \override Accidental.extra-offset = #'(-0.45 . 0.00) b1^\tweak extra-offset #'(-0.34 . -0.12) \fermata g1^\tweak extra-offset #'(-0.40 . -0.12) \fermata f1^\tweak extra-offset #'(-0.23 . -0.06) \fermata d1^\tweak extra-offset #'(-0.23 . -0.17) \fermata c1^\tweak extra-offset #'(-0.34 . 0.00) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.70))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.14))
%}
  \euterpes-bars "39.83 65.87 93.39 120.43" \euterpes-places "13.28 15.49 17.02 18.44 19.92 22.3 24.8 26.27 27.52 28.82 30.36 31.77 34.38 36.65 38.19 | 41.14 43.69 46.13 47.55 49.02 50.5 51.8 53.22 54.7 56.12 57.59 58.9 60.31 61.79 63.09 64.57 | 67.69 69.9 71.32 72.8 74.1 76.71 79.21 80.68 81.99 83.29 84.66 86.13 88.34 90.67 92.2 | 94.76 97.31 99.69 101.11 102.47 103.78 105.14 106.39 108.6 110.93 112.29 113.65 114.9 116.15 117.56 119.15"
  \time 4/4 \once \override Beam.positions = #'(0.9 . 1.5) c8^\tweak extra-offset #'(-12.01 . -0.48) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.3 . 0.2) (2.1 . 0.5) (1.8 . -0.0) (0.1 . 0.1)) Slur d16^( es \once \override Beam.positions = #'(2.0 . 3.1) f g a b c' d' es' f' \once \override Beam.positions = #'(-1.4 . 0.1) g' a' b' c'') |
  \once \override Beam.positions = #'(0.2 . -1.2) \shape #'((-0.4 . -0.1) (-0.3 . 0.6) (-1.4 . -0.1) (-0.9 . -1.4)) Slur c''16^( bes'! as'! g' f' es' d' c' bes as g f \once \override Beam.positions = #'(1.8 . 1.8) es d f es |
  \once \override Beam.positions = #'(0.8 . 1.4) c8) \shape #'((-0.2 . -0.4) (0.1 . -0.1) (0.1 . -0.2) (-0.3 . -0.2)) Slur d16^( es \once \override Beam.positions = #'(1.8 . 3.0) f g as! b \once \override Beam.positions = #'(-2.7 . -1.6) c' d' es' f' \once \override Beam.positions = #'(-1.3 . 0.2) g' as'! b' c'') |
  \once \override Beam.positions = #'(0.1 . -1.2) \shape #'(((0.0 . -0.1) (-2.5 . -0.7) (-0.7 . 0.1) (-0.3 . -0.4)) ((1.7 . 1.2) (1.2 . 0.7) (0.2 . 0.5) (-0.5 . 0.9))) Slur c''16^( b' as'! g' \once \override Beam.positions = #'(-1.6 . -2.4) f' es' d' c' b as! g f \once \override Beam.positions = #'(1.9 . 1.9) es d f es |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.34))
%}
  \euterpes-bars "44.6 78.3 87.89 120.4" \euterpes-places "11.46 14.24 16.11 17.99 19.86 22.92 25.65 27.46 29.33 31.15 33.14 34.89 37.73 40.74 42.44 | 46.19 49.14 52.14 53.9 55.72 57.59 59.35 61.51 63.04 65.08 66.9 68.83 70.75 72.46 74.39 76.37 | 80 83.04 85.84 | 98.22 99.98 101.79 103.78 105.71 107.63 109.22 111.27 113.25 115.18 117.05 118.87"
  \once \override Beam.positions = #'(0.8 . 1.4) c8) \shape #'((-0.1 . -0.3) (0.7 . 0.1) (3.5 . -0.5) (0.1 . -0.1)) Slur d16^( es \once \override Beam.positions = #'(1.9 . 3.0) f g a b c' d' es' f' \once \override Beam.positions = #'(-1.5 . -0.1) g' a' b' c'') |
  \once \override Beam.positions = #'(0.0 . -1.2) \shape #'((-0.3 . -0.0) (-2.9 . -0.3) (0.3 . 0.0) (-0.4 . -1.7)) Slur c''16^( bes'! as'! g' \once \override Beam.positions = #'(-1.5 . -2.5) f' es' d' c' bes as g f \once \override Beam.positions = #'(1.8 . 1.8) es d f es |
  c4) r r2^\tweak extra-offset #'(4.54 . 1.09) -\markup \fontsize #-0.0 \bold "Accorde." |
  \key c \minor \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 3/4 \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 3.4) \shape #'((-0.0 . 0.2) (-0.4 . 0.2) (-0.5 . -0.2) (0.1 . 0.1)) Slur c16_( es^\tweak extra-offset #'(1.27 . 0.67) -\markup \fontsize #-0.3 "4 mal." g c') \once \override Beam.positions = #'(2.5 . 4.2) \shape #'((-0.1 . 0.1) (-0.6 . 0.4) (-0.8 . -0.5) (-0.2 . -0.0)) Slur es_( g c' es') \once \override Beam.positions = #'(-4.0 . -2.5) \shape #'((-0.1 . -0.2) (0.0 . -0.1) (-0.2 . -0.4) (-0.1 . -0.1)) Slur g^( c' es' g') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.98))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.35))
%}
  \euterpes-bars "34.33 58.44 76.95 85.56 112.52 119.72" \euterpes-places "11.46 13.33 15.09 17.02 19.01 20.82 22.64 24.68 26.55 28.43 30.36 32.23 | 35.92 37.96 40 41.93 43.97 45.73 47.77 49.53 51.52 53.28 55.21 57.25 | 60.03 61.56 62.98 64.4 65.76 67.29 68.65 70.07 71.61 72.8 74.33 75.63 | 79.95 82.36 84.31 | 90.27 91.86 93.28 94.64 96.17 97.54 98.84 100.26 101.79 103.21 104.57 106.05 107.35 108.83 110.19 111.44 | 114.9 117.26 118.7"
  \once \override Beam.positions = #'(-2.6 . -1.2) \shape #'((-0.1 . -0.0) (0.6 . 0.5) (0.5 . -0.4) (0.1 . -0.2)) Slur c'16^( es' g' c'') \once \override Beam.positions = #'(-1.8 . -0.2) \shape #'((-0.1 . 0.1) (1.0 . 1.2) (0.9 . -0.3) (0.0 . -0.1)) Slur es'^( g' c'' es'') \once \override Beam.positions = #'(-0.9 . 0.4) \shape #'((-0.2 . 0.1) (0.9 . 1.2) (0.8 . -0.2) (0.0 . -0.0)) Slur g'^( c'' es'' g'') |
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((0.6 . -0.0) (0.1 . -0.5) (-0.7 . 0.9) (0.2 . 0.1)) Slur g''16^( es'' c'' g') \once \override Beam.positions = #'(0.0 . -1.6) \shape #'((0.2 . 0.1) (-0.2 . -0.3) (-0.9 . 1.1) (0.2 . 0.2)) Slur es''^( c'' g' es') \once \override Beam.positions = #'(-0.8 . -2.7) \shape #'((0.0 . -0.0) (-0.4 . -0.4) (-1.1 . 1.1) (-0.0 . 0.0)) Slur c''^( g' es' c') |
  \once \override Beam.positions = #'(-2.5 . -4.0) \shape #'((0.4 . -0.2) (-0.1 . -0.5) (-0.8 . 0.5) (-0.4 . 0.5)) Slur g'16^( es' c' g) \shape #'((0.3 . -0.7) (1.2 . -1.4) (0.6 . 0.5) (-0.1 . 0.1)) Slur es'_( c' g es) \once \override Beam.positions = #'(3.6 . 1.3) \shape #'((0.0 . -0.5) (0.7 . -1.2) (0.8 . 0.2) (0.2 . 0.1)) Slur c'_( g es c) |
  }
  \once \omit Staff.TimeSignature \time 4/4 c4 r r2 |
  \time 4/4 \repeat volta 2 { \shape #'((-0.1 . -0.3) (-0.6 . -1.1) (-0.3 . -0.4) (-0.0 . -0.2)) Slur c16^\tweak extra-offset #'(-0.09 . -0.43) -\markup \fontsize #-0.3 "4 mal." ^( es g c' \once \override Beam.positions = #'(-1.5 . 0.0) es' g' c'' es'') \once \override Beam.positions = #'(0.1 . -1.0) \shape #'((0.0 . -0.1) (-1.1 . 0.3) (-1.6 . 2.3) (-0.1 . -0.4)) Slur g''^( es'' c'' g' \stemDown \once \override Beam.positions = #'(-2.9 . -5.0) es' c' g es) |
  }
  \stemNeutral c4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
