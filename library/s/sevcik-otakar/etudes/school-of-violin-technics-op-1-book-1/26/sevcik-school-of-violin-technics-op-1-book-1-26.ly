\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 26 (G. Schirmer, 1905), pages 34 to 36 of the scan.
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
  left-margin = 15.72\mm
  right-margin = 11.50\mm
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
  \translate #'(53.72 . -77.71) \fontsize #4.00 "26."
% facsimile only: end
%{ optimized only:
  \translate #'(53.72 . -10.48) \fontsize #4.00 "26."
%}
% facsimile only: begin
  \translate #'(11.28 . -81.36) \fontsize #1.54 \override #'(line-width . 31.98) \justify-line { "Beispiele" "in" "allen" "Tonarten." }
% facsimile only: end
%{ optimized only:
  \translate #'(11.28 . -14.12) \fontsize #1.54 \override #'(line-width . 31.98) \justify-line { "Beispiele" "in" "allen" "Tonarten." }
%}
% facsimile only: begin
  \translate #'(71.83 . -81.53) \fontsize #1.84 \override #'(line-width . 25.68) \justify-line { "Exercises" "in" "All" "Keys." }
% facsimile only: end
%{ optimized only:
  \translate #'(71.83 . -14.30) \fontsize #1.84 \override #'(line-width . 25.68) \justify-line { "Exercises" "in" "All" "Keys." }
%}
% facsimile only: begin
  \translate #'(56.10 . -79.62) \override #'(thickness . 1.4) \draw-line #'(0 . -1.79)
% facsimile only: end
%{ optimized only:
  \translate #'(56.10 . -12.39) \override #'(thickness . 1.4) \draw-line #'(0 . -1.79)
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
<< {
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.55))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.32))
%}
  \euterpes-bars "29.32 51.08 72.7 92.24 111.73" \euterpes-places "9.48 11.91 14.46 16.77 19.43 21.69 24.12 26.66 | 31.46 33.86 36.32 38.86 42.22 44.59 46.9 49.62 | 53.73 56.21 58.53 60.96 63.67 65.93 68.3 70.79 | 74.89 76.98 78.77 81.78 83.86 86 87.96 90.45 | 94.85 96.52 99.53 101.21 103.46 105.6 107.74 109.65"
  \clef treble \time 4/4 \repeat volta 2 { \shape #'((-0.6 . 1.0) (-0.3 . 0.2) (-0.2 . -0.0) (0.3 . -0.2)) Slur e4^( \once \override Beam.positions = #'(0.7 . 1.4) d8 f8 \stemUp c'4 \once \override Beam.positions = #'(3.2 . 3.9) b8 d'8) |
  \stemNeutral \once \override Beam.positions = #'(1.1 . 2.2) \shape #'((-0.4 . 0.2) (-0.2 . 0.8) (-1.7 . 1.8) (0.5 . 0.6)) Slur <c e>8^( <g, d>8 <c e>8 <g, g>8 \stemUp \once \override Beam.positions = #'(4.9 . 5.0) f'8_\tweak extra-offset #'(0.2 . -0.7) -2 g'8^\tweak extra-offset #'(0.4 . -1.2) -3 f'8 e'8_\tweak extra-offset #'(-0.3 . -1.1) -2) |
  }
  \once \override Beam.positions = #'(3.7 . 4.2) \shape #'((-0.2 . -0.0) (-0.5 . -0.6) (-2.6 . 0.5) (-0.7 . 0.5)) Slur c'8^( \shape #'((-0.3 . -0.2) (-0.5 . 0.1) (-0.0 . 0.3) (0.1 . 0.0)) Tie e'8^\tweak extra-offset #'(0.4 . -1.1) -4^~ e'4 e'4^\tweak extra-offset #'(-0.3 . -3) \open \once \override Beam.positions = #'(5.1 . 4.7) g'8 e'8^\tweak extra-offset #'(0.5 . -0.9) \open) |
  \shape #'((-0.6 . -0.2) (0.4 . -0.7) (1.5 . -0.2) (2.5 . -1.5)) Slur c'4^( b4 d'4 c'4) \bar "||" |
  \once \override Beam.positions = #'(5.4 . 5.0) \shape #'((-0.3 . -0.3) (-0.8 . -1.4) (-1.8 . -0.2) (0.0 . -0.2)) Slur a'8^( e'8 gis'8 \shape #'((-0.4 . -0.4) (-0.2 . 0.0) (0.1 . 0.1) (0.2 . -0.2)) Tie e'8^~ \once \override Beam.positions = #'(5.4 . 5.5) e'8 a'8 gis'8 e'8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.17))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.24))
%}
  \euterpes-bars "25.5 46.56 73.22 92.88 111.39" \euterpes-places "7.98 9.99 12.09 15.07 17.26 19.29 21.32 23.48 | 28.71 30.63 32.5 34.93 38.11 40.11 42.08 45.13 | 49.16 50.55 51.82 54.54 55.92 57.54 58.76 60.32 61.71 63.21 64.54 65.99 67.38 68.94 70.5 72 | 75.76 78.42 80.5 82.24 84.26 86.98 88.95 90.86 | 94.73 96.64 99.47 101.61 103.64 105.66 107.68 109.65"
  \shape #'((-1.0 . -0.4) (-0.1 . -1.2) (0.5 . -0.9) (0.0 . -0.6)) Slur a'4^( \once \override Beam.positions = #'(4.3 . 5.2) e'8 gis'8 b'4 \once \override Beam.positions = #'(4.7 . 5.6) e'8 a'8) \bar "||" |
  a'4 e'4^\tweak extra-offset #'(-0.2 . -0.6) \open gis'4 e'4^\tweak extra-offset #'(-0.2 . -0) \open |
  \stemNeutral a'1 \bar "||" |
  \stemUp a'2 f'2^\tweak extra-offset #'(-0 . 0.3) -1 |
  \shape #'((-0.4 . 0.2) (1.8 . 0.6) (-1.4 . 0.4) (0.3 . 0.6)) Slur f'4^( e'4^\tweak extra-offset #'(0 . -3) \open \once \override Beam.positions = #'(6.0 . 6.1) f'8 a'8 c''8^\tweak extra-offset #'(0.3 . -1.3) -4 a'8^\tweak extra-offset #'(0.4 . -0.8) -3) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.72))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.10))
%}
  \euterpes-bars "31.87 62.05 87.44 111.33" \euterpes-places "7.98 10.76 14.23 17 20.94 23.65 26.26 29.15 | 33.89 36.67 38.49 40.54 42.62 45.51 48.09 50.23 52.48 54.51 56.99 59.8 | 65.18 67.95 70.9 73.53 76.54 80.04 82.53 85.01 | 90.1 93.57 95.89 98.32 102.02 104.45 106.99 109.25"
  \stemNeutral a4^\tweak extra-offset #'(-0 . -0.6) \open \stemUp \once \override Beam.positions = #'(3.4 . 3.2) c'8 a8 \once \override Accidental.extra-offset = #'(-0.29 . -0.06) bes2 |
  \stemNeutral \once \override Beam.positions = #'(3.1 . 3.1) \shape #'((0.1 . -0.2) (2.1 . -0.8) (2.9 . 1.6) (-0.3 . 0.3)) Slur <f a>16_( <g bes>16 <f a>16 <g bes>16 <f a>8 <a c'>8 <g bes>16 <a c'>16 <g bes>16 <a c'>16 \once \override Beam.positions = #'(3.8 . 3.2) <bes d'>8^\tweak extra-offset #'(-0.1 . -2.2) -3_\tweak extra-offset #'(-0.05 . 0.73) -4^\tweak extra-offset #'(0.1 . 0.2) -4 <e bes>8_2) \bar "||" |
  \shape #'((0.2 . 0.3) (1.3 . 0.4) (1.6 . 1.2) (0.2 . 0.3)) Slur <a, f>8_( <c g>8 <a, f>8 <c g>8 \once \override Beam.positions = #'(2.0 . 2.3) <a, f>8 \once \override Accidental.extra-offset = #'(-0.17 . -0.23) <bes, e>8 <a, f>8 <c a>8) |
  \shape #'((-0.4 . 0.3) (-0.5 . 0.0) (0.7 . 0.4) (2.0 . -0.4)) Slur g8^( fis8^\tweak extra-offset #'(0.4 . -1.6) -3 g8^\tweak extra-offset #'(0.5 . -0.1) -3 a8 \once \override Beam.positions = #'(1.9 . 1.8) \once \override Accidental.extra-offset = #'(-0.35 . -0.06) f8 e8 f4) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.13))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.82))
%}
  \euterpes-bars "27.99 50.6 81.54 111.27" \euterpes-places "8.04 11.16 13.71 15.85 18.28 20.53 22.79 25.97 | 30.42 34.06 36.2 38.05 40.48 43.72 46.15 48.29 | 53.44 55.46 57.08 58.87 60.49 62.4 64.02 65.87 67.43 69.34 70.9 72.98 74.6 76.51 78.07 79.87 | 84.26 85.94 87.62 89.41 90.97 92.88 94.56 96.29 97.8 99.53 101.26 102.94 104.5 106.53 108.09 109.94"
  \stemUp \once \override Beam.positions = #'(4.0 . 4.3) \shape #'((-0.2 . -0.2) (-1.6 . -1.3) (-2.5 . 0.2) (-0.2 . -0.1)) Slur d'8^( cis'8 d'8 a8 \once \override Beam.positions = #'(4.1 . 4.1) d'8 cis'8 d'8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes8) |
  \once \override Beam.positions = #'(3.1 . 4.0) \shape #'((-0.3 . -0.3) (-2.8 . -1.9) (-2.0 . 0.4) (0.4 . -0.0)) Slur a8^( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes8 a8 d'8 \once \override Beam.positions = #'(3.7 . 4.4) bes8 c'!8 bes8 e'8) \bar "||" |
  \stemNeutral d'1 |
  \stemUp \once \override Beam.positions = #'(5.7 . 5.9) \shape #'((-0.1 . -0.2) (0.2 . -1.5) (-2.0 . -0.8) (0.0 . -0.4)) Slur e'16^( a'16 f'16 a'16 \once \override Beam.positions = #'(5.7 . 5.8) g'16_\tweak extra-offset #'(-0 . 3.8) -1 a'16 f'16_\tweak extra-offset #'(-0.1 . 3.3) -1 a'16 \once \override Beam.positions = #'(5.9 . 5.8) e'16_\tweak extra-offset #'(0 . 2.5) \open a'16 f'16 a'16 \once \override Beam.positions = #'(5.8 . 5.9) g'16_\tweak extra-offset #'(-0 . 3.9) -1 a'16 e'16_\tweak extra-offset #'(-0.1 . 2.8) \open a'16) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.08))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.08))
