\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 8 (G. Schirmer, 1905), page 12 of the scan.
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
  left-margin = 16.32\mm
  right-margin = 12.10\mm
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
  \translate #'(55.30 . -73.92) \fontsize #3.40 "8."
% facsimile only: end
%{ optimized only:
  \translate #'(55.30 . -11.72) \fontsize #3.40 "8."
%}
% facsimile only: begin
  \translate #'(58.23 . -72.69) \fontsize #-2.09 \concat { \fontsize #-2.5 "★" ")" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.23 . -10.48) \fontsize #-2.09 \concat { \fontsize #-2.5 "★" ")" }
%}
  \translate #'(0.96 . -157.47) \fontsize #-0.46 \override #'(line-width . 50.24) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Diese" "Übungen" "sollen" "auf" "jeder" "Saite" "geübt" "werden." }
  \translate #'(60.09 . -157.58) \fontsize #-0.46 \override #'(line-width . 38.48) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Practise" "these" "exercises" "on" "each" "string." }
  \translate #'(56.18 . -155.84) \override #'(thickness . 1.4) \draw-line #'(0 . -1.74)
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.59)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.97))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.76))
%}
  \euterpes-bars "58.12 111.39" \euterpes-places "10.35 13 15.64 18.57 22.28 25.32 29.03 31.9 35.78 38.76 42.42 45.35 47.82 50.63 53.45 56.09 | 61.89 64.87 67.46 70.38 73.98 76.79 79.33 83.21 87.15 90.02 92.6 96.49 100.48 103.41 106.05 108.98"
  \clef treble \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.1 . -3.2) \shape #'((-0.1 . 2.2) (-0.4 . 1.5) (-10.1 . 0.9) (-1.4 . 0.5)) Slur a16_\tweak extra-offset #'(-0.4 . -0.2) \tenuto^\tweak extra-offset #'(0 . -1) \open^( b_\tweak extra-offset #'(-0.2 . -0.3) \tenuto c'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto d'_\tweak extra-offset #'(-0.3 . -0.4) \tenuto \once \override Beam.positions = #'(-2.6 . -3.0) dis'_\tweak extra-offset #'(-0.3 . -0.5) \tenuto^\tweak extra-offset #'(-0 . -1) -3 e'_\tweak extra-offset #'(-0.3 . -0.5) \tenuto^\tweak extra-offset #'(-0 . -1.1) -4 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d'_\tweak extra-offset #'(-0.2 . -0.4) \tenuto^\tweak extra-offset #'(-0 . -1.5) -3 c'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto \once \override Beam.positions = #'(-2.7 . -3.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto e'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d'_\tweak extra-offset #'(-0.3 . -0.3) \tenuto c'_\tweak extra-offset #'(-0.4 . -0.3) \tenuto \once \override Beam.positions = #'(-3.3 . -2.4) b_\tweak extra-offset #'(-0.1 . -0.3) \tenuto c'_\tweak extra-offset #'(-0.3 . -0.3) \tenuto d'_\tweak extra-offset #'(-0.4 . -0.4) \tenuto e'_\tweak extra-offset #'(-0.3 . -0.4) \tenuto) |
  }
  \once \override Beam.positions = #'(-3.9 . -3.0) \shape #'((-0.1 . 0.2) (2.3 . 2.7) (-1.0 . 0.5) (-1.4 . 0.5)) Slur a16^( c' b d' \once \override Beam.positions = #'(-2.8 . -2.8) dis'^\tweak extra-offset #'(-0 . -0.8) -3 e' c' d'^\tweak extra-offset #'(0 . -1.2) -3 \once \override Beam.positions = #'(-3.0 . -3.0) dis'^\tweak extra-offset #'(-0 . -1.2) -3 e' c' d' \once \override Beam.positions = #'(-2.8 . -3.2) dis' e' c' b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.13))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.92))
