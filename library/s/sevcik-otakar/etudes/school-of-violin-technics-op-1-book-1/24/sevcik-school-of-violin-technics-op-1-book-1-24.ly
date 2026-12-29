\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 24 (G. Schirmer, 1905), pages 31 to 32 of the scan.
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
  left-margin = 15.26\mm
  right-margin = 11.04\mm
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
  \translate #'(54.50 . -11.29) \fontsize #3.73 "24."
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
<< {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.45)) \euterpes-bars "27.23 49.48 71.34 91.9 112.24" \euterpes-places "8.69 10.87 13.11 15.52 18.72 21.13 23.42 25.72 | 30.65 34.3 36.7 40.32 42.53 44.94 47.24 | 52.17 54.36 56.71 59.01 62.03 64.56 66.85 69.21 | 74.25 76.49 78.68 82.46 84.7 87.08 89.44 | 95.32 97.62 99.86 103.36 105.72 107.96 110.11"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \repeat volta 2 { \stemUp \once \override Beam.positions = #'(4.0 . 4.0) \shape #'((-0.2 . -0.3) (-0.7 . -1.0) (5.2 . 0.5) (6.7 . -4.2)) Slur a8^\tweak extra-offset #'(-0.4 . -1.9) \open^( d'8 a8 d'8 d'2) |
  }
  \stemNeutral \shape #'((-0.7 . -1.0) (-0.0 . -0.4) (1.7 . -0.1) (0.6 . 0.5)) Slur a4^( \stemUp d'4 \stemDown \once \override Beam.positions = #'(-5.4 . -5.2) <d a>8 <fis d'>8 <d a>8 <fis d'>8) \bar "||" |
  \stemUp \once \override Beam.positions = #'(3.9 . 3.9) \shape #'((-0.2 . -0.3) (0.3 . -0.6) (5.4 . -0.0) (7.0 . -2.5)) Slur a8^( d'8 a8 d'8 d'2) \bar "||" |
  \stemNeutral \shape #'((-0.8 . -0.9) (0.9 . -0.4) (-0.8 . 0.4) (0.3 . 0.6)) Slur a4^( \stemUp d'4 \stemDown \once \override Beam.positions = #'(-5.3 . -5.4) <d a>8 <f d'>8 <d a>8 <f d'>8) \bar "||" |
  \stemUp \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.8 . -0.8) (0.9 . 0.4) (-0.6 . 1.3) (0.5 . 1.0)) Slur bes4^( d'4 \stemDown \once \override Beam.positions = #'(-5.2 . -5.2) <d bes>8 <f d'>8 <d bes>8 <f d'>8) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.91)) \euterpes-bars "25.61 46.06 66.91 90.56 112.13" \euterpes-places "7.4 9.64 12.89 14.85 17.15 19.11 21.24 23.48 | 28.47 31.94 33.9 37.35 39.62 41.69 43.71 | 49.82 52 55.09 58.62 60.74 62.87 64.95 | 70.61 73.58 75.88 77.89 82.26 84.28 86.3 88.65 | 93.92 97.11 99.3 101.43 103.73 105.8 107.93 110.11"
  \stemUp \once \override Beam.positions = #'(4.1 . 4.1) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.3 . -0.2) (-1.8 . -1.3) (-1.0 . 0.1) (-0.3 . 0.8)) Slur bes8^( d'8 cis'8 d'8 \once \override Beam.positions = #'(3.9 . 4.0) bes8 d'8 cis'8^\tweak extra-offset #'(0.4 . -0.4) -3 d'8^\tweak extra-offset #'(0.5 . -0.8) -3) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(3.0 . 3.4) \shape #'((-0.4 . -0.3) (-0.8 . -1.0) (-0.3 . 0.0) (0.5 . 0.3)) Slur a8^( bes8 \stemUp bes4 \stemNeutral <d a>8 <g bes>8 <d a>8 <g bes>8) \bar "||" |
  \stemUp \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-1.0 . -1.3) (-0.6 . -0.9) (-1.1 . 0.1) (-0.1 . 0.0)) Slur bes4^( es'4 \stemDown \once \override Beam.positions = #'(-4.9 . -4.9) <es bes>8 <g es'>8 <es bes>8 <g es'>8) \bar "||" |
  \stemUp \once \override Beam.positions = #'(3.7 . 3.6) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.6 . -0.2) (-0.8 . -1.1) (-1.0 . -0.3) (0.0 . 0.0)) Slur ces'8^( bes8 ces'8 bes8 \once \override Beam.positions = #'(3.7 . 3.7) c'8 bes8 c'8 bes8) \bar "||" |
  \once \override Beam.positions = #'(3.7 . 3.6) \shape #'((-0.0 . 0.1) (0.1 . -0.2) (3.4 . 1.5) (6.2 . -1.7)) Slur c'8^\tweak extra-offset #'(-0.1 . -1.5) -3^( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes8^\tweak extra-offset #'(0.3 . -1.7) -1 c'8 bes8 bes2) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.64)) \euterpes-bars "26.39 48.19 70.38 91.23 112.08" \euterpes-places "7.51 9.64 11.77 14.07 16.25 19.5 21.69 24.04 | 29.39 32.64 34.83 37.1 39.23 41.64 43.79 46.04 | 51.25 54.58 56.88 59.06 61.39 63.69 65.84 68.23 | 73.91 75.93 77.89 79.91 82.21 85.12 87.14 89.32 | 93.61 96.89 98.82 101.06 103.22 105.29 108.32 110.39"
  \stemNeutral \shape #'((0.0 . -0.3) (-0.2 . -0.8) (-1.8 . -0.2) (0.1 . -0.3)) Slur a2^\tweak extra-offset #'(-0.4 . -1.5) \open^( \stemUp \once \override Beam.positions = #'(3.7 . 3.9) c'8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b!8 c'8 a8^\tweak extra-offset #'(0.4 . -0.6) \open) \bar "||" |
  \stemNeutral \shape #'((-0.5 . -0.1) (0.3 . -0.6) (1.4 . 0.6) (0.0 . -0.3)) Slur <f a>8^\tweak extra-offset #'(-0.4 . -0.9) \open_( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) <g bes>8 <f a>8 <g bes>8 \once \override Beam.positions = #'(4.0 . 3.9) <a c'>8_4 <g bes>8 <a c'>8 <g bes>8) \bar "||" |
  \once \override Beam.positions = #'(3.9 . 3.8) \shape #'((-0.4 . 0.0) (1.8 . -0.0) (1.3 . 1.0) (-0.0 . 0.1)) Slur <f a>8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) <g bes>8 <a c'>8 <g bes>8 \once \override Beam.positions = #'(3.8 . 3.9) <f a>8 <g bes>8 <a c'>8 <g bes>8) \bar "||" |
  \shape #'((-1.6 . 2.1) (2.0 . 2.2) (4.6 . 2.3) (7.6 . -1.7)) Slur a2^\tweak extra-offset #'(-0.4 . -0.6) \open^( \stemUp d'2) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.2 . -5.1) \shape #'((-0.4 . 0.6) (0.5 . 0.1) (-0.3 . -0.1) (0.1 . -0.6)) Slur <d d'>8^( <es es'>8 <d d'>8 <es es'>8 \stemUp \once \override Beam.positions = #'(3.8 . 3.6) d'8 \shape #'((0.0 . -0.2) (-0.2 . 0.1) (0.0 . -0.0) (0.2 . 0.0)) Tie c'8^~ c'4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.21)) \euterpes-bars "26.62 48.75 71.39 91.68 112.02" \euterpes-places "7.4 9.92 12.19 14.49 16.9 19.36 21.94 24.35 | 29.45 31.86 34.18 36.65 39.03 41.5 43.88 46.46 | 51.44 54.52 57.89 59.9 62.54 64.78 66.97 69.15 | 74.19 76.55 78.85 82.32 84.73 86.91 89.27 | 94.48 96.67 98.91 100.92 103.22 105.41 107.82 110"
  \stemNeutral \shape #'((-0.2 . 0.2) (0.8 . -0.7) (0.7 . 0.7) (0.2 . 0.2)) Slur <g c'>8_( <d b>8 <g c'>8 <d b>8 <g c'>8 <d b>8 <g c'>8 <d b>8) \bar "||" |
  \once \override Beam.positions = #'(3.6 . 3.8) \shape #'((0.4 . 0.3) (1.0 . 0.2) (-0.7 . -0.1) (0.2 . -0.1)) Slur <d c'>8_( <g b>8 <d c'>8 <g b>8 <d c'>8 <g b>8 <d c'>8 <g b>8) \bar "||" |
  \stemUp \shape #'((-0.9 . 2.2) (1.2 . 2.1) (5.5 . 1.9) (7.2 . -2.1)) Slur b2^( d'2) \bar "||" |
  \shape #'((-0.5 . -1.0) (-1.2 . -1.4) (-2.1 . 1.4) (0.0 . 0.5)) Slur b4^( d'4 \stemDown \once \override Beam.positions = #'(-5.4 . -5.6) <d b>8 <f d'>8 <d b>8 <f d'>8) \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.1 . 4.2) \shape #'((-0.2 . -0.0) (0.5 . -0.4) (-0.6 . -0.1) (-0.0 . -0.1)) Slur a8^\tweak extra-offset #'(-0.3 . -2.2) \open^( c'8 e'8^\tweak extra-offset #'(0.4 . -0.4) -4 c'8 c'4 \once \override Beam.positions = #'(3.8 . 4.3) d'8 e'8) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.51)) \euterpes-bars "25.16 47.24 66.01 88.71 112.02" \euterpes-places "7.4 9.86 12.16 14.29 16.59 19.05 21.8 | 28.41 30.6 33.01 35.14 38.5 40.85 43.21 45.39 | 50.6 54.36 56.71 58.73 61.25 63.32 | 69.49 71.73 74.03 76.49 79.63 81.98 84.28 86.58 | 92.24 94.65 96.83 99.13 101.48 104.96 107.14 109.5"
  \shape #'((-0.6 . -0.8) (-1.9 . -1.4) (-1.6 . 0.2) (0.1 . -0.1)) Slur c'2^( \once \override Beam.positions = #'(3.7 . 4.1) c'8 \shape #'((-0.3 . 0.5) (-0.3 . 1.1) (0.4 . 1.3) (0.7 . 0.7)) Tie d'8^~ d'4) \bar "||" |
  \once \override Beam.positions = #'(3.8 . 3.7) \shape #'((-0.2 . 0.0) (-0.6 . -0.2) (-0.7 . 0.3) (0.2 . 0.0)) Slur c'8^( a8^\tweak extra-offset #'(0.5 . -1.5) \open c'8 \shape #'((-0.1 . -0.0) (0.2 . 0.3) (-0.3 . 0.2) (-0.2 . 0.1)) Tie a8^~ \once \override Beam.positions = #'(3.6 . 3.7) a8 c'8 a8 c'8) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.9 . 0.4) (-0.5 . -0.1) (-1.3 . 0.9) (0.5 . 1.2)) Slur es'4^( \once \override Beam.positions = #'(3.9 . 3.5) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) d'!8 c'8 \stemNeutral a8 b8^\tweak extra-offset #'(0.3 . -1) -2 \stemUp c'4^\tweak extra-offset #'(0 . -0.7) -2) \bar "||" |
  \once \override Beam.positions = #'(4.2 . 4.3) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) \shape #'((-0.6 . -0.1) (0.3 . -0.5) (-1.0 . 0.2) (-0.0 . -0.0)) Slur es'8^( c'8 es'8 \shape #'((-0.4 . -0.1) (-0.2 . 0.0) (-0.4 . 0.1) (-0.2 . 0.0)) Tie c'8^~ \once \override Beam.positions = #'(3.9 . 4.0) c'8 d'8^\tweak extra-offset #'(0.4 . -0.3) -4 c'8 d'8) \bar "||" |
  \once \override Beam.positions = #'(3.7 . 3.7) \shape #'((-0.2 . -0.3) (-1.5 . -1.1) (4.8 . 1.0) (8.2 . -2.2)) Slur c'8^( b8 c'8 \shape #'((-0.4 . 0.6) (-0.2 . 1.3) (0.7 . 1.1) (0.9 . 0.7)) Tie b8^~ b2) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.04)) \euterpes-bars "31.94 59.12 87.08 112.02" \euterpes-places "7.76 10.56 13.67 16.53 19.39 22.19 26.11 29 | 35.14 38.95 41.75 46.18 49.09 52.12 56.21 | 62.54 65.45 69.43 72.4 75.71 78.4 81.37 84.34 | 89.86 92.49 95.4 97.98 100.56 103.59 106.53 109.47"
  \stemNeutral \shape #'((0.6 . -0.6) (-1.6 . 0.5) (-2.7 . -0.7) (0.1 . -0.2)) Slur <a c'>8_\tweak extra-offset #'(-0.1 . -0.3) -4_( <g b>8 <a c'>8 <g b>8 \once \override Beam.positions = #'(3.6 . 3.5) <a c'>8 <g b>8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <fis a>8^\tweak extra-offset #'(0.3 . 0.1) \open <g b>8) \bar "||" |
  \stemUp b2 \once \override Beam.positions = #'(4.2 . 3.4) e'8^\tweak extra-offset #'(-0.3 . -1.5) -4 \shape #'((0.2 . 0.7) (-0.2 . 0.9) (0.7 . 1.2) (0.7 . 0.7)) Tie b8^~ b4 \bar "||" |
  e'2^\tweak extra-offset #'(-0.3 . 0.8) -4 b2 \bar "||" |
  \stemNeutral \shape #'((-0.3 . -0.2) (1.0 . -0.9) (1.5 . 0.9) (-0.0 . 0.2)) Slur <g c'>8_( <e b>8 <g c'>8 <e b>8 \once \override Beam.positions = #'(4.4 . 4.4) <g e'>8 <e b>8 <g e'>8 <e b>8) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.90)) \euterpes-bars "33.29 60.97 86.91 112.02" \euterpes-places "7.85 11.77 14.6 17.37 21.55 24.66 27.49 30.43 | 36.7 40.88 43.71 46.51 49.43 52.28 55.39 58.22 | 64.5 67.47 70.05 72.85 75.43 78.56 81.14 84 | 89.49 92.63 95.26 97.73 100.76 103.73 106.36 109.22"
  \once \override Beam.positions = #'(3.7 . 3.8) \shape #'((-0.3 . -1.0) (1.4 . -1.9) (-0.0 . 0.2) (-0.1 . -0.0)) Slur <fis c'>8_\tweak extra-offset #'(0 . 0.7) -3_( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <dis a>8_\tweak extra-offset #'(-0.2 . 0.8) -1^\tweak extra-offset #'(0.2 . 0.2) \open <fis c'>8 <dis a>8 <fis dis'>8^\tweak extra-offset #'(-0.2 . -1) -4_\tweak extra-offset #'(0.1 . -0.2) -3 <dis a>8 <fis dis'>8 <dis a>8) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.11) \shape #'((-0.2 . -1.8) (1.3 . -2.1) (-0.1 . 0.1) (-0.3 . -0.1)) Slur <fis c'>8_3_( \once \override Accidental.extra-offset = #'(-0.34 . 0.00) <d! a>8_\tweak extra-offset #'(0.12 . 0.69) \open^\tweak extra-offset #'(0.3 . 0.2) \open <fis c'>8 <d a>8 <fis d'>8^\tweak extra-offset #'(-0 . -1.4) -3_\tweak extra-offset #'(-0 . -0.3) -2 <d a>8 <fis d'>8 <d a>8) \bar "||" |
  \shape #'((0.2 . 2.8) (5.4 . 2.9) (5.6 . 3.0) (9.0 . 0.0)) Slur d2^\tweak extra-offset #'(-0 . -1) \open^( e2) |
  \shape #'((-0.5 . 0.3) (-1.6 . -0.6) (2.2 . 0.3) (3.9 . -1.9)) Slur f2^( f4 e4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.30)) \euterpes-bars "25.5 45.89 66.35 86.02 112.52" \euterpes-places "7.73 11.54 15.69 18.44 21.35 | 28.97 32.56 36.48 39.39 42.08 | 48.42 52.12 56.26 58.84 61.53 64.11 | 68.81 73.07 77.05 79.74 82.49 | 89.38 92.29 95.04 97.67 100.59 104.34 107.09 109.67"
  d1 |
  e1 |
  f1 |
  \shape #'((-0.7 . 0.2) (-1.2 . -0.4) (-1.3 . 1.4) (0.5 . 1.1)) Slur f4^( e4 \once \override Beam.positions = #'(0.7 . 1.4) d8^\tweak extra-offset #'(-0 . -2.3) \open f8 e4) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.8 . -0.0) (-3.1 . -1.1) (-3.0 . 1.4) (0.2 . 0.3)) Slur e8^( a8^\tweak extra-offset #'(0.5 . -1.6) -4 e8 a8 e8 gis8 e8 gis8) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.40)) \euterpes-bars "29.98 50.38 72.06 92.01 112.13" \euterpes-places "7.73 11.49 14.18 16.64 19.67 22.53 25.1 27.46 | 33.45 37.38 40.07 42.7 46.68 | 53.24 58.67 60.97 62.99 68.14 | 75.09 78 80.47 84.22 88.09 | 94.82 97.73 100.64 104.57 108.38"
  \once \override Beam.positions = #'(1.9 . 1.8) \shape #'((-0.2 . -0.2) (-0.4 . -1.0) (-1.2 . -0.1) (-0.0 . -0.0)) Slur e8^( f8 e8 f8 \once \override Beam.positions = #'(1.9 . 1.8) e8 f8 e8 f8) \bar "||" |
  \shape #'((-0.4 . -0.2) (1.7 . -0.1) (3.3 . -0.5) (4.3 . -2.3)) Slur e4^( \once \override Beam.positions = #'(2.4 . 1.8) a8 e8 e2) |
  \shape #'((-0.4 . 0.1) (-0.2 . -0.3) (2.5 . 1.0) (5.0 . -2.0)) Slur e4^( \once \override Beam.positions = #'(2.2 . 1.8) gis8 e8 e2) |
  \once \override Beam.positions = #'(1.0 . 1.4) \shape #'((0.2 . 0.4) (0.2 . -0.4) (2.5 . 0.8) (4.4 . -1.2)) Slur e8^( f8 \shape #'((-0.4 . 0.6) (-0.0 . 0.8) (0.1 . 0.9) (0.5 . 1.0)) Tie e4^~ e2) |
  \shape #'((-0.2 . -0.0) (0.6 . -0.3) (2.2 . 1.0) (4.6 . -0.4)) Slur e8^( f8 e4 e2) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.87)) \euterpes-bars "26.23 48.64 64.05 79.8 97 112.19" \euterpes-places "7.85 10.14 12.36 14.65 17.06 19.45 21.66 23.93 | 29.08 32.64 35.16 37.52 39.76 41.97 44.16 46.51 | 51.67 54.64 57.89 60.8 | 66.24 70.61 73.35 76.72 | 82.88 86.13 90.5 93.7 | 99.69 102.83 105.91 109.16"
  \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((0.2 . 0.3) (2.0 . -0.0) (-0.7 . 0.3) (0.0 . 0.0)) Slur <a, a>8_( <b, e>8 <a, a>8 <b, e>8 \once \override Beam.positions = #'(3.0 . 2.9) <a, a>8 <b, e>8 <a, a>8 <b, e>8) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.4 . 0.1) (2.5 . -0.1) (1.5 . 1.1) (0.1 . 0.2)) Slur <a, a>8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <b, gis>8 <a, a>8 <b, gis>8 \once \override Beam.positions = #'(2.9 . 3.0) <a, a>8 <c e>8 <a, a>8 <c e>8) \bar "||" |
  \shape #'((-0.5 . 0.9) (0.4 . 0.7) (0.3 . 0.7) (0.4 . 0.5)) Slur a4^( e2 a4) |
  \shape #'((-0.6 . 0.3) (-1.2 . -0.4) (-0.3 . -0.2) (-0.0 . -0.7)) Slur a4^( gis2 e4) |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.23) \shape #'((-0.7 . 0.3) (0.4 . -0.4) (-0.1 . -0.6) (0.1 . -0.2)) Slur gis4^( e4 fis4 gis4) |
  \shape #'((-0.7 . 1.3) (0.1 . 1.0) (2.2 . 1.1) (3.8 . -0.8)) Slur a4^( e4 a2) \bar "||" |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.73)) \euterpes-bars "40.52 76.51 112.46" \euterpes-places "7.17 9.47 11.38 13.51 15.69 17.77 19.79 22.08 23.88 26.29 27.97 30.32 32.4 34.75 36.54 38.67 | 43.27 45.23 47.19 49.44 52.46 54.76 56.83 58.85 60.93 62.89 64.74 66.64 68.77 70.9 72.81 74.88 | 79.2 81.27 83.23 85.25 87.16 89.34 91.47 93.38 95.57 97.7 99.43 101.39 104.36 106.38 108.46 110.36"
  \shape #'((-0.3 . -0.8) (-3.3 . -1.5) (4.7 . 1.5) (5.9 . -3.6)) Slur f4^( a4 f4 e4) |
  \shape #'((-0.7 . 0.3) (-2.8 . -0.6) (4.7 . 1.2) (5.9 . -3.4)) Slur f4^( e4 f4 e4) \bar "||" |
  \shape #'((-0.3 . -0.1) (-2.7 . -1.5) (-3.5 . 0.8) (-0.6 . -0.3)) Slur f16^( a16 f16 a16 f16 a16 f16 a16 e16 g16 e16 g16 e16 g16 e16 g16) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.33)) \euterpes-bars "40.36 76.84 112.72" \euterpes-places "7.45 10.37 12.39 14.12 17.04 18.94 20.85 22.92 24.94 26.79 28.92 30.77 32.85 34.69 36.54 38.84 | 43.27 45.4 47.42 49.66 52.46 54.26 56.16 58.18 60.31 63.34 64.96 66.87 68.83 70.68 72.64 74.71 | 79.65 82.62 84.52 86.37 88.33 91.53 93.55 95.17 97.75 99.6 101.45 103.13 105.15 106.94 108.74 110.47"
  \once \override Dots.extra-offset = #'(0.55 . -0.01) \shape #'((-0.9 . 2.7) (-3.8 . 1.5) (4.9 . 3.7) (6.1 . 0.3)) Slur f2.^( e4) \bar "||" |
  \shape #'((-0.7 . 0.2) (-1.7 . -0.4) (-0.9 . 0.1) (-0.1 . 0.0)) Slur f4^( as16 f16 as16 f16 e4 g16 e16 g16 e16) |
  \shape #'((-0.4 . -0.2) (-3.7 . -1.7) (-1.4 . 0.3) (-0.7 . -0.3)) Slur f16^( as16 f16 as16 f4 \shape #'((-0.3 . 0.3) (0.6 . 1.0) (-1.3 . 0.9) (0.0 . 0.4)) Tie ges4^~ ges16 as16 ges16 as16) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.42)) \euterpes-bars "53.02 83.4 111.99" \euterpes-places "7.57 10.71 13.68 16.31 19.9 22.42 24.89 27.69 30.94 34.64 37.16 39.52 42.09 45.51 48.03 50.5 | 56.89 61.04 64.29 67.82 71.8 74.77 77.57 80.32 | 86.77 89.62 92.26 95.34 99.15 102.85 105.43 109.24"
  \shape #'((-0.8 . 0.8) (-2.9 . 0.3) (-2.4 . 0.7) (-0.5 . 0.1)) Slur e4^\tweak extra-offset #'(-0.2 . -2.3) -2^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis16^\tweak extra-offset #'(-0.3 . -1.5) -4 e16 gis16 e16 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) dis4^\tweak extra-offset #'(-0.1 . -1.4) -1 gis16^\tweak extra-offset #'(-0.1 . -0.5) -4 fis16^\tweak extra-offset #'(0.2 . -1.6) -3 gis16 fis16) \bar "||" |
  \shape #'((0.1 . 0.2) (-2.1 . -1.2) (-1.5 . 0.1) (0.1 . -0.2)) Slur e8^\tweak extra-offset #'(-0.2 . -1.5) -2^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis8^\tweak extra-offset #'(0.2 . -0.3) -4 e8 gis8 \once \override Beam.positions = #'(2.9 . 2.9) fis8^\tweak extra-offset #'(-0.1 . -1.2) -2 a8 fis8 a8) |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.2 . -0.1) (0.0 . -0.8) (1.3 . 0.9) (-0.1 . 0.2)) Slur fis8^( a8 fis8 a8 e8 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) gis8 e8^\tweak extra-offset #'(0.4 . -0.2) -2 gis8^\tweak extra-offset #'(0.2 . -1) -4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.64)) \euterpes-bars "33.46 62.22 85.98 111.71" \euterpes-places "7.45 9.64 12.89 15.19 17.26 19.11 21.19 23.54 25.61 27.58 29.37 31.56 | 35.76 39.12 40.92 43.83 46.07 48.03 50.05 52.41 54.48 56.55 58.4 60.42 | 64.91 66.64 69.39 72.47 75.67 78.36 81.33 83.12 | 88.78 91.64 94.5 97.36 101.11 104.14 106.1 108.74"
  \stemUp e'4^\tweak extra-offset #'(-0.4 . 0.9) -4^\tweak extra-offset #'(-0.3 . -1.4) \open a'4 e'4 b'4 |
  \shape #'((-0.6 . 0.7) (3.5 . 1.6) (-0.1 . -0.8) (-0.2 . -0.2)) Slur e'4^( \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.2 . 5.2) gis'8 e'8^\tweak extra-offset #'(0.5 . -1.4) \open gis'8 } e'4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.6 . 5.6) a'8 e'8 a'8) } \bar "||" |
  a'4 e'4^\tweak extra-offset #'(-0.4 . -0.7) \open a'4 e'4 |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.1 . 4.7) gis'8 fis'8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) f'8^\tweak extra-offset #'(0.3 . -0.2) -1 } e'4^\tweak extra-offset #'(-0.2 . -0) \open \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.2 . 5.2) gis'8 fis'8 gis'8 } a'4^\tweak extra-offset #'(-0.1 . 2.8) -1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.19)) \euterpes-bars "28.47 55.1 83.23 111.76" \euterpes-places "7.68 11.49 13.56 16.81 19.11 21.47 23.77 25.9 | 30.21 35.65 38.62 41.93 46.13 49.27 51.34 53.42 | 58.35 61.26 63.06 65.02 67.09 68.94 71.63 74.55 76.56 78.41 80.1 81.94 | 84.92 88.39 91.08 93.77 95.45 97.13 99.6 103.24 104.87 106.55 108.29 110.08"
  \once \override Dots.extra-offset = #'(0.26 . -0.00) e'4.^\tweak extra-offset #'(-0.3 . 2.6) \open^\tweak extra-offset #'(-0.3 . -2.4) \open fis'8 \once \override Dots.extra-offset = #'(0.42 . -0.02) e'4. a'8 |
  \shape #'((-1.7 . -0.1) (-2.7 . 0.3) (-1.6 . 0.1) (0.2 . -0.5)) Slur e'4.^\tweak extra-offset #'(-0.3 . -1.3) \open^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fisis'8^\tweak extra-offset #'(-0.2 . 1.3) -2 \once \override Beam.positions = #'(5.2 . 5.5) gis'8^\tweak extra-offset #'(-0.2 . -1.2) -2 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) f'8 e'8 gis'8) \bar "||" |
  \shape #'((-0.2 . 0.2) (0.6 . 0.6) (-0.8 . 0.6) (0.0 . 0.2)) Tie a'4^~ \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.6 . 5.7) a'8^\tweak extra-offset #'(-0.5 . 1.6) \open e'8^\tweak extra-offset #'(0.3 . -0.1) \open \shape #'((-0.3 . -0.1) (-0.7 . 0.5) (0.5 . 0.2) (0.1 . 0.1)) Tie a'8^~ } \shape #'((-0.3 . -0.2) (0.6 . 1.0) (-0.2 . 0.7) (0.2 . 0.3)) Tie a'4^~ \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.5 . 5.7) a'8 e'8 a'8 } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.4 . 5.1) e'8^\tweak extra-offset #'(0.1 . -0.6) \open eis'8^\tweak extra-offset #'(0.3 . -0.2) -1 fis'8^\tweak extra-offset #'(0.3 . -0.2) -1 } gis'4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.5 . 4.9) e'8 eis'8 fis'8 } gis'4 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.71)) \euterpes-bars "29.54 54.14 82.06 111.76" \euterpes-places "7.68 9.98 12.16 14.74 18.89 21.41 23.6 26.18 | 32.28 34.92 37.27 39.52 43.66 46.07 48.54 50.89 | 57.4 59.02 61.21 64.01 66.42 68.77 71.46 73.99 76.51 78.81 | 85.7 88 90.41 94.11 96.46 98.7 101.23 103.52 105.93 108.06"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(6.0 . 6.1) a'8 b'8 a'8 } c''4^\tweak extra-offset #'(-0.2 . 0.6) -4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(6.2 . 6.2) a'8 b'8 a'8 } c''4 |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.2 . 5.2) f'8 g'8 f'8 } a'4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(5.3 . 5.3) f'8 g'8 f'8 } a'4 \bar "||" |
  \stemNeutral a'1 |
  f'1 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.18)) \euterpes-bars "38.34 72.81 112.41" \euterpes-places "7.79 10.76 12.61 14.52 16.59 18.5 20.46 22.36 24.38 26.4 28.36 30.32 32.12 34.02 36.04 | 41.7 44.39 47.25 49.16 50.95 52.91 55.1 56.95 59.92 62.05 63.9 66.64 68.44 70.45 | 76.4 79.31 81.38 83.29 85.42 88.73 90.8 94 96.29 98.31 100.27 102.24 104.2 106.27 108.29 110.31"
  \stemUp \once \override Accidental.extra-offset = #'(-0.11 . 0.22) bes'2 f'4 bes'4 |
  \once \override Beam.positions = #'(6.9 . 7.0) \shape #'((-0.6 . -0.4) (-3.8 . -1.8) (-3.1 . -0.4) (-0.5 . -0.4)) Slur ges'16^( as'16 \once \override Accidental.extra-offset = #'(-0.22 . 0.17) bes'16 as'16 \once \override Beam.positions = #'(6.7 . 6.8) ges'16 as'16 bes'16 as'16 \once \override Beam.positions = #'(5.5 . 6.3) \stemUp ges'16 as'16 bes'8 \stemUp \once \override Beam.positions = #'(5.6 . 6.5) \stemUp ges'16 as'16 bes'8) \stemNeutral \bar "||" |
  \stemUp \once \override Beam.positions = #'(6.6 . 6.8) \shape #'((-0.2 . -0.2) (-2.6 . -1.5) (-1.2 . -0.4) (-0.0 . -0.4)) Slur f'16^( \once \override Accidental.extra-offset = #'(-0.17 . 0.28) bes'16 f'16 bes'16 \once \override Beam.positions = #'(5.8 . 5.6) f'16 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) g'!16 f'16 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e'!16^\tweak extra-offset #'(0.1 . -3) \open \once \override Beam.positions = #'(6.5 . 6.7) f'16 bes'16 f'16 bes'16 \once \override Beam.positions = #'(5.4 . 5.5) f'16 g'16 f'16 e'16) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.40)) \euterpes-bars "44.84 78.13 111.6" \euterpes-places "7.9 9.75 11.6 13.51 16.2 19.34 21.75 24.83 26.74 28.75 30.49 32.34 35.37 38.56 40.36 43.16 | 47.47 49.44 51.23 52.97 54.98 57.68 59.41 62.38 64.35 66.19 67.88 69.67 71.41 73.03 74.77 76.51 | 80.66 83.63 85.03 86.71 88.5 91.31 92.99 94.56 96.29 98.87 100.67 102.46 104.08 106.89 108.57 110.25"
  \once \override Beam.positions = #'(5.6 . 5.7) \shape #'((-0.2 . -0.3) (-3.6 . -2.2) (3.4 . -0.6) (-0.0 . -0.3)) Slur f'16^( a'16 f'16 a'16 \once \override Beam.positions = #'(5.5 . 5.4) \once \override Accidental.extra-offset = #'(-0.22 . -0.34) fes'16 g'16 fes'16 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e'!16 \once \override Beam.positions = #'(5.9 . 5.9) fes'16 a'16 fes'16 a'16 \once \override Beam.positions = #'(5.3 . 5.4) \once \override Accidental.extra-offset = #'(-0.22 . -0.34) fes'!16 g'16 fes'16 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e'!16) \bar "||" |
  \once \override Beam.positions = #'(5.6 . 5.8) \shape #'((-0.3 . -0.0) (-1.2 . -1.4) (2.1 . 0.8) (5.0 . -3.2)) Slur f'16^( g'16 f'16 g'16 f'4 \once \override Beam.positions = #'(5.6 . 5.7) f'16 g'16 f'16 g'16 f'4) |
  \once \override Beam.positions = #'(5.6 . 5.6) \shape #'((-0.8 . -0.3) (-3.7 . -1.3) (2.7 . 1.4) (5.9 . -4.0)) Slur fes'16^( g'16 fes'16 g'16 fes'4 \once \override Beam.positions = #'(5.5 . 5.5) fes'16 g'16 fes'16 g'16 fes'4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.37)) \euterpes-bars "38.9 77.01 111.6" \euterpes-places "7.79 9.36 11.15 12.95 14.69 17.77 19.62 21.41 23.2 24.94 26.9 28.87 31.56 33.41 35.26 37.44 | 41.76 44.56 46.47 48.15 51.12 52.91 54.87 56.67 59.86 61.37 63.11 64.79 68.72 71.46 73.37 74.88 | 79.37 81.05 83.07 84.75 87.55 89.57 92.59 94.44 96.35 98.26 99.77 101.56 104.36 106.38 108.06 110.03"
  bes'4 a'4 bes'4 \once \override Accidental.extra-offset = #'(-0.22 . 0.11) ges'4 \bar "||" |
  \once \override Dots.extra-offset = #'(0.49 . 0.18) bes'2. \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e'!4^\tweak extra-offset #'(-0.2 . -0.5) \open |
  \once \override Beam.positions = #'(5.5 . 5.2) \shape #'((-0.6 . -0.2) (-2.9 . -1.2) (-0.6 . -0.2) (0.2 . -0.2)) Slur g'16^( f'16 e'16^\tweak extra-offset #'(0.5 . -2) \open f'16 \once \override Beam.positions = #'(5.6 . 5.2) g'16 f'16 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e'16 f'16 \once \override Beam.positions = #'(5.7 . 5.4) g'16 f'16 e'16 f'16 \once \override Beam.positions = #'(5.5 . 6.3) g'16 f'16 g'16 a'16) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.32)) \euterpes-bars "59.3 111.54" \euterpes-places "7.73 11.6 14.8 17.38 20.74 24.83 28.02 31.16 35.31 38.23 41.25 43.77 47.08 50.22 53.25 56.44 | 62.94 67.09 70.17 72.98 76.23 79.53 82.06 84.52 87.38 91.47 94.78 97.81 100.39 103.52 105.99 108.91"
  \once \override Accidental.extra-offset = #'(-0.22 . 0.23) \shape #'((-0.1 . -0.5) (-3.4 . -1.7) (9.3 . 0.3) (9.4 . -2.4)) Slur bes'4^( a'4 fis'4 g'4) |
  \once \override Beam.positions = #'(5.5 . 5.4) \shape #'((-0.4 . -0.3) (-3.8 . -1.1) (5.5 . 1.2) (8.4 . -2.6)) Slur g'16^( \once \override Accidental.extra-offset = #'(-0.22 . 0.06) e'!16^\tweak extra-offset #'(0.5 . -1.6) \open g'16 e'16 f'4 e'4 f'4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.59)) \euterpes-bars "59.92 111.48" \euterpes-places "8.07 11.27 14.12 17.21 20.18 23.54 26.29 29.54 33.74 37.61 40.64 43.44 46.75 50.67 53.7 56.78 | 63.5 66.81 69.5 72.42 75.33 78.69 81.55 84.3 88.56 91.7 94.39 97.02 100.16 103.3 106.16 108.85"
  \once \override Beam.positions = #'(5.0 . 6.1) \once \override Dots.extra-offset = #'(0.37 . 0.21) \shape #'((-0.4 . -0.9) (-0.5 . -1.4) (2.2 . -1.0) (0.1 . -0.3)) Slur f'8.^( a'16 \once \override Beam.positions = #'(5.2 . 6.1) \once \override Dots.extra-offset = #'(0.51 . 0.21) f'8. a'16 \once \override Beam.positions = #'(5.1 . 6.4) \once \override Dots.extra-offset = #'(0.56 . -0.03) e'8. a'16 \once \override Beam.positions = #'(5.0 . 6.2) \once \override Dots.extra-offset = #'(0.44 . 0.15) e'8. a'16) |
  \once \override Beam.positions = #'(5.1 . 5.4) \stemUp \once \override Dots.extra-offset = #'(0.45 . 0.12) \shape #'((-0.1 . -0.3) (9.2 . -0.6) (-2.3 . -0.7) (-0.1 . -0.3)) Slur f'8.^( g'16 \stemNeutral \stemUp \once \override Beam.positions = #'(5.0 . 5.6) \once \override Dots.extra-offset = #'(0.59 . 0.20) f'8. g'16 \once \override Beam.positions = #'(5.6 . 6.8) e'16 f'16 e'16 c''16^\tweak extra-offset #'(0.4 . -0.8) -4 \once \override Beam.positions = #'(5.4 . 6.9) e'16 f'16 e'16 c''16^\tweak extra-offset #'(0.8 . -0.8) -4) \bar "|." |
  } \new Voice \fixed c' {
  \time 4/4 \repeat volta 2 { \stemDown \once \override NoteColumn.force-hshift = #0.09 d2_\tweak extra-offset #'(0.1 . 0.6) \open \once \override Beam.positions = #'(-4.9 . -5.1) \once \override NoteColumn.force-hshift = #0.14 fis8 d8_\open_\tweak extra-offset #'(0.4 . -1.2) -3 fis8 d8 |
  }
  \once \override Beam.positions = #'(-5.3 . -4.6) d8 fis8 \once \override NoteColumn.force-hshift = #0.1 fis4 s2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 d2 \once \override Beam.positions = #'(-5.3 . -5.3) \once \override NoteColumn.force-hshift = #0.14 f!8 d8 f8 d8 \bar "||" |
  \once \override Beam.positions = #'(-5.3 . -4.7) d8 f8 \once \override NoteColumn.force-hshift = #0.09 f4 s2 \bar "||" |
  \once \override Beam.positions = #'(-5.1 . -4.5) \once \override NoteColumn.force-hshift = #-0.09 d8 f8 \once \override NoteColumn.force-hshift = #-0.09 f4 s2 \bar "||" |
  d2 f2 \bar "||" |
  d4 g4 s2 \bar "||" |
  \once \override Beam.positions = #'(-4.7 . -4.1) \once \override NoteColumn.force-hshift = #-0.14 \once \override Accidental.extra-offset = #'(0.39 . -0.11) es8 g8 g4 s2 \bar "||" |
  g2 \once \override NoteColumn.force-hshift = #0.1 \once \override Accidental.extra-offset = #'(0.28 . -0.11) es2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e!2_\tweak extra-offset #'(-0.1 . -0.9) -2 \once \override Beam.positions = #'(-4.7 . -4.7) \once \override NoteColumn.force-hshift = #-0.1 g8_\tweak extra-offset #'(-0.4 . -0) -4 e8_\tweak extra-offset #'(-0.4 . -0.1) -2 g8 e8 \bar "||" |
  \once \override Beam.positions = #'(-4.7 . -4.6) \once \override NoteColumn.force-hshift = #-0.14 f8 e8 f8 \shape #'((-0.1 . 0.1) (-0.4 . 0.0) (-0.1 . -0.1) (-0.1 . -0.2)) Tie a8_\tweak extra-offset #'(0.1 . 0.8) -4_~ \once \override NoteColumn.force-hshift = #0.09 a2 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-4.3 . -5.3) \once \override NoteColumn.force-hshift = #-0.09 fis8 g8 fis8 d8 \once \override Beam.positions = #'(-4.8 . -5.6) \once \override NoteColumn.force-hshift = #-0.14 fis8 eis8 fis8 d8 \bar "||" |
  s2 d4 \once \override Beam.positions = #'(-4.3 . -4.8) fis8_\tweak extra-offset #'(-0.3 . 0) -3 d8 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-4.4 . -5.5) \once \override NoteColumn.force-hshift = #-0.09 g8 fis8 f8_\tweak extra-offset #'(-0.5 . 0.1) -2 d8 \once \override Beam.positions = #'(-5.4 . -5.4) f8 d8 f8 d8 \bar "||" |
  \once \override Beam.positions = #'(-5.4 . -4.6) d8 f8 f4 s2 \bar "||" |
  e2 \once \override Beam.positions = #'(-3.8 . -4.6) a8_4 e8 \once \override NoteColumn.force-hshift = #-0.1 e4 \bar "||" |
  \once \override Beam.positions = #'(-4.8 . -4.8) e8 a8_\tweak extra-offset #'(-0.2 . 0) -4 e8 a8 e4 gis4_\tweak extra-offset #'(0.3 . -0.5) -4 \bar "||" |
  e2 \once \override NoteColumn.force-hshift = #0.19 dis2_\tweak extra-offset #'(-0.2 . -1) -1 \bar "||" |
  \stemNeutral es1 \bar "||" |
  \stemDown \once \override Accidental.extra-offset = #'(-0.39 . -0.11) es2 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fis2_\tweak extra-offset #'(0.1 . -1.1) -3 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.09 g2 \once \override Beam.positions = #'(-3.9 . -4.1) \once \override NoteColumn.force-hshift = #1 a8_\tweak extra-offset #'(-0.5 . -0.2) -4 g8 a8 g8 \bar "||" |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-4.8 . -4.3) \once \override NoteColumn.force-hshift = #-0.14 \shape #'((-0.1 . 0.2) (2.0 . -0.7) (1.9 . 0.9) (-0.2 . 0.1)) Slur e8_( fis8 \shape #'((-0.4 . -0.9) (-0.8 . -0.8) (-0.0 . -1.4) (0.4 . -0.5)) Tie g4_~ \once \override NoteColumn.force-hshift = #-0.1 g4 \once \override Beam.positions = #'(-3.7 . -3.9) \once \override NoteColumn.force-hshift = #1.04 a8_\tweak extra-offset #'(-0.7 . 1.3) -4 g8) \bar "||" |
  \once \override Beam.positions = #'(-5.0 . -4.5) \once \override NoteColumn.force-hshift = #-0.09 \shape #'((-0.3 . 0.1) (1.9 . -1.0) (1.8 . 0.5) (-0.3 . 0.0)) Slur e8_( g8 fis8 g8 \once \override Beam.positions = #'(-5.1 . -4.6) \once \override NoteColumn.force-hshift = #-0.1 e8 g8 fis8 g8) \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override Beam.positions = #'(-7.3 . -7.4) \once \override NoteColumn.force-hshift = #0.09 g,8_\tweak extra-offset #'(-0.3 . -0.3) \open b,8 g,8 b,8 \once \override Beam.positions = #'(-7.5 . -7.5) \once \override NoteColumn.force-hshift = #0.09 g,8 c8 g,8 c8 |
  \once \override Beam.positions = #'(-7.5 . -7.5) \once \override NoteColumn.force-hshift = #0.14 g,8 b,8_\tweak extra-offset #'(-0.7 . -0) -3 g,8 b,8 \once \override Beam.positions = #'(-7.6 . -7.7) c8_\tweak extra-offset #'(-0.3 . -0.1) -3 g,8 c8 g,8 \bar "||" |
  \shape #'((-0.4 . -1.5) (0.5 . -1.0) (-0.6 . -0.5) (0.3 . -1.3)) Slur g,4^\tweak extra-offset #'(0.1 . -1.9) \open_( b,4 \once \override Beam.positions = #'(-6.8 . -6.3) a,8 b,8 g,4) |
  \once \override NoteColumn.force-hshift = #-0.47 \shape #'((-0.5 . -0.5) (-0.5 . -1.4) (0.2 . -0.5) (0.2 . -0.9)) Slur g,4_( c4 \once \override Beam.positions = #'(-6.4 . -6.0) b,8 c8 g,4) |
  \once \override NoteColumn.force-hshift = #-0.1 \shape #'((-0.5 . 0.3) (0.9 . -0.5) (-2.3 . -0.5) (0.2 . 0.1)) Slur g,4_( a,4 \once \override Beam.positions = #'(-6.5 . -7.2) b,8_\tweak extra-offset #'(-0.5 . -0.3) -3 a,8_\tweak extra-offset #'(-0.5 . -0.3) -1 b,8 g,8) |
  \stemNeutral \once \override NoteColumn.force-hshift = #0.2 b,1 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.14 a,2 \once \override NoteColumn.force-hshift = #0.09 b,2 |
  \once \override NoteColumn.force-hshift = #1.29 d2_\tweak extra-offset #'(0 . -0.8) -4 \once \override NoteColumn.force-hshift = #0.19 c2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 a,2 \once \override NoteColumn.force-hshift = #0.09 b,4 c4 |
  \once \override NoteColumn.force-hshift = #0.19 b,2 \once \override NoteColumn.force-hshift = #1.28 d4_\tweak extra-offset #'(0.1 . -0.7) -4 b,4 |
  \once \override NoteColumn.force-hshift = #1.09 d2 b,4 d4 |
  \once \override NoteColumn.force-hshift = #0.24 c2 a,4 c4 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  a,4 b,4 c4 a,4 |
  \once \override NoteColumn.force-hshift = #0.28 b,2 d2_\tweak extra-offset #'(0.3 . -0.7) -4 |
  \once \override NoteColumn.force-hshift = #0.19 d2 \once \override NoteColumn.force-hshift = #0.14 b,2 |
  c4 b,4 a,4 c4 \bar "||" |
  \once \override Beam.positions = #'(-7.0 . -7.1) a,16 c16 a,16 c16 \once \override Beam.positions = #'(-7.0 . -7.1) \once \override NoteColumn.force-hshift = #-0.14 a,16 c16 a,16 c16 \once \override Beam.positions = #'(-7.1 . -7.0) a,16 c16 a,16 c16 \once \override Beam.positions = #'(-7.1 . -7.0) a,16 c16 a,16 c16 |
  \once \override Beam.positions = #'(-7.1 . -7.1) \once \override NoteColumn.force-hshift = #-0.09 a,16 c16 a,16 c16 \once \override Beam.positions = #'(-6.7 . -6.7) \once \override NoteColumn.force-hshift = #0.09 \once \override Accidental.extra-offset = #'(-0.22 . -0.17) bes,16 c16 bes,16 c16 \once \override Beam.positions = #'(-7.2 . -7.2) a,16 c16 a,16 c16 \once \override Beam.positions = #'(-6.8 . -6.7) bes,16 c16 bes,16 c16 \bar "||" |
  a,4 c4 g,4 bes,4 |
  \once \override Beam.positions = #'(-7.1 . -7.2) a,16 c16 a,16 c16 \once \override Beam.positions = #'(-7.2 . -7.3) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) as,16 c16 as,16 c16 \once \override Beam.positions = #'(-7.6 . -7.5) g,16 c16 g,16 c16 \once \override Beam.positions = #'(-7.5 . -7.5) \once \override NoteColumn.force-hshift = #0.09 g,16 c16 g,16 c16 \bar "||" |
  \once \override Beam.positions = #'(-7.3 . -7.2) \once \override NoteColumn.force-hshift = #0.14 as,16 c16 as,16 \shape #'((-0.3 . -0.5) (-0.3 . -0.8) (0.8 . -0.5) (0.4 . -0.0)) Tie c16_~ \once \override NoteColumn.force-hshift = #-0.09 c4 \once \override Beam.positions = #'(-7.7 . -7.7) g,16 bes,16 g,16 \shape #'((-0.4 . -0.2) (-0.2 . -0.2) (-0.0 . -0.3) (0.2 . -0.1)) Tie bes,16_~ \once \override NoteColumn.force-hshift = #0.09 bes,4 |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.17) as,4 \once \override Beam.positions = #'(-7.1 . -7.0) as,16 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) des16 as,16 des16 \once \override Beam.positions = #'(-7.2 . -7.2) as,16 c16^\tweak extra-offset #'(-0 . -4.4) -4 as,16 c16 as,4 |
  \once \override Beam.positions = #'(-7.7 . -7.7) \once \override Accidental.extra-offset = #'(-0.34 . -0.11) cis16_\tweak extra-offset #'(-0.4 . 0.1) -4 gis,16_\tweak extra-offset #'(-0.6 . -0.1) -1 cis16 \shape #'((-0.9 . -0.4) (-0.6 . -0.6) (-0.1 . -0.7) (0.4 . -0.2)) Tie gis,16_~ gis,4 \once \override Beam.positions = #'(-7.8 . -7.7) gis,16 bis,16_\tweak extra-offset #'(-0.7 . -0) -3 gis,16 bis,16 gis,4 \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.11) cis8_\tweak extra-offset #'(-0.3 . -0.5) -4 a,8\rest \once \override Rest.extra-offset = #'(-0.11 . -0.22) a,8\rest \once \override NoteColumn.force-hshift = #0.14 gis,8 \once \override NoteColumn.force-hshift = #-0.14 a,8_\tweak extra-offset #'(-0.5 . 0.1) -1 a,8\rest a,8\rest a,8 |
  \once \override Accidental.extra-offset = #'(-0.11 . -0.22) bis,8_\tweak extra-offset #'(-0.4 . -0.5) -3 a,8\rest \once \override Rest.extra-offset = #'(0.00 . -0.22) a,8\rest bis,8 \once \override Accidental.extra-offset = #'(-0.28 . -0.17) cis8 \once \override Rest.extra-offset = #'(-0.11 . -0.22) a,8\rest \once \override Rest.extra-offset = #'(0.06 . -0.28) a,8\rest \once \override NoteColumn.force-hshift = #0.14 gis,8_\tweak extra-offset #'(-0.6 . -0.3) -1 \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override Beam.positions = #'(-3.5 . -3.1) \shape #'((0.9 . -0.4) (5.2 . -0.4) (2.3 . 1.1) (0.1 . 0.1)) Slur a8_\tweak extra-offset #'(-0.2 . 0.1) \open_( b8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.4 . -0.1) (-0.2 . -0.3) (0.1 . -0.1) (0.4 . -0.2)) Tie cis'8_~ } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.4 . -3.4) cis'8 a8 cis'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override NoteColumn.force-hshift = #0.09 b8 cis'8 \shape #'((-0.4 . 0.0) (0.2 . -0.4) (0.2 . 0.0) (0.4 . -0.0)) Tie d'8_~ } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override NoteColumn.force-hshift = #-0.1 \once \override Beam.positions = #'(-3.2 . -3.1) d'8 b8 d'8) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.2 . -2.4) b8 cis'8 \shape #'((-0.5 . -0.8) (-0.2 . -1.1) (0.4 . -1.1) (0.3 . -0.5)) Tie d'8_~ } d'4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.2 . -3.6) cis'8 b8 a8 } cis'4 \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemDown \once \override Beam.positions = #'(-3.6 . -3.1) \shape #'((0.7 . 0.1) (2.1 . -0.2) (1.4 . 0.9) (-0.0 . 0.3)) Slur a8_\tweak extra-offset #'(-0.5 . 0.6) \open_( b8 bis8_\tweak extra-offset #'(-0 . 0.9) -2 } \stemNeutral cis'4_2 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemDown \once \override Beam.positions = #'(-3.8 . -3.2) a8 b8 bis8 } \stemNeutral cis'4) |
  \shape #'((-0.2 . 1.9) (0.4 . -0.1) (2.3 . 1.0) (0.2 . 0.7)) Slur d'4_( \once \override Accidental.extra-offset = #'(-0.34 . 0.00) b!4 d'4 \once \override NoteColumn.force-hshift = #0.09 cis'4) \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -3.3) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.1 . 0.3) (0.6 . -0.4) (5.3 . 0.4) (3.4 . 2.4)) Slur cis'8_( bis8 cis'8 d'8 \once \override Beam.positions = #'(-2.9 . -3.4) \once \override NoteColumn.force-hshift = #-0.09 cis'8 bis8 cis'4) |
  \once \override Beam.positions = #'(-3.0 . -3.5) \once \override NoteColumn.force-hshift = #1.57 d'8 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) ais8_\tweak extra-offset #'(-0.1 . 1.1) -1 \once \override Accidental.extra-offset = #'(-0.22 . 0.06) b!4_\tweak extra-offset #'(-0.1 . -0.2) -1 \once \override NoteColumn.force-hshift = #-0.09 d'2 \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((-0.2 . -0.4) (1.9 . -1.2) (-1.6 . -0.4) (0.5 . 0.0)) Slur cis'8_( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c'8_\tweak extra-offset #'(-0.6 . 0.9) -2 b8 } \stemDown \once \override NoteColumn.force-hshift = #-0.09 a4_\tweak extra-offset #'(0.2 . 1.6) \open \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override NoteColumn.force-hshift = #0.09 cis'8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) c'8 b8 } \stemDown a4) |
  \stemNeutral \once \override NoteColumn.force-hshift = #1.04 \shape #'((0.1 . 0.6) (-0.3 . -0.5) (0.9 . -0.1) (0.3 . -0.2)) Slur \shape #'((0.3 . 0.2) (1.1 . -0.1) (-0.9 . 0.4) (-0.1 . 0.1)) Tie d'4_~_( \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.1 . -3.1) \once \override NoteColumn.force-hshift = #-0.09 d'8 b8 d'8 } \once \override NoteColumn.force-hshift = #0.95 \shape #'((-0.2 . -0.5) (0.4 . -0.8) (-0.3 . -0.9) (0.2 . -0.5)) Tie d'4_~ \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'8 b8 d'8) } \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 \shape #'((-0.1 . 0.6) (0.4 . -0.1) (0.5 . -0.3) (1.0 . 0.0)) Slur c'!4_( \stemDown a4_\tweak extra-offset #'(0.5 . 2.1) \open \stemNeutral c'4 \stemDown a4) |
  \stemNeutral \shape #'((-0.1 . 1.0) (3.4 . -1.1) (1.4 . 1.0) (0.6 . 0.7)) Slur d'4_( \stemDown a4 \stemNeutral d'4 \stemDown \once \override NoteColumn.force-hshift = #0.1 a4) \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.5 . -3.5) \once \override NoteColumn.force-hshift = #-0.62 \shape #'((0.2 . 0.5) (2.6 . -0.1) (-3.7 . 0.5) (0.5 . -0.1)) Slur a8_\tweak extra-offset #'(-1.5 . 1.7) \open_( b8 a8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral b8 c'8 b8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.9 . -2.9) c'8 e'8_\tweak extra-offset #'(-0.4 . -0) -4 c'8 } \stemDown a4) |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override NoteColumn.force-hshift = #-0.33 \shape #'((0.3 . -0.0) (2.7 . -1.2) (2.2 . 0.1) (0.7 . -0.5)) Slur d'8_( e'8 d'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -2.9) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) cis'8 d'8 cis'8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'8 e'8 d'8 } \stemDown a4) \bar "||" |
  \stemNeutral \once \override NoteColumn.force-hshift = #0.09 \shape #'((0.6 . 0.1) (3.9 . -0.5) (2.6 . 0.8) (0.4 . 0.3)) Slur bes16_( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) c'!16 d'16 c'16 bes16 c'16 d'16 c'16 bes16 c'16 d'16 c'16 \once \override Beam.positions = #'(-3.2 . -2.7) bes16 c'16 d'8) |
  \once \override Accidental.extra-offset = #'(0.45 . -0.06) bes2 \once \override NoteColumn.force-hshift = #0.09 \once \override Beam.positions = #'(-2.2 . -3.1) \stemDown es'8[ bes8 ] \once \override Beam.positions = #'(-2.2 . -3.3) es'8[ bes8 ] \stemNeutral \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes4 d'4 bes4 d'4 |
  c'4 \once \override NoteColumn.force-hshift = #1.04 e'4 c'4 \once \override NoteColumn.force-hshift = #0.99 e'4 \bar "||" |
  d'4 \once \override Beam.positions = #'(-2.8 . -3.2) \once \override NoteColumn.force-hshift = #-0.09 d'16 cis'16 d'16 bes16 d'4 \once \override Beam.positions = #'(-2.5 . -3.0) d'16 cis'16 d'16 bes16 |
  \once \override NoteColumn.force-hshift = #1.08 \once \override Accidental.extra-offset = #'(1.01 . -0.06) es'4 \once \override Beam.positions = #'(-3.1 . -4.0) \once \override NoteColumn.force-hshift = #1.09 es'16 d'16 es'16 a16 \once \override NoteColumn.force-hshift = #1.05 es'4 \once \override Beam.positions = #'(-3.1 . -4.0) \once \override NoteColumn.force-hshift = #1.05 es'16 d'16 es'16 a16 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.14 \shape #'((-0.1 . 0.3) (-0.1 . -0.2) (0.7 . 0.1) (0.6 . 0.2)) Slur bes16_( d'16 bes16 d'16 bes16 es'16 bes16 es'16 \once \override NoteColumn.force-hshift = #-0.09 bes16 d'16 bes16 d'16 \once \override NoteColumn.force-hshift = #-0.1 bes16 es'16 bes16 es'16) \bar "||" |
  \shape #'((-0.1 . -0.0) (2.1 . -0.8) (0.2 . 0.1) (0.3 . 0.3)) Slur d'16_( bes16 d'16 bes16 ces'16 bes16 ces'16 bes16 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) c'16 bes16 c'16 bes16 \once \override NoteColumn.force-hshift = #0.95 des'16 bes16 des'16 bes16) |
  \stemDown \once \override NoteColumn.force-hshift = #-0.14 a4_\tweak extra-offset #'(0.3 . 1.2) \open \stemNeutral es'4 \stemDown a4 \stemNeutral es'4 \bar "||" |
  d'16 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) bes16 d'16 bes16 c'16 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es'16 c'16 es'16 \once \override Beam.positions = #'(-4.0 . -4.1) c'16 a16_\tweak extra-offset #'(-0.4 . 0.1) \open c'16 a16 bes16 d'16 bes16 d'16 |
  \once \override Accidental.extra-offset = #'(-0.34 . -0.11) bes4 \once \override Beam.positions = #'(-4.0 . -4.1) a16_\tweak extra-offset #'(-0.6 . -0.2) \open d'16 a16 d'16 \once \override Beam.positions = #'(-4.1 . -4.1) \once \override NoteColumn.force-hshift = #0.19 a16 cis'16 a16 cis'16 \once \override Beam.positions = #'(-4.1 . -4.1) \once \override NoteColumn.force-hshift = #0.09 a16 d'16 a16 d'16 \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -3.9) d'16 e'16 d'16 a16_\tweak extra-offset #'(0.2 . 0.7) \open \once \override Beam.positions = #'(-3.1 . -4.0) d'16 e'16 d'16 a16 \once \override Beam.positions = #'(-3.3 . -4.0) cis'16 d'16 cis'16 a16 cis'16 d'16 cis'16 a16 |
  \once \override Beam.positions = #'(-2.3 . -3.1) d'16 e'16 d'16 \once \override NoteColumn.force-hshift = #-0.1 b16 \once \override Beam.positions = #'(-2.1 . -3.0) d'16 e'16 d'16 \once \override NoteColumn.force-hshift = #0.09 b16 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) c'!2 \bar "|." |
  } >>
  }
  \layout { \context { \Score \omit BarNumber } }
}
