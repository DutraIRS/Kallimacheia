\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 12 (G. Schirmer, 1905), pages 16 to 17 of the scan.
% Places are the scan's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-key-at-end =
#(define-void-function (places) (string?)
   "Euterpes' own: where the signs of the key that begins here stand at the end of the line before, in staff spaces from where it begins there. LilyPond does nothing."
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
  left-margin = 16.06\mm
  right-margin = 0.00\mm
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
  \translate #'(54.42 . -89.88) \fontsize #3.80 "12."
% facsimile only: end
%{ optimized only:
  \translate #'(54.42 . -10.48) \fontsize #3.80 "12."
%}
% facsimile only: begin
  \translate #'(20.14 . -93.99) \fontsize #0.80 "Tonleitern."
% facsimile only: end
%{ optimized only:
  \translate #'(20.14 . -14.59) \fontsize #0.80 "Tonleitern."
%}
% facsimile only: begin
  \translate #'(32.40 . -93.36) \fontsize #-1.97 \concat { \fontsize #-2.5 "★" ")" }
% facsimile only: end
%{ optimized only:
  \translate #'(32.40 . -13.96) \fontsize #-1.97 \concat { \fontsize #-2.5 "★" ")" }
%}
% facsimile only: begin
  \translate #'(80.37 . -94.39) \fontsize #1.76 "Scales."
% facsimile only: end
%{ optimized only:
  \translate #'(80.37 . -14.99) \fontsize #1.76 "Scales."
%}
% facsimile only: begin
  \translate #'(88.70 . -93.70) \fontsize #-1.97 \concat { \fontsize #-2.5 "★" ")" }
% facsimile only: end
%{ optimized only:
  \translate #'(88.70 . -14.30) \fontsize #-1.97 \concat { \fontsize #-2.5 "★" ")" }
%}
% facsimile only: begin
  \translate #'(56.10 . -92.16) \override #'(thickness . 1.9) \draw-line #'(0 . -2.11)
% facsimile only: end
%{ optimized only:
  \translate #'(56.10 . -12.76) \override #'(thickness . 1.9) \draw-line #'(0 . -2.11)
%}
  \translate #'(1.54 . -159.30) \fontsize #-0.86 \override #'(line-width . 45.52) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Auch" "sind" "die" "harmonischen" "Tonleitern" "zu" "üben." }
  \translate #'(60.35 . -159.58) \fontsize #-0.86 \override #'(line-width . 35.14) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Also" "practise" "the" "harmonic" "scales." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.6)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.77)
  \override Staff.KeySignature.padding = #0.01
<< {
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.05))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.65))
%}
  \euterpes-bars "27.09 47.46 67.36 87.16 98.85 110.94" \euterpes-places "9.75 13.06 15.34 17.91 20.36 22.53 25.04 | 29.6 33.08 35.31 37.7 40.04 42.32 44.78 | 49.85 53.45 55.5 58.07 60.35 62.74 65.25 | 69.82 73.3 75.46 78.03 80.26 82.54 84.88 | 89.61 94.4 | 101.42 106.49"
  \clef treble \time 4/4 \shape #'((-0.0 . -0.2) (0.2 . -1.3) (0.0 . -1.5) (-0.0 . -1.1)) Slur c4^\tweak extra-offset #'(0.4 . 0.1) \tenuto_( d8_\tweak extra-offset #'(0 . 1.2) \open^\tweak extra-offset #'(0.4 . -0.1) \tenuto e8^\tweak extra-offset #'(0.4 . -0.9) \tenuto \once \override Beam.positions = #'(2.2 . 3.1) f8^\tweak extra-offset #'(0.4 . 0.1) \tenuto g8^\tweak extra-offset #'(0.4 . 0.4) \tenuto a8_\tweak extra-offset #'(0 . 1) \open^\tweak extra-offset #'(0.7 . 0.1) \tenuto b8^\tweak extra-offset #'(0.6 . 0.4) \tenuto) |
  \shape #'((0.0 . 0.2) (2.3 . 1.7) (2.9 . -0.8) (0.0 . -0.2)) Slur c'4_\tweak extra-offset #'(-0.1 . -0.3) \tenuto^( d'8_\tweak extra-offset #'(-0.2 . -0.6) \tenuto e'8^\tweak extra-offset #'(0 . -2.3) \open_\tweak extra-offset #'(-0.2 . -0.1) \tenuto \once \override Beam.positions = #'(-1.2 . 0.1) f'8_\tweak extra-offset #'(-0.2 . -0) \tenuto g'8_\tweak extra-offset #'(-0.3 . -0.1) \tenuto a'8_\tweak extra-offset #'(-0.2 . -0.1) \tenuto b'8_\tweak extra-offset #'(-0.3 . -1) \tenuto) |
  \shape #'((0.9 . 0.4) (-0.1 . -0.2) (-0.7 . 1.7) (0.2 . 0.5)) Slur c''4^\tweak extra-offset #'(-0.1 . -0.2) -4_\tweak extra-offset #'(-0.2 . -1.1) \tenuto^( b'8^\tweak extra-offset #'(0.1 . -1.4) -4_\tweak extra-offset #'(-0.5 . -0) \tenuto a'8_\tweak extra-offset #'(-0.3 . -0.1) \tenuto \once \override Beam.positions = #'(-1.1 . -2.1) g'8_\tweak extra-offset #'(-0.4 . -0.2) \tenuto f'8_\tweak extra-offset #'(-0.5 . -0.2) \tenuto e'8^4_\tweak extra-offset #'(-0.4 . -0.4) \tenuto d'8_\tweak extra-offset #'(-0.3 . -0.4) \tenuto) |
  \shape #'((-0.3 . 0.0) (-0.7 . 0.3) (0.4 . 1.0) (-0.0 . -0.2)) Slur c'4_\tweak extra-offset #'(-0.2 . -0.1) \tenuto^( b8^\tweak extra-offset #'(0.5 . 0.4) \tenuto a8_4^\tweak extra-offset #'(0.3 . 0.5) \tenuto g8^\tweak extra-offset #'(0.3 . 0.5) \tenuto f8^\tweak extra-offset #'(0.3 . 0.3) \tenuto e8^\tweak extra-offset #'(0.3 . 0.1) \tenuto d8_\tweak extra-offset #'(-0.1 . -0.2) -4^\tweak extra-offset #'(0.4 . -0) \tenuto) |
  \shape #'((0.4 . -0.1) (0.4 . 0.1) (-0.5 . -0.0) (-0.1 . 0.0)) Slur c2^\tweak extra-offset #'(0.6 . 0.1) \tenuto_( <e c>^\tweak extra-offset #'(0.4 . -0.2) \tenuto) |
  \shape #'((0.6 . 0.2) (0.5 . 0.3) (-0.2 . 0.3) (-0.3 . 0.1)) Slur <e c'>2^\tweak extra-offset #'(0.6 . 0.7) \tenuto_( <e' e>^\tweak extra-offset #'(-0.5 . -1.8) -4^\tweak extra-offset #'(0.3 . 0.8) \tenuto) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.89))