%}
  \euterpes-bars "23.94 44.24 64.71 85.65 112.02" \euterpes-places "8.1 10 11.97 14.98 16.89 18.6 20.53 22.38 | 26.08 29.84 31.52 34.47 36.38 38.34 40.25 42.45 | 46.96 48.87 50.83 52.97 55.87 57.77 60.9 62.69 | 67.11 69.11 71.37 73.59 75.91 79 81.34 83.6 | 88.17 91.12 95.13 99.01 101.09 103.29 107.31 109.65"
  \shape #'((-0.9 . -0.1) (-0.1 . -0.5) (-0.8 . -1.1) (-0.7 . -0.6)) Slur d'4^( \once \override Beam.positions = #'(2.9 . 3.5) a8^\tweak extra-offset #'(-0.2 . -3.5) \open cis'8 a'4 \once \override Beam.positions = #'(4.4 . 5.3) e'8^\tweak extra-offset #'(-0.5 . -3.3) \open g'8) |
  \stemNeutral \once \override Beam.positions = #'(3.0 . 3.7) \shape #'((-0.2 . -0.1) (1.7 . -0.8) (-2.6 . -1.0) (-0.9 . -0.4)) Slur a8^( bes8 a8 cis'8 \stemUp \once \override Beam.positions = #'(3.3 . 4.1) a8 bes8 a8 d'8) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((-0.5 . -0.4) (-2.6 . -1.8) (-0.9 . 0.0) (-0.1 . 0.2)) Slur d8^( f8 a8 f8 d8 f8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis8^\tweak extra-offset #'(0.4 . -0.4) -4 f8) |
  \once \override Beam.positions = #'(1.8 . 1.9) \shape #'((-0.1 . -0.1) (-0.5 . -1.0) (-2.3 . -0.3) (-0.3 . 0.0)) Slur <a, d>8^( <d f>8 <a, d>8 <d f>8 <a, e>8 <cis g>8_\tweak extra-offset #'(-0.1 . -0.4) -4 <a, e>8 <cis g>8) \bar "||" |
  \shape #'((-0.0 . 0.0) (-3.0 . -1.2) (-1.3 . 1.2) (0.2 . 0.7)) Slur <d f>8^( \once \override Accidental.extra-offset = #'(-0.17 . -0.23) <bes, d>8 \once \override Accidental.extra-offset = #'(-0.20 . -0.12) <c! es>8 <cis e>8_\tweak extra-offset #'(-0.1 . -0.4) -3 <d f>8 <cis e>8 \once \override Accidental.extra-offset = #'(-0.26 . -0.06) <c es>8_\tweak extra-offset #'(-0 . -0.2) -3^\tweak extra-offset #'(0.3 . -1.6) -1 <bes, d>8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.24))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.55))
%}
  \euterpes-bars "27.7 52.28 75.82 94.15 111.5" \euterpes-places "7.98 11.22 14.4 16.31 18.68 20.99 23.25 25.33 | 30.71 34.01 36.38 38.46 41.7 45.28 47.54 49.91 | 55.14 58.27 60.46 62.75 65.99 69.23 71.39 73.56 | 78.85 82.27 84.38 87.39 89.44 91.55 | 96.7 99.59 101.87 104.71 106.85 109.13"
  \shape #'((-0.3 . 0.1) (-0.6 . 0.1) (0.6 . 0.4) (0.3 . 0.5)) Slur f8^( d8^\tweak extra-offset #'(0.5 . -1.6) \open bes8^\tweak extra-offset #'(0.1 . -0.2) -4 d8^\tweak extra-offset #'(0.4 . -1.8) \open f8 d8 bes8 d8) \bar "||" |
  \shape #'((-0.5 . -0.7) (-1.4 . -1.0) (-0.4 . 0.7) (0.6 . -3.1)) Slur g4^( d8^\tweak extra-offset #'(-0.2 . -4.7) \open g8 \stemUp g'8 \once \override Accidental.extra-offset = #'(-0.06 . 0.23) bes'4 g'8) |
  \stemNeutral \once \override Beam.positions = #'(3.3 . 3.4) \shape #'((-0.2 . -0.2) (-2.9 . -1.4) (-0.5 . 0.3) (0.6 . -0.2)) Slur <g bes>8^( <fis a>8 <a c'>8 <fis a>8_\tweak extra-offset #'(0 . -0.4) -3^\tweak extra-offset #'(0.5 . -1.9) \open \once \override Beam.positions = #'(-3.8 . -3.8) <bes g'>8 <a fis'>8 <c' a'>8 <a fis'>8) \bar "||" |
  \once \override Beam.positions = #'(3.5 . 2.9) \shape #'((-0.3 . -0.3) (0.8 . -0.4) (-0.6 . -0.3) (-0.1 . 0.1)) Slur <g bes>8^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <fis a>8 <g bes>4 <bes d'>8_\tweak extra-offset #'(-0.2 . -0) -4^\tweak extra-offset #'(0 . -0.2) -3 <a c'>8_\tweak extra-offset #'(0.1 . 0.7) -4 <g bes>4) |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.06) \shape #'((-0.3 . 0.2) (-0.8 . -0.4) (-1.1 . 0.9) (0.1 . -0.1)) Slur <fis a>8^( <g bes>8 \stemUp <a c'>4 \stemNeutral <g bes>8 <a c'>8 <bes d'>4^\tweak extra-offset #'(0.1 . -0.4) -3_4) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.42))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.66))
%}
  \euterpes-bars "32.1 59.28 85.05 110.94" \euterpes-places "7.51 11.65 16.02 18.55 21.01 23.76 26.22 29.69 | 36.08 39.95 43.59 45.94 48.63 51.27 53.84 57.04 | 62.75 66.06 69.47 72.16 75.25 77.77 80.18 82.7 | 87.68 91.21 94.41 97.88 100.4 104.1 106.34 108.92"
  \stemUp bes2 c'2 |
  \stemNeutral \once \override Beam.positions = #'(1.2 . 2.2) \once \override Accidental.extra-offset = #'(-0.34 . -0.11) \shape #'((0.1 . 0.4) (0.1 . 0.1) (-1.1 . 1.3) (0.1 . 0.7)) Slur es8^( \once \override Accidental.extra-offset = #'(-0.22 . 0.06) f!8 fis8^\tweak extra-offset #'(0.5 . -0.4) -3 g8^\tweak extra-offset #'(0.6 . -0.4) -3 es8 fis8^\tweak extra-offset #'(0.4 . -0.3) -2 g8 as8) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 3.0) \shape #'((-0.4 . -0.1) (1.2 . -0.6) (1.2 . -0.8) (2.7 . -1.6)) Slur g8^( es8 \once \override Accidental.extra-offset = #'(-0.22 . 0.06) as8 es8 \stemUp \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes4 c'4) |
  \once \override Beam.positions = #'(4.1 . 3.6) \shape #'((-0.3 . -0.3) (-2.7 . -1.2) (-1.5 . 1.0) (0.1 . -0.3)) Slur es'8^( bes8 c'4 \stemNeutral g4 \once \override Beam.positions = #'(1.3 . 2.3) es8 as8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.60))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.15))
%}
  \euterpes-bars "31.43 56.03 83.09 110.94" \euterpes-places "7.45 10.06 13.61 16.16 19.72 22.44 26.02 28.41 | 34.51 36.95 39.7 42.22 44.91 48.44 50.71 53.34 | 59.64 63.45 66.11 69.22 71.97 74.74 78.16 80.54 | 85.72 88.24 91.16 95.08 98.67 102.48 105.05 108.47"
  \once \override Beam.positions = #'(2.8 . 2.9) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.2 . 0.1) (-2.5 . -1.4) (-1.6 . 0.6) (-0.2 . 0.2)) Slur <c es>8^( <g, g>8 \once \override Accidental.extra-offset = #'(-0.25 . -0.08) <as, as>8 <g, g>8 \once \override Accidental.extra-offset = #'(-0.45 . 0.06) <b,! d>8 <g, g>8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) <as, fis>8 <g, g>8) |
  \once \override Accidental.extra-offset = #'(-0.31 . -0.06) \shape #'((-0.4 . -0.2) (-1.0 . -0.9) (-1.6 . 0.5) (-0.2 . 0.2)) Slur <es es'>8^( <g d'>8 <es c'>8 <g d'>8 \once \override Beam.positions = #'(1.9 . 2.1) <g, d>8 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) <b, f!>8 <c es>8 <b, g>8^\tweak extra-offset #'(0.1 . -0.2) -4_\tweak extra-offset #'(0.1 . -0.2) -3) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 3.0) \once \override Accidental.extra-offset = #'(-0.34 . -0.06) \shape #'((-0.2 . 0.0) (3.0 . 0.3) (0.2 . -1.1) (-0.1 . -0.4)) Slur <c es>8^( \once \override Accidental.extra-offset = #'(-0.31 . -0.08) <as, as>8 <c es>8 <des f>8 \once \override Beam.positions = #'(4.4 . 4.5) <c es>8 <as c'>8 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) <es es'>8 <as c'>8) |
  \stemUp \once \override Beam.positions = #'(4.0 . 4.0) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.5 . -0.4) (-0.6 . -0.8) (-0.2 . 0.4) (0.1 . 0.2)) Slur des'8^( c'8 des'8 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes8 \stemNeutral \once \override Beam.positions = #'(1.7 . 2.1) es!8 f8 es8 g8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.57))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.43))
%}
  \euterpes-bars "31.71 59.33 86.23 110.82" \euterpes-places "8.4 10.93 14.51 16.92 19.67 23.08 26.67 29.02 | 34.96 38.83 42.41 45.1 48.74 51.27 53.9 56.53 | 63.26 66.73 69.59 71.97 74.6 77.26 79.78 83.93 | 88.89 91.33 93.96 97.12 99.81 101.97 104.46 108.36"
  \once \override Accidental.extra-offset = #'(-0.28 . 0.00) as2 g2 |
  \once \override Beam.positions = #'(2.4 . 1.5) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.4 . -0.3) (1.1 . -1.2) (1.4 . -0.9) (0.1 . 0.0)) Slur as8^( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) es8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) d!8 es8 \once \override Beam.positions = #'(1.9 . 2.4) f8 d8 es8 as8) \bar "||" |
  \once \override Beam.positions = #'(1.9 . 2.0) \once \override Accidental.extra-offset = #'(-0.34 . -0.11) \shape #'((-0.3 . 0.0) (1.1 . -0.3) (2.2 . 1.2) (-0.1 . -0.1)) Slur <c es>8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) <des f>8 <c es>8 <des f>8 \once \override Beam.positions = #'(1.8 . 1.8) <c es>8 <des f>8 <c es>8 \once \override Accidental.extra-offset = #'(-0.25 . -0.08) <b,! d>8) |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.5 . -0.2) (0.8 . -0.6) (1.4 . 1.1) (-0.0 . 0.2)) Slur <c es>8_( <b, d>8 <c es>8 \once \override Accidental.extra-offset = #'(-0.22 . 0.06) <b, as>8 <c es>8 <b, d>8 <c es>8 <bes, e>8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.04))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.21))
