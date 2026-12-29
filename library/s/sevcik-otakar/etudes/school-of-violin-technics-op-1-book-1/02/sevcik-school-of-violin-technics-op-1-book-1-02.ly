\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 2 (G. Schirmer, 1905), page 2 of the scan.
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
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 15.77\mm
  right-margin = 11.55\mm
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
  \translate #'(55.63 . -35.99) \fontsize #3.73 "2."
% facsimile only: end
%{ optimized only:
  \translate #'(55.63 . -10.16) \fontsize #3.73 "2."
%}
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.61)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.71)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.71))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.88))
%}
  \euterpes-bars "31.86 64.14" \euterpes-places "11.21 14.05 16.81 19.37 21.78 24.55 27.1 29.59 | 34.13 36.11 37.89 40.09 41.79 43.7 45.55 47.75 49.17 51.15 53.07 55.13 56.69 58.82 60.8 62.79"
  \clef treble \key g \major \time 4/4 \once \override Beam.positions = #'(1.1 . 2.2) \shape #'((0.4 . 0.1) (2.5 . 0.4) (-2.5 . 0.3) (-0.1 . -0.1)) Slur d8_\open^\tweak extra-offset #'(0.5 . 0) \tenuto_( e^\tweak extra-offset #'(0.5 . 0.2) \tenuto fis^\tweak extra-offset #'(0.1 . 0.2) \tenuto g^\tweak extra-offset #'(0.1 . 0.2) \tenuto \once \override Beam.positions = #'(1.0 . 2.2) d^\tweak extra-offset #'(0.7 . 0.1) \tenuto e^\tweak extra-offset #'(0.5 . 0.1) \tenuto fis^\tweak extra-offset #'(0.5 . 0) \tenuto g^\tweak extra-offset #'(0.4 . 0.2) \tenuto) \bar "||" |
  \shape #'((-0.7 . -0.4) (0.1 . -1.3) (2.8 . 0.5) (1.9 . 0.9)) Slur d16^\tweak extra-offset #'(0.7 . 0) \tenuto_( e^\tweak extra-offset #'(0.4 . 0.1) \tenuto fis^\tweak extra-offset #'(0.5 . 0) \tenuto g^\tweak extra-offset #'(0.4 . 0.4) \tenuto d^\tweak extra-offset #'(0.7 . -0) \tenuto e^\tweak extra-offset #'(0.4 . 0.1) \tenuto fis^\tweak extra-offset #'(0.5 . 0.1) \tenuto g^\tweak extra-offset #'(0.3 . 0.5) \tenuto \once \override Beam.positions = #'(1.0 . 2.1) d^\tweak extra-offset #'(0.7 . -0) \tenuto e^\tweak extra-offset #'(0.6 . -0) \tenuto fis^\tweak extra-offset #'(0.5 . 0.1) \tenuto g^\tweak extra-offset #'(0.3 . 0.3) \tenuto d^\tweak extra-offset #'(0.7 . 0.2) \tenuto e^\tweak extra-offset #'(0.6 . 0.2) \tenuto fis^\tweak extra-offset #'(0.4 . -0) \tenuto g^\tweak extra-offset #'(0.4 . 0.4) \tenuto) \bar "||" |
  }
  \layout { indent = 54.54\mm short-indent = 54.54\mm line-width = 196.59\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.76)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.81)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.99))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.16))