%}
  \euterpes-bars "26.64 47.74 68.22 87.04 98.17 108.89" \euterpes-places "6.79 10.15 12.66 15.29 17.74 21.1 24.3 | 28.35 32.23 34.34 36.96 39.19 42.27 45.63 | 50.08 54.02 57.1 59.38 61.66 63.77 66.11 | 70.39 73.92 76.09 78.37 80.31 82.54 84.88 | 89.55 94.34 | 100.56 105.07"
  \shape #'((0.1 . 0.2) (1.9 . -0.8) (0.9 . 0.7) (-0.2 . 0.0)) Slur a,4_( b,8 c8 \once \override Beam.positions = #'(1.0 . 2.1) d8_\tweak extra-offset #'(0.1 . 2) \open e8 fis8^\tweak extra-offset #'(0.23 . -0.22) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.37 . -2.74) -\markup "(" gis8^\tweak extra-offset #'(1.44 . -0.18) -\markup ")"^\tweak extra-offset #'(0.11 . -2.58) -\markup \fontsize #-2 \sharp ) |
  \shape #'((-1.0 . 0.2) (-1.2 . -0.5) (0.4 . 0.2) (0.0 . -0.1)) Slur a4_\tweak extra-offset #'(0.1 . -0.3) \open^( b8 c'8 \once \override Beam.positions = #'(-2.2 . -0.9) d'8 e'8^\tweak extra-offset #'(0.2 . -2.5) \open fis'8^\tweak extra-offset #'(-0.17 . -0.86) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.78 . -3.09) -\markup "(" gis'8^\tweak extra-offset #'(1.50 . -0.19) -\markup ")"^\tweak extra-offset #'(0.06 . -2.77) -\markup \fontsize #-2 \sharp ) |
  \shape #'((-0.2 . 0.2) (1.4 . 1.2) (-0.0 . 2.2) (-0.0 . 1.3)) Slur a'4^( g'!8^\tweak extra-offset #'(-0.00 . -1.96) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.61 . -4.58) -\markup "(" \once \override Accidental.extra-offset = #'(-0.29 . 0.00) f'!8^\tweak extra-offset #'(0.93 . -1.68) -\markup ")"^\tweak extra-offset #'(-0.12 . -4.25) -\markup \fontsize #-2 \natural \once \override Beam.positions = #'(-2.2 . -3.1) e'8^4 d'8 c'8 b8) |
  \shape #'((-0.1 . -0.0) (0.9 . -1.6) (1.1 . 0.4) (0.1 . 0.0)) Slur a4_4_( g8^\tweak extra-offset #'(0.18 . -0.02) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.43 . -2.63) -\markup "(" f8^\tweak extra-offset #'(1.50 . 0.04) -\markup ")"^\tweak extra-offset #'(0.29 . -2.51) -\markup \fontsize #-2 \natural \once \override Beam.positions = #'(1.2 . -0.0) e8 d8_\tweak extra-offset #'(-0.1 . -0.3) -4 c8 b,8) |
  \shape #'((0.6 . -0.1) (0.8 . -0.1) (-0.3 . 0.3) (-0.5 . 0.1)) Slur a,2_( <a a,>) |
  \shape #'((1.0 . 1.2) (1.2 . 0.9) (0.6 . -0.1) (-0.0 . -0.2)) Slur <c' a>2^( <c' a'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.03))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.43))
%}
  \euterpes-bars "22.93 38.84 49.05 58.24 75.52 91.49 99.88 108.32" \euterpes-places "8.8 11.7 13.5 15.7 17.5 19.5 21.3 | 25.3 28.1 29.9 31.8 33.5 35.5 37.3 | 41.13 44.66 | 51.28 55.1 | 60.86 63.31 65.03 66.85 68.62 71.19 74.15 | 77.35 80.37 83.16 84.59 86.59 88.13 89.78 | 93.09 96.74 | 101.87 105.3"
  \euterpes-key-at-end "-0.4 1.13" \key f \major \shape #'((-0.6 . 0.1) (-1.8 . -0.8) (-0.5 . 0.1) (-0.3 . -0.0)) Slur f4^( g8 a8_\open \once \override Beam.positions = #'(-3.3 . -2.1) bes8 c'8 d'8 e'8^\tweak extra-offset #'(-0.1 . -0.4) \open) |
  \shape #'((-0.1 . -0.2) (1.0 . -0.5) (-2.0 . -0.1) (-1.1 . -0.0)) Slur f'4^( e'8^\tweak extra-offset #'(-0.1 . -0.4) -4 d'8 \once \override Beam.positions = #'(3.4 . 2.7) c'8 bes8 a8_\tweak extra-offset #'(-0.3 . 0.2) -4 g8) |
  \shape #'((0.4 . 0.3) (0.4 . 0.2) (-0.1 . 0.4) (0.1 . 0.0)) Slur f2_( \once \override Stem.direction = #UP a^\tweak extra-offset #'(-0.2 . -0.8) \open) |
  \shape #'((-0.1 . 0.3) (-0.3 . 0.1) (-0.6 . -0.1) (-0.1 . -0.3)) Slur <c' a>2_( <f' c'>) \bar "||" |
  \shape #'((0.1 . 0.2) (1.0 . -0.7) (0.7 . 0.1) (-0.2 . -0.6)) Slur d4_\tweak extra-offset #'(-0 . 0.3) \open_( e8 f8 \once \override Beam.positions = #'(2.5 . 3.6) g8 a8_\tweak extra-offset #'(0.2 . 1.4) \open b8^\tweak extra-offset #'(0.40 . -0.16) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.27 . -2.74) -\markup "(" cis'8^\tweak extra-offset #'(1.56 . -0.06) -\markup ")"^\tweak extra-offset #'(0.23 . -2.64) -\markup \fontsize #-2 \sharp ) |
  \shape #'((0.0 . 0.2) (0.1 . -0.8) (-1.3 . -0.6) (-1.2 . 0.4)) Slur d'4^( c'!8^\tweak extra-offset #'(-0.06 . -0.98) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.78 . -3.43) -\markup "(" bes!8^\tweak extra-offset #'(1.05 . -0.55) -\markup ")"^\tweak extra-offset #'(-0.17 . -3.16) -\markup \fontsize #-2 \flat a8_4 g8 f8 e8) |
  \shape #'((0.2 . -0.0) (0.2 . 0.3) (-0.1 . -0.1) (-0.1 . 0.2)) Slur d2_\tweak extra-offset #'(-0.1 . -0.2) -4_( <f d>) |
  \stemDown \shape #'((0.3 . -0.2) (-0.6 . -0.2) (0.7 . 0.1) (-0.1 . -0.3)) Slur <f d'>2^( \stemNeutral <d' a>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.07))
%}
  \euterpes-bars "28.23 48.94 69.53 88.7 99.99 111.11" \euterpes-places "10.27 13.75 16.14 18.65 21.22 23.61 26.07 | 30.57 34.17 36.51 39.13 41.81 44.21 46.83 | 51.34 55.16 57.55 59.89 62.57 64.91 67.31 | 71.41 75.12 77.52 79.57 81.97 83.96 86.53 | 91.32 95.71 | 102.84 107.52"
  \once \override Staff.KeySignature.extra-offset = #'(0.26 . 0) \key bes \major \shape #'((-0.1 . 0.2) (1.4 . -0.2) (-0.1 . 0.2) (-0.2 . -0.0)) Slur bes,4_( c8 d8_\tweak extra-offset #'(0.2 . 1.9) \open es8 f8 g8 a8) |
  \shape #'((0.6 . -0.1) (-1.5 . -1.9) (-1.4 . -0.7) (0.0 . -0.2)) Slur bes4^( \once \override Beam.positions = #'(-2.5 . -2.2) c'8 d'8 es'8 f'8 g'8 a'8^\tweak extra-offset #'(-0.4 . 3.3) -4) |
  \shape #'((-0.2 . -0.1) (-1.0 . -0.4) (-1.1 . 0.9) (0.0 . 0.3)) Slur bes'4^( a'8 g'8 \once \override Beam.positions = #'(-1.8 . -2.2) f'8 es'8 d'8 c'8) |
  \stemUp \shape #'((-0.3 . -0.5) (-1.3 . -0.4) (-1.5 . -0.3) (-0.0 . 0.2)) Slur bes4_( \stemNeutral a8_\tweak extra-offset #'(0 . 0.9) -4 g8 \once \override Beam.positions = #'(1.3 . 0.7) f8 es8 d8 c8) |
  \shape #'((-0.0 . -0.1) (-0.1 . -0.1) (-0.2 . 0.0) (-0.2 . 0.0)) Slur <d bes,>2_( <d' d>) |
  \stemDown \shape #'((0.5 . 0.9) (0.5 . 0.6) (1.0 . 0.4) (0.7 . -0.7)) Slur <f d'>2( \stemNeutral <d' bes'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.12))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.32))