%}
  \euterpes-bars "30.93 56.81 83.48 110.66" \euterpes-places "7.45 10.06 12.58 15.21 18.94 22.92 25.55 28.18 | 34.74 37.2 40.12 42.64 46.28 48.97 51.55 54.07 | 60.68 64.1 66.79 69.47 72.05 74.74 77.43 80.57 | 86.73 90.32 93.45 96.09 98.83 101.8 105.39 108.3"
  \once \override Beam.positions = #'(2.1 . 2.1) \once \override Accidental.extra-offset = #'(-0.34 . -0.06) \shape #'((-0.1 . -0.1) (-2.6 . -1.7) (-2.5 . -0.1) (0.3 . -0.2)) Slur <as, f>8^( <c g>8 <g, e>8^2 <as, f>8^\tweak extra-offset #'(0.2 . -0) -2 \stemUp \once \override Beam.positions = #'(3.6 . 4.4) c'8 bes8 e'8 f'8^\tweak extra-offset #'(0.5 . -0.8) -4) |
  \once \override Accidental.extra-offset = #'(-0.34 . 0.00) des'2^\tweak extra-offset #'(-0.1 . 0.2) -3 c'2 \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.39 . -0.06) \shape #'((-0.5 . 0.2) (1.5 . 0.4) (-1.9 . 0.7) (0.1 . 0.4)) Tie des'2^~ \once \override Dots.extra-offset = #'(0.47 . 0.02) des'4. \once \override Accidental.extra-offset = #'(-0.28 . -0.06) es'8 |
  c'2 \once \override Dots.extra-offset = #'(0.47 . 0.19) c'4. es'8 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.38))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "30.48 56.64 84.6 110.66" \euterpes-places "7.4 10.98 14.85 17.31 19.89 22.52 25.21 27.85 | 33.67 37.48 41.24 43.7 46.28 48.86 51.77 54.4 | 60.51 64.32 67.51 70.26 72.95 75.64 79.28 81.97 | 87.46 90.71 94.18 96.48 99.06 101.63 105.44 107.91"
  \stemNeutral \once \override Beam.positions = #'(2.7 . 2.8) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.3 . -0.1) (-1.8 . -1.0) (-1.3 . 1.1) (0.2 . 1.0)) Slur es8^( as8 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) ges8^\tweak extra-offset #'(0.2 . -0.2) -2 es8 d8 es8 ges8^\tweak extra-offset #'(0.3 . -0.2) -2 as8^\tweak extra-offset #'(0.2 . -0.9) -4) |
  c'1 \bar "||" |
  \stemUp \once \override Accidental.extra-offset = #'(-0.34 . -0.06) \shape #'((-0.8 . -0.4) (-2.0 . -1.5) (0.8 . 0.1) (2.5 . -1.3)) Slur des'4^( c'4 des'4 c'4) |
  \stemNeutral \shape #'((-0.9 . 0.4) (-0.7 . -0.2) (2.8 . 0.6) (3.1 . -0.7)) Slur f4^( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) e!4^\tweak extra-offset #'(-0.2 . -2.5) -2 f4^\tweak extra-offset #'(-0.1 . -2.3) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es4) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.23))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.43))
%}
  \euterpes-bars "33.17 61.29 85.89 110.71" \euterpes-places "7.51 10.25 13.05 16.98 20.84 24.57 27.29 30.23 | 36.19 39.22 42.86 45.61 50.45 53.17 56 58.58 | 64.6 66.9 69.36 72.72 75.53 79 81.52 84.04 | 89.25 91.44 93.96 97.38 99.95 103.54 106.12 108.53"
  \shape #'((-0.6 . 1.2) (-1.7 . 0.5) (0.1 . 0.4) (-0.1 . -0.1)) Slur f2^( \once \override Accidental.extra-offset = #'(-0.39 . -0.11) <a, f>8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <c ges>8_\tweak extra-offset #'(-0 . -0.3) -4 <a, f>8 <c ges>8) |
  \stemDown \once \override Beam.positions = #'(-4.9 . -5.0) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((0.5 . 0.8) (0.5 . 0.9) (-1.2 . 1.7) (0.1 . -0.0)) Slur <ges c'>8^( <f a>8^\tweak extra-offset #'(-0 . -2) \open <es f'>8^\tweak extra-offset #'(-0.1 . -1.1) -4 <f a>8 \stemNeutral \once \override Beam.positions = #'(-4.4 . -4.6) <bes des'>8_\tweak extra-offset #'(-0.2 . -0.2) -4^\tweak extra-offset #'(-0 . -0.4) -3 <f c'>8 <bes des'>8_\tweak extra-offset #'(-0.3 . -0.1) -4^\tweak extra-offset #'(-0.1 . -0.4) -3 <des' f'>8) \bar "||" |
  f'1 |
  f1 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.84))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.62))
%}
  \euterpes-bars "30.54 56.42 84.32 110.88" \euterpes-places "7.62 11.21 13.45 15.91 19.27 22.47 25.72 27.79 | 34.23 37.82 40.06 42.64 46 48.13 51.71 54.07 | 60.68 64.1 67.51 69.87 72.44 75.81 79.48 82.05 | 87.74 91.1 94.41 96.7 99.17 102.87 106.17 108.67"
  \shape #'((-0.6 . 0.5) (0.8 . 1.0) (0.4 . 1.0) (0.2 . 0.6)) Slur f2^( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) bes8^\tweak extra-offset #'(-0.3 . -1.9) -4 as8^\tweak extra-offset #'(0.3 . -1.2) -4 ges8 f8) |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.6 . -0.5) (0.9 . 0.4) (0.5 . 0.6) (0.4 . 0.2)) Slur ges2^( \once \override Beam.positions = #'(3.2 . 3.2) as8 ges8 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes8^\tweak extra-offset #'(0.3 . -1.6) -4 ges8^\tweak extra-offset #'(0.4 . -1) -3) \bar "||" |
  \stemUp \once \override Beam.positions = #'(6.3 . 6.4) \once \override Accidental.extra-offset = #'(-0.22 . 0.06) \shape #'((-0.6 . -0.3) (-2.1 . -0.6) (-1.5 . 1.5) (0.3 . 1.0)) Slur ges'8^( bes'8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) as'8 bes'8 \stemNeutral <bes ges'>8 <des' bes'>8 <\tweak Accidental.extra-offset #'(0.28 . -0.06) c' \tweak Accidental.extra-offset #'(-0.28 . 0.11) a'>8_\tweak extra-offset #'(-0.5 . -0.3) -3^\tweak extra-offset #'(-0.1 . -0.3) -4 <des' bes'>8_\tweak extra-offset #'(-0.4 . -0.4) -3^\tweak extra-offset #'(0 . -0.9) -4) |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-1.2 . 0.5) (-2.3 . -0.6) (-1.2 . 0.6) (0.1 . -0.5)) Slur ges4^( f4 \once \override Beam.positions = #'(3.1 . 3.5) <bes, ges>8 <ges bes>8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) <f a!>8 <ges bes>8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.75))
%}
  \euterpes-bars "35.41 61.57 86.68 111.05" \euterpes-places "8.74 13.05 16.67 19.25 23.08 26.67 30.34 32.89 | 39.33 42.75 45.16 47.79 50.59 53.28 56.92 59.39 | 65.5 68.86 71.35 74.83 77.26 79.48 81.86 84.35 | 90.09 93.65 96.73 98.81 101.61 103.68 106.2 108.78"
  \stemDown \once \override Beam.positions = #'(-4.1 . -4.2) \shape #'((-0.2 . 0.5) (0.3 . 0.7) (-1.6 . 0.7) (-0.1 . 0.4)) Slur <ges bes>8^( <as ces'>8 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) <g bes>8_\tweak extra-offset #'(-0.4 . -0.1) -4 <as ces'>8_\tweak extra-offset #'(-0.3 . -0.1) -4 \stemNeutral \once \override Accidental.extra-offset = #'(-0.22 . 0.06) <bes ges'>8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) <ces' as'>8 <bes g'>8^3 <ces' as'>8^\tweak extra-offset #'(-0.1 . -0.6) -3) |
  \stemUp \once \override Accidental.extra-offset = #'(-0.28 . 0.06) \shape #'((-0.8 . 0.6) (-1.8 . -0.7) (1.4 . 1.2) (2.9 . -0.9)) Slur ges'4^( f'4 ges'4 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) as'4) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(-2.2 . -3.2) \shape #'((-0.0 . -0.5) (-0.2 . -0.6) (-1.0 . 0.2) (-0.1 . -0.1)) Slur <es' ges'>8^( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <d' as'>8_\tweak extra-offset #'(-0.3 . -0.1) -4 <es' ges'>8_\tweak extra-offset #'(-0.3 . -0.1) -4 <bes bes'>8 \once \override Beam.positions = #'(-2.4 . -3.3) <es' ges'>8 <d' as'>8 <es' ges'>8 <bes bes'>8) |
  \shape #'((-0.3 . 0.4) (0.8 . 0.8) (0.4 . 1.5) (0.2 . 0.9)) Slur <\tweak Accidental.extra-offset #'(0.34 . -0.22) bes, es>8^( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) <es ges>8_4^\tweak extra-offset #'(0.4 . -0.2) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <ces es>8_\tweak extra-offset #'(-0.1 . -0.2) -2^\tweak extra-offset #'(0.1 . -0.3) -1 <es ges>8_\tweak extra-offset #'(-0 . -0.3) -4^\tweak extra-offset #'(0.5 . -0.1) -2 <bes, es>8_\tweak extra-offset #'(-0.1 . -0.2) -2^\tweak extra-offset #'(0 . -0.4) -1 <es ges>8_4^\tweak extra-offset #'(0.4 . -0.3) -2 <ces es>8_\tweak extra-offset #'(0 . -0.2) -2^\tweak extra-offset #'(0.3 . -0.3) -1 <es ges>8_4^\tweak extra-offset #'(0.4 . -0.9) -2) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.45))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.39))
%}
  \euterpes-bars "36.47 61.57 87.01 111.27" \euterpes-places "8.82 13.39 15.63 18.07 21.51 25.44 29.33 33.87 | 39.75 43.34 47.29 49.58 52.19 54.68 57.09 59.33 | 65.13 68.86 71.27 74.49 76.93 79.45 81.86 84.35 | 89.9 93.23 95.72 99.25 101.72 103.88 106.28 108.95"
  \shape #'((-0.2 . 0.4) (-2.2 . -0.4) (-1.5 . 1.9) (0.2 . 0.2)) Slur <b,! dis>8^\tweak extra-offset #'(-0.2 . -2.3) -1_3^( <cis e!>8_4^\tweak extra-offset #'(0.2 . -2.3) -2 <b, dis>8 <cis e>8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) <dis b!>8^\tweak extra-offset #'(-0.1 . -2) -2_1 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) <e cis'>8_1^\tweak extra-offset #'(0.3 . -1.7) -2 <\tweak Accidental.extra-offset #'(0.90 . -0.06) eis cisis'>8_\tweak extra-offset #'(-0.1 . -0.2) -2^\tweak extra-offset #'(0.4 . -1.5) -3 <fis dis'>8_\tweak extra-offset #'(-0.1 . -0.5) -2^\tweak extra-offset #'(0.3 . -0.6) -3) |
  \once \override Beam.positions = #'(-3.3 . -3.4) \shape #'((0.7 . -0.0) (0.1 . -0.5) (-2.8 . 0.9) (-0.2 . -0.2)) Slur <dis' b'>8^\tweak extra-offset #'(-0.1 . -0.3) -4^( <b fis'>8 <\tweak Accidental.extra-offset #'(-0.56 . -0.06) ais \tweak Accidental.extra-offset #'(-0.22 . 0.00) gis'>8_\tweak extra-offset #'(-0.6 . -0.3) -1^2 <b fis'>8_\tweak extra-offset #'(-0.5 . -0.2) -1 \once \override Beam.positions = #'(-3.1 . -3.3) <dis' b'>8 <b fis'>8 <ais gis'>8 <b fis'>8) \bar "||" |
  \once \override Beam.positions = #'(3.8 . 3.7) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.4 . -0.8) (2.5 . -2.8) (2.9 . 0.3) (0.1 . 0.0)) Slur <fis b>8_( <b dis'>8_\tweak extra-offset #'(-0.1 . 0.7) -4^\tweak extra-offset #'(0.5 . -0.2) -3 <fis b>8 <dis b>8_\tweak extra-offset #'(-0.1 . -0.4) -1^\tweak extra-offset #'(0.5 . -0.2) -2 <fis b>8^\tweak extra-offset #'(-0.1 . -0.7) -1_\tweak extra-offset #'(-0.1 . -0.4) -2 <b dis'>8_\tweak extra-offset #'(-0 . 0.6) -4^\tweak extra-offset #'(0.5 . -0.1) -3 <fis b>8 <dis b>8_\tweak extra-offset #'(0 . 0.2) -1^\tweak extra-offset #'(0.4 . -0.1) -2) |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((0.1 . -2.1) (1.1 . -2.0) (-1.6 . -1.0) (-1.0 . -0.8)) Slur <gis b>8^\tweak extra-offset #'(-0.3 . -0.7) -1_\tweak extra-offset #'(-0.1 . -0.3) -3_( <b dis'>8_\tweak extra-offset #'(-0 . 0.9) -4^\tweak extra-offset #'(0.4 . 0.1) -3 <gis b>8 <dis b>8_\tweak extra-offset #'(-0.1 . 1.1) -1^\tweak extra-offset #'(0.4 . 0) -2 \once \override Beam.positions = #'(3.9 . 3.9) <gis b>8^\tweak extra-offset #'(-0.1 . -1) -1_\tweak extra-offset #'(0 . -0.2) -3 <b dis'>8_\tweak extra-offset #'(-0 . 0.6) -4 <gis b>8 <dis b>8_\tweak extra-offset #'(-0.3 . 0.1) -1^\tweak extra-offset #'(0.4 . -0.2) -2) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.30))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.82))
