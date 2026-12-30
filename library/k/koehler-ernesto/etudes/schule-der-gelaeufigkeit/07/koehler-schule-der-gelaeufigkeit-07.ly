\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 7 of this edition (Jul. Heinr. Zimmermann, 1898), pages 5 to 6 of the scan.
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
  \translate #'(45.56 . -86.89) \fontsize #3.10 \concat { \bold "D-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.56 . -10.54) \fontsize #3.10 \concat { \bold "D-dur." }
%}
% facsimile only: begin
  \translate #'(59.22 . -86.84) \fontsize #0.62 \concat { \bold "(Re-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.22 . -10.48) \fontsize #0.62 \concat { \bold "(Re-majeur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.16)
  \override Staff.KeySignature.padding = #-0.02
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.26))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.90))
%}
  \euterpes-bars "119.8" \euterpes-places "10.14 15.87 21.36 26.64 32.02 37.01 42.84 48 53.84 58.82 64.38 70.84 76.68 82.29 87.73 93.39 99 104.44 109.88 114.82"
  \clef treble \key d \major \once \omit Staff.TimeSignature \time 20/1 d1^\tweak extra-offset #'(-8.45 . 0.03) -\markup \fontsize #0.0 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.20 . -0.03) \espressivo^\tweak extra-offset #'(0.00 . -0.12) \fermata fis1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.03 . -0.06) \espressivo^\tweak extra-offset #'(-0.11 . -0.23) \fermata a1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.11 . 0.91) \espressivo^\tweak extra-offset #'(-0.06 . -0.12) \fermata d'1_\tweak extra-offset #'(-0.18 . 0.32) -\markup \fontsize #0.3 \italic "simile" ^\tweak extra-offset #'(-0.17 . -0.12) \fermata fis'1^\tweak extra-offset #'(-0.23 . -0.09) \fermata a'1^\tweak extra-offset #'(0.23 . -0.06) \fermata d''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata fis''1^\tweak extra-offset #'(0.23 . -0.11) \fermata a''1^\tweak extra-offset #'(-0.17 . -0.09) \fermata g''1^\tweak extra-offset #'(0.17 . -0.17) \fermata e''1^\tweak extra-offset #'(-0.34 . 0.06) \fermata \once \override Accidental.extra-offset = #'(-0.51 . -0.06) cis''!1^\tweak extra-offset #'(-0.23 . -0.80) \fermata a'1^\tweak extra-offset #'(-0.23 . -0.17) \fermata g'1^\tweak extra-offset #'(-0.34 . -0.00) \fermata e'1^\tweak extra-offset #'(0.06 . 0.00) \fermata cis'1^\tweak extra-offset #'(0.00 . -0.23) \fermata a1^\tweak extra-offset #'(-0.40 . -0.23) \fermata g1^\tweak extra-offset #'(-0.34 . -0.12) \fermata e1^\tweak extra-offset #'(-0.40 . -0.29) \fermata d1^\tweak extra-offset #'(-0.17 . -0.29) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.02))
