\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 4 (G. Schirmer, 1905), page 4 of the scan.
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
  left-margin = 14.91\mm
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
  \translate #'(55.64 . -9.56) \fontsize #3.85 "4."
  \translate #'(3.01 . -13.88) \fontsize #-0.07 \override #'(line-width . 51.16) \justify-line { "Man" "wiederhole" "zuerst" "jeden" "Takt" "einzeln," "dann" }
  \translate #'(0.34 . -16.44) \fontsize #-0.07 \override #'(line-width . 10.86) \justify-line { "zu" "zweien." }
  \translate #'(61.68 . -13.94) \fontsize #-0.07 \override #'(line-width . 51.90) \justify-line { "Repeat" "each" "measure" "by" "itself" "at" "first;" "then" "2" "to-" }
  \translate #'(59.23 . -16.56) \fontsize #-0.50 "gether."
  \translate #'(56.93 . -11.55) \override #'(thickness . 1.4) \draw-line #'(0 . -4.95)
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.68)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.12)) \euterpes-bars "40.75 75.82" \euterpes-places "9.94 11.66 13.61 15.77 17.57 19.51 21.46 23.4 25.13 27.07 29.09 31.03 32.83 34.85 37.01 38.88 | 44.21 46.15 48.24 50.19 51.99 54.08 56.02 57.89 59.98 61.92 63.87 65.81 67.9 69.92 72 74.16"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \shape #'((0.5 . 0.2) (0.9 . 0.7) (-0.5 . -0.2) (0.2 . -0.3)) Slur g,16_\tweak extra-offset #'(0.1 . 0.4) \open^\tweak extra-offset #'(0.1 . 0.8) \tenuto_( a,^\tweak extra-offset #'(0.1 . 0.9) \tenuto b,^\tweak extra-offset #'(0.4 . 0.9) \tenuto c^\tweak extra-offset #'(0.1 . -0) \tenuto g,^\tweak extra-offset #'(0.2 . 0.9) \tenuto a,^\tweak extra-offset #'(0.4 . 1) \tenuto b,^\tweak extra-offset #'(0.4 . 0.9) \tenuto c^\tweak extra-offset #'(0.3 . -0.1) \tenuto g,^\tweak extra-offset #'(0.1 . 0.8) \tenuto a,^\tweak extra-offset #'(0.2 . 1) \tenuto b,^\tweak extra-offset #'(0.2 . 0.8) \tenuto c^\tweak extra-offset #'(0.1 . -0.1) \tenuto g,^\tweak extra-offset #'(0.4 . 1) \tenuto a,^\tweak extra-offset #'(0.4 . 1) \tenuto b,^\tweak extra-offset #'(0.6 . 1) \tenuto c^\tweak extra-offset #'(0.4 . -0.1) \tenuto) \bar "||" |
  \shape #'((0.2 . 0.2) (2.9 . -0.4) (3.4 . 1.6) (0.1 . 0.2)) Slur g,16^\tweak extra-offset #'(0.2 . 0.9) \tenuto_( a,^\tweak extra-offset #'(0.6 . 1) \tenuto b,^\tweak extra-offset #'(0.4 . 0.9) \tenuto c^\tweak extra-offset #'(0.1 . 0) \tenuto \once \override Beam.positions = #'(0.8 . -0.1) d_\tweak extra-offset #'(-0.1 . -0.3) -4^\tweak extra-offset #'(0.6 . 0) \tenuto c^\tweak extra-offset #'(0.4 . -0) \tenuto b,^\tweak extra-offset #'(0.5 . 0) \tenuto a,^\tweak extra-offset #'(0.5 . 0.9) \tenuto g,^\tweak extra-offset #'(0.3 . 1) \tenuto a,^\tweak extra-offset #'(0.5 . 1) \tenuto b,^\tweak extra-offset #'(0.7 . 0.9) \tenuto c^\tweak extra-offset #'(0.4 . 0) \tenuto \once \override Beam.positions = #'(1.0 . -0.3) d^\tweak extra-offset #'(0.3 . -1.1) \tenuto c^\tweak extra-offset #'(0.4 . -0.1) \tenuto b,^\tweak extra-offset #'(0.5 . -0) \tenuto a,^\tweak extra-offset #'(0.4 . 0.9) \tenuto) \bar "||" |
  }
  \layout { indent = 47.15\mm short-indent = 47.15\mm line-width = 189.21\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.66)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.4)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.47)) \euterpes-bars "14.78 24.96 36.89 47.58 58.78 69.18 80.55 91.18 102.15 112.61" \euterpes-places "6.14 8.24 10.52 12.85 | 16.6 19.1 21.32 23.65 | 27.8 30.01 32.23 34.56 | 38.77 41.16 43.32 45.59 | 49.85 52.01 54.34 56.62 | 60.6 62.93 65.15 67.19 | 71.23 73.56 75.95 78.28 | 82.09 84.42 86.8 89.13 | 93.34 95.67 97.83 100.05 | 103.86 106.13 108.46 110.62"
  \clef treble \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \shape #'((-0.1 . 0.4) (0.4 . -0.2) (0.0 . -0.2) (0.4 . 0.4)) Slur \shape #'((0.1 . 0.2) (0.3 . 0.3) (-1.7 . 0.2) (-0.2 . 0.3)) PhrasingSlur g,4^(_\( a, b, c) |
  \shape #'((-0.4 . 0.8) (-0.5 . -0.3) (-0.3 . 0.4) (0.5 . 0.3)) Slur d4_\tweak extra-offset #'(-0.1 . -0.3) -4^( c b, a,\)) |
  }
  \shape #'((-0.5 . 0.2) (0.3 . 0.0) (-1.1 . 0.1) (0.2 . -0.1)) Slur g,4_( a, d b, |
  g,4 a, b, d) \bar "||" |
  \shape #'((-0.5 . -0.2) (1.7 . -0.5) (0.3 . 0.6) (0.3 . 0.0)) Slur g,4_( a, d c |
  g,4 a, c d) \bar "||" |
  \shape #'((-0.0 . 0.0) (0.8 . 0.2) (-0.8 . 1.0) (0.2 . 0.3)) Slur g,4_( b, a, d |
  g,4 d b, a,) \bar "||" |
  \shape #'((-0.3 . 0.0) (0.6 . 0.1) (-0.6 . 1.0) (0.4 . 0.5)) Slur g,4_( c a, d |
  g,4 d c a,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.90)) \euterpes-bars "14.44 24.44 34.68 44.51 54.97 65.03 76.06 86.35 98 110.22" \euterpes-places "6.25 8.3 10.63 12.51 | 16.2 18.36 20.64 22.62 | 26.6 28.54 30.64 32.91 | 36.72 38.77 40.64 42.8 | 46.73 48.83 50.71 52.92 | 56.79 58.89 61.11 63.27 | 67.53 69.69 71.8 74.07 | 77.88 79.98 82.14 84.36 | 88.68 90.67 93.85 96.07 | 100.28 102.55 105.85 108.4"
  \shape #'((0.2 . 0.2) (0.8 . 0.3) (1.6 . 1.0) (0.3 . 0.2)) Slur g,4_( b, d a, |
  g,4 d a, b,) \bar "||" |
  \shape #'((0.3 . 0.2) (2.1 . -0.1) (1.6 . 0.8) (0.4 . -0.1)) Slur g,4_( c d a, |
  g,4 d a, c) \bar "||" |
  \shape #'((0.1 . -0.1) (-0.3 . 0.0) (0.8 . -0.0) (0.4 . 0.8)) Slur a,4_( d g, b, |
  a,4 b, g, d) \bar "||" |
  \shape #'((0.4 . 0.2) (-0.0 . 0.1) (0.8 . 0.2) (0.4 . 1.0)) Slur a,4_( d g, c |
  a,4 c g, d) \bar "||" |
  \shape #'((0.4 . 0.2) (0.1 . 0.5) (1.7 . 1.1) (0.4 . 0.4)) Slur g,4_( a, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes, c |
  d4 c bes, a,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.40)) \euterpes-bars "17.62 28.37 39.74 50.71 61.85 72.76 82.99 92.6 102.78 113.01" \euterpes-places "9.15 11.31 13.53 15.69 | 19.73 21.94 24.16 26.38 | 30.7 33.2 35.19 37.4 | 41.67 43.94 46.44 48.66 | 53.15 55.25 57.53 59.92 | 63.95 66.28 68.39 70.6 | 74.98 77.2 79.13 81.18 | 84.93 86.92 88.85 90.78 | 94.71 96.64 98.74 101.01 | 104.82 106.87 109.03 111.19"
  \once \override Staff.KeySignature.extra-offset = #'(-0.29 . 0) \key f \major \shape #'((0.3 . 0.1) (2.4 . -0.4) (1.4 . 1.5) (-0.1 . 0.1)) Slur a,4_( bes, d g, |
  a,4 d bes, g,) \bar "||" |
  \shape #'((0.3 . 0.1) (1.1 . -0.2) (1.1 . 1.5) (-0.5 . 0.1)) Slur a,4_( d c g, |
  a,4 c d g,) \bar "||" |
  \shape #'((-0.3 . -0.1) (-0.7 . 0.1) (-1.0 . 0.2) (-0.0 . -0.1)) Slur a,4_( g, bes, d |
  a,4 g, d bes,) \bar "||" |
  \shape #'((-0.4 . -0.2) (-0.8 . 0.3) (-0.6 . 0.3) (0.2 . 0.7)) Slur a,4_( g, d c |
  a,4 g, c d) \bar "||" |
  \shape #'((-0.4 . 0.3) (0.5 . -0.3) (0.6 . 1.0) (0.3 . 0.8)) Slur bes,4_( g, a, d |
  bes,4 a, g, d) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.94)) \euterpes-bars "17.79 28.48 39.79 50.71 61.91 72.76 83.17 92.66 102.38 111.47" \euterpes-places "9.27 11.43 13.59 15.8 | 19.73 22 24.27 26.43 | 30.87 33.31 35.36 37.46 | 41.9 44.17 46.5 48.83 | 53.15 55.37 57.53 59.86 | 64.07 66.28 68.39 70.77 | 74.98 77.14 79.13 81.12 | 84.81 86.97 88.96 90.9 | 94.76 96.69 98.68 100.67 | 104.03 106.13 108.12 109.83"
  \shape #'((-0.7 . -0.5) (0.3 . -1.4) (2.4 . 0.7) (0.3 . 0.3)) Slur c4_( a, g, d |
  c4 g, a, d) \bar "||" |
  \shape #'((0.2 . 0.2) (0.0 . 0.5) (-2.0 . 0.3) (0.3 . 0.2)) Slur bes,4_( d g, a, |
  bes,4 d a, g,) \bar "||" |
  \shape #'((-0.4 . -0.4) (2.2 . -1.4) (1.7 . 0.6) (0.2 . 0.2)) Slur c4_( d a, g, |
  c4 d g, a,) \bar "||" |
  \shape #'((-0.4 . -0.1) (1.7 . -0.6) (2.1 . 1.3) (-0.0 . 0.2)) Slur bes,4_( g, d a, |
  bes,4 a, d g,) \bar "||" |
  \shape #'((-0.5 . 0.3) (0.2 . -0.0) (2.2 . 1.2) (0.2 . 0.3)) Slur c4_( g, d a, |
  c4 a, d g,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.57)) \euterpes-bars "18.19 32.91 50.76 62.81 75.26 87.43 99.88 112.55" \euterpes-places "6.65 10.23 13.36 15.86 | 21.2 23.59 27.06 30.47 | 41.16 43.71 46.05 48.55 | 53.15 55.54 57.98 60.43 | 65.49 68.04 70.6 73.05 | 77.82 80.21 82.77 85.15 | 90.1 92.54 95.16 97.49 | 102.38 104.82 107.27 109.83"
  \euterpes-key-at-end "-0.63 0.1" \key c \major \shape #'((0.1 . 0.1) (0.2 . 1.2) (0.0 . 0.9) (0.2 . 0.4)) Slur g,4_( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes, c |
  des4 c \once \override Accidental.extra-offset = #'(-0.23 . -0.11) bes, \once \override Accidental.extra-offset = #'(-0.28 . -0.17) as,) \bar "||" |
  \key as \major \shape #'((-0.0 . 0.3) (2.6 . -1.8) (2.6 . 1.3) (-0.2 . -0.2)) Slur des4_( as, g, bes, |
  des4 g, as, bes,) \bar "||" |
  \shape #'((-0.3 . 0.1) (1.0 . -1.2) (1.7 . 0.3) (0.4 . -0.1)) Slur des4_( as, g, c |
  des4 g, as, c) \bar "||" |
  \shape #'((-0.1 . 0.4) (1.3 . -1.0) (2.6 . 1.3) (0.3 . 0.3)) Slur des4_( bes, g, as, |
  des4 g, bes, as,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.15)) \euterpes-bars "21.32 32.97 45.31 56.68 68.16 79.13 90.44 101.13 108.18" \euterpes-places "12.22 14.44 17.05 19.1 | 23.25 25.81 28.25 30.64 | 35.59 38.03 40.47 42.8 | 47.3 49.8 52.13 54.57 | 59.18 61.34 63.89 66.11 | 70.09 72.31 74.64 77.25 | 81.52 83.9 86.29 88.4 | 92.15 94.42 96.69 99.2 | 105.28"
  \shape #'((0.1 . 0.3) (1.2 . -0.9) (0.5 . 0.8) (0.1 . 0.3)) Slur des4_( c g, as, |
  des4 g, c as,) \bar "||" |
  \shape #'((-0.1 . 0.4) (1.2 . -1.2) (1.8 . 1.1) (0.2 . 0.2)) Slur des4_( as, bes, g, |
  des4 bes, as, g,) \bar "||" |
  \shape #'((-0.2 . 0.5) (0.7 . 0.2) (-0.1 . 1.5) (-0.6 . 0.3)) Slur des4_( as, c g, |
  des4 c as, g,) \bar "||" |
  \shape #'((-0.3 . -0.1) (1.0 . -0.6) (0.7 . 0.6) (0.1 . 0.2)) Slur des4_( bes, c g, |
  des4 c bes, g,) \bar "||" |
  as,1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.28)) \euterpes-bars "43.49 78.05 112.9" \euterpes-places "10.06 11.99 14.15 16.03 18.19 20.24 22.45 24.39 26.72 28.88 30.87 32.86 35.24 37.29 39.45 41.5 | 46.05 48.15 49.97 52.01 53.95 55.99 58.04 60.09 62.13 64.35 66.4 68.33 70.2 72.48 74.35 76.34 | 80.49 82.6 84.76 86.63 88.51 90.27 92.49 94.76 96.98 99.08 101.07 103.23 105.05 107.1 109.31 111.19"
  \euterpes-key-at-end "-0.34 0.76 1.75 2.63 3.68" \key c \major \time 4/4 \shape #'((-0.7 . -0.4) (-0.1 . -0.9) (0.4 . -0.9) (-0.0 . -0.3)) Slur \shape #'((0.9 . 0.2) (2.6 . -0.5) (2.6 . 0.9) (0.4 . 0.2)) PhrasingSlur g,16^(_\( a, c b, a, g, b, g,) \once \override Beam.positions = #'(0.7 . 0.9) \shape #'((-0.1 . -0.2) (-0.7 . -0.8) (-1.8 . 0.6) (0.0 . -0.0)) Slur a,^( b, d c b, a, c a,)\) \bar "||" |
  \shape #'((0.2 . 0.1) (0.7 . 0.3) (1.2 . 0.8) (0.2 . 0.2)) Slur g,16_( b, a, c b, c a, b, \once \override Beam.positions = #'(0.2 . 0.9) a, c b, d \once \override Beam.positions = #'(0.9 . 0.8) c d b, c) \bar "||" |
  \shape #'((-0.0 . 0.0) (0.6 . 0.5) (-2.8 . 0.6) (0.2 . 0.2)) Slur g,16_( c b, a, c a, c b, \once \override Beam.positions = #'(0.8 . 0.8) a, d c b, d b, d c) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.22)) \euterpes-bars "32.12 59.69 85.27 112.95" \euterpes-places "6.88 8.58 10.18 11.88 13.13 14.95 16.49 18.19 19.73 21.32 22.85 24.44 26.09 27.63 29.11 30.7 | 34.33 35.93 37.69 39.05 40.87 42.41 44.11 45.65 47.24 48.89 50.54 51.84 53.66 55.25 56.62 58.32 | 61.34 62.93 64.24 65.71 67.31 68.95 70.38 71.91 73.44 74.98 76.34 77.71 79.3 81.01 82.43 83.85 | 88.85 90.44 91.81 93.4 94.88 96.41 97.95 99.65 101.01 102.61 103.86 105.45 107.1 108.69 110.17 111.7"
  \shape #'((0.5 . 0.3) (-1.1 . 1.2) (-0.2 . 0.4) (0.0 . -0.2)) Slur g,16^\tweak extra-offset #'(0.1 . -3.6) \tenuto_( a, b, c a, c a, b, \once \override Beam.positions = #'(-0.0 . 1.0) a, b, c d \once \override Beam.positions = #'(0.8 . 0.8) b, d b, c) \bar "||" |
  \shape #'((0.2 . 0.2) (1.8 . 1.1) (-0.2 . 0.7) (0.1 . 0.1)) Slur g,16_( b, c a, b, a, c b, \once \override Beam.positions = #'(0.8 . 0.8) a, c d b, \once \override Beam.positions = #'(0.8 . 0.8) c b, d c) \bar "||" |
  \shape #'((-0.1 . 0.1) (-0.2 . -0.1) (3.1 . 1.2) (0.3 . 0.3)) Slur a,16_( b, g, c b, c a, c \once \override Beam.positions = #'(0.1 . 0.8) b, c a, d c d b, d) \bar "||" |
  \key f \major \shape #'((0.4 . 0.1) (1.8 . 0.7) (1.4 . 1.2) (0.2 . 0.1)) Slur g,16_( c a, bes, c bes, a, bes, \once \override Beam.positions = #'(0.8 . 0.8) a, d bes, c d c bes, c) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.05)) \euterpes-bars "43.6 78.16 113.07" \euterpes-places "10.74 12.85 14.72 16.88 18.93 20.86 22.97 25.01 26.89 29.11 31.04 33.14 35.3 37.35 39.45 41.55 | 45.59 47.69 49.68 51.67 53.78 55.71 57.64 59.92 61.96 63.89 65.94 67.87 70.15 72.25 74.35 76.4 | 80.44 82.6 84.53 86.41 88.74 90.61 92.6 94.71 96.64 98.8 101.01 102.72 104.94 106.98 109.2 111.25"
  \shape #'((0.1 . 0.2) (2.8 . -0.4) (2.2 . 1.4) (-0.0 . 0.2)) Slur a,16_( c g, bes, c a, bes, c \once \override Beam.positions = #'(0.8 . 0.9) bes, d a, c d bes, c d) \bar "||" |
  \shape #'((0.1 . 0.2) (0.8 . -0.3) (1.3 . 0.6) (0.3 . 0.2)) Slur a,16_( c bes, g, a, c bes, c \once \override Beam.positions = #'(0.9 . 0.8) bes, d c a, bes, d c d) \bar "||" |
  \shape #'((-0.5 . -0.1) (-1.7 . 0.4) (-0.8 . -0.4) (0.2 . 0.2)) Slur a,16_( bes, c g, bes, a, bes, c \once \override Beam.positions = #'(0.8 . 0.8) bes, c d a, c bes, c d) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.90)) \euterpes-bars "34.22 59.35 88.57 113.12" \euterpes-places "10.69 12.34 13.7 15.06 16.6 17.85 19.38 20.81 22.17 23.7 25.24 26.6 28.25 29.5 30.81 32.57 | 36.04 37.58 38.94 40.47 41.72 43.09 44.51 46.1 47.47 48.89 50.37 52.01 53.26 54.74 56.11 57.76 | 66.74 67.99 69.64 71 72.25 73.5 74.87 76.29 77.59 78.85 80.44 81.86 83.11 84.42 86.12 87.54 | 90.44 91.92 93.28 94.93 96.13 97.66 98.85 100.45 101.87 103.23 104.65 106.19 107.44 109.09 110.45 111.99"
  \shape #'((-0.3 . 0.2) (-1.7 . 0.9) (0.1 . 0.7) (0.2 . 0.4)) Slur a,16_( a, c bes, c bes, a, c \once \override Beam.positions = #'(0.8 . 0.9) bes, a, d c d c bes, d) \bar "||" |
  \shape #'((-0.1 . -0.0) (-0.3 . 0.2) (0.0 . 0.7) (0.1 . 0.3)) Slur a,16_( g, bes, c a, bes, a, c \once \override Beam.positions = #'(-0.0 . 0.8) bes, a, c d \once \override Beam.positions = #'(-0.0 . 0.9) bes, c bes, d) \bar "||" |
  \key as \major \shape #'((-0.4 . 0.2) (1.0 . 0.2) (0.2 . 1.2) (0.1 . 0.3)) Slur bes,16_( g, as, c bes, g, as, g, \once \override Beam.positions = #'(0.1 . 0.9) c as, bes, des c as, bes, as,) \bar "||" |
  \shape #'((-0.2 . -0.2) (1.2 . -0.6) (1.3 . 1.2) (-0.1 . 0.3)) Slur bes,16_( as, g, c as, bes, as, g, \once \override Beam.positions = #'(0.1 . 0.8) c bes, as, des bes, c bes, as,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.34)) \euterpes-bars "43.03 74.3 104.65 112.67" \euterpes-places "13.53 15.46 17.11 19.1 20.92 22.91 24.84 26.6 28.31 30.36 31.83 33.82 35.59 37.58 39.39 41.27 | 46.22 47.86 49.51 51.05 52.92 54.74 56.62 58.27 60.14 61.79 63.84 65.32 67.36 69.07 70.83 72.59 | 76.74 78.39 79.98 81.86 83.62 85.55 87.37 88.85 90.73 92.72 94.42 96.07 97.83 99.59 101.36 103.06 | 108.86"
  \shape #'((0.1 . -0.0) (0.6 . -0.8) (1.0 . 1.1) (-0.3 . 0.1)) Slur bes,16_( c g, as, g, bes, as, g, \once \override Beam.positions = #'(0.9 . 0.8) c des as, bes, as, c bes, as,) \bar "||" |
  \shape #'((-0.4 . 0.1) (-0.0 . 0.2) (-0.5 . 0.9) (-0.1 . 0.2)) Slur bes,16_( g, c as, bes, as, bes, g, \once \override Beam.positions = #'(0.8 . 0.8) c as, des bes, c bes, c as,) \bar "||" |
  \shape #'((-0.3 . -0.0) (-1.5 . 0.5) (-0.6 . 0.7) (-0.4 . 0.1)) Slur c16_( bes, as, g, as, bes, c as, \once \override Beam.positions = #'(0.8 . 0.1) des c bes, as, \once \override Beam.positions = #'(0.8 . 0.8) bes, c des bes,) \bar "||" |
  as,1 \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 213.69\mm \context { \Score \omit BarNumber } }
}
