\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 20 of this edition (Jul. Heinr. Zimmermann, 1898), page 14 of the scan.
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
  \translate #'(43.16 . -15.39) \fontsize #3.82 \concat { \bold "Gis-moll." }
  \translate #'(59.97 . -15.39) \fontsize #0.54 \concat { \bold "(Sol" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 \bold "-mineur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.91)
  \override Staff.KeySignature.padding = #0.02
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.28)) \euterpes-bars "120.12" \euterpes-places "13.57 19.42 25.27 31.12 36.69 42.42 48.27 54.98 60.71 66.5 73.26 80.42 85.81 91.89 97.51 103.99 109.61 115.63"
  \clef treble \key gis \minor \once \omit Staff.TimeSignature \time 18/1 gis1^\tweak extra-offset #'(-12.04 . -0.82) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten."
  % facsimile only: begin
  ^\tweak extra-offset #'(-12.56 . 9.15) -\markup \fontsize #-1.0 \bold "16"
  % facsimile only: end
  _\tweak font-size #4.2 -\tweak extra-offset #'(-0.14 . 0.11) \espressivo^\tweak extra-offset #'(-0.28 . -0.08) \fermata b1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.09 . 0.96) \espressivo^\tweak extra-offset #'(-0.17 . -0.08) \fermata dis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 1.87) \espressivo^\tweak extra-offset #'(-0.11 . -0.03) \fermata gis'1_\tweak extra-offset #'(-0.18 . 0.36) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.17 . 0.06) \fermata b'1^\tweak extra-offset #'(0.23 . -0.23) \fermata dis''1^\tweak extra-offset #'(0.17 . -0.20) \fermata gis''1^\tweak extra-offset #'(0.17 . -0.11) \fermata \once \override Accidental.extra-offset = #'(-0.17 . -0.23) fisis''1^\tweak extra-offset #'(0.17 . -0.06) \fermata dis''1^\tweak extra-offset #'(0.28 . -0.14) \fermata cis''1^\tweak extra-offset #'(0.17 . -0.14) \fermata ais'1^\tweak extra-offset #'(0.23 . -0.11) \fermata \once \override Accidental.extra-offset = #'(-0.57 . -0.06) fisis'1^\tweak extra-offset #'(-0.23 . -0.14) \fermata dis'1^\tweak extra-offset #'(0.11 . -0.20) \fermata cis'1^\tweak extra-offset #'(-0.17 . -0.25) \fermata ais1^\tweak extra-offset #'(0.06 . -0.25) \fermata fisis1^\tweak extra-offset #'(0.00 . -0.25) \fermata dis1^\tweak extra-offset #'(0.06 . -0.31) \fermata gis1^\tweak extra-offset #'(-0.28 . -0.25) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.46)) \euterpes-bars "50.03 87.01 120.94" \euterpes-places "14.94 18.12 19.99 21.98 23.91 27.2 30.21 32.2 34.19 36.18 37.99 39.98 43.05 46.06 48.1 | 51.8 54.69 57.59 59.35 61.28 63.27 65.2 66.85 69.8 72.7 74.68 76.44 78.37 80.31 82.29 85.08 | 88.94 91.55 93.42 95.19 96.89 99.73 102.46 104.16 105.98 107.79 109.55 111.43 114.15 116.99 118.87"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 gis8^\tweak extra-offset #'(-13.67 . -2.94) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.2 . -0.2) (-2.7 . -2.0) (-0.1 . -0.6) (0.1 . -0.1)) Slur ais16^( b cis' dis' eis' fisis' \once \override Beam.positions = #'(-1.8 . -0.9) gis' ais' b' cis'' \once \override Beam.positions = #'(-0.7 . 0.2) dis'' eis'' fisis'' gis'') |
  \once \override Beam.positions = #'(0.3 . -0.6) \shape #'((-0.1 . -0.1) (-1.2 . -0.6) (-2.0 . 1.5) (-0.2 . -0.7)) Slur gis''16^( fis''! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) e''! dis'' \once \override Beam.positions = #'(-0.9 . -1.7) cis'' b' ais' gis' fis'! e'! dis' cis' b ais gis fisis |
  gis8) \shape #'((0.0 . 0.1) (-2.0 . -0.6) (-0.3 . -0.4) (-0.3 . -0.3)) Slur ais16^( b cis' dis' e'! fisis' \once \override Beam.positions = #'(-1.7 . -0.9) gis' ais' b' cis'' \once \override Beam.positions = #'(-0.8 . 0.2) dis'' e''! fisis'' gis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.76)) \euterpes-bars "45.66 77.92 112.39 120.23" \euterpes-places "13.29 16.19 19.14 20.79 22.55 24.31 26.01 27.6 30.44 32.71 34.02 35.67 37.31 39.13 40.95 43.79 | 47.08 49.69 51.4 53.1 54.81 57.53 60.31 62.02 63.72 65.43 67.07 68.89 71.62 74.51 76.22 | 79.45 82.46 85.3 86.89 88.65 90.36 92.18 93.88 96.61 99.22 100.98 102.68 104.33 106.2 107.85 110.58 | 113.76 116.12 118.35"
  \once \override Beam.positions = #'(0.2 . -0.7) \shape #'((-0.4 . -0.2) (-4.2 . -0.5) (-4.1 . 3.1) (-0.2 . -0.5)) Slur gis''16^( fisis'' e''! dis'' \once \override Beam.positions = #'(-0.9 . -1.4) cis'' b' ais' gis' fisis' e'! dis' cis' b ais gis fisis |
  gis8) \shape #'((0.1 . 0.0) (0.8 . 0.5) (1.7 . 0.1) (0.0 . 0.0)) Slur ais16^( b \once \override Beam.positions = #'(-2.7 . -1.7) cis' dis' eis' fisis' \once \override Beam.positions = #'(-1.4 . -0.8) gis' ais' b' cis'' \once \override Beam.positions = #'(-0.7 . 0.2) dis'' eis'' fisis'' gis'') |
  \once \override Beam.positions = #'(0.1 . -0.4) \shape #'((-0.2 . -0.2) (-1.5 . 0.8) (0.5 . -0.4) (-0.1 . -0.5)) Slur gis''16^( fis''! e''! dis'' \once \override Beam.positions = #'(-0.8 . -1.3) cis'' b' ais' gis' \once \override Beam.positions = #'(-1.7 . -2.4) fis'! e'! dis' cis' b ais gis fisis |
  gis4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.74)) \euterpes-bars "41.23 67.76 79.06 109.22 119.95" \euterpes-places "14.88 16.41 17.95 19.65 21.07 22.72 24.31 25.9 27.43 29.13 30.61 32.26 34.02 36.01 37.48 39.24 | 42.71 44.24 45.78 47.25 48.9 50.55 52.14 53.56 55.15 56.79 58.27 59.75 61.34 63.04 64.57 65.99 | 71.05 73.98 76.38 | 82.12 83.6 85.13 86.5 88.03 89.62 91.38 93.99 95.64 97.17 98.82 100.52 102 103.48 105.12 107.79 | 112.39 115.38 117.79"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.1 . -2.4) \shape #'((0.1 . -0.2) (0.3 . 0.8) (0.6 . -0.1) (0.2 . -0.0)) Slur gis16^\tweak extra-offset #'(-2.59 . 0.79) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-13.67 . -1.26) -\markup \fontsize #-0.0 \bold "Accorde."  ^( b dis' gis') \once \override Beam.positions = #'(-3.1 . -1.4) \shape #'((0.2 . 0.4) (0.8 . 0.6) (0.6 . -0.2) (0.1 . -0.3)) Slur b^( dis' gis' b') \shape #'((0.0 . 0.4) (0.6 . 0.8) (0.6 . -0.1) (0.1 . -0.1)) Slur dis'^( gis' b' dis'') \once \override Beam.positions = #'(-0.8 . 0.2) \shape #'((0.2 . 0.5) (0.7 . 0.8) (0.4 . -0.1) (-0.1 . -0.2)) Slur gis'^( b' dis'' gis'') |
  \once \override Beam.positions = #'(0.2 . -0.9) \shape #'((-0.1 . -0.1) (-0.6 . -0.2) (-0.6 . 0.9) (0.1 . 0.2)) Slur gis''16^( dis'' b' gis') \once \override Beam.positions = #'(-0.3 . -1.9) \shape #'((-0.0 . -0.1) (-0.5 . -0.2) (-0.7 . 0.7) (-0.2 . 0.6)) Slur dis''^( b' gis' dis') \shape #'((-0.0 . -0.0) (-0.5 . -0.2) (-0.6 . 1.0) (0.0 . -0.1)) Slur b'^( gis' dis' b) \once \override Beam.positions = #'(-2.2 . -3.8) \shape #'((-0.0 . 0.1) (-0.5 . -0.1) (-0.7 . 0.9) (-0.2 . 0.5)) Slur gis'^( dis' b gis) |
  }
  gis4 r r2 |
  \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -2.6) \shape #'((-0.5 . -0.8) (2.1 . 1.6) (0.0 . -0.8) (-0.0 . 0.5)) Slur gis16^\tweak extra-offset #'(-0.26 . -0.50) -\markup \fontsize #-0.2 "4 mal." ^( b dis' gis' \once \override Beam.positions = #'(-0.1 . 0.6) b' dis'' gis'' fisis'' \once \override Beam.positions = #'(0.9 . -0.6) gis'' dis'' b' gis' dis' b gis fisis) |
  }
  gis4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