%}
  \euterpes-bars "38.48 66.53 94.53 120.51" \euterpes-places "11.73 14.22 15.98 17.68 19.38 21.08 22.78 24.48 26.41 28 29.75 31.4 33.21 34.91 36.61 | 40.12 42.67 44.37 45.96 47.77 49.42 51.12 52.82 54.63 56.39 57.97 59.79 61.37 63.07 64.94 | 68.12 70.67 72.37 74.01 75.71 77.41 79.06 80.76 82.63 84.21 85.8 87.56 89.48 91.07 92.88 | 96.11 98.32 99.91 101.5 103.03 104.56 106.2 107.84 109.32 110.85 112.27 113.85 115.5 117.14 118.73"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \once \override Beam.positions = #'(0.7 . 1.8) d8^\tweak extra-offset #'(-10.52 . 0.21) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((0.1 . -0.2) (-1.3 . -0.8) (-0.1 . 0.3) (0.3 . 0.1)) Slur e16^( fis \stemDown \once \override Beam.positions = #'(-3.8 . -2.9) g a b cis' \stemNeutral \once \override Beam.positions = #'(-2.0 . -3.3) d' cis' b a g fis e d |
  e8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.51) \breathe \shape #'((-0.3 . -0.4) (-2.6 . -0.3) (0.2 . 1.2) (0.5 . -0.9)) Slur fis16^( g] \once \override Beam.positions = #'(-3.4 . -2.3) a b cis' d' e' d' cis' b \once \override Beam.positions = #'(2.7 . 1.3) a g fis e |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.7) fis8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.06) \breathe \shape #'((-0.1 . -0.2) (0.1 . 0.2) (1.7 . 0.1) (0.6 . -1.0)) Slur g16^( a] \stemNeutral b cis' d' e' \once \override Beam.positions = #'(-1.1 . -2.7) fis' e' d' cis' b a g fis |
  g8)[  \once \override BreathingSign.extra-offset = #'(-0.65 . 0.23) \breathe \once \override Beam.positions = #'(2.4 . 3.0) \shape #'(((0.1 . -0.2) (-0.3 . 0.2) (-3.4 . 1.6) (0.1 . 1.6)) ((1.0 . 0.5) (0.8 . 0.4) (0.4 . 0.2) (0.2 . 0.2))) Slur a16^( b] \once \override Beam.positions = #'(-2.6 . -1.6) cis' d' e' fis' g' fis' e' d' \stemDown \once \override Beam.positions = #'(-2.6 . -3.7) cis' b a g |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.47))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.11))
%}
  \euterpes-bars "38.42 66.53 94.47 120.43" \euterpes-places "9.92 12.58 14.45 16.21 18.08 19.72 21.48 23.41 25.28 27.03 28.9 30.94 32.64 34.4 36.27 | 40.12 42.84 44.49 46.13 47.89 49.59 51.23 52.99 54.8 56.5 58.09 59.9 61.49 63.13 64.89 | 68.12 70.73 72.43 74.13 75.77 77.47 79.23 80.93 82.57 84.27 85.91 87.67 89.54 91.07 92.94 | 96.06 98.32 99.91 101.44 103.03 104.61 106.14 107.84 109.43 110.9 112.38 113.91 115.5 117.14 118.78"
  \once \override Beam.positions = #'(-3.6 . -2.7) a8)[  \once \override BreathingSign.extra-offset = #'(-0.65 . -0.74) \breathe \shape #'((-0.4 . -0.5) (-2.8 . 0.1) (-2.3 . 1.3) (0.2 . 0.5)) Slur b16^( cis'] \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.1) d' e' fis' g' \once \override Beam.positions = #'(-1.0 . -2.1) a' g' fis' e' \once \override Beam.positions = #'(-2.6 . -3.7) d' cis' b a |
  \stemDown \once \override Beam.positions = #'(-3.2 . -2.3) b8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.65) \breathe \shape #'((-0.4 . -0.2) (-1.7 . -1.3) (-4.1 . 2.0) (0.1 . 0.0)) Slur cis'16^( d'] \stemNeutral e' fis' g' a' \once \override Beam.positions = #'(-0.3 . -1.3) b' a' g' fis' e' d' cis' b |
  \stemDown \once \override Beam.positions = #'(-2.6 . -1.9) cis'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.65) \breathe \shape #'((-0.3 . -0.3) (1.8 . 1.7) (1.2 . -0.8) (-0.0 . 0.3)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.2 . -0.3) fis' g' a' b' \once \override Beam.positions = #'(0.2 . -0.9) cis'' b' a' g' \once \override Beam.positions = #'(-1.4 . -2.6) fis' e' d' cis' |
  \stemDown \once \override Beam.positions = #'(-1.9 . -1.3) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.65 . -0.57) \breathe \shape #'(((-0.3 . -0.0) (-0.4 . 0.6) (-0.2 . 0.7) (-0.2 . 1.0)) ((0.9 . 0.0) (0.7 . -0.2) (-0.1 . -0.0) (-0.1 . -0.0))) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-0.9 . 0.0) g' a' b' cis'' \once \override Beam.positions = #'(0.0 . -0.9) d'' cis'' b' a' \once \override Beam.positions = #'(-1.0 . -2.3) g' fis' e' d' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.12))
