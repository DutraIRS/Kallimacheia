\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 10 (G. Schirmer, 1905), pages 14 to 15 of the scan.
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
  left-margin = 16.24\mm
  right-margin = -0.00\mm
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
  \translate #'(54.45 . -8.56) \fontsize #3.81 "10."
  \translate #'(13.12 . -12.01) \fontsize #1.42 \override #'(line-width . 29.24) \justify-line { "Übungen" "auf" "zwei" "Saiten." }
  \translate #'(70.57 . -12.07) \fontsize #1.49 \override #'(line-width . 29.76) \justify-line { "Exercises" "on" "Two" "Strings." }
  \translate #'(56.06 . -10.40) \override #'(thickness . 1.4) \draw-line #'(0 . -8.35)
  \translate #'(2.76 . -15.93) \fontsize #0.04 \override #'(line-width . 50.54) \justify-line { "Man" "wiederhole" "zuerst" "jeden" "Takt" "einzeln," "dann" }
  \translate #'(0.46 . -18.69) \fontsize #0.04 \override #'(line-width . 10.36) \justify-line { "zu" "zweien." }
  \translate #'(61.13 . -15.99) \fontsize #0.04 \override #'(line-width . 50.94) \justify-line { "Repeat" "each" "measure" "by" "itself" "at" "first;" "then" "2" "to-" }
  \translate #'(58.88 . -18.86) \fontsize #-0.63 "gether."
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.54)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.75)
  \override Staff.KeySignature.padding = #-0.02
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.88)) \euterpes-bars "56.5 100.76" \euterpes-places "15.68 18.45 20.63 23.4 25.81 28.43 30.77 33.32 35.94 38.64 41.12 43.74 46.22 48.78 51.18 53.66 | 60.29 62.85 65.11 67.73 70.14 72.76 74.73 77.5 79.83 82.68 84.94 88 90.41 92.96 95.44 98.13"
  \clef treble \key a \major \once \override Staff.TimeSignature.extra-offset = #'(1.0 . 0) \time 4/4 \once \override Beam.positions = #'(-3.7 . -2.2) \shape #'((-0.2 . 0.8) (-0.7 . 2.9) (1.0 . 2.0) (-0.0 . -0.1)) Slur a16^( cis' d' e'^\tweak extra-offset #'(-0.1 . -0.5) -4 e'^\tweak extra-offset #'(0 . -1) \open fis' gis' a' \once \override Beam.positions = #'(-3.6 . -2.1) a cis' d' e' e' fis' gis' a') \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -2.2) \shape #'((-0.1 . 0.8) (-0.7 . 1.2) (-1.2 . 3.6) (0.3 . -0.2)) Slur a16^( cis' d' e'^\tweak extra-offset #'(0 . -0.9) -4 e'^\tweak extra-offset #'(0 . -1.4) \open fis' gis' a' b' gis' fis' e'^\tweak extra-offset #'(0.2 . -1.6) \open e'^\tweak extra-offset #'(-0 . 0.4) -4 d' cis' b) \bar "||" |
  }
  \layout { indent = 28.52\mm short-indent = 28.52\mm line-width = 171.64\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.71)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.86)
  \override Staff.KeySignature.padding = #0.04
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.15)) \euterpes-bars "28.22 45.53 62.8 79.2 95.72 111.49" \euterpes-places "14.5 16.23 18.02 19.74 21.64 23.37 25.04 26.82 | 31.43 33.15 34.82 36.67 38.45 40.23 41.9 43.74 | 48.35 50.08 51.75 53.41 55.37 57.21 59.11 61.07 | 64.81 66.6 68.44 70.16 71.89 73.68 75.46 77.47 | 81.5 83.4 85.13 86.8 88.47 90.43 92.09 94.05 | 97.79 99.52 101.3 103.03 104.87 106.6 108.21 110"
  \clef treble \key a \major \once \override Staff.TimeSignature.extra-offset = #'(0.5 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-3.7 . -2.3) \shape #'((1.3 . 1.7) (3.2 . 2.0) (-0.6 . 0.2) (0.4 . 0.2)) PhrasingSlur \shape #'((1.0 . 0.3) (1.3 . 0.7) (3.1 . 1.5) (-0.0 . 0.1)) Slur a8^\tweak extra-offset #'(0 . -1) \open_\tweak extra-offset #'(-0.1 . -0.2) \tenuto_(^\( cis'_\tweak extra-offset #'(-0.2 . -0.3) \tenuto d'_\tweak extra-offset #'(-0.3 . -0.3) \tenuto e'^\tweak extra-offset #'(-0.1 . -1.3) -4_\tweak extra-offset #'(-0.3 . -0.3) \tenuto e'^\tweak extra-offset #'(0 . -1.9) \open_\tweak extra-offset #'(-0.4 . -0.3) \tenuto fis'_\tweak extra-offset #'(-0.3 . -1) \tenuto gis'_\tweak extra-offset #'(-0.3 . -0.1) \tenuto a'_\tweak extra-offset #'(-0.2 . -0) \tenuto\) |
  }
  \once \override Beam.positions = #'(-0.8 . -1.3) \shape #'((0.8 . 0.0) (4.0 . -0.0) (1.2 . -0.4) (0.2 . -0.2)) PhrasingSlur b'8^\tweak extra-offset #'(-0 . -0.3) -4^\( gis' fis' e'^\tweak extra-offset #'(-0.1 . -2) \open e'^4 d' cis' b)\) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-3.6 . -3.5) \shape #'((0.2 . 2.3) (0.7 . 1.2) (-1.0 . 1.0) (-0.7 . 0.8)) Slur a8^\tweak extra-offset #'(-0.2 . -0.9) \open^( b cis' a \stemNeutral \once \override Beam.positions = #'(-1.5 . -0.2) e'^\tweak extra-offset #'(0 . -0.8) \open fis' gis' a' |
  \once \override Beam.positions = #'(-1.8 . -1.9) e'8 fis' gis' e'^\tweak extra-offset #'(-0 . -1.3) \open b cis' d' b) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-3.5 . -3.5) \shape #'((-0.0 . -1.7) (-1.4 . 0.8) (1.3 . 2.8) (0.2 . -0.7)) Slur a8^( cis' b a \stemNeutral \once \override Beam.positions = #'(-0.6 . -1.2) a' gis' fis' e'^\tweak extra-offset #'(0 . -1.9) \open |
  gis'8 fis' gis' e'^\tweak extra-offset #'(0.1 . -1.4) \open b d' cis' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.97)) \euterpes-bars "26.88 43.8 61.13 77.7 94.57 111.43" \euterpes-places "12.09 13.87 15.83 17.73 19.74 21.64 23.43 25.44 | 28.95 30.79 32.58 34.54 36.38 38.39 40.29 42.31 | 46.22 47.95 50.02 51.86 53.53 55.54 57.44 59.34 | 63.2 64.93 66.71 68.5 70.22 72.06 74.14 76.04 | 79.95 81.73 83.69 85.53 87.49 89.45 91.17 92.96 | 96.58 98.48 100.33 102.17 103.89 105.91 107.64 109.53"
  \once \override Beam.positions = #'(-3.6 . -3.2) \shape #'((0.4 . -1.0) (-0.8 . -0.0) (-1.0 . 1.3) (-0.5 . -0.1)) Slur a8^( cis' b cis' \once \override Beam.positions = #'(-1.4 . -1.0) e'^\tweak extra-offset #'(-0.1 . -2) \open a'^\tweak extra-offset #'(-0.5 . 5) \tenuto gis' a' |
  e'8 gis' fis' gis' b d' cis' d') \bar "||" |
  \once \override Beam.positions = #'(-3.5 . -3.5) \shape #'((0.0 . -1.6) (-1.2 . 0.6) (-1.2 . 1.5) (-0.7 . 1.0)) Slur b8^( a b cis' \once \override Beam.positions = #'(-0.8 . -1.3) a' gis' a' e'^\tweak extra-offset #'(0 . -2.3) \open |
  \once \override Beam.positions = #'(-3.2 . -3.1) d'8 b cis' d' \once \override Beam.positions = #'(-1.9 . -1.8) gis' e' fis' e'^\tweak extra-offset #'(-0.1 . -0.4) \open) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-3.6 . -3.6) \shape #'((-0.1 . 0.6) (0.7 . 2.4) (1.4 . 0.9) (0.1 . 0.3)) Slur a8^( b a cis' \stemNeutral \once \override Beam.positions = #'(-1.9 . -1.9) e'^\tweak extra-offset #'(-0 . -1) \open fis' e' a' |
  \once \override Beam.positions = #'(-0.9 . -1.4) gis'8 a' gis' e'^\tweak extra-offset #'(0.1 . -1.3) \open cis' d' cis' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.14)) \euterpes-bars "26.76 43.57 60.95 77.47 94.4 111.09" \euterpes-places "11.86 13.76 15.71 17.38 19.51 21.58 23.37 25.21 | 28.72 30.62 32.35 34.25 36.2 38.05 40 41.9 | 46.1 47.89 49.79 51.57 53.41 55.37 57.27 58.94 | 63.03 64.81 66.6 68.32 70.11 71.89 73.85 75.81 | 79.72 81.33 83.46 85.36 87.26 89.16 91 92.9 | 96.35 98.37 100.04 101.82 103.55 105.56 107.58 109.36"
  \once \override Beam.positions = #'(-3.1 . -3.7) \shape #'((-0.2 . -0.0) (2.6 . 1.2) (1.3 . 0.7) (0.2 . 0.2)) Slur cis'8^( b cis' a \once \override Beam.positions = #'(-0.9 . -1.4) gis' a' fis' e'^\tweak extra-offset #'(0.1 . -2.1) \open |
  \once \override Beam.positions = #'(-1.8 . -1.8) gis'8 b' e' gis' d' cis' d' b) \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -3.1) \shape #'((0.1 . -0.9) (-0.9 . 1.0) (1.6 . 1.8) (0.3 . -0.2)) Slur a8^( b d' cis' \once \override Beam.positions = #'(-1.0 . -1.3) a' fis' a' e'^\tweak extra-offset #'(0.1 . -2.5) \open |
  \once \override Beam.positions = #'(-3.5 . -2.3) b8 cis' e'^\tweak extra-offset #'(-0.1 . -0.2) -4 d' b' a' b' gis') \bar "||" |
  \once \override Beam.positions = #'(-1.9 . -1.9) \shape #'((-0.3 . -0.2) (-1.6 . -0.1) (1.4 . 1.5) (0.5 . -0.6)) Slur a'8^( e' b' a' \once \override Beam.positions = #'(-3.9 . -2.5) a b cis' e'^\tweak extra-offset #'(0 . -0.3) -4 |
  \once \override Beam.positions = #'(-1.9 . -2.0) e'8^\tweak extra-offset #'(0.1 . -2.7) \open b' e' gis' \once \override Beam.positions = #'(-3.1 . -3.1) e'^\tweak extra-offset #'(-0 . -0.3) -4 b d' cis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.91)) \euterpes-bars "26.53 43.51 60.72 77.3 94.11 110.86" \euterpes-places "11.68 13.64 15.37 17.44 19.34 21.41 23.25 25.1 | 28.61 30.51 32.12 34.07 36.09 37.87 39.83 41.73 | 45.82 47.72 49.79 51.52 53.36 55.14 57.04 58.88 | 62.85 64.7 66.37 68.03 69.99 71.83 73.68 75.69 | 79.66 81.33 83.23 85.3 87.03 88.99 90.89 92.61 | 96.3 98.08 99.86 101.65 103.49 105.56 107.46 109.3"
  \once \override Staff.KeySignature.extra-offset = #'(-0.32 . 0) \stemDown \once \override Beam.positions = #'(-3.8 . -3.7) \shape #'((-0.2 . -1.4) (-1.2 . 0.3) (-2.7 . 1.7) (0.0 . 0.0)) Slur a8^( cis' a b \stemNeutral b' a' fis' e'^\tweak extra-offset #'(-0.1 . -2.8) \open |
  \once \override Beam.positions = #'(-3.3 . -3.1) d'8 cis' b d' \once \override Beam.positions = #'(-0.9 . -1.3) a' gis' b' e'^\tweak extra-offset #'(0 . -2.1) \open) \bar "||" |
  \once \override Beam.positions = #'(-3.6 . -2.5) \shape #'((0.0 . -1.5) (0.8 . 1.6) (1.5 . 0.8) (0.3 . -0.2)) Slur a8^( b cis' e'^\tweak extra-offset #'(-0.1 . -0.2) -4 \once \override Beam.positions = #'(-0.8 . -0.8) a' gis' b' a' |
  \once \override Beam.positions = #'(-3.3 . -2.3) b8 cis' d' e'^4 gis' fis' a' gis') \bar "||" |
  \once \override Beam.positions = #'(-3.5 . -3.5) \shape #'((0.2 . -0.9) (-2.1 . -0.5) (-0.6 . 0.5) (-0.1 . -0.3)) Slur cis'8^( a b cis' a' gis' fis' gis' |
  \once \override Beam.positions = #'(-3.2 . -3.2) d'8 b cis' d' \once \override Beam.positions = #'(-1.9 . -1.9) gis' fis' e' gis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.00)) \euterpes-bars "33.5 59.11 83.63 107.41" \euterpes-places "11.91 14.62 17.1 19.86 23.08 25.67 27.92 31.08 | 36.15 39.66 42.19 44.72 48.69 51.57 53.88 56.87 | 62.16 64.75 68.38 70.97 73.33 76.04 78.4 81.16 | 86.4 88.99 91.4 93.88 96.47 99.12 102.34 105.05"
  \shape #'((-0.3 . -1.9) (-3.8 . -0.1) (0.6 . 2.1) (0.3 . 0.0)) Slur e'8^( fis' gis' a' \once \override Beam.positions = #'(-2.8 . -3.7) dis'^\tweak extra-offset #'(-0.2 . -0.2) -4 e'^4 cis' a |
  e'8 d'! b d' \once \override Beam.positions = #'(-0.2 . -1.4) ais'^\tweak extra-offset #'(-0 . -1.5) -4 b'^\tweak extra-offset #'(-0.1 . -0.6) -4 gis' e') \bar "||" |
  \once \override Beam.positions = #'(-3.7 . -2.3) \shape #'((-0.2 . 0.2) (-3.6 . -0.3) (-8.5 . 3.7) (-0.0 . 0.1)) Slur a8^( b c' e'^\tweak extra-offset #'(-0.1 . -1.2) -4 e'^\tweak extra-offset #'(-0.1 . -1.4) \open fis' gis' a' |
  \once \override Beam.positions = #'(-0.4 . -1.4) b'8 gis' fis' e'^\tweak extra-offset #'(-0.1 . -1.8) \open e'^\tweak extra-offset #'(-0 . -0.2) -4 d' c' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.65)) \euterpes-bars "22.28 40.23 56.81 74.25 93.36 111.15" \euterpes-places "6.91 8.75 10.36 12.09 13.76 16.58 18.53 20.55 | 24.12 26.07 27.8 29.53 32.29 35.11 36.95 39.03 | 42.65 44.32 46.16 47.83 49.73 51.46 53.24 54.91 | 58.88 61.65 63.43 65.04 66.83 68.67 70.45 72.35 | 76.9 78.8 80.53 82.37 83.86 86.97 88.87 90.83 | 95.26 97.16 98.83 100.44 103.09 105.91 107.41 109.42"
  \euterpes-key-at-end "-0.49 0.62 1.62 2.53" \key c \major \stemDown \once \override Beam.positions = #'(-3.7 . -3.7) \shape #'((0.3 . -1.2) (-2.9 . 0.3) (0.8 . 1.0) (-0.4 . 0.1)) Slur a8^( b a c' \stemNeutral \once \override Beam.positions = #'(-0.8 . -0.9) a' gis' b' a' |
  b8 c' b d' \once \override Beam.positions = #'(-1.1 . -1.1) gis' fis' a' gis') \bar "||" |
  \shape #'((0.1 . 0.2) (-2.5 . -0.6) (1.1 . 2.1) (0.2 . -0.6)) Slur b'8^( a' b' a' b a b a |
  \once \override Beam.positions = #'(-0.9 . -0.9) a'8 gis' a' gis' d' b d' b) \bar "||" |
  \once \override Beam.positions = #'(-3.6 . -2.6) \shape #'((0.3 . -1.4) (-2.9 . 1.7) (1.4 . 1.6) (0.2 . -0.1)) Slur a8^( c' d' e'^4 \once \override Beam.positions = #'(-0.8 . -0.9) a' gis' b' a' |
  b8 c' d' b \once \override Beam.positions = #'(-1.9 . -1.8) fisis'^2 gis'^\tweak extra-offset #'(0.1 . -1.3) -2 e' gis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.13)) \euterpes-bars "22.74 40.41 58.65 76.04 94.34 111.09" \euterpes-places "7.08 8.86 10.59 12.32 15.25 17.27 18.99 20.89 | 25.96 27.69 29.36 31.25 33.1 34.82 36.72 38.56 | 42.71 44.72 46.74 48.52 51.23 53.13 54.97 56.87 | 60.44 62.16 63.95 67.06 68.84 70.68 72.47 74.48 | 78.51 80.24 82.19 83.86 86.91 88.87 90.71 92.5 | 96.07 97.85 99.69 102.51 104.41 106.2 107.87 109.65"
  \once \override Beam.positions = #'(-3.7 . -2.4) \shape #'((0.5 . 0.5) (-2.7 . 0.5) (3.7 . 1.6) (0.3 . -0.2)) Slur a8^( b c' e'^\tweak extra-offset #'(-0 . -1.3) -4 \once \override Beam.positions = #'(-1.8 . -1.8) gis' b' e' a' |
  \once \override Beam.positions = #'(-0.8 . -0.8) gis'8 a' b' gis' d' c' d' b) \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -3.4) \shape #'((0.2 . 0.3) (-0.8 . 2.5) (2.8 . 1.6) (0.4 . 0.9)) Slur b8^( c' a c' \once \override Beam.positions = #'(-0.8 . -0.8) gis'^\tweak extra-offset #'(0 . -1.1) -3 a'^\tweak extra-offset #'(-0 . -0.7) -3 gis'^\tweak extra-offset #'(-0 . -1.3) -2 a' |
  b'8 a' b' gis' c'^\tweak extra-offset #'(-0.1 . -1.8) -1 b^\tweak extra-offset #'(-0 . -2) -1 c'^\tweak extra-offset #'(-0 . -0.7) -2 b) \bar "||" |
  \once \override Beam.positions = #'(-3.6 . -3.0) \shape #'((0.1 . 0.5) (-0.9 . 3.2) (2.4 . -0.2) (-0.1 . 1.8)) Slur a8^( b d' c' \once \override Beam.positions = #'(-0.9 . -1.3) gis'^\tweak extra-offset #'(-0 . -1) -3 b'^4 a'^\tweak extra-offset #'(0.1 . -1) -3 e' |
  b'8 a' b' gis' c'^\tweak extra-offset #'(-0.2 . -0.3) -1 e'^\tweak extra-offset #'(-0.1 . -1.3) -4 c'^\tweak extra-offset #'(-0.2 . -0.8) -1 b^\tweak extra-offset #'(0.1 . -1.2) -1) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.58)) \euterpes-bars "22.28 39.49 56.93 75.81 94.11 110.97" \euterpes-places "6.96 8.92 10.65 12.61 14.45 16.35 18.3 20.72 | 24.17 25.9 27.69 29.76 31.77 33.61 35.57 37.41 | 41.79 43.57 45.64 47.43 49.27 51.29 53.18 55.14 | 59.11 60.95 62.8 64.47 66.54 68.44 71.6 74.54 | 78.22 80.01 81.79 83.63 85.42 87.78 90.54 92.5 | 96.24 99.06 100.67 102.4 104.07 105.74 107.41 109.13"
  \once \override Beam.positions = #'(-1.8 . -1.9) \shape #'((-0.0 . -0.5) (-3.3 . -0.0) (2.0 . 0.5) (-0.4 . 0.9)) Slur e'8^( a' f' e'^\tweak extra-offset #'(0 . -2.8) \open \once \override Beam.positions = #'(-3.5 . -3.5) b a c' e'^4 |
  b8 e'^\tweak extra-offset #'(-0 . -0.2) -4 d' b \once \override Beam.positions = #'(-1.8 . -1.8) f'^4 e'^\tweak extra-offset #'(0.2 . -2.5) \open f'^1 e'^\tweak extra-offset #'(0.3 . -1.6) \open) \bar "||" |
  \once \override Beam.positions = #'(-1.8 . -1.8) \shape #'((-0.1 . -0.1) (-3.5 . -1.0) (-0.5 . 1.4) (0.5 . -0.2)) Slur a'8^( e' a' f' \once \override Beam.positions = #'(-3.5 . -3.4) b^\tweak extra-offset #'(-0 . -1.3) -2 a^\tweak extra-offset #'(0 . -4.7) \open b^\tweak extra-offset #'(-0.1 . -1.3) -1 c' |
  \once \override Beam.positions = #'(-2.3 . -3.2) d'8 e' c' b^\tweak extra-offset #'(0.1 . -1.4) -2 \once \override Beam.positions = #'(-1.8 . -1.9) f'^1 e'^\tweak extra-offset #'(0.1 . -2.9) \open fis'^1 gis') \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -2.6) \shape #'((0.1 . 0.7) (-0.9 . 1.6) (1.5 . 1.5) (0.3 . 0.1)) Slur a8^( b c' e'^\tweak extra-offset #'(-0 . -1.2) -4 \once \override Beam.positions = #'(-1.4 . -0.6) e'^\tweak extra-offset #'(0.1 . -1.2) \open f'! gis' a' |
  \once \override Beam.positions = #'(-0.1 . -1.3) b'8 gis' f' e'^\tweak extra-offset #'(0.2 . -1.7) \open \once \override Beam.positions = #'(-2.2 . -3.2) e'^\tweak extra-offset #'(-0 . -1.3) -4 d' c' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.75)) \euterpes-bars "30.85 56.75 84.15 110.92" \euterpes-places "7.08 9.73 12.78 15.54 19.22 22.05 24.81 28.38 | 33.84 36.95 39.54 42.31 45.18 48.06 50.77 53.76 | 60.09 63.08 65.56 68.32 71.26 75 78.22 81.27 | 87.03 89.96 92.79 95.66 98.54 102.22 105.16 107.87"
  \once \override Beam.positions = #'(-3.7 . -2.7) \shape #'((-0.1 . -0.5) (-3.6 . 2.6) (3.9 . 2.1) (0.3 . -1.6)) Slur a8^( e'^\tweak extra-offset #'(-0 . -0.9) -4 c' e'^\tweak extra-offset #'(0 . -0.3) -4 \once \override Beam.positions = #'(-0.9 . -1.4) gis' a' f' e' |
  gis'8 f' b' f' b^\tweak extra-offset #'(0 . -1.4) -2 c'^\tweak extra-offset #'(0.1 . -0.5) -2 d' b^\tweak extra-offset #'(0 . -2.3) -1) \bar "||" |
  \once \override Beam.positions = #'(-3.5 . -2.8) \shape #'((0.6 . -0.9) (-2.9 . 1.6) (1.8 . 0.3) (-0.5 . -0.2)) Slur a8^( b d' c' a' gis'^\tweak extra-offset #'(0.1 . -1.5) -3 c'^\tweak extra-offset #'(-0.1 . -0.2) -2 b |
  \once \override Beam.positions = #'(-3.1 . -3.1) d'8 c' b^\tweak extra-offset #'(-0 . -1.4) -2 f'^1 \once \override Beam.positions = #'(-0.8 . -1.4) a' gis' b' e') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.27)) \euterpes-bars "28.84 55.26 82.6 110.86" \euterpes-places "6.96 9.67 12.32 15.08 17.73 20.84 23.08 26.19 | 31.37 33.9 36.61 39.43 42.02 45.99 49.73 52.55 | 58.48 62.05 64.98 67.75 70.57 73.5 76.9 79.55 | 85.76 89.68 92.55 95.55 99.12 102.92 105.62 108.27"
  \stemDown \once \override Beam.positions = #'(-3.6 . -3.7) \shape #'((0.0 . -1.2) (-3.5 . 0.8) (2.9 . 1.4) (-0.7 . -0.2)) Slur c'8^( a^\tweak extra-offset #'(-0.1 . -2.5) \open b a \stemNeutral \once \override Beam.positions = #'(-1.0 . -1.4) a' f' b' e'^\tweak extra-offset #'(0.1 . -2.7) \open |
  \once \override Beam.positions = #'(-3.5 . -2.1) b8 c' e'^\tweak extra-offset #'(-0.2 . 0) -4 e'^\tweak extra-offset #'(0.1 . -2.8) \open f' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis'^\tweak extra-offset #'(-0.2 . -0) -1 gis' e'^\tweak extra-offset #'(-0 . -1.3) \open) \bar "||" |
  \shape #'((-0.5 . 0.1) (-2.7 . -1.0) (2.8 . 1.0) (-0.7 . -0.3)) Slur a,8_( gis,_\tweak extra-offset #'(-0.3 . 0.9) -1 a,_1 c \once \override Beam.positions = #'(2.7 . 2.9) e a_4 gis a |
  \once \override Beam.positions = #'(-0.1 . 1.0) b,8 \once \override Accidental.extra-offset = #'(-0.29 . -0.12) ais, b, e gis fisis_\tweak extra-offset #'(-0.1 . -0.4) -2 gis e) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.02)) \euterpes-bars "29.82 56.41 84.21 110.69" \euterpes-places "6.91 9.73 12.32 15.14 18.88 21.76 24.23 27.05 | 33.1 35.97 39.83 42.42 44.95 47.54 50.42 53.47 | 60.26 64.35 68.21 70.86 73.56 76.27 78.68 81.45 | 87.49 90.25 94.34 96.87 99.35 102.17 104.58 108.15"
  \shape #'((0.4 . 0.2) (-0.1 . -0.9) (2.5 . 0.3) (-1.1 . -0.6)) Slur a,8_( b, a, c \once \override Beam.positions = #'(2.8 . 2.8) gis_\tweak extra-offset #'(0 . -0.2) -4 a_4 e a |
  \once \override Beam.positions = #'(2.2 . 1.2) \once \override Accidental.extra-offset = #'(-0.23 . 0.06) gis8_\tweak extra-offset #'(-0.2 . -0.2) -3 e dis_\tweak extra-offset #'(-0.1 . -0.4) -1 e_\tweak extra-offset #'(-0 . -0.3) -1 \once \override Beam.positions = #'(1.3 . 0.3) f b,_\tweak extra-offset #'(0 . -0.5) -3 c_\tweak extra-offset #'(-0.2 . -0.5) -3 b,_2) \bar "||" |
  \shape #'((0.3 . 0.1) (2.7 . -1.0) (3.3 . -0.6) (-0.1 . -0.1)) Slur a,8_( \once \override Accidental.extra-offset = #'(-0.06 . -0.24) bes, \once \override Accidental.extra-offset = #'(-0.35 . -0.12) b,_\tweak extra-offset #'(-0.2 . -0.2) -2 c \once \override Beam.positions = #'(1.9 . 2.4) e f e a_4 |
  b,8 c \once \override Accidental.extra-offset = #'(-0.29 . -0.12) cis_\tweak extra-offset #'(0 . 0.8) -3 d_\tweak extra-offset #'(-0.1 . -0.3) -4 \once \override Beam.positions = #'(1.9 . 2.0) e f e gis) \bar "||" |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.73)) \euterpes-bars "29.1 55.86 84.12 111.6" \euterpes-places "6.83 10.47 13.21 15.67 18.41 20.99 23.68 26.42 | 32.24 35.82 38.62 41.25 45.06 47.85 50.76 53.34 | 58.88 61.85 65.15 69.12 72.15 75.39 78.36 81.1 | 87.26 89.83 92.35 95.82 100.02 103.43 106.23 108.86"
  \once \override Beam.positions = #'(2.7 . 2.8) \shape #'((-0.2 . 0.9) (2.4 . -3.7) (0.3 . -0.9) (-0.2 . -0.2)) Slur a8_\tweak extra-offset #'(0.1 . 0.2) -4_( gis a c b, c b, c |
  gis8_\tweak extra-offset #'(-0 . -0.2) -4 fisis_\tweak extra-offset #'(0.1 . -0.4) -3 gis_\tweak extra-offset #'(0.1 . -0.4) -4 b,_\tweak extra-offset #'(0.1 . -0.2) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) ais,_\tweak extra-offset #'(-0.3 . 0.7) -1 b, ais, b,) \bar "||" |
  \once \override Beam.positions = #'(0.3 . 2.0) \shape #'((0.2 . 0.6) (0.0 . -2.1) (2.7 . 0.5) (-0.9 . 0.2)) Slur c8_( b, \once \override Accidental.extra-offset = #'(-0.34 . -0.06) a,! gis \once \override Beam.positions = #'(2.4 . 1.8) a_4 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) g f! e |
  \once \override Beam.positions = #'(0.9 . 1.2) d8_\tweak extra-offset #'(-0.1 . -0.4) -4 c b, fisis_\tweak extra-offset #'(-0 . -0.6) -3 \once \override Beam.positions = #'(2.1 . 1.2) \once \override Accidental.extra-offset = #'(-0.34 . -0.06) gis_4 f_\tweak extra-offset #'(-0.2 . -0.2) -2 e d_\tweak extra-offset #'(0 . 0.5) \open) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.71)) \euterpes-bars "30.56 57.82 85.07 111.38" \euterpes-places "6.83 9.35 12.99 15.56 18.3 21.32 25.24 27.98 | 33.36 35.88 38.56 42.31 45.28 48.25 52 54.79 | 60.62 64.25 68.12 70.69 73.54 76.4 80.04 82.84 | 87.7 90.39 93.81 97.5 100.35 103.88 106.45 109.09"
  \shape #'((-0.3 . -0.1) (-0.6 . -2.5) (3.8 . -0.3) (0.4 . -1.4)) Slur c8_( a, gis,_\tweak extra-offset #'(-0.2 . 0.6) -1 b,_\tweak extra-offset #'(-0.1 . -0.4) -2 c e gis a_4 |
  \once \override Beam.positions = #'(-0.1 . -0.3) c8 a, b, gis,_\tweak extra-offset #'(-0.1 . 0.4) -1 c_\tweak extra-offset #'(0 . -0.5) -3 f gis a_\tweak extra-offset #'(0 . -0.3) -4) \bar "||" |
  \once \override Beam.positions = #'(2.1 . 2.3) \shape #'((-0.2 . -0.5) (-2.4 . -1.5) (-6.6 . 0.6) (-0.6 . -0.6)) Slur f8^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g! \once \override Accidental.extra-offset = #'(-0.22 . 0.06) gis_\tweak extra-offset #'(-0.2 . -0.4) -4 a_4 c b, \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes,_\tweak extra-offset #'(-0 . -0.3) -2 a, |
  \once \override Beam.positions = #'(2.9 . 2.9) f8 a gis_\tweak extra-offset #'(-0 . -0.2) -3 \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g_\tweak extra-offset #'(0.1 . -0.2) -3 \once \override Beam.positions = #'(-4.8 . -2.9) f b! c' f'^\tweak extra-offset #'(-0.1 . -0.6) -4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.50)) \euterpes-bars "29.61 56.87 83.73 111.55" \euterpes-places "6.94 9.4 12.2 15.9 18.64 21.16 23.9 26.87 | 32.74 35.71 39.29 42.31 46.12 48.69 51.44 54.18 | 59.78 63.36 66.44 69.07 71.59 74.55 78.25 81.04 | 87.03 89.89 92.91 96.83 99.68 102.54 105.28 108.92"
  \once \override Beam.positions = #'(-2.8 . -3.1) \shape #'((0.2 . -0.2) (-3.4 . -2.1) (-2.6 . 1.3) (-0.0 . -0.2)) Slur f'8^\tweak extra-offset #'(-0.1 . -0.4) -4^( c'^\tweak extra-offset #'(0.1 . -1.1) -2 b bes^\tweak extra-offset #'(-0.1 . -1.4) -1 a_\open e g f |
  \once \override Beam.positions = #'(1.2 . 2.4) e8 f gis a_\tweak extra-offset #'(0.1 . -0.2) \open \once \override Beam.positions = #'(-3.3 . -1.9) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) b! c' e'^\tweak extra-offset #'(-0 . -0.2) -4 f'^\tweak extra-offset #'(0 . -0.3) -4) \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.1) \shape #'((0.6 . -1.1) (3.3 . -0.8) (-2.9 . 0.6) (-0.1 . -1.7)) Slur d'8^( bes c' d' f e \once \override Accidental.extra-offset = #'(-0.28 . -0.11) es d |
  \once \override Beam.positions = #'(2.0 . 3.2) f8 d f \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes_\tweak extra-offset #'(-0.1 . 0.7) -4 \once \override Beam.positions = #'(0.9 . 0.0) d_\tweak extra-offset #'(0.1 . -0.4) \open d_\tweak extra-offset #'(-0.1 . -0.3) -4 c bes,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.54)) \euterpes-bars "31.79 58.49 84.79 111.44" \euterpes-places "6.88 9.51 13.26 16.74 19.93 23.17 26.59 29.05 | 34.93 37.67 41.59 45.45 48.36 50.76 53.4 56.08 | 61.79 64.53 67.39 70.24 73.71 76.73 79.25 81.94 | 88.32 91.06 95.04 97.84 100.8 103.26 105.9 108.47"
  \shape #'((-0.4 . -0.6) (-2.3 . -0.8) (-2.7 . 1.7) (0.1 . -0.5)) Slur f8^( d \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es e f bes cis' d' |
  \once \override Beam.positions = #'(-3.4 . -2.9) bes8 f'^\tweak extra-offset #'(-0.1 . -0.3) -4 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) cis'^\tweak extra-offset #'(-0.2 . -0.4) -2 \once \override Accidental.extra-offset = #'(-0.22 . 0.11) c'^\tweak extra-offset #'(-0.1 . -0.4) -2 \once \override Beam.positions = #'(3.1 . 3.4) bes e_\tweak extra-offset #'(-0.2 . -0.2) -2 f_\tweak extra-offset #'(-0.1 . -0.2) -2 bes_\tweak extra-offset #'(-0.1 . 0.7) -4) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.2 . 0.6) (-0.1 . -4.2) (3.5 . 0.2) (-0.1 . 0.4)) Slur a8_\tweak extra-offset #'(0.3 . 0.8) -4_( e f a_\tweak extra-offset #'(0 . -0.2) -4 \once \override Beam.positions = #'(0.1 . 1.2) b,! c a, f |
  \once \override Beam.positions = #'(2.8 . 2.9) gis8_\tweak extra-offset #'(-0.1 . -0.2) -3 a_\tweak extra-offset #'(-0.2 . -0) -4 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) g f \once \override Beam.positions = #'(0.1 . 1.3) b,_\tweak extra-offset #'(-0.3 . -0.5) -3 c_\tweak extra-offset #'(-0.1 . -0.4) -3 a, f) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.14)) \euterpes-bars "29.89 56.98 83.28 111.32" \euterpes-places "6.72 9.4 12.03 15.06 18.75 21.44 24.18 27.15 | 32.63 36.38 39.23 41.92 46.01 48.75 51.6 54.23 | 60.11 62.63 65.48 67.95 71.92 75.45 77.97 80.88 | 86.53 90.11 92.74 96.44 99.23 102.2 105.67 108.47"
  \once \override Beam.positions = #'(2.4 . 1.9) \shape #'((-0.2 . -0.2) (-1.9 . -3.9) (4.2 . 2.4) (0.3 . -1.5)) Slur a8_\tweak extra-offset #'(-0.1 . -0.2) -4_( f e f gis,_\tweak extra-offset #'(-0.2 . 0.5) -1 a,_\tweak extra-offset #'(-0.1 . -0.4) -1 c a, |
  \once \override Beam.positions = #'(2.4 . 1.8) a8_\tweak extra-offset #'(0.1 . -0.2) -4 g! f a, \once \override Beam.positions = #'(-0.4 . -0.3) gis,_\tweak extra-offset #'(-0.2 . -0.3) -1 a,_\tweak extra-offset #'(-0 . -0.3) -2 gis,_\tweak extra-offset #'(-0.1 . 0.9) -1 a,_\tweak extra-offset #'(-0 . 0.2) -1) \bar "||" |
  \once \override Beam.positions = #'(2.3 . 0.5) \shape #'((0.1 . -0.6) (2.8 . -2.9) (2.4 . 1.0) (0.3 . -0.1)) Slur a8_\tweak extra-offset #'(0.1 . 1) -4_( f d_\tweak extra-offset #'(0 . 1.5) \open a, \once \override Beam.positions = #'(-0.2 . -0.4) \once \override Accidental.extra-offset = #'(-0.17 . -0.22) bes, \once \override Accidental.extra-offset = #'(-0.28 . -0.17) gis,_\tweak extra-offset #'(-0.2 . 0.6) -1 bes,_\tweak extra-offset #'(-0 . -0.5) -2 a,_\tweak extra-offset #'(-0.1 . 1) -1 |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes,8 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) b,_\tweak extra-offset #'(-0.1 . -0.2) -2 c \once \override Accidental.extra-offset = #'(-0.22 . -0.11) cis_\tweak extra-offset #'(-0.1 . -0.3) -3 \once \override Beam.positions = #'(2.5 . 1.9) a gis_\tweak extra-offset #'(-0 . -0.4) -3 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g_\tweak extra-offset #'(0.2 . -0.5) -3 e) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.84)) \euterpes-bars "30.17 58.1 85.3 111.44" \euterpes-places "6.77 9.46 13.6 16.06 18.97 21.83 24.79 27.65 | 33.53 36.44 40.24 44.05 47.35 50.21 52.95 55.52 | 61.12 64.87 67.84 70.24 73.15 77.01 79.81 82.56 | 88.15 91.79 95.6 98.12 100.75 103.26 106.06 108.64"
  \once \override Beam.positions = #'(2.7 . 4.2) \shape #'((0.4 . 0.4) (3.1 . -0.5) (2.3 . 0.6) (0.2 . 0.4)) Slur d8_\tweak extra-offset #'(-0 . 0.2) \open_( f cis'_\tweak extra-offset #'(0 . 0.7) -3 d'_\tweak extra-offset #'(0.1 . 1.8) -3 \once \override Beam.positions = #'(4.1 . 3.6) cis'_\tweak extra-offset #'(-0.1 . 0.8) -2 d' a_4 f |
  \once \override Beam.positions = #'(2.9 . 3.6) g8 e \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bis_\tweak extra-offset #'(-0.1 . 0.7) -2 cis'_\tweak extra-offset #'(-0.1 . 0.8) -2 \once \override Beam.positions = #'(3.9 . 3.7) bis_\tweak extra-offset #'(-0.1 . 0.9) -1 cis' g e) \bar "||" |
  \once \override Beam.positions = #'(2.3 . 3.8) \shape #'((-0.2 . -0.3) (-2.2 . -1.0) (-6.4 . 0.5) (-0.6 . -0.3)) Slur d8^( gis a_4 d' \once \override Beam.positions = #'(-2.8 . -3.9) f'^4 cis'^\tweak extra-offset #'(0 . -0.4) -2 d' a^\tweak extra-offset #'(-0.1 . -4.7) \open |
  \once \override Beam.positions = #'(-4.2 . -2.8) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g!8 bis^\tweak extra-offset #'(-0.1 . -1.3) -1 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) cis'^\tweak extra-offset #'(-0 . -0.4) -2 e'^\tweak extra-offset #'(-0.2 . 0) -4 \once \override Beam.positions = #'(3.7 . 3.6) bis cis' g e) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.02)) \euterpes-bars "31.96 59.33 86.03 111.27" \euterpes-places "6.6 9.57 13.77 16.51 20.71 23.23 26.31 29.05 | 34.59 38.56 41.59 45.17 48.08 50.99 53.68 56.42 | 62.41 65.26 67.89 70.58 74.72 77.57 80.6 83.17 | 88.54 91.34 94.14 97.16 99.91 102.87 105.67 108.3"
  \stemDown \once \override Beam.positions = #'(-4.4 . -3.9) \shape #'((0.4 . -0.9) (-3.1 . 1.5) (2.1 . 0.6) (-0.1 . -0.1)) Slur f8^( a^\tweak extra-offset #'(-0 . -1.7) -4 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis^\tweak extra-offset #'(-0.1 . -3.3) -4 d'^\tweak extra-offset #'(-0.1 . -1.4) -3 \stemNeutral \once \override Beam.positions = #'(-2.4 . -2.0) cis' e' d' f'^\tweak extra-offset #'(-0 . -0.3) -4 |
  \once \override Beam.positions = #'(-2.1 . -3.3) e'8^\tweak extra-offset #'(-0.2 . -0.2) -4 dis' e' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes^\tweak extra-offset #'(-0.2 . -1.4) -1 \once \override Beam.positions = #'(3.2 . 2.4) bes_\tweak extra-offset #'(-0.1 . 0.6) -4 a_4 e g) \bar "||" |
  \shape #'((-0.3 . -0.2) (-0.5 . -0.7) (0.4 . 1.2) (-0.0 . -0.7)) Slur f8^( e d a_4 \once \override Beam.positions = #'(-4.2 . -2.7) gis^\tweak extra-offset #'(0 . -2.2) -3 d'^\tweak extra-offset #'(-0.1 . -0.4) -2 f'^4 d'^\tweak extra-offset #'(-0 . -0.3) -3 |
  \once \override Beam.positions = #'(-3.4 . -2.1) b8 d' f'^4 e'^\tweak extra-offset #'(-0.2 . -0.2) -4 \once \override Beam.positions = #'(4.0 . 2.8) d' b f d) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.05)) \euterpes-bars "28.32 54.68 78.53 102.65 110.93" \euterpes-places "6.83 9.35 12.09 14.72 17.91 20.65 22.95 25.58 | 30.78 34.76 38.12 40.86 43.21 47.01 49.81 52.56 | 57.37 59.94 62.46 65.04 67.61 71.19 73.6 76.18 | 81.32 83.68 86.03 88.77 91.06 93.53 97.61 100.13 | 105.9"
  \shape #'((-0.3 . -0.9) (-3.8 . -1.2) (-2.8 . 1.8) (-0.4 . -0.5)) Slur f8^( e d_\tweak extra-offset #'(-0 . -0.4) \open b f'^\tweak extra-offset #'(-0.1 . -0.3) -4 e'^\tweak extra-offset #'(-0.2 . -0.2) -4 d' f'^4 |
  e'8^4 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) dis'^\tweak extra-offset #'(-0.1 . -0.2) -3 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) d'^\tweak extra-offset #'(-0 . -0.3) -3 c' \once \override Beam.positions = #'(3.4 . 1.8) b gis f e) \bar "||" |
  \once \override Beam.positions = #'(-3.9 . -3.1) \shape #'((0.1 . -1.2) (-0.3 . 0.5) (3.9 . 0.2) (0.3 . -0.1)) Slur a8^( c' e' c' \once \override Beam.positions = #'(3.3 . 3.2) e gis_\tweak extra-offset #'(-0.2 . -0.2) -3 b_\tweak extra-offset #'(-0.1 . 0.4) -4 gis |
  \once \override Beam.positions = #'(-3.7 . -3.0) a8^\tweak extra-offset #'(-0 . -4.2) \open c' e'^4 c' e b_\tweak extra-offset #'(0.1 . 0.6) -4 gis_\tweak extra-offset #'(-0 . -0.3) -3 e) \bar "||" |
  <a a>1^\tweak extra-offset #'(-0.1 . -1) \open_\tweak extra-offset #'(1.9 . -0.1) -4 \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 212.36\mm \context { \Score \omit BarNumber } }
}
