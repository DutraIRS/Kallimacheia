\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 18 of this edition (Jul. Heinr. Zimmermann, 1898), page 12 of the scan.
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
  right-margin = 10.15\mm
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
  \translate #'(45.45 . -117.83) \fontsize #3.80 \concat { \bold "F-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.45 . -10.48) \fontsize #3.80 \concat { \bold "F-moll." }
%}
% facsimile only: begin
  \translate #'(60.70 . -117.83) \fontsize #0.81 \concat { \bold "(Fa-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.70 . -10.48) \fontsize #0.81 \concat { \bold "(Fa-mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.59)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.18)
  \override Staff.KeySignature.padding = #0.19
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.61))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.26))
%}
  \euterpes-bars "120.2" \euterpes-places "13.14 18.49 24.01 29.7 35.1 41.3 46.14 52.28 57.74 63.77 69.63 74.86 80.89 86.98 92.44 97.96 103.65 110.65 114.91"
  \clef treble \key f \minor \once \omit Staff.TimeSignature \time 19/1 f1^\tweak extra-offset #'(-11.67 . -0.09) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.09 . -0.26) \espressivo^\tweak extra-offset #'(-0.23 . -0.06) \fermata as1_\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . 0.84) \espressivo^\tweak extra-offset #'(-0.06 . -0.12) \fermata c'1_\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . 1.76) \espressivo^\tweak extra-offset #'(0.17 . -0.12) \fermata f'1_\tweak extra-offset #'(0.27 . 0.36) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.23 . 0.03) \fermata as'1^\tweak extra-offset #'(0.40 . 0.00) \fermata c''1^\tweak extra-offset #'(-0.11 . -0.06) \fermata f''1^\tweak extra-offset #'(0.23 . 0.06) \fermata as''1^\tweak extra-offset #'(-0.17 . 0.09) \fermata g''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata e''1^\tweak extra-offset #'(0.29 . -0.66) \fermata c''1^\tweak extra-offset #'(-0.34 . 0.06) \fermata bes'1^\tweak extra-offset #'(0.17 . -0.09) \fermata g'1^\tweak extra-offset #'(-0.31 . 0.12) \fermata e'1^\tweak extra-offset #'(0.17 . -0.58) \fermata c'1^\tweak extra-offset #'(0.12 . -0.12) \fermata bes1^\tweak extra-offset #'(0.06 . 0.00) \fermata g1^\tweak extra-offset #'(-0.00 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.40 . 0.00) e1^\tweak extra-offset #'(-0.34 . -0.17) \fermata f1^\tweak extra-offset #'(0.74 . -0.06) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.08))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.73))
%}
  \euterpes-bars "49.83 86.47 120.94" \euterpes-places "14.34 17.41 19.46 21.56 23.49 26.68 29.92 31.74 33.79 35.73 37.66 39.76 42.72 45.79 47.67 | 51.37 54.27 57.06 58.94 60.76 62.86 64.8 66.45 69.46 72.36 74.01 76.17 77.88 79.81 81.63 84.65 | 88.35 91.13 93.13 94.89 96.77 99.72 102.51 104.33 106.21 107.97 110.08 111.9 114.74 117.42 119.18"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 f8^\tweak extra-offset #'(-13.01 . -1.81) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.0 . -0.4) (-2.1 . -1.4) (-0.2 . -0.4) (0.1 . -0.0)) Slur g16^( as bes c' d' e' \once \override Beam.positions = #'(-1.8 . -0.9) f' g' as' bes' \once \override Beam.positions = #'(-0.8 . 0.2) c'' d'' e'' f'') |
  \once \override Beam.positions = #'(0.1 . -0.8) \shape #'((-0.1 . 0.2) (-3.9 . 0.4) (-1.8 . 2.6) (-0.0 . 0.1)) Slur f''16^( es''! des''! c'' \once \override Beam.positions = #'(-1.0 . -1.8) bes' as' g' f' es'! des'! c' bes \once \override Beam.positions = #'(2.7 . 1.5) as g f \once \override Accidental.extra-offset = #'(-0.23 . 0.00) e |
  f8) \shape #'((-0.1 . -0.2) (-1.0 . -0.1) (1.2 . 0.2) (-0.3 . -0.2)) Slur g16^( as bes c' des'! e' \once \override Beam.positions = #'(-1.7 . -0.9) f' g' as' bes' \once \override Beam.positions = #'(-0.8 . 0.2) c'' des''! e'' f'') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.93))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.58))