%}
  \euterpes-bars "38.42 66.59 94.36 120.43" \euterpes-places "10.03 12.81 14.68 16.38 18.19 19.95 21.7 23.63 25.56 27.2 29.19 31.11 32.81 34.51 36.38 | 40.18 42.84 44.49 46.13 47.94 49.59 51.29 52.99 54.8 56.5 58.2 59.96 61.54 63.3 65 | 68.29 70.78 72.43 74.18 75.88 77.58 79.23 80.93 82.74 84.38 85.91 87.67 89.54 91.13 92.88 | 96.06 98.27 99.85 101.44 103.03 104.56 106.14 107.79 109.37 110.9 112.32 113.91 115.44 117.14 118.78"
  \stemDown \once \override Beam.positions = #'(-1.9 . -1.0) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.11) \breathe \shape #'((-0.3 . -0.0) (0.2 . -0.6) (-2.2 . 0.9) (0.3 . 0.2)) Slur fis'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.8 . 0.2) a' b' cis'' d'' \once \override Beam.positions = #'(0.0 . -0.5) e'' d'' cis'' b' \once \override Beam.positions = #'(-0.8 . -1.5) a' g' fis' e' |
  \stemDown \once \override Beam.positions = #'(-1.4 . -0.8) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.06) \breathe \shape #'((-0.2 . -0.2) (0.0 . 0.7) (-2.1 . 0.2) (-0.0 . 0.0)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.4 . 0.2) b' cis'' d'' e'' fis'' e'' d'' cis'' \once \override Beam.positions = #'(-0.5 . -0.9) b' a' g' fis' |
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.8) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . 0.57) \breathe \shape #'((-0.3 . 0.1) (1.8 . 0.4) (-2.1 . 0.3) (-0.0 . 0.1)) Slur a'16^( b'] \stemNeutral cis'' d'' e'' fis'' g'' fis'' e'' d'' \once \override Beam.positions = #'(-0.8 . -0.7) cis'' b' a' g' |
  \stemDown \once \override Beam.positions = #'(-0.3 . -0.1) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 1.19) \breathe \shape #'(((-0.2 . -0.1) (3.0 . 1.0) (-0.2 . -0.4) (-0.1 . 0.5)) ((1.2 . -0.0) (0.9 . -0.3) (0.3 . -0.3) (0.0 . -0.1))) Slur b'16^( cis''] \stemNeutral d'' e'' fis'' g'' a'' g'' fis'' e'' \once \override Beam.positions = #'(-0.1 . -0.3) d'' cis'' b' a' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.02))
