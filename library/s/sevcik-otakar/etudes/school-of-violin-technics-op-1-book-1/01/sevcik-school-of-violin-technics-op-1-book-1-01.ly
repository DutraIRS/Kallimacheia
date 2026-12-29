\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 1 (G. Schirmer, 1905), pages 1 to 2 of the scan.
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
  left-margin = 15.87\mm
  right-margin = 5.25\mm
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
  \translate #'(33.23 . -11.12) \override #'(line-width . 46.49) \justify-line { \concat { \fontsize #4.83 "S" \fontsize #2.90 "CHOOL" } \concat { \fontsize #4.83 "" \fontsize #2.90 "OF" } \concat { \fontsize #4.83 "V" \fontsize #2.90 "IOLIN" } \concat { \fontsize #4.83 "T" \fontsize #2.90 "ECHNICS" } }
% facsimile only: end
% facsimile only: begin
  \translate #'(47.07 . -14.42) \override #'(line-width . 18.59) \justify-line { \concat { \fontsize #3.54 "O" \fontsize #1.61 "P." } \fontsize #3.54 "1," \concat { \fontsize #3.54 "B" \fontsize #1.61 "OOK" } \fontsize #3.54 "1" }
% facsimile only: end
% facsimile only: begin
  \translate #'(18.64 . -21.02) \fontsize #2.65 \override #'(line-width . 15.17) \justify-line { "Erste" "Lage." }
% facsimile only: end
%{ optimized only:
  \translate #'(18.64 . -12.94) \fontsize #2.65 \override #'(line-width . 15.17) \justify-line { "Erste" "Lage." }
%}
% facsimile only: begin
  \translate #'(75.79 . -20.68) \fontsize #2.55 \override #'(line-width . 18.53) \justify-line { "First" "Position." }
% facsimile only: end
%{ optimized only:
  \translate #'(75.79 . -12.59) \fontsize #2.55 \override #'(line-width . 18.53) \justify-line { "First" "Position." }
%}
% facsimile only: begin
  \translate #'(55.55 . -18.24) \override #'(thickness . 1.9) \draw-line #'(0 . -18.18)
% facsimile only: end
%{ optimized only:
  \translate #'(55.55 . -10.16) \override #'(thickness . 1.9) \draw-line #'(0 . -18.18)
%}
% facsimile only: begin
  \translate #'(7.99 . -25.54) \fontsize #1.51 \override #'(line-width . 35.90) \justify-line { "Fingerübungen" "auf" "einer" "Saite." }
% facsimile only: end
%{ optimized only:
  \translate #'(7.99 . -17.46) \fontsize #1.51 \override #'(line-width . 35.90) \justify-line { "Fingerübungen" "auf" "einer" "Saite." }
%}
% facsimile only: begin
  \translate #'(67.16 . -25.13) \fontsize #1.21 \override #'(line-width . 35.38) \justify-line { "Finger-exercises" "on" "One" "String." }
% facsimile only: end
%{ optimized only:
  \translate #'(67.16 . -17.05) \fontsize #1.21 \override #'(line-width . 35.38) \justify-line { "Finger-exercises" "on" "One" "String." }
%}
% facsimile only: begin
  \translate #'(2.03 . -28.84) \fontsize #-0.59 \override #'(line-width . 51.01) \justify-line { "Man" "wiederhole" "jeden" "Takt" "mehrere" "Male," "langsam" "und" }
% facsimile only: end
%{ optimized only:
  \translate #'(2.03 . -20.76) \fontsize #-0.59 \override #'(line-width . 51.01) \justify-line { "Man" "wiederhole" "jeden" "Takt" "mehrere" "Male," "langsam" "und" }
%}
% facsimile only: begin
  \translate #'(0.00 . -31.68) \fontsize #0.09 \override #'(line-width . 53.09) \justify-line { "schnell," "gestossen" "und" "gebunden," "und" "achte," "dass" "die" }
