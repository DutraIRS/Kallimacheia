\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 23 (G. Schirmer, 1905), page 30 of the scan.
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
  left-margin = 15.58\mm
  right-margin = 11.37\mm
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
  \translate #'(54.49 . -63.96) \fontsize #3.74 "23."
% facsimile only: end
%{ optimized only:
  \translate #'(54.49 . -10.16) \fontsize #3.74 "23."
%}
% facsimile only: begin
  \translate #'(12.56 . -68.45) \fontsize #1.34 \override #'(line-width . 30.63) \justify-line { "Übungen" "in" "Doppelgriffen." }
% facsimile only: end
%{ optimized only:
  \translate #'(12.56 . -14.65) \fontsize #1.34 \override #'(line-width . 30.63) \justify-line { "Übungen" "in" "Doppelgriffen." }
%}
% facsimile only: begin
  \translate #'(71.01 . -68.50) \fontsize #1.37 \override #'(line-width . 30.29) \justify-line { "Exercises" "in" "Double-stops." }
% facsimile only: end
%{ optimized only:
  \translate #'(71.01 . -14.70) \fontsize #1.37 \override #'(line-width . 30.29) \justify-line { "Exercises" "in" "Double-stops." }
%}
% facsimile only: begin
  \translate #'(56.71 . -66.65) \override #'(thickness . 0.9) \draw-line #'(0 . -1.79)
% facsimile only: end
%{ optimized only:
  \translate #'(56.71 . -12.85) \override #'(thickness . 0.9) \draw-line #'(0 . -1.79)
%}
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
<< {
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.52))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.72))
%}
  \euterpes-bars "36.45 77.09" \euterpes-places "9.88 13.29 17.62 20.39 23.52 26.72 29.84 33.18 | 39.5 41.92 45.33 47.68 49.81 52.08 54.5 56.7 58.83 61.03 63.24 65.37 67.85 69.99 72.26 74.75"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \stemDown \once \override Beam.positions = #'(-5.1 . -4.5) \shape #'((0.1 . 0.3) (0.1 . 0.5) (0.1 . 0.8) (0.2 . 0.5)) Slur d8_( e \once \override Accidental.extra-offset = #'(-0.21 . -0.14) fis e \once \override Beam.positions = #'(-5.1 . -4.7) d e fis e) \bar "||" |
  \once \override Beam.positions = #'(-5.4 . -5.0) \shape #'((0.5 . 0.3) (1.6 . -0.8) (2.3 . 1.4) (-0.1 . -0.1)) Slur d16^\tweak extra-offset #'(-0.1 . -2.2) -4_( e fis e \once \override Beam.positions = #'(-5.6 . -5.0) d e fis e \once \override Beam.positions = #'(-5.6 . -5.2) d e fis e \once \override Beam.positions = #'(-5.9 . -5.1) d e fis e) \bar "||" |
  } \new Voice \fixed c' {
  \time 4/4 \once \override NoteColumn.force-hshift = #0.29 \shape #'((-0.7 . -5.5) (1.5 . -6.1) (-6.6 . -4.7) (-7.4 . -4.9)) Slur d'1_( \bar "||" |
  \once \override NoteColumn.force-hshift = #0.34 d'1) \bar "||" |
  } >>
  }
  \layout { indent = 44.50\mm short-indent = 44.50\mm line-width = 186.56\mm \context { \Score \omit BarNumber } }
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
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.68))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.88))
%}
  \euterpes-bars "17.95 30.46 41.85 53.85 66.02 77.86 90.03 101.64 111.91" \euterpes-places "8.97 11.22 14.19 16.21 | 20.64 23.28 26.36 28.61 | 32.81 35.17 37.53 39.83 | 44.48 48.24 50.2 52.22 | 56.15 59.29 61.48 64.51 | 68.99 71.07 73.15 76.17 | 81 84.03 86.1 88.07 | 92.44 94.46 97.32 99.62 | 104.11 106.18 108.04 110.17"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \repeat volta 2 { \stemDown \shape #'((-0.2 . -0.4) (0.3 . -0.2) (-0.2 . -0.6) (0.4 . -0.6)) Slur d4^\tweak extra-offset #'(-0.6 . -2.2) -4_( e fis e) |
  }
  \shape #'((-0.1 . -0.5) (0.2 . -0.3) (-0.8 . -0.5) (-0.3 . -0.7)) Slur d4^\tweak extra-offset #'(-0.4 . -2.2) -4_( e \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f! e) \bar "||" |
  \shape #'((0.4 . -0.5) (0.7 . -0.0) (-0.1 . 0.1) (0.1 . 0.1)) Slur d4_( f e f) \bar "||" |
  \shape #'((-0.0 . -0.1) (0.4 . 0.2) (-0.4 . 0.1) (0.2 . 0.2)) Slur d4_( fis e fis) \bar "||" |
  \shape #'((0.2 . -0.0) (0.6 . -0.1) (0.2 . -0.3) (0.3 . -0.3)) Slur d4_( dis_\tweak extra-offset #'(-0.1 . -0.7) -1 e_\tweak extra-offset #'(-0.1 . -0.7) -1 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) f!) \bar "||" |
  \shape #'((-0.3 . -1.3) (0.8 . -0.8) (-0.3 . -0.5) (0.3 . -0.3)) Slur d!4_( e f fis_\tweak extra-offset #'(0.1 . -1) -2) \bar "||" |
  \shape #'((-0.3 . -0.7) (0.5 . -0.6) (0.1 . -0.4) (0.5 . -0.5)) Slur fis4_( f_\tweak extra-offset #'(0.1 . -0.9) -2 e d) \bar "||" |
  \shape #'((0.1 . -0.0) (0.4 . -0.3) (0.1 . -0.1) (-0.0 . -0.6)) Slur f4_( e es_\tweak extra-offset #'(-0.1 . -1) -1 d) \bar "||" |
  \stemNeutral \shape #'((0.2 . 0.4) (0.6 . 0.3) (0.1 . 0.0) (0.2 . 0.4)) Slur a4^\tweak extra-offset #'(-0.1 . -1.3) \open^( \stemUp d' \stemNeutral a^\tweak extra-offset #'(0 . -2.4) \open \stemUp d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.10))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.30))