%}
  \euterpes-bars "38.54 66.64 94.41 120.48" \euterpes-places "10.14 12.92 14.79 16.49 18.3 20 21.76 23.63 25.56 27.37 29.41 31.23 32.87 34.68 36.44 | 40.18 42.84 44.54 46.24 47.94 49.64 51.34 53.04 54.86 56.61 58.26 59.96 61.54 63.24 64.94 | 68.23 70.78 72.54 74.24 75.83 77.58 79.28 80.93 82.63 84.38 85.97 87.73 89.6 91.01 92.94 | 96 98.21 99.85 101.38 102.91 104.5 106.09 107.73 109.32 110.85 112.27 113.85 115.38 117.08 118.61"
  \stemDown \once \override Beam.positions = #'(-1.0 . -0.3) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.48) \breathe \shape #'((-0.4 . -0.1) (1.8 . 2.2) (3.1 . -1.9) (0.1 . 0.1)) Slur a'16^( b'] \stemNeutral cis'' d'' e'' fis'' g'' fis'' e'' d'' \once \override Beam.positions = #'(-0.2 . -0.9) cis'' b' a' g' |
  \stemDown \once \override Beam.positions = #'(-1.2 . -0.8) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.03) \breathe \shape #'((-0.4 . 0.1) (-0.2 . 0.8) (-0.2 . 1.2) (0.3 . 0.1)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.5 . 0.0) b' cis'' d'' e'' fis'' e'' d'' cis'' b' a' g' fis' |
  \stemDown \once \override Beam.positions = #'(-2.0 . -1.2) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.09) \breathe \shape #'((-0.4 . 0.1) (1.5 . 0.4) (-2.0 . 0.9) (0.3 . 0.3)) Slur fis'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.9 . -0.0) a' b' cis'' d'' \once \override Beam.positions = #'(0.1 . -0.4) e'' d'' cis'' b' \once \override Beam.positions = #'(-0.9 . -1.5) a' g' fis' e' |
  \stemDown \once \override Beam.positions = #'(-2.0 . -1.8) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.09) \breathe \shape #'(((-0.2 . 0.0) (1.2 . 1.5) (1.1 . -0.3) (-0.3 . 1.0)) ((1.2 . -0.2) (1.3 . -0.3) (-0.1 . -0.5) (-0.0 . -0.2))) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-1.1 . -0.2) g' a' b' cis'' \once \override Beam.positions = #'(0.2 . -0.8) d'' cis'' b' a' g' fis' e' d' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.12))
%}
  \euterpes-bars "46.24 84.04 120.51" \euterpes-places "10.26 13.66 15.87 18.25 20.63 22.95 25.33 27.49 29.75 32.19 34.68 36.84 39.22 41.54 43.92 | 48 51.46 53.72 55.93 58.43 60.64 62.96 65.06 67.67 69.93 72.31 74.58 76.68 79.28 81.44 | 86.03 89.2 91.3 93.51 95.49 97.87 99.97 102.18 104.39 106.65 108.64 111.13 113.4 115.78 118.39"
  \stemDown \once \override Beam.positions = #'(-2.8 . -1.8) cis'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . -0.67) \breathe \shape #'((-0.1 . -0.1) (-1.1 . 0.1) (-3.3 . 1.3) (0.4 . 0.4)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.3) fis' g' a' b' \once \override Beam.positions = #'(0.2 . -1.0) cis'' b' a' g' \once \override Beam.positions = #'(-1.5 . -2.8) fis' e' d' cis' |
  \stemDown \once \override Beam.positions = #'(-3.2 . -2.2) b8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . -0.73) \breathe \shape #'((-0.4 . -0.2) (0.7 . 1.5) (2.6 . -0.3) (0.4 . 0.1)) Slur cis'16^( d'] \stemNeutral \once \override Beam.positions = #'(-1.8 . -0.3) e' fis' g' a' \once \override Beam.positions = #'(0.1 . -1.4) b' a' g' fis' e' d' cis' b |
  \stemDown \once \override Beam.positions = #'(-3.6 . -2.8) a8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.93) \breathe \shape #'(((-0.5 . -0.6) (-1.7 . 1.6) (1.8 . 0.1) (-0.5 . 1.9)) ((1.3 . -0.2) (0.5 . -0.2) (0.9 . -0.3) (0.1 . -0.2))) Slur b16^( cis'] \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.2) d' e' fis' g' a' g' fis' e' \once \override Beam.positions = #'(-2.5 . -3.7) d' cis' b a |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.19))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.83))