% facsimile only: end
%{ optimized only:
  \translate #'(0.00 . -23.59) \fontsize #0.09 \override #'(line-width . 53.09) \justify-line { "schnell," "gestossen" "und" "gebunden," "und" "achte," "dass" "die" }
%}
% facsimile only: begin
  \translate #'(-0.12 . -34.28) \fontsize #0.09 \override #'(line-width . 53.32) \justify-line { "Finger" "gleichmässig" "und" "fest" "aufschlagen." "Siehe" "An-" }
% facsimile only: end
%{ optimized only:
  \translate #'(-0.12 . -26.20) \fontsize #0.09 \override #'(line-width . 53.32) \justify-line { "Finger" "gleichmässig" "und" "fest" "aufschlagen." "Siehe" "An-" }
%}
% facsimile only: begin
  \translate #'(0.00 . -37.12) \fontsize #0.09 \override #'(line-width . 18.87) \justify-line { "merkung" "zu" "Op." "8." }
% facsimile only: end
%{ optimized only:
  \translate #'(0.00 . -29.03) \fontsize #0.09 \override #'(line-width . 18.87) \justify-line { "merkung" "zu" "Op." "8." }
%}
% facsimile only: begin
  \translate #'(60.50 . -28.61) \fontsize #0.07 \override #'(line-width . 51.01) \justify-line { "Repeat" "each" "measure" "several" "times," "both" "slowly" "and" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.50 . -20.52) \fontsize #0.07 \override #'(line-width . 51.01) \justify-line { "Repeat" "each" "measure" "several" "times," "both" "slowly" "and" }
%}
% facsimile only: begin
  \translate #'(58.30 . -34.05) \fontsize #0.09 \override #'(line-width . 53.27) \justify-line { "fingers" "make" "the" "stops" "evenly" "and" "firmly." "Read" "the" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.30 . -25.97) \fontsize #0.09 \override #'(line-width . 53.27) \justify-line { "fingers" "make" "the" "stops" "evenly" "and" "firmly." "Read" "the" }
%}
% facsimile only: begin
  \translate #'(58.30 . -36.89) \fontsize #0.09 \override #'(line-width . 31.79) \justify-line { "Remarks" "at" "the" "head" "of" "Opus" "8." }
% facsimile only: end
%{ optimized only:
  \translate #'(58.30 . -28.80) \fontsize #0.09 \override #'(line-width . 31.79) \justify-line { "Remarks" "at" "the" "head" "of" "Opus" "8." }
%}
% facsimile only: begin
  \translate #'(58.30 . -31.33) \fontsize #0.09 \override #'(line-width . 53.32) \justify-line { "quickly," \italic "détaché" "and" "legato;" "and" "be" "careful" "that" "the" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.30 . -23.24) \fontsize #0.09 \override #'(line-width . 53.32) \justify-line { "quickly," \italic "détaché" "and" "legato;" "and" "be" "careful" "that" "the" }
%}
% facsimile only: begin
  \translate #'(54.89 . -44.82) \fontsize #1.88 "1."
% facsimile only: end
%{ optimized only:
  \translate #'(54.89 . -36.73) \fontsize #1.88 "1."
%}
% facsimile only: begin
  \translate #'(23.51 . -52.81) \fontsize #-0.05 "Ausführung:"
% facsimile only: end
%{ optimized only:
  \translate #'(23.51 . -44.72) \fontsize #-0.05 "Ausführung:"
%}
% facsimile only: begin
  \translate #'(23.51 . -54.72) \fontsize #-0.52 "Execution:"
% facsimile only: end
%{ optimized only:
  \translate #'(23.51 . -46.64) \fontsize #-0.52 "Execution:"
%}
  \translate #'(2.03 . -160.09) \fontsize #-0.05 \override #'(line-width . 33.29) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Die" "Finger" "fest" "liegen" "zu" "lassen." }
  \translate #'(57.26 . -159.86) \fontsize #-0.05 \override #'(line-width . 31.84) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Keep" "the" "fingers" "down" "firmly." }
  \translate #'(55.87 . -158.36) \override #'(thickness . 1.4) \draw-line #'(0 . -1.62)
% facsimile only: begin
  \translate #'(51.24 . -7.47) \fontsize #2.98 "SEVCIK"
