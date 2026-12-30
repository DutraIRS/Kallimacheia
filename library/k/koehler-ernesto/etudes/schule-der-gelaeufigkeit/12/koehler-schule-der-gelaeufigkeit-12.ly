\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 12 of this edition (Jul. Heinr. Zimmermann, 1898), page 9 of the scan.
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
  right-margin = 10.68\mm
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
  \translate #'(44.16 . -17.15) \fontsize #3.99 \concat { \bold "Fis-moll." }
  \translate #'(61.55 . -17.15) \fontsize #0.39 \concat { \bold "(Fa-mineur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.34)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.87)
  \override Staff.KeySignature.padding = #0.04
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.68)) \euterpes-bars "119.76" \euterpes-places "11.2 16.88 23.08 29.16 34.73 41.26 47.17 53.77 59.68 65.76 71.5 78.26 84.4 89.92 96.34 103.33 108.96 114.64"
  \clef treble \key fis \minor \once \omit Staff.TimeSignature \time 18/1 fis1^\tweak extra-offset #'(-10.13 . 0.31) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.09 . 0.00) \espressivo^\tweak extra-offset #'(-0.28 . -0.14) \fermata a1_\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.85) \espressivo^\tweak extra-offset #'(0.11 . -0.14) \fermata cis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.09 . 1.82) \espressivo^\tweak extra-offset #'(-0.28 . -0.14) \fermata fis'1_\tweak extra-offset #'(-0.24 . 0.43) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.11 . -0.11) \fermata a'1^\tweak extra-offset #'(0.17 . -0.23) \fermata cis''1^\tweak extra-offset #'(-0.28 . -0.14) \fermata fis''1^\tweak extra-offset #'(-0.23 . -0.17) \fermata \once \override Accidental.extra-offset = #'(-0.45 . 0.00) eis''1^\tweak extra-offset #'(-0.28 . -0.80) \fermata cis''1^\tweak extra-offset #'(-0.23 . -0.20) \fermata b'1^\tweak extra-offset #'(-0.23 . 0.14) \fermata gis'1^\tweak extra-offset #'(-0.28 . -0.11) \fermata \once \override Accidental.extra-offset = #'(-0.23 . -0.11) eis'1^\tweak extra-offset #'(-0.23 . -0.51) \fermata cis'1^\tweak extra-offset #'(-0.17 . -0.03) \fermata b1^\tweak extra-offset #'(0.11 . -0.03) \fermata gis1^\tweak extra-offset #'(-0.34 . -0.31) \fermata \once \override Accidental.extra-offset = #'(-0.28 . 0.00) eis1^\tweak extra-offset #'(-0.28 . -0.20) \fermata cis1^\tweak extra-offset #'(-0.06 . -0.26) \fermata fis1
  % facsimile only: begin
  ^\tweak extra-offset #'(4.88 . 7.15) -\markup \fontsize #-0.4 \bold "11"
  % facsimile only: end
  ^\tweak extra-offset #'(0.11 . -0.14) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.30)) \euterpes-bars "47.4 84.35 120.64" \euterpes-places "12.45 15.35 17.28 19.5 21.54 24.61 27.57 29.5 31.43 33.36 35.47 37.4 40.47 43.31 45.36 | 49.33 52.4 55.59 57.58 59.39 61.38 63.32 65.31 67.18 69.34 71.33 73.43 75.25 77.24 79.23 82.36 | 86.28 89.46 91.56 93.38 95.32 97.99 101.11 103.05 105.09 106.97 108.84 110.89 113.96 116.74 118.68"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 \once \override Beam.positions = #'(1.7 . 2.7) fis8^\tweak extra-offset #'(-11.35 . -0.88) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.1 . -0.1) (1.0 . 0.2) (1.5 . -0.5) (0.0 . -0.1)) Slur gis16^( a \once \override Beam.positions = #'(-3.3 . -2.1) b cis' dis' eis' \once \override Beam.positions = #'(-2.1 . -1.1) fis' gis' a' b' \once \override Beam.positions = #'(-0.9 . -0.0) cis'' dis'' eis'' fis'') |
  \once \override Beam.positions = #'(0.3 . -1.1) \shape #'((0.1 . -0.2) (3.7 . 0.7) (0.4 . 0.6) (-0.0 . -0.5)) Slur fis''16^( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) e''! d''! cis'' \once \override Beam.positions = #'(-1.1 . -2.0) b' a' gis' fis' \once \override Beam.positions = #'(-2.4 . -3.1) e' d' cis' b \once \override Beam.positions = #'(2.5 . 1.1) a gis fis eis |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.8) fis8)[  \once \override BreathingSign.extra-offset = #'(-0.48 . 0.06) \breathe \shape #'((0.3 . -0.2) (1.0 . 0.1) (-2.4 . -0.5) (-0.3 . -0.3)) Slur gis16^( a] \stemNeutral b cis' d'! eis' \once \override Beam.positions = #'(-1.8 . -1.1) fis' gis' a' b' \once \override Beam.positions = #'(-0.8 . 0.1) cis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.17) d''! eis'' fis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.35)) \euterpes-bars "44.16 77.36 110.21 119.98" \euterpes-places "10.86 13.7 16.43 18.24 20.12 21.77 23.47 25.29 28.08 30.92 32.68 34.39 36.21 38.08 39.62 42.46 | 45.92 48.77 50.47 52.18 53.88 56.72 59.28 60.99 62.86 64.74 66.56 68.2 70.93 73.6 75.42 | 79.06 81.73 84.52 86.34 88.04 89.86 91.62 93.38 95.15 97.02 98.67 100.54 102.25 104.13 105.94 108.5 | 112.03 115.13 117.99"
  \once \override Beam.positions = #'(0.2 . -0.5) \shape #'((-0.3 . -0.1) (-3.0 . 0.2) (-4.1 . 2.3) (-0.0 . -0.1)) Slur fis''16^( eis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d''! cis'' \once \override Beam.positions = #'(-0.8 . -1.8) b' a' gis' fis' eis' d'! cis' b \once \override Beam.positions = #'(2.6 . 1.3) a gis fis eis |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.6) fis8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.09) \breathe \shape #'((0.1 . -0.3) (2.5 . 0.3) (1.5 . -0.4) (-0.1 . 0.0)) Slur gis16^( a] \stemNeutral \once \override Beam.positions = #'(-3.1 . -2.1) b cis' dis' eis' \once \override Beam.positions = #'(-1.9 . -1.1) fis' gis' a' b' \once \override Beam.positions = #'(-0.9 . 0.2) cis'' dis'' eis'' fis'') |
  \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((0.0 . -0.1) (0.6 . 0.7) (0.9 . 0.3) (0.4 . -0.4)) Slur fis''16^( \once \override Accidental.extra-offset = #'(-0.23 . 0.11) e''! d''! cis'' \once \override Beam.positions = #'(-1.1 . -1.8) b' a' gis' fis' e' d' cis' b \once \override Beam.positions = #'(2.8 . 1.1) a gis fis eis |
  fis4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.76)) \euterpes-bars "40.01 68.84 81.28 108.57 119.98" \euterpes-places "12.5 14.21 15.97 17.79 19.44 21.03 22.79 24.61 26.2 27.79 29.56 31.37 32.97 34.73 36.38 38.19 | 41.55 43.48 45.07 46.78 48.37 50.19 51.95 53.6 55.25 57.06 58.71 60.3 62.12 63.88 65.31 67.18 | 72.13 75.4 78.6 | 84.23 85.77 87.36 88.61 90.09 91.68 93.21 94.86 96.34 97.82 99.41 100.89 102.36 104.18 105.6 107.25 | 111.8 114.78 117.31"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.2 . -2.7) \shape #'((-0.3 . -0.0) (0.8 . 1.0) (0.4 . -0.4) (0.0 . -0.1)) Slur fis16^\tweak extra-offset #'(0.03 . 1.32) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-11.34 . -0.73) -\markup \fontsize #0.0 \bold "Accorde."  ^( a cis' fis') \once \override Beam.positions = #'(-3.4 . -1.9) \shape #'((-0.3 . -0.0) (0.4 . 0.5) (0.5 . -0.1) (0.1 . 0.1)) Slur a^( cis' fis' a') \once \override Beam.positions = #'(-2.6 . -1.0) \shape #'((-0.2 . -0.0) (0.6 . 0.7) (0.6 . -0.2) (0.3 . -0.0)) Slur cis'^( fis' a' cis'') \once \override Beam.positions = #'(-1.2 . 0.1) \shape #'((-0.1 . -0.2) (1.0 . 1.2) (1.4 . -0.4) (0.3 . -0.1)) Slur fis'^( a' cis'' fis'') |
  \once \override Beam.positions = #'(0.8 . -0.0) \shape #'((-0.0 . 0.0) (-0.3 . -0.3) (-0.3 . 0.4) (0.4 . -0.1)) Slur a''16^( fis'' cis'' a') \shape #'((-0.1 . -0.0) (-0.9 . -0.2) (-0.9 . 0.9) (0.3 . 0.0)) Slur fis''^( cis'' a' fis') \once \override Beam.positions = #'(-0.7 . -2.5) \shape #'((0.1 . 0.2) (-0.7 . -0.1) (-0.5 . 1.3) (0.7 . -0.2)) Slur cis''^( a' fis' cis') \once \override Beam.positions = #'(-1.2 . -3.3) \shape #'((-0.2 . 0.1) (-0.5 . 0.0) (-0.4 . 0.6) (0.3 . 0.0)) Slur a'^( fis' cis' a) |
  }
  fis4 r r2 |
  \repeat volta 2 { \shape #'((-0.2 . -0.0) (-0.1 . -1.2) (-0.4 . -1.1) (-0.7 . -0.2)) Slur fis16^\tweak extra-offset #'(-0.09 . -1.17) -\markup \fontsize #-0.2 "4 mal." ^( a cis' fis' \once \override Beam.positions = #'(-0.4 . 0.9) a' cis'' fis'' a'') \shape #'((0.0 . -0.1) (1.3 . 0.4) (1.1 . -0.3) (0.5 . -0.8)) Slur fis''^( cis'' a' fis' cis' a fis a |
  }
  fis4) r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
