\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 23 of this edition (Jul. Heinr. Zimmermann, 1898), page 16 of the scan.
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
  right-margin = 9.91\mm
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
  \translate #'(43.22 . -17.44) \fontsize #3.97 \concat { \bold "Fis-dur." }
  \translate #'(60.06 . -17.44) \fontsize #1.06 \concat { \bold "(Fa" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 \bold "-majeur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.5)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.77)
  \override Staff.KeySignature.padding = #0.03
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #1
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.44)) \euterpes-bars "120.29" \euterpes-places "14.84 19.73 25.54 30.88 36.28 41.06 46.75 52.38 57.73 62.45 67.85 73.2 78.83 84.17 89.86 95.21 100.32 105.67 111.19 116.25"
  \clef treble \key fis \major \once \omit Staff.TimeSignature \time 20/1 fis1^\tweak extra-offset #'(-13.37 . 0.14) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten."
  % facsimile only: begin
  ^\tweak extra-offset #'(-13.83 . 7.06) -\markup \fontsize #-1.4 \bold "18"
  % facsimile only: end
  _\tweak font-size #4.2 -\tweak extra-offset #'(-0.06 . -0.17) \espressivo^\tweak extra-offset #'(-0.28 . -0.17) \fermata ais1_\tweak font-size #4.2 -\tweak extra-offset #'(0.09 . 0.88) \espressivo^\tweak extra-offset #'(0.23 . -0.23) \fermata cis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . 1.85) \espressivo^\tweak extra-offset #'(-0.11 . -0.17) \fermata fis'1_\tweak extra-offset #'(-0.23 . 0.29) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.17) \fermata ais'1^\tweak extra-offset #'(-0.11 . -0.11) \fermata cis''1^\tweak extra-offset #'(0.11 . -0.12) \fermata fis''1^\tweak extra-offset #'(0.17 . -0.17) \fermata ais''1^\tweak extra-offset #'(-0.23 . -0.17) \fermata gis''1^\tweak extra-offset #'(-0.34 . 0.00) \fermata eis''1^\tweak extra-offset #'(0.23 . -0.06) \fermata cis''1^\tweak extra-offset #'(0.28 . -0.23) \fermata b'1^\tweak extra-offset #'(0.11 . -0.23) \fermata gis'1^\tweak extra-offset #'(-0.23 . 0.00) \fermata eis'1^\tweak extra-offset #'(-0.17 . -0.06) \fermata cis'1^\tweak extra-offset #'(-0.28 . -0.06) \fermata b1^\tweak extra-offset #'(-0.40 . -0.17) \fermata gis1^\tweak extra-offset #'(-0.34 . -0.28) \fermata eis1^\tweak extra-offset #'(-0.40 . -0.17) \fermata cis1^\tweak extra-offset #'(-0.45 . -0.34) \fermata fis1^\tweak extra-offset #'(-0.34 . -0.34) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.24)) \euterpes-bars "49.65 84.8 120.94" \euterpes-places "15.98 19.28 21.38 23.55 25.88 27.75 30.03 32.08 34.29 36.51 38.67 40.95 43.17 45.16 47.32 | 51.64 54.77 57.1 59.2 61.25 63.47 65.35 67.51 69.73 72 73.88 76.21 78.31 80.42 82.41 | 86.73 89.8 92.02 94.3 96.74 98.79 101.18 103.34 105.61 107.83 110.11 112.32 114.6 116.65 118.86"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \once \override Beam.positions = #'(1.7 . 2.7) fis8^\tweak extra-offset #'(-14.71 . 0.53) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.2 . -0.3) (-3.6 . -0.6) (0.7 . 0.9) (-0.3 . -1.2)) Slur gis16^( ais b cis' dis' eis' \once \override Beam.positions = #'(-1.6 . -2.6) fis' eis' dis' cis' b ais gis fis |
  gis8) \shape #'((0.1 . -0.2) (-1.1 . 0.5) (2.2 . -1.3) (-0.1 . -2.1)) Slur ais16^( b \once \override Beam.positions = #'(-2.5 . -1.6) cis' dis' eis' fis' \once \override Beam.positions = #'(-1.0 . -2.2) gis' fis' eis' dis' \stemDown \once \override Beam.positions = #'(-2.8 . -4.0) cis' b ais gis |
  \stemNeutral ais8) \shape #'(((-0.4 . -0.5) (-1.6 . 1.1) (1.2 . -0.6) (-1.1 . 1.7)) ((0.9 . 0.2) (0.5 . -0.2) (0.3 . 0.1) (-0.2 . -0.2))) Slur b16^( cis' dis' eis' fis' gis' \once \override Beam.positions = #'(-0.2 . -1.8) ais' gis' fis' eis' \once \override Beam.positions = #'(-2.2 . -3.5) dis' cis' b ais |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.04)) \euterpes-bars "49.59 84.85 121.08" \euterpes-places "14.22 17.46 19.85 22.12 24.23 26.62 28.72 31.17 33.33 35.66 37.82 40.27 42.48 44.93 47.09 | 51.81 54.94 57.27 59.2 61.37 63.53 65.52 67.62 69.84 72 73.99 76.21 78.48 80.53 82.58 | 86.79 90.03 92.08 94.47 96.74 98.9 101.18 103.45 105.73 107.83 110.11 112.27 114.6 116.7 118.92"
  \once \override Beam.positions = #'(-2.8 . -2.2) b8) \shape #'((-0.6 . -0.3) (-1.5 . 1.5) (1.2 . 0.1) (0.3 . -0.1)) Slur cis'16^( dis' eis' fis' gis' ais' \once \override Beam.positions = #'(-0.2 . -1.2) b' ais' gis' fis' \once \override Beam.positions = #'(-1.9 . -3.1) eis' dis' cis' b |
  cis'8) \shape #'((-0.5 . -1.5) (-1.5 . 0.7) (-0.7 . 0.4) (0.2 . -1.1)) Slur dis'16^( eis' \once \override Beam.positions = #'(-1.3 . -0.0) fis' gis' ais' b' \once \override Beam.positions = #'(0.1 . -0.9) cis'' b' ais' gis' \once \override Beam.positions = #'(-1.4 . -2.7) fis' eis' dis' cis' |
  \once \override Beam.positions = #'(-2.0 . -1.2) dis'8) \shape #'(((-0.4 . -0.3) (-1.5 . -0.4) (-3.2 . 1.0) (-0.2 . 1.0)) ((0.9 . 0.2) (0.7 . -0.0) (0.2 . 0.1) (0.0 . 0.1))) Slur eis'16^( fis' \once \override Beam.positions = #'(-0.9 . 0.0) gis' ais' b' cis'' \once \override Beam.positions = #'(0.2 . -0.4) dis'' cis'' b' ais' gis' fis' eis' dis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.73)) \euterpes-bars "49.71 84.8 121" \euterpes-places "14.1 17.4 19.79 22.07 24.28 26.56 28.72 31.17 33.38 35.55 37.88 40.32 42.54 44.76 47.2 | 51.7 54.88 57.16 59.15 61.2 63.41 65.46 67.56 69.78 71.94 73.99 76.15 78.31 80.48 82.58 | 86.67 89.86 92.02 94.41 96.68 98.84 101.12 103.45 105.56 107.72 110.16 112.32 114.54 116.65 119.03"
  eis'8) \shape #'((-0.3 . -0.2) (0.9 . 1.2) (3.7 . -0.2) (0.3 . -0.1)) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.8 . 0.2) ais' b' cis'' dis'' \once \override Beam.positions = #'(0.6 . -0.2) eis'' dis'' cis'' b' ais' gis' fis' eis' |
  \once \override Beam.positions = #'(-1.0 . -0.4) fis'8) \shape #'((-0.2 . -0.2) (0.8 . 2.1) (3.8 . -1.4) (0.5 . 0.1)) Slur gis'16^( ais' b' cis'' dis'' eis'' \once \override Beam.positions = #'(0.8 . -0.1) fis'' eis'' dis'' cis'' \once \override Beam.positions = #'(-0.3 . -1.2) b' ais' gis' fis' |
  \once \override Beam.positions = #'(-0.8 . -0.8) gis'8) \shape #'(((-0.3 . -0.2) (0.4 . 1.5) (2.1 . -0.8) (-0.2 . -0.2)) ((1.0 . 0.0) (1.0 . -0.2) (0.2 . -0.4) (-0.1 . -0.1))) Slur ais'16^( b' \once \override Beam.positions = #'(-0.3 . 0.2) cis'' dis'' eis'' fis'' \once \override Beam.positions = #'(0.5 . -0.0) gis'' fis'' eis'' dis'' \once \override Beam.positions = #'(-0.1 . -0.9) cis'' b' ais' gis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.59)) \euterpes-bars "49.65 84.74 121" \euterpes-places "14.28 17.52 19.91 22.12 24.28 26.62 28.78 31.17 33.38 35.6 37.88 40.21 42.48 44.7 47.09 | 51.7 55 57.1 59.15 61.25 63.36 65.46 67.51 69.73 71.94 73.88 76.15 78.31 80.42 82.52 | 86.67 89.92 92.02 94.35 96.68 98.79 101.18 103.39 105.61 107.77 110.05 112.21 114.48 116.65 118.81"
  ais'8) \shape #'((-0.5 . -0.3) (0.5 . 1.5) (0.9 . -0.1) (0.1 . 0.0)) Slur b'16^( cis'' \once \override Beam.positions = #'(0.2 . 0.8) dis'' eis'' fis'' gis'' \once \override Beam.positions = #'(0.8 . 0.2) ais'' gis'' fis'' eis'' dis'' cis'' b' ais' |
  \once \override Beam.positions = #'(-0.9 . -0.2) gis'8) \shape #'((-0.5 . -0.4) (0.2 . 1.2) (0.7 . -0.4) (-0.3 . -0.2)) Slur ais'16^( b' \once \override Beam.positions = #'(0.1 . 0.9) cis'' dis'' eis'' fis'' \once \override Beam.positions = #'(0.9 . 0.2) gis'' fis'' eis'' dis'' \once \override Beam.positions = #'(-0.1 . -0.9) cis'' b' ais' gis' |
  fis'8) \shape #'(((-0.3 . -0.2) (-1.5 . 0.1) (-1.1 . 0.3) (-0.3 . 0.6)) ((1.1 . 0.2) (0.9 . 0.1) (0.4 . -0.1) (-0.0 . -0.0))) Slur gis'16^( ais' \once \override Beam.positions = #'(-0.8 . 0.1) b' cis'' dis'' eis'' \once \override Beam.positions = #'(0.8 . 0.1) fis'' eis'' dis'' cis'' b' ais' gis' fis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.38)) \euterpes-bars "49.82 84.74 120.97" \euterpes-places "14.33 17.57 19.85 22.24 24.46 26.67 28.89 31.28 33.38 35.72 37.99 40.32 42.6 44.87 47.26 | 51.58 55 57.1 59.2 61.31 63.53 65.63 67.62 69.9 72.06 74.05 76.15 78.48 80.53 82.52 | 86.73 89.86 92.08 94.35 96.8 98.84 101.23 103.39 105.61 107.66 110.22 112.21 114.6 116.65 118.92"
  eis'8) \shape #'((-0.6 . -0.4) (0.4 . 0.8) (2.0 . 0.0) (-0.2 . -0.0)) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.9 . 0.2) ais' b' cis'' dis'' \once \override Beam.positions = #'(0.2 . -0.5) eis'' dis'' cis'' b' ais' gis' fis' eis' |
  \once \override Beam.positions = #'(-2.0 . -1.3) dis'8) \shape #'((-0.0 . -0.4) (0.7 . 0.3) (1.0 . 0.9) (0.1 . -0.0)) Slur eis'16^( fis' \once \override Beam.positions = #'(-1.0 . -0.1) gis' ais' b' cis'' dis'' cis'' b' ais' \once \override Beam.positions = #'(-1.1 . -2.3) gis' fis' eis' dis' |
  cis'8) \shape #'(((-0.2 . -0.2) (0.4 . 0.1) (-1.3 . 0.7) (-0.5 . 0.9)) ((1.0 . 0.5) (0.8 . -0.1) (0.2 . -0.2) (-0.0 . 0.0))) Slur dis'16^( eis' \once \override Beam.positions = #'(-1.3 . -0.3) fis' gis' ais' b' \once \override Beam.positions = #'(0.1 . -0.9) cis'' b' ais' gis' \once \override Beam.positions = #'(-1.3 . -2.6) fis' eis' dis' cis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.14)) \euterpes-bars "45.21 77.52 109.42 120.23" \euterpes-places "14.33 17.23 19.11 21.1 22.98 24.97 26.9 28.83 30.83 32.82 34.92 36.8 38.56 40.72 42.83 | 46.86 49.82 51.7 53.8 55.68 57.67 59.72 61.48 63.53 65.4 67.22 69.38 71.32 73.2 75.3 | 79.28 82.12 84.23 86.22 88.27 90.2 91.91 94.07 95.94 97.99 99.93 101.63 103.51 105.33 107.26 | 111.19 114.69 117.84"
  \once \override Beam.positions = #'(-3.2 . -2.4) b8) \shape #'((-0.6 . -0.5) (-1.8 . 0.2) (1.0 . -0.1) (0.1 . 1.0)) Slur cis'16^( dis' eis' fis' gis' ais' b' ais' gis' fis' eis' dis' cis' b |
  ais8) \shape #'((0.1 . -0.1) (-3.3 . -0.3) (1.6 . 1.5) (0.6 . 1.2)) Slur b16^( cis' \once \override Beam.positions = #'(-2.1 . -1.0) dis' eis' fis' gis' \once \override Beam.positions = #'(-0.1 . -1.4) ais' gis' fis' eis' \once \override Beam.positions = #'(-2.1 . -3.4) dis' cis' b ais |
  \stemDown \once \override Beam.positions = #'(-4.1 . -3.2) gis8) \shape #'((-0.2 . -0.2) (-1.2 . 0.6) (-0.7 . -0.3) (-0.3 . -1.4)) Slur ais16^( b \stemNeutral cis' dis' eis' fis' gis' fis' eis' dis' \stemDown \once \override Beam.positions = #'(-2.7 . -3.9) cis' b ais gis |
  \stemNeutral fis4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.04)) \euterpes-bars "42.6 70.59 81.21 110.68 120.46" \euterpes-places "16.21 17.91 19.39 21.04 22.64 24.4 25.82 27.53 29.35 30.94 32.59 34.35 36 37.65 39.24 41.01 | 44.36 45.9 47.72 49.19 50.67 52.44 53.97 55.68 57.1 58.98 60.74 62.22 63.81 65.46 67.17 68.93 | 74.11 78.31 | 84.57 86.22 87.81 89.46 91.11 92.76 94.35 95.94 97.54 99.3 101.01 102.66 104.3 105.9 107.55 109.2 | 114.37 118.23"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \repeat volta 2 { \shape #'((0.3 . 0.7) (0.9 . 1.0) (0.2 . -0.2) (0.0 . -0.0)) Slur fis16^\tweak extra-offset #'(-3.45 . 1.21) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-14.88 . -0.84) -\markup \fontsize #0.0 \bold "Accorde."  ^( ais cis' fis') \once \override Beam.positions = #'(-3.8 . -2.1) \shape #'((0.2 . 0.5) (0.8 . 0.8) (0.1 . -0.3) (-0.1 . -0.1)) Slur ais^( cis' fis' ais') \once \override Beam.positions = #'(-2.6 . -1.0) \shape #'((0.2 . 0.2) (0.8 . 1.0) (0.5 . -0.2) (-0.0 . -0.1)) Slur cis'^( fis' ais' cis'') \shape #'((0.3 . 0.7) (0.8 . 0.9) (0.5 . -0.2) (-0.1 . -0.2)) Slur fis'^( ais' cis'' fis'') |
  \once \override Beam.positions = #'(0.8 . -0.1) \shape #'((0.1 . -0.0) (0.0 . -0.1) (-0.1 . 0.1) (0.1 . 0.2)) Slur ais''16^( fis'' cis'' ais') \shape #'((0.3 . -0.1) (-0.3 . -0.3) (-0.6 . 0.9) (-0.1 . 0.4)) Slur fis''^( cis'' ais' fis') \once \override Beam.positions = #'(-0.8 . -2.3) \shape #'((0.3 . 0.0) (-0.4 . -0.1) (-0.8 . 1.0) (-0.3 . 0.8)) Slur cis''^( ais' fis' cis') \once \override Beam.positions = #'(-1.8 . -3.4) \shape #'((0.4 . -0.2) (-0.3 . -0.2) (-0.7 . 0.7) (-0.2 . 0.5)) Slur ais'^( fis' cis' ais) |
  }
  fis2 r^\tweak extra-offset #'(-0.17 . -0.17) \fermata |
  \repeat volta 2 { \shape #'((-0.2 . 0.3) (-0.1 . -0.4) (1.1 . 0.0) (0.3 . -0.2)) Slur fis16^\tweak extra-offset #'(-0.32 . -0.06) -\markup \fontsize #-0.2 "4 mal." ^( ais cis' fis' \once \override Beam.positions = #'(-0.3 . 0.1) ais' cis'' fis'' ais'') \once \override Beam.positions = #'(0.8 . -0.9) \shape #'((-0.3 . -0.2) (-1.1 . 0.6) (-1.0 . 1.1) (-0.2 . 0.6)) Slur ais''^( fis'' cis'' ais' \once \override Beam.positions = #'(-1.8 . -4.1) fis' cis' ais fis) |
  }
  fis2 r^\tweak extra-offset #'(0.06 . -0.23) \fermata \bar ".|:-||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.01)) \euterpes-bars "13.19 52.05 65.01 105.05 120.17" \euterpes-places "17.06 18.94 20.7 23.43 26.5 28.27 30.2 32.93 35.83 37.71 39.64 41.35 44.19 46.18 48.17 50.33 | 56.99 61.47 | 68.65 70.69 72.97 76.1 78.31 80.59 82.52 85.93 87.98 90.09 92.3 94.24 96.4 98.56 100.84 102.94 | 108.63 112.61 116.19"
  \repeat volta 2 { \once \override Beam.positions = #'(-4.4 . -2.4) \shape #'((-0.5 . 0.2) (-2.0 . -0.8) (1.2 . 1.2) (0.1 . 0.1)) Slur fisis16^\tweak extra-offset #'(-0.26 . 0.74) -\markup \fontsize #-0.2 "4 mal." ^( ais cis' e' fisis' ais' cis'' e'') \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((-0.0 . -0.1) (-1.3 . 0.2) (-0.6 . 0.7) (-0.2 . -0.0)) Slur fisis''^( e'' cis'' ais' \once \override Beam.positions = #'(-1.3 . -3.2) fisis'! e' cis' ais) |
  }
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) fisis2 r^\tweak extra-offset #'(-0.06 . -0.34) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -1.8) \shape #'((-0.0 . 0.3) (-0.6 . 0.0) (1.1 . 0.7) (-0.0 . 0.0)) Slur gis16^( b cis' eis'! \once \override Beam.positions = #'(-1.1 . 0.2) gis' b' cis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) eis''!) \once \override Beam.positions = #'(0.8 . 0.0) \shape #'((-0.3 . -0.2) (-0.4 . -0.3) (1.5 . -1.2) (-0.0 . -0.2)) Slur gis''^( eis'' cis'' b' \once \override Beam.positions = #'(-0.8 . -3.1) gis' eis' cis' b) |
  }
  \shape #'((-0.4 . -0.0) (-0.7 . 0.1) (0.2 . 0.2) (0.1 . -0.1)) Slur gis4^( cis') fis2^\tweak extra-offset #'(0.00 . -0.29) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.17)) \euterpes-bars "39.92 63.58 88.78 113.18 120.29" \euterpes-places "16.04 17.57 19.11 20.7 21.95 23.6 25.19 26.62 27.92 29.52 31 32.59 33.95 35.43 36.97 38.67 | 41.52 43.11 44.53 46.07 47.32 48.91 50.33 52.04 53.29 54.94 56.36 57.9 59.32 61.69 | 64.95 66.37 67.91 69.16 70.92 72.06 73.82 75.24 76.95 78.14 79.85 81.21 82.86 84.11 85.88 87.3 | 90.14 91.51 93.04 94.41 95.94 97.25 98.73 99.98 101.69 102.88 104.36 105.73 107.43 108.57 110.16 111.53 | 114.66 118.12"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \once \override Beam.positions = #'(2.4 . 3.2) \shape #'((0.1 . -0.2) (-2.0 . -0.7) (3.1 . -0.6) (0.0 . 0.0)) Slur fis16^\tweak extra-offset #'(-14.77 . -0.86) -\markup \fontsize #-0.4 \bold "Terzen." ^( ais gis b \once \override Beam.positions = #'(-3.8 . -3.1) ais cis' b dis' cis' eis' dis' fis' eis' gis' fis' ais') |
  \once \override Beam.positions = #'(-0.8 . -0.3) \shape #'((-0.5 . -0.2) (-2.2 . 0.2) (2.7 . -0.2) (0.2 . -0.4)) Slur gis'^( b' ais' cis'' b' dis'' cis'' eis'' \once \override Beam.positions = #'(0.2 . 0.7) dis'' fis'' eis'' gis''
  % facsimile only: begin
  _\tweak extra-offset #'(0.25 . -6.32) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  fis''8) r^\tweak extra-offset #'(-0.06 . -0.23) \fermata |
  \once \override Beam.positions = #'(0.9 . 0.5) \shape #'((-0.3 . -0.0) (-3.0 . -0.1) (1.6 . 0.3) (-0.1 . 0.2)) Slur gis''16^( eis'' fis'' dis'' eis'' cis'' dis'' b' \once \override Beam.positions = #'(-0.3 . -1.0) cis'' ais' b' gis' ais' fis' gis' eis') |
  \shape #'((-0.5 . -0.2) (1.4 . 1.1) (1.6 . 0.1) (0.5 . -0.2)) Slur fis'16^( dis' eis' cis' dis' b cis' ais \once \override Beam.positions = #'(3.0 . 2.1) b gis ais fis gis dis eis cis |
  fis2) r^\tweak extra-offset #'(-0.06 . -0.17) \fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