% facsimile only: end
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.77)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.83))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.75))
%}
  \euterpes-bars "30.07 63.8" \euterpes-places "9.83 12.47 14.96 17.38 19.73 22.29 24.64 27.21 | 33.22 35.2 37.33 39.02 40.92 42.76 44.74 46.64 48.4 50.24 52.14 53.98 55.81 57.86 59.84 61.75"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(0.2 . 0) \time 4/4 \once \override Beam.positions = #'(-3.7 . -3.2) \shape #'((0.2 . 0.2) (2.5 . 0.1) (-2.0 . 0.0) (0.2 . 0.2)) Slur a8^\tweak extra-offset #'(0 . 0.2) \open_\tweak extra-offset #'(-0.1 . -0.3) \tenuto^( b_\tweak extra-offset #'(-0.4 . -0.3) \tenuto c'_\tweak extra-offset #'(-0.4 . -0.3) \tenuto b_\tweak extra-offset #'(-0.3 . -0.4) \tenuto \once \override Beam.positions = #'(-3.8 . -3.2) a_\tweak extra-offset #'(-0.3 . -0.2) \tenuto b_\tweak extra-offset #'(-0.4 . -0.2) \tenuto c'_\tweak extra-offset #'(-0.3 . -0.2) \tenuto b_\tweak extra-offset #'(-0.2 . -0.3) \tenuto) \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.3) \shape #'((0.8 . 0.7) (4.8 . 0.5) (0.5 . -0.1) (-2.0 . 0.9)) Slur a16^\tweak extra-offset #'(0.1 . 0.3) \open_\tweak extra-offset #'(-0.1 . -0.2) \tenuto^( b_\tweak extra-offset #'(-0.4 . -0.2) \tenuto c'_\tweak extra-offset #'(-0.6 . -0.3) \tenuto b_\tweak extra-offset #'(-0.4 . -0.2) \tenuto a_\tweak extra-offset #'(-0.2 . -0.4) \tenuto b_\tweak extra-offset #'(-0.1 . -0.4) \tenuto c'_\tweak extra-offset #'(-0.4 . -0.1) \tenuto b_\tweak extra-offset #'(-0.4 . 0) \tenuto a_\tweak extra-offset #'(-0.1 . -0.3) \tenuto b_\tweak extra-offset #'(-0.4 . -0.1) \tenuto c'_\tweak extra-offset #'(-0.4 . -0.2) \tenuto b_\tweak extra-offset #'(-0.4 . -0.2) \tenuto a_\tweak extra-offset #'(-0.3 . -0.4) \tenuto b_\tweak extra-offset #'(-0.4 . -0.4) \tenuto c'_\tweak extra-offset #'(-0.6 . -0.2) \tenuto b_\tweak extra-offset #'(-0.4 . 0.2) \tenuto) \bar "||" |
  }
  \layout { indent = 65.42\mm short-indent = 65.42\mm line-width = 207.48\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.63)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.48))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.43))