%}
  \euterpes-bars "32.55 58.94 84.49 111.22" \euterpes-places "7.96 11.32 14.85 17.42 20.87 23.42 27.73 30.17 | 36.11 39.7 43.7 46.03 49.58 51.91 54.18 56.73 | 62.3 65.75 69.17 72.67 75.08 77.4 79.87 82.08 | 87.77 91.24 93.54 97.04 99.53 102.08 104.83 108.58"
  \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.8 . 0.2) (-1.9 . -0.6) (-1.3 . 0.3) (0.2 . -0.0)) Slur gis4^\tweak extra-offset #'(-0.2 . -1.4) -3^( ais8^\tweak extra-offset #'(-0.2 . -1.7) -4 gis8 \once \override Beam.positions = #'(3.8 . 3.7) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) <b dis'>8^\tweak extra-offset #'(-0.1 . -2.5) -3_\tweak extra-offset #'(-0.1 . 0.7) -4 <gis b>8 <fisis cis'>8_\tweak extra-offset #'(0.1 . -0.5) -3 <gis b>8_\tweak extra-offset #'(0 . -0.3) -3) |
  \shape #'((-0.3 . 0.3) (-0.4 . -0.4) (-3.3 . 1.6) (-0.6 . 1.1)) Slur <cis ais>8^( <b, gis>8 <\tweak Accidental.extra-offset #'(0.78 . -0.06) ais, \tweak Accidental.extra-offset #'(-0.22 . 0.00) fisis>8_\tweak extra-offset #'(-0.2 . -0.2) -2^\tweak extra-offset #'(0.5 . -0.3) -3 <b, gis>8_\tweak extra-offset #'(0 . -0.2) -2^\tweak extra-offset #'(0.5 . -0.1) -3 \once \override Beam.positions = #'(3.5 . 3.2) <ais cis'>8 <gis b>8 <fisis ais>8_\tweak extra-offset #'(-0 . -0.3) -3^\tweak extra-offset #'(0.5 . -1.5) -1 <gis b>8_\tweak extra-offset #'(-0.1 . -0.2) -3^\tweak extra-offset #'(0.4 . -0.8) -1) \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -4.1) \shape #'((-0.1 . -0.4) (-0.3 . -0.6) (-2.7 . 2.9) (0.3 . 0.4)) Slur <e' gis'>8^( <b fis'>8 <gis e'>8 <fis b>8 \once \override Beam.positions = #'(4.6 . 3.0) <gis e'>8 <fis b>8 <e gis>8_\tweak extra-offset #'(-0 . -0.3) -4^\tweak extra-offset #'(0.4 . -1.1) -3 <b, fis>8) |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((0.2 . 0.7) (0.3 . 0.2) (-2.7 . 1.1) (-0.1 . 0.2)) Slur <gis, e>8^\tweak extra-offset #'(-0.1 . -1.2) -2^( <b, fis>8^\tweak extra-offset #'(0.4 . -0.2) -3 <gis, e>8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <gis b>8_\tweak extra-offset #'(-0 . -0.2) -4^\tweak extra-offset #'(0.3 . -0) -2 \once \override Beam.positions = #'(3.1 . 4.1) <fis a>8_\tweak extra-offset #'(-0.1 . -0.7) -3^\tweak extra-offset #'(0.3 . -2.3) \open <gis b>8_\tweak extra-offset #'(-0 . -0.2) -3^\tweak extra-offset #'(0.3 . -0.5) -1 <fis a>8_\tweak extra-offset #'(-0 . -0.4) -2^\tweak extra-offset #'(0.5 . -1.9) \open <a dis'>8) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.23))
%}
  \euterpes-bars "39.38 76.75 112.03" \euterpes-places "6.89 8.67 11.77 13.6 16.13 18.03 19.86 21.76 24.74 26.58 28.24 30.14 31.74 33.64 35.59 37.49 | 41.5 44.43 47.47 49.2 52.35 55.11 58.21 59.93 62.05 63.6 66.3 68.25 71.04 72.93 74.57 | 79.85 81.86 84.9 86.97 89.67 91.56 93.45 95.58 97.59 99.54 101.26 103.21 104.94 106.72 108.32 110.27"
  \stemUp \shape #'((0.2 . -0.1) (-1.8 . -1.3) (4.6 . 1.6) (5.6 . -3.1)) Slur e'4^( dis'4 cis'4 b4^\tweak extra-offset #'(-0.1 . -0.4) -2) |
  \stemNeutral \shape #'((-0.2 . -0.1) (0.7 . -0.5) (-1.0 . 1.3) (0.1 . 0.1)) Slur a16^( fis16 eis16 fis16 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis16 e16 dis16_\tweak extra-offset #'(-0.2 . -0.2) -1 e16_\tweak extra-offset #'(-0.2 . -0.3) -1 fis16 dis16_\tweak extra-offset #'(-0.1 . -0.2) -1 cisis16_\tweak extra-offset #'(-0.1 . -0.6) \open dis16 \once \override Accidental.extra-offset = #'(-0.17 . -0.34) <gis, e>16_\tweak extra-offset #'(-0.2 . -0.3) -1^\tweak extra-offset #'(-0.1 . -0.4) -2 <b, fis>16^\tweak extra-offset #'(0.1 . -1.5) -3 <gis, e>8) \bar "||" |
  \stemUp \once \override Beam.positions = #'(5.6 . 5.4) \shape #'((-0.3 . -0.3) (-1.4 . 0.2) (1.2 . 0.4) (0.1 . 0.0)) Slur gis'16^( e'16^\tweak extra-offset #'(0.7 . -1.91) \open gis'16 e'16 \once \override Beam.positions = #'(5.4 . 5.4) gis'16 e'16 gis'16 e'16 \once \override Beam.positions = #'(5.3 . 5.5) gis'16 e'16 gis'16 e'16 \once \override Beam.positions = #'(5.4 . 5.4) gis'16 e'16 gis'16 e'16) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.69))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.69))
%}
  \euterpes-bars "40.13 64.58 89.44 112.2" \euterpes-places "7.06 9.07 11.83 14.01 17.05 19.17 20.9 23.02 25.09 27.21 28.93 30.94 32.61 34.56 36.28 38.46 | 43.51 47.96 51.2 53.33 55.71 57.84 60.13 62.4 | 67.28 70.29 74.22 76.49 80.22 82.17 85.3 87.46 | 92.71 95.84 97.93 100 103.53 105.68 107.89 109.87"
  \stemNeutral \shape #'((-0.6 . -0.2) (-3.9 . -1.7) (1.1 . -0.0) (0.0 . -0.1)) Slur gis16^( e16 gis16 e16 gis16 e16 gis16 e16 gis16 e16 gis16 e16 gis16 e16 gis16 e16) \bar "||" |
  \once \override Beam.positions = #'(-2.8 . -2.8) \shape #'((-0.1 . -0.2) (-1.6 . -1.2) (-1.2 . 0.7) (-0.0 . -0.5)) Slur <e' gis'>8^( <dis' fis'>8 <cis' e'>8 <dis' fis'>8 <e' gis'>8 <dis' fis'>8 <e' gis'>8 <cis' e'>8) |
  \once \override Beam.positions = #'(4.5 . 3.5) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.7 . 0.2) (-0.7 . -1.9) (0.2 . -1.4) (0.1 . -1.6)) Slur <gis e'>8_( \once \override Accidental.extra-offset = #'(-0.23 . -0.11) <e cis'>8 <dis bis>8_1^\tweak extra-offset #'(0.3 . -0.3) -2 <e cis'>8_\tweak extra-offset #'(-0.1 . -0.4) -2^\tweak extra-offset #'(0.3 . -0.2) -3 \once \override Beam.positions = #'(4.1 . 3.2) <fis dis'>8^\tweak extra-offset #'(-0.1 . -0.9) -4_\tweak extra-offset #'(-0.1 . -0.3) -3 <dis bis>8_1^\tweak extra-offset #'(0.6 . -0.3) -2 <\tweak Accidental.extra-offset #'(0.86 . -0.06) cisis aisis>8_\tweak extra-offset #'(0 . 0.7) \open^\tweak extra-offset #'(0.5 . -0.3) -2 <dis bis>8_1^\tweak extra-offset #'(0.4 . -0.2) -2) \bar "||" |
  \once \override Beam.positions = #'(4.6 . 4.5) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.2 . -1.4) (0.5 . -2.0) (1.4 . -0.7) (0.1 . -0.9)) Slur <e cis'>8^\tweak extra-offset #'(-0.3 . -1.7) -2_\tweak extra-offset #'(-0.2 . 0.2) -1_( <gis e'>8 <e cis'>8 <gis e'>8 \once \override Beam.positions = #'(4.5 . 4.5) <dis bis>8_\tweak extra-offset #'(-0.2 . 0.6) -1^\tweak extra-offset #'(-0.1 . -0.8) -2 <gis e'>8 <e cis'>8_\tweak extra-offset #'(-0.1 . 0.3) -1^\tweak extra-offset #'(0.1 . -0.3) -2 <gis e'>8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.85))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.43))
%}
  \euterpes-bars "29.1 51.38 74.63 111.97" \euterpes-places "6.99 9.01 12.19 14.35 18.99 21.3 24.39 26.58 | 32.38 34.79 38.23 40.53 42.77 44.78 47.01 49.02 | 54.13 56.31 60.16 62.11 65.56 67.85 70.21 72.16 | 77.44 79.28 82.38 84.19 86.07 89.26 92.13 93.78 95.46 98.56 100.43 103.21 104.91 106.53 108.32 110.16"
  s8 a8^\tweak extra-offset #'(-0.2 . 0.7) \open s8 a8 s8 a8^\tweak extra-offset #'(-0.3 . -0.6) \open s8 a8 \bar "||" |
  \stemUp \shape #'((-1.9 . 1.6) (-4.4 . 0.3) (-1.0 . 1.5) (0.1 . 0.7)) Slur a'8^( e'4. cis'4 \once \override Beam.positions = #'(3.2 . 3.5) bis8^\tweak extra-offset #'(-0.2 . -1.3) -2 cis'8^\tweak extra-offset #'(0.4 . -1.1) -2) |
  \once \override Accidental.extra-offset = #'(-0.29 . -0.06) \shape #'((-0.9 . 0.0) (-3.2 . -1.2) (-3.0 . 0.5) (-0.4 . -0.0)) Slur gis'8^( \once \override Dots.extra-offset = #'(0.37 . -0.09) e'4. d'4 \once \override Beam.positions = #'(3.6 . 4.1) cis'8 d'8) \bar "||" |
  \once \override Beam.positions = #'(2.85 . 2.85) \stemUp \once \override Dots.extra-offset = #'(0.68 . -0.04) a8.^\tweak extra-offset #'(-0.2 . -1.3) -4 \shape #'((-0.3 . -0.1) (-0.5 . 0.0) (0.2 . 0.5) (0.3 . 0.1)) Tie a16^\tweak extra-offset #'(0.2 . 0) \open^~ \stemNeutral a4 \once \override Beam.positions = #'(2.95 . 2.95) \stemUp a8^\tweak extra-offset #'(-0.2 . -0.9) -4[ \shape #'((0.1 . -0.2) (-0.2 . -0.1) (-0.3 . 0.0) (-0.6 . -0.2)) Tie a8^\tweak extra-offset #'(0.4 . 0.2) \open^~] \once \override Beam.positions = #'(2.8 . 2.85) \stemUp a8[ a8^\tweak extra-offset #'(0.1 . -0.2) -4] \stemUp |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.67))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.83))