%}
  \euterpes-bars "18.82 31.59 42.74 54.28 65.87 78.14 89.96 101.27 112.14" \euterpes-places "9.07 11.71 14.28 16.75 | 22.4 24.7 27.17 29.57 | 33.72 36.02 38.37 40.72 | 45.2 47.5 49.91 52.32 | 56.52 58.92 61.22 63.69 | 67.94 70.69 73.21 75.95 | 80.66 83.23 85.59 88.11 | 92.08 94.38 96.9 99.42 | 103.57 105.75 108.1 110.46"
  \clef treble \key g \major \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \shape #'((0.4 . 0.1) (0.4 . 0.1) (0.0 . 0.2) (-0.4 . -0.3)) Slur d4_\open_( e fis g) |
  }
  \shape #'((0.1 . -0.1) (0.2 . -0.0) (-0.2 . 0.0) (-0.1 . 0.0)) Slur e4_( fis g a_4) \bar "||" |
  \shape #'((-0.1 . -0.2) (-0.3 . 0.1) (-0.6 . -0.3) (-0.1 . -0.1)) Slur d4_( e g e) \bar "||" |
  \shape #'((-0.1 . 0.0) (-0.3 . 0.3) (-0.6 . -0.3) (-0.0 . 0.1)) Slur e4_( fis a fis) \bar "||" |
  \shape #'((0.0 . 0.0) (0.1 . -0.0) (-0.3 . -0.3) (-0.2 . -0.4)) Slur d4_( e d g) \bar "||" |
  \shape #'((0.7 . -0.1) (0.7 . 0.0) (-0.8 . -0.7) (-0.2 . -0.9)) Slur e4_( fis e a) \bar "||" |
  \shape #'((0.4 . 0.1) (0.6 . 0.2) (-0.1 . 0.4) (-0.2 . 0.1)) Slur d4_( g d e) \bar "||" |
  \shape #'((0.0 . -0.0) (0.2 . -0.0) (-0.3 . 0.1) (-0.4 . -0.2)) Slur e4_( a e fis) \bar "||" |
  \shape #'((0.0 . 0.0) (0.2 . 0.1) (-0.1 . -0.1) (0.0 . -0.2)) Slur d4_( g e g) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.73))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.90))
%}
  \euterpes-bars "18.71 30.47 42.4 54.11 65.59 76.96 88.5 99.98 112.08" \euterpes-places "9.02 11.37 13.83 16.64 | 20.72 23.41 26.16 28.45 | 32.99 35.4 37.7 40.16 | 44.75 47.33 49.79 52.26 | 56.29 58.76 61.33 63.8 | 67.66 70.01 72.37 74.89 | 79.09 81.67 84.3 86.48 | 90.74 93.2 95.61 98.08 | 102.11 104.63 107.21 109.73"
  \shape #'((-0.2 . -0.0) (-0.0 . 0.2) (-1.1 . -0.4) (-0.2 . -0.4)) Slur e4_( a fis a) \bar "||" |
  \shape #'((-0.2 . -0.1) (0.1 . 0.3) (-1.0 . -0.2) (-0.2 . 0.0)) Slur d4_( fis g fis) \bar "||" |
  \shape #'((-0.4 . -0.1) (-0.1 . -0.1) (0.2 . 0.4) (-0.2 . 0.0)) Slur e4_( g a g) \bar "||" |
  \shape #'((-0.4 . 0.0) (-0.1 . 0.2) (-1.0 . -0.2) (-0.2 . -0.2)) Slur d4_( g fis g) \bar "||" |
  \shape #'((-0.1 . -0.1) (0.2 . -0.2) (-0.1 . -0.4) (0.2 . -0.5)) Slur e4_( a g a) \bar "||" |
  \shape #'((-0.4 . 0.1) (-0.0 . 0.1) (-0.8 . -0.5) (0.1 . -0.4)) Slur d4_( fis d g) \bar "||" |
  \shape #'((-0.3 . -0.4) (0.1 . -0.1) (-0.8 . -0.4) (-0.0 . -0.3)) Slur e4_( g e a) \bar "||" |
  \shape #'((-0.3 . -0.3) (0.1 . -0.1) (-0.8 . -0.5) (0.0 . -0.2)) Slur d4_( g d fis) \bar "||" |
  \shape #'((-0.2 . 0.0) (-0.4 . 0.2) (-0.8 . -0.6) (-0.1 . -0.5)) Slur e4_( a e g) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.53))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.70))