%}
  \euterpes-bars "28.18 49.51 68.9 86.76 97.03 107.12" \euterpes-places "10.15 13.46 15.46 17.97 20.08 23.16 26.12 | 31.09 34.4 36.79 39.47 41.7 44.78 47.69 | 51.96 55.61 58.64 60.8 62.86 65.08 67.19 | 71.19 74.27 76.38 78.32 80.54 82.65 84.76 | 89.1 93.55 | 99.08 103.36"
  \shape #'((0.2 . 0.4) (1.6 . 0.9) (-0.2 . 0.6) (-0.3 . 0.0)) Slur g,4_( \once \override Beam.positions = #'(-0.4 . 0.1) a,8 bes,8 c8 d8_\tweak extra-offset #'(0 . 2.3) \open e8^\tweak extra-offset #'(0.40 . -0.15) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.27 . -2.69) -\markup "(" fis8^\tweak extra-offset #'(1.56 . -0.18) -\markup ")"^\tweak extra-offset #'(0.29 . -2.76) -\markup \fontsize #-2 \sharp ) |
  \shape #'((-0.4 . -0.6) (-2.4 . -2.0) (-1.9 . 0.2) (0.1 . -0.4)) Slur g4^( a8_\tweak extra-offset #'(-0.2 . -0.2) \open bes8 \once \override Beam.positions = #'(-2.4 . -1.7) c'8 d'8 e'8^\tweak extra-offset #'(-0.06 . -2.16) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.95 . -4.46) -\markup "(" ^\tweak extra-offset #'(-0.1 . -2.5) \open fis'8^\tweak extra-offset #'(1.16 . -0.24) -\markup ")"^\tweak extra-offset #'(-0.12 . -3.06) -\markup \fontsize #-2 \sharp ) |
  \shape #'((-0.3 . -0.2) (-3.2 . -0.9) (-1.0 . 1.7) (0.1 . -0.1)) Slur g'4^( \once \override Accidental.extra-offset = #'(-0.26 . -0.06) f'!8^\tweak extra-offset #'(0.18 . -0.35) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.66 . -3.07) -\markup "(" es'!8^\tweak extra-offset #'(0.99 . 0.02) -\markup ")"^\tweak extra-offset #'(-0.23 . -2.43) -\markup \fontsize #-2 \flat \once \override Beam.positions = #'(-2.5 . -3.6) d'8 c'8 bes8 a8^\tweak extra-offset #'(0 . -1.3) -4) |
  \shape #'((-0.2 . 0.2) (-0.3 . -1.5) (1.9 . 0.6) (0.1 . -0.0)) Slur g4_( f8^\tweak extra-offset #'(0.34 . -0.53) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.38 . -3.02) -\markup "(" es8^\tweak extra-offset #'(1.50 . -0.06) -\markup ")"^\tweak extra-offset #'(0.28 . -2.51) -\markup \fontsize #-2 \flat d8_\tweak extra-offset #'(-0 . -0.3) -4 c8 bes,8 a,8) |
  \shape #'((0.3 . -0.1) (0.2 . 0.1) (-0.4 . -0.1) (-0.5 . 0.1)) Slur g,2_( <g g,>) |
  \shape #'((0.2 . 0.0) (-0.2 . 0.1) (-0.1 . -0.5) (-0.1 . 0.2)) Slur <g bes,>2_( <g bes>) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.40))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.74))
%}
  \euterpes-bars "23.77 39.48 48.47 57.82 75.28 93.44 111.43" \euterpes-places "9.93 12.44 14.25 16.12 17.99 19.91 21.72 | 25.52 28.32 30.13 32.06 33.93 35.86 37.67 | 41.29 45.08 | 50.98 54.6 | 60.03 63.01 64.71 66.52 68.39 71.01 73.64 | 77.67 80.36 82.28 84.21 86.2 89.23 91.98 | 95.72 99.16 101.85 103.83 105.82 107.69 109.38"
  \euterpes-key-at-end "-0.39 0.58 1.62 2.84" \key es \major \shape #'((-0.3 . 0.2) (0.5 . 0.4) (-0.1 . 0.9) (-0.2 . 0.1)) Slur es4_( f8 g8 \stemUp \once \override Beam.positions = #'(2.9 . 4.0) as8 bes8 c'8 d'8) |
  \stemNeutral \shape #'((0.1 . 0.3) (1.3 . 0.3) (-0.5 . 0.1) (-0.4 . -0.2)) Slur es'4^( d'8 c'8 \once \override Beam.positions = #'(3.3 . 2.3) bes8 as8 g8 f8) |
  \shape #'((0.5 . 0.2) (0.4 . 0.3) (0.2 . 0.2) (-0.2 . 0.2)) Slur es2^\tweak extra-offset #'(0.2 . -4) \tenuto( <g bes>) |
  \shape #'((0.4 . 0.2) (0.6 . 0.2) (0.2 . 0.1) (-0.1 . -0.0)) Slur <g es'>2( <g' es'>) \bar "||" |
  \shape #'((-0.4 . -0.2) (-0.3 . -1.5) (1.0 . -0.6) (0.1 . -0.4)) Slur c4_( d8_\tweak extra-offset #'(-0.1 . 1.3) \open es8 \once \override Beam.positions = #'(2.0 . 3.2) f8 g8 a8^\tweak extra-offset #'(0.24 . -0.18) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.46 . -2.55) -\markup "(" _\tweak extra-offset #'(0.3 . 1.1) \open_\tweak extra-offset #'(0.4 . -2) \tenuto b8^\tweak extra-offset #'(1.23 . -0.37) -\markup ")"^\tweak extra-offset #'(0.00 . -2.86) -\markup \fontsize #-2 \natural ) |
  \shape #'((0.5 . 0.1) (0.3 . -0.5) (-1.2 . -0.6) (-0.3 . 0.0)) Slur c'4^( d'8 es'8 \once \override Beam.positions = #'(-1.2 . 0.2) f'8 g'8 a'8^\tweak extra-offset #'(-0.11 . -0.40) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.87 . -2.94) -\markup "(" b'8^\tweak extra-offset #'(1.00 . -0.25) -\markup ")"^\tweak extra-offset #'(-0.12 . -2.85) -\markup \fontsize #-2 \natural ) |
  \shape #'((1.0 . 0.5) (0.7 . -0.6) (-0.8 . 0.3) (-0.2 . -0.5)) Slur c''4^\tweak extra-offset #'(-0 . -0.3) -4^( \once \override Beam.positions = #'(0.4 . -0.1) bes'!8^\tweak extra-offset #'(0.24 . -1.37) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.34 . -3.83) -\markup "(" ^\tweak extra-offset #'(0 . -1.3) -4 as'!8^\tweak extra-offset #'(0.88 . 0.09) -\markup ")"^\tweak extra-offset #'(-0.18 . -2.30) -\markup \fontsize #-2 \flat g'8 f'8 es'8 d'8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.95))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.19))