%}
  \euterpes-bars "40.07 76.29 111.25" \euterpes-places "7 9.3 12 14.98 16.88 18.71 21.53 24.34 26.18 27.9 29.62 31.4 33.18 34.9 36.62 38.52 | 42.36 46.73 48.85 51.89 55.05 57.06 60.16 62.11 65.38 68.48 71.47 74.45 | 78.47 81.51 84.44 87.37 90.64 92.65 95.87 98.97 101.66 104.42 106.66 109.64"
  \stemNeutral \once \override Beam.positions = #'(3.2 . 3.9) \shape #'((-0.4 . 0.3) (-3.6 . -0.7) (-2.8 . 2.6) (0.3 . 1.3)) Slur <a, a>16^( a16^\tweak extra-offset #'(0.4 . -1.6) \open b16 cis'16 \stemUp \once \override Beam.positions = #'(4.7 . 5.8) d'16 e'16^\tweak extra-offset #'(0.4 . -1.5) \open fis'16 gis'16 \once \override Beam.positions = #'(6.1 . 5.0) a'16 gis'16 fis'16 e'16 \once \override Beam.positions = #'(4.5 . 3.5) d'16 cis'16 b16 a16^\tweak extra-offset #'(0.2 . -1) \open) \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override Beam.positions = #'(2.9 . 3.3) \shape #'((0.1 . 0.1) (-3.0 . -1.0) (-0.6 . 1.7) (0.1 . -0.0)) Slur a8^\tweak extra-offset #'(-0.2 . -1.6) \open^( ais8 b8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.3 . 4.0) bis8^\tweak extra-offset #'(0.1 . -0.6) -2 cis'8^\tweak extra-offset #'(0.3 . -0.3) -2 d'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.3 . 4.6) dis'8^\tweak extra-offset #'(-0.1 . -0.8) -3 e'8^\tweak extra-offset #'(0.4 . -2.5) \open \once \override Accidental.extra-offset = #'(-0.23 . -0.06) eis'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.3 . 5.6) fis'8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g'!8 gis'8) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(6.0 . 5.4) \shape #'((0.1 . -0.2) (-1.2 . -1.4) (0.8 . 0.1) (-0.1 . -0.1)) Slur a'8^( gis'8 \once \override Accidental.extra-offset = #'(-0.29 . 0.00) g'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.9 . 4.7) \once \override Accidental.extra-offset = #'(-0.23 . 0.06) fis'8 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f'8 e'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.1 . 3.9) dis'8^\tweak extra-offset #'(-0.2 . -0.9) -3 \once \override Accidental.extra-offset = #'(-0.34 . 0.00) d'8^\tweak extra-offset #'(0.4 . -0.3) -3 cis'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.7 . 3.3) \once \override Accidental.extra-offset = #'(-0.29 . 0.00) c'8 b8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes8) } \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.54))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "34.84 67.22 90.47 111.59" \euterpes-places "7.18 9.93 11.58 14.28 17.13 18.63 21.53 23.51 26.12 28.84 30.5 33.12 | 36.11 40.33 43.17 45.81 48.6 50.34 53.08 55.83 58.44 61.12 62.91 65.5 | 69.95 73.86 76 79.45 81.43 84.67 86.72 88.85 | 92.34 95.75 97.79 100.72 102.73 105.54 107.61 109.64"
  \stemNeutral \shape #'((0.6 . -0.0) (0.9 . 0.0) (-1.0 . -0.4) (-1.0 . 0.0)) Tie a4^\tweak extra-offset #'(-0.2 . -1.3) -4^~ \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a4 \shape #'((-1.0 . -0.3) (-0.8 . 0.1) (-0.3 . -0.1) (-0.0 . -0.2)) Tie a8^\tweak extra-offset #'(-0.3 . -0.8) \open^~ } a2 |
  a2^\tweak extra-offset #'(-0.1 . -0.8) \open \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a4 \shape #'((-0.8 . -0.1) (-0.9 . 0.2) (-0.3 . 0.2) (-0.1 . -0.0)) Tie a8^\tweak extra-offset #'(-0.3 . -1.3) -4^~ } a4 \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.7) \shape #'((0.2 . 0.2) (-0.2 . 0.5) (0.3 . 0.8) (0.1 . 0.2)) Slur <a, a>8_( \once \override Accidental.extra-offset = #'(-0.23 . -0.11) <cis gis>8 <a, a>8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <cis fis>8 \once \override Beam.positions = #'(2.9 . 2.9) <a, a>8 <cis eis>8 <a, a>8 <cis fis>8) |
  \once \override Beam.positions = #'(-3.5 . -3.5) \shape #'((0.0 . 0.1) (-0.4 . -0.6) (-0.9 . 1.0) (-0.0 . 0.9)) Slur <a a'>8^( <cis' gis'>8 <a a'>8 <cis' fis'>8 <a a'>8 <cis' eis'>8^1 <a a'>8 <cis' fis'>8^\tweak extra-offset #'(-0.2 . -1) -1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.36))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.82))
%}
  \euterpes-bars "26.12 47.42 79.79 111.65" \euterpes-places "7.2 11.37 13.32 15.61 17.85 19.92 21.99 24.11 | 28.62 32.78 35.07 37.11 39.12 41.22 43.51 45.78 | 50.75 52.53 55.68 57.46 59.18 60.85 62.63 64.35 66.02 67.74 69.46 71.24 73.13 74.91 76.58 78.24 | 82.43 85.25 86.97 88.75 90.35 92.19 93.91 95.64 97.13 99.77 101.26 102.98 104.94 106.54 108.21 110.04"
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.6 . 0.2) (1.2 . 0.5) (0.4 . 0.9) (0.0 . 0.3)) Slur <a, fis>8_( <cis gis>8 <a, a>8 <cis gis>8 \once \override Beam.positions = #'(2.9 . 2.9) <a, fis>8 <cis gis>8 <a, a>8 <cis gis>8) |
  \once \override Beam.positions = #'(-3.4 . -3.3) \shape #'((0.2 . -0.2) (-1.2 . -1.4) (-1.8 . 0.4) (0.4 . 0.0)) Slur <a fis'>8^( <cis' gis'>8 <a a'>8 <cis' gis'>8 \once \override Beam.positions = #'(-3.4 . -3.5) <a fis'>8 <cis' gis'>8 <a a'>8 <cis' fis'>8) \bar "||" |
  \stemUp \once \override Beam.positions = #'(3.4 . 4.5) \shape #'((-0.3 . -0.2) (-1.4 . -1.1) (-2.4 . 0.6) (-0.2 . -0.2)) Slur a16^( b16 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) cis'16 d'16 \once \override Beam.positions = #'(3.3 . 4.3) a16 b16 cis'16 d'16 \once \override Beam.positions = #'(3.6 . 5.0) b16 cis'16 d'16 e'16 \once \override Beam.positions = #'(3.7 . 4.6) b16 cis'16 d'16 e'16) |
  \once \override Beam.positions = #'(5.7 . 6.2) \shape #'((-0.1 . -0.1) (-1.4 . -0.2) (-0.3 . 1.9) (0.2 . -0.1)) Slur g'16^( fis'16 g'16 a'16^\tweak extra-offset #'(-0 . -1.4) -4 \once \override Beam.positions = #'(5.9 . 6.4) g'16^\tweak extra-offset #'(0.2 . -0.4) -2 fis'16 g'16 a'16^\tweak extra-offset #'(0.2 . -1.4) -4 \once \override Beam.positions = #'(5.6 . 5.0) g'16^\tweak extra-offset #'(0.3 . -0.3) -2 eis'8^\tweak extra-offset #'(0.4 . -0.4) -1 fis'16^\tweak extra-offset #'(0.4 . -0.4) -1 \once \override Beam.positions = #'(5.6 . 4.9) g'16 eis'8 fis'16) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.85))
%}
  \euterpes-bars "31.11 55.45 84.84 111.54" \euterpes-places "7.23 9.76 13.2 15.79 19.69 22.33 25.77 28.42 | 33.95 36.45 39.12 41.76 45.32 47.7 50.32 52.87 | 58.59 63.4 66.98 69.59 73.77 76.26 79.87 82.19 | 87.94 91.33 94.83 97.42 100.92 103.33 107.12 109.41"
  \stemNeutral \shape #'((-0.6 . 1.5) (0.0 . 0.9) (-1.1 . -0.1) (-0.3 . -0.2)) Slur fis4^( g8^\tweak extra-offset #'(-0.3 . -1.5) -2 a8^\tweak extra-offset #'(0.3 . -0.1) -4 \stemUp fis'4 \once \override Beam.positions = #'(5.1 . 5.9) g'8^\tweak extra-offset #'(-0.1 . -2.2) -1 a'8^\tweak extra-offset #'(0.4 . -0.4) -3) |
  \stemNeutral \once \override Beam.positions = #'(-3.4 . -3.4) \shape #'((0.1 . -0.0) (-0.2 . -0.6) (0.1 . -0.4) (-0.1 . -0.0)) Slur <d' fis'>8^1^( <a g'>8 <d' fis'>8 <a e'>8 \once \override Beam.positions = #'(2.0 . 2.1) <d fis>8 <a, g>8 <d fis>8 <a, e>8) \bar "||" |
  \shape #'((0.3 . 2.4) (-1.7 . 1.0) (-1.3 . 3.0) (0.0 . 0.9)) Slur d2^\tweak extra-offset #'(-0 . -1) \open^( fis8^\tweak extra-offset #'(-0.1 . -2.4) -2 g8^\tweak extra-offset #'(0.5 . -1.5) -3 gis8^\tweak extra-offset #'(0.3 . -1.2) -3 a8) |
  \stemUp \once \override Accidental.extra-offset = #'(-0.29 . -0.06) \shape #'((0.3 . -0.3) (0.4 . -0.9) (-1.0 . 0.6) (0.1 . 1.0)) Slur fis'2^( \once \override Beam.positions = #'(5.0 . 5.8) fis'8^\tweak extra-offset #'(-0.2 . -0.8) -2 g'8^\tweak extra-offset #'(0.6 . -0.2) -2 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis'8^\tweak extra-offset #'(0.3 . -1.6) -3 a'8^\tweak extra-offset #'(0.4 . -0.9) -3) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.98))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.44))