%}
  \euterpes-bars "16.98 29.64 41.51 53.56 64.9 76.48 88.58 99.87 110.87" \euterpes-places "6.72 9.67 12.22 14.76 | 20.26 22.81 25.19 27.56 | 32.19 34.51 36.94 39.25 | 43.94 46.67 48.92 51.76 | 55.81 58.3 60.68 63.05 | 67.33 69.59 71.91 74.28 | 78.8 81.81 84.13 86.85 | 90.73 93.16 95.47 97.79 | 102.07 104.51 106.82 108.96"
  \clef treble \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \shape #'((-0.4 . 1.1) (-0.4 . 1.5) (0.3 . 1.0) (-0.4 . 1.0)) Slur a4_\tweak extra-offset #'(-1.3 . -0.21) -\markup \fontsize #-2 "★)"^\tweak extra-offset #'(-0.3 . -0.6) \open^( b_\tweak extra-offset #'(1.40 . -0.05) -\markup \override #'(thickness . 1.6) \draw-line #'(4.92 . 0.06)_\tweak extra-offset #'(-0.1 . -1.1) -1 c' b) |
  }
  \shape #'((0.2 . 0.7) (0.1 . 0.2) (-0.4 . 0.9) (-0.0 . 0.5)) Slur b4_\tweak extra-offset #'(1.23 . -0.38) -\markup \override #'(thickness . 1.6) \draw-line #'(18.70 . -0.08)_\tweak extra-offset #'(-0.1 . -1.4) -1^( c'_\tweak extra-offset #'(1.81 . 1.37) -\markup \override #'(thickness . 1.6) \draw-line #'(15.63 . -0.07)_\tweak extra-offset #'(0.1 . -0.3) -2 d' c') \bar "||" |
  \shape #'((0.1 . 1.5) (0.5 . 1.4) (0.0 . 0.7) (-0.3 . 1.1)) Slur c'4^( d' e'^\tweak extra-offset #'(-0.1 . -0.7) -4 d') \bar "||" |
  \shape #'((-0.1 . -0.8) (0.3 . -1.2) (-0.6 . -1.0) (-0.2 . -0.9)) Slur a4^( \stemUp b \stemNeutral a c') \bar "||" |
  \shape #'((0.2 . 0.3) (0.8 . 0.5) (0.3 . -0.2) (-0.0 . -0.1)) Slur b4^( c' b d') \bar "||" |
  \shape #'((-0.1 . 0.6) (-0.6 . 0.0) (-0.6 . -0.1) (-0.5 . -0.0)) Slur c'4^( d' c' e') \bar "||" |
  \shape #'((0.0 . -0.7) (0.4 . -0.9) (-0.3 . -1.4) (-0.7 . -1.1)) Slur a4^( c' a \stemUp b) \bar "||" |
  \stemNeutral \shape #'((0.1 . 0.4) (0.4 . 0.4) (-0.2 . 0.0) (-0.5 . 0.6)) Slur b4^( d' b c') \bar "||" |
  \shape #'((0.6 . 0.7) (1.0 . 0.2) (-0.0 . -0.1) (0.1 . 0.0)) Slur c'4^( e' c' d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.27))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.25))
%}
  \euterpes-bars "16.56 28.25 40.07 52.17 64.32 75.56 87.77 99.29 110.87" \euterpes-places "6.77 9.9 12.33 14.71 | 18.87 21.36 23.68 26 | 30.63 32.94 35.26 37.69 | 42.32 44.93 47.36 49.85 | 54.6 57.09 59.52 62.07 | 66.81 69.19 71.27 73.53 | 78.05 80.25 83.2 85.98 | 90.03 92.4 94.78 97.21 | 101.55 103.93 106.36 108.85"
  \shape #'((-0.1 . 0.8) (0.3 . 0.4) (-0.8 . 0.2) (-0.7 . 0.5)) Slur a4^( c' b c') \bar "||" |
  \shape #'((0.0 . 0.6) (0.7 . 0.7) (0.8 . -0.3) (0.0 . -0.2)) Slur b4^( d' c' d') \bar "||" |
  \shape #'((0.5 . 0.9) (1.0 . 0.5) (0.3 . -0.4) (-0.1 . -0.2)) Slur c'4^( e' d' e') \bar "||" |
  \shape #'((0.2 . 0.6) (0.4 . 0.3) (-1.0 . 0.5) (-0.5 . 1.3)) Slur b4^( c' b a) \bar "||" |
  \shape #'((0.3 . 0.8) (0.5 . 0.5) (-0.7 . 0.5) (-0.3 . 0.7)) Slur c'4^( d' c' b) \bar "||" |
  \shape #'((0.2 . 0.2) (0.4 . -0.1) (-0.4 . 0.1) (0.2 . 0.4)) Slur d'4^( e' d' c') \bar "||" |
  \shape #'((1.0 . -0.4) (0.6 . -1.1) (-0.5 . -0.9) (-0.4 . -0.9)) Slur b4^( a b c') \bar "||" |
  \shape #'((0.1 . 0.2) (0.7 . 0.6) (0.9 . -0.3) (0.2 . -0.1)) Slur c'4^( b c' d') \bar "||" |
  \shape #'((0.5 . 0.2) (0.8 . -0.1) (-0.4 . -0.3) (-0.2 . -0.0)) Slur d'4^( c' d' e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.22))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.23))