%}
  \euterpes-bars "20.05 33.55 46.83 59.93 72.59 85.7 98.58 112.14" \euterpes-places "9.19 12.04 14.9 17.81 | 22.4 25.21 28.12 31.14 | 35.62 38.54 41.56 44.53 | 49.12 51.98 54.95 57.69 | 62.29 64.97 67.49 70.35 | 74.94 77.74 80.49 83.23 | 88.11 90.63 93.37 96.12 | 101.21 103.85 106.98 109.67"
  \shape #'((0.5 . -0.3) (0.9 . 0.1) (-0.8 . 0.3) (-0.6 . 0.2)) Slur e4_( g e d) \bar "||" |
  \shape #'((0.2 . -0.1) (0.7 . 0.2) (-1.0 . 0.4) (-0.7 . 0.3)) Slur fis4_( a fis e) \bar "||" |
  \shape #'((0.4 . -0.1) (0.7 . 0.1) (-0.5 . -0.0) (-0.6 . -0.3)) Slur e4_( d e g) \bar "||" |
  \shape #'((0.5 . -0.1) (0.8 . 0.1) (-0.8 . -0.3) (-0.2 . -0.4)) Slur fis4_( e fis a) \bar "||" |
  \shape #'((0.0 . -0.2) (0.4 . -0.1) (-0.2 . 0.1) (-0.3 . -0.1)) Slur e4_( g d g) \bar "||" |
  \shape #'((0.3 . -0.1) (0.6 . 0.1) (-0.8 . -0.3) (-0.2 . -0.4)) Slur fis4_( a e a) \bar "||" |
  \shape #'((0.0 . -0.4) (0.6 . -0.2) (-0.6 . 0.0) (-0.2 . -0.1)) Slur e4_( d g d) \bar "||" |
  \shape #'((0.3 . -0.0) (0.9 . 0.1) (-0.6 . 0.2) (-0.3 . 0.1)) Slur fis4_( e a e) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.30))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.47))
%}
  \euterpes-bars "19.77 33.33 46.66 59.88 72.59 85.59 98.41 111.97" \euterpes-places "9.13 12.21 15.07 17.87 | 22.35 25.09 28.01 30.97 | 35.68 38.54 41.67 44.47 | 49.01 51.87 54.78 57.47 | 62.01 64.81 67.44 70.35 | 74.72 77.63 80.27 83.35 | 87.83 90.57 93.2 96 | 100.88 103.79 106.76 109.5"
  \shape #'((0.3 . -0.5) (0.6 . -0.2) (-1.1 . -0.4) (-0.7 . -0.5)) Slur fis4_( d fis g) \bar "||" |
  \shape #'((0.3 . -0.2) (0.5 . 0.1) (-1.2 . -0.3) (-0.7 . -0.6)) Slur g4_( e g a) \bar "||" |
  \shape #'((0.4 . -0.2) (1.0 . -0.1) (-0.2 . 0.6) (-0.6 . 0.2)) Slur fis4_( g fis d) \bar "||" |
  \shape #'((0.3 . -0.2) (0.9 . -0.1) (-0.7 . 0.3) (-0.4 . 0.0)) Slur g4_( a g e) \bar "||" |
  \shape #'((-0.1 . 0.1) (0.3 . 0.2) (-1.1 . -0.1) (-0.6 . -0.2)) Slur fis4_( g d g) \bar "||" |
  \shape #'((0.6 . -0.4) (0.9 . -0.2) (-0.7 . -0.4) (-0.3 . -0.6)) Slur g4_( a e a) \bar "||" |
  \shape #'((0.1 . -0.9) (0.7 . -0.5) (-0.6 . -0.2) (-0.3 . -0.1)) Slur fis4_( d g d) \bar "||" |
  \shape #'((0.6 . -0.3) (0.6 . 0.1) (-0.4 . 0.0) (-0.2 . 0.1)) Slur g4_( e a e) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.80))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.97))