%}
  \euterpes-bars "17.05 27.88 40.78 52.95 65.4 76.23 88.35 100.35 111.63" \euterpes-places "6.45 10.32 13.24 15.26 | 19.52 21.88 23.9 26.03 | 29.84 33.71 36.85 39.1 | 43.86 46.05 49.03 51.21 | 54.8 58.79 61.59 63.72 | 68.6 70.68 72.7 74.66 | 78.25 82.63 84.7 86.61 | 91.26 94.35 96.42 98.78 | 103.04 105.79 107.7 109.83"
  \stemNeutral \shape #'((0.4 . -0.1) (0.9 . -0.2) (-0.5 . -0.2) (-0.0 . 0.3)) Slur a4^\tweak extra-offset #'(-0.2 . -1.6) \open^( \stemUp d' bes d') \bar "||" |
  \stemNeutral \shape #'((-0.1 . 0.6) (0.5 . 0.3) (0.0 . -0.1) (0.1 . -0.1)) Slur a4^\tweak extra-offset #'(-0.3 . -0.9) \open^( \stemUp d' e' d') \bar "||" |
  \stemNeutral \shape #'((0.9 . -0.3) (1.3 . -0.4) (-0.4 . -0.4) (-0.0 . 0.1)) Slur a4^\tweak extra-offset #'(-0.1 . -1.3) \open^( \stemUp d' cis' d') \bar "||" |
  \stemNeutral \shape #'((-1.0 . -0.9) (-0.7 . -1.6) (-1.8 . 0.1) (0.5 . -0.7)) Slur a4^\tweak extra-offset #'(-0.3 . -1.3) \open^( \stemUp d' bes d') \bar "||" |
  \stemNeutral \shape #'((0.6 . -0.9) (1.1 . -1.0) (-0.4 . -1.0) (-0.0 . -0.4)) Slur a4^\tweak extra-offset #'(-0.2 . -1.3) \open^( \stemUp d' b! d') \bar "||" |
  \stemNeutral \shape #'((0.1 . -0.3) (1.1 . -0.1) (0.2 . -0.9) (0.4 . -0.5)) Slur a4^\tweak extra-offset #'(-0.3 . -1.6) \open^( \stemUp d' b d') \bar "||" |
  \stemNeutral \shape #'((-0.1 . -0.3) (0.6 . -0.2) (-0.3 . -0.4) (0.2 . 0.0)) Slur a4^\tweak extra-offset #'(-0.3 . -0.9) \open^( \stemUp cis' b d') \bar "||" |
  \shape #'((-0.3 . -0.2) (0.3 . -0.1) (0.1 . -0.5) (-0.1 . 0.1)) Slur d'4^( cis' d' e') \bar "||" |
  \shape #'((-0.4 . 0.7) (0.9 . 1.0) (0.1 . 0.3) (0.7 . 0.8)) Slur d'4^\tweak extra-offset #'(0 . 0.4) -3^( \once \override Accidental.extra-offset = #'(-0.28 . 0.17) c'!^\tweak extra-offset #'(-0.2 . 0.5) -1 d'^\tweak extra-offset #'(0.1 . 0.7) -3 e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.58))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.78))