%}
  \euterpes-bars "22.13 30.08 38.43 57.41 70.02 82.75 95.89 102.96 110.84" \euterpes-places "9.69 12.32 13.67 15.42 16.94 18.75 20.32 | 23.89 27.45 | 32.29 35.57 | 45.96 48.06 49.64 51.22 52.73 54.37 56.01 | 58.75 61.03 62.55 64.12 65.7 67.16 68.68 | 71.66 73.82 75.28 76.74 78.2 79.83 81.47 | 84.45 86.96 88.3 89.76 91.28 92.8 94.43 | 97.47 100.56 | 104.96 108.11"
  \shape #'((-0.1 . -0.7) (-0.1 . -0.4) (0.4 . 0.4) (-0.1 . -0.3)) Slur c'4^( bes8^\tweak extra-offset #'(0.18 . -0.74) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.52 . -3.32) -\markup "(" as8^\tweak extra-offset #'(1.46 . -0.46) -\markup ")"^\tweak extra-offset #'(0.46 . -2.96) -\markup \fontsize #-2 \flat g8 f8 es8 d8) |
  \shape #'((0.3 . -0.2) (0.3 . 0.0) (-0.0 . -0.0) (-0.0 . 0.0)) Slur c2_( <es c>) |
  \shape #'((-0.2 . -0.2) (-0.7 . 0.0) (0.2 . 0.1) (-0.1 . -0.1)) Slur <es' es>2^( \stemUp <g es'>) \bar "||" |
  \key as \major \stemNeutral \shape #'((-0.3 . 0.0) (0.2 . -0.1) (-0.0 . 0.6) (-0.1 . 0.2)) Slur as,4_( bes,8 c8 des8 es8 f8 g8) |
  \shape #'((-0.2 . 1.7) (-0.9 . 0.2) (0.1 . -0.4) (-0.4 . -0.3)) Slur as4^( bes8 c'8 \once \override Beam.positions = #'(-2.2 . -0.9) des'8 es'8 f'8 g'8) |
  \shape #'((-0.3 . -0.0) (-2.4 . -0.8) (-0.4 . 0.9) (0.4 . 0.0)) Slur as'4^( g'8 f'8 \once \override Beam.positions = #'(-2.4 . -3.2) es'8 des'8 c'8 bes8) |
  \shape #'((-0.0 . -0.1) (-0.1 . -0.6) (1.1 . 0.5) (-0.1 . -0.1)) Slur as4_( g8 f8 es8 des8 c8 bes,8) |
  \shape #'((1.2 . 0.2) (0.4 . 0.5) (-0.3 . -0.2) (-0.1 . -0.3)) Slur as,2_( <es c'>) |
  \shape #'((0.7 . 1.7) (0.9 . 0.7) (0.2 . -0.2) (-0.8 . -0.1)) Slur <c' as>2^( <c' as'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.37))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.51))
%}
  \euterpes-bars "25.64 40.53 48.88 58.05 79.42 93.67 102.02 110.78" \euterpes-places "11.1 13.43 15.18 17.29 18.92 21.61 24.24 | 27.33 30.08 32.76 34.4 35.92 37.43 39.07 | 42.75 45.67 | 51.16 55.36 | 67.39 69.67 71.31 73 74.52 76.27 78.02 | 81.23 83.74 85.26 86.9 88.48 89.99 91.92 | 95.66 98.93 | 104.36 107.43"
  \shape #'((-0.3 . -0.5) (-1.6 . -1.1) (-0.3 . 0.1) (0.0 . 0.2)) Slur f4^( g8 as8 bes8 c'8 d'8^\tweak extra-offset #'(-0.06 . -0.54) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.81 . -2.96) -\markup "(" e'8^\tweak extra-offset #'(0.76 . -0.05) -\markup ")"^\tweak extra-offset #'(-0.41 . -2.59) -\markup \fontsize #-2 \natural ) |
  \shape #'((-0.1 . -0.0) (-2.7 . -0.6) (0.3 . 0.9) (0.2 . -0.2)) Slur f'4^( es'!8^\tweak extra-offset #'(-0.12 . -0.79) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.70 . -3.13) -\markup "(" des'!8^\tweak extra-offset #'(1.06 . -0.30) -\markup ")"^\tweak extra-offset #'(-0.11 . -2.62) -\markup \fontsize #-2 \flat \stemDown \once \override Beam.positions = #'(-3.1 . -3.9) c'8 bes8 as8 g8) |
  \stemNeutral \shape #'((0.1 . -0.4) (-0.1 . -0.2) (0.2 . 0.1) (-0.4 . 0.2)) Slur f2_( <f as,>) |
  \shape #'((-0.0 . 0.9) (0.2 . 0.6) (0.7 . 0.1) (0.2 . -0.3)) Slur <f c'>2^( <f' c'>) \bar "||" |
  \key des \major \shape #'((-0.1 . 0.1) (-0.6 . 0.0) (0.4 . 0.5) (-0.4 . -0.1)) Slur des4_( es8 f8 \once \override Beam.positions = #'(2.5 . 3.6) ges8 as8 bes8 c'8) |
  \shape #'((0.3 . -0.0) (1.3 . 0.1) (0.6 . -0.7) (-0.1 . -0.3)) Slur des'4^( c'8 bes8 \once \override Beam.positions = #'(2.4 . 1.6) as8 ges8 f8 es8) |
  \shape #'((-0.2 . 0.4) (-0.2 . 0.5) (-0.4 . 0.6) (-0.4 . 0.5)) Slur des2_( <f des>_\tweak extra-offset #'(-0 . 0.3) \tenuto) |
  \once \override Stem.direction = #DOWN \shape #'((-0.4 . 0.6) (-0.2 . 0.2) (-0.4 . 0.1) (-0.7 . 0.3)) Slur <f des'>2^( <f' des'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.36))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.40))
%}
  \euterpes-bars "29.9 47.95 66.17 83.22 93.26 103.54" \euterpes-places "12.32 15.42 17.23 19.62 21.49 24.82 27.8 | 31.77 34.75 36.56 38.72 40.53 43.51 46.43 | 50.11 53.73 56.76 58.63 60.74 62.6 64.36 | 68.15 71.31 73.29 75.16 77.2 79.25 81.12 | 85.56 89.47 | 95.31 99.45"
  \shape #'((0.1 . -0.0) (0.2 . 0.5) (-0.2 . 0.7) (-0.3 . -0.0)) Slur bes,4_( c8 des8 es8 f8 g8^\tweak extra-offset #'(0.35 . 0.43) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.40 . -2.04) -\markup "(" a8^\tweak extra-offset #'(1.11 . 0.26) -\markup ")"^\tweak extra-offset #'(0.06 . -2.23) -\markup \fontsize #-2 \natural _\tweak extra-offset #'(-0.1 . -0.2) \open ) |
  \shape #'((0.5 . -0.0) (1.5 . -0.2) (2.0 . -1.1) (0.1 . -0.4)) Slur bes4^( c'8 des'8 \once \override Beam.positions = #'(-1.4 . -0.4) es'8 f'8 g'8^\tweak extra-offset #'(-0.18 . -0.85) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.93 . -3.27) -\markup "(" a'8^\tweak extra-offset #'(0.94 . -0.63) -\markup ")"^\tweak extra-offset #'(-0.18 . -3.23) -\markup \fontsize #-2 \natural ^\tweak extra-offset #'(-0.6 . 4.2) \tenuto ) |
  \shape #'((-0.1 . -0.1) (-2.5 . -1.1) (-0.9 . 0.9) (0.0 . -0.1)) Slur bes'4^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) as'!8^\tweak extra-offset #'(-0.12 . -0.66) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.76 . -3.17) -\markup "(" ges'!8^\tweak extra-offset #'(0.94 . -0.38) -\markup ")"^\tweak extra-offset #'(-0.17 . -2.82) -\markup \fontsize #-2 \flat \once \override Beam.positions = #'(-1.3 . -2.5) f'8 es'8 des'8 c'8) |
  \stemUp \shape #'((0.2 . -0.0) (0.0 . 0.9) (-1.0 . 1.5) (-0.1 . -0.1)) Slur bes4_( \stemNeutral as8^\tweak extra-offset #'(0.17 . -0.30) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.52 . -2.88) -\markup "(" ges8^\tweak extra-offset #'(1.47 . 0.13) -\markup ")"^\tweak extra-offset #'(0.35 . -2.15) -\markup \fontsize #-2 \flat \once \override Beam.positions = #'(1.3 . 0.7) f8 es8 des8 c8) |
  \shape #'((0.2 . 0.3) (-0.3 . 0.5) (-0.1 . 0.0) (-0.0 . 0.6)) Slur bes,2_( <f bes,>_\tweak extra-offset #'(0.1 . 0.2) \tenuto) |
  \stemDown \shape #'((0.2 . 0.5) (-0.0 . 0.1) (-0.1 . 0.2) (-0.3 . 0.1)) Slur <f des'>2( \stemNeutral <des' bes'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.27))
