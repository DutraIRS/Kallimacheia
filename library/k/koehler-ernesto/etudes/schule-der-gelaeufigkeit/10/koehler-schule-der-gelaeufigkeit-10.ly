\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 10 of this edition (Jul. Heinr. Zimmermann, 1898), page 8 of the scan.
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
  right-margin = 10.52\mm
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
  \translate #'(45.06 . -13.52) \fontsize #3.36 \concat { \bold "G-moll." }
  \translate #'(59.50 . -13.52) \fontsize #0.67 \concat { \bold "(Sol-mineur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.5)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.92)
  \override Staff.KeySignature.padding = #0.17
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.20)) \euterpes-bars "119.91" \euterpes-places "9.6 14.15 19.15 23.53 27.85 32.68 38.3 43.93 49.55 56.26 61.6 67.23 72.85 79.9 85.64 91.21 96.49 103.31 109.34 114.73"
  \clef treble \key g \minor \once \omit Staff.TimeSignature \time 20/1 g1^\tweak extra-offset #'(-8.19 . -1.26) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten."
  % facsimile only: begin
  ^\tweak extra-offset #'(-8.81 . 6.81) -\markup \fontsize #-1.0 \bold "10"
  % facsimile only: end
  _\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.20) \espressivo^\tweak extra-offset #'(0.06 . -0.23) \fermata bes1_\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . 0.90) \espressivo^\tweak extra-offset #'(0.17 . -0.23) \fermata d'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 1.83) \espressivo^\tweak extra-offset #'(-0.17 . -0.28) \fermata g'1_\tweak extra-offset #'(-0.13 . 0.55) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.23 . -0.06) \fermata bes'1^\tweak extra-offset #'(0.11 . 0.06) \fermata d''1^\tweak extra-offset #'(-0.06 . -0.06) \fermata g''1^\tweak extra-offset #'(0.17 . -0.23) \fermata bes''1^\tweak extra-offset #'(0.17 . -0.28) \fermata a''1^\tweak extra-offset #'(0.11 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.51 . -0.17) fis''1^\tweak extra-offset #'(-0.34 . -0.90) \fermata d''1^\tweak extra-offset #'(0.11 . -0.06) \fermata c''1^\tweak extra-offset #'(0.34 . -0.17) \fermata a'1^\tweak extra-offset #'(0.17 . -0.14) \fermata \once \override Accidental.extra-offset = #'(-0.34 . 0.00) fis'1^\tweak extra-offset #'(-0.17 . -0.90) \fermata d'1^\tweak extra-offset #'(-0.40 . -0.11) \fermata c'1^\tweak extra-offset #'(-0.23 . -0.23) \fermata a1^\tweak extra-offset #'(0.06 . -0.23) \fermata \once \override Accidental.extra-offset = #'(-0.28 . 0.06) fis1^\tweak extra-offset #'(-0.34 . -0.17) \fermata d1^\tweak extra-offset #'(-0.23 . -0.17) \fermata g1^\tweak extra-offset #'(0.06 . -0.28) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.11)) \euterpes-bars "45.12 84.73 120.73" \euterpes-places "11.48 14.32 16.25 18.01 20 22.96 25.86 27.62 29.55 31.43 33.36 35.18 38.3 41.2 43.07 | 46.83 49.95 53.02 55.07 57 59.16 61.26 63.36 66.37 69.56 71.66 73.7 75.75 77.8 79.84 82.91 | 86.66 89.73 91.43 93.48 95.36 98.37 101.27 103.2 105.07 107.01 108.82 110.81 113.48 116.33 118.37"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \once \override Beam.positions = #'(2.5 . 3.1) g8^\tweak extra-offset #'(-10.38 . -2.19) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.1 . -0.1) (-2.7 . -1.8) (-0.2 . -1.1) (-0.0 . -0.2)) Slur a16^( bes c' d' e' fis' \once \override Beam.positions = #'(-1.7 . -0.8) g' a' bes' c'' \once \override Beam.positions = #'(-0.7 . 0.2) d'' e'' fis'' g'') |
  \once \override Beam.positions = #'(0.3 . -0.4) \shape #'((-0.2 . -0.1) (-4.0 . -0.7) (-5.3 . 3.1) (-0.5 . -0.8)) Slur g''16^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f''! es''! d'' \once \override Beam.positions = #'(-0.7 . -1.5) c'' bes' a' g' f'! es'! d' c' bes a g fis |
  \stemUp \once \override Beam.positions = #'(2.1 . 2.9) g8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 0.29) \breathe \shape #'((0.1 . -0.2) (-0.7 . -0.3) (-0.1 . 0.2) (0.1 . 0.2)) Slur a16^( bes] \stemNeutral c' d' es'! fis' \once \override Beam.positions = #'(-1.9 . -1.1) g' a' bes' c'' \once \override Beam.positions = #'(-0.8 . 0.2) d'' es''! fis'' g'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.07)) \euterpes-bars "43.25 77.28 109.96 120.08" \euterpes-places "9.94 12.79 15.17 16.88 18.75 20.69 22.45 24.27 27.05 29.78 31.65 33.53 35.29 37.05 38.98 41.77 | 45.12 47.91 49.78 51.54 53.25 56.26 58.99 60.63 62.51 64.27 66.09 68.02 70.81 73.53 75.3 | 78.76 81.38 84.1 85.64 87.29 88.99 90.75 92.34 94.84 97.52 99.05 100.64 102.46 103.94 105.7 108.43 | 112.12 115.16 117.57"
  \once \override Beam.positions = #'(0.2 . -0.5) \shape #'((-0.2 . -0.4) (-3.9 . 0.1) (3.5 . 0.2) (0.6 . -2.5)) Slur g''16^( fis'' es''! d'' \once \override Beam.positions = #'(-0.9 . -1.3) c'' bes' a' g' fis' es'! d' c' bes a g fis |
  \stemUp \once \override Beam.positions = #'(2.1 . 3.0) g8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 0.45) \breathe \shape #'((-0.1 . -0.3) (-2.1 . -1.1) (0.0 . -0.7) (0.1 . -0.2)) Slur a16^( bes] \stemNeutral c' d' e' fis' \once \override Beam.positions = #'(-1.4 . -1.0) g' a' bes' c'' \once \override Beam.positions = #'(-0.8 . 0.0) d'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) e'' fis'' g'') |
  \once \override Beam.positions = #'(0.3 . -0.4) \shape #'((-0.0 . -0.0) (2.9 . 0.9) (2.6 . -0.7) (-0.3 . -0.6)) Slur g''16^( f''! es''! d'' \once \override Beam.positions = #'(-0.7 . -1.4) c'' bes' a' g' f'! es'! d' c' bes a g fis |
  g4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.21)) \euterpes-bars "39.67 68.83 81.49 110.71 120.13" \euterpes-places "11.65 13.47 15.29 16.99 18.75 20.57 22.22 23.92 25.63 27.39 29.21 30.91 32.62 34.38 36.03 37.79 | 41.31 43.07 44.67 46.37 48.13 50.01 51.6 53.25 55.07 56.71 58.42 60.24 62.06 63.7 65.41 67.11 | 72.17 75.44 78.42 | 84.5 86.15 87.68 89.56 91.04 92.63 94.39 95.98 97.69 99.28 100.93 102.63 104.22 105.87 107.63 109.28 | 113.6 116.19 118.03"
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -2.6) \shape #'((-0.1 . -0.2) (0.1 . -0.0) (0.0 . -0.4) (0.1 . -0.1)) Slur g16^\tweak extra-offset #'(0.76 . 0.71) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-10.38 . -1.34) -\markup \fontsize #0.0 \bold "Accorde."  ^( bes d' g') \once \override Beam.positions = #'(-3.0 . -1.9) \shape #'((-0.3 . -0.2) (0.0 . 0.0) (0.5 . -0.2) (0.2 . -0.2)) Slur bes^( d' g' bes') \once \override Beam.positions = #'(-2.0 . -0.5) \shape #'((-0.1 . 0.2) (0.6 . 0.7) (1.0 . -0.2) (0.2 . -0.1)) Slur d'^( g' bes' d'') \once \override Beam.positions = #'(-0.9 . 0.1) \shape #'((-0.3 . -0.1) (0.4 . 0.6) (0.5 . -0.3) (0.2 . -0.1)) Slur g'^( bes' d'' g'') |
  \once \override Beam.positions = #'(0.2 . -1.0) \shape #'((-0.1 . 0.1) (-0.5 . -0.1) (-0.4 . 0.7) (0.3 . 0.2)) Slur g''16^( d'' bes' g') \once \override Beam.positions = #'(0.0 . -1.8) \shape #'((-0.0 . 0.0) (-0.3 . -0.2) (-0.3 . 0.6) (0.3 . 0.1)) Slur d''^( bes' g' d') \shape #'((-0.1 . -0.1) (0.0 . -0.2) (0.0 . -0.0) (0.3 . -0.2)) Slur bes'^( g' d' bes) \shape #'((-0.1 . -0.1) (-0.4 . -0.3) (-0.3 . 0.5) (0.3 . -0.3)) Slur g'^( d' bes g) |
  }
  g4 r r2 |
  \repeat volta 2 { \shape #'((-0.4 . -1.3) (2.1 . 2.6) (1.6 . -1.4) (-0.2 . 0.0)) Slur g16^\tweak extra-offset #'(-0.49 . -0.80) -\markup \fontsize #-0.2 "4 mal." ^( bes d' g' \once \override Beam.positions = #'(-1.4 . 0.0) bes' d'' g'' d'' bes' g' d' bes g d g bes) |
  }
  g4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
