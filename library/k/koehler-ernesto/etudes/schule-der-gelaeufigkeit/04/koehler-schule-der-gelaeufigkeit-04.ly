\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 4 of this edition (Jul. Heinr. Zimmermann, 1898), page 4 of the scan.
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
  right-margin = 10.40\mm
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
  \translate #'(45.25 . -13.15) \fontsize #3.68 \concat { \bold "E-moll." }
  \translate #'(59.35 . -13.15) \fontsize #0.93 \concat { \bold "(Mi-mineur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.37)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.13)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.94)) \euterpes-bars "120" \euterpes-places "9.27 15.01 20.81 26.15 32.29 38.09 43.32 49.06 55.14 60.66 67.76 73.05 79.19 85.9 91.58 97.1 103.01 109.32 115.29"
  \clef treble \key e \minor \once \omit Staff.TimeSignature \time 19/1 e1^\tweak extra-offset #'(-7.91 . 0.34) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten."
  % facsimile only: begin
  ^\tweak extra-offset #'(-8.99 . 3.05) -\markup \fontsize #-1.5 \bold "6"
  % facsimile only: end
  _\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . -0.03) \espressivo^\tweak extra-offset #'(-0.34 . -0.14) \fermata g1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 0.17) \espressivo^\tweak extra-offset #'(-0.40 . -0.25) \fermata b1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 0.91) \espressivo^\tweak extra-offset #'(-0.17 . -0.25) \fermata e'1_\tweak extra-offset #'(0.16 . 0.30) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.17 . -0.08) \fermata g'1^\tweak extra-offset #'(-0.28 . -0.11) \fermata b'1^\tweak extra-offset #'(-0.17 . -0.17) \fermata e''1^\tweak extra-offset #'(0.11 . 0.00) \fermata g''1^\tweak extra-offset #'(0.11 . -0.17) \fermata fis''1^\tweak extra-offset #'(-0.34 . -0.11) \fermata dis''1^\tweak extra-offset #'(0.11 . -0.96) \fermata b'1^\tweak extra-offset #'(-0.28 . -0.17) \fermata a'1^\tweak extra-offset #'(0.00 . -0.06) \fermata fis'1^\tweak extra-offset #'(-0.11 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.40 . 0.00) dis'1^\tweak extra-offset #'(-0.28 . -0.48) \fermata b1^\tweak extra-offset #'(-0.28 . -0.14) \fermata a1^\tweak extra-offset #'(-0.40 . -0.31) \fermata fis1^\tweak extra-offset #'(-0.40 . -0.25) \fermata dis1^\tweak extra-offset #'(0.00 . -0.25) \fermata e1^\tweak extra-offset #'(-0.51 . -0.20) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.93)) \euterpes-bars "46.05 85.38 120.8" \euterpes-places "10.57 13.7 15.69 17.68 19.67 23.02 26.09 27.97 30.02 32.06 34.11 36.15 39.11 42.01 44.11 | 48.09 51.39 54.29 56.22 58.44 60.43 62.48 64.46 67.36 70.26 72.37 74.41 76.52 78.39 80.5 83.51 | 87.26 90.1 92.04 94.08 95.96 98.74 101.93 103.69 105.62 107.61 109.54 111.36 114.26 117.11 118.98"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \once \override Beam.positions = #'(1.2 . 2.1) e8^\tweak extra-offset #'(-9.53 . -2.25) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.0 . -0.1) (-2.0 . -1.1) (3.1 . -1.4) (-0.5 . -0.4)) Slur fis16^( g \once \override Beam.positions = #'(-3.5 . -2.1) a b cis' dis' e' fis' g' a' \once \override Beam.positions = #'(-0.8 . 0.2) b' cis'' \once \override Accidental.extra-offset = #'(0.00 . -0.23) dis'' e'') |
  \once \override Beam.positions = #'(0.2 . -0.5) \shape #'((-0.3 . -0.2) (-2.9 . -0.5) (-5.1 . 3.5) (-0.3 . -1.5)) Slur e''16^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d''! c''! b' a' g' fis' e' \once \override Beam.positions = #'(-2.4 . -3.4) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d'! c'! b a g fis e dis |
  \stemUp \once \override Beam.positions = #'(1.0 . 2.2) e8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . -0.63) \breathe \shape #'((0.0 . -0.1) (-0.9 . -0.4) (1.2 . -0.7) (-0.4 . -0.2)) Slur fis16^( g] \stemNeutral \once \override Beam.positions = #'(-3.6 . -2.3) a b c'! dis' \once \override Beam.positions = #'(-2.2 . -1.2) e' fis' g' a' \once \override Beam.positions = #'(-1.1 . 0.0) b' c''! dis'' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.11)) \euterpes-bars "42.01 74.98 108.18 120.12" \euterpes-places "8.93 11.77 14.67 16.26 18.02 19.73 21.49 23.36 26.21 28.76 30.53 32.23 33.99 35.76 37.58 40.25 | 43.89 46.79 48.49 50.2 51.9 54.74 57.25 59.06 60.77 62.53 64.29 66.06 68.84 71.51 73.22 | 76.74 79.53 82.26 84.08 85.95 87.49 89.31 91.01 92.95 94.71 96.41 98.23 99.94 101.7 103.58 106.36 | 109.89 113.21 116.36"
  \once \override Beam.positions = #'(0.3 . -0.9) \shape #'((-0.2 . -0.2) (-3.9 . -0.4) (-1.7 . 1.5) (-0.1 . -0.1)) Slur e''16^( dis'' c''! b' a' g' fis' e' \once \override Beam.positions = #'(-2.5 . -3.6) dis' c'! b a g fis e dis |
  \stemUp \once \override Beam.positions = #'(1.2 . 2.1) e8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.48) \breathe \shape #'((-0.0 . -0.2) (-0.9 . 0.3) (0.4 . 0.5) (0.4 . -0.1)) Slur fis16^( g] \stemNeutral \once \override Beam.positions = #'(-3.5 . -2.3) a b cis' dis' e' fis' g' a' \once \override Beam.positions = #'(-0.9 . 0.2) b' cis'' dis'' e'') |
  \once \override Beam.positions = #'(0.2 . -0.9) \shape #'((0.1 . 0.1) (0.7 . 0.1) (-1.3 . 1.5) (0.1 . -0.4)) Slur e''16^( d''! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c''! b' a' g' fis' e' \once \override Beam.positions = #'(-2.4 . -3.3) d' c' b a g fis e dis |
  e4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.13)) \euterpes-bars "39.05 68.17 76.23 108.13 120.29" \euterpes-places "10.86 12.73 14.38 16.26 17.79 19.67 21.37 23.02 24.9 26.6 28.42 29.96 31.83 33.6 35.42 37.12 | 40.36 42.35 44.06 45.76 47.41 49.12 50.94 52.75 54.57 56.22 57.87 59.75 61.57 63.21 65.09 66.8 | 72.08 | 79.25 81.06 82.88 84.93 86.69 88.34 90.16 92.09 93.97 95.79 97.66 99.65 101.36 103.18 105 106.87 | 110.97 114.63 117.56"
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.6 . 4.6) \shape #'((-0.3 . 0.1) (-0.7 . 0.2) (-0.3 . -0.1) (-0.0 . 0.1)) Slur e16^\tweak extra-offset #'(-9.64 . 0.21) -\markup \fontsize #0.0 \bold "Accorde." _( g^\tweak extra-offset #'(-0.20 . -1.88) -\markup \fontsize #-0.2 "4 mal." b e') \once \override Beam.positions = #'(-4.0 . -2.6) \shape #'((-0.1 . -0.2) (0.2 . 0.1) (0.2 . -0.3) (0.3 . -0.1)) Slur g^( b e' g') \once \override Beam.positions = #'(-3.0 . -1.5) \shape #'((-0.2 . -0.2) (0.1 . 0.2) (0.7 . -0.1) (0.4 . -0.0)) Slur b^( e' g' b') \once \override Beam.positions = #'(-1.7 . -0.3) \shape #'((-0.3 . -0.1) (0.4 . 0.7) (0.5 . -0.2) (0.2 . 0.0)) Slur e'^( g' b' e'') |
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((0.2 . 0.2) (-0.6 . -0.2) (-0.8 . 1.2) (0.3 . -0.1)) Slur g''16^( e'' b' g') \once \override Beam.positions = #'(0.0 . -1.5) \shape #'((0.3 . -0.0) (-1.0 . -0.3) (-0.8 . 1.1) (0.2 . 0.1)) Slur e''^( b' g' e') \shape #'((0.0 . -0.0) (-0.8 . -0.3) (-0.9 . 0.9) (0.1 . 0.2)) Slur b'^( g' e' b) \shape #'((-0.0 . -0.0) (-0.4 . -0.4) (-1.0 . 0.8) (0.0 . 0.2)) Slur g'^( e' b g) |
  }
  \once \omit Staff.TimeSignature \time 1/4 e4 |
  \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-5.0 . -2.9) \shape #'((-0.2 . -1.1) (0.8 . 0.7) (-0.1 . 0.2) (-0.1 . 0.2)) Slur e16^\tweak extra-offset #'(-0.27 . -0.26) -\markup \fontsize #-0.2 "4 mal." ^( g b e' \stemNeutral \once \override Beam.positions = #'(-1.9 . -0.1) g' b' e'' g'' \once \override Beam.positions = #'(0.1 . -1.8) e'' b' g' e' b g e g) |
  }
  e4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