%}
  \euterpes-bars "25.29 38.6 46.02 53.9 69.96 84.91 92.45 99.57" \euterpes-places "13.49 15.83 17.52 19.39 20.67 22.31 24 | 27.21 29.32 30.83 32.47 34.05 35.62 37.14 | 40.47 43.45 | 48.06 51.22 | 56.41 58.4 60.09 61.9 63.6 66.17 68.62 | 71.95 74.58 77.15 78.78 80.18 81.76 83.22 | 86.55 89.76 | 94.32 97.29"
  \euterpes-key-at-end "-0.34 0.7 1.78 2.8 3.7 4.77 6.05" \key ges \major \shape #'((-0.5 . -0.2) (0.6 . -0.2) (-0.0 . -0.4) (0.0 . -0.0)) Slur ges4^( as8 bes8 \once \override Beam.positions = #'(-2.5 . -1.5) ces'8 des'8 es'8 f'8) |
  \shape #'((-0.1 . -0.2) (0.2 . -0.8) (0.0 . 0.2) (-0.0 . 0.0)) Slur ges'4^( f'8 es'8 \once \override Beam.positions = #'(-2.5 . -3.7) des'8 ces'8 bes8 as8) |
  \shape #'((-0.1 . 0.2) (-0.9 . 0.0) (0.3 . -0.0) (-0.4 . 0.2)) Slur ges2( <ges bes>) |
  \shape #'((0.3 . 0.0) (0.1 . 0.1) (0.0 . 0.1) (0.0 . 0.1)) Slur <bes' bes>2( <des' bes'>) \bar "||" |
  \shape #'((0.0 . 0.1) (-0.3 . 0.4) (-1.0 . -0.1) (-0.3 . 0.0)) Slur es4_( f8 ges8 \stemUp \once \override Beam.positions = #'(2.9 . 4.1) as8 bes8 c'8^\tweak extra-offset #'(-0.06 . -0.07) -\markup \fontsize #-2 \flat^\tweak extra-offset #'(-0.81 . -2.66) -\markup "(" d'8^\tweak extra-offset #'(1.23 . -0.32) -\markup ")"^\tweak extra-offset #'(-0.06 . -2.92) -\markup \fontsize #-2 \natural ) |
  \stemNeutral \shape #'((0.0 . -0.0) (-0.5 . -0.8) (-1.1 . 0.3) (-0.1 . -0.0)) Slur es'4^( des'!8^\tweak extra-offset #'(-0.12 . -0.85) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.70 . -3.25) -\markup "(" ces'!8^\tweak extra-offset #'(0.53 . -0.44) -\markup ")"^\tweak extra-offset #'(-0.71 . -2.94) -\markup \fontsize #-2 \flat \once \override Beam.positions = #'(3.2 . 2.4) bes8 as8 ges8 f8) |
  \shape #'((0.3 . 0.3) (0.0 . 0.4) (-0.4 . 0.0) (-0.3 . 0.1)) Slur es2( <ges bes>) |
  \shape #'((0.2 . 0.2) (0.2 . 0.1) (0.2 . 0.0) (-0.0 . -0.1)) Slur <ges es'>2( <ges' es'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.80))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.64))
%}
  \euterpes-bars "30.48 51.22 70.55 89.29 100.1 110.78" \euterpes-places "12.56 16.06 18.28 20.85 23.42 25.87 28.03 | 32.82 36.44 38.84 41.46 43.74 46.31 48.76 | 53.9 57.29 59.57 61.73 64.01 66.17 68.39 | 72.94 76.44 78.55 80.59 82.75 84.8 86.96 | 91.51 95.8 | 102.52 106.87"
  \euterpes-key-at-end "-0.46 0.47 1.47 2.4 3.22 4.1 5.22 6.18 7.26 8.21 9.12 10.08" \key b \major \shape #'((0.2 . 0.2) (-0.8 . 0.5) (-2.7 . -0.8) (-0.7 . -0.4)) Slur b,4_( cis8 dis8_4 e8 fis8 gis8 ais8_\tweak extra-offset #'(-0.1 . 0.2) -4) |
  \shape #'((0.6 . -0.0) (-0.4 . -1.0) (-0.2 . -0.2) (-0.0 . 0.0)) Slur b4^( cis'8 dis'8 \once \override Beam.positions = #'(-1.4 . -0.7) e'8^\tweak extra-offset #'(-0 . -2.3) \open fis'8 gis'8 ais'8) |
  \shape #'((-0.2 . 0.0) (-1.1 . -0.6) (-0.0 . 0.3) (-0.1 . -0.0)) Slur b'4^( ais'8 gis'8 fis'8 e'8^\tweak extra-offset #'(-0 . -0.2) -4 dis'8 cis'8) |
  \stemUp \shape #'((-0.4 . -0.3) (0.6 . -2.4) (2.7 . 0.6) (0.3 . -0.2)) Slur b4_( \stemNeutral ais8_\tweak extra-offset #'(-0 . 1) -4 gis8 \once \override Beam.positions = #'(1.4 . 0.5) fis8 e8 dis8_\tweak extra-offset #'(-0 . 1.2) -4 cis8) |
  \shape #'((0.4 . -0.1) (-0.2 . 0.3) (-0.0 . -0.4) (0.1 . 0.4)) Slur b,2_( <fis b,>) |
  \stemDown \shape #'((0.5 . -0.2) (0.6 . -0.0) (0.1 . -0.4) (-0.2 . -0.4)) Slur <fis dis'>2^( \stemNeutral <fis' dis'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.88))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.52))
%}
  \euterpes-bars "28.85 48.12 66.46 83.51 93.96 105.06" \euterpes-places "12.61 15.36 17.11 19.1 20.91 24.12 27.16 | 30.89 33.99 35.86 38.49 40.41 43.45 46.43 | 50.34 53.73 56.47 58.52 60.5 62.49 64.53 | 68.74 71.54 73.41 75.39 77.38 79.19 81.29 | 86.49 90.34 | 96.59 101.21"
  \shape #'((-0.5 . -0.2) (-0.4 . -0.6) (-1.3 . -0.5) (-0.3 . -0.2)) Slur gis,4_\tweak extra-offset #'(-0.3 . -0.1) -1_( ais,8_\tweak extra-offset #'(-0.1 . 1) -2 b,8_\tweak extra-offset #'(0 . -0.3) -2 cis8 dis8 eis8^\tweak extra-offset #'(0.17 . -0.19) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.52 . -2.82) -\markup "(" fisis8^\tweak extra-offset #'(1.05 . -0.11) -\markup ")"^\tweak extra-offset #'(-0.06 . -2.22) -\markup \fontsize #-2 \doublesharp ) |
  \shape #'((-0.4 . -0.6) (0.2 . -1.0) (0.4 . -0.6) (-0.1 . -0.7)) Slur gis4^( ais8_\tweak extra-offset #'(-0.1 . -0.3) -4 b8 \once \override Beam.positions = #'(-2.5 . -1.4) cis'8 dis'8 eis'8^\tweak extra-offset #'(-0.06 . -1.00) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.75 . -3.56) -\markup "(" ^4 fisis'8^\tweak extra-offset #'(0.94 . -0.16) -\markup ")"^\tweak extra-offset #'(-0.29 . -2.14) -\markup \fontsize #-2 \doublesharp ) |
  \shape #'((-0.1 . -0.0) (-1.0 . -0.7) (-0.9 . 1.6) (0.1 . 0.0)) Slur gis'4^( fis'!8^\tweak extra-offset #'(0.00 . 0.03) -\markup \fontsize #-2 \doublesharp^\tweak extra-offset #'(-0.70 . -1.69) -\markup "(" e'!8^\tweak extra-offset #'(1.18 . 0.03) -\markup ")"^\tweak extra-offset #'(-0.06 . -2.56) -\markup \fontsize #-2 \natural ^\tweak extra-offset #'(-0.1 . -0.3) -4 \once \override Beam.positions = #'(-2.8 . -3.5) dis'8 cis'8 b8 ais8^\tweak extra-offset #'(0 . -1.6) -4) |
  \shape #'((-0.4 . -0.3) (-0.6 . 0.1) (-1.5 . 0.6) (-0.7 . 0.3)) Slur gis4_( fis8^\tweak extra-offset #'(0.24 . 0.25) -\markup \fontsize #-2 \doublesharp^\tweak extra-offset #'(-0.29 . -1.42) -\markup "(" e8^\tweak extra-offset #'(1.35 . -0.17) -\markup ")"^\tweak extra-offset #'(0.17 . -2.55) -\markup \fontsize #-2 \natural dis8_4 cis8 b,8 ais,8_2) |
  \shape #'((-0.3 . 0.4) (-0.1 . 0.3) (-0.2 . -0.2) (-0.0 . 0.5)) Slur gis,2_\tweak extra-offset #'(-0.3 . -0.1) -1_( <gis, dis>) |
  \shape #'((-0.2 . 1.5) (0.5 . 1.2) (0.3 . 0.3) (-0.1 . -0.2)) Slur <dis b>2^\tweak extra-offset #'(-0.5 . -0.4) -2_\tweak extra-offset #'(-0.3 . -0.3) -1^( <gis' b>^\tweak extra-offset #'(-0.1 . -0.2) -3) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.19))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.83))
