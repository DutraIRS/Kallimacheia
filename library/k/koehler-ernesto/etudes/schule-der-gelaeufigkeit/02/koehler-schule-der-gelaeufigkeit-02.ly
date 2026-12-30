\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 2 of this edition (Jul. Heinr. Zimmermann, 1898), pages 2 to 3 of the scan.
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
  right-margin = 10.47\mm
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
  \translate #'(45.14 . -127.57) \fontsize #3.42 \concat { \bold "A-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.14 . -10.54) \fontsize #3.42 \concat { \bold "A-moll." }
%}
% facsimile only: begin
  \translate #'(60.12 . -127.51) \fontsize #0.52 \concat { \bold "(La-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.12 . -10.48) \fontsize #0.52 \concat { \bold "(La-mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.71)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.75))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.72))
%}
  \euterpes-bars "120.08" \euterpes-places "6.38 13.96 20.46 26.9 32.83 38.47 45.02 52.2 57.96 64.57 70.61 77.68 83.83 89.76 96.03 102.75 109.25 115.18"
  \clef treble \once \omit Staff.TimeSignature \time 18/1 a1^\tweak extra-offset #'(-4.57 . 0.61) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.91 . 0.91) \espressivo^\tweak extra-offset #'(0.91 . -0.17) \fermata c'1_\tweak font-size #4.2 -\tweak extra-offset #'(0.06 . 1.94) \espressivo^\tweak extra-offset #'(0.17 . -0.11) \fermata e'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . 2.91) \espressivo^\tweak extra-offset #'(-0.23 . -0.06) \fermata a'1_\tweak extra-offset #'(-0.13 . 0.34) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.31 . -0.17) \fermata c''1^\tweak extra-offset #'(-0.17 . -0.11) \fermata e''1^\tweak extra-offset #'(0.11 . -0.06) \fermata a''1^\tweak extra-offset #'(-0.23 . 0.00) \fermata \once \override Accidental.extra-offset = #'(-0.40 . 0.00) gis''1^\tweak extra-offset #'(-0.34 . -0.80) \fermata e''1^\tweak extra-offset #'(0.06 . -0.06) \fermata d''1^\tweak extra-offset #'(-0.23 . 0.00) \fermata b'1^\tweak extra-offset #'(-0.17 . -0.00) \fermata \once \override Accidental.extra-offset = #'(-0.40 . -0.11) gis'1^\tweak extra-offset #'(-0.17 . -0.74) \fermata e'1^\tweak extra-offset #'(-0.23 . -0.06) \fermata d'1^\tweak extra-offset #'(-0.31 . -0.11) \fermata b1^\tweak extra-offset #'(-0.34 . -0.23) \fermata gis1^\tweak extra-offset #'(0.06 . -0.17) \fermata e1^\tweak extra-offset #'(-0.17 . -0.17) \fermata a1^\tweak extra-offset #'(-0.20 . -0.17) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.12))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.09))
%}
  \euterpes-bars "44.74 83.49 120.7" \euterpes-places "9.52 12.31 14.3 16.3 18.29 21.37 24.45 26.39 28.44 30.38 32.37 34.25 37.5 40.52 42.51 | 46.56 49.75 52.72 54.6 56.59 58.76 60.69 62.86 65.59 68.5 70.38 72.38 74.54 76.54 78.65 81.44 | 85.26 88.11 90.1 92.21 94.2 97.17 100.13 102.01 104.01 106 108 110.16 113.07 116.09 118.2"
  \once \override Staff.TimeSignature.extra-offset = #'(0.2 . 0) \time 4/4 a8^\tweak extra-offset #'(-8.25 . -1.38) -\markup \fontsize #0.1 \bold "Diatonische Tonleiter." \shape #'((-0.5 . -0.5) (-2.2 . -0.4) (-0.4 . -0.6) (-0.2 . -0.3)) Slur b16^( c' \once \override Beam.positions = #'(-2.7 . -1.7) d' e' fis' gis' \once \override Beam.positions = #'(-1.6 . -0.8) a' b' c'' d'' \once \override Beam.positions = #'(-0.7 . 0.2) e'' fis'' gis'' a'') |
  \once \override Beam.positions = #'(0.2 . -0.4) \shape #'((-0.3 . -0.2) (-4.2 . 0.1) (-8.0 . 3.6) (0.0 . -0.1)) Slur a''16^( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g''! f''! e'' \once \override Beam.positions = #'(-1.1 . -1.7) d'' c'' b' a' \once \override Beam.positions = #'(-2.1 . -2.9) g'! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) f'! e' d' \stemDown \once \override Beam.positions = #'(-3.2 . -4.1) c' b a gis |
  \once \override Beam.positions = #'(-3.7 . -3.1) a8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.83) \breathe \shape #'((-0.5 . -0.6) (-1.0 . 0.9) (1.7 . 0.7) (0.1 . 0.1)) Slur b16^( c'] \stemNeutral \once \override Beam.positions = #'(-2.8 . -1.9) d' e' f'! gis' \once \override Beam.positions = #'(-1.7 . -1.1) a' b' c'' d'' \once \override Beam.positions = #'(-0.9 . 0.1) e'' f''! gis'' a'') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.36))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.33))