%}
  \euterpes-bars "40.51 76.63 111.39" \euterpes-places "7.26 8.83 10.52 12.15 13.67 16.54 19.41 20.98 22.84 25.43 28.36 29.82 31.45 34.26 37.08 38.76 | 43.1 44.73 46.25 47.88 50.69 52.6 55.58 57.27 60.2 62.11 64.92 66.61 69.48 71.39 72.91 74.88 | 79.21 80.85 82.59 84.56 86.42 88.1 90.92 92.89 94.46 96.94 99.75 101.83 103.41 105.04 107.91 109.71"
  \once \override Beam.positions = #'(-4.1 . -3.0) \shape #'((-0.3 . -0.7) (-1.3 . 0.5) (2.8 . -0.5) (0.5 . -0.7)) Slur a16^( e' b c'^\tweak extra-offset #'(0.7 . 5.2) \tenuto \once \override Beam.positions = #'(-2.6 . -3.0) e' dis'^\tweak extra-offset #'(0.1 . -0.3) -3 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d'^3 c' \once \override Beam.positions = #'(-2.7 . -2.9) e' dis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d' c' \once \override Beam.positions = #'(-2.6 . -3.2) e'^\tweak extra-offset #'(0.4 . 5.1) \tenuto dis' d' b) \bar "||" |
  \shape #'((0.2 . -0.5) (1.1 . 1.6) (1.4 . 0.8) (0.3 . -0.3)) Slur a16^( b c' e'^\tweak extra-offset #'(-0.2 . 4.8) \tenuto dis'^\tweak extra-offset #'(0.02 . -1.24) -3 e'^\tweak extra-offset #'(0.5 . 5.3) \tenuto \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d'^\tweak extra-offset #'(0.02 . -1.63) -3 e' dis' e' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d' e' \once \override Beam.positions = #'(-2.8 . -3.1) dis' e' c' b) \bar "||" |
  \once \override Beam.positions = #'(-3.9 . -2.5) \shape #'((-0.2 . -0.4) (-1.2 . 1.1) (-0.7 . 0.6) (-0.1 . -0.1)) Slur a16^( c' d' e' \once \override Beam.positions = #'(-3.3 . -2.3) b d' dis'^\tweak extra-offset #'(0 . -1.5) -3 e' \once \override Beam.positions = #'(-3.3 . -2.2) b d' dis' e' \once \override Beam.positions = #'(-4.1 . -2.6) a c' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d' e') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.56))
%}
  \euterpes-bars "40.9 73.76 111.51" \euterpes-places "7.48 9.34 11.08 12.94 14.63 17.67 19.63 21.55 24.87 27.74 29.65 31.56 33.42 35.33 36.96 38.99 | 43.49 45.29 46.98 49.9 51.59 53.5 55.02 56.94 58.45 60.31 61.94 63.63 65.37 68.19 69.93 71.9 | 76.29 77.86 80.79 83.49 85.18 86.7 88.16 90.92 92.72 95.36 98.12 99.97 102.73 105.37 108.08 109.82"
  \shape #'((0.3 . 0.2) (-1.9 . 1.0) (2.5 . -0.4) (0.1 . -0.3)) Slur a16^( c' b e' d' dis'^\tweak extra-offset #'(-0.1 . -1.3) -3 b e' \once \override Beam.positions = #'(-3.1 . -3.1) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d' dis' b e' c' e' b e') \bar "||" |
  \shape #'((-0.1 . 0.0) (-3.3 . 1.5) (-0.3 . 1.1) (0.2 . -0.1)) Slur a16^( b c' dis'^\tweak extra-offset #'(-0 . -0.8) -3 c' e' c' dis' c' e' c' dis' \once \override Beam.positions = #'(-3.1 . -3.1) e' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d' b c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.0) \shape #'((-0.1 . -0.5) (-3.5 . 1.0) (4.2 . 1.7) (0.9 . 1.5)) Slur a16^( e' dis'^\tweak extra-offset #'(0.1 . -1.3) -3 d'^\tweak extra-offset #'(0 . -1.4) -3 \once \override Beam.positions = #'(-3.1 . -3.1) c' b d' dis'^\tweak extra-offset #'(0 . -1.5) -3 e' d' dis' e' \once \override Beam.positions = #'(-2.8 . -3.2) d' cis'^\tweak extra-offset #'(0.1 . -0.7) -2 c'^\tweak extra-offset #'(-0.1 . -0.4) -2 b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.95))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.74))