%}
  \euterpes-bars "16.44 28.38 40.56 52.39 64.39 76.17 88.18 100.13 111.74" \euterpes-places "6.79 9.37 11.67 14.08 | 19.69 21.99 24.34 26.48 | 31.02 33.54 35.84 38.37 | 43.08 45.66 47.9 50.32 | 54.92 57.66 60.19 62.71 | 66.98 69.56 72.02 74.32 | 78.98 81.62 83.75 86.16 | 90.65 93.28 95.41 97.94 | 102.59 105.23 107.53 109.66"
  \shape #'((-0.1 . 0.8) (0.3 . 0.6) (-0.8 . 1.1) (0.5 . 1.3)) Slur d'4^\tweak extra-offset #'(-0.1 . 0.6) -3^( c'^1 \stemNeutral a^\tweak extra-offset #'(0.1 . -1.8) \open \stemUp c') \bar "||" |
  \shape #'((-1.4 . 0.1) (-0.8 . 1.0) (-0.8 . 1.5) (0.3 . 1.9)) Slur d'4^\tweak extra-offset #'(-0.1 . 0.4) -3^( c'^1 b^\tweak extra-offset #'(-0.1 . -0.2) -1 \stemNeutral a^\tweak extra-offset #'(0.2 . -0.6) \open) \bar "||" |
  \stemUp \shape #'((-0.1 . -0.3) (0.4 . -0.4) (-0.7 . -0.5) (-0.3 . -0.1)) Slur b4^( c' b c') \bar "||" |
  \shape #'((-0.4 . 0.5) (0.1 . 0.4) (-0.4 . 0.5) (0.2 . 0.8)) Slur b4^( \stemNeutral a^\tweak extra-offset #'(-0 . -1.6) \open \stemUp b \stemNeutral a) \bar "||" |
  \stemUp \shape #'((0.1 . 0.4) (0.6 . 0.3) (-0.3 . 0.2) (0.1 . 0.5)) Slur b4^( \stemNeutral a^\tweak extra-offset #'(0.1 . -1.8) \open \stemUp b c') \bar "||" |
  \shape #'((0.1 . 0.2) (0.4 . 0.3) (-0.4 . 0.7) (0.3 . 1.2)) Slur b4^( c' b \stemNeutral a^\tweak extra-offset #'(0.1 . -1.3) \open) \bar "||" |
  \stemUp \shape #'((-0.4 . -0.2) (0.0 . -0.1) (-0.9 . -0.0) (-0.5 . 0.4)) Slur b4^( \stemNeutral a^\tweak extra-offset #'(-0.1 . -2.2) \open \stemUp c' \stemNeutral a) \bar "||" |
  \stemUp \shape #'((-0.3 . 0.6) (0.3 . 0.6) (-0.2 . 0.5) (0.2 . 0.7)) Slur b4^( c' \stemNeutral a^\tweak extra-offset #'(-0.1 . -1.9) \open \stemUp c') \bar "||" |
  \shape #'((0.0 . 0.2) (0.7 . 0.3) (-0.0 . -0.2) (0.3 . 0.3)) Slur b4^( e'^\tweak extra-offset #'(-0.2 . 0.5) -4 b e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.31))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.51))