%}
  \euterpes-bars "26.34 42.34 51.51 60.74 78.84 95.66 111.69" \euterpes-places "11.91 14.72 16.76 19.21 21.02 22.78 24.53 | 28.32 31.19 32.88 34.81 36.5 38.43 40.3 | 44.5 48 | 53.79 57.47 | 63.36 66.17 68.04 69.9 71.6 74.4 77.32 | 81 83.63 85.26 87.02 88.71 91.57 94.37 | 97.35 100.56 103.02 104.83 106.64 108.39 110.02"
  \euterpes-key-at-end "-0.43 0.81 1.83 2.73 3.69 4.76" \key e \major \shape #'((-0.1 . 0.0) (-0.3 . -0.4) (-0.9 . -1.6) (-0.1 . -1.3)) Slur e4_( fis8 gis8 \stemUp \once \override Beam.positions = #'(3.0 . 4.3) a8_\tweak extra-offset #'(0.1 . 1) \open b8 cis'8 dis'8) |
  \stemNeutral \shape #'((0.7 . -0.6) (-0.8 . -1.6) (-1.1 . 0.7) (0.1 . 0.1)) Slur e'4^\tweak extra-offset #'(-0.2 . -1) -4^( dis'8 cis'8 \once \override Beam.positions = #'(3.2 . 2.0) b8 a8_4 gis8 fis8) |
  \shape #'((-0.1 . -0.1) (0.0 . -0.2) (-0.1 . -0.1) (0.1 . 0.0)) Slur e2( <e' e>) |
  \shape #'((-0.1 . -0.5) (0.3 . 0.3) (0.1 . -0.3) (-0.0 . -0.2)) Slur <gis e'>2( <gis' e'>) \bar "||" |
  \shape #'((-0.1 . -0.2) (-1.1 . -0.2) (-1.0 . -1.8) (-0.1 . -0.7)) Slur cis4_( dis8_\tweak extra-offset #'(-0 . 1.3) -4 e8 \once \override Beam.positions = #'(2.1 . 3.2) fis8 gis8 ais8^\tweak extra-offset #'(0.18 . -0.48) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.46 . -2.76) -\markup "(" _\tweak extra-offset #'(0 . 0.7) -4 bis8^\tweak extra-offset #'(1.23 . -0.10) -\markup ")"^\tweak extra-offset #'(0.00 . -2.74) -\markup \fontsize #-2 \sharp ) |
  \shape #'((0.3 . 0.5) (0.2 . 0.1) (0.1 . -0.4) (-0.0 . 0.0)) Slur cis'4^( dis'8 e'8^\tweak extra-offset #'(-0.1 . -2.1) \open \once \override Beam.positions = #'(-1.2 . 0.0) fis'8 gis'8 ais'8^\tweak extra-offset #'(-0.06 . -0.72) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.75 . -3.12) -\markup "(" bis'8^\tweak extra-offset #'(1.24 . -0.16) -\markup ")"^\tweak extra-offset #'(0.00 . -2.68) -\markup \fontsize #-2 \sharp ) |
  \shape #'((0.9 . 0.5) (0.6 . -0.1) (0.3 . 0.8) (0.0 . 0.5)) Slur cis''4^\tweak extra-offset #'(0 . -0.3) -4^( \tweak Accidental.extra-offset #'(-0.18 . 0.35) b'!8^\tweak extra-offset #'(-0.11 . -1.21) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.81 . -3.94) -\markup "(" ^\tweak extra-offset #'(-0.1 . -1.4) -4 a'!8^\tweak extra-offset #'(1.00 . 0.03) -\markup ")"^\tweak extra-offset #'(-0.12 . -2.39) -\markup \fontsize #-2 \natural gis'8 fis'8 e'8^\tweak extra-offset #'(0 . -1.6) -4 dis'8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.83))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.47))
%}
  \euterpes-bars "28.85 40.35 51.33 75.57 93.67 111.48" \euterpes-places "11.86 15.24 17.34 19.74 21.9 24.35 26.45 | 31.65 36.27 | 43.45 47.6 | 60.33 63.31 65.23 67.45 69.5 71.54 73.64 | 78.2 81.47 83.39 85.56 87.54 89.64 91.8 | 95.78 98.81 100.91 103.13 105.12 107.28 109.38"
  \shape #'((0.3 . -0.9) (-0.5 . -0.3) (-0.8 . 0.6) (-0.2 . -0.1)) Slur cis'4^( b8^\tweak extra-offset #'(0.18 . -0.79) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.63 . -3.52) -\markup "(" a8^\tweak extra-offset #'(1.35 . -0.36) -\markup ")"^\tweak extra-offset #'(0.18 . -3.08) -\markup \fontsize #-2 \natural _\tweak extra-offset #'(-0 . 0.2) -4 gis8 fis8 e8 dis8_\tweak extra-offset #'(0 . -0.2) -4) |
  \shape #'((0.7 . 0.1) (0.6 . 0.3) (-0.0 . 0.2) (-0.1 . 0.6)) Slur cis2_( <e cis>) |
  \shape #'((-0.4 . 0.0) (-0.3 . 0.1) (-0.4 . 0.1) (-0.3 . 0.1)) Slur <e' e>2^( \stemUp <gis e'>) \bar "||" |
  \key a \major \stemNeutral \shape #'((0.3 . 0.2) (1.1 . 0.3) (-0.1 . 0.1) (-0.2 . 0.1)) Slur a,4_( b,8 cis8 \once \override Beam.positions = #'(1.1 . 2.2) d8_\tweak extra-offset #'(0.1 . 2.1) \open e8 fis8 gis8) |
  \shape #'((-1.0 . 2.3) (-0.9 . 1.1) (-1.0 . 0.8) (0.2 . -0.3)) Slur a4_\open^( b8 cis'8 \once \override Beam.positions = #'(-2.2 . -1.0) d'8 e'8^\tweak extra-offset #'(0 . -1.9) \open fis'8 gis'8) |
  \shape #'((-0.3 . 0.0) (0.8 . 0.0) (-0.1 . 0.4) (-0.2 . 0.5)) Slur a'4^( gis'8 fis'8 \once \override Beam.positions = #'(-2.1 . -3.2) e'8^4 d'8 cis'8 b8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.56))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.20))