%}
  \euterpes-bars "45.23 78.82 111.45" \euterpes-places "7.43 9.45 12.32 14.29 17.1 20.14 23.24 24.92 26.67 29.37 32.41 34.04 37.08 39.94 41.58 43.49 | 47.88 50.75 52.55 54.52 56.15 57.89 59.64 61.15 63.01 64.7 67.79 69.48 71.23 72.86 74.83 76.85 | 81.69 83.49 86.25 88.05 89.85 91.7 93.39 95.14 96.88 98.62 101.49 102.96 104.7 106.44 108.3 109.99"
  \once \override Beam.positions = #'(-3.9 . -3.1) \shape #'((-0.3 . 0.1) (-3.7 . 1.7) (1.6 . 0.4) (-0.8 . 0.5)) Slur a16^( c' dis'^\tweak extra-offset #'(-0 . -0.6) -3 c' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d' cis' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) c' e' d' cis' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) c' e' dis' d' b c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.9) \shape #'((-0.1 . -0.1) (-3.3 . 0.5) (-0.5 . 0.7) (0.0 . 0.1)) Slur b16^( ais^\tweak extra-offset #'(-0.3 . -1.4) -1 b^\tweak extra-offset #'(-0.1 . -1.5) -1 c' \stemDown \once \override Beam.positions = #'(-4.0 . -4.0) ais^\tweak extra-offset #'(0.1 . -1.9) -1 b^\tweak extra-offset #'(-0.1 . -1.8) -1 c' ais \stemNeutral \once \override Beam.positions = #'(-3.1 . -2.8) b c' cis' e' \once \override Beam.positions = #'(-4.1 . -4.2) d' ais^\tweak extra-offset #'(-0 . -1.7) -1 d' cis') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -4.0) \shape #'((0.2 . 0.4) (-3.0 . -0.3) (-1.9 . 1.6) (0.6 . -0.5)) Slur b16^( d' ais^\tweak extra-offset #'(-0 . -1.6) -1 e' \once \override Beam.positions = #'(-3.7 . -3.7) b^\tweak extra-offset #'(0.1 . -1.8) -1 d' ais e' b d' cis' b \once \override Beam.positions = #'(-4.0 . -2.9) ais e' d' cis') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.00))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.79))
%}
  \euterpes-bars "38.14 73.64 111.39" \euterpes-places "7.43 9.23 11.98 15.13 16.82 18.51 20.08 21.83 23.8 25.32 27.29 28.75 30.66 32.57 34.32 36.29 | 40.68 43.43 46.41 48.21 50.13 52.21 53.78 55.47 57.1 58.96 60.76 62.67 64.42 67.4 69.14 72.18 | 75.95 77.75 79.61 81.3 84.39 86.19 89.12 91.03 93.95 95.81 98.68 100.37 103.46 105.26 108.19 109.71"
  \once \override Beam.positions = #'(-3.9 . -3.8) \shape #'((-0.3 . -0.1) (0.3 . 0.7) (2.5 . -1.2) (0.2 . -0.1)) Slur b16^( d' ais^\tweak extra-offset #'(-0.4 . -2.1) -1 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) cis'^\tweak extra-offset #'(0 . -1.7) -2 \once \override Beam.positions = #'(-3.9 . -3.2) ais cis' b d' \once \override Beam.positions = #'(-4.0 . -3.9) e' ais e' ais \once \override Beam.positions = #'(-3.2 . -2.6) b d' cis' d') \bar "||" |
  \once \override Beam.positions = #'(-3.9 . -3.8) \shape #'((0.0 . 0.3) (-2.2 . -0.8) (-0.6 . -0.4) (0.2 . -0.5)) Slur b16^( cis' ais e' \once \override Beam.positions = #'(-4.1 . -4.0) b cis' ais e' \once \override Beam.positions = #'(-4.0 . -4.0) d' ais b d' \once \override Beam.positions = #'(-3.1 . -3.2) cis' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c' b cis') \bar "||" |
  \shape #'((-0.3 . -0.2) (-2.6 . -0.7) (-0.7 . 0.7) (0.4 . -0.2)) Slur b16^( d' e' b \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis' b d' b cis' b c' b \once \override Beam.positions = #'(-4.1 . -4.1) ais e' cis' ais) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.92))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.71))
