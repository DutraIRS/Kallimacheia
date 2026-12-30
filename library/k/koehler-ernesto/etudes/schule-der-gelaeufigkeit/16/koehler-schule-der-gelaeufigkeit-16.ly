\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 16 of this edition (Jul. Heinr. Zimmermann, 1898), page 11 of the scan.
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
  right-margin = 10.08\mm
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
  \translate #'(44.23 . -116.02) \fontsize #3.85 \concat { \bold "Cis-moll." }
% facsimile only: end
%{ optimized only:
  \translate #'(44.23 . -10.48) \fontsize #3.85 \concat { \bold "Cis-moll." }
%}
% facsimile only: begin
  \translate #'(60.33 . -116.02) \fontsize #0.37 \concat { \bold "(Do" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 \bold " mineur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.33 . -10.48) \fontsize #0.37 \concat { \bold "(Do" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 \bold " mineur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.56)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.46)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #1
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.54))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.00))
%}
  \euterpes-bars "120.21" \euterpes-places "13.55 18.78 24.19 29.03 34.49 40.01 45.14 50.49 55.61 60.96 66.08 72.63 77.69 83.16 88.51 94.43 99.72 104.96 110.48 116"
  \clef treble \key cis \minor \once \omit Staff.TimeSignature \time 20/1 cis1^\tweak extra-offset #'(-11.80 . 0.06) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(-0.43 . -0.06) \espressivo^\tweak extra-offset #'(-0.34 . -0.23) \fermata e1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . -0.17) \espressivo^\tweak extra-offset #'(-0.11 . -0.17) \fermata gis1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.17 . 0.06) \espressivo^\tweak extra-offset #'(-0.46 . -0.23) \fermata cis'1_\tweak extra-offset #'(0.16 . 0.35) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.06 . -0.11) \fermata e'1^\tweak extra-offset #'(-0.28 . -0.00) \fermata gis'1^\tweak extra-offset #'(-0.17 . -0.12) \fermata cis''1^\tweak extra-offset #'(-0.34 . 0.00) \fermata e''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata gis''1^\tweak extra-offset #'(-0.17 . -0.12) \fermata fis''1^\tweak extra-offset #'(-0.34 . -0.06) \fermata dis''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata \once \override Accidental.extra-offset = #'(-0.46 . 0.00) bis'1^\tweak extra-offset #'(-0.34 . -0.40) \fermata gis'1^\tweak extra-offset #'(-0.28 . -0.17) \fermata fis'1^\tweak extra-offset #'(-0.28 . -0.06) \fermata dis'1^\tweak extra-offset #'(-0.34 . -0.06) \fermata bis1^\tweak extra-offset #'(0.06 . -0.17) \fermata gis1^\tweak extra-offset #'(0.06 . -0.23) \fermata fis1^\tweak extra-offset #'(0.06 . -0.11) \fermata dis1^\tweak extra-offset #'(-0.28 . -0.06) \fermata cis1^\tweak extra-offset #'(-0.40 . -0.06) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.55))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.01))
%}
  \euterpes-bars "49.63 84.98 120.98" \euterpes-places "14.51 17.47 19.47 21.52 23.62 26.52 29.65 31.42 33.64 35.69 37.62 39.84 42.92 45.82 47.58 | 51.34 54.19 57.15 58.85 60.73 62.61 64.38 66.37 69.21 71.89 73.71 75.53 77.47 79.23 81.17 83.16 | 86.8 89.76 91.58 93.4 95.17 98.24 100.97 102.97 104.73 106.78 108.89 110.76 113.89 116.8 118.68"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 cis8^\tweak extra-offset #'(-13.18 . -1.49) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.0 . 0.0) (-0.8 . -0.2) (0.1 . 0.6) (0.4 . -0.0)) Slur dis16^( e \once \override Beam.positions = #'(1.4 . 3.1) fis gis ais bis \once \override Beam.positions = #'(-2.7 . -1.7) cis' dis' e' fis' \once \override Beam.positions = #'(-1.2 . -0.1) gis' ais' bis' cis'') |
  \once \override Beam.positions = #'(0.0 . -1.2) \shape #'((-0.1 . -0.1) (-3.7 . -0.7) (-1.9 . 0.7) (-0.4 . -1.7)) Slur cis''16^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b'! \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a'! gis' fis' e' dis' cis' b! a! gis fis \once \override Beam.positions = #'(1.8 . 1.8) e dis fis e |
  cis8) \shape #'((-0.2 . -0.0) (-3.0 . -0.3) (0.1 . 0.7) (0.3 . 0.1)) Slur dis16^( e \once \override Beam.positions = #'(1.9 . 3.2) fis gis a! bis \once \override Beam.positions = #'(-2.6 . -1.7) cis' dis' e' fis' \once \override Beam.positions = #'(-1.4 . 0.1) gis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a'! bis' cis'') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.85))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.31))