%}
  \euterpes-bars "30.3 50.69 70.52 90.57 112.08" \euterpes-places "11.99 14.56 16.75 18.99 21.4 23.58 25.88 28.12 | 32.71 34.84 37.14 39.43 41.9 43.97 46.49 48.84 | 53.04 55.12 57.64 59.82 61.84 64.08 66.15 68.39 | 72.65 75.06 77.46 79.65 81.89 84.3 86.48 88.78 | 93.26 95.5 98.08 100.32 102.73 105.25 107.43 109.9"
  \once \override Staff.TimeSignature.extra-offset = #'(0.9 . 0) \time 4/4 \shape #'((0.3 . 0.2) (2.0 . -0.8) (1.1 . 0.9) (-0.2 . -0.1)) Slur d8_\tweak extra-offset #'(0.1 . 0.3) \open_( e d g \once \override Beam.positions = #'(1.9 . 2.4) e fis e a_\tweak extra-offset #'(-0 . 0.6) -4) \bar "||" |
  \shape #'((-0.1 . 0.2) (1.6 . -0.3) (1.0 . 1.1) (-0.2 . -0.7)) Slur d8_( g e g \once \override Beam.positions = #'(2.8 . 3.0) e a fis a) \bar "||" |
  \shape #'((0.6 . 0.3) (2.0 . 0.2) (1.2 . 1.4) (-0.1 . -0.1)) Slur d8_( fis g fis \once \override Beam.positions = #'(2.9 . 3.1) e g a g) \bar "||" |
  \shape #'((0.1 . 0.0) (-0.6 . 0.7) (-0.8 . 0.5) (0.2 . 0.1)) Slur d8_( g fis g \once \override Beam.positions = #'(2.9 . 3.0) e a g a) \bar "||" |
  \once \override Beam.positions = #'(1.9 . 2.2) \shape #'((-0.2 . 0.0) (-1.8 . 0.9) (-2.1 . -0.1) (0.3 . 0.0)) Slur d8_( fis d g \once \override Beam.positions = #'(2.0 . 2.5) e g e a) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.59))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.76))
%}
  \euterpes-bars "28.57 49.18 70.52 91.58 112.14" \euterpes-places "10.03 12.43 14.9 17.03 19.6 22.07 24.25 26.55 | 30.86 32.99 35.34 37.92 40.27 42.51 45.15 47.27 | 51.53 53.77 56.29 58.87 61.39 63.8 65.98 68.39 | 72.93 75.06 77.69 80.1 82.39 84.69 87.32 89.51 | 93.65 95.95 98.3 100.77 103.23 105.53 107.82 110.01"
  \shape #'((-0.5 . 0.1) (0.2 . 0.8) (0.4 . 0.7) (0.2 . -0.2)) Slur d8_( g d fis \once \override Beam.positions = #'(3.0 . 2.9) e a e g) \bar "||" |
  \shape #'((-0.2 . -0.1) (3.0 . -0.4) (1.9 . 0.8) (0.0 . -0.6)) Slur e8_( d e g \once \override Beam.positions = #'(1.8 . 2.5) fis e fis a) \bar "||" |
  \shape #'((-0.3 . 0.2) (0.4 . 0.4) (-0.0 . 1.2) (-0.4 . 0.3)) Slur e8_( g d g \once \override Beam.positions = #'(2.9 . 2.9) fis a e a) \bar "||" |
  \once \override Beam.positions = #'(2.1 . 2.1) \shape #'((0.0 . -0.1) (2.1 . -0.0) (-0.7 . 1.1) (0.0 . 0.2)) Slur fis8_( g fis d \once \override Beam.positions = #'(2.8 . 3.0) g a g e) \bar "||" |
  \once \override Beam.positions = #'(2.1 . 2.2) \shape #'((-0.5 . 0.7) (0.4 . -0.3) (0.6 . 1.3) (0.2 . 0.1)) Slur fis8_( d g d \once \override Beam.positions = #'(2.8 . 3.0) g e a e) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.59))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.76))
