\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 8 of this edition (Jul. Heinr. Zimmermann, 1898), page 6 of the scan.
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
% facsimile only: begin
  \translate #'(45.30 . -90.47) \fontsize #3.40 \concat { \bold "H-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.30 . -10.48) \fontsize #3.40 \concat { \bold "H-moll." }
%}
% facsimile only: begin
  \translate #'(60.82 . -90.52) \fontsize #0.58 \concat { \bold "(Si-mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.82 . -10.54) \fontsize #0.58 \concat { \bold "(Si-mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.5)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.42)
  \override Staff.KeySignature.padding = #-0.09
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
<< {
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.86))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.87))
%}
  \euterpes-bars "119.88" \euterpes-places "10.23 16.54 22.51 28.14 34.16 40.07 45.98 53.2 58.83 64.74 70.77 77.93 84.01 90.04 95.95 103.05 108.74 114.42"
  \clef treble \key b \minor \once \omit Staff.TimeSignature \time 18/1 b1^\tweak extra-offset #'(-8.70 . -0.72) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.31 . 0.91) \espressivo^\tweak extra-offset #'(0.23 . -0.06) \fermata d'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.09 . 1.87) \espressivo^\tweak extra-offset #'(-0.11 . -0.03) \fermata fis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.03 . 2.90) \espressivo^\tweak extra-offset #'(-0.28 . 0.11) \fermata b'1_\tweak extra-offset #'(0.16 . 0.45) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.00 . -0.20) \fermata d''1^\tweak extra-offset #'(0.06 . -0.11) \fermata fis''1^\tweak extra-offset #'(0.11 . 0.03) \fermata b''1^\tweak extra-offset #'(0.17 . -0.06) \fermata \once \override Accidental.extra-offset = #'(-0.28 . -0.17) ais''1^\tweak extra-offset #'(-0.23 . -0.91) \fermata fis''1^\tweak extra-offset #'(0.23 . -0.09) \fermata e''1^\tweak extra-offset #'(0.11 . 0.06) \fermata cis''1^\tweak extra-offset #'(0.11 . 0.00) \fermata \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais'1^\tweak extra-offset #'(0.11 . -0.88) \fermata fis'1^\tweak extra-offset #'(-0.28 . -0.06) \fermata e'1^\tweak extra-offset #'(-0.34 . 0.09) \fermata cis'1^\tweak extra-offset #'(-0.40 . -0.14) \fermata \once \override Accidental.extra-offset = #'(-0.40 . -0.11) ais1^\tweak extra-offset #'(-0.34 . -0.20) \fermata fis1^\tweak extra-offset #'(-0.34 . -0.20) \fermata b1^\tweak extra-offset #'(-0.06 . 0.03) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.47))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.48))
%}
  \euterpes-bars "47.46 84.58 120.64" \euterpes-places "11.77 14.55 16.48 18.25 20.24 23.25 26.03 27.8 29.73 31.72 33.54 35.41 39.39 42.35 45.59 | 49.11 52.09 55.08 56.9 58.83 60.76 62.64 64.57 67.53 70.31 72.19 74.18 76 77.76 79.75 82.7 | 86.34 89.13 90.94 92.99 94.81 97.82 100.55 102.37 104.19 106.18 107.88 109.65 113.45 116.32 119.19"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \once \override Beam.positions = #'(-3.1 . -2.3) b8^\tweak extra-offset #'(-10.44 . -0.24) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.5 . -0.3) (-1.0 . 2.2) (-0.1 . 3.8) (0.3 . 3.3)) Slur cis'16^( d' e' fis' gis' ais' \once \override Beam.positions = #'(-0.8 . 0.2) b' cis'' d'' e''_\tweak extra-offset #'(1.95 . 0.44) -\markup \fontsize #0.6 \italic "facile" \once \override Beam.positions = #'(0.2 . 0.8) fis'' \once \override Accidental.extra-offset = #'(-1.14 . 0.00) eis'' fis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g''!) |
  \shape #'((0.4 . 3.0) (1.3 . 3.3) (-2.0 . 2.5) (-0.2 . 0.1)) Slur fis''16^( a''! g''! fis'' \once \override Beam.positions = #'(-0.1 . -0.9) e'' d'' cis'' b' \once \override Beam.positions = #'(-1.3 . -2.3) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) a'! \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! fis' e' \once \override Beam.positions = #'(-2.6 . -3.6) d' cis' b ais |
  \once \override Beam.positions = #'(-3.2 . -2.5) b8) \shape #'((-0.3 . -0.1) (1.0 . 4.7) (0.1 . 3.8) (0.5 . 3.6)) Slur cis'16^( d' \once \override Beam.positions = #'(-2.1 . -1.2) e' fis' g'! ais' \once \override Beam.positions = #'(-0.9 . -0.2) b' cis'' d'' e'' fis'' \once \override Accidental.extra-offset = #'(-1.25 . -0.11) eis'' fis'' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) g''!) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.19))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.20))