%}
  \euterpes-bars "43.64 77.07 110.85 119.69" \euterpes-places "10.14 13.37 15.53 17.79 19.89 22.04 24.26 26.47 28.62 30.89 32.98 35.08 37.23 39.44 41.54 | 45.56 48.45 50.49 52.53 54.63 56.56 58.65 60.52 62.62 64.66 66.81 68.86 70.67 72.77 74.98 | 78.89 82.17 84.1 86.2 88.24 90.16 92.15 94.24 96.4 98.78 100.76 102.69 104.73 106.82 108.98 | 112.72 116.74"
  \stemDown \once \override Beam.positions = #'(-3.9 . -3.2) g8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.90) \breathe \shape #'((-0.4 . -0.6) (3.0 . 2.3) (2.1 . -1.8) (-0.4 . -2.5)) Slur a16^( b] \stemNeutral cis' d' e' fis' g' fis' e' d' \stemDown \once \override Beam.positions = #'(-2.8 . -4.0) cis' b a g |
  \stemUp \once \override Beam.positions = #'(1.9 . 2.7) fis8)[  \once \override BreathingSign.extra-offset = #'(-0.28 . 0.06) \breathe \shape #'((-0.1 . -0.3) (-1.4 . -0.6) (-3.2 . 1.9) (-0.4 . -0.7)) Slur g16^( a] \stemNeutral b cis' d'
  % facsimile only: begin
  _\tweak extra-offset #'(1.15 . -4.07) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  e' \once \override Beam.positions = #'(-1.2 . -2.6) fis' e' d' cis' b a g fis |
  e8)[  \once \override BreathingSign.extra-offset = #'(-0.17 . -0.56) \breathe \shape #'((-0.6 . -0.3) (0.2 . -0.3) (-0.6 . 1.6) (0.2 . -1.5)) Slur fis16^( g] \once \override Beam.positions = #'(-3.5 . -2.5) a b cis' d' \once \override Beam.positions = #'(-1.8 . -3.2) e' d' cis' b \once \override Beam.positions = #'(2.6 . 1.2) a g fis e |
  d2) r \bar "|." |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.06))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.84))