%}
  \euterpes-bars "29.39 63.78 88.46 111.59" \euterpes-places "7.29 9.74 12.96 15.61 17.85 21.38 24.8 27.21 | 31.97 33.78 35.41 36.91 39.67 41.45 43.3 44.99 47.84 49.66 52.35 54.01 55.91 57.55 60.37 62.09 | 66.43 69.84 73.36 75.76 78.1 80.65 84.1 86.47 | 90.56 92.9 96.19 98.59 101.03 103.47 106.66 109.07"
  \once \override Beam.positions = #'(3.9 . 3.2) \shape #'((-0.3 . -0.1) (-1.8 . -0.2) (1.0 . 0.5) (-0.3 . 1.6)) Slur d'8^( a8^\tweak extra-offset #'(0.5 . -1.7) \open bes!8^\tweak extra-offset #'(0.4 . -0.2) -1 a8^\tweak extra-offset #'(0.4 . -2.5) \open \once \override Beam.positions = #'(3.8 . 3.0) d'8 b!8^\tweak extra-offset #'(0.4 . -0.2) -1 \once \override Accidental.extra-offset = #'(-0.29 . -0.11) ais!8^\tweak extra-offset #'(0.4 . -1.6) -1 b8^\tweak extra-offset #'(0.5 . -0.9) -1) |
  fis'2^\tweak extra-offset #'(-0.4 . 0.7) -1 b2^\tweak extra-offset #'(-0.1 . -0.4) -1 \bar "||" |
  \stemNeutral \shape #'((0.2 . 0.0) (-1.3 . 0.2) (0.2 . -0.1) (0.0 . 0.3)) Slur <d b>8_( <fis d'>8 <d ais>8^1 <fis d'>8 <d b>8^\tweak extra-offset #'(-0.1 . -1) -1 <fis d'>8 <d cis'>8^\tweak extra-offset #'(0.5 . -0.2) -3 <fis d'>8^\tweak extra-offset #'(0.6 . -0.2) -3) |
  \shape #'((-0.1 . -0.0) (0.8 . -0.4) (1.3 . 0.9) (-0.0 . 0.1)) Slur <d b>8_( <g d'>8 \once \override Accidental.extra-offset = #'(-0.29 . -0.11) <d ais>8^\tweak extra-offset #'(0.3 . -0.1) -1 <g d'>8 \once \override Beam.positions = #'(4.4 . 4.5) <d b>8^\tweak extra-offset #'(-0.2 . -1) -1 <g e'>8 <d cis'>8 <g d'>8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.79))
%}
  \euterpes-bars "30.54 56.89 84.61 111.77" \euterpes-places "7.41 11.08 14.12 16.65 19.52 22.16 25.03 27.67 | 33.47 37.37 40.13 42.88 45.87 48.56 51.32 54.08 | 60.1 62.94 66.79 69.72 73.1 76.55 79.22 81.95 | 86.71 89.24 92.85 95.44 98.25 102.41 104.85 109.07"
  \stemUp b2 c'2 |
  e'4 d'4 b2 \bar "||" |
  \stemNeutral \shape #'((0.1 . -0.1) (1.7 . -0.4) (0.2 . 1.3) (-0.0 . 0.2)) Slur <g b>8_( <a c'>8 \once \override Accidental.extra-offset = #'(-0.34 . -0.11) <gis b>8 <a c'>8 \once \override Beam.positions = #'(3.5 . 3.6) <g b>8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <gis b>8 <a c'>8 <d a>8) |
  \shape #'((-0.2 . -0.4) (-2.4 . -1.2) (0.3 . 0.8) (0.4 . 0.1)) Slur <b g'>8^( <d' b'>8 <b gis'>8 <d' b'>8 \once \override Beam.positions = #'(-2.9 . -2.9) <c' a'>8 <cis' ais'>8_\tweak extra-offset #'(-0.6 . -0.2) -2^\tweak extra-offset #'(0 . -0.3) -3 <d' b'>8 <\tweak Accidental.extra-offset #'(0.34 . -0.11) c' \tweak Accidental.extra-offset #'(-0.23 . 0.06) a'>8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.82))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.28))