%}
  \euterpes-bars "16.79 28.83 40.35 53.09 64.32 76.14 87.95 99.24 110.87" \euterpes-places "6.77 9.09 11.58 14.71 | 19.51 21.94 24.43 26.69 | 31.32 33.7 36.19 38.62 | 42.73 45.22 48.46 51.01 | 55.12 57.38 59.69 61.95 | 66.81 69.01 71.39 73.88 | 78.28 80.71 82.97 85.8 | 90.2 92.52 94.95 97.38 | 101.67 103.98 106.36 108.85"
  \shape #'((0.7 . 0.2) (1.0 . -0.2) (-0.1 . -0.6) (-0.5 . -0.2)) Slur b4^( c' a c') \bar "||" |
  \shape #'((0.2 . 0.5) (0.2 . 0.4) (0.7 . -0.2) (-0.2 . -0.2)) Slur c'4^( d' b d') \bar "||" |
  \shape #'((0.6 . 0.5) (0.9 . 0.2) (0.2 . -0.5) (-0.2 . -0.1)) Slur d'4^( e' c' e') \bar "||" |
  \shape #'((0.5 . -0.3) (0.8 . -0.5) (-0.8 . -0.6) (-0.4 . -0.4)) Slur b4^( a c' a) \bar "||" |
  \shape #'((-0.1 . 0.6) (0.0 . 0.3) (-1.1 . 0.3) (-0.9 . 0.9)) Slur c'4^( b d' b) \bar "||" |
  \shape #'((-0.3 . -0.2) (-1.4 . -0.1) (-0.3 . 0.6) (-0.3 . 0.5)) Slur d'4^( c' e' c') \bar "||" |
  \shape #'((0.2 . -0.8) (0.5 . -0.5) (0.5 . -1.0) (-0.2 . -0.6)) Slur c'4^( b a b) \bar "||" |
  \shape #'((0.2 . 0.1) (0.4 . -0.1) (-0.8 . -0.0) (-0.4 . 0.4)) Slur d'4^( c' b c') \bar "||" |
  \shape #'((0.2 . -0.2) (0.4 . -0.2) (-0.2 . -0.4) (-0.4 . 0.1)) Slur e'4^( d' c' d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.96))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.00))
%}
  \euterpes-bars "16.44 28.43 40.07 52.4 64.15 76.14 87.77 99.24 110.87" \euterpes-places "6.66 9.09 11.64 14.07 | 18.99 21.31 23.85 26.29 | 30.8 33.12 35.43 37.92 | 42.55 44.81 47.82 50.26 | 54.6 57.14 59.46 62.07 | 66.81 69.13 71.62 74.11 | 78.57 80.88 83.2 85.46 | 90.15 92.46 94.66 97.09 | 101.55 103.98 106.42 108.79"
  \shape #'((0.3 . -0.5) (0.6 . -0.5) (-0.0 . -0.8) (-0.3 . -0.5)) Slur c'4^( a \stemUp b \stemNeutral a) \bar "||" |
  \shape #'((0.4 . 0.1) (0.4 . -0.2) (-1.1 . -0.0) (-0.7 . 0.8)) Slur d'4^( b c' b) \bar "||" |
  \shape #'((0.3 . -0.2) (0.4 . -0.3) (-0.7 . -0.2) (-0.2 . 0.4)) Slur e'4^( c' d' c') \bar "||" |
  \shape #'((0.4 . -0.9) (0.6 . -1.0) (-0.8 . -1.0) (-0.5 . -0.6)) Slur c'4^( a c' b) \bar "||" |
  \shape #'((0.3 . -0.2) (0.2 . -0.7) (-1.8 . 0.1) (-1.1 . 0.6)) Slur d'4^( b d' c') \bar "||" |
  \shape #'((0.3 . -0.0) (0.5 . -0.3) (-0.7 . -0.2) (-0.4 . 0.1)) Slur e'4^( c' e' d') \bar "||" |
  \shape #'((0.5 . 0.5) (0.5 . 0.3) (0.7 . -0.2) (-0.1 . 0.7)) Slur c'4^( b c' a) \bar "||" |
  \shape #'((0.1 . -0.2) (-0.7 . -0.2) (-0.5 . 0.4) (0.1 . 0.3)) Slur d'4^( c' d' b) \bar "||" |
  \shape #'((-0.4 . -0.1) (-0.2 . -0.2) (-1.1 . 0.2) (-0.5 . 0.7)) Slur e'4^( d' e' c') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.84))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.91))