%}
  \euterpes-bars "43.94 81.21 120.76" \euterpes-places "6.67 9.69 12.54 14.48 16.75 18.81 20.69 22.97 26.1 29.06 30.95 33.11 35.16 36.99 39.04 42.29 | 45.93 48.9 50.95 53.11 55.05 58.13 60.98 62.92 65.2 67.08 68.9 71.01 74.03 76.94 79.27 | 83.15 86.28 89.3 91.3 93.35 95.34 97.51 99.5 102.24 105.32 107.31 109.31 111.24 113.41 115.35 118.65"
  \once \override Beam.positions = #'(0.2 . -0.6) \shape #'((-0.4 . -0.2) (-3.1 . 0.3) (2.0 . 1.6) (0.2 . 0.1)) Slur a''16^( gis'' f''! e'' \once \override Beam.positions = #'(-1.0 . -1.8) d'' c'' b' a' \once \override Beam.positions = #'(-2.3 . -3.1) gis' f'! e' d' \stemDown \once \override Beam.positions = #'(-3.4 . -4.2) c' b a gis |
  \once \override Beam.positions = #'(-3.9 . -3.2) a8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.91) \breathe \shape #'((-0.1 . 0.1) (-0.7 . 0.8) (-0.3 . 0.4) (-0.1 . -0.1)) Slur b16^( c'] \stemNeutral \once \override Beam.positions = #'(-3.0 . -2.0) d' e' fis'
  % facsimile only: begin
  _\tweak extra-offset #'(0.25 . -6.72) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  gis' \once \override Beam.positions = #'(-1.8 . -1.0) a' b' c'' d'' \once \override Beam.positions = #'(-0.8 . 0.3) e'' fis'' gis'' a'') |
  \once \override Beam.positions = #'(0.2 . -0.5) \shape #'(((-0.1 . 0.0) (-4.0 . -0.2) (0.3 . 2.2) (0.1 . 1.5)) ((0.2 . -0.6) (-0.3 . -0.2) (-0.0 . -0.4) (-0.0 . -0.4))) Slur a''16^( \once \override Accidental.extra-offset = #'(-0.23 . -0.11) g''! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) f''! e'' \once \override Beam.positions = #'(-1.1 . -1.4) d'' c'' b' a' \once \override Beam.positions = #'(-2.0 . -2.8) g'! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) f'! e' d' \stemDown \once \override Beam.positions = #'(-3.2 . -3.9) c' b a gis |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.72))
