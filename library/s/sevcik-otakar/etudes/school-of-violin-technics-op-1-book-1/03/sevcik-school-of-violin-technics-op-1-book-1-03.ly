\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 3 (G. Schirmer, 1905), page 3 of the scan.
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
  left-margin = 15.02\mm
  right-margin = 10.80\mm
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
  \translate #'(55.61 . -10.41) \fontsize #3.79 "3."
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.62)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.28)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.77)) \euterpes-bars "30.88 64.56" \euterpes-places "9.79 12.44 15.01 17.66 20.37 22.88 25.31 28.02 | 33.6 35.67 37.6 39.53 41.46 43.47 45.18 47.33 49.19 51.19 53.05 55.12 56.91 59.05 60.91 63.05"
  \clef treble \key f \major \time 4/4 \shape #'((0.5 . -0.0) (-0.8 . -0.9) (-1.9 . 0.7) (0.2 . -0.1)) Slur e'8^\tweak extra-offset #'(-0.1 . -0.5) \open_\tweak extra-offset #'(-0.2 . -0) \tenuto^( f'_\tweak extra-offset #'(-0.3 . -1.1) \tenuto g'_\tweak extra-offset #'(-0.3 . -1) \tenuto a'_\tweak extra-offset #'(-0.2 . -1.1) \tenuto e'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto f'_\tweak extra-offset #'(-0.1 . -1.1) \tenuto g'_\tweak extra-offset #'(-0.1 . -1.1) \tenuto a'_\tweak extra-offset #'(-0.3 . -1.1) \tenuto) \bar "||" |
  \once \override Beam.positions = #'(-1.8 . -0.6) \shape #'((0.3 . 0.0) (-0.8 . -0.4) (-2.6 . 0.7) (-0.2 . -0.1)) Slur e'16^\open_\tweak extra-offset #'(0 . -0.2) \tenuto^( f'_\tweak extra-offset #'(-0.5 . -0.1) \tenuto g'_\tweak extra-offset #'(-0.3 . 0.1) \tenuto a'_\tweak extra-offset #'(-0.2 . -1) \tenuto e'_\tweak extra-offset #'(-0.3 . -0.1) \tenuto f'_\tweak extra-offset #'(-0.4 . -0.1) \tenuto g'_\tweak extra-offset #'(-0.3 . -0.1) \tenuto a'_\tweak extra-offset #'(-0.6 . -1.1) \tenuto e'_\tweak extra-offset #'(-0.3 . -0.2) \tenuto f'_\tweak extra-offset #'(-0.1 . -0) \tenuto g'_\tweak extra-offset #'(-0.1 . -0.1) \tenuto a'_\tweak extra-offset #'(-0.2 . -1.2) \tenuto e'_\tweak extra-offset #'(0.1 . -0.2) \tenuto f'_\tweak extra-offset #'(-0.4 . -0.2) \tenuto g'_\tweak extra-offset #'(-0.1 . -0.2) \tenuto a'_\tweak extra-offset #'(-0.1 . -1.2) \tenuto) \bar "||" |
  }
  \layout { indent = 54.35\mm short-indent = 54.35\mm line-width = 196.41\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.77)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.84)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.69)) \euterpes-bars "16.54 28.39 39.06 49.67 60.39 71.17 81.33 92.34 102.27 112.99" \euterpes-places "8.92 11.06 13.32 15.41 | 20.37 22.29 24.44 26.58 | 30.59 32.85 34.99 37.19 | 41.54 43.68 45.89 48.09 | 51.92 53.84 56.16 58.42 | 62.54 64.74 67.11 69.31 | 73.37 75.18 77.44 79.52 | 83.7 86.01 88.16 90.47 | 94.37 96.4 98.66 100.97 | 104.36 106.45 108.76 110.85"
  \clef treble \key f \major \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \shape #'((-0.1 . 0.2) (0.2 . 0.1) (0.0 . -0.2) (0.2 . -0.1)) Slur e'4^\open^( f' g' a') |
  }
  \shape #'((-0.6 . -0.2) (-0.2 . 0.3) (-0.0 . -0.0) (0.2 . 0.2)) Slur f'4^( g' a' bes') \bar "||" |
  \shape #'((-0.3 . 0.3) (0.4 . 0.4) (-0.3 . -0.0) (-0.1 . 0.2)) Slur e'4^( f' a' g') \bar "||" |
  \shape #'((-0.1 . 0.6) (0.6 . 0.6) (-0.1 . 0.1) (0.2 . 0.2)) Slur f'4^( g' bes' a') \bar "||" |
  \shape #'((-0.4 . -0.1) (-0.5 . -0.2) (-0.6 . 0.2) (-0.1 . 0.3)) Slur e'4^( a' g' f') \bar "||" |
  \shape #'((-0.2 . 0.1) (0.3 . 0.3) (0.1 . 0.1) (0.0 . 0.4)) Slur f'4^( bes' a' g') \bar "||" |
  \shape #'((-0.3 . 0.2) (0.5 . 0.4) (-0.1 . -0.4) (0.1 . 0.0)) Slur e'4^( g' f' a') \bar "||" |
  \shape #'((-0.1 . 0.1) (0.7 . 0.4) (0.0 . -0.4) (0.2 . -0.1)) Slur f'4^( a' g' bes') \bar "||" |
  \shape #'((-0.1 . 0.5) (0.6 . 0.5) (-0.1 . 0.2) (0.3 . 0.2)) Slur e'4^( g' a' f') \bar "||" |
  \shape #'((-0.2 . 0.2) (0.4 . 0.3) (0.5 . -0.2) (0.3 . -0.2)) Slur f'4^( a' bes' g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.91)) \euterpes-bars "17.44 28.5 39.17 49.78 60.5 71.11 81.44 92.51 102.33 112.94" \euterpes-places "9.03 11.06 13.32 15.41 | 20.32 22.41 24.5 26.7 | 30.53 32.85 35.11 37.36 | 41.48 43.68 46 47.97 | 51.87 53.96 56.16 58.47 | 62.48 64.79 67.16 69.37 | 73.32 75.23 77.38 79.64 | 83.76 85.9 88.16 90.42 | 94.48 96.57 98.77 100.92 | 104.47 106.62 108.7 111.02"
  \shape #'((-0.2 . -0.1) (-0.2 . -0.1) (-0.2 . -0.0) (0.2 . 0.1)) Slur e'4^( a' f' g') \bar "||" |
  \shape #'((-0.3 . 0.0) (0.3 . 0.3) (0.4 . -0.1) (0.2 . 0.2)) Slur f'4^( bes' g' a') \bar "||" |
  \shape #'((0.3 . -0.0) (0.9 . 0.2) (0.4 . -0.5) (0.0 . 0.1)) Slur f'4^( g' e' a') \bar "||" |
  \shape #'((-0.1 . 0.2) (0.5 . 0.2) (-0.2 . -0.2) (0.0 . 0.1)) Slur g'4^( a' f' bes') \bar "||" |
  \shape #'((-0.4 . -0.2) (-0.8 . -0.3) (-0.3 . 0.1) (0.1 . -0.1)) Slur f'4^( a' e' g') \bar "||" |
  \shape #'((0.2 . 0.4) (0.1 . 0.0) (0.2 . -0.1) (-0.1 . 0.1)) Slur g'4^( bes' f' a') \bar "||" |
  \shape #'((-0.6 . -0.4) (-0.2 . -0.0) (-0.1 . -0.2) (-0.0 . 0.2)) Slur f'4^( a' g' e') \bar "||" |
  \shape #'((-0.3 . 0.5) (0.1 . 0.4) (-0.5 . 0.6) (0.1 . 0.8)) Slur g'4^( bes' a' f') \bar "||" |
  \shape #'((-0.2 . 0.6) (-0.2 . 0.3) (-0.2 . 0.5) (0.3 . 0.3)) Slur f'4^( g' a' e') \bar "||" |
  \shape #'((-0.1 . 0.6) (0.4 . 0.4) (-0.2 . 0.3) (0.3 . 0.2)) Slur g'4^( a' bes' f') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.89)) \euterpes-bars "17.5 28.56 39.28 49.84 60.56 71.17 81.33 92.45 102.5 112.94" \euterpes-places "9.03 11.18 13.32 15.35 | 20.37 22.46 24.55 26.75 | 30.7 32.96 35.16 37.42 | 41.54 43.8 46 48.09 | 51.98 54.01 56.21 58.47 | 62.65 65.08 67.28 69.37 | 73.26 75.29 77.49 79.58 | 83.76 86.13 88.27 90.53 | 94.42 96.4 98.88 101.14 | 104.53 106.56 108.82 110.9"
  \shape #'((-0.3 . -0.2) (-0.2 . -0.2) (-0.1 . 0.2) (0.3 . 0.2)) Slur f'4^( e' a' g') \bar "||" |
  \shape #'((-0.5 . -0.0) (-0.4 . -0.0) (-0.4 . 0.2) (-0.1 . 0.3)) Slur g'4^( f' bes' a') \bar "||" |
  \shape #'((0.5 . 0.2) (0.5 . 0.0) (0.2 . -0.2) (0.4 . 0.1)) Slur f'4^( e' g' a') \bar "||" |
  \shape #'((-0.0 . 0.2) (0.6 . 0.4) (-0.0 . -0.2) (0.3 . 0.1)) Slur g'4^( f' a' bes') \bar "||" |
  \shape #'((0.4 . 0.1) (0.8 . -0.3) (-0.0 . -0.4) (0.2 . -0.1)) Slur g'4^( e' f' a') \bar "||" |
  \shape #'((-0.1 . -0.1) (-0.1 . -0.0) (0.2 . -0.0) (-0.0 . 0.3)) Slur a'4^( f' g' bes') \bar "||" |
  \shape #'((-0.5 . -0.2) (-0.0 . 0.2) (0.2 . -0.5) (-0.5 . 0.3)) Slur g'4^( f' e' a') \bar "||" |
  \shape #'((0.2 . -0.1) (0.7 . 0.1) (0.3 . -0.4) (0.1 . 0.1)) Slur a'4^( g' f' bes') \bar "||" |
  \shape #'((0.2 . 0.1) (0.5 . 0.1) (0.2 . 0.0) (0.2 . 0.3)) Slur g'4^( a' e' f') \bar "||" |
  \shape #'((-0.3 . -0.1) (-0.1 . 0.2) (0.2 . -0.3) (-0.3 . 0.6)) Slur a'4^( bes' f' g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.39)) \euterpes-bars "18.63 30.25 42.05 53.73 65.3 77.77 89.8 101.42 112.82" \euterpes-places "9.09 11.51 14.05 16.48 | 20.77 23.31 25.62 28.11 | 32.4 34.94 37.36 40.02 | 44.14 46.68 49.16 51.64 | 55.76 58.19 60.62 63.27 | 67.84 70.27 72.92 75.46 | 79.86 82.23 85.11 87.48 | 91.83 94.2 96.74 99.11 | 103.4 105.88 108.14 110.62"
  \shape #'((0.4 . -0.1) (0.5 . -0.1) (-0.1 . 0.0) (-0.2 . 0.5)) Slur g'4^( a' f' e') \bar "||" |
  \shape #'((0.4 . -0.2) (0.5 . -0.2) (-0.7 . 0.4) (-0.2 . 0.9)) Slur a'4^( bes' g' f') \bar "||" |
  \shape #'((0.5 . 0.1) (0.7 . -0.1) (-0.6 . 0.2) (-0.2 . 0.5)) Slur g'4^( f' a' e') \bar "||" |
  \shape #'((0.5 . -0.0) (0.7 . -0.2) (-0.5 . 0.1) (-0.1 . 0.4)) Slur a'4^( g' bes' f') \bar "||" |
  \shape #'((0.5 . -0.1) (0.7 . -0.2) (-0.5 . -0.0) (-0.1 . 0.4)) Slur g'4^( e' a' f') \bar "||" |
  \shape #'((0.6 . -0.1) (0.8 . 0.1) (0.1 . -0.1) (0.0 . 0.4)) Slur a'4^( f' bes' g') \bar "||" |
  \shape #'((0.9 . 0.0) (1.0 . -0.2) (0.6 . -0.7) (-0.1 . -0.2)) Slur a'4^( e' f' g') \bar "||" |
  \shape #'((0.2 . -0.0) (0.6 . 0.2) (0.7 . -0.4) (0.2 . 0.1)) Slur bes'4^( f' g' a') \bar "||" |
  \shape #'((0.3 . -0.3) (0.0 . -0.4) (0.0 . -0.3) (-0.1 . -0.0)) Slur a'4^( f' e' g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.16)) \euterpes-bars "19.02 30.42 42.22 53.96 65.41 78.11 89.91 101.54 112.99" \euterpes-places "9.26 11.74 14.22 16.71 | 21.05 23.59 26.02 28.45 | 32.85 35.28 37.65 40.24 | 44.42 46.96 49.5 51.92 | 55.99 58.36 60.84 63.5 | 67.9 70.44 73.09 75.69 | 79.98 82.4 85.11 87.71 | 92 94.37 96.91 99.5 | 103.74 106.05 108.37 110.74"
  \shape #'((0.3 . -0.0) (0.5 . -0.2) (-0.7 . -0.1) (-0.2 . 0.0)) Slur bes'4^( g' f' a') \bar "||" |
  \shape #'((0.3 . -0.2) (0.4 . -0.3) (-0.7 . 0.1) (-0.2 . 0.2)) Slur a'4^( g' e' f') \bar "||" |
  \shape #'((0.5 . -0.2) (0.6 . -0.2) (0.0 . -0.2) (0.0 . 0.1)) Slur bes'4^( a' f' g') \bar "||" |
  \shape #'((0.4 . -0.4) (0.5 . -0.5) (-0.7 . -0.1) (-0.1 . 0.0)) Slur a'4^( e' g' f') \bar "||" |
  \shape #'((0.4 . -0.1) (0.5 . -0.3) (-0.7 . 0.0) (-0.2 . 0.2)) Slur bes'4^( f' a' g') \bar "||" |
  \shape #'((0.8 . -0.3) (0.8 . -0.3) (-0.1 . 0.0) (-0.1 . 0.6)) Slur a'4^( f' g' e') \bar "||" |
  \shape #'((0.8 . -0.2) (0.7 . -0.2) (0.3 . -0.3) (-0.2 . 0.4)) Slur bes'4^( g' a' f') \bar "||" |
  \shape #'((0.7 . -0.4) (0.7 . -0.6) (-0.1 . -0.2) (-0.0 . 0.1)) Slur a'4^( g' f' e') \bar "||" |
  \shape #'((0.2 . -0.3) (0.3 . -0.1) (0.5 . -0.3) (0.2 . 0.1)) Slur bes'4^( a' g' f') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.84)) \euterpes-bars "30.2 50.06 70.16 91.55 112.54" \euterpes-places "11.85 14.22 16.54 18.85 21.11 23.42 25.74 28.05 | 32.4 34.6 36.8 39.17 41.43 43.68 45.77 47.97 | 52.6 54.75 56.95 59.43 61.75 63.83 66.09 68.12 | 72.75 75.23 77.49 79.58 82.06 84.49 86.92 89.4 | 93.92 96.06 98.71 101.03 103.45 105.83 108.08 110.51"
  \once \override Staff.TimeSignature.extra-offset = #'(0.7 . 0) \time 4/4 \shape #'((0.8 . 0.3) (2.7 . -0.2) (-0.7 . -1.0) (-0.6 . -0.2)) Slur e'8_\tweak extra-offset #'(-0.2 . -0.2) \tenuto^\tweak extra-offset #'(0.1 . -0.3) \open^( f'_\tweak extra-offset #'(-0.3 . -1) \tenuto g'_\tweak extra-offset #'(-0.2 . -0.2) \tenuto a'_\tweak extra-offset #'(-0.3 . -0) \tenuto \once \override Beam.positions = #'(-1.1 . -0.1) f'_\tweak extra-offset #'(-0.1 . -0.2) \tenuto g'_\tweak extra-offset #'(-0.2 . -0.2) \tenuto a'_\tweak extra-offset #'(-0.2 . 0) \tenuto bes'_\tweak extra-offset #'(-0.3 . -0) \tenuto) \bar "||" |
  \once \override Beam.positions = #'(-1.3 . -0.3) \shape #'((-0.1 . -0.3) (-1.6 . -1.1) (-2.0 . 0.8) (-0.1 . 0.0)) Slur f'8^( g' bes' a' \once \override Beam.positions = #'(-1.3 . -1.1) e' f' a' g') \bar "||" |
  \once \override Beam.positions = #'(-1.4 . -1.0) \shape #'((-0.0 . 0.2) (2.0 . 0.3) (0.5 . -1.1) (-0.3 . -0.2)) Slur e'8^( g' f' a' f' a' g' bes') \bar "||" |
  \once \override Beam.positions = #'(-1.1 . -1.1) \shape #'((0.1 . 0.1) (-0.3 . -0.9) (-2.0 . -0.0) (-0.0 . -0.3)) Slur g'8^( a' f' bes' \once \override Beam.positions = #'(-1.8 . -1.9) f' g' e' a') \bar "||" |
  \shape #'((-0.3 . -0.3) (-0.6 . -0.9) (-0.9 . -0.1) (-0.2 . -0.3)) Slur e'8^( a' f' g' f' bes' g' a') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.49)) \euterpes-bars "29.12 49.72 70.72 91.43 112.82" \euterpes-places "9.65 12.19 14.56 17.1 19.64 22.12 24.5 27.03 | 31.49 33.81 36.12 38.38 40.69 43.01 45.72 47.86 | 52.09 54.46 56.78 58.98 61.46 63.66 66.09 68.52 | 72.69 75.01 77.32 79.52 81.84 84.43 86.58 89.01 | 93.8 96.23 98.26 100.8 103.29 105.77 107.97 110.34"
  \shape #'((-0.0 . -0.1) (2.3 . -0.0) (0.4 . -0.7) (-0.1 . -0.1)) Slur g'8^( f' a' bes' \once \override Beam.positions = #'(-1.8 . -1.8) f' e' g' a') \bar "||" |
  \once \override Beam.positions = #'(-0.9 . -1.3) \shape #'((0.2 . -0.0) (-0.2 . -0.8) (-1.7 . 0.6) (0.3 . 0.0)) Slur g'8^( a' f' e' a' bes' g' f') \bar "||" |
  \shape #'((0.0 . -0.1) (0.7 . -0.6) (-0.6 . 0.2) (0.2 . -0.3)) Slur a'8^( g' bes' f' \once \override Beam.positions = #'(-1.1 . -1.3) g' f' a' e') \bar "||" |
  \once \override Beam.positions = #'(-1.8 . -1.8) \shape #'((-0.1 . -0.0) (-0.6 . -1.0) (-2.1 . -0.0) (-0.0 . 0.0)) Slur a'8^( g' e' f' bes' a' f' g') \bar "||" |
  \shape #'((0.3 . 0.2) (-0.4 . -1.1) (-1.1 . 0.2) (-0.3 . -0.2)) Slur bes'8^( f' a' g' \once \override Beam.positions = #'(-1.9 . -1.8) a' e' g' f') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.29)) \euterpes-bars "29.29 51.25 82.12 112.99" \euterpes-places "9.76 12.19 14.56 16.93 19.53 21.84 24.16 26.92 | 31.66 34.15 36.52 38.83 41.31 43.8 46.22 48.65 | 53.56 55.48 57.17 59.15 60.73 62.65 64.29 66.32 68.01 69.82 71.62 73.71 75.18 77.04 78.85 80.94 | 84.15 85.96 87.65 89.51 91.21 93.13 94.76 96.91 98.6 100.29 102.1 103.79 105.77 107.58 109.32 111.3"
  \once \override Beam.positions = #'(-1.0 . -1.2) \shape #'((0.1 . -0.2) (0.8 . -0.7) (-0.6 . 0.5) (0.5 . 0.2)) Slur a'8^( f' g' e' bes' g' a' f') \bar "||" |
  \shape #'((-0.0 . -0.0) (1.9 . -0.9) (-1.1 . -0.2) (-0.0 . -0.0)) Slur bes'8^( a' g' f' \once \override Beam.positions = #'(-0.7 . -1.3) a' g' f' e') \bar "||" |
  \once \override Beam.positions = #'(-1.3 . 0.1) \shape #'((-0.0 . 0.1) (0.4 . 0.7) (-0.4 . 0.8) (-0.1 . -0.0)) Slur f'16^( g' a' bes' \once \override Beam.positions = #'(-1.2 . -0.3) f' g' bes' a' \once \override Beam.positions = #'(-1.9 . -0.5) e' f' g' a' e' f' a' g') \bar "||" |
  \shape #'((-0.3 . -0.5) (-2.7 . -0.4) (1.3 . 0.1) (0.1 . -0.4)) Slur f'16^( bes' a' g' \once \override Beam.positions = #'(-1.2 . -0.8) f' a' g' bes' \once \override Beam.positions = #'(-2.0 . -1.6) e' a' g' f' \once \override Beam.positions = #'(-2.1 . -1.8) e' g' f' a') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.04)) \euterpes-bars "42.16 76.87 112.77" \euterpes-places "9.93 11.91 13.77 15.97 18.06 20.15 21.9 24.27 26.19 28.33 30.31 32.4 34.54 36.69 38.61 40.81 | 44.7 46.85 48.71 50.68 52.83 55.2 57 58.98 60.96 63.38 65.3 67.33 69.25 71.4 73.32 75.29 | 79.3 81.44 83.48 85.62 87.6 89.85 91.94 94.09 96.12 98.15 100.24 102.33 104.47 106.9 108.99 111.19"
  \shape #'((-0.1 . -0.3) (-2.5 . -0.6) (-0.8 . 1.6) (-0.0 . -0.3)) Slur f'16^( a' bes' g' f' bes' g' a' \once \override Beam.positions = #'(-2.1 . -1.1) e' g' a' f' \once \override Beam.positions = #'(-2.0 . -0.9) e' a' f' g') \bar "||" |
  \once \override Beam.positions = #'(-1.1 . -1.1) \shape #'((0.1 . 0.2) (-1.0 . -0.8) (-2.8 . 0.8) (-0.0 . -0.2)) Slur g'16^( a' f' bes' g' bes' f' a' \once \override Beam.positions = #'(-1.8 . -1.8) f' g' e' a' \once \override Beam.positions = #'(-1.9 . -1.8) f' a' e' g') \bar "||" |
  \shape #'((-0.2 . -0.2) (-3.5 . -0.8) (0.9 . 0.3) (-0.2 . -0.8)) Slur g'16^( bes' a' f' \once \override Beam.positions = #'(-1.1 . -1.1) g' f' bes' a' \once \override Beam.positions = #'(-1.8 . -1.8) f' a' g' e' \once \override Beam.positions = #'(-1.9 . -1.9) f' e' a' g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.83)) \euterpes-bars "41.99 76.7 112.6" \euterpes-places "9.76 11.97 13.88 15.97 18 19.92 21.67 23.87 26.13 28.11 30.14 32.28 34.32 36.46 38.44 40.41 | 44.42 46.62 48.54 50.63 52.49 54.8 56.84 58.87 60.84 62.99 65.08 67.05 69.08 71.34 73.15 75.18 | 79.07 81.33 83.25 85.51 87.37 89.57 91.66 93.8 95.95 98.21 100.07 102.21 104.25 106.67 108.7 111.02"
  \shape #'((-0.1 . -0.1) (-1.3 . -0.5) (1.5 . 0.6) (0.4 . 0.4)) Slur a'16^( g' f' bes' g' a' bes' f' \once \override Beam.positions = #'(-1.7 . -1.8) g' f' e' a' \once \override Beam.positions = #'(-1.9 . -1.9) f' g' a' e') \bar "||" |
  \shape #'((0.0 . -0.1) (0.6 . -0.8) (-0.9 . 0.8) (-0.1 . -0.5)) Slur a'16^( f' g' bes' \once \override Beam.positions = #'(-0.7 . -1.0) a' bes' g' f' \once \override Beam.positions = #'(-1.9 . -1.9) g' e' f' a' g' a' f' e') \bar "||" |
  \shape #'((0.2 . -0.1) (-2.2 . -1.3) (-1.4 . 0.4) (-0.7 . -0.2)) Slur a'16^( bes' f' g' bes' g' f' a' \once \override Beam.positions = #'(-1.8 . -1.8) g' a' e' f' \once \override Beam.positions = #'(-1.9 . -1.9) a' f' e' g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.08)) \euterpes-bars "40.13 72.58 104.08 112.15" \euterpes-places "9.71 11.46 13.66 15.58 17.27 19.19 20.88 22.91 24.95 26.98 28.84 30.76 32.57 34.48 36.46 38.55 | 42.33 44.42 46.11 47.97 49.84 51.64 53.62 55.71 57.63 59.71 61.58 63.38 65.3 67.16 68.97 71.06 | 74.84 76.76 78.56 80.43 82.12 83.87 85.79 87.6 89.4 91.32 93.24 94.88 96.85 98.77 100.75 102.66 | 108.87"
  \shape #'((0.2 . -0.2) (-1.1 . -1.1) (-0.8 . -0.3) (-0.3 . -0.1)) Slur bes'16^( f' g' a' g' f' a' bes' \once \override Beam.positions = #'(-1.8 . -1.9) a' e' f' g' \once \override Beam.positions = #'(-1.9 . -1.9) f' e' g' a') \bar "||" |
  \shape #'((0.3 . -0.0) (-3.0 . -1.3) (-2.6 . 1.1) (0.0 . -0.1)) Slur bes'16^( a' f' g' \once \override Beam.positions = #'(-0.9 . -1.0) bes' g' a' f' \once \override Beam.positions = #'(-1.8 . -1.9) a' g' e' f' \once \override Beam.positions = #'(-1.9 . -1.9) a' f' g' e') \bar "||" |
  \shape #'((0.2 . -0.2) (0.4 . -0.8) (-0.6 . 0.8) (-0.1 . 0.2)) Slur a'16^( g' bes' f' \once \override Beam.positions = #'(-0.2 . -1.2) bes' a' g' f' \once \override Beam.positions = #'(-1.6 . -1.9) g' f' a' e' a' g' f' e') \bar "||" |
  f'1 \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 202.78\mm \context { \Score \omit BarNumber } }
}
