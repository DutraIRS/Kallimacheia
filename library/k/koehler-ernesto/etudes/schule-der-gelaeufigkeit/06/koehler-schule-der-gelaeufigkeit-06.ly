\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 6 of this edition (Jul. Heinr. Zimmermann, 1898), page 5 of the scan.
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
  right-margin = 10.80\mm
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
  \translate #'(45.39 . -29.60) \fontsize #3.47 \concat { \bold "D-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.39 . -10.48) \fontsize #3.47 \concat { \bold "D-moll." }
%}
% facsimile only: begin
  \translate #'(59.73 . -29.60) \fontsize #0.30 \concat { \bold "(Re-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.73 . -10.48) \fontsize #0.30 \concat { \bold "(Re-mineur.)" }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.96)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.20))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.08))
%}
  \euterpes-bars "119.69" \euterpes-places "8.33 13.37 18.3 23.52 28.34 33.66 38.88 43.98 49.36 54.91 60.18 66.3 71.63 76.85 81.61 87.84 93 98.78 103.93 110.28 115.44"
  \clef treble \key d \minor \once \omit Staff.TimeSignature \time 21/1 d1^\tweak extra-offset #'(-6.92 . 0.89) -\markup \fontsize #0.0 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.17 . -0.17) \espressivo^\tweak extra-offset #'(0.00 . -0.23) \fermata f1_\tweak font-size #4.2 -\tweak extra-offset #'(0.23 . -0.09) \espressivo^\tweak extra-offset #'(0.00 . -0.17) \fermata a1_\tweak font-size #4.2 -\tweak extra-offset #'(0.09 . 0.80) \espressivo^\tweak extra-offset #'(0.17 . -0.11) \fermata d'1_\tweak extra-offset #'(0.16 . 0.43) -\markup \fontsize #0.3 \italic "simile" ^\tweak extra-offset #'(-0.23 . -0.00) \fermata f'1^\tweak extra-offset #'(-0.11 . 0.00) \fermata a'1^\tweak extra-offset #'(-0.06 . -0.17) \fermata d''1^\tweak extra-offset #'(-0.06 . -0.09) \fermata f''1^\tweak extra-offset #'(0.28 . -0.06) \fermata a''1^\tweak extra-offset #'(0.11 . -0.29) \fermata g''1^\tweak extra-offset #'(-0.34 . -0.06) \fermata e''1^\tweak extra-offset #'(-0.23 . -0.00) \fermata \once \override Accidental.extra-offset = #'(-0.51 . -0.06) cis''1^\tweak extra-offset #'(-0.17 . -0.97) \fermata a'1^\tweak extra-offset #'(-0.28 . -0.00) \fermata g'1^\tweak extra-offset #'(-0.28 . -0.03) \fermata e'1^\tweak extra-offset #'(0.17 . -0.11) \fermata cis'1^\tweak extra-offset #'(0.11 . -0.11) \fermata a1^\tweak extra-offset #'(0.17 . -0.11) \fermata g1^\tweak extra-offset #'(-0.34 . -0.17) \fermata e1^\tweak extra-offset #'(-0.34 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.45 . 0.17) cis1^\tweak extra-offset #'(-0.34 . -0.23) \fermata d1^\tweak extra-offset #'(-0.28 . -0.23) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.36))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.23))
%}
  \euterpes-bars "36.27 64.55 91.69 120.57" \euterpes-places "10.48 12.69 14.17 15.7 16.94 19.32 21.76 23.18 24.48 25.9 27.26 28.68 31.11 33.49 35.02 | 37.74 40.12 42.56 43.92 45.22 46.58 47.94 49.42 51.85 54.18 55.59 56.95 58.26 59.67 61.03 63.47 | 66.13 68.23 69.65 71.12 72.48 74.75 77.36 78.77 80.08 81.44 82.91 84.33 86.48 88.86 90.28 | 93.05 95.66 98.15 99.68 101.16 102.63 104.16 105.46 107.79 110.17 111.47 112.83 114.19 115.61 116.97 119.52"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.2 . 0) \time 4/4 d8^\tweak extra-offset #'(-9.27 . -1.58) -\markup \fontsize #-0.3 \bold "Diatonische Tonleiter." \shape #'((-0.2 . -0.3) (-1.2 . -0.9) (2.5 . -1.2) (-0.1 . -0.2)) Slur e16^( f \once \override Beam.positions = #'(2.4 . 3.7) g a b cis' d' e' f' g' \once \override Beam.positions = #'(-0.7 . 0.2) a' b' cis'' d'') |
  \once \override Beam.positions = #'(0.3 . -0.6) \shape #'((-0.1 . -0.1) (-0.0 . 0.5) (-1.0 . 1.2) (0.0 . 0.3)) Slur d''16^( c''! bes'! a' g' f' e' d' \once \override Beam.positions = #'(3.5 . 2.1) c'! bes! a g \once \override Beam.positions = #'(1.7 . 0.6) f e d cis |
  \stemUp \once \override Beam.positions = #'(0.8 . 1.5) d8)[  \once \override BreathingSign.extra-offset = #'(-0.74 . -0.74) \breathe \shape #'((-0.2 . -0.4) (1.6 . 0.9) (2.5 . -0.4) (-0.1 . -0.0)) Slur e16^( f] \stemNeutral \once \override Beam.positions = #'(2.2 . 3.6) g a bes! cis' d' e' f' g' \once \override Beam.positions = #'(-0.9 . 0.1) a' \once \override Accidental.extra-offset = #'(0.28 . 0.06) bes'! cis'' d'') |
  \once \override Beam.positions = #'(0.3 . -0.6) \shape #'(((0.1 . 0.2) (1.9 . 1.0) (-1.3 . -0.4) (-0.7 . 0.1)) ((1.0 . 0.3) (0.1 . 0.2) (0.3 . 0.5) (-0.6 . 0.4))) Slur d''16^( cis'' bes'! a' g' f' e' d' \once \override Beam.positions = #'(3.6 . 2.5) cis' bes! a g f e d cis |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.68))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.54))