%}
  \euterpes-bars "33 59 85.28 111.05" \euterpes-places "9.26 11.17 13.14 15.11 17.25 19.22 21.19 23.16 25.13 27.15 29.12 30.92 | 35.26 37.23 39.2 41.22 43.25 45.22 47.3 49.21 51.36 53.38 55.35 57.26 | 61.55 63.51 65.54 67.62 69.59 71.39 73.41 75.44 77.47 79.55 81.52 83.55 | 87.48 89.63 91.77 93.74 95.7 97.73 99.76 101.67 103.69 105.66 107.57 109.43"
  \once \override Staff.TimeSignature.extra-offset = #'(0.3 . 0) \time 3/4 \shape #'((-0.5 . 0.5) (-0.4 . 0.1) (-1.6 . 1.4) (-0.2 . 0.7)) Slur a16^\open^( b c' b \once \override Beam.positions = #'(-2.9 . -2.7) c' d' e'^\tweak extra-offset #'(0 . -0.75) -4 d' b c' d' c') \bar "||" |
  \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.4 . 0.6) (3.8 . 0.9) (3.2 . -0.8) (0.0 . -0.1)) Slur a16^( b a c' \stemNeutral b c' b d' c' d' c' e') \bar "||" |
  \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) \shape #'((-0.1 . 0.2) (1.2 . 0.1) (-0.8 . 0.5) (-1.1 . 0.5)) Slur a16^( c' a b \stemNeutral c' e' c' d' b d' b c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.2) \shape #'((0.2 . 0.1) (1.8 . 0.1) (0.1 . -0.1) (-0.2 . -0.1)) Slur a16^( c' b c' \once \override Beam.positions = #'(-3.1 . -2.7) b d' c' d' \once \override Beam.positions = #'(-3.0 . -2.6) c' e' d' e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.41))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.51))
%}
  \euterpes-bars "31.67 58.07 84.36 111.22" \euterpes-places "7.01 9.03 11.06 13.14 15.34 17.54 19.45 21.36 23.62 25.59 27.79 29.82 | 33.81 35.9 38.15 40.24 42.03 44.06 46.2 48.05 50.26 52.28 54.25 56.28 | 60.45 62.36 64.38 66.47 68.43 70.23 72.26 74.28 76.37 78.51 80.36 82.45 | 86.96 89.05 91.25 93.22 95.36 97.15 99.29 101.38 103.41 105.49 107.57 109.54"
  \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) \shape #'((0.1 . 0.7) (0.1 . 0.1) (-1.9 . -0.1) (-0.6 . 0.1)) Slur a16^( b c' a \stemNeutral b c' d' b c' d' e' c') \bar "||" |
  \shape #'((-0.3 . -0.4) (-2.8 . -1.1) (-1.8 . 1.4) (0.0 . 0.7)) Slur c'16^( e' d' c' b d' c' b \stemDown \once \override Beam.positions = #'(-3.9 . -3.8) a c' b a) \bar "||" |
  \stemNeutral \shape #'((0.1 . 0.2) (1.7 . -0.2) (0.5 . 0.2) (0.4 . -0.2)) Slur b16^( c' b a c' d' c' b \once \override Beam.positions = #'(-2.6 . -2.8) d' e' d' c') \bar "||" |
  \once \override Beam.positions = #'(-4.1 . -4.0) \shape #'((-0.4 . -0.1) (1.5 . -0.8) (0.6 . -0.1) (0.6 . -0.1)) Slur b16^( a b c' \once \override Beam.positions = #'(-2.9 . -2.8) d' c' d' e' \once \override Beam.positions = #'(-3.1 . -3.1) c' b c' d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.42))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.55))
