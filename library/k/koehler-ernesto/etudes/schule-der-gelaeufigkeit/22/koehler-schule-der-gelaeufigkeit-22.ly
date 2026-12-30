\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 22 of this edition (Jul. Heinr. Zimmermann, 1898), page 15 of the scan.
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
  right-margin = 10.38\mm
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
  \translate #'(44.29 . -114.73) \fontsize #3.61 \concat { \bold "B-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(44.29 . -10.48) \fontsize #3.61 \concat { \bold "B-moll." }
%}
% facsimile only: begin
  \translate #'(59.54 . -114.79) \fontsize #0.81 \concat { \bold "(Si" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.54 . -10.54) \fontsize #0.81 \concat { \bold "(Si" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.4)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.87)
  \override Staff.KeySignature.padding = #0.16
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #1
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.77))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.51))
%}
  \euterpes-bars "119.87" \euterpes-places "13.5 19.51 25.35 30.51 36.18 41.9 47.91 55.12 60.39 65.95 71.84 78.59 84.77 90.56 96.17 103.48 109.32 115.22"
  \clef treble \key bes \minor \once \omit Staff.TimeSignature \time 18/1 bes1^\tweak extra-offset #'(-11.98 . -1.62) -\markup \fontsize #0.0 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . 1.00) \espressivo^\tweak extra-offset #'(-0.17 . -0.17) \fermata des'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . 1.97) \espressivo^\tweak extra-offset #'(-0.23 . -0.14) \fermata f'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 2.94) \espressivo^\tweak extra-offset #'(-0.23 . -0.17) \fermata bes'1_\tweak extra-offset #'(0.27 . 0.31) -\markup \fontsize #0.3 \italic "simile" ^\tweak extra-offset #'(0.17 . -0.17) \fermata des''1^\tweak extra-offset #'(0.11 . -0.20) \fermata f''1^\tweak extra-offset #'(0.17 . -0.14) \fermata bes''1^\tweak extra-offset #'(0.11 . -0.06) \fermata \once \override Accidental.extra-offset = #'(-0.45 . -0.06) a''1^\tweak extra-offset #'(-0.17 . -0.91) \fermata f''1^\tweak extra-offset #'(0.17 . -0.14) \fermata es''1^\tweak extra-offset #'(0.17 . -0.11) \fermata c''1^\tweak extra-offset #'(0.11 . -0.06) \fermata \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a'1^\tweak extra-offset #'(0.17 . -0.91) \fermata f'1^\tweak extra-offset #'(-0.23 . -0.12) \fermata es'1^\tweak extra-offset #'(-0.17 . -0.06) \fermata c'1^\tweak extra-offset #'(0.06 . -0.23) \fermata \once \override Accidental.extra-offset = #'(-0.57 . 0.00) a1^\tweak extra-offset #'(-0.23 . -0.34) \fermata f1^\tweak extra-offset #'(-0.23 . -0.29) \fermata bes1^\tweak extra-offset #'(-0.23 . -0.29) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.97))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.75))
%}
  \euterpes-bars "49.45 87.1 120.81" \euterpes-places "14.69 17.92 19.9 21.94 24.21 26.99 29.43 31.19 33.23 35.33 37.25 39.24 42.47 45.7 47.52 | 51.43 54.27 57.38 59.31 61.18 63.05 65.1 67.08 69.97 72.64 74.68 76.66 78.59 80.35 82.39 85.28 | 89.08 91.97 93.67 96 97.76 100.37 102.75 104.39 106.21 107.91 109.72 111.48 114.26 116.98 119.08"
  \time 4/4 \once \override Beam.positions = #'(-2.9 . -2.2) \shape #'((-0.3 . -0.5) (-3.0 . -1.4) (-0.4 . 0.8) (0.1 . 0.2)) Slur bes8^\tweak extra-offset #'(-13.48 . -2.14) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." ^( c'16 des' es' f' g' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a' \once \override Beam.positions = #'(-1.1 . -0.4) bes' c'' des'' es'' \once \override Beam.positions = #'(-0.2 . 0.9) f'' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a'' bes'') |
  \once \override Beam.positions = #'(0.7 . -0.3) \shape #'((-0.2 . -0.6) (-3.0 . -0.2) (-1.8 . 0.5) (0.3 . -0.2)) Slur bes''16^( as''! ges''! f'' \once \override Beam.positions = #'(-0.7 . -1.2) es'' des'' c'' bes' \once \override Beam.positions = #'(-1.8 . -2.6) as'! ges'! f' es' des' c' bes a |
  \once \override Beam.positions = #'(-3.1 . -2.4) bes8) \shape #'((-0.5 . -0.6) (-2.1 . 0.0) (-1.6 . 1.0) (0.3 . -0.3)) Slur c'16^( des' \once \override Beam.positions = #'(-2.1 . -1.3) es' f' ges'! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) a' \once \override Beam.positions = #'(-1.1 . -0.3) bes' c'' des'' es'' \once \override Beam.positions = #'(-0.2 . 0.8) f'' ges''! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a'' bes'') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.73))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.02))