%}
  \euterpes-bars "25.99 35.86 46.31 66.4 85.61 96.07 106.58" \euterpes-places "10.51 13.37 15.42 17.7 19.74 21.96 24 | 27.91 32.18 | 38.37 42.51 | 48.94 52.03 54.08 56.53 58.63 61.9 64.82 | 68.74 72.42 75.28 77.44 79.6 81.88 83.69 | 88.01 92.21 | 98.2 102.29"
  \shape #'((0.0 . -0.0) (0.9 . -1.8) (0.1 . 0.3) (0.0 . 0.0)) Slur a4_4_( gis8 fis8 \once \override Beam.positions = #'(1.2 . 0.1) e8 d8_\tweak extra-offset #'(-0.2 . -0.4) -4 cis8 b,8) |
  \shape #'((0.2 . -0.0) (-0.2 . 0.2) (-0.6 . -0.7) (-0.1 . -0.4)) Slur <e a,>2_( <e cis'>) |
  \shape #'((0.3 . 1.0) (0.9 . 1.1) (1.5 . 0.5) (0.9 . -0.7)) Slur <cis' a>2( <cis' a'>) \bar "||" |
  \shape #'((-0.0 . -0.5) (-1.5 . -1.2) (1.5 . -0.3) (-0.6 . 0.5)) Slur fis4^( \once \override Beam.positions = #'(2.0 . 2.6) gis8 a8_\tweak extra-offset #'(0.1 . -0.2) \open \once \override Beam.positions = #'(-3.2 . -2.0) b8 cis'8 dis'8^\tweak extra-offset #'(-0.23 . -0.68) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.92 . -3.13) -\markup "(" eis'8^\tweak extra-offset #'(1.18 . -0.57) -\markup ")"^\tweak extra-offset #'(-0.17 . -3.09) -\markup \fontsize #-2 \sharp ^\tweak extra-offset #'(-0.1 . -0.8) -4 ) |
  \shape #'((-0.2 . 0.1) (-2.5 . -0.7) (-2.1 . 2.8) (0.2 . 1.2)) Slur fis'4^( \tweak Accidental.extra-offset #'(-0.12 . -0.35) e'!8^\tweak extra-offset #'(-0.06 . -1.02) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.76 . -3.92) -\markup "(" ^\tweak extra-offset #'(-0.1 . -1.5) -4 d'!8^\tweak extra-offset #'(1.17 . 0.30) -\markup ")"^\tweak extra-offset #'(-0.06 . -1.89) -\markup \fontsize #-2 \natural \stemDown \once \override Beam.positions = #'(-3.2 . -4.2) cis'8 b8 a8^\tweak extra-offset #'(0 . -1.4) -4 gis8) |
  \stemNeutral \shape #'((0.3 . 0.0) (0.6 . 0.0) (-0.2 . 0.2) (-0.2 . 0.1)) Slur <fis a>2( <fis cis'>) |
  \shape #'((0.3 . 0.5) (-0.3 . -0.1) (1.0 . 0.7) (1.0 . -0.8)) Slur <cis' a>2( <fis' cis'>) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.83))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.47))
%}
  \euterpes-bars "27.16 47.19 58.63 70.49 91.22 111.63" \euterpes-places "9.64 13.32 15.53 17.75 20.03 22.48 24.88 | 29.9 33.46 36.03 38.37 40.76 42.81 45.14 | 49.87 54.6 | 61.44 65.99 | 73.23 76.44 78.43 80.65 82.93 86.2 89.18 | 93.38 97.06 98.99 101.21 103.54 106.81 109.73"
  \euterpes-key-at-end "-0.29 1.06 2.2 3.48" \key d \major \shape #'((-0.1 . -0.3) (0.1 . -0.7) (-0.2 . -0.6) (-0.2 . -0.8)) Slur d4_\open_( e8 fis8 \once \override Beam.positions = #'(2.4 . 3.6) g8 a8_\tweak extra-offset #'(0 . 1.3) \open b8 cis'8) |
  \shape #'((0.3 . 0.0) (-1.7 . -1.5) (-0.5 . 0.4) (-0.0 . -0.4)) Slur d'4^( cis'8 b8 \once \override Beam.positions = #'(2.3 . 1.6) a8_4 g8 fis8 e8) |
  \shape #'((0.2 . -0.1) (0.1 . 0.0) (-0.5 . -0.2) (-0.2 . -0.2)) Slur d2_\tweak extra-offset #'(0.1 . -0.2) \open_( <fis a>) |
  \stemDown \shape #'((0.5 . -0.2) (0.2 . -0.1) (1.2 . 0.2) (0.9 . -1.0)) Slur <fis d'>2^( \stemNeutral <fis' d'>) \bar "||" |
  \shape #'((-0.2 . -0.2) (1.1 . -0.4) (-1.0 . -0.4) (-1.2 . -1.5)) Slur b,4_( cis8 d8_\tweak extra-offset #'(0.1 . 1.8) \open \once \override Beam.positions = #'(1.4 . 2.4) e8 fis8 gis8^\tweak extra-offset #'(0.29 . -0.40) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.29 . -2.75) -\markup "(" ais8^\tweak extra-offset #'(1.58 . -0.04) -\markup ")"^\tweak extra-offset #'(0.23 . -2.62) -\markup \fontsize #-2 \sharp _\tweak extra-offset #'(-0.1 . 0.5) -4 ) |
  \shape #'((0.3 . -0.1) (-0.7 . -0.8) (-1.7 . -0.6) (-0.4 . -0.5)) Slur b4^( cis'8 d'8 \once \override Beam.positions = #'(-1.4 . -0.8) e'8^\tweak extra-offset #'(0.1 . -2.2) \open fis'8 gis'8^\tweak extra-offset #'(-0.23 . -0.79) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.81 . -3.31) -\markup "(" ais'8^\tweak extra-offset #'(0.94 . -0.18) -\markup ")"^\tweak extra-offset #'(-0.29 . -2.76) -\markup \fontsize #-2 \sharp ) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.54))
%}
  \euterpes-bars "24.59 39.95 48.82 57.76 77.44 94.78 111.81" \euterpes-places "9.87 13.14 15.88 17.64 19.39 21.14 23.01 | 26.63 29.2 31.01 32.7 34.46 36.21 38.08 | 41.93 45.49 | 51.04 54.6 | 63.6 66.46 68.21 70.25 72.01 73.93 75.74 | 79.36 82.69 84.68 87.19 88.94 90.99 92.97 | 97.06 100.1 101.91 104.07 105.94 107.92 109.73"
  \shape #'((0.2 . -0.1) (-2.2 . -0.8) (-0.9 . 1.2) (-0.2 . 0.5)) Slur b'4^( \once \override Accidental.extra-offset = #'(-0.35 . 0.12) a'!8^\tweak extra-offset #'(-0.06 . -0.54) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.52 . -3.16) -\markup "(" g'!8^\tweak extra-offset #'(0.95 . -0.27) -\markup ")"^\tweak extra-offset #'(-0.23 . -2.81) -\markup \fontsize #-2 \natural \once \override Beam.positions = #'(-1.5 . -2.3) fis'8 e'8^4 d'8 cis'8) |
  \stemUp \shape #'((-0.4 . -0.8) (-0.5 . -1.3) (-0.8 . -0.7) (0.0 . -0.4)) Slur b4_( \stemNeutral a8^\tweak extra-offset #'(0.17 . -0.27) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.70 . -3.18) -\markup "(" _\tweak extra-offset #'(0.2 . 1) -4 g8^\tweak extra-offset #'(1.35 . -0.22) -\markup ")"^\tweak extra-offset #'(0.23 . -2.65) -\markup \fontsize #-2 \natural \once \override Beam.positions = #'(1.9 . 0.8) fis8 e8 d8_\tweak extra-offset #'(0 . 0.8) -4 cis8) |
  \shape #'((-0.0 . -0.3) (0.1 . -0.1) (-0.4 . -0.6) (-0.1 . -0.2)) Slur <d b,>2( <d' d>) |
  \stemDown \shape #'((0.2 . 0.8) (0.3 . 0.6) (0.5 . 0.4) (0.0 . 0.1)) Slur <fis d'>2( \stemNeutral <d' b'>) \bar "||" |
  \key g \major \shape #'((-0.2 . 0.0) (0.6 . -0.3) (-0.9 . -0.7) (-0.1 . -0.6)) Slur g,4_( a,8 b,8 c8 d8_\tweak extra-offset #'(0.1 . 1.5) \open e8 fis8) |
  \shape #'((-0.8 . -0.3) (-2.0 . -1.4) (-1.3 . 0.6) (0.3 . 0.1)) Slur g4^( a8_\tweak extra-offset #'(0.2 . -0.2) \open b8 \once \override Beam.positions = #'(-2.4 . -1.6) c'8 d'8 e'8^\tweak extra-offset #'(-0.1 . -1.9) \open fis'8) |
  \shape #'((-0.2 . -0.1) (1.7 . 0.4) (1.6 . 0.3) (-0.2 . 1.1)) Slur g'4^( fis'8 e'8^4 \once \override Beam.positions = #'(-2.5 . -3.6) d'8 c'8 b8 a8^\tweak extra-offset #'(0 . -1.3) -4) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.83))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.47))