%}
  \euterpes-bars "31.79 58.24 84.59 111.45" \euterpes-places "6.95 9.26 11.29 13.37 15.52 17.72 19.63 21.71 23.62 25.76 27.91 29.93 | 34.04 36.13 38.27 40.41 42.21 44.12 46.09 48.11 50.43 52.4 54.25 56.33 | 60.5 62.47 64.61 66.7 68.61 70.58 72.49 74.57 76.66 78.51 80.54 82.5 | 87.02 89.39 91.48 93.56 95.53 97.44 99.64 101.61 103.69 105.66 107.75 109.72"
  \once \override Beam.positions = #'(-4.0 . -3.9) \shape #'((-0.0 . -0.1) (-1.3 . -0.7) (-0.1 . -0.5) (-0.2 . -0.1)) Slur b16^( c' a c' \once \override Beam.positions = #'(-2.9 . -2.8) d' e' c' e' \once \override Beam.positions = #'(-3.2 . -3.1) c' d' b d') \bar "||" |
  \stemDown \once \override Beam.positions = #'(-4.1 . -4.0) \shape #'((0.1 . 0.1) (-1.3 . -1.2) (-1.9 . -0.5) (-0.6 . 0.2)) Slur b16^( a c' a \stemNeutral c' b d' b d' c' e' c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.9) \shape #'((-0.0 . -0.0) (3.3 . 0.1) (3.0 . -1.4) (-0.0 . -0.3)) Slur b16^( c' a b c' d' b c' \once \override Beam.positions = #'(-2.8 . -2.8) d' e' c' d') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -2.8) \shape #'((0.4 . 0.1) (0.1 . -0.9) (-0.4 . -0.4) (-0.4 . 0.1)) Slur d'16^( c' e' d' \once \override Beam.positions = #'(-3.3 . -3.1) c' b d' c' \once \override Beam.positions = #'(-4.0 . -4.0) b a c' b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.95))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.11))