%}
  \euterpes-bars "43.94 76.21 109.4 120.21" \euterpes-places "12.81 15.65 18.38 19.86 21.63 23.51 24.93 26.7 29.37 32.05 33.7 35.4 37.28 38.93 40.7 42.35 | 45.76 48.38 50.15 51.85 53.56 56.07 58.85 60.5 62.21 63.92 65.63 67.34 70.07 72.57 74.34 | 77.98 80.71 83.39 85.04 86.57 88.22 89.82 91.64 94.2 97.1 98.64 100.41 101.94 103.71 105.58 107.46 | 111.56 114.72 117.82"
  \once \override Beam.positions = #'(0.2 . -1.0) \shape #'((-0.4 . -0.2) (-4.0 . -0.3) (-4.1 . 1.3) (-0.6 . -0.8)) Slur cis''16^( bis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a'! gis' \once \override Beam.positions = #'(-1.3 . -2.6) fis' e' dis' cis' \once \override Beam.positions = #'(2.9 . 2.4) bis a! gis fis \once \override Beam.positions = #'(1.8 . 1.8) e dis fis e |
  \once \override Beam.positions = #'(0.8 . 1.6) cis8) \shape #'((-0.2 . -0.4) (-1.2 . 0.6) (1.8 . 1.0) (0.2 . 0.3)) Slur dis16^( e \once \override Beam.positions = #'(2.0 . 3.3) fis gis ais bis cis' dis' e' fis' \once \override Beam.positions = #'(-1.4 . 0.0) gis' ais' bis' cis'') |
  \once \override Beam.positions = #'(-0.1 . -1.3) \shape #'((-0.4 . -0.2) (0.4 . 1.2) (2.7 . -0.4) (-0.4 . -1.3)) Slur cis''16^( b'! a'! gis' fis' e' dis' cis' b! a! gis fis \once \override Beam.positions = #'(1.8 . 1.9) e dis fis e |
  cis4) r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.09))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.55))
%}
  \euterpes-bars "40.07 66.38 79.12 107.7 120.27" \euterpes-places "14.51 16.22 17.76 19.41 20.95 22.54 24.19 25.84 27.55 28.86 30.45 31.99 33.47 35.06 36.66 38.08 | 41.49 43.14 44.57 46.05 47.64 49.35 50.77 52.31 53.85 55.44 56.86 58.4 60.11 61.47 63.29 65 | 70.24 73.4 76.1 | 82.02 83.61 85.26 86.86 89.14 90.67 92.15 93.63 95.4 96.93 98.36 99.95 101.6 102.97 104.45 106.04 | 110.65 114.15 117.19"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.0 . 3.6) \shape #'((-0.3 . 0.0) (-1.1 . 0.1) (-0.7 . -0.6) (0.0 . 0.0)) Slur cis16^\tweak extra-offset #'(-1.45 . 0.48) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-13.35 . -1.57) -\markup \fontsize #0.0 \bold "Accorde."  _( e gis cis') \once \override Beam.positions = #'(2.8 . 4.8) \shape #'((-0.3 . -0.0) (-0.6 . 0.3) (-0.5 . -0.5) (0.2 . 0.3)) Slur e_( gis cis' e') \once \override Beam.positions = #'(-3.7 . -2.1) \shape #'((-0.2 . -0.2) (-0.2 . 0.3) (0.4 . -0.0) (-0.1 . -0.1)) Slur gis^( cis' e' gis') \once \override Beam.positions = #'(-2.7 . -1.3) \shape #'((0.1 . 0.6) (0.7 . 1.0) (0.6 . -0.1) (0.1 . -0.1)) Slur cis'^( e' gis' cis'') |
  \once \override Beam.positions = #'(-0.1 . -1.8) \shape #'((0.3 . 0.0) (-0.3 . 0.1) (-0.7 . 1.2) (0.2 . 0.3)) Slur e''16^( cis'' gis' e') \once \override Beam.positions = #'(-0.8 . -2.6) \shape #'((0.1 . 0.1) (-0.8 . -0.1) (-0.6 . 1.3) (0.1 . 0.1)) Slur cis''^( gis' e' cis') \shape #'((-0.1 . -0.0) (-0.5 . -0.1) (-0.5 . 1.0) (0.2 . 0.1)) Slur gis'^( e' cis'
  % facsimile only: begin
  _\tweak extra-offset #'(1.33 . -3.76) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  gis) \stemDown \once \override Beam.positions = #'(-2.8 . -4.9) \shape #'((0.1 . 0.0) (-0.5 . -0.1) (-0.7 . 0.8) (-0.2 . 0.5)) Slur e'^( cis' gis e) |
  }
  \stemNeutral cis4 r r2 |
  \repeat volta 2 { \shape #'((0.0 . -0.3) (-0.7 . -1.6) (-0.8 . -0.8) (-0.4 . -0.1)) Slur cis16^\tweak extra-offset #'(-0.66 . -0.76) -\markup \fontsize #-0.2 "4 mal." ^( e gis cis' \once \override Beam.positions = #'(-1.5 . -0.1) e' gis' cis'' e'') \once \override Beam.positions = #'(0.2 . -1.0) \shape #'((0.0 . -0.1) (-0.9 . 0.2) (0.0 . 0.4) (0.2 . -0.1)) Slur gis''^( e'' cis'' gis' \stemDown \once \override Beam.positions = #'(-2.8 . -4.7) e' cis' gis e) |
  }
  \stemNeutral cis4 r r2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