%}
  \euterpes-bars "45.14 77.34 109.55 119.87" \euterpes-places "12.93 15.48 18.32 19.9 21.77 23.48 25.18 26.76 29.32 32.09 33.8 35.44 37.2 38.9 40.54 43.55 | 46.84 49.5 51.26 52.96 54.66 57.27 59.94 61.64 63.34 65.04 66.68 68.44 71.39 74 75.64 | 78.7 81.14 83.58 84.89 86.42 88.17 89.76 91.41 94.07 96.85 98.32 100.03 101.73 103.6 105.24 107.74 | 111.08 114.23 117.15"
  \once \override Beam.positions = #'(0.8 . -0.2) \shape #'((-0.2 . -0.2) (-3.0 . 0.3) (0.2 . -0.2) (-0.2 . -0.1)) Slur bes''16^( a'' ges''! f'' \once \override Beam.positions = #'(-0.4 . -0.9) es'' des'' c'' bes' \once \override Beam.positions = #'(-1.4 . -2.2) a' ges'! f' es' \once \override Beam.positions = #'(-2.6 . -3.5) des' c' bes a |
  \once \override Beam.positions = #'(-3.0 . -2.4) bes8) \shape #'((-0.1 . -0.3) (-0.7 . 0.6) (0.5 . 0.8) (0.3 . 0.1)) Slur c'16^( des' es' f' g' a' \once \override Beam.positions = #'(-1.0 . -0.3) bes' c'' des'' es'' \once \override Beam.positions = #'(-0.2 . 0.9) f'' g'' a'' bes'') |
  \once \override Beam.positions = #'(0.8 . -0.0) \shape #'((-0.1 . -0.1) (-1.7 . 0.8) (0.5 . 0.5) (0.0 . 0.1)) Slur bes''16^( as''! ges''! f'' \once \override Beam.positions = #'(-0.2 . -1.1) es'' des'' c'' bes' \once \override Beam.positions = #'(-1.5 . -2.1) as'! ges'! f' es' \once \override Beam.positions = #'(-2.6 . -3.3) des' c' bes a |
  bes4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.27))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.99))
%}
  \euterpes-bars "35.16 57.39 70.77 107.8 119.93" \euterpes-places "14.63 16.22 18.03 19.79 21.38 23.08 24.67 26.59 28.3 29.94 31.58 33.4 | 37.08 38.67 40.32 41.96 43.66 45.42 47.18 48.88 50.64 52.22 53.93 55.63 | 60.73 64.39 67.59 | 78.31 80.12 81.88 83.64 86.25 87.95 89.76 91.63 93.5 95.21 96.91 98.95 100.65 102.41 104.16 106.09 | 111.54 114.74 117.37"
  \time 3/4 \repeat volta 2 { \once \override Beam.positions = #'(-3.0 . -1.9) \shape #'((0.2 . 0.6) (0.8 . 0.9) (0.9 . -0.2) (0.0 . -0.2)) Slur bes16^\tweak extra-offset #'(-2.70 . -0.35) -\markup \fontsize #-0.3 "4 mal."^\tweak extra-offset #'(-13.47 . -2.38) -\markup \fontsize #-0.0 \bold "Accorde."  ^( des' f' bes') \shape #'((0.1 . -0.1) (0.6 . 0.9) (0.3 . -0.3) (-0.3 . -0.1)) Slur des'^( f' bes' des'') \once \override Beam.positions = #'(-1.1 . -0.0) \shape #'((0.0 . 0.5) (0.6 . 1.1) (0.9 . -0.2) (0.0 . -0.3)) Slur f'^( bes' des'' f'') |
  \once \override Beam.positions = #'(0.6 . -0.3) \shape #'((0.2 . -0.1) (-0.4 . -0.1) (-0.6 . 0.9) (-0.1 . 0.6)) Slur bes''16^( f'' des'' bes') \shape #'((0.6 . -0.1) (0.3 . -0.1) (-0.3 . 0.1) (-0.2 . 0.6)) Slur f''^( des'' bes' f') \once \override Beam.positions = #'(0.1 . -2.0) \shape #'((0.4 . -0.0) (-0.2 . -0.3) (-0.6 . 0.7) (-0.1 . -0.1)) Slur des''^( bes' f' des'
  % facsimile only: begin
  _\tweak extra-offset #'(2.51 . -4.40) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ) |
  }
  \once \omit Staff.TimeSignature \time 4/4 bes4 r r2 |
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.2 . 4.2) \shape #'((0.1 . -0.1) (-1.2 . -1.7) (-0.9 . -0.3) (-0.2 . -0.1)) Slur des16^\tweak extra-offset #'(-0.72 . -0.78) -\markup \fontsize #-0.3 "4 mal." ^( f bes des' f' bes' des'' f'') \once \override Beam.positions = #'(0.7 . -1.0) \shape #'((-0.2 . -0.1) (-0.9 . 0.9) (-0.2 . 0.8) (-0.1 . 0.0)) Slur bes''^( f'' des'' bes' \once \override Beam.positions = #'(-1.9 . -3.7) f' des' bes f) |
  }
  bes4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