%}
  \euterpes-bars "37.8 71.92 81.49 103.14 120.37" \euterpes-places "8.56 11.11 12.81 14.45 15.98 18.47 21.02 22.61 24.09 25.73 27.26 28.85 31.34 34.06 35.93 | 39.56 42.22 44.88 46.75 48.34 50.15 51.85 53.5 56.16 58.94 60.52 62.17 63.98 65.91 67.61 70.22 | 73.67 76.42 78.77 | 88.97 90.67 92.43 94.24 96.17 97.81 99.51 101.38 | 104.9 106.88 108.81 110.73 112.55 114.53 116.35 118.44"
  d8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.68) \breathe \once \override Beam.positions = #'(1.5 . 1.9) \shape #'((0.2 . -0.2) (0.6 . 0.2) (0.3 . 0.2) (0.1 . -0.1)) Slur e16^( f] \once \override Beam.positions = #'(2.2 . 3.7) g a b cis' d' e' f' g' \once \override Beam.positions = #'(-0.9 . 0.2) a' b' cis'' d'') |
  \once \override Beam.positions = #'(0.1 . -1.0) \shape #'((-0.1 . -0.2) (-2.8 . 0.0) (-4.1 . 1.5) (-0.3 . -0.5)) Slur d''16^( c''! bes'! a' \once \override Beam.positions = #'(-1.5 . -2.4) g' f' e' d' \stemDown \once \override Beam.positions = #'(-2.9 . -3.8) c'! bes! a g \stemNeutral f e d cis |
  d4) r r2^\tweak extra-offset #'(5.04 . 1.95) -\markup \fontsize #-0.0 \bold "Accorde." |
  \key d \minor \once \override Staff.TimeSignature.extra-offset = #'(-1.0 . 0) \time 2/4 \repeat volta 2 { \shape #'((-0.1 . 0.2) (-0.5 . 0.5) (-0.6 . -0.3) (0.0 . 0.1)) Slur d16_( f a d'^\tweak extra-offset #'(0.37 . -0.05) -\markup \fontsize #-0.3 "4 mal." ) \once \override Beam.positions = #'(-4.4 . -2.8) \shape #'((-0.3 . -0.0) (0.8 . 0.9) (0.3 . -0.5) (-0.1 . -0.1)) Slur f^( a d' f') |
  \once \override Beam.positions = #'(-3.4 . -1.9) \shape #'((-0.3 . -0.1) (0.4 . 0.4) (0.4 . -0.2) (0.2 . 0.0)) Slur a16^( d' f' a') \once \override Beam.positions = #'(-2.0 . -0.4) \shape #'((-0.3 . -0.5) (1.0 . 0.9) (1.1 . -0.4) (0.5 . -0.0)) Slur d'^( f' a' d'') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.04))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.00))
%}
  \euterpes-bars "24.65 42.28 61.15 71.12 107.11 119.8" \euterpes-places "8.67 10.65 12.58 14.45 16.32 18.25 20.17 22.21 | 26.24 27.94 29.92 31.91 33.95 36.04 38.31 40.41 | 44.32 46.53 48.79 50.83 53.1 55.37 57.29 59.45 | 64.43 68.38 | 76.73 78.77 80.76 82.74 84.61 86.37 88.12 90.11 91.92 93.9 95.89 98.04 99.8 101.67 103.59 105.58 | 110.17 113.83 116.97"
  \shape #'((0.1 . -0.1) (0.7 . 0.5) (0.5 . -0.5) (0.1 . -0.2)) Slur f'16^( a' d'' f'') \once \override Beam.positions = #'(0.6 . -0.2) \shape #'((0.5 . -0.1) (-0.0 . -0.5) (-0.8 . 0.8) (0.2 . 0.1)) Slur a''^( f'' d'' a') |
  \shape #'((0.2 . -0.2) (-0.2 . -0.4) (-0.5 . 0.4) (0.0 . 0.1)) Slur f''16^( d'' a' f') \once \override Beam.positions = #'(0.1 . -2.2) \shape #'((0.2 . -0.1) (-0.7 . -0.4) (-1.2 . 1.1) (-0.2 . 0.2)) Slur d''^( a' f' d') |
  \shape #'((0.1 . -0.3) (-0.2 . -0.4) (-1.1 . 0.9) (-0.0 . 0.1)) Slur a'16^( f' d' a) \shape #'((0.1 . -0.1) (-0.3 . -0.5) (-1.1 . 1.2) (-0.1 . 0.2)) Slur f'^( d' a f) |
  }
  d4 r |
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 \repeat volta 2 { \shape #'((0.1 . -0.2) (-0.6 . -1.2) (-0.5 . 0.0) (0.4 . -0.0)) Slur d16^\tweak extra-offset #'(-0.43 . -0.78) -\markup \fontsize #-0.3 "4 mal." ^( f a d' \once \override Beam.positions = #'(-1.2 . 0.3) f' a' d'' f'') \once \override Beam.positions = #'(0.1 . -1.6) \shape #'((0.5 . -0.1) (0.8 . -0.6) (-0.8 . 0.8) (-0.2 . 0.4)) Slur a''^( f'' d'' a' f' d' a f) |
  }
  d4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