%}
  \euterpes-bars "42.18 77.24 112.14" \euterpes-places "10.08 12.27 14.17 16.3 18.26 20.22 22.24 24.42 26.33 28.34 30.58 32.54 34.39 36.69 38.59 40.61 | 44.42 46.55 48.67 50.8 52.93 54.89 57.19 59.09 61.22 63.07 65.25 67.16 69.23 71.02 73.15 75.45 | 79.31 81.39 83.51 85.53 87.55 89.79 91.69 94.1 96.28 98.08 100.21 102.17 104.13 105.97 108.05 110.12"
  \shape #'((-0.3 . 0.0) (0.3 . -1.1) (-0.4 . 0.1) (0.2 . 0.1)) Slur \shape #'((0.2 . 0.2) (0.1 . -0.3) (0.4 . -0.4) (0.4 . 0.5)) PhrasingSlur d16^(_\( e g e \once \override Beam.positions = #'(1.7 . 1.9) d e d g) \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.3 . -0.4) (0.2 . -1.3) (-0.5 . -0.2) (0.0 . 0.0)) Slur e^( fis a fis e fis e a\)) \bar "||" |
  \shape #'((0.2 . 0.1) (0.7 . -0.7) (0.8 . 0.7) (-0.2 . -0.0)) Slur d16_( g d e d g e g \once \override Beam.positions = #'(2.9 . 2.9) e a e fis e a fis a) \bar "||" |
  \shape #'((0.0 . 0.3) (0.5 . 0.3) (1.7 . 0.4) (-0.5 . -0.6)) Slur d16_( fis g fis d g fis g \once \override Beam.positions = #'(2.9 . 2.8) e g a g e a g a) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.19))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.36))
%}
  \euterpes-bars "42.01 77.24 112.14" \euterpes-places "10.19 12.43 14.28 16.41 18.26 20.28 22.4 24.31 26.49 28.57 30.64 32.6 34.5 36.41 38.42 40.44 | 44.42 46.55 48.56 50.58 52.93 54.89 57.08 59.09 61 63.07 65.14 67.1 69.17 71.08 73.1 75.34 | 79.42 81.44 83.29 85.59 87.55 89.62 91.69 93.93 96.06 98.13 100.09 102.11 103.9 105.97 107.93 109.95"
  \once \override Beam.positions = #'(1.8 . 2.1) \shape #'((0.7 . 0.5) (3.4 . 0.1) (3.6 . 2.1) (0.5 . 0.5)) Slur d16_( fis d g \once \override Beam.positions = #'(2.1 . 2.2) d g d fis \once \override Beam.positions = #'(2.7 . 3.0) e g e a \once \override Beam.positions = #'(2.7 . 2.8) e a e g) \bar "||" |
  \once \override Beam.positions = #'(2.1 . 2.1) \shape #'((0.3 . 0.3) (7.8 . -0.8) (2.7 . 2.0) (-0.5 . -0.1)) Slur e16_( g e d \once \override Beam.positions = #'(1.6 . 2.1) e d e g \once \override Beam.positions = #'(2.9 . 2.9) fis a fis e fis e fis a) \bar "||" |
  \shape #'((0.2 . 0.1) (-1.0 . 0.7) (1.1 . 1.0) (-0.0 . 0.1)) Slur e16_( g d g e d g d fis a e a \once \override Beam.positions = #'(2.9 . 2.9) fis e a e) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.74))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.91))
%}
  \euterpes-bars "59.65 112.02" \euterpes-places "10.31 13.27 16.08 19.1 22.52 25.65 28.68 31.7 34.84 37.81 41.17 44.42 47.39 50.52 53.49 56.63 | 62.4 65.7 68.5 71.64 74.5 77.74 80.88 83.74 86.87 90.07 93.32 96.45 99.65 102.56 105.81 108.83"
  \shape #'((0.1 . 0.8) (-0.2 . -0.3) (-2.5 . 0.1) (-0.0 . 0.3)) Slur fis16_( d fis g fis g fis d \once \override Beam.positions = #'(2.6 . 2.9) g e g a \once \override Beam.positions = #'(2.8 . 2.7) g a g e) \bar "||" |
  \shape #'((0.3 . 0.1) (2.7 . -2.1) (3.3 . 1.7) (-0.3 . 0.2)) Slur fis16_( g d g \once \override Beam.positions = #'(2.1 . 2.1) fis d g d g a e a \once \override Beam.positions = #'(2.9 . 2.8) g e a e) \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 201.28\mm \context { \Score \omit BarNumber } }
}