%}
  \euterpes-bars "53.2 104.46 120.29" \euterpes-places "5.98 10.02 12.82 15.72 18.28 22.27 25.91 28.71 31.38 34.23 37.14 39.76 43.8 47.56 50.29 | 55.59 59.46 63.22 66.18 68.92 71.48 74.27 77 80.88 84.64 87.31 90.05 92.9 95.63 98.42 102.01 | 106.96 111.78 116.07"
  \once \override Beam.positions = #'(-3.6 . -3.0) a8)[  \once \override BreathingSign.extra-offset = #'(0.06 . -0.79) \breathe \shape #'((-0.3 . -0.4) (4.9 . 3.6) (2.9 . -0.0) (0.2 . -0.3)) Slur b16^( c'] \stemNeutral \once \override Beam.positions = #'(-2.8 . -1.9) d' e' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) f'! gis' \once \override Beam.positions = #'(-1.7 . -0.9) a' b' c'' d'' \once \override Beam.positions = #'(-0.8 . 0.1) e'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) f''! gis'' a'') |
  \once \override Beam.positions = #'(0.2 . -0.6) \shape #'((0.0 . -0.1) (-4.0 . -0.8) (-4.0 . 2.6) (-0.5 . 1.1)) Slur a''16^( gis'' \once \override Accidental.extra-offset = #'(-0.28 . -0.11) f''! e'' \once \override Beam.positions = #'(-0.7 . -1.4) d'' c'' b' a' \once \override Beam.positions = #'(-1.9 . -2.6) gis' f'! e' d' \stemDown \once \override Beam.positions = #'(-2.9 . -3.7) c' b a gis |
  \stemNeutral a4) r r2
  % facsimile only: begin
  ^\tweak extra-offset #'(4.79 . 5.89) -\markup \fontsize #0.7 \bold "5"
  % facsimile only: end
  \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.92))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.83))
%}
  \euterpes-bars "32.35 59.12 82.99 111.07 120.29" \euterpes-places "8.32 10.37 12.3 14.3 16.35 18.34 20.28 22.16 24.38 26.37 28.31 30.24 | 34.23 36.11 38.16 39.98 42.09 44.2 46.36 48.53 50.75 52.91 55.02 57.13 | 61.17 63.28 65.27 67.27 69.2 71.25 73.36 75.35 77.18 80.86 | 87.26 89.53 91.36 93.41 95.29 97.28 99.39 101.38 103.38 105.48 107.36 109.3 | 114.65 118.04"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 3/4 \repeat volta 2 { \once \override Beam.positions = #'(-3.5 . -2.0) \shape #'((-0.1 . -0.1) (1.1 . 1.3) (1.0 . -0.5) (0.2 . -0.2)) Slur a16^\tweak extra-offset #'(-6.99 . 0.76) -\markup \fontsize #0.0 \bold "Accorde." ^( c' e'^\tweak extra-offset #'(0.25 . -1.32) -\markup \fontsize #-0.2 "4 mal." a') \shape #'((-0.2 . -0.1) (0.4 . 0.7) (0.4 . -0.1) (0.1 . -0.1)) Slur c'^( e' a' c'') \once \override Beam.positions = #'(-1.9 . -0.0) \shape #'((-0.3 . -0.1) (0.9 . 1.1) (0.9 . -0.3) (0.2 . -0.2)) Slur e'^( a' c'' e'') |
  \shape #'((0.2 . 0.0) (-0.7 . -0.4) (-1.0 . 1.2) (-0.0 . 0.2)) Slur a''16^( e'' c'' a') \once \override Beam.positions = #'(-0.1 . -1.8) \shape #'((0.3 . -0.0) (-0.1 . -0.4) (-1.1 . 1.0) (-0.0 . 0.4)) Slur e''^( c'' a' e') \shape #'((0.3 . -0.2) (-0.2 . -0.6) (-1.3 . 0.8) (-0.4 . 0.4)) Slur c''^( a' e' c') |
  \once \override Beam.positions = #'(-1.8 . -3.5) \shape #'((0.3 . -0.3) (-0.6 . -0.5) (-1.1 . 0.8) (-0.1 . 0.0)) Slur a'^( e' c' a) \once \override Beam.positions = #'(4.4 . 2.8) \shape #'((0.1 . -0.0) (1.1 . -0.7) (0.2 . 0.7) (-0.3 . 0.3)) Slur e'_( c' a e) a8 r |
  }
  \repeat volta 2 { \once \override Beam.positions = #'(-3.3 . -1.2) \shape #'((-0.4 . 0.1) (-0.1 . -0.8) (0.3 . 0.4) (-0.1 . 1.0)) Slur a16^\tweak extra-offset #'(-0.21 . -0.21) -\markup \fontsize #-0.2 "4 mal." ^( c' e' a' \once \override Beam.positions = #'(-0.3 . 0.7) c'' e'' a'' e'' \once \override Beam.positions = #'(-0.5 . -2.8) c'' a' e' c') |
  }
  a2^\tweak extra-offset #'(-0.06 . -1.14) \fermata r4 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
