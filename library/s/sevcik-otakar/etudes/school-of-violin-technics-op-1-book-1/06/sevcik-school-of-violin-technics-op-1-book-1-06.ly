\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 6 (G. Schirmer, 1905), pages 8 to 9 of the scan.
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
  left-margin = 16.03\mm
  right-margin = 11.81\mm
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
  \translate #'(55.18 . -10.17) \fontsize #3.02 "6."
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.90)) \euterpes-bars "33.05 70.19" \euterpes-places "10.18 13.84 17.42 19.79 22.87 25.38 27.82 30.4 | 36.35 39.57 42.73 45.09 47.53 49.75 51.62 53.77 55.56 57.28 59.07 61.3 62.8 64.67 66.6 68.61"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(0.3 . 0) \time 4/4 \once \override Beam.positions = #'(-1.2 . 0.1) \shape #'((-0.2 . 0.1) (-0.2 . -0.5) (0.5 . 0.1) (0.2 . 0.3)) Slur fis'8_\tweak extra-offset #'(-0.4 . -0.1) \tenuto^( gis'_\tweak extra-offset #'(-0.5 . -0.1) \tenuto ais'_\tweak extra-offset #'(-0.4 . -0.2) \tenuto b'_\tweak extra-offset #'(-0.3 . -1) \tenuto \once \override Beam.positions = #'(-1.2 . 0.1) fis'_\tweak extra-offset #'(-0.2 . -0) \tenuto gis'_\tweak extra-offset #'(-0.4 . -0) \tenuto ais'_\tweak extra-offset #'(-0.4 . -0.2) \tenuto b'_\tweak extra-offset #'(-0.4 . -1.1) \tenuto) \bar "||" |
  \once \override Beam.positions = #'(-1.2 . -0.1) \shape #'((0.1 . 0.2) (-0.9 . -0.1) (-1.1 . 1.0) (-0.4 . 0.0)) Slur fis'16_\tweak extra-offset #'(-0.5 . 0) \tenuto^( gis'_\tweak extra-offset #'(-0.3 . -0) \tenuto ais'_\tweak extra-offset #'(-0.4 . -0) \tenuto b'_\tweak extra-offset #'(-0.5 . 0) \tenuto \once \override Beam.positions = #'(-1.3 . -0.0) fis'_\tweak extra-offset #'(-0.4 . -0.1) \tenuto gis'_\tweak extra-offset #'(-0.3 . -0) \tenuto ais'_\tweak extra-offset #'(-0.3 . -0.1) \tenuto b'_\tweak extra-offset #'(-0.6 . 0) \tenuto \once \override Beam.positions = #'(-1.3 . -0.1) fis'_\tweak extra-offset #'(-0.4 . -0.1) \tenuto gis'_\tweak extra-offset #'(-0.6 . -0.1) \tenuto ais'_\tweak extra-offset #'(-0.4 . -0.2) \tenuto b'_\tweak extra-offset #'(-0.5 . 0) \tenuto \once \override Beam.positions = #'(-1.2 . -0.0) fis'_\tweak extra-offset #'(-0.3 . -0) \tenuto gis'_\tweak extra-offset #'(-0.6 . -0.2) \tenuto ais'_\tweak extra-offset #'(-0.5 . -0.1) \tenuto b'_\tweak extra-offset #'(-0.8 . -0) \tenuto) \bar "||" |
  }
  \layout { indent = 49.53\mm short-indent = 49.53\mm line-width = 191.59\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.71)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.17)) \euterpes-bars "20.55 35.09 47.66 59.99 73.41 86.71 99.16 111.61" \euterpes-places "9.79 12.96 16.3 18.62 | 25.47 28.36 31.24 33.34 | 38.2 41.43 43.52 45.79 | 50.66 52.92 56.09 58.3 | 62.82 66.05 68.09 71.54 | 76.24 79.41 81.56 85.01 | 89.6 92.82 95.03 97.35 | 102.16 104.65 106.69 109.91"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \repeat volta 2 { \shape #'((0.1 . 0.0) (1.1 . -0.4) (-0.9 . -0.3) (0.3 . -0.1)) Slur fis'4^( gis' ais' b') |
  }
  \shape #'((-0.2 . 0.1) (0.7 . 0.4) (-0.4 . -0.1) (-0.2 . 0.1)) Slur fis'4^( gis' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) a'! b') \bar "||" |
  \shape #'((-0.1 . 0.1) (0.6 . 0.5) (-0.5 . -0.1) (-0.3 . 0.4)) Slur fis'4^( \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! a' b') \bar "||" |
  \shape #'((-0.3 . -0.1) (0.5 . 0.5) (0.1 . -0.4) (-0.2 . 0.0)) Slur fis'4^( g' ais' b') \bar "||" |
  \shape #'((0.3 . -0.3) (0.4 . -0.7) (-0.2 . 0.1) (0.4 . 0.1)) Slur fis'4^( gis' b' ais') \bar "||" |
  \shape #'((-0.1 . 0.4) (0.9 . 0.3) (-0.3 . 0.2) (0.3 . -0.2)) Slur fis'4^( gis' b' a'!) \bar "||" |
  \shape #'((0.1 . 0.3) (0.8 . 0.4) (-0.3 . 0.1) (-0.0 . 0.3)) Slur fis'4^( \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! b' a') \bar "||" |
  \shape #'((0.0 . 0.1) (-0.0 . 0.0) (-0.5 . 0.2) (-0.1 . 0.3)) Slur fis'4^( g' b' ais') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.60)) \euterpes-bars "18.62 32.6 45.39 58.18 72.16 85.8 98.42 111.39" \euterpes-places "6.79 9.34 12.9 16.47 | 21.73 24 27.05 30.39 | 35.71 37.86 40.18 43.47 | 48.56 50.83 53.94 56.26 | 61.07 64.18 67.64 70.07 | 75.11 77.94 81.22 83.48 | 88.52 91.07 94.29 96.61 | 101.25 104.82 107.03 109.4"
  \shape #'((0.1 . 0.3) (0.1 . 0.0) (-0.6 . 0.7) (0.2 . 0.2)) Slur fis'4^( b' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) ais' gis') \bar "||" |
  \shape #'((-0.3 . 0.1) (-0.2 . -0.1) (0.1 . 0.3) (0.1 . 0.1)) Slur fis'4^( b' a'! gis') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.06) \shape #'((-0.4 . 0.1) (0.1 . 0.3) (-0.4 . -0.1) (-0.5 . 0.4)) Slur fis'4^( b' a' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g'!) \bar "||" |
  \shape #'((0.0 . 0.3) (0.5 . 0.2) (-0.7 . 0.1) (-0.3 . 0.6)) Slur fis'4^( b' ais' g') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.2 . 0.2) (0.8 . 0.2) (-0.4 . -0.2) (0.1 . -0.1)) Slur fis'4^( ais' gis' b') \bar "||" |
  \shape #'((0.2 . 0.0) (0.8 . 0.2) (-0.2 . -0.4) (-0.7 . 0.0)) Slur fis'4^( a'! gis' b') \bar "||" |
  \shape #'((0.4 . 0.4) (1.1 . 0.2) (-0.4 . -0.3) (-0.4 . -0.0)) Slur fis'4^( a' g'! b') \bar "||" |
  \shape #'((0.7 . 0.9) (1.3 . 0.6) (-0.3 . -0.2) (-0.2 . 0.0)) Slur fis'4^( ais' g' b') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.16)) \euterpes-bars "18.17 31.41 43.41 55.24 67.92 80.43 92.37 104.37 111.61" \euterpes-places "7.07 10.58 12.85 16.3 | 21.28 24.68 26.77 29.88 | 34.47 36.56 38.77 41.83 | 46.35 49.24 51.33 53.37 | 58.07 60.16 63.05 66.22 | 70.92 72.96 75.73 78.45 | 83.2 85.35 88.41 90.44 | 95.26 97.29 99.5 102.5 | 108.1"
  \shape #'((-0.0 . -0.3) (0.9 . -0.2) (0.3 . -0.3) (0.3 . -0.4)) Slur fis'4^( ais' b' gis') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((0.3 . 0.0) (0.8 . 0.0) (-0.8 . -0.4) (-0.5 . 0.1)) Slur fis'4^( \once \override Accidental.extra-offset = #'(-0.28 . 0.17) a'! b' gis') \bar "||" |
  \shape #'((-0.6 . 0.3) (-0.0 . 0.5) (0.0 . -0.1) (-0.7 . 0.5)) Slur fis'4^( a' b' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) g'!) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.6 . 0.2) (0.1 . 0.2) (-0.5 . -0.1) (0.0 . 0.1)) Slur fis'4^( ais' b' g') \bar "||" |
  \shape #'((0.1 . -0.2) (0.5 . -0.1) (-1.0 . -0.1) (-0.7 . 0.5)) Slur fis'4^( b' gis' ais') \bar "||" |
  \shape #'((-0.2 . 0.3) (0.3 . 0.3) (-0.7 . 0.1) (-0.4 . 0.5)) Slur fis'4^( b' gis' a'!) \bar "||" |
  \shape #'((-0.2 . 0.3) (0.4 . 0.5) (0.1 . -0.1) (-0.1 . 0.4)) Slur fis'4^( b' g'! a') \bar "||" |
  \shape #'((-0.4 . 0.1) (0.3 . 0.3) (0.1 . -0.2) (-0.1 . 0.1)) Slur fis'4^( b' g' ais') \bar "||" |
  b'1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.68)) \euterpes-bars "18.68 32.54 45.62 58.35 72.39 86.26 98.99 111.56" \euterpes-places "7.07 10.02 13.02 16.53 | 21.62 24.34 27 30.39 | 35.43 38.09 40.86 43.24 | 48.11 50.66 52.92 56.43 | 61.41 64.13 67.81 70.24 | 75.33 78.16 81.56 83.88 | 88.75 91.63 94.41 97.07 | 101.54 104.08 107.31 109.57"
  \shape #'((0.0 . 0.2) (0.2 . 0.1) (0.4 . 0.8) (0.4 . 0.6)) Slur cis'4^( b e'^\tweak extra-offset #'(-0.1 . -1.1) -4 dis') \bar "||" |
  \shape #'((1.1 . 0.9) (1.4 . 0.3) (0.0 . -0.3) (-0.5 . 0.2)) Slur cis'4^( b e' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d'!) \bar "||" |
  \shape #'((0.2 . 0.4) (0.2 . 0.3) (-0.4 . 0.0) (-0.1 . 0.2)) Slur c'!4^( b e' d') \bar "||" |
  \shape #'((-0.1 . -0.1) (0.5 . 0.1) (-0.3 . -0.2) (-0.6 . -0.1)) Slur c'4^( b e' dis') \bar "||" |
  \shape #'((0.6 . 0.2) (1.2 . 0.0) (-0.6 . -0.2) (-0.4 . -0.0)) Slur cis'4^( b dis' e') \bar "||" |
  \shape #'((0.3 . 0.0) (0.9 . 0.2) (0.1 . -0.4) (-0.3 . -0.4)) Slur cis'4^( b \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d'! e') \bar "||" |
  \shape #'((1.1 . 0.8) (1.5 . 0.2) (-0.2 . -0.3) (-0.2 . -0.0)) Slur c'4^( b d' e') \bar "||" |
  \shape #'((0.7 . 0.6) (0.7 . 0.2) (-0.2 . -0.2) (-0.0 . -0.1)) Slur c'4^( b dis' e') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.92)) \euterpes-bars "18.73 32.03 45.51 58.58 71.82 84.95 98.14 111.67" \euterpes-places "7.24 11.21 13.75 16.58 | 22.02 25.24 27.45 30.05 | 35.03 37.81 40.47 43.24 | 47.77 51.62 54.22 56.77 | 61.58 65.2 67.58 70.13 | 74.82 78.16 80.65 83.03 | 87.84 90.84 93.61 96.16 | 100.41 104.08 106.8 109.4"
  \once \override Accidental.extra-offset = #'(-0.23 . -0.11) \shape #'((-0.1 . -0.0) (0.8 . -0.4) (0.1 . -0.5) (-0.0 . -0.2)) Slur cis'4^( dis' b e') \bar "||" |
  \shape #'((-0.4 . 0.0) (-0.3 . -0.2) (-0.8 . -0.1) (-0.4 . -0.2)) Slur cis'4^( d'! b e') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.2 . 0.2) (-0.2 . -0.2) (-0.8 . -0.1) (-0.5 . -0.4)) Slur c'!4^( d' b e') \bar "||" |
  \shape #'((1.1 . 0.7) (1.5 . 0.2) (-0.6 . -0.4) (-0.7 . 0.0)) Slur c'4^( dis' b e') \bar "||" |
  \shape #'((-0.3 . -0.3) (0.4 . -1.0) (-1.5 . 0.3) (-0.0 . -0.1)) Slur cis'4^( dis' e' b) \bar "||" |
  \shape #'((0.6 . 0.3) (0.8 . -0.2) (-0.8 . 0.1) (-0.5 . 0.4)) Slur cis'4^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d'! e' b) \bar "||" |
  % facsimile only: begin
  \once \override Accidental.extra-offset = #'(-0.23 . 0.06) \shape #'((1.0 . 0.6) (1.2 . 0.3) (0.3 . -0.1) (-0.5 . 0.4)) Slur c'!4^( d' e' c') \bar "||" |
  % facsimile only: end
  %{ optimized only:
  \once \override Accidental.extra-offset = #'(-0.23 . 0.06) \shape #'((1.0 . 0.6) (1.2 . 0.3) (0.3 . -0.1) (-0.5 . 0.4)) Slur c'!4^( d' e' b) \bar "||" |
  %}
  \shape #'((-0.0 . -0.2) (0.6 . -1.0) (-1.5 . 0.4) (-0.0 . -0.3)) Slur c'4^( dis' e' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.32)) \euterpes-bars "17.83 30.11 42.51 54.67 66.73 79.29 91.52 104.08 111.67" \euterpes-places "7.19 9.96 13.64 15.96 | 20.77 23.15 26.21 28.24 | 33.05 35.77 38.43 40.64 | 44.77 47.26 50.66 52.92 | 57.39 59.82 61.86 65.09 | 69.56 71.99 74.37 77.71 | 82.12 84.44 86.94 89.48 | 93.78 96.44 98.76 102.27 | 108.1"
  \shape #'((0.7 . 0.5) (0.3 . 0.4) (-0.6 . 0.3) (-0.9 . 1.0)) Slur cis'4^( e' dis' b) \bar "||" |
  \shape #'((-0.2 . 0.7) (0.2 . 0.5) (-0.7 . 0.6) (-0.1 . 0.6)) Slur cis'4^( e' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'! b) \bar "||" |
  \shape #'((0.5 . 0.7) (0.9 . 0.5) (-0.1 . 0.3) (0.4 . 0.4)) Slur c'!4^( e' d' b) \bar "||" |
  \shape #'((0.1 . 0.1) (0.4 . 0.3) (-0.5 . 0.5) (-0.6 . 0.9)) Slur c'4^( e' dis' b) \bar "||" |
  \shape #'((-0.0 . 0.4) (0.5 . -0.1) (-1.9 . 0.4) (-0.3 . 0.5)) Slur cis'4^( e' b dis') \bar "||" |
  \shape #'((0.2 . 0.0) (0.8 . -0.0) (-0.0 . -0.2) (-0.3 . -0.1)) Slur cis'4^( e' b d'!) \bar "||" |
  \shape #'((-0.5 . 0.4) (-0.4 . -0.5) (-2.0 . 0.6) (-0.1 . 0.1)) Slur c'!4^( e' b d') \bar "||" |
  \shape #'((0.7 . 0.2) (1.2 . 0.0) (-0.5 . -0.2) (-0.2 . 0.0)) Slur c'4^( e' b dis') \bar "||" |
  e'1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.91)) \euterpes-bars "18.45 31.92 45.17 58.41 71.6 85.01 98.09 111.67" \euterpes-places "7.41 9.96 13.53 16.07 | 21.45 24.28 27.73 30.17 | 34.36 37.07 40.58 43.01 | 48.34 51 53.71 56.43 | 61.52 64.98 67.52 69.84 | 74.77 78.22 80.48 82.92 | 87.33 90.84 93.5 95.93 | 101.25 103.97 106.57 109.12"
  \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((0.4 . -0.2) (0.5 . 0.4) (-0.2 . 0.9) (0.2 . 0.1)) Slur gis4_( a fis e) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . 0.00) \shape #'((0.5 . -0.6) (0.9 . 0.0) (-1.0 . 0.3) (-0.9 . 0.1)) Slur g!4_( a fis e) \bar "||" |
  \shape #'((0.6 . -0.4) (0.5 . 0.2) (-0.6 . 0.0) (-0.4 . 0.2)) Slur g4_( a f! e) \bar "||" |
  \shape #'((0.2 . -0.2) (0.9 . -0.0) (-0.4 . 0.3) (-0.2 . 0.3)) Slur gis4_( a f e) \bar "||" |
  \shape #'((0.1 . -0.5) (0.5 . -0.2) (-0.9 . -0.4) (-0.4 . -0.5)) Slur gis4_( fis e a) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.34 . -0.06) \shape #'((-0.0 . -0.2) (0.4 . 0.0) (-0.9 . -0.3) (-0.4 . -0.4)) Slur g!4_( fis e a) \bar "||" |
  \shape #'((0.2 . -0.3) (-0.1 . 0.2) (-1.2 . -0.3) (-0.8 . -0.3)) Slur g4_( f! e a) \bar "||" |
  \shape #'((0.1 . -0.6) (-0.0 . -0.1) (-0.6 . -0.6) (-0.1 . -0.1)) Slur gis4_( f e a) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.42)) \euterpes-bars "18.68 32.09 45.39 58.64 71.88 85.18 98.31 111.84" \euterpes-places "7.53 11.38 13.98 16.7 | 21.45 25.24 27.73 30.22 | 34.53 37.75 40.41 43.18 | 48.62 51.28 53.88 56.71 | 61.69 64.13 67.64 69.9 | 74.88 77.37 80.88 83.2 | 87.61 90.1 93.61 96.16 | 101.31 103.91 106.63 109.74"
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((0.1 . -0.2) (0.2 . 0.3) (-0.5 . 0.9) (0.0 . 0.2)) Slur gis4_( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) fis a e) \bar "||" |
  \shape #'((0.0 . 0.1) (-0.5 . 0.4) (-0.4 . 0.5) (0.1 . 0.1)) Slur g!4_( fis a e) \bar "||" |
  \shape #'((-0.0 . 0.1) (0.9 . -0.3) (1.4 . 1.2) (0.1 . 0.2)) Slur g4_( \once \override Accidental.extra-offset = #'(-0.23 . 0.06) f! a e) \bar "||" |
  \shape #'((-0.2 . 0.1) (-0.6 . 0.3) (-0.4 . 0.6) (0.2 . 0.3)) Slur gis4_( f a e) \bar "||" |
  \shape #'((-0.4 . -0.1) (0.2 . -0.7) (1.1 . 0.7) (0.2 . -0.1)) Slur gis4_( e fis a) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.4 . -0.1) (0.2 . -0.4) (-0.8 . 0.2) (0.1 . -0.5)) Slur g!4_( e fis a) \bar "||" |
  \shape #'((-0.3 . -0.2) (0.3 . -0.5) (-0.2 . 0.0) (-0.0 . -0.5)) Slur g4_( e f! a) \bar "||" |
  \shape #'((1.2 . -1.0) (1.2 . 0.0) (-0.1 . 0.2) (-0.4 . -0.7)) Slur gis4_( e f a) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.79)) \euterpes-bars "17.94 30.39 42.39 54.84 66.9 79.29 91.52 103.8 111.84" \euterpes-places "7.3 9.73 12.56 15.85 | 20.77 23.04 25.13 28.3 | 32.71 35.09 37.24 40.41 | 45.39 47.83 50.09 52.75 | 57.73 59.94 62.09 65.03 | 69.79 71.77 74.14 77.26 | 81.5 83.88 86.2 89.65 | 94.63 96.95 99.27 101.76 | 108.1"
  \shape #'((0.6 . -0.1) (0.9 . 0.3) (-0.8 . 0.1) (-0.6 . -0.2)) Slur gis4_( a e fis) \bar "||" |
  \shape #'((-0.8 . 0.4) (0.0 . -0.4) (0.1 . 0.1) (0.1 . -0.1)) Slur g!4_( a e fis) \bar "||" |
  \shape #'((-0.3 . 0.2) (-0.2 . 0.1) (-0.5 . -0.2) (0.0 . -0.2)) Slur g4_( a e f!) \bar "||" |
  \shape #'((-0.2 . -0.2) (0.5 . -0.1) (-0.4 . -0.0) (0.1 . -0.2)) Slur gis4_( a e f) \bar "||" |
  \shape #'((-0.0 . -0.1) (0.7 . -0.2) (-0.1 . -0.1) (0.4 . -0.2)) Slur gis4_( e a fis) \bar "||" |
  \shape #'((-0.0 . -0.1) (0.6 . -0.1) (-0.3 . 0.2) (0.2 . -0.0)) Slur g!4_( e a fis) \bar "||" |
  \shape #'((0.5 . -0.3) (1.0 . -0.3) (0.2 . 0.1) (-0.0 . -0.1)) Slur g4_( e a f!) \bar "||" |
  \shape #'((-0.2 . -0.1) (0.4 . -0.1) (-0.3 . -0.1) (0.2 . -0.2)) Slur gis4_( e a f) \bar "||" |
  a1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.26)) \euterpes-bars "18.62 32.15 45.28 58.64 71.77 85.07 98.09 111.84" \euterpes-places "7.47 10.3 13.19 16.81 | 20.88 23.43 26.37 29.77 | 34.47 37.02 40.64 43.24 | 47.83 50.09 53.26 56.49 | 60.73 62.99 66.45 69.84 | 73.97 76.63 80.54 83.09 | 87.16 89.6 92.54 95.93 | 100.58 103.07 106.74 109.97"
  \shape #'((0.8 . -0.5) (1.2 . -0.2) (-0.9 . -0.4) (-0.6 . -0.5)) Slur d4_\tweak extra-offset #'(-0.1 . 0.7) -4_( a, b, cis) \bar "||" |
  \shape #'((-0.2 . 0.1) (-0.2 . 0.0) (-0.9 . -0.4) (-0.4 . -0.1)) Slur d4_( a, b, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) c!) \bar "||" |
  \shape #'((-0.2 . 0.3) (-0.3 . -0.2) (-0.3 . -0.4) (-0.4 . -0.4)) Slur d4_( a, \once \override Accidental.extra-offset = #'(-0.23 . -0.17) bes, c) \bar "||" |
  \shape #'((-0.3 . 0.1) (0.4 . -0.4) (-0.9 . -0.6) (-0.1 . -0.4)) Slur d4_( a, \once \override Accidental.extra-offset = #'(-0.11 . -0.23) bes, cis) \bar "||" |
  \shape #'((-0.1 . 0.7) (0.6 . 0.0) (-0.1 . 0.6) (-0.1 . -0.3)) Slur d4_( a, \once \override Accidental.extra-offset = #'(-0.23 . -0.11) cis \once \override Accidental.extra-offset = #'(-0.23 . -0.23) b,!) \bar "||" |
  \shape #'((-0.2 . 0.3) (-0.1 . 0.2) (-0.8 . 0.3) (-0.1 . -0.1)) Slur d4_( a, \once \override Accidental.extra-offset = #'(-0.34 . 0.00) c! b,) \bar "||" |
  \shape #'((-0.6 . -0.0) (-1.0 . 0.2) (-0.1 . 0.2) (-0.1 . -0.0)) Slur d4_( a, c bes,) \bar "||" |
  \shape #'((-0.2 . 0.4) (-0.0 . -0.3) (0.6 . 0.5) (-0.2 . -0.2)) Slur d4_( a, \once \override Accidental.extra-offset = #'(-0.23 . 0.00) cis bes,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.96)) \euterpes-bars "18.62 31.92 45.22 58.47 71.6 84.95 97.97 111.61" \euterpes-places "7.36 10.81 13.13 16.7 | 20.88 24.39 26.94 29.54 | 34.41 37.19 39.56 43.18 | 47.54 50.94 53.15 56.54 | 61.01 64.01 67.35 69.62 | 73.58 76.52 80.03 82.58 | 87.05 90.56 93.22 95.59 | 100.24 103.41 106.91 109.29"
  \shape #'((-0.2 . 0.5) (-0.7 . 0.3) (-0.7 . 0.2) (0.0 . -0.1)) Slur d4_( cis a, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) b,!) \bar "||" |
  \shape #'((-0.1 . -0.2) (-0.5 . -0.1) (-0.4 . -0.2) (0.1 . 0.0)) Slur d4_( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) c! a, b,) \bar "||" |
  \shape #'((0.4 . -0.4) (0.3 . 0.1) (-0.9 . -0.0) (-0.8 . -0.2)) Slur d4_( c a, \once \override Accidental.extra-offset = #'(-0.23 . -0.17) bes,) \bar "||" |
  \shape #'((0.6 . -0.5) (1.1 . -0.4) (-0.3 . 0.3) (-0.8 . -0.1)) Slur d4_( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) cis a, bes,) \bar "||" |
  \shape #'((0.3 . -0.5) (1.0 . -0.6) (-0.6 . 0.3) (-0.5 . -0.0)) Slur d4_( b,! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) cis a,) \bar "||" |
  \shape #'((-0.3 . -0.1) (0.8 . -0.3) (-0.5 . 0.4) (0.0 . 0.0)) Slur d4_( b, cis a,) \bar "||" |
  \shape #'((0.8 . -0.8) (0.8 . -0.1) (-0.4 . 0.1) (-0.5 . 0.1)) Slur d4_( bes, c a,) \bar "||" |
  \shape #'((0.4 . -0.7) (1.0 . -0.4) (-1.0 . 0.3) (-1.0 . 0.2)) Slur d4_( bes, \once \override Accidental.extra-offset = #'(-0.23 . 0.00) cis a,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.69)) \euterpes-bars "18.11 30.05 42.22 54.67 66.73 79.07 91.18 103.63 111.67" \euterpes-places "7.36 10.47 12.73 15.9 | 20.49 22.64 24.96 28.24 | 32.26 35.37 37.69 40.18 | 44.15 47.2 49.47 52.98 | 56.71 59.88 62.82 64.92 | 68.77 71.94 74.26 76.75 | 81.62 83.88 86.88 89.31 | 93.22 96.56 99.44 101.71 | 107.48"
  \shape #'((0.2 . -0.1) (0.1 . 0.3) (-0.9 . -0.0) (-0.6 . -0.1)) Slur d4_( b,! a, cis) \bar "||" |
  \shape #'((-0.0 . -0.6) (0.6 . -0.4) (-0.6 . -0.1) (-0.2 . -0.4)) Slur d4_( b, a, \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c!) \bar "||" |
  \shape #'((-0.0 . -0.5) (0.6 . -0.4) (-0.6 . -0.3) (-0.2 . -0.4)) Slur d4_( bes, a, c) \bar "||" |
  \shape #'((-0.0 . 0.0) (0.7 . -0.5) (-0.7 . 0.1) (-0.1 . -0.3)) Slur d4_( bes, a, cis) \bar "||" |
  \shape #'((0.3 . -0.6) (0.9 . -0.5) (-0.6 . 0.1) (-0.5 . -0.2)) Slur d4_( cis b,! a,) \bar "||" |
  \shape #'((0.1 . -0.4) (0.9 . -0.4) (-0.3 . 0.1) (-0.1 . -0.0)) Slur d4_( c! b, a,) \bar "||" |
  \shape #'((0.2 . -0.4) (1.0 . -0.6) (0.5 . 0.1) (0.0 . -0.1)) Slur d4_( c bes, a,) \bar "||" |
  \shape #'((0.3 . -0.4) (1.0 . -0.3) (-0.6 . 0.2) (-0.5 . 0.1)) Slur d4_( cis \once \override Accidental.extra-offset = #'(0.00 . -0.29) bes, a,) \bar "||" |
  d1 \bar "||" |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.46)) \euterpes-bars "18.11 31.53 44.78 58.19 71.55 84.91 98.44 111.13" \euterpes-places "6.76 10.12 13.42 15.93 | 20.4 23.31 26.83 29.46 | 33.88 37.62 40.08 42.71 | 46.85 50.37 53.83 56.18 | 60.32 63.73 66.02 69.49 | 73.9 76.87 79.44 82.62 | 87.04 90.67 93.08 96.1 | 100.57 103.64 106.1 109.18"
  \shape #'((0.1 . 0.6) (0.8 . 0.8) (0.0 . -0.2) (-0.4 . 0.2)) Slur a4_\open^( b! cis' d') \bar "||" |
  \shape #'((-0.1 . 1.3) (1.3 . 1.1) (-0.6 . 0.0) (-0.5 . -0.0)) Slur a4^( b c'! d') \bar "||" |
  \shape #'((0.1 . 0.3) (0.7 . 0.1) (-0.5 . -0.2) (-0.2 . -0.0)) Slur a4^( bes c' d') \bar "||" |
  \shape #'((0.3 . 0.4) (0.8 . 0.2) (-0.1 . -0.3) (-0.4 . -0.2)) Slur a4^( bes cis' d') \bar "||" |
  \shape #'((0.5 . 1.2) (0.9 . 0.9) (-0.1 . 0.3) (-0.5 . 0.6)) Slur a4^( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b! d' cis') \bar "||" |
  \shape #'((-0.4 . 1.2) (-0.3 . 1.1) (-0.1 . 0.9) (-0.2 . 0.5)) Slur a4^( b d' \once \override Accidental.extra-offset = #'(-0.22 . -0.11) c'!) \bar "||" |
  \shape #'((0.3 . 0.5) (-0.4 . 0.3) (-0.2 . 0.4) (-0.5 . 0.5)) Slur a4^( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes d' c') \bar "||" |
  \shape #'((0.1 . 1.2) (0.0 . 0.8) (-0.4 . 1.1) (0.1 . 0.8)) Slur a4^( bes d' cis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.32)) \euterpes-bars "18.11 31.53 44.78 58.08 71.44 84.8 98.5 111.13" \euterpes-places "6.65 10.01 13.3 16.44 | 20.18 23.42 26.83 29.46 | 33.71 36.73 39.3 42.65 | 47.07 50.03 53.39 56.46 | 60.09 63.67 66.86 69.26 | 73.79 77.26 80 82.73 | 87.26 90.06 93.58 96.1 | 100.4 103.81 106.94 109.29"
  \shape #'((0.9 . 0.4) (1.2 . 0.1) (-0.7 . -0.4) (-0.5 . 0.1)) Slur a4^( d' cis' b!) \bar "||" |
  \shape #'((0.7 . 0.9) (2.4 . 1.4) (0.5 . -0.9) (-0.3 . 0.7)) Slur a4^( d' c'! b) \bar "||" |
  \shape #'((0.3 . 0.5) (-0.4 . -0.1) (-0.8 . 0.4) (-0.5 . 0.4)) Slur a4^( d' c' bes) \bar "||" |
  \shape #'((-0.9 . 1.2) (-0.6 . 0.3) (-0.7 . 0.6) (0.3 . -0.4)) Slur a4^( d' cis' bes) \bar "||" |
  \shape #'((-0.4 . 0.3) (-0.8 . 0.6) (-0.8 . 0.4) (-0.4 . 0.1)) Slur a4^( cis' b! d') \bar "||" |
  \shape #'((0.7 . 0.8) (1.1 . 0.2) (-0.4 . -0.1) (-0.2 . 0.0)) Slur a4^( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) c'! b d') \bar "||" |
  \shape #'((0.1 . 1.5) (0.3 . 1.1) (0.6 . -0.0) (-0.4 . -0.3)) Slur a4^( c' bes d') \bar "||" |
  \shape #'((0.4 . 1.5) (1.1 . 1.2) (0.5 . 0.2) (0.1 . 0.1)) Slur a4^( cis' bes d') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.75)) \euterpes-bars "16.94 29.07 41.54 53.89 66.19 78.54 91.01 103.19 110.41" \euterpes-places "6.54 10.34 12.52 15.26 | 19.17 22.36 24.54 27.06 | 31.25 34.21 36.5 39.86 | 43.77 47.07 49.25 52.32 | 55.85 58.64 61.44 64.51 | 68.14 71.11 73.46 76.59 | 80.72 83.46 86.65 89.16 | 93.3 95.65 98.5 101.57 | 107.14"
  \shape #'((0.5 . 1.0) (0.7 . 0.5) (-0.9 . 0.3) (-0.8 . 0.9)) Slur a4^( cis' d' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b!) \bar "||" |
  \shape #'((-0.0 . 0.4) (0.4 . 0.1) (-0.5 . -0.1) (-0.1 . -0.1)) Slur a4^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) c'! d' b) \bar "||" |
  \shape #'((0.3 . 1.4) (0.2 . 0.5) (-0.6 . 0.3) (-0.4 . 0.6)) Slur a4^( c' d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) bes) \bar "||" |
  \shape #'((0.2 . 0.5) (0.5 . 0.3) (0.2 . -0.1) (-0.6 . 0.4)) Slur a4^( cis' d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) bes) \bar "||" |
  \shape #'((0.3 . 0.5) (0.6 . 0.2) (-0.3 . 0.1) (-0.6 . 0.6)) Slur a4^( d' b! cis') \bar "||" |
  \shape #'((-0.3 . 0.6) (0.2 . 0.5) (-0.2 . 0.4) (-0.2 . 0.5)) Slur a4^( d' b c'!) \bar "||" |
  \shape #'((-0.4 . 0.2) (-0.6 . 0.5) (0.1 . 0.1) (-0.5 . 0.5)) Slur a4^( d' bes c') \bar "||" |
  \shape #'((-0.4 . 0.1) (-0.9 . 0.2) (-0.5 . 0.4) (0.1 . 0.2)) Slur a4^( d' bes cis') \bar "||" |
  d'1_\tweak extra-offset #'(0 . 1) \tenuto \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 200.76\mm \context { \Score \omit BarNumber } }
}