%}
  \euterpes-bars "16.21 28.66 41.45 53.68 65.63 78.47 89.64 100.97 112.02" \euterpes-places "6.73 9.42 11.78 14.08 | 18.62 21.93 24.23 26.48 | 31.02 33.6 36.74 39.71 | 43.86 46.22 48.58 51.49 | 56.21 58.79 61.93 64 | 69.89 72.53 74.66 76.68 | 81.34 83.47 85.71 87.79 | 92.05 94.24 97.27 99.34 | 103.44 105.51 108.32 110.28"
  \shape #'((-0.4 . 0.4) (0.4 . 0.3) (-0.2 . -0.0) (0.3 . 0.3)) Slur b4^( e' c' e') \bar "||" |
  \shape #'((0.0 . 0.3) (0.7 . 0.5) (-0.2 . 0.3) (0.4 . 1.0)) Slur b4^( dis'^\tweak extra-offset #'(-0.2 . 0.3) -4 b e'^\tweak extra-offset #'(-0.1 . 1.1) -4) \bar "||" |
  \shape #'((0.4 . -0.3) (0.9 . -0.6) (-0.7 . -0.7) (-0.3 . -0.3)) Slur b4^( e' cis'^2 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) c'^\tweak extra-offset #'(-0.2 . -0.1) -2) \bar "||" |
  \shape #'((0.2 . -0.2) (0.6 . -0.3) (-0.7 . -0.2) (-0.3 . 0.2)) Slur b4^( e' c' \stemNeutral ais^1) \bar "||" |
  \stemUp \shape #'((0.4 . -0.3) (0.8 . -0.5) (-0.5 . -0.7) (-0.3 . -0.2)) Slur b4^( e' \stemNeutral ais^1 \stemUp c') \bar "||" |
  \stemNeutral \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.9 . 0.7) (-0.3 . 1.0) (-0.5 . 1.0) (0.1 . 1.3)) Slur a!4^\tweak extra-offset #'(-0.2 . -0.9) \open^( \stemUp b \stemNeutral a \stemUp c'^\tweak extra-offset #'(-0.1 . -1.1) -2) \bar "||" |
  \stemNeutral \shape #'((-0.8 . 0.4) (-0.1 . 0.2) (-0.4 . -0.1) (0.1 . 0.1)) Slur a4^( \stemUp b^2 c'^\tweak extra-offset #'(-0.1 . 0.2) -3 b) \bar "||" |
  \shape #'((-0.0 . -0.1) (0.5 . -0.2) (-0.3 . -0.2) (0.1 . 0.1)) Slur b4^( e'^\tweak extra-offset #'(-0.1 . 0.7) -4 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) dis' e') \bar "||" |
  \shape #'((-0.2 . 0.3) (1.1 . 0.4) (0.0 . -0.3) (0.4 . 0.1)) Slur b4^( e' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) d'! e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.71))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.91))