%}
  \euterpes-bars "27.96 52.64 79.33 103.5 111.19" \euterpes-places "7.23 9.53 13.32 15.61 18.08 20.61 23.19 25.66 | 31 33.35 36.97 39.67 42.31 44.66 47.99 50.23 | 55.74 58.44 62.17 65.5 68.48 70.78 74.63 76.81 | 82.03 84.61 88.35 90.47 92.94 96.44 98.85 101.32 | 107.4"
  \stemUp \shape #'((-0.4 . -0.3) (-0.2 . -0.4) (2.0 . 0.2) (3.4 . -1.6)) Slur g'4^( b'4 g'4 b'4) |
  \shape #'((-0.7 . 0.6) (-1.0 . 0.1) (-1.6 . 0.1) (-0.4 . -0.2)) Slur g'4^( a'4 \once \override Beam.positions = #'(4.4 . 3.9) e'8 b8 dis'8 b8) \bar "||" |
  \shape #'((-0.3 . -0.2) (0.0 . 0.5) (-0.9 . -0.1) (0.1 . -0.1)) Slur b4^( \stemNeutral ais8^\tweak extra-offset #'(0.1 . -1.1) -1 b8^\tweak extra-offset #'(0.1 . -0.2) -1 \stemUp \once \override Beam.positions = #'(6.3 . 6.6) e'8 b'8 \once \override Accidental.extra-offset = #'(-0.23 . -0.12) ais'8 b'8) |
  \stemNeutral \shape #'((-0.3 . 0.2) (1.2 . -0.1) (-4.1 . 0.4) (-0.9 . 0.5)) Tie e2^~ e8 \stemUp \once \override Dots.extra-offset = #'(0.56 . -0.03) b4.^\tweak extra-offset #'(-0.3 . -0.2) -4 \bar "||" |
  \stemNeutral <g, e b e'>1 \bar "|." |
  } \new Voice \fixed c' {
  \time 4/4 \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-7.0 . -6.7) \once \override NoteColumn.force-hshift = #0.15 g,8 c8 b,8 \once \override NoteColumn.force-hshift = #0.14 g,8 \once \override Beam.positions = #'(-4.8 . -4.1) e8 g8 f4 |
  s2 \stemNeutral \once \override Dots.extra-offset = #'(0.54 . -0.93) b4.^\tweak extra-offset #'(-0.2 . 2.2) -1 \once \override NoteColumn.force-hshift = #-0.1 c'8^\tweak extra-offset #'(0.5 . 3.2) \open |
  }
  \stemDown \once \override NoteColumn.force-hshift = #0.09 e4 \once \override Beam.positions = #'(-4.2 . -4.7) \once \override NoteColumn.force-hshift = #0.09 g8 e8 \stemNeutral \once \override Beam.positions = #'(-2.4 . -1.9) c'8 \shape #'((-0.0 . -0.1) (0.1 . -0.1) (0.5 . -0.2) (0.3 . 0.1)) Tie e'8_\tweak extra-offset #'(-0.5 . -0.1) -4_~ e'4 |
  \stemDown \once \override Beam.positions = #'(-5.1 . -4.9) e8 a8 e8 gis8_\tweak extra-offset #'(-0.6 . 0) -4 \once \override Beam.positions = #'(-5.1 . -4.8) e8 gis8_\tweak extra-offset #'(-0.5 . 0) -4 e8 a8_\tweak extra-offset #'(-0.4 . -0) -4 \bar "||" |
  \stemNeutral c'4 \once \override NoteColumn.force-hshift = #-0.1 d'4 c'4 b4 |
  \once \override Beam.positions = #'(-3.6 . -2.9) a8 c'8 b4 b8 d'8 c'4 \bar "||" |
  \once \override Beam.positions = #'(-3.6 . -2.7) \shape #'((-0.2 . -0.2) (-0.0 . -0.4) (0.0 . 0.5) (0.4 . 0.4)) Slur a8_\tweak extra-offset #'(-0.2 . -0) \open_( e'8_\tweak extra-offset #'(-0.2 . 1.2) -4 c'8 e'8 b8 e'8 \once \override NoteColumn.force-hshift = #0.94 d'8 e'8) |
  \once \override NoteColumn.force-hshift = #-0.3 \shape #'((0.2 . -0.2) (1.1 . -0.7) (1.8 . 0.1) (0.3 . 0.6)) Slur c'16_( e'16 c'16 dis'16_\tweak extra-offset #'(-0.4 . 0.3) -4 c'16 e'16_\tweak extra-offset #'(-0.4 . 0) -4 c'16 f'16_\tweak extra-offset #'(-0.4 . 0.1) -4 a16 b16 c'16 b16 a16 b16 c'16 f'16_\tweak extra-offset #'(0.1 . 1.1) -4) \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -2.7) \shape #'((0.3 . -0.4) (1.4 . -0.7) (-0.8 . -0.5) (0.4 . 0.2)) Slur a8_( bes8 c'8 f'8_\tweak extra-offset #'(-0 . 0.4) -4 \once \override Beam.positions = #'(-3.4 . -2.8) a8_\tweak extra-offset #'(-0.3 . 1.2) \open b8_\tweak extra-offset #'(-0.4 . 1) -2 c'8_\tweak extra-offset #'(-0.4 . 1) -2 f'8_\tweak extra-offset #'(0.1 . 0.3) -4) |
  \once \override Beam.positions = #'(-3.4 . -3.1) a8_\open c'8 bes8 c'8 \stemDown a8 \stemNeutral \once \override Dots.extra-offset = #'(0.44 . -0.05) c'4. \bar "||" |
  \stemDown \shape #'((-0.2 . 1.0) (1.9 . 0.5) (-0.5 . 0.3) (0.2 . 0.1)) Slur f8_( \once \override Dots.extra-offset = #'(0.64 . 0.04) a4._\tweak extra-offset #'(0.3 . -0.3) -4 \once \override Beam.positions = #'(-4.8 . -4.8) \once \override NoteColumn.force-hshift = #-0.1 g8 f8 e8_\tweak extra-offset #'(0.1 . 3.5) -2 g8_\tweak extra-offset #'(0.1 . 2.5) -3) |
  s1 \bar "||" |
  s1 |
  \once \override NoteColumn.force-hshift = #0.15 \once \override Accidental.extra-offset = #'(-0.35 . -0.17) bes,2 \once \override Dots.extra-offset = #'(0.42 . -0.84) a,4. d8 \bar "||" |
  \once \override Dots.extra-offset = #'(0.72 . -0.06) d4. f8 \once \override NoteColumn.force-hshift = #-0.1 \once \override Dots.extra-offset = #'(0.78 . -0.21) d4. g8 |
  f4. d8 \once \override Dots.extra-offset = #'(0.42 . -1.06) g4. d8 \bar "||" |
  \once \override Beam.positions = #'(-5.3 . -4.8) \shape #'((0.0 . -0.5) (1.2 . 0.8) (-0.3 . -0.5) (-0.8 . -0.2)) Slur d16^( a16 e16 a16 \once \override Beam.positions = #'(-4.9 . -4.9) f16 a16 e16 a16 \once \override Beam.positions = #'(-5.6 . -4.9) d16 a16 e16 a16 \once \override Beam.positions = #'(-5.2 . -5.2) f16 a16 d16 a16) |
  \stemNeutral \once \override NoteColumn.force-hshift = #0.14 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) cis'1 \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.3 . -4.5) \once \override NoteColumn.force-hshift = #-0.08 d8 f8 \once \override NoteColumn.force-hshift = #0 a4_\tweak extra-offset #'(0.2 . -1.1) -4 \stemNeutral \once \override Beam.positions = #'(-3.5 . -3.0) a8_\open cis'8 \once \override NoteColumn.force-hshift = #-0.11 e'4_\tweak extra-offset #'(0.3 . 0.5) -4 |
  \stemDown \once \override NoteColumn.force-hshift = #1.13 g2 f2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.14 a,2 \once \override NoteColumn.force-hshift = #0.29 gis,2 |
  s1 \bar "||" |
  s1 |
  d8 \once \override Dots.extra-offset = #'(0.49 . -0.09) bes,4. d8 \once \override Dots.extra-offset = #'(0.55 . -0.24) bes,4. \bar "||" |
  \once \override Beam.positions = #'(-7.0 . -6.3) g,8 bes,8 \once \override NoteColumn.force-hshift = #0 d4_\tweak extra-offset #'(0.2 . -0.6) -4 \stemNeutral \once \override Accidental.extra-offset = #'(-0.29 . -0.06) bes4 d'4 |
  s1 \bar "||" |
  s1 |
  s1 \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.3 . -4.5) \once \override Accidental.extra-offset = #'(0.62 . -0.17) es8 f!8 fis8 g8 \once \override Beam.positions = #'(-4.8 . -4.0) es8 fis8_\tweak extra-offset #'(-0.4 . -0.1) -3 g8_\tweak extra-offset #'(-0.4 . -0.3) -3 as8 |
  \once \override NoteColumn.force-hshift = #0.09 \once \override Accidental.extra-offset = #'(0.28 . -0.28) bes,2 \once \override NoteColumn.force-hshift = #0.14 c2 \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) bes,4 \once \override NoteColumn.force-hshift = #-0.09 c4 \once \override Beam.positions = #'(-4.7 . -4.8) g8 es8 as8 es8 |
  g4 \once \override Beam.positions = #'(-4.6 . -3.9) \once \override Accidental.extra-offset = #'(-0.22 . -0.17) es8 as8 \once \override Beam.positions = #'(-5.1 . -6.1) es8_\tweak extra-offset #'(-0.4 . -0.2) -4 \once \override Accidental.extra-offset = #'(-0.39 . -0.23) bes,8_\tweak extra-offset #'(-0.7 . 0) -2 c4 \bar "||" |
  s1 |
  s1 \bar "||" |
  s1 |
  \once \override Dots.extra-offset = #'(0.58 . -0.96) g4._\tweak extra-offset #'(0.1 . -0.4) -4 \once \override Accidental.extra-offset = #'(0.28 . -0.11) es8 \once \override NoteColumn.force-hshift = #1.08 \once \override Accidental.extra-offset = #'(0.95 . -0.11) \once \override Dots.extra-offset = #'(0.32 . -0.33) des4. \once \override NoteColumn.force-hshift = #0.14 bes,8 \bar "||" |
  \once \override Beam.positions = #'(-7.1 . -7.1) \once \override NoteColumn.force-hshift = #-0.09 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((0.8 . 0.3) (1.0 . 0.6) (7.7 . 0.3) (12.0 . 0.6)) Slur as,8_( g,8 bes,8 as,8) \once \override Beam.positions = #'(-6.7 . -6.6) bes,8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) des8 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a,8 bes,8 |
  \once \override NoteColumn.force-hshift = #0.09 c2 \once \override Accidental.extra-offset = #'(-0.34 . -0.11) b,!4_\tweak extra-offset #'(0.2 . -0.8) -3 \once \override NoteColumn.force-hshift = #0.09 c4_\tweak extra-offset #'(0.2 . -1) -3 \bar "||" |
  s1 |
  s1 \bar "||" |
  s2 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) as8 g4 f8_\tweak extra-offset #'(-0.4 . -0.4) -2 |
  \once \override Beam.positions = #'(-4.7 . -4.8) \once \override NoteColumn.force-hshift = #-0.09 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((0.2 . 0.1) (2.1 . -1.6) (-0.1 . 0.1) (0.5 . 0.4)) Slur bes8_\tweak extra-offset #'(0.1 . 3.6) -4_( e8 f8 bes8 \once \override Beam.positions = #'(-4.7 . -4.8) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) as8_\tweak extra-offset #'(-0.3 . -0.1) -4 e8 f8 as8) \bar "||" |
  \once \override Beam.positions = #'(-4.8 . -4.8) \once \override NoteColumn.force-hshift = #-0.09 \shape #'((0.0 . 0.2) (1.5 . -0.9) (1.4 . -0.1) (0.8 . -0.0)) Slur f8_( as8 e8 as8 \once \override Beam.positions = #'(-4.4 . -3.9) f8 as8 f4) |
  \once \override Beam.positions = #'(-5.5 . -5.5) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.2 . 0.3) (3.3 . -1.0) (2.0 . 2.0) (0.6 . 1.4)) Slur ges8_( as8 d!8 as8 \once \override Beam.positions = #'(-4.0 . -3.7) ges8 as8 \once \override Accidental.extra-offset = #'(-0.22 . -0.17) es4^\tweak extra-offset #'(1.1 . -0.3) -1) \bar "||" |
  \stemNeutral c1 |
  \stemDown \once \override Beam.positions = #'(-5.0 . -5.0) \once \override NoteColumn.force-hshift = #-0.09 \shape #'((-0.0 . 0.2) (2.1 . -1.4) (-0.2 . -0.4) (0.5 . 0.2)) Slur es8_( as8 ges8_\tweak extra-offset #'(-0.4 . 1) -3 es8 \once \override Beam.positions = #'(-5.5 . -4.0) d8 es8 ges8 as8) \bar "||" |
  \once \override Beam.positions = #'(-4.7 . -4.8) \once \override NoteColumn.force-hshift = #-0.09 f8 as8 \once \override NoteColumn.force-hshift = #0.1 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e!8 as8 \once \override Beam.positions = #'(-4.9 . -4.9) f8 as8 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es8 as8 |
  \once \override Beam.positions = #'(-6.9 . -6.9) \once \override Accidental.extra-offset = #'(-0.34 . 0.00) des8 \once \override Accidental.extra-offset = #'(-0.22 . -0.17) as,8 c8_\tweak extra-offset #'(-0.3 . -0.2) -4 as,8 \once \override Beam.positions = #'(-6.8 . -6.8) des8_\tweak extra-offset #'(-0.4 . -0.2) -4 as,8 c8 as,8 \bar "||" |
  \once \override Beam.positions = #'(-5.9 . -6.8) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) des8 c8 des8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as,8 s2 |
  s1 \bar "||" |
  \stemNeutral \shape #'((0.3 . 0.1) (0.8 . -0.4) (1.0 . 0.5) (0.2 . 0.1)) Slur des'8_( c'8 des'8 bes8 \once \override Beam.positions = #'(-3.1 . -3.5) c'8 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) b8^\tweak extra-offset #'(0.1 . -1) -2 c'8^\tweak extra-offset #'(-0 . -0.4) -2 a8^\tweak extra-offset #'(-0.1 . -0.9) \open) |
  \stemDown \once \override Beam.positions = #'(-5.6 . -6.3) \shape #'((-0.1 . -0.1) (0.5 . -0.5) (0.6 . 0.3) (-0.2 . 0.1)) Slur des8_( c8 des8 bes,8 \once \override Beam.positions = #'(-6.1 . -6.8) c8 \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b,8^\tweak extra-offset #'(-0.1 . -4.6) -3 c8^\tweak extra-offset #'(0 . -4.4) -3 a,8) \bar "||" |
  \once \override Beam.positions = #'(-6.3 . -6.3) bes,8 des8 c8 bes,8 \once \override NoteColumn.force-hshift = #0.1 bes,2 |
  \once \override Beam.positions = #'(-6.4 . -6.3) \once \override NoteColumn.force-hshift = #-0.14 \once \override Accidental.extra-offset = #'(0.62 . -0.28) bes,8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) des8 c8^\tweak extra-offset #'(-0 . -4.3) -4 bes,8 \once \override NoteColumn.force-hshift = #0.14 bes,2 \bar "||" |
  \stemNeutral \once \override Accidental.extra-offset = #'(0.56 . -0.11) bes4 \once \override Accidental.extra-offset = #'(0.78 . -0.17) ces'4 s2 |
  \stemDown \once \override Beam.positions = #'(-6.6 . -6.1) \once \override Accidental.extra-offset = #'(0.45 . -0.34) bes,8 des8 \once \override Accidental.extra-offset = #'(-0.11 . -0.22) ces8 des8 s2 \bar "||" |
  s1 |
  \stemNeutral \once \override Accidental.extra-offset = #'(0.50 . -0.11) bes8 es'8 bes8 d'8 es'8 bes8 \once \override NoteColumn.force-hshift = #-0.09 d'8_\tweak extra-offset #'(-0.4 . -0.2) -4 bes8 \bar "||" |
  s1 |
  s1 \bar "||" |
  s1 |
  s1 \bar "||" |
  s1 |
  s1 \bar "||" |
  \stemDown \once \override Beam.positions = #'(-7.2 . -7.6) b,8_\tweak extra-offset #'(-0.5 . -0.2) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis,8 \once \override NoteColumn.force-hshift = #-0.09 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) fisis,8_\tweak extra-offset #'(-0.2 . -0.2) \open gis,8 s2 |
  s1 \bar "||" |
  s1 |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-5.8 . -5.7) gis16 e16 dis16_\tweak extra-offset #'(-0.8 . -0.3) -1 e16_\tweak extra-offset #'(-0.5 . -0.2) -1 \once \override Beam.positions = #'(-5.8 . -5.8) gis16 e16 dis16_\tweak extra-offset #'(-0.5 . 0) -1 e16_\tweak extra-offset #'(-0.5 . -0) -1 \once \override Beam.positions = #'(-5.9 . -5.8) a16 e16 dis16 e16 \once \override Beam.positions = #'(-5.7 . -5.8) gis16_\tweak extra-offset #'(-0.3 . -0.2) -4 e16 dis16_\tweak extra-offset #'(-0.5 . -0.2) -1 e16_\tweak extra-offset #'(-0.4 . -0.1) -2 |
  \once \override NoteColumn.force-hshift = #0.15 \once \override Dots.extra-offset = #'(0.21 . -0.35) b,2. s4 \bar "||" |
  \stemNeutral e'8_\tweak extra-offset #'(-0.4 . -0.1) -4[ \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis'8] cis'8[ dis'8] \once \override NoteColumn.force-hshift = #-0.14 \once \override Beam.positions = #'(-1.65 . -1.95) \stemDown e'8[ \once \override NoteColumn.force-hshift = #-0.09 dis'8] \once \override Beam.positions = #'(-2.15 . -1.9) \stemDown cis'8[ dis'8] \stemNeutral |
  \once \override Beam.positions = #'(-4.7 . -5.2) \stemDown e8_\tweak extra-offset #'(-0.4 . -0.1) -4[ dis8_\tweak extra-offset #'(-0.5 . -0.4) -4] \once \override Beam.positions = #'(-5.9 . -5.4) \stemDown \once \override Accidental.extra-offset = #'(-0.29 . -0.23) cis8[ dis8] \once \override Beam.positions = #'(-4.8 . -5.3) \stemDown e8_\tweak extra-offset #'(-0.4 . -0.1) -4[ dis8_\tweak extra-offset #'(-0.4 . -0.3) -4] \once \override Beam.positions = #'(-5.85 . -5.2) \stemDown cis8[ dis8] \stemDown \bar "||" |
  s1 |
  s1 \bar "||" |
  s1 |
  \once \override Beam.positions = #'(-4.9 . -4.9) \shape #'((-0.4 . 0.5) (0.2 . 1.8) (-3.2 . 3.7) (0.6 . 2.6)) Slur <e cis'>8^( \once \override NoteColumn.force-hshift = #0 a8_\tweak extra-offset #'(-0.4 . -0.1) -4 <e cis'>8 \once \override NoteColumn.force-hshift = #0 a8 \once \override Beam.positions = #'(-5.4 . -5.2) <dis bis>8_\tweak extra-offset #'(-0.6 . -0.1) -1^\tweak extra-offset #'(0.1 . -1.2) -2 \once \override NoteColumn.force-hshift = #0 a8_\tweak extra-offset #'(-0.3 . -0) -4 <e cis'>8_\tweak extra-offset #'(-0.7 . -0.2) -1^\tweak extra-offset #'(-0.2 . -0.4) -2 \once \override NoteColumn.force-hshift = #0 a8) \bar "||" |
  \stemNeutral cis'4 \once \override Accidental.extra-offset = #'(-0.23 . -0.12) bis8 cis'8 \stemDown a8 \once \override Dots.extra-offset = #'(0.28 . -1.06) e4. |
  \stemNeutral d'4 cis'8 d'8 \stemDown gis8_\tweak extra-offset #'(-0.4 . -0.2) -4 \once \override Dots.extra-offset = #'(0.43 . -1.07) e4. \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 \once \override Beam.positions = #'(-7.2 . -6.0) \stemDown \shape #'((0.2 . 0.1) (2.2 . -0.6) (2.4 . 0.6) (0.2 . 0.2)) Slur a,16_( b,16 \once \override Accidental.extra-offset = #'(-0.23 . -0.23) cis16 d16_\tweak extra-offset #'(0.1 . 2.7) \open \once \override Beam.positions = #'(-5.35 . -4.3) \stemDown e16 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) fis16 gis16 a16_\tweak extra-offset #'(-0.5 . -0) -4 \once \override NoteColumn.force-hshift = #1.27 \once \override Beam.positions = #'(-3.9 . -4.8) \stemDown b16 a16_\tweak extra-offset #'(-0.4 . 4) \open \once \override NoteColumn.force-hshift = #1.04 gis16 fis16 \once \override Beam.positions = #'(-5.5 . -6.55) \stemDown e16 d16 cis16 b,16) \stemDown |
  s16 \once \override NoteColumn.force-hshift = #0 \shape #'((-0.0 . -0.1) (0.7 . 0.3) (-0.9 . 0.5) (-0.2 . -0.1)) Tie a8._\tweak extra-offset #'(0.3 . 0.1) -4_~ \once \override Beam.positions = #'(-3.7 . -3.6) \once \override NoteColumn.force-hshift = #0.09 a16 \once \override Dots.extra-offset = #'(0.53 . -0.04) \shape #'((-0.8 . -0.2) (0.4 . -0.9) (-0.9 . -1.3) (0.4 . -0.2)) Tie a8._\tweak extra-offset #'(0.2 . 0.3) \open_~ a4 a4_\tweak extra-offset #'(-0 . -0.3) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.36 a2_\tweak extra-offset #'(-0 . -0.7) -4 \once \override NoteColumn.force-hshift = #0.14 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  \shape #'((-0.7 . -3.8) (-0.5 . -4.1) (-0.5 . -4.1) (-0.1 . -3.8)) LaissezVibrerTie a2_\tweak extra-offset #'(-0.1 . 2.2) -4_\tweak extra-offset #'(2 . 0.7) \open_\laissezVibrer |
  \once \override NoteColumn.force-hshift = #0.1 a2_\tweak extra-offset #'(0.2 . 0.6) \open a2_\tweak extra-offset #'(-0 . -0.5) -4 \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-7.0 . -6.5) \shape #'((-0.2 . 0.0) (2.7 . -1.4) (2.2 . -0.2) (0.2 . -0.1)) Slur a,8_( ais,8_\tweak extra-offset #'(-0.7 . 1) -2 b,8_\tweak extra-offset #'(-0.2 . 1.3) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-6.2 . -5.6) \once \override Accidental.extra-offset = #'(0.00 . -0.23) bis,8_\tweak extra-offset #'(-0.4 . 1.2) -3 \once \override Accidental.extra-offset = #'(-0.23 . -0.23) cis8_\tweak extra-offset #'(-0.6 . -0.2) -3 d8_\tweak extra-offset #'(-0.3 . 1.8) \open } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-5.5 . -4.8) dis8 e8 eis8_\tweak extra-offset #'(-0.7 . -0.3) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.8 . -4.1) fis8_\tweak extra-offset #'(-0.5 . 0.8) -2 g8 gis8) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.9 . -4.2) \once \override NoteColumn.force-hshift = #1.31 \shape #'((0.5 . -0.1) (4.0 . -2.5) (-1.1 . 0.3) (0.1 . 0.0)) Slur a8_\tweak extra-offset #'(-0.6 . 0.3) -4_( gis8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.5 . -5.2) fis8 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f8 e8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-5.6 . -6.2) dis8 d8_\tweak extra-offset #'(-0.4 . 1.5) \open cis8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-6.1 . -6.7) \once \override Accidental.extra-offset = #'(-0.23 . -0.17) c8 b,8 \once \override Accidental.extra-offset = #'(-0.06 . -0.34) bes,8) } \bar "||" |
  s1 |
  s1 \bar "||" |
  s1 |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-4.3 . -5.3) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis8[ \once \override NoteColumn.force-hshift = #-0.14 d8] \once \override Beam.positions = #'(-4.5 . -5.6) fis8[ d8] \once \override Beam.positions = #'(-4.5 . -5.5) g8[ \once \override NoteColumn.force-hshift = #-0.1 d8] \once \override Beam.positions = #'(-4.4 . -5.6) g8[ d8] |
  \once \override Beam.positions = #'(-2.9 . -3.4) cis'8_\tweak extra-offset #'(-0.2 . 0) -3[ \once \override NoteColumn.force-hshift = #0.09 a8_\tweak extra-offset #'(-0.3 . 0) \open] \once \override Beam.positions = #'(-2.9 . -3.5) cis'8_\tweak extra-offset #'(-0.4 . -0.1) -3[ a8] \once \override Beam.positions = #'(-2.6 . -3.5) d'8_\tweak extra-offset #'(-0.2 . -0.4) -3[ a8] \once \override Beam.positions = #'(-2.8 . -3.5) \once \override NoteColumn.force-hshift = #-0.1 d'8[ a8] \bar "||" |
  \once \override Beam.positions = #'(-5.8 . -6.8) d8 a,8 \once \override NoteColumn.force-hshift = #-0.09 \once \override Accidental.extra-offset = #'(-0.23 . -0.17) cis4_\tweak extra-offset #'(0.2 . -1.1) -3 \stemNeutral \once \override Beam.positions = #'(-2.8 . -3.3) d'8 a8 \once \override NoteColumn.force-hshift = #0.1 cis'4_\tweak extra-offset #'(-0.1 . -0.3) -2 |
  s1 \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.6 . -6.7) \once \override NoteColumn.force-hshift = #1.28 d8_\tweak extra-offset #'(-0.4 . -0.1) -4 cis8 \once \override Accidental.extra-offset = #'(-0.34 . -0.12) c8 b,8 \once \override Accidental.extra-offset = #'(0.40 . -0.23) bes,4_\tweak extra-offset #'(0 . -1.3) -1 a,4_\tweak extra-offset #'(-0.1 . -0.9) -1 |
  \stemNeutral \once \override Beam.positions = #'(-3.0 . -3.2) \once \override NoteColumn.force-hshift = #-0.14 d'8 cis'8 c'8 b8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes4_\tweak extra-offset #'(-0.1 . -0.3) -1 \stemDown \once \override NoteColumn.force-hshift = #-0.1 a4_\tweak extra-offset #'(0.2 . 0.8) \open \bar "||" |
  \once \override Beam.positions = #'(-4.4 . -3.8) fis8 \once \override NoteColumn.force-hshift = #0 a8_\tweak extra-offset #'(-0.5 . -0.3) -4 \once \override NoteColumn.force-hshift = #0 \once \override Accidental.extra-offset = #'(0.98 . -0.06) bes!8_\tweak extra-offset #'(-0.5 . -0.1) -4 \once \override NoteColumn.force-hshift = #0 a8_\tweak extra-offset #'(-0.7 . -0.1) -4 \once \override Beam.positions = #'(-4.2 . -3.5) fis8 \once \override NoteColumn.force-hshift = #0 \once \override Accidental.extra-offset = #'(0.98 . 0.00) b!8_\tweak extra-offset #'(-0.8 . -0.3) -4 \once \override NoteColumn.force-hshift = #0 \once \override Accidental.extra-offset = #'(0.86 . -0.11) ais!8_\tweak extra-offset #'(-0.9 . -0.4) -4 \once \override NoteColumn.force-hshift = #0 b8_\tweak extra-offset #'(-0.5 . -0.3) -4 |
  \stemNeutral \once \override Beam.positions = #'(-3.1 . -2.1) \shape #'((0.6 . -1.0) (4.4 . -4.5) (2.2 . -0.4) (-0.2 . -0.4)) Slur b16_\tweak extra-offset #'(-0.6 . 0.3) -1_( fis'16_\tweak extra-offset #'(-0.8 . -0.4) -4 e'16_\tweak extra-offset #'(-0.6 . -0.2) -4 d'16 \once \override Beam.positions = #'(-3.2 . -3.2) cis'16 b16 cis'16 d'16 \stemDown \once \override Beam.positions = #'(-4.9 . -4.3) fis16 b16_\tweak extra-offset #'(-0.1 . 1.4) -4 a!16_\tweak extra-offset #'(-0.3 . -0.1) -4 g16 \once \override Beam.positions = #'(-5.5 . -5.5) fis16 d16 eis16_\tweak extra-offset #'(-0.8 . 0.5) -2 fis16_2) \bar "||" |
  s1 |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-4.2 . -5.3) \shape #'((0.3 . 0.3) (2.3 . -1.2) (-0.4 . 0.2) (0.0 . 0.0)) Slur g8_( fis8 g8 d8 \once \override Beam.positions = #'(-4.4 . -5.1) fis8_\tweak extra-offset #'(-0.4 . -0.1) -3 e8_\tweak extra-offset #'(-0.4 . 0.1) -1 fis8 d8) |
  \once \override Beam.positions = #'(-4.4 . -5.2) \shape #'((0.4 . -0.0) (1.0 . -0.5) (-2.0 . -0.6) (-0.1 . -0.1)) Slur fis8_\tweak extra-offset #'(-0.3 . 0) -2_( eis8 fis8 d8 \once \override Beam.positions = #'(-4.0 . -5.0) \once \override NoteColumn.force-hshift = #-0.1 g8 fis8 g8 d8) \bar "||" |
  s1 |
  s1 \bar "||" |
  \stemNeutral b8 d'8 \once \override NoteColumn.force-hshift = #0.14 dis'8 b8 \once \override NoteColumn.force-hshift = #0.1 b8 e'8 dis'8 b8 |
  e'8 b8 \once \override NoteColumn.force-hshift = #0.09 dis'8_\tweak extra-offset #'(-0.8 . -0.3) -4 b8 \stemDown g4 fis4 \bar "||" |
  \once \override Beam.positions = #'(-4.9 . -4.1) e8 \shape #'((-0.2 . -0.7) (-0.5 . -0.3) (-0.3 . -0.6) (0.0 . -0.7)) Tie g8_~ \once \override NoteColumn.force-hshift = #1.02 g4 \stemNeutral \once \override NoteColumn.force-hshift = #0.1 b2 |
  \stemDown \once \override Beam.positions = #'(-7.5 . -6.9) \once \override NoteColumn.force-hshift = #0.14 \shape #'((0.0 . -0.0) (0.4 . -1.2) (-0.6 . -1.0) (-0.1 . -0.1)) Slur g,8_( b,8 \once \override Accidental.extra-offset = #'(-0.34 . -0.23) ais,8_\tweak extra-offset #'(-0.6 . -0.2) -2 b,8_\tweak extra-offset #'(-0.5 . -0.1) -2 \once \override Beam.positions = #'(-7.6 . -6.7) g,8 b,8 ais,8_\tweak extra-offset #'(-0.7 . 0.8) -1 b,8_\tweak extra-offset #'(-0.3 . -0.6) -2) \bar "||" |
  s1 \bar "|." |
  } >>
  }
  \layout { \context { \Score \omit BarNumber } }
}