%}
  \euterpes-bars "45.87 82.59 119.32" \euterpes-places "11.25 13.53 15.63 17.79 20.01 22.11 24.16 26.26 28.59 30.75 32.85 34.84 37.12 39.22 41.38 43.43 | 48.03 50.13 52.35 54.51 56.56 58.72 61.05 63.21 65.37 67.53 69.74 71.79 73.95 76.22 78.33 80.49 | 84.64 86.91 88.9 90.94 93.16 95.38 97.6 99.81 101.86 104.02 106.18 108.34 110.9 113 115.27 117.38"
  \once \override Staff.KeySignature.extra-offset = #'(-0.54 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-1.1 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(2.1 . 4.0) \shape #'((-0.2 . 0.2) (0.2 . 0.4) (-0.0 . 0.3) (0.1 . 0.1)) Slur d16^\tweak extra-offset #'(0.82 . 0.56) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-10.15 . -1.50) -\markup \fontsize #0.0 \bold "Accorde."
  % facsimile only: begin
  ^\tweak extra-offset #'(-10.60 . 1.23) -\markup \fontsize #-1.9 \bold "8"
  % facsimile only: end
  _( fis a d') \once \override Beam.positions = #'(-4.6 . -2.7) \shape #'((-0.4 . -0.1) (0.4 . 0.6) (0.4 . -0.2) (0.3 . 0.0)) Slur fis^( a d' fis') \once \override Beam.positions = #'(-3.6 . -1.8) \shape #'((-0.4 . -0.2) (0.9 . 0.9) (0.9 . -0.3) (0.3 . -0.1)) Slur a^( d' fis' a') \shape #'((-0.1 . -0.2) (0.1 . -0.0) (0.5 . -0.2) (0.3 . -0.2)) Slur d'^( fis' a' d'') |
  \once \override Beam.positions = #'(-1.1 . 0.1) \shape #'((-0.4 . -0.2) (0.4 . 0.3) (0.3 . -0.3) (0.1 . -0.1)) Slur fis'16^( a' d'' fis'') \once \override Beam.positions = #'(0.7 . -0.3) \shape #'((0.1 . -0.2) (-0.1 . -0.6) (-0.9 . 0.7) (0.3 . 0.0)) Slur a''^( fis'' d'' a') \shape #'((-0.2 . -0.0) (-1.0 . -0.3) (-1.1 . 1.0) (0.1 . 0.1)) Slur fis''^( d'' a' fis') \once \override Beam.positions = #'(-0.1 . -2.0) \shape #'((0.1 . -0.1) (-0.7 . -0.5) (-1.0 . 0.8) (0.1 . 0.1)) Slur d''^( a' fis' d') |
  \shape #'((-0.1 . 0.0) (-0.8 . -0.3) (-0.9 . 1.0) (0.4 . -0.1)) Slur a'16^( fis' d' a) \once \override Beam.positions = #'(-2.5 . -4.3) \shape #'((-0.1 . 0.1) (-0.3 . -0.2) (-1.1 . 0.8) (0.2 . -0.0)) Slur fis'^( d' a fis) \once \override Beam.positions = #'(-3.7 . -1.8) \shape #'((-0.6 . 0.1) (-0.2 . 1.4) (1.0 . -0.8) (-0.0 . 1.6)) Slur a^( d' fis' a' \once \override Beam.positions = #'(-2.2 . -4.3) fis' d' a fis) |
  }
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.45))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.23))
%}
  \euterpes-bars "18.98 62.25 74.69 120.7" \euterpes-places "10 15.06 | 22.68 25.29 27.85 30.35 32.97 35.53 38.03 40.58 43.2 45.7 48.31 50.53 52.98 55.42 57.92 60.14 | 66.16 71.1 | 78.33 80.77 83.1 86.57 89.86 92.2 94.58 97.88 101.29 103.45 105.89 108.28 110.67 112.94 115.39 118.17"
  \once \override Staff.KeySignature.extra-offset = #'(-0.26 . 0) d2 r^\tweak extra-offset #'(-0.06 . -0.28) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(2.2 . 4.1) \shape #'((0.0 . -0.6) (0.2 . -0.5) (-0.2 . -0.9) (0.2 . -0.1)) Slur d16^\tweak extra-offset #'(-0.38 . -0.70) -\markup \fontsize #-0.2 "4 mal." ^( fis a d' fis' a' d'' fis'') \once \override Beam.positions = #'(0.9 . -1.3) \shape #'((0.3 . -0.3) (1.4 . 0.1) (0.1 . -0.2) (-0.2 . 0.0)) Slur a''^( fis'' d'' a' \once \override Beam.positions = #'(-2.2 . -4.5) fis' d' a fis) |
  }
  d2 r^\tweak extra-offset #'(-0.11 . -0.17) \fermata |
  \repeat volta 2 { \shape #'((-0.0 . -1.4) (-3.2 . -3.0) (-4.3 . 2.3) (-0.1 . -3.5)) Slur dis16^\tweak extra-offset #'(-0.44 . -1.62) -\markup \fontsize #-0.2 "4 mal." ^( fis a c' dis' fis' a' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c'' \once \override Beam.positions = #'(-0.2 . 0.5) \once \override Accidental.extra-offset = #'(-0.11 . -0.23) dis'' fis'' a'' fis'' dis'' c'' a' fis') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.02))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.80))
%}
  \euterpes-bars "51.39 64.8 104.65 119.99" \euterpes-places "10 12.33 14.84 18.47 20.86 23.3 25.92 29.61 32.06 34.56 36.83 39.39 42.01 44.34 46.95 49.34 | 55.99 60.93 | 67.75 70.03 72.53 74.75 77.19 79.35 81.74 84.18 86.45 88.78 91.12 93.56 95.78 98.28 100.49 102.88 | 108.39 112.09 115.78"
  \once \override Beam.positions = #'(-2.2 . -0.1) \shape #'((-1.7 . -4.1) (-5.1 . 0.9) (-0.1 . -0.1) (-0.7 . -0.4)) Slur dis'16^( fis' a' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) c'' \once \override Beam.positions = #'(-1.0 . -2.5) a' fis' dis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c' a c' dis' fis' dis' c' a fis) |
  }
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis2 r^\tweak extra-offset #'(0.00 . -0.25) \fermata |
  \repeat volta 2 { \once \override Beam.positions = #'(2.4 . 3.7) \shape #'((-0.1 . -0.3) (-1.3 . -1.4) (-2.5 . -1.0) (-1.2 . -0.1)) Slur e16^\tweak extra-offset #'(0.08 . -0.81) -\markup \fontsize #-0.2 "4 mal." ^( g a cis' \once \override Beam.positions = #'(-1.7 . 0.1) e' g' a' cis'') \once \override Beam.positions = #'(0.1 . -1.7) \shape #'((1.2 . 0.2) (1.0 . -0.7) (-0.2 . -0.1) (0.1 . -0.3)) Slur e''^( cis'' a' g' \once \override Beam.positions = #'(-2.2 . -3.9) e' cis' a g) |
  }
  \shape #'((0.1 . 0.1) (-0.1 . 0.3) (-0.4 . -0.2) (-0.2 . 0.1)) Slur fis4_( a) d2^\tweak extra-offset #'(-0.11 . -0.25) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.57))