%}
  \euterpes-bars "17.61 30.35 42.41 56.15 70.45 83.41 97.49 112.13" \euterpes-places "6.96 9.48 12.73 15.2 | 20.03 22.55 26.08 28.16 | 32.59 35.11 37.92 40.44 | 45.38 48.91 52.28 54.52 | 58.62 62.43 65.91 68.43 | 72.87 75.56 79.09 81.5 | 86.05 89.52 92.83 95.3 | 100.13 103.32 106.52 109.61"
  \shape #'((0.1 . 0.0) (0.8 . 0.1) (-0.2 . -0.1) (0.3 . 0.2)) Slur b4^( e' cis' e') \bar "||" |
  \shape #'((-0.1 . 0.5) (0.7 . 0.3) (-0.3 . -0.1) (0.2 . 0.1)) Slur b4^( e' \once \override Accidental.extra-offset = #'(-0.22 . -0.11) c'! e') \bar "||" |
  \shape #'((-0.3 . -0.5) (0.4 . -0.5) (-0.6 . -0.8) (0.0 . -0.5)) Slur b4^( e' d' c') \bar "||" |
  \stemDown \shape #'((0.3 . 0.2) (0.7 . 0.5) (-0.7 . 0.4) (-0.2 . 0.1)) Slur e4_( fis \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gis fis) \bar "||" |
  \shape #'((-0.5 . -0.0) (-0.3 . -0.3) (1.4 . 0.6) (0.3 . -0.2)) Slur e4_( fis g! fis) \bar "||" |
  \shape #'((-0.5 . 0.2) (0.3 . -0.1) (0.2 . 0.1) (0.3 . 0.1)) Slur e4_( g fis g) \bar "||" |
  \shape #'((0.7 . 0.1) (1.1 . 0.5) (-0.5 . 0.3) (0.1 . 0.1)) Slur e4_( gis fis gis) \bar "||" |
  \shape #'((-0.5 . -0.2) (0.5 . -0.5) (0.4 . 0.4) (0.7 . -0.0)) Slur e4_( f! fis_\tweak extra-offset #'(0.1 . -0.9) -2 g!) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.61))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.81))
%}
  \euterpes-bars "18.4 32.93 46.56 60.13 74.6 87.39 100.43 112.35" \euterpes-places "6.9 10.43 12.56 15.93 | 21.2 24.51 27.49 30.85 | 35.39 38.82 41 44.43 | 49.53 52.95 55.14 58.22 | 63.33 66.81 69.22 72.47 | 76.85 80.94 83.02 85.54 | 90.7 93.28 95.58 97.94 | 102.93 105.46 107.59 109.94"
  \shape #'((0.2 . 0.3) (0.6 . 0.6) (-0.8 . 0.2) (-0.1 . -0.2)) Slur e4_( fis g gis) \bar "||" |
  \shape #'((-0.5 . 0.3) (0.2 . 0.4) (-1.2 . 0.6) (-0.3 . -0.3)) Slur e4_( gis fis f_\tweak extra-offset #'(0.1 . -0.6) -2) \bar "||" |
  \stemUp \shape #'((0.3 . -0.6) (-0.4 . -0.8) (-0.2 . -0.2) (0.5 . -0.4)) Slur e'4^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) dis' e' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) d') \bar "||" |
  \shape #'((-0.3 . -0.7) (-1.0 . -0.7) (-0.5 . 0.3) (0.5 . 0.0)) Slur d'4_\tweak extra-offset #'(-0.5 . 0.9) -4^( cis' d' \once \override Accidental.extra-offset = #'(-0.22 . -0.11) c') \bar "||" |
  \shape #'((0.3 . -0.1) (0.6 . -0.1) (-0.7 . -0.3) (-0.9 . 0.5)) Slur cis'4^3^( bis^2 cis'^3 b^\tweak extra-offset #'(-0.1 . 0.2) -1) \bar "||" |
  \stemNeutral \shape #'((-1.2 . -0.5) (-0.1 . -0.7) (-1.3 . 0.4) (0.5 . -0.2)) Slur a4^\tweak extra-offset #'(-0.2 . -0.7) \open^( \stemUp b \stemNeutral a \stemUp b) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.34 . -0.11) \shape #'((0.3 . -0.2) (0.5 . -0.5) (-0.6 . -0.5) (-0.2 . -0.0)) Slur cis'4^( b cis' b) \bar "||" |
  \shape #'((-0.6 . 0.3) (0.2 . 0.2) (-0.2 . -0.2) (0.3 . -0.1)) Slur cis'4^( d' cis' d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.23))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.43))