%}
  \euterpes-bars "44.2 75.38 108.88 120.26" \euterpes-places "12.69 15.36 17.98 19.8 21.39 22.98 24.75 26.34 28.96 31.63 33.11 34.76 36.58 38.29 39.88 42.44 | 45.79 48.41 50.06 51.77 53.47 56.21 58.65 60.19 61.89 63.6 65.14 66.73 69.46 71.91 73.61 | 76.86 79.47 82.03 83.57 85.33 86.92 88.57 90.22 93.13 95.8 97.39 99.1 100.86 102.51 104.16 107.29 | 111.05 114.26 117.36"
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((-0.3 . -0.2) (-4.1 . 0.4) (2.4 . 1.4) (0.6 . 0.0)) Slur f''16^( e'' des''! c'' \once \override Beam.positions = #'(-0.9 . -1.4) bes' as' g' f' e' des'! c' bes \once \override Beam.positions = #'(2.7 . 1.0) as g f e |
  \once \override Beam.positions = #'(1.8 . 2.7) f8) \shape #'((-0.2 . -0.2) (0.4 . 0.1) (1.6 . -0.1) (-0.0 . 0.1)) Slur g16^( as \once \override Beam.positions = #'(-3.1 . -2.1) bes c' d' e' \once \override Beam.positions = #'(-1.9 . -1.1) f' g' as' bes' \once \override Beam.positions = #'(-1.0 . 0.0) c'' \once \override Accidental.extra-offset = #'(-0.28 . -0.11) d'' e'' f'') |
  \once \override Beam.positions = #'(0.0 . -0.8) \shape #'((-0.3 . -0.5) (-4.1 . 0.1) (0.9 . 2.5) (0.6 . -0.7)) Slur f''16^( es''! des''! c'' \once \override Beam.positions = #'(-1.1 . -1.9) bes' as' g' f' es'! des'! c' bes \once \override Beam.positions = #'(2.7 . 1.1) as g f \once \override Accidental.extra-offset = #'(-0.23 . 0.00) e |
  f4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.10))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.75))
%}
  \euterpes-bars "40.85 68.33 81.35 109.97 120.38" \euterpes-places "14.68 16.33 17.92 19.68 21.28 22.76 24.4 26.11 27.53 29.24 31 32.71 34.13 35.84 37.38 39.2 | 42.32 44.03 45.51 47.16 48.64 50.46 52.17 53.59 55.35 57.06 58.42 60.07 61.78 63.37 64.85 66.62 | 72.13 75.29 78.33 | 84.48 86.07 87.78 89.2 90.79 92.44 94.15 95.8 97.34 98.87 100.52 102.11 103.76 105.53 107.01 108.83 | 113.15 115.91 118.21"
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.2 . -2.7) \shape #'((-0.3 . -0.3) (0.4 . 0.4) (0.1 . -0.3) (0.3 . -0.0)) Slur f16^\tweak extra-offset #'(-2.43 . 1.49) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-13.35 . -0.56) -\markup \fontsize #0.0 \bold "Accorde."  ^( as c' f') \shape #'((-0.3 . -0.1) (0.4 . 0.6) (0.6 . -0.1) (0.3 . 0.1)) Slur as^( c' f' as') \once \override Beam.positions = #'(-2.7 . -1.4) \shape #'((-0.1 . -0.1) (0.6 . 0.5) (0.6 . -0.3) (0.2 . -0.0)) Slur c'^( f' as' c'') \once \override Beam.positions = #'(-1.1 . -0.0) \shape #'((-0.3 . -0.3) (0.4 . 0.5) (0.5 . -0.2) (0.2 . -0.1)) Slur f'^( as' c'' f'') |
  \shape #'((0.4 . -0.1) (-0.1 . -0.3) (-0.5 . 0.4) (0.6 . -0.0)) Slur as''16^( f'' c'' as') \shape #'((-0.2 . 0.2) (-0.5 . -0.1) (-0.8 . 1.1) (0.4 . -0.1)) Slur f''^( c'' as' f') \once \override Beam.positions = #'(-0.9 . -2.4) \shape #'((-0.2 . 0.1) (-0.5 . -0.2) (-0.7 . 1.1) (0.5 . -0.2)) Slur c''^( as' f'
  % facsimile only: begin
  _\tweak extra-offset #'(0.08 . -3.43) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  c') \once \override Beam.positions = #'(-1.0 . -3.1) \shape #'((-0.1 . -0.0) (-0.4 . -0.3) (-0.7 . 0.9) (0.5 . -0.2)) Slur as'^( f' c' as) |
  }
  f4 r r2 |
  \repeat volta 2 { \shape #'((-0.3 . -0.2) (0.5 . 1.7) (1.5 . -0.2) (-0.2 . -0.5)) Slur f16^\tweak extra-offset #'(-0.72 . -0.22) -\markup \fontsize #-0.2 "4 mal." ^( as c' f' \once \override Beam.positions = #'(-0.5 . 0.8) as' c'' f'' as'') \once \override Beam.positions = #'(0.6 . -0.3) \shape #'((-0.2 . -0.2) (0.0 . 0.0) (-0.7 . 1.5) (-0.3 . 0.4)) Slur as''^( f'' c'' as' \once \override Beam.positions = #'(-3.3 . -3.4) f' c' as c') |
  }
  f4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