%}
  \euterpes-bars "24.12 34.69 46.25 65.82 83.98 93.91 103.48 111.08" \euterpes-places "8.7 11.97 14.02 16 17.93 19.91 22.02 | 26.75 30.72 | 37.49 42.05 | 48.82 52.09 54.19 56.76 58.69 61.55 64.3 | 67.92 71.36 74.17 76.15 78.14 80.12 81.93 | 86.14 89.88 | 95.78 99.98 | 107.84"
  \shape #'((-0.1 . 0.2) (-0.2 . -0.3) (-0.9 . 0.1) (0.1 . 0.2)) Slur g4_( fis8 e8 d8_\tweak extra-offset #'(-0 . -0.2) -4 c8 b,8 a,8) |
  \shape #'((0.1 . 0.0) (-0.7 . 0.0) (0.8 . 0.1) (-0.2 . 0.3)) Slur g,2_( <g g,>) |
  \shape #'((-0.2 . 1.3) (0.5 . 1.5) (0.6 . 0.1) (-0.0 . -0.1)) Slur <g b>2^( <g' b>) \bar "||" |
  \shape #'((-0.4 . -0.6) (0.2 . -1.2) (-0.7 . -0.1) (-0.1 . 0.1)) Slur e4^( fis8 g8 \once \override Beam.positions = #'(-3.6 . -2.5) a8^\tweak extra-offset #'(0.1 . -2.9) \open b8 cis'8^\tweak extra-offset #'(-0.17 . -0.88) -\markup \fontsize #-2 \natural^\tweak extra-offset #'(-0.87 . -3.11) -\markup "(" dis'8^\tweak extra-offset #'(0.88 . 0.06) -\markup ")"^\tweak extra-offset #'(-0.29 . -2.58) -\markup \fontsize #-2 \sharp ) |
  \shape #'((0.8 . -0.7) (1.0 . -1.2) (-0.5 . -0.6) (-0.3 . -0.2)) Slur e'4^\tweak extra-offset #'(-0.1 . -1) -4^( d'!8^\tweak extra-offset #'(-0.17 . -1.43) -\markup \fontsize #-2 \sharp^\tweak extra-offset #'(-0.81 . -4.11) -\markup "(" c'!8^\tweak extra-offset #'(0.94 . -1.08) -\markup ")"^\tweak extra-offset #'(-0.24 . -3.62) -\markup \fontsize #-2 \natural \once \override Beam.positions = #'(3.1 . 2.2) b8 a8_4 g8 fis8) |
  \shape #'((0.3 . -0.0) (0.3 . -0.1) (0.2 . 0.1) (-0.0 . -0.0)) Slur e2_( <e' e>) |
  \shape #'((0.6 . 0.4) (0.8 . 0.4) (0.3 . 0.1) (-0.0 . 0.1)) Slur <g' e'>2^( <b' b>) |
  <e' e'>1^\tweak extra-offset #'(-1.7 . 0.2) \open_\tweak extra-offset #'(0.3 . 1.8) -4 \bar "|." |
  } \new Voice \fixed c' {
  s1*4/4 | % 1.1
  s1*4/4 | % 1.2
  s1*4/4 | % 1.3
  s1*4/4 | % 1.4
  s1*4/4 | % 1.5
  s1*4/4 | % 1.6
  s1*4/4 | % 2.1
  s1*4/4 | % 2.2
  s1*4/4 | % 2.3
  s1*4/4 | % 2.4
  s1*4/4 | % 2.5
  s1*4/4 | % 2.6
  s1*4/4 | % 3.1
  s1*4/4 | % 3.2
  s2 \stemDown \once \override NoteColumn.force-hshift = #1.15 a2 | % 3.3
  s1*4/4 | % 3.4
  s1*4/4 | % 3.5
  s1*4/4 | % 3.6
  s1*4/4 | % 3.7
  s1*4/4 | % 3.8
  s1*4/4 | % 4.1
  s1*4/4 | % 4.2
  s1*4/4 | % 4.3
  s1*4/4 | % 4.4
  s1*4/4 | % 4.5
  s1*4/4 | % 4.6
  s1*4/4 | % 5.1
  s1*4/4 | % 5.2
  s1*4/4 | % 5.3
  s1*4/4 | % 5.4
  s1*4/4 | % 5.5
  s1*4/4 | % 5.6
  s1*4/4 | % 6.1
  s1*4/4 | % 6.2
  s1*4/4 | % 6.3
  s1*4/4 | % 6.4
  s1*4/4 | % 6.5
  s1*4/4 | % 6.6
  s1*4/4 | % 6.7
  s1*4/4 | % 7.1
  s1*4/4 | % 7.2
  s1*4/4 | % 7.3
  s1*4/4 | % 7.4
  s1*4/4 | % 7.5
  s1*4/4 | % 7.6
  s1*4/4 | % 7.7
  s1*4/4 | % 7.8
  s1*4/4 | % 7.9
  s1*4/4 | % 8.1
  s1*4/4 | % 8.2
  s1*4/4 | % 8.3
  s1*4/4 | % 8.4
  s1*4/4 | % 8.5
  s1*4/4 | % 8.6
  s1*4/4 | % 8.7
  s1*4/4 | % 8.8
  s1*4/4 | % 9.1
  s1*4/4 | % 9.2
  s1*4/4 | % 9.3
  s1*4/4 | % 9.4
  s1*4/4 | % 9.5
  s1*4/4 | % 9.6
  s1*4/4 | % 10.1
  s1*4/4 | % 10.2
  s1*4/4 | % 10.3
  s1*4/4 | % 10.4
  s1*4/4 | % 10.5
  s1*4/4 | % 10.6
  s1*4/4 | % 10.7
  s1*4/4 | % 10.8
  s1*4/4 | % 11.1
  s1*4/4 | % 11.2
  s1*4/4 | % 11.3
  s1*4/4 | % 11.4
  s1*4/4 | % 11.5
  s1*4/4 | % 11.6
  s1*4/4 | % 12.1
  s1*4/4 | % 12.2
  s1*4/4 | % 12.3
  s1*4/4 | % 12.4
  s1*4/4 | % 12.5
  s1*4/4 | % 12.6
  s1*4/4 | % 13.1
  s1*4/4 | % 13.2
  s1*4/4 | % 13.3
  s1*4/4 | % 13.4
  s1*4/4 | % 13.5
  s1*4/4 | % 13.6
  s1*4/4 | % 13.7
  s1*4/4 | % 14.1
  s1*4/4 | % 14.2
  s1*4/4 | % 14.3
  s1*4/4 | % 14.4
  s1*4/4 | % 14.5
  s1*4/4 | % 14.6
  s1*4/4 | % 15.1
  s1*4/4 | % 15.2
  s1*4/4 | % 15.3
  s1*4/4 | % 15.4
  s1*4/4 | % 15.5
  s1*4/4 | % 15.6
  s1*4/4 | % 15.7
  s1*4/4 | % 16.1
  s1*4/4 | % 16.2
  s1*4/4 | % 16.3
  s1*4/4 | % 16.4
  s1*4/4 | % 16.5
  s1*4/4 | % 16.6
  s1*4/4 | % 17.1
  s1*4/4 | % 17.2
  s1*4/4 | % 17.3
  s1*4/4 | % 17.4
  s1*4/4 | % 17.5
  s1*4/4 | % 17.6
  s1*4/4 | % 17.7
  s1*4/4 | % 18.1
  s1*4/4 | % 18.2
  s1*4/4 | % 18.3
  s1*4/4 | % 18.4
  s1*4/4 | % 18.5
  s1*4/4 | % 18.6
  s1*4/4 | % 18.7
  s1*4/4 | % 18.8
  } >>
  }
  \layout { \context { \Score \omit BarNumber } }
}