%}
  \euterpes-bars "17.22 29.9 42.57 55.36 70.06 84.36 97.66 111.91" \euterpes-places "6.96 9.76 12.23 14.81 | 20.42 23.11 25.41 27.82 | 33.21 36.12 38.54 40.67 | 45.77 48.63 51.1 53.51 | 57.55 62.88 65.18 68.21 | 72.42 76.68 80.04 82.18 | 87.51 90.09 92.61 95.75 | 100.74 104.05 107.19 109.55"
  \shape #'((-0.9 . 0.3) (0.5 . 0.8) (0.8 . 0.1) (0.5 . 0.4)) Slur cis'4^( b \stemNeutral a^\tweak extra-offset #'(-0.2 . -2) \open \stemUp b) \bar "||" |
  \shape #'((-1.0 . 0.2) (-0.3 . 0.1) (-0.8 . 0.0) (-0.1 . 0.2)) Slur cis'4^( b cis' \stemNeutral a^\tweak extra-offset #'(-0 . -2.2) \open) \bar "||" |
  \stemUp \shape #'((-0.8 . 0.0) (-0.1 . -0.2) (-0.9 . -0.3) (-0.2 . -0.2)) Slur cis'4^( \stemNeutral a^\tweak extra-offset #'(-0.2 . -3.1) \open \stemUp d' \stemNeutral a) \bar "||" |
  \stemUp \shape #'((-0.4 . 0.4) (0.3 . 0.2) (-0.2 . 0.3) (0.6 . 0.3)) Slur cis'4^( \stemNeutral a^\tweak extra-offset #'(-0.1 . -2.3) \open \stemUp b \stemNeutral a) \bar "||" |
  \shape #'((-0.2 . 1.0) (1.0 . 0.2) (-0.4 . 0.1) (0.5 . -0.1)) Slur a4^\tweak extra-offset #'(-0 . -1) \open^( ais^\tweak extra-offset #'(-0.1 . -1.2) -1 \stemUp b^\tweak extra-offset #'(-0 . -0.4) -1 cis') \bar "||" |
  \shape #'((-0.4 . 0.7) (-0.1 . 0.4) (1.2 . 0.3) (0.5 . 0.2)) Slur b4^( c'! cis' d') \bar "||" |
  \shape #'((-0.4 . 0.4) (0.2 . 0.2) (-0.6 . 0.3) (0.1 . 0.4)) Slur cis'4^( \stemNeutral a^\tweak extra-offset #'(-0.2 . -2.2) \open \stemUp b bes) \bar "||" |
  \shape #'((0.3 . 0.9) (0.7 . 0.6) (-0.6 . 0.7) (0.0 . 0.9)) Slur cis'4^( c' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b! \stemNeutral a^\tweak extra-offset #'(-0.1 . -1.4) \open) \bar "|." |
  } \new Voice \fixed c' {
  \time 4/4 \repeat volta 2 { d'1_\tweak extra-offset #'(-1.6 . 0.2) \open^\tweak extra-offset #'(-0.2 . -0.4) -3 |
  }
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 d'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 f1 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.03 a1_\tweak extra-offset #'(0.1 . 0.2) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 f1 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.07 a1_4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.14 fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.03 a1_4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.03 a1_\tweak extra-offset #'(-0.2 . 0) -4 \bar "||" |
  fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.24 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 g1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 fis1_\tweak extra-offset #'(-0.2 . -0.3) -3 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 dis1_\tweak extra-offset #'(-0.1 . -0.3) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 e1_1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 e'1^\tweak extra-offset #'(-0.3 . -0.3) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 e'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 e1_\tweak extra-offset #'(0.2 . -4.4) \open \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 e1_\tweak extra-offset #'(-1.2 . -4.3) \open \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.06 a1_4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 a1_\tweak extra-offset #'(-0.2 . 0.2) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.17 a1_\tweak extra-offset #'(-0.2 . 0.1) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 a1_\tweak extra-offset #'(-0.3 . 0.2) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.2 a1_4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 a1_\tweak extra-offset #'(-0.3 . 0) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 a1_\tweak extra-offset #'(-0.3 . 0.2) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #1.07 a1_\tweak extra-offset #'(0 . 0.2) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.93 a1_\tweak extra-offset #'(0.2 . 0) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.13 a1_4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 a1_\tweak extra-offset #'(-0 . 0.2) -4 \bar "|." |
  } >>
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 201.65\mm \context { \Score \omit BarNumber } }
}