%}
  \euterpes-bars "31.73 58.13 84.53 111.34" \euterpes-places "6.77 8.97 11.06 13.2 15.34 17.66 19.57 21.54 23.68 25.71 27.68 29.99 | 33.99 36.19 38.33 40.35 42.27 44.23 46.2 48.17 50.31 52.28 54.37 56.39 | 60.68 62.59 64.56 66.58 68.61 70.52 72.37 74.57 76.54 78.51 80.59 82.56 | 87.14 89.28 91.59 93.5 95.59 97.56 99.7 101.78 103.87 105.78 107.92 109.89"
  \once \override Beam.positions = #'(-3.9 . -3.8) \shape #'((-0.1 . -0.1) (-0.2 . -1.0) (-2.6 . -0.5) (-1.2 . -0.0)) Slur c'16^( b a b \once \override Beam.positions = #'(-3.1 . -3.1) d' c' b c' \once \override Beam.positions = #'(-2.9 . -2.8) e' d' c' d') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -2.8) \shape #'((0.0 . -0.0) (1.1 . -1.3) (-2.9 . -0.1) (-1.6 . 0.6)) Slur e'16^( d' c' d' \once \override Beam.positions = #'(-4.1 . -4.0) c' b a b \once \override Beam.positions = #'(-3.3 . -3.1) d' c' b c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.7) \shape #'((0.2 . 0.2) (1.6 . -0.6) (-0.1 . 0.0) (-0.2 . -0.1)) Slur c'16^( a b c' e' c' d' c' d' b c' b) \bar "||" |
  \shape #'((-0.2 . -0.2) (2.9 . -0.5) (0.7 . -0.4) (-0.4 . 0.6)) Slur e'16^( c' d' c' d' b c' b \stemDown \once \override Beam.positions = #'(-4.0 . -3.9) c' a b a) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.73))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "32.09 58.81 86.09 112.02" \euterpes-places "7.51 9.69 11.82 13.67 15.57 17.53 19.77 21.84 23.81 25.93 28.01 30.36 | 34.56 36.69 38.76 40.78 42.68 44.7 46.88 48.9 51.19 53.21 55.17 57.08 | 61.67 63.74 65.87 67.89 69.85 72.03 73.94 75.84 78.08 80.27 82.28 84.41 | 88.11 90.07 91.92 94.1 96.28 98.47 100.43 102.33 104.52 106.37 108.33 110.4"
  \stemNeutral \once \override Beam.positions = #'(-4.0 . -4.0) \shape #'((-0.2 . -0.1) (-1.4 . -1.2) (-1.4 . 0.4) (0.2 . 0.1)) Slur c'16^( a c' b \once \override Beam.positions = #'(-3.1 . -3.2) d' b d' c' \once \override Beam.positions = #'(-2.9 . -2.8) e' c' e' d') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -2.8) \shape #'((-0.1 . -0.1) (-3.1 . -1.3) (-1.2 . 1.2) (0.5 . -0.0)) Slur e'16^( c' e' d' \once \override Beam.positions = #'(-3.9 . -4.0) c' a c' b d' b d' c') \bar "||" |
  \once \override Beam.positions = #'(-3.5 . -4.1) \shape #'((0.5 . 0.6) (3.8 . 0.2) (0.2 . -0.1) (0.2 . 0.1)) Slur c'16^( b c' a \once \override Beam.positions = #'(-2.6 . -2.9) e' d' e' c' d' c' d' b) \bar "||" |
  \once \override Beam.positions = #'(-2.6 . -2.9) \shape #'((-0.2 . -0.3) (-2.6 . -1.3) (-3.6 . 0.9) (-0.0 . -0.1)) Slur e'16^( d' e' c' d' c' d' b \once \override Beam.positions = #'(-3.6 . -4.1) c' b c' a) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.96))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.23))
%}
  \euterpes-bars "29.97 54.95 79.54 104.07 111.69" \euterpes-places "7.73 9.47 11.43 13.16 15.07 16.86 18.93 20.61 22.68 24.37 26.27 28.34 | 32.65 34.34 36.3 38.09 39.94 41.9 44.14 45.82 47.61 49.29 51.25 53.32 | 57.24 59.15 61.11 62.9 64.69 66.77 68.5 70.35 72.03 74.1 76.01 78.19 | 82.06 83.96 85.81 87.55 89.34 91.02 92.92 94.83 96.56 98.47 100.65 102.78 | 107.65"
  \once \override Beam.positions = #'(-3.9 . -4.0) c'16 a b c' \once \override Beam.positions = #'(-3.1 . -3.1) \shape #'((-7.2 . -0.9) (-8.7 . -2.0) (-3.5 . -0.0) (0.0 . -0.4)) Slur d'^( b c' d' \once \override Beam.positions = #'(-2.9 . -2.9) e' c' d' e') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -2.9) \shape #'((-0.2 . -0.2) (1.0 . -0.8) (-1.4 . -0.3) (0.1 . -0.0)) Slur e'16^( c' d' e' \once \override Beam.positions = #'(-3.1 . -3.2) d' b c' d' \once \override Beam.positions = #'(-4.0 . -4.0) c' a b c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -4.0) \shape #'((0.2 . -0.2) (-1.1 . -1.4) (-3.0 . 0.1) (-0.2 . -0.1)) Slur c'16^( b a c' \once \override Beam.positions = #'(-3.1 . -3.1) d' c' b d' \once \override Beam.positions = #'(-2.9 . -3.0) e' d' c' e') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -2.9) \shape #'((-0.2 . -0.2) (-0.4 . -1.5) (-3.1 . 0.6) (0.1 . -0.1)) Slur e'16^( d' c' e' \once \override Beam.positions = #'(-3.2 . -3.3) d' c' b d' \once \override Beam.positions = #'(-4.0 . -4.0) c' b a c') \bar "||" |
  a2. \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 201.07\mm \context { \Score \omit BarNumber } }
}
