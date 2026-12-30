\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 24 of this edition (Jul. Heinr. Zimmermann, 1898), page 17 of the scan.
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
  right-margin = 10.35\mm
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
  \translate #'(43.55 . -14.31) \fontsize #3.63 \concat { \bold "Dis-moll." }
  \translate #'(59.59 . -14.31) \fontsize #0.13 \concat { \bold "(Re" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 \bold "-mineur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.82)
  \override Staff.KeySignature.padding = #0.01
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.40)) \euterpes-bars "119.98" \euterpes-places "14.23 19.68 24.61 29.54 34.48 39.75 44.17 49.33 54.6 59.54 64.58 70.2 75.47 80.4 85.45 90.95 95.94 100.87 105.81 111.36 115.79"
  \clef treble \key dis \minor \once \omit Staff.TimeSignature \time 21/1 dis1^\tweak extra-offset #'(-12.76 . 0.27) -\markup \fontsize #0.0 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . -0.00) \espressivo^\tweak extra-offset #'(0.17 . -0.17) \fermata fis1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.14 . -0.11) \espressivo^\tweak extra-offset #'(-0.17 . -0.11) \fermata ais1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.03 . 0.96) \espressivo^\tweak extra-offset #'(-0.28 . -0.23) \fermata dis'1_\tweak extra-offset #'(-0.12 . 0.51) -\markup \fontsize #0.3 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.06) \fermata fis'1^\tweak extra-offset #'(-0.06 . -0.06) \fermata ais'1^\tweak extra-offset #'(-0.34 . -0.11) \fermata dis''1^\tweak extra-offset #'(0.17 . -0.23) \fermata fis''1^\tweak extra-offset #'(0.23 . -0.28) \fermata ais''1^\tweak extra-offset #'(-0.11 . -0.23) \fermata gis''1^\tweak extra-offset #'(0.11 . -0.17) \fermata eis''1^\tweak extra-offset #'(-0.23 . -0.11) \fermata cisis''1^\tweak extra-offset #'(0.17 . -0.17) \fermata ais'1^\tweak extra-offset #'(-0.23 . -0.11) \fermata gis'1^\tweak extra-offset #'(-0.28 . -0.06) \fermata eis'1^\tweak extra-offset #'(-0.23 . -0.06) \fermata cisis'1^\tweak extra-offset #'(0.11 . -0.17) \fermata ais1^\tweak extra-offset #'(-0.23 . -0.28) \fermata gis1^\tweak extra-offset #'(-0.28 . -0.28) \fermata eis1^\tweak extra-offset #'(-0.40 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.45 . 0.17) cisis1^\tweak extra-offset #'(-0.40 . -0.23) \fermata dis1
  % facsimile only: begin
  ^\tweak extra-offset #'(3.73 . 7.55) -\markup \fontsize #-0.8 \bold "19"
  % facsimile only: end
  ^\tweak extra-offset #'(0.17 . -0.28) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.65)) \euterpes-bars "49.22 85.34 120.83" \euterpes-places "15.88 18.54 20.41 22.34 24.1 27.05 29.88 31.81 33.62 35.67 37.48 39.29 42.24 45.19 47.12 | 50.69 53.64 56.36 58.18 59.99 61.92 63.85 65.72 68.61 71.45 73.15 75.13 77 78.87 80.63 83.52 | 87.27 90.27 91.97 93.67 95.66 98.61 101.33 103.03 104.79 106.49 108.53 110.57 113.58 116.47 118.45"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 dis8^\tweak extra-offset #'(-14.67 . -2.01) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.1 . -0.0) (-1.9 . -1.1) (2.4 . -0.1) (-0.2 . -0.0)) Slur eis16^( fis \once \override Beam.positions = #'(2.3 . 3.8) gis ais bis cisis' dis' eis' fis' gis' \once \override Beam.positions = #'(-1.0 . 0.1) ais' bis' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) cisis'' dis'') |
  \once \override Beam.positions = #'(0.2 . -1.0) \shape #'((-0.3 . -0.2) (-1.4 . -0.3) (-1.7 . 2.3) (0.0 . -0.0)) Slur dis''16^( cis''! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b'! ais' gis' fis' eis' dis' cis'! b! ais gis \once \override Beam.positions = #'(2.2 . 1.3) fis eis dis \once \override Accidental.extra-offset = #'(-0.28 . 0.06) cisis |
  dis8) \shape #'((0.1 . 0.2) (2.7 . 1.1) (1.4 . 0.0) (-0.1 . -0.1)) Slur eis16^( fis \once \override Beam.positions = #'(2.5 . 3.9) gis ais b! cisis' dis' eis' fis' gis' \once \override Beam.positions = #'(-1.1 . 0.2) ais' b'! cisis'' dis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.84)) \euterpes-bars "45.25 76.61 109.38 119.87" \euterpes-places "14.01 16.73 19.22 20.98 22.51 24.27 25.74 27.27 30 32.94 34.36 36.01 37.71 39.35 41 43.72 | 47.12 49.73 51.32 52.85 54.38 57.04 59.76 61.41 63 64.53 66.17 67.82 70.54 73.26 74.96 | 78.08 80.86 83.64 85.22 86.76 88.46 90.04 91.69 94.35 97.19 98.78 100.19 101.72 103.54 104.9 107.57 | 111.31 114.51 117.31"
  \once \override Beam.positions = #'(0.1 . -1.0) \shape #'((-0.1 . -0.2) (-1.4 . 0.1) (-1.5 . 1.6) (-0.1 . 0.2)) Slur dis''16^( cisis'' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b'! ais' gis' fis' eis' dis' \once \override Beam.positions = #'(3.6 . 2.5) cisis' b! ais gis \once \override Beam.positions = #'(2.2 . 1.1) fis eis dis cisis |
  dis8) \shape #'((-0.4 . -0.3) (-2.4 . -0.5) (1.5 . 0.1) (-0.1 . 0.0)) Slur eis16^( fis \once \override Beam.positions = #'(2.4 . 4.0) gis ais bis cisis' \once \override Beam.positions = #'(-2.2 . -1.3) dis' eis' fis' gis' \once \override Beam.positions = #'(-1.1 . 0.2) ais' bis' cisis'' dis'') |
  \once \override Beam.positions = #'(0.2 . -0.9) \shape #'((-0.0 . -0.2) (-1.4 . 0.2) (2.3 . 1.5) (0.4 . 0.2)) Slur dis''16^( cis''! \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b'! ais' gis' fis' eis' dis' \once \override Beam.positions = #'(3.8 . 2.5) cis'! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) b! ais gis \once \override Beam.positions = #'(2.2 . 0.8) fis eis dis cisis |
  dis4) r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