%}
  \euterpes-bars "42.63 76.34 110.04 120.05" \euterpes-places "10.29 12.93 15.57 17.17 18.93 20.58 22.28 23.99 26.94 29.67 31.26 32.91 34.67 36.43 38.2 41.04 | 44.17 46.78 48.43 49.96 51.72 54.4 57.18 58.94 60.59 62.3 63.89 65.42 69.06 71.73 74.4 | 77.87 80.6 83.33 84.92 86.62 88.27 89.98 91.74 94.7 97.31 98.96 100.66 102.43 104.13 105.72 108.57 | 111.63 114.85 117.6"
  \shape #'((0.4 . 2.9) (-1.1 . 3.6) (0.6 . 1.7) (0.1 . 0.2)) Slur fis''16^( ais'' g''! fis'' \once \override Beam.positions = #'(0.2 . -0.4) e'' d'' cis'' b' ais' g'! fis' e' \once \override Beam.positions = #'(-2.3 . -3.5) d' cis' b ais |
  \once \override Beam.positions = #'(-3.1 . -2.6) b8) \shape #'((-0.5 . -0.1) (0.6 . 3.1) (0.4 . 3.0) (0.5 . 3.3)) Slur cis'16^( d' \once \override Beam.positions = #'(-2.1 . -0.9) e' fis' gis' ais' \once \override Beam.positions = #'(-0.8 . 0.0) b' cis'' d'' e'' fis'' \once \override Accidental.extra-offset = #'(-1.19 . 0.17) eis'' fis'' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g''!) |
  \shape #'((0.4 . 3.1) (5.9 . 2.6) (0.4 . 1.0) (-0.1 . -0.2)) Slur fis''16^( a''! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) g''! fis'' \once \override Beam.positions = #'(0.1 . -0.7) e'' d'' cis'' b' a'! g'! fis' e' \once \override Beam.positions = #'(-2.5 . -3.4) d' cis' b ais |
  b4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.06))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.07))
%}
  \euterpes-bars "35.41 59.8 73.95 109.88 120.05" \euterpes-places "11.99 14.15 16.03 17.85 19.84 21.94 23.7 25.58 27.68 29.56 31.38 33.31 | 36.95 39.11 40.98 42.91 44.73 46.67 48.71 50.53 52.46 54.28 56.27 58.09 | 63.38 67.05 70.14 | 80.66 82.59 84.41 86.34 88.27 89.92 91.91 93.9 95.66 97.65 99.53 101.52 103.34 105.1 106.8 108.57 | 113.28 115.76 117.66"
  \time 3/4 \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -1.5) \shape #'((0.1 . -0.1) (0.7 . 0.3) (0.5 . -0.4) (0.1 . -0.2)) Slur b16^\tweak extra-offset #'(0.25 . -0.20) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-10.66 . -2.25) -\markup \fontsize #0.0 \bold "Accorde."  ^( d' fis' b') \once \override Beam.positions = #'(-2.1 . -0.3) \shape #'((-0.1 . -0.2) (0.6 . 0.6) (0.4 . -0.4) (0.1 . -0.1)) Slur d'^( fis' b' d'') \shape #'((-0.0 . 0.0) (0.6 . 0.9) (1.3 . -0.1) (0.1 . -0.1)) Slur fis'^( b' d'' fis'') |
  \once \override Beam.positions = #'(0.8 . 0.1) \shape #'((0.4 . -0.3) (-0.1 . -0.7) (-0.9 . 0.6) (0.1 . -0.1)) Slur b''16^( fis'' d'' b') \shape #'((0.6 . 0.0) (0.1 . -0.3) (-0.4 . 0.4) (0.1 . 0.2)) Slur fis''^( d'' b' fis') \once \override Beam.positions = #'(0.1 . -2.1) \shape #'((0.2 . 0.0) (-0.3 . -0.3) (-0.7 . 0.4) (-0.2 . 0.2)) Slur d''^( b' fis' d') |
  }
  \once \omit Staff.TimeSignature \time 4/4 b4 r r2 |
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.4 . 4.1) \shape #'((0.1 . -0.3) (0.9 . -0.4) (0.0 . -0.6) (-0.3 . -0.1)) Slur d16^\tweak extra-offset #'(-0.44 . -0.36) -\markup \fontsize #-0.2 "4 mal." ^( fis b d' fis' b' d'' fis'') \once \override Beam.positions = #'(0.1 . -1.4) \shape #'((-0.2 . -0.0) (-0.7 . 0.5) (0.5 . 0.0) (0.6 . -0.1)) Slur b''^( fis'' d'' b' fis' d' b fis) |
  }
  b4 r r2 \bar "|." |
  } \new Voice \fixed c' {
  s1*18/1 | % 1.1
  s2. \stemUp fis''16 \once \override Accidental.extra-offset = #'(1.13 . 0) gis'' ais'' b'' | % 2.1
  \stemUp b''16 a''! g''! fis'' s2. | % 2.2
  s2. \stemUp fis''16 \once \override Accidental.extra-offset = #'(0.95 . 0) g''! ais'' b'' | % 2.3
  \stemUp b''16 ais'' g''! fis'' s2. | % 3.1
  s2. \stemUp fis''16 \once \override Accidental.extra-offset = #'(1.13 . 0) gis'' ais'' b'' | % 3.2
  \stemUp b''16 a''! g''! fis'' s2. | % 3.3
  s1*4/4 | % 3.4
  s1*3/4 | % 4.1
  s1*3/4 | % 4.2
  s1*4/4 | % 4.3
  s1*4/4 | % 4.4
  s1*4/4 | % 4.5
  } >>
  }
  \layout { \context { \Score \omit BarNumber } }
}