%}
  \euterpes-bars "37.58 73.42 111.45" \euterpes-places "7.31 8.89 11.53 13.16 14.85 16.37 19.13 20.7 22.39 23.91 25.32 27 28.69 30.49 33.19 35.73 | 39.83 41.41 44.22 46.92 48.44 50.02 52.66 54.29 57.1 58.74 61.38 63.07 65.77 67.57 69.82 71.62 | 75.89 77.24 79.83 81.41 84.39 86.75 89.28 91.76 94.46 97.05 99.69 102.56 104.02 105.66 108.47 110.16"
  \once \override Beam.positions = #'(-3.2 . -2.6) \shape #'((0.1 . 0.4) (-3.2 . -0.5) (-0.4 . 2.1) (0.2 . -0.6)) Slur b16^( c' cis' d' \once \override Beam.positions = #'(-3.9 . -3.8) e' cis' ais cis' \once \override Beam.positions = #'(-3.8 . -3.8) e' cis' ais cis' \once \override Beam.positions = #'(-3.0 . -4.1) d' cis' c' a) \bar "||" |
  \shape #'((-0.0 . 0.4) (-1.0 . 0.7) (1.2 . 0.5) (0.1 . -0.1)) Slur b16^( d' cis'^\tweak extra-offset #'(0.1 . -1.1) -2 c'^\tweak extra-offset #'(-0.2 . -1.5) -2 \once \override Beam.positions = #'(-4.1 . -3.0) a c' cis'^\tweak extra-offset #'(-0.1 . -0.4) -2 d' c' d' cis' d' \once \override Beam.positions = #'(-4.0 . -4.0) c' d' ais d') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -2.1) \shape #'((-0.1 . 0.4) (1.0 . 0.7) (0.8 . -0.5) (-0.1 . -0.1)) Slur b16^( e' es'^\tweak extra-offset #'(-0 . -1.2) -4 d'^\tweak extra-offset #'(0.1 . -0.3) -3 dis'^\tweak extra-offset #'(-0 . -0.3) -3 e' es'^4 d' dis'^\tweak extra-offset #'(0 . -0.4) -3 e' es'^4 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d' \once \override Beam.positions = #'(-3.1 . -2.7) b c' cis' d') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.69))
%}
  \euterpes-bars "38.65 71.9 111.34" \euterpes-places "7.43 10.3 11.87 14.68 16.54 18.17 20.08 22.95 24.75 26.22 28.13 29.65 31.45 33.31 35.27 37.02 | 41.24 43.71 45.57 47.43 50.63 52.04 53.78 55.58 57.33 59.07 60.87 62.62 65.26 66.78 68.75 70.32 | 74.49 76.18 79.05 81.69 83.66 85.97 88.72 90.52 92.21 94.8 96.99 99.92 102.79 104.42 107.18 109.82"
  \shape #'((0.5 . -0.0) (-0.8 . -1.0) (-2.4 . 0.5) (0.3 . 0.0)) Slur d'16^( cis' d' c' \once \override Beam.positions = #'(-3.3 . -3.9) d' b d' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais \once \override Beam.positions = #'(-3.2 . -3.8) d' b d' ais \once \override Beam.positions = #'(-3.1 . -3.2) d' b d' c') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.9) \shape #'((0.2 . 0.2) (0.6 . 0.2) (2.2 . 0.7) (-0.0 . 0.1)) Slur d'16^( a! b c' \once \override Beam.positions = #'(-4.0 . -3.7) dis'^\tweak extra-offset #'(0.2 . -1.6) -3 a b c' e' c' dis' c' \once \override Beam.positions = #'(-3.4 . -4.0) d' b c' a) \bar "||" |
  \shape #'((0.2 . -0.1) (-2.2 . -0.3) (2.3 . 1.4) (0.1 . 0.1)) Slur d'16^( c' cis'^\tweak extra-offset #'(0 . -1.6) -2 ais^\tweak extra-offset #'(-0.2 . -2.5) -1 \once \override Beam.positions = #'(-3.2 . -2.6) b^\tweak extra-offset #'(-0.1 . -2.6) -1 c' cis'^\tweak extra-offset #'(0.1 . -1.6) -2 e' d' es'^\tweak extra-offset #'(-0.1 . -1.3) -4 c' cis'^\tweak extra-offset #'(0.1 . -1.2) -2 \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) ais!^\tweak extra-offset #'(-0.2 . -1.8) -1 b^\tweak extra-offset #'(0.1 . -1.5) -1 c' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a) \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