%}
  \euterpes-bars "48.54 87.25 120.76" \euterpes-places "11.71 14.78 17.9 20.8 23.93 26.94 29.95 33.02 36.04 39.28 42.18 45.25 | 50.87 53.77 56.84 59.74 62.81 65.88 68.83 71.85 74.92 78.04 81 83.95 | 89.64 92.65 95.83 98.79 101.8 104.87 107.71 110.55 113.57 117.59"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 3/4 \once \override Beam.positions = #'(1.7 . 2.3) \shape #'((0.2 . -0.2) (-0.8 . 0.1) (1.3 . -0.1) (0.3 . -0.4)) Slur d16^\tweak extra-offset #'(-10.49 . 0.25) -\markup \fontsize #-0.4 \bold "Terzen." ^( fis e g \once \override Beam.positions = #'(2.2 . 3.1) fis a g b a cis' b d') |
  \shape #'((-0.2 . 0.0) (-0.9 . 0.7) (-1.0 . 0.2) (-0.3 . -0.0)) Slur cis'16^( e' d' fis' \once \override Beam.positions = #'(-1.4 . -0.9) e' g' fis' a' \once \override Beam.positions = #'(-0.9 . -0.3) g' b' a' cis'') |
  \once \override Beam.positions = #'(-0.3 . 0.1) \shape #'((-0.2 . -0.2) (0.2 . 0.6) (0.2 . 0.7) (0.1 . 0.1)) Slur b'^( d'' cis'' e'' \once \override Beam.positions = #'(0.2 . 0.7) d'' fis'' e'' g'' fis''8) r |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.28))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.06))
%}
  \euterpes-bars "48.26 88.5 120.1" \euterpes-places "10 13.13 16.26 19.5 22.62 25.86 28.93 32.23 35.35 38.48 41.72 44.85 | 50.7 53.88 56.95 60.08 63.26 66.22 69.52 72.64 75.77 78.89 81.91 85.15 | 91.06 94.36 97.37 100.38 103.39 106.52 109.7 112.94 116.13"
  \shape #'((-0.1 . -0.1) (-1.3 . 0.5) (0.6 . 1.0) (-0.1 . 0.2)) Slur a''16^( fis'' g'' e'' fis'' d'' e'' cis'' d'' b' cis'' a') |
  \once \override Beam.positions = #'(-0.9 . -1.3) \shape #'((0.0 . -0.1) (0.9 . 0.5) (0.7 . 0.7) (-0.0 . -0.0)) Slur b'16^( g' a' fis' \once \override Beam.positions = #'(-1.7 . -2.0) g' e' fis' d' \once \override Beam.positions = #'(-2.4 . -2.9) e' cis' d' b) |
  \shape #'((-0.1 . -0.0) (0.5 . -0.8) (3.7 . 0.7) (0.4 . 0.3)) Slur cis'_( a b g a fis g e d4) \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
