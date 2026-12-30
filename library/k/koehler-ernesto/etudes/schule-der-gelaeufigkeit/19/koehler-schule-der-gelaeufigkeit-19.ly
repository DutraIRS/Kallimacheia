\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 19 of this edition (Jul. Heinr. Zimmermann, 1898), page 13 of the scan.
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
  right-margin = 11.30\mm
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
  \translate #'(45.78 . -15.01) \fontsize #3.28 \concat { \bold "H-dur." }
  \translate #'(59.68 . -15.07) \fontsize #0.96 \concat { \bold "(Si-majeur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.49)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.87)
  \override Staff.KeySignature.padding = #0.03
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.94)) \euterpes-bars "119.31" \euterpes-places "13 19.27 25.04 30.58 36.51 42.67 48.32 54.26 59.85 65.67 71.61 77.88 83.7 89.75 95.46 101.56 107.44 113.99"
  \once \override Staff.KeySignature.extra-offset = #'(-0.29 . 0) \clef treble \key b \major \once \omit Staff.TimeSignature \time 18/1 b1^\tweak extra-offset #'(-11.53 . -1.24) -\markup \fontsize #0.0 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.08 . 0.91) \espressivo^\tweak extra-offset #'(0.06 . -0.20) \fermata dis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.25 . 1.93) \espressivo^\tweak extra-offset #'(-0.23 . -0.14) \fermata fis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.25 . 2.89) \espressivo^\tweak extra-offset #'(-0.17 . 0.00) \fermata b'1_\tweak extra-offset #'(0.10 . 0.36) -\markup \fontsize #0.3 \italic "simile" ^\tweak extra-offset #'(0.06 . -0.17) \fermata dis''1^\tweak extra-offset #'(0.06 . -0.25) \fermata fis''1^\tweak extra-offset #'(-0.17 . -0.11) \fermata b''1^\tweak extra-offset #'(-0.17 . -0.03) \fermata ais''1^\tweak extra-offset #'(-0.23 . -0.17) \fermata fis''1^\tweak extra-offset #'(0.06 . -0.23) \fermata e''1^\tweak extra-offset #'(0.11 . -0.11) \fermata cis''1^\tweak extra-offset #'(0.11 . -0.08) \fermata ais'1^\tweak extra-offset #'(-0.17 . -0.11) \fermata fis'1^\tweak extra-offset #'(-0.28 . -0.17) \fermata e'1^\tweak extra-offset #'(-0.23 . -0.20) \fermata cis'1^\tweak extra-offset #'(0.00 . -0.14) \fermata ais1^\tweak extra-offset #'(-0.23 . -0.20) \fermata fis1^\tweak extra-offset #'(0.00 . -0.20) \fermata b1
  % facsimile only: begin
  ^\tweak extra-offset #'(4.80 . 8.15) -\markup \fontsize #-1.1 \bold "15"
  % facsimile only: end
  ^\tweak extra-offset #'(-0.28 . -0.25) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.15)) \euterpes-bars "49.17 84.83 119.98" \euterpes-places "14.64 17.86 20.06 22.49 24.64 26.79 28.88 31.31 33.51 35.77 37.98 40.18 42.27 44.59 46.85 | 51.2 54.48 56.8 58.95 61.21 63.41 65.56 67.71 69.91 71.94 74.09 76.35 78.61 80.87 82.91 | 87.26 90.43 92.63 94.72 96.81 99.02 101.16 103.31 105.35 107.55 109.41 111.28 113.31 115.69 117.61"
  \once \override Staff.KeySignature.extra-offset = #'(-0.34 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \once \override Beam.positions = #'(-3.1 . -2.1) b8^\tweak extra-offset #'(-13.48 . 0.02) -\markup \fontsize #-0.0 \bold "Diatonische Tonleiter." \shape #'((-0.4 . -0.3) (-1.5 . 1.2) (0.4 . -1.0) (-0.6 . 0.6)) Slur cis'16^( dis' e' fis' gis' ais' \once \override Beam.positions = #'(-0.1 . -1.2) b' ais' gis' fis' e' dis' cis' b |
  cis'8) \shape #'((0.0 . -0.9) (3.2 . 1.8) (0.9 . -0.5) (-0.2 . -0.8)) Slur dis'16^( e' \once \override Beam.positions = #'(-1.5 . -0.4) fis' gis' ais' b' \once \override Beam.positions = #'(0.0 . -1.1) cis'' b' ais' gis' \once \override Beam.positions = #'(-1.6 . -2.7) fis' e' dis' cis' |
  \once \override Beam.positions = #'(-1.9 . -1.2) dis'8) \shape #'(((-0.2 . 0.1) (0.3 . 0.9) (-1.3 . -0.2) (-0.8 . 0.3)) ((0.7 . 0.1) (0.5 . -0.1) (-0.0 . -0.1) (-0.2 . 0.1))) Slur e'16^( fis' \once \override Beam.positions = #'(-0.8 . 0.1) gis' ais' b' cis'' \once \override Beam.positions = #'(0.3 . -0.8) dis'' cis'' b' ais' gis' fis' e' dis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.12)) \euterpes-bars "47.13 82.8 120.15" \euterpes-places "13.06 16.22 18.48 20.8 22.89 24.98 27.24 29.39 31.65 33.68 35.83 38.15 40.41 42.56 44.76 | 49.06 52.5 54.59 56.63 58.89 61.04 63.07 65.39 67.48 69.74 72 74.09 76.13 78.5 80.42 | 84.83 87.94 90.43 92.74 95 97.38 99.58 101.84 104.22 106.36 108.68 111.05 113.37 115.69 118.12"
  e'8) \shape #'((-0.4 . 0.1) (0.7 . 1.9) (3.7 . -1.2) (0.4 . 0.1)) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.9 . -0.2) ais' b' cis'' dis'' \once \override Beam.positions = #'(0.2 . -0.4) e'' dis'' cis'' b' ais' gis' fis' e' |
  fis'8) \shape #'((-0.4 . -0.1) (0.6 . 1.6) (1.6 . -0.6) (0.6 . -0.1)) Slur gis'16^( ais' \once \override Beam.positions = #'(-0.4 . 0.0) b' cis'' dis'' e'' \once \override Beam.positions = #'(0.2 . -0.3) fis'' e'' dis'' cis'' \once \override Beam.positions = #'(-0.5 . -1.1) b' ais' gis' fis' |
  \once \override Beam.positions = #'(-1.0 . -0.5) gis'8) \shape #'(((-0.3 . -0.2) (0.6 . 0.9) (0.8 . -0.4) (-0.2 . 0.1)) ((0.8 . -0.0) (0.6 . -0.3) (-0.1 . -0.2) (-0.1 . -0.1))) Slur ais'16^( b' \once \override Beam.positions = #'(-0.3 . 0.2) cis'' dis'' e'' fis'' gis'' fis'' e'' dis'' \once \override Beam.positions = #'(-0.2 . -0.8) cis'' b' ais' gis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.44)) \euterpes-bars "48.49 84.27 120.1" \euterpes-places "13.06 16.33 18.48 20.91 23.34 25.55 27.81 30.24 32.33 34.76 37.13 39.22 41.6 43.97 46.23 | 50.53 53.69 55.84 58.1 60.19 62.39 64.6 66.8 68.95 71.1 73.36 75.45 77.6 79.86 81.95 | 86.13 89.3 91.61 93.65 95.85 98 100.2 102.41 104.55 106.87 109.08 111.22 113.37 115.58 117.67"
  ais'8^\tweak extra-offset #'(84.40 . 0.82) -\markup \override #'(thickness . 2.3) \override #'(off . 0.31) \draw-dotted-line #'(22.69 . 0.00)^\tweak extra-offset #'(0.02 . 0.15) -\markup \fontsize #1.1 "Diese Takte können infolge der Schwierigkeit vorläufig übersprungen werden."  ) \shape #'((-0.1 . -0.0) (1.1 . 0.4) (1.4 . -0.3) (0.5 . -0.0)) Slur b'16^( cis'' dis'' e'' fis'' gis'' \once \override Beam.positions = #'(1.0 . 0.6) ais'' gis'' fis'' e'' dis'' cis'' b' ais' |
  b'8) \shape #'((-0.3 . -0.1) (-1.4 . 0.1) (1.2 . -0.5) (0.4 . 0.2)) Slur cis''16^( dis'' e'' fis'' gis'' ais'' \once \override Beam.positions = #'(0.8 . 0.3) b'' ais'' gis'' fis'' e'' dis'' cis'' b' |
  ais'8) \shape #'(((-0.3 . -0.1) (-1.5 . -0.5) (-3.0 . 0.7) (-0.0 . 0.9)) ((0.8 . 0.0) (0.6 . -0.2) (-0.1 . -0.3) (-0.3 . -0.1))) Slur b'16^( cis'' dis'' e'' fis'' gis'' \once \override Beam.positions = #'(0.9 . 0.2) ais'' gis'' fis'' e'' \once \override Beam.positions = #'(-0.1 . -0.8) dis'' cis'' b' ais' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.28)) \euterpes-bars "48.72 84.38 120.1" \euterpes-places "13.17 16.56 18.76 21.08 23.51 25.71 27.92 30.46 32.44 34.93 37.19 39.34 41.77 44.14 46.51 | 50.69 53.86 56.06 58.27 60.36 62.51 64.77 66.8 69.06 71.21 73.47 75.67 77.82 80.03 82.06 | 86.24 89.46 91.78 93.82 95.96 98.11 100.37 102.63 104.67 106.93 109.13 111.39 113.6 115.74 117.78"
  \once \override Beam.positions = #'(-0.9 . -0.4) gis'8^\tweak extra-offset #'(-2.31 . -0.11) -\markup \override #'(thickness . 2.3) \override #'(off . 0.31) \draw-dotted-line #'(38.06 . 0.00) ) \shape #'((-0.4 . -0.1) (-1.5 . -0.4) (-0.9 . 0.8) (0.4 . -0.1)) Slur ais'16^( b' cis'' dis'' e'' fis'' \once \override Beam.positions = #'(0.5 . -0.0) gis'' fis'' e'' dis'' \once \override Beam.positions = #'(-0.2 . -0.8) cis'' b' ais'^\tweak extra-offset #'(4.78 . -2.99) -\markup \override #'(thickness . 2.3) \override #'(off . 0.31) \draw-dotted-line #'(0.00 . -1.55) gis' |
  fis'8) \shape #'((-0.4 . -0.1) (0.4 . 0.6) (1.1 . -0.6) (0.2 . -0.1)) Slur gis'16^( ais' \once \override Beam.positions = #'(-0.3 . 0.2) b' cis'' dis'' e'' fis'' e'' dis'' cis'' \once \override Beam.positions = #'(-0.5 . -1.1) b' ais' gis' fis' |
  e'8) \shape #'(((-0.3 . -0.1) (0.4 . 1.3) (2.2 . -0.1) (-0.1 . 0.5)) ((0.6 . 0.3) (0.3 . 0.0) (-0.2 . 0.1) (-0.4 . 0.2))) Slur fis'16^( gis' \once \override Beam.positions = #'(-0.8 . 0.1) ais' b' cis'' dis'' \once \override Beam.positions = #'(0.6 . -0.5) e'' dis'' cis'' b' ais' gis' fis' e' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.60)) \euterpes-bars "48.43 84.1 119.96" \euterpes-places "12.94 16.39 18.48 20.85 23.23 25.55 27.75 30.18 32.33 34.7 37.02 39.22 41.54 43.91 46.23 | 50.58 53.69 55.78 58.04 60.13 62.34 64.65 66.69 68.95 71.04 73.36 75.45 77.65 79.86 81.84 | 85.9 89.18 91.44 93.53 95.68 97.94 100.09 102.41 104.5 106.76 108.96 111.11 113.37 115.46 117.61"
  \once \override Beam.positions = #'(-2.1 . -1.4) dis'8) \shape #'((-0.6 . -0.2) (0.6 . 0.6) (2.9 . -0.0) (0.7 . -0.0)) Slur e'16^( fis' \once \override Beam.positions = #'(-1.0 . 0.1) gis' ais' b' cis'' \once \override Beam.positions = #'(0.2 . -0.5) dis'' cis'' b' ais' gis' fis' e' dis' |
  \once \override Beam.positions = #'(-2.6 . -1.6) cis'8) \shape #'((-0.6 . -0.4) (-1.7 . 0.3) (-0.6 . 1.3) (0.6 . 0.0)) Slur dis'16^( e' \once \override Beam.positions = #'(-1.2 . -0.3) fis' gis' ais' b' \once \override Beam.positions = #'(0.0 . -1.1) cis'' b' ais' gis' \once \override Beam.positions = #'(-1.5 . -2.6) fis' e' dis' cis' |
  \once \override Beam.positions = #'(-3.1 . -2.2) b8) \shape #'(((-0.2 . 0.0) (2.6 . 1.6) (3.1 . -0.5) (-0.1 . 1.2)) ((0.9 . 0.8) (0.6 . 0.3) (0.4 . 0.4) (-0.5 . 0.5))) Slur cis'16^( dis' e' fis' gis' ais' \once \override Beam.positions = #'(-0.2 . -1.1) b' ais' gis' fis' e' dis' cis' b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.77)) \euterpes-bars "44.37 76.81 108.68 119.42" \euterpes-places "13.17 15.99 18.2 20.23 22.15 24.02 26.11 28.03 30.12 31.82 34.14 36.06 38.15 40.07 42.1 | 46.12 49 50.92 52.96 54.93 56.86 58.89 60.75 62.9 64.94 66.75 68.72 70.59 72.74 74.71 | 78.78 81.78 83.64 85.45 87.37 89.63 91.56 93.48 95.23 97.26 99.24 101.22 102.97 104.89 106.93 | 110.55 113.97 116.82"
  ais8) \shape #'((-0.4 . -1.0) (0.4 . 0.8) (0.6 . -1.8) (-0.8 . -2.2)) Slur b16^( cis' \once \override Beam.positions = #'(-2.3 . -1.2) dis' e' fis' gis' ais' gis' fis' e' \once \override Beam.positions = #'(-2.5 . -3.6) dis' cis' b ais |
  gis8) \shape #'((-0.1 . 0.0) (-1.4 . 0.7) (1.4 . 0.2) (0.5 . -1.1)) Slur ais16^( b \once \override Beam.positions = #'(-2.6 . -1.6) cis' dis' e' fis' \once \override Beam.positions = #'(-1.0 . -2.2) gis' fis' e' dis' \stemDown \once \override Beam.positions = #'(-2.8 . -4.0) cis' b ais gis |
  \stemNeutral \once \override Beam.positions = #'(1.9 . 2.6) fis8) \shape #'((0.2 . -0.1) (-1.1 . -1.0) (-0.5 . 0.4) (0.1 . -1.0)) Slur gis16^( ais b cis' dis' e' \once \override Beam.positions = #'(-1.2 . -2.7) fis' e' dis' cis' b ais gis fis |
  b4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.67)) \euterpes-bars "59.12 104.45 119.81" \euterpes-places "15.32 18.09 20.85 23.68 26.34 28.88 31.82 34.47 37.02 39.79 42.56 45.27 47.93 50.64 53.29 55.95 | 61.21 63.81 66.63 69.18 71.83 74.71 77.43 80.14 82.97 85.57 88.39 90.99 93.7 96.47 99.24 101.79 | 108.34 112.67 116.42"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.2 . 0) \time 4/4 \repeat volta 2 { \shape #'((-0.8 . 1.3) (-0.6 . -0.9) (1.4 . 1.1) (0.3 . 1.4)) Slur b16^\tweak extra-offset #'(-2.86 . 1.18) -\markup \fontsize #-0.3 "4 mal."^\tweak extra-offset #'(-13.88 . -0.85) -\markup \fontsize #-0.0 \bold "Accorde."  _( dis fis b) \shape #'((-0.8 . 0.7) (-0.6 . -0.3) (0.8 . 0.6) (0.3 . 1.3)) Slur dis'_( fis b dis') \shape #'((0.5 . 0.1) (0.9 . -0.2) (-0.6 . -0.2) (-0.2 . -0.0)) Slur fis'^( b dis' fis') \shape #'((0.2 . 0.0) (0.6 . -0.2) (-0.7 . -0.3) (-0.3 . -0.1)) Slur b'^( dis' fis' b') |
  \shape #'((-0.1 . -0.1) (0.2 . 0.1) (0.3 . -0.3) (-0.1 . -0.5)) Slur dis''16^( fis'' dis'' b') \shape #'((-0.4 . -0.7) (-0.3 . 0.7) (1.4 . -0.7) (0.3 . -1.4)) Slur fis'^( dis'' b' fis') \shape #'((-0.4 . -1.1) (0.5 . 1.5) (2.2 . -1.5) (0.5 . -1.3)) Slur dis'^( b' fis' dis') \shape #'((-0.3 . -0.7) (-0.9 . 0.0) (1.4 . -0.5) (0.3 . -1.0)) Slur b^( fis' dis' b) |
  }
  b4 r r2 \bar ".|:-||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.31)) \euterpes-bars "12.49 51.32 66.07 107.33 119.87" \euterpes-places "16.16 18.37 20.57 22.95 25.09 27.07 29.22 31.48 33.85 35.94 38.09 40.41 42.61 44.87 47.02 49.28 | 55.16 58.87 62.34 | 70.08 72.28 74.43 77.77 80.87 83.08 85.11 88.39 90.54 92.63 94.78 97.04 98.96 101.16 103.14 105.23 | 111.79 114.87 117.04"
  \once \override Staff.KeySignature.extra-offset = #'(0.33 . 0) \repeat volta 2 { \shape #'((0.1 . -0.2) (-0.2 . -0.7) (0.7 . -0.8) (-0.1 . -0.3)) Slur b16^\tweak extra-offset #'(-0.42 . -1.02) -\markup \fontsize #-0.3 "4 mal." ^( dis fis b dis' fis' b' dis'') \once \override Beam.positions = #'(0.2 . -1.1) \shape #'((-0.1 . -0.2) (-1.0 . -0.6) (-0.2 . -0.2) (-0.1 . 0.1)) Slur fis''^( dis'' b' fis' dis' b fis dis) |
  }
  b4 r r2 |
  \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -1.7) \shape #'((-0.3 . 0.3) (1.6 . 2.2) (2.9 . 0.3) (0.1 . 0.2)) Slur bis16^\tweak extra-offset #'(-0.54 . 0.52) -\markup \fontsize #-0.3 "4 mal." ^( dis' fis' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) a' \once \override Beam.positions = #'(-1.0 . 0.1) bis' dis'' fis'' a'') \once \override Beam.positions = #'(0.2 . -1.2) \shape #'((-0.1 . -0.1) (-2.3 . -0.3) (-0.7 . 1.0) (-0.3 . -0.2)) Slur a''^( fis'' dis'' bis' \once \override Beam.positions = #'(-1.7 . -2.9) a' fis' dis' bis) |
  }
  bis4 r r2 \bar ".|:-||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.69)) \euterpes-bars "12.26 55.62 72.17 120.29" \euterpes-places "15.94 18.25 20.52 24.08 26.28 28.71 31.03 34.47 36.9 39.11 41.48 43.86 46.34 48.55 50.81 53.29 | 59.51 63.52 67.54 | 84.1 86.3 88.39 90.71 93.03 95.23 97.38 99.64 101.67 104.05 106.42 108.45 110.66 112.98 115.29 117.78"
  \once \override Staff.KeySignature.extra-offset = #'(0.25 . 0) \repeat volta 2 { \once \override Beam.positions = #'(-2.6 . -1.2) \shape #'((-0.3 . -0.2) (-0.8 . -0.9) (-1.7 . 0.1) (0.2 . 0.3)) Slur cis'16^\tweak extra-offset #'(-0.54 . -0.16) -\markup \fontsize #-0.3 "4 mal." ^( e' fis' ais'! \once \override Beam.positions = #'(-1.0 . 0.2) cis'' e'' fis'' ais''!) \once \override Beam.positions = #'(0.1 . -1.1) \shape #'((-0.4 . -0.1) (-1.5 . -0.1) (0.7 . 0.6) (0.2 . -0.2)) Slur ais''^( fis'' e'' cis'' \once \override Beam.positions = #'(-1.7 . -2.7) ais' fis' e' cis') |
  }
  \shape #'((0.0 . -0.2) (-0.2 . 0.1) (0.6 . -0.3) (-0.1 . -0.0)) Slur dis'4^( fis') b2^\tweak extra-offset #'(6.63 . 0.60) -\markup \fontsize #-0.5 \bold "Terzen." ^\tweak extra-offset #'(-0.17 . -0.17) \fermata \bar "||" |
  \key b \major \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \once \override Beam.positions = #'(-3.1 . -2.4) \shape #'(((-0.6 . -0.6) (-1.1 . 0.5) (-1.2 . 0.1) (-0.1 . -0.4)) ((0.7 . -1.0) (0.8 . -0.6) (0.6 . -0.2) (-0.0 . 0.1))) Slur b16^( dis' cis' e' \once \override Beam.positions = #'(-2.1 . -1.7) dis' fis' e' gis' fis' ais' gis' b' \once \override Beam.positions = #'(-0.6 . 0.1) ais' cis'' b' dis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.40)) \euterpes-bars "34.93 70.87 108.12 119.42" \euterpes-places "13.28 15.26 17.41 19.61 21.82 23.79 26.17 28.2 30.52 | 36.68 38.83 40.97 42.9 44.99 47.25 49.39 51.54 53.58 55.61 57.82 59.85 62.11 64.15 66.29 68.5 | 72.74 75.05 77.31 79.46 81.72 84.04 86.3 88.56 90.65 93.03 95.12 97.21 99.47 101.45 103.54 105.8 | 109.98 113.57 116.48"
  \once \override Beam.positions = #'(-0.3 . 0.0) cis''16 e'' dis'' fis'' e'' gis'' fis'' ais'' b''2) |
  \shape #'((-0.3 . 0.0) (-4.1 . -1.1) (3.6 . 0.5) (0.2 . -1.1)) Slur b''16^( gis'' ais'' fis'' gis'' e'' fis'' dis'' \once \override Beam.positions = #'(-0.3 . -0.4) e'' cis'' dis''
  % facsimile only: begin
  _\tweak extra-offset #'(0.02 . -5.88) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  b' \once \override Beam.positions = #'(-0.7 . -0.9) cis'' ais' b' gis' |
  ais'16 fis' gis' e' fis' dis' e' cis' dis' b cis' ais \once \override Beam.positions = #'(3.0 . 2.5) b gis ais fis |
  b4) r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
