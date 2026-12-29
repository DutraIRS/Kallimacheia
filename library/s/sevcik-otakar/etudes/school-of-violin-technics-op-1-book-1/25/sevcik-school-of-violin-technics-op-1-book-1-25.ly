\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 25 (G. Schirmer, 1905), pages 33 to 34 of the scan.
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
  left-margin = 16.00\mm
  right-margin = 11.78\mm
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
  \translate #'(53.81 . -9.52) \fontsize #3.91 "25."
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
<< {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.83)) \euterpes-bars "40.06 76.71 111.78" \euterpes-places "9.5 11.38 13.27 15.27 17.28 18.94 21.05 23 24.94 26.83 28.72 30.61 32.61 34.55 36.73 38.73 | 43.65 46.74 48.57 50.46 52.34 54.18 56.41 58.64 61.33 63.27 65.33 67.1 69.22 71.17 73.05 74.94 | 79.69 81.75 83.69 86.67 88.73 90.44 92.5 94.33 97.02 98.8 100.68 102.52 104.57 106.35 108.35 110.18"
  \clef treble \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.0 . -4.0) \shape #'((0.5 . -0.0) (3.1 . 1.2) (2.7 . 2.1) (0.3 . 0.4)) Slur d'16^\tweak extra-offset #'(1.56 . 0.24) -\markup \override #'(thickness . 1.6) \draw-line #'(29.40 . 0.00) _( b a b \once \override Beam.positions = #'(-3.9 . -4.0) d' b a b \once \override Beam.positions = #'(-3.9 . -3.8) d' b a b \once \override Beam.positions = #'(-4.0 . -4.0) d' b a b) |
  }
  \once \override Beam.positions = #'(-4.0 . -3.9) \shape #'((0.7 . 0.2) (3.5 . 1.5) (-0.7 . 2.2) (-0.0 . 0.2)) Slur d'16_( bes a bes \once \override Beam.positions = #'(-4.0 . -3.8) d' bes a bes \once \override Beam.positions = #'(-4.0 . -3.9) d' bes a bes \once \override Beam.positions = #'(-3.9 . -3.9) d' bes a bes) \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -3.9) \shape #'((0.1 . 0.2) (-1.0 . 1.7) (2.8 . 1.4) (0.5 . 0.3)) Slur des'16_( a des' bes \once \override Beam.positions = #'(-4.0 . -4.0) des' a des' bes \once \override Beam.positions = #'(-3.8 . -3.8) des' a des' bes \once \override Beam.positions = #'(-3.9 . -3.9) des' a des' bes) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.84)) \euterpes-bars "39.93 75.63 111.61" \euterpes-places "8.24 10.07 11.84 14.7 16.7 18.36 20.48 22.48 25.11 26.89 28.95 30.66 32.61 34.32 36.33 38.27 | 43.31 45.14 46.97 49.88 51.72 53.43 55.55 57.38 60.47 62.3 64.3 66.19 67.96 69.91 71.91 73.85 | 78.89 81.01 82.89 85.93 87.98 89.99 91.87 93.82 96.62 98.51 100.46 102.34 104.23 106.12 108.06 110.01"
  \once \override Beam.positions = #'(-3.9 . -3.9) \once \override Accidental.extra-offset = #'(-0.69 . -0.11) \shape #'((-0.1 . 0.4) (5.3 . 1.1) (3.8 . 2.2) (0.5 . 0.2)) Slur des'16_( a des'^\tweak extra-offset #'(1 . 2.4) \open \once \override Accidental.extra-offset = #'(-0.23 . 0.00) bes \once \override Beam.positions = #'(-3.9 . -3.8) des' a des' bes \once \override Beam.positions = #'(-3.9 . -3.8) des' a des' bes \once \override Beam.positions = #'(-3.9 . -3.9) des' a des' bes) \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -4.0) \once \override Accidental.extra-offset = #'(-0.63 . -0.06) \shape #'((0.6 . 0.3) (1.2 . 1.4) (3.5 . 2.0) (0.2 . 0.2)) Slur bes16_( a bes \once \override Accidental.extra-offset = #'(-0.23 . -0.06) des' \once \override Beam.positions = #'(-3.9 . -3.9) bes a bes des' \once \override Beam.positions = #'(-4.0 . -4.0) bes a bes des' \once \override Beam.positions = #'(-4.0 . -4.0) bes a bes des') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -3.9) \once \override Accidental.extra-offset = #'(-0.63 . -0.06) \shape #'((0.7 . 0.2) (3.6 . 1.6) (2.7 . 2.1) (0.4 . 0.3)) Slur bes16_( a bes \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d'! \once \override Beam.positions = #'(-4.0 . -3.8) bes a bes d' \once \override Beam.positions = #'(-3.9 . -4.0) bes a bes d' \once \override Beam.positions = #'(-3.9 . -3.8) bes a bes d') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.35)) \euterpes-bars "40.39 75.86 111.38" \euterpes-places "8.24 10.53 12.19 14.02 15.96 18.02 20.08 22.08 24.94 27.17 29.18 31.12 32.95 34.95 36.67 38.56 | 43.53 45.99 47.77 49.6 51.6 53.55 55.66 57.44 60.18 62.36 64.3 66.07 67.96 70.08 71.97 73.85 | 79 81.01 82.89 84.72 86.61 88.56 90.5 92.28 94.28 97.71 99.65 101.6 103.43 105.6 107.72 109.84"
  \once \override Beam.positions = #'(-3.9 . -3.9) \once \override Accidental.extra-offset = #'(-0.46 . -0.17) \shape #'((0.1 . 0.2) (-1.1 . 1.4) (2.4 . 1.6) (0.1 . 0.3)) Slur bes16_( d' a d' \once \override Beam.positions = #'(-3.9 . -3.9) bes d' a d' \once \override Beam.positions = #'(-3.9 . -3.9) bes d' a d' \once \override Beam.positions = #'(-3.8 . -3.8) bes d' a d') \bar "||" |
  \once \override Beam.positions = #'(-4.0 . -4.0) \shape #'((-0.4 . 0.3) (0.4 . 1.5) (-0.4 . 2.0) (0.3 . 0.3)) Slur b!16_( d' a d' \once \override Beam.positions = #'(-4.0 . -3.9) b d' a d' \once \override Beam.positions = #'(-4.0 . -4.0) b d' a d' \once \override Beam.positions = #'(-4.0 . -4.0) b d' a d') \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.0 . 3.9) \shape #'((-0.1 . -0.4) (-2.5 . -2.1) (-3.2 . -1.2) (-0.4 . -0.7)) Slur a16^( b d' b \once \override Beam.positions = #'(4.2 . 4.2) a b d' b \once \override Beam.positions = #'(4.1 . 4.0) a^\tweak extra-offset #'(-0.1 . -3.1) \open b d' b \once \override Beam.positions = #'(4.1 . 3.9) a b d' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.05)) \euterpes-bars "40.33 76.09 111.15" \euterpes-places "7.15 9.21 11.16 13.16 15.16 17.16 19.28 21.34 23.17 26.72 28.72 30.66 32.49 34.61 36.73 38.5 | 43.25 46.4 48.23 50.11 52.23 54.18 55.95 57.84 59.9 63.16 64.93 66.88 68.88 70.82 72.71 74.43 | 79.29 81.29 83.18 84.84 86.9 88.61 90.79 92.45 94.68 97.77 99.77 101.6 103.6 105.55 107.61 109.49"
  \once \override Beam.positions = #'(4.0 . 4.1) \shape #'((0.1 . -0.2) (5.4 . -1.6) (-1.3 . -2.2) (-0.6 . -0.4)) Slur a16^( d' b d' \once \override Beam.positions = #'(4.0 . 4.0) a d' b d' \once \override Beam.positions = #'(3.9 . 4.0) a^\tweak extra-offset #'(0.1 . -3.1) \open d' b d' \once \override Beam.positions = #'(4.0 . 4.1) a d' b d') \bar "||" |
  \once \override Beam.positions = #'(3.2 . 4.1) \shape #'((-0.2 . -0.2) (-3.4 . -2.0) (1.1 . -0.7) (-0.0 . -0.3)) Slur a16^( bes a d' \once \override Beam.positions = #'(3.4 . 4.1) a bes a d' \once \override Beam.positions = #'(3.2 . 4.2) a^\tweak extra-offset #'(0.1 . -3.1) \open bes a d' \once \override Beam.positions = #'(3.4 . 4.1) a bes a d') \bar "||" |
  \once \override Beam.positions = #'(4.1 . 4.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.1 . -0.4) (-1.3 . -1.9) (-3.0 . -0.6) (-0.2 . -0.3)) Slur bes16^( a d' a \once \override Beam.positions = #'(3.9 . 4.0) bes a d' a \once \override Beam.positions = #'(4.0 . 4.0) bes a d' a \once \override Beam.positions = #'(3.9 . 4.0) bes a d' a) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.69)) \euterpes-bars "40.45 76.14 111.33" \euterpes-places "7.38 9.04 11.1 13.1 15.16 17.05 19.39 21.51 23.34 26.72 28.66 30.78 32.61 34.84 36.61 38.84 | 43.48 45.94 47.6 49.71 51.6 53.83 55.83 57.72 59.61 62.87 64.7 66.59 68.48 70.54 72.08 74.2 | 78.95 82.15 83.92 85.87 87.64 89.59 91.42 93.42 95.25 98.4 100.11 102.11 103.95 105.83 107.78 109.72"
  \once \override Beam.positions = #'(3.3 . 4.2) \shape #'((-0.4 . -0.1) (-1.4 . -0.9) (-3.3 . 0.1) (-0.3 . -0.2)) Slur b!16^( a b d' \once \override Beam.positions = #'(3.4 . 4.1) b a b d' \once \override Beam.positions = #'(3.5 . 4.1) b a b d' \once \override Beam.positions = #'(3.3 . 4.2) b a b d') \bar "||" |
  \once \override Beam.positions = #'(4.0 . 4.0) \shape #'((-0.2 . -0.3) (-3.5 . -2.0) (-0.8 . -0.4) (0.0 . -0.1)) Slur b16^( d' a d' \once \override Beam.positions = #'(4.1 . 4.1) b d' a d' \once \override Beam.positions = #'(4.1 . 4.1) b d' a d' \once \override Beam.positions = #'(3.9 . 3.9) b d' a d') \bar "||" |
  \once \override Beam.positions = #'(4.1 . 4.0) \shape #'((0.0 . -0.1) (-3.3 . -2.3) (-5.4 . -0.1) (-0.0 . -0.4)) Slur a16^\tweak extra-offset #'(-0.2 . -1.6) \open^( cis' d' cis' \once \override Beam.positions = #'(4.0 . 3.9) a cis' d' cis' \once \override Beam.positions = #'(3.9 . 4.0) a^\tweak extra-offset #'(0.1 . -2.9) \open cis' d' cis' \once \override Beam.positions = #'(3.9 . 4.1) a cis' d' cis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.47)) \euterpes-bars "40.05 75.28 111.21" \euterpes-places "7.38 9.21 12.24 14.02 16.02 17.85 19.51 21.57 23.45 26.66 28.6 30.43 32.44 34.32 36.21 38.16 | 43.02 45.08 47.08 48.97 51.03 52.97 54.86 56.81 58.81 61.96 63.79 65.56 67.56 69.56 71.28 73.51 | 78.26 81.06 83.06 84.78 86.67 88.84 90.85 92.79 95.42 97.6 99.37 101.14 103.43 105.38 107.44 109.21"
  \once \override Beam.positions = #'(3.9 . 3.9) \shape #'((-0.5 . -0.4) (-3.7 . -1.3) (2.5 . -1.0) (0.2 . -0.6)) Slur a16^( d' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c'! d' \once \override Beam.positions = #'(4.0 . 4.1) a d' c' d' \once \override Beam.positions = #'(4.0 . 3.9) a d' c' d' \once \override Beam.positions = #'(3.8 . 4.0) a d' c' d') \bar "||" |
  \once \override Beam.positions = #'(4.0 . 4.0) \shape #'((-0.0 . -0.1) (-2.4 . -1.8) (-0.7 . -1.2) (-0.0 . -0.8)) Slur a16^( d' a c' \once \override Beam.positions = #'(3.9 . 3.9) a d' a c' \once \override Beam.positions = #'(4.2 . 3.9) a d' a c' \once \override Beam.positions = #'(3.9 . 3.9) a d' a c') \bar "||" |
  \once \override Beam.positions = #'(4.1 . 3.9) \shape #'((-0.2 . -0.4) (-2.6 . -1.6) (-3.5 . -0.6) (-0.6 . -0.2)) Slur c'16^( des' c' a \once \override Beam.positions = #'(3.9 . 3.9) c' des' c' a \once \override Beam.positions = #'(3.8 . 3.8) c' des' c' a \once \override Beam.positions = #'(4.0 . 3.9) c' des' c' a) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.47)) \euterpes-bars "40.16 75.17 111.15" \euterpes-places "7.38 9.67 12.53 14.24 16.48 18.36 20.31 22.25 24.6 26.77 28.66 30.32 32.61 34.5 36.33 38.27 | 43.31 45.71 47.37 49.43 51.31 53.49 55.55 57.55 59.61 61.9 63.44 65.5 67.62 69.85 71.57 73.74 | 77.86 79.86 82.72 84.72 86.73 88.96 90.79 92.96 95.31 97.54 99.31 101.37 103.37 105.43 107.38 109.44"
  \once \override Beam.positions = #'(3.9 . 4.0) \shape #'((-0.4 . -0.8) (-1.6 . -1.8) (-1.6 . -0.7) (-0.9 . 0.0)) Slur c'16^( a \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d'! a \once \override Beam.positions = #'(4.0 . 4.0) c' a d' a \once \override Beam.positions = #'(3.9 . 4.1) c' a d' a \once \override Beam.positions = #'(4.0 . 4.0) c' a d' a) \bar "||" |
  \once \override Beam.positions = #'(4.1 . 3.9) \shape #'((-0.4 . -0.2) (-2.8 . -1.7) (-2.9 . -0.5) (0.0 . -0.1)) Slur d'16^( c' a c' \once \override Beam.positions = #'(4.2 . 3.8) d' c' a c' \once \override Beam.positions = #'(4.2 . 3.9) d' c' a c' \once \override Beam.positions = #'(4.2 . 3.7) d' c' a c') \bar "||" |
  \once \override Beam.positions = #'(4.1 . 3.9) \shape #'((-0.2 . -0.2) (2.9 . -0.8) (-2.8 . -0.7) (0.3 . -0.4)) Slur d'16^( a cis' a \once \override Beam.positions = #'(4.0 . 3.6) d' a cis' a \once \override Beam.positions = #'(4.2 . 3.8) d' a cis' a \once \override Beam.positions = #'(4.1 . 3.7) d' a cis' a) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.60)) \euterpes-bars "40.96 76.14 111.21" \euterpes-places "7.55 10.53 12.7 14.53 16.65 18.65 20.71 22.71 24.77 26.83 28.89 30.78 32.89 34.9 36.84 38.96 | 44.34 46.4 48.4 50.4 52.17 54 56.06 58.12 60.64 62.47 64.7 66.53 68.59 70.54 72.77 74.6 | 80.38 82.66 84.44 86.44 88.44 90.33 91.99 93.93 95.99 97.82 99.83 101.66 103.77 105.72 107.78 109.61"
  \stemNeutral \once \override Beam.positions = #'(-3.1 . -2.9) \shape #'((0.2 . 0.2) (3.2 . 0.9) (1.7 . 1.7) (0.6 . 0.7)) Slur b16_( cis' e'_\tweak extra-offset #'(0 . 0) -4 cis' b cis' e' cis' b cis' e' cis' b cis' e' cis') \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.1) \once \override Accidental.extra-offset = #'(-0.29 . 0.00) \shape #'((0.4 . 0.5) (-0.8 . 2.1) (2.7 . 2.1) (0.4 . 0.3)) Slur c'!16_( b c' e'_\tweak extra-offset #'(0.1 . 1) -4 \once \override Beam.positions = #'(-3.1 . -3.2) c' b c' e' \once \override Beam.positions = #'(-3.1 . -3.1) c' b c' e' \once \override Beam.positions = #'(-3.1 . -3.0) c' b c' e') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -3.1) \shape #'((0.3 . 0.4) (-0.9 . 1.4) (2.9 . 1.9) (0.6 . 0.4)) Slur e'16_( cis' b cis' \once \override Beam.positions = #'(-3.2 . -3.0) e' cis' b cis' \once \override Beam.positions = #'(-3.1 . -3.1) e' cis' b cis' \once \override Beam.positions = #'(-3.0 . -3.0) e' cis' b cis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.03)) \euterpes-bars "40.5 76.14 111.15" \euterpes-places "8.98 10.47 12.36 15.27 17.33 19.11 21.28 23.17 25.06 26.83 28.89 30.72 32.67 34.38 36.44 38.56 | 43.48 46.34 48.23 50 51.94 53.95 56.12 57.89 61.15 63.04 64.99 66.93 68.93 70.71 72.6 74.43 | 79.17 81.81 83.81 85.52 87.53 89.41 91.47 93.3 95.82 97.88 99.94 101.77 103.6 105.49 107.55 109.38"
  \once \override Beam.positions = #'(-3.2 . -3.2) \shape #'((0.6 . 0.4) (3.3 . 1.2) (3.7 . 2.1) (0.4 . 0.4)) Slur e'16_( b e' c'! \once \override Beam.positions = #'(-3.1 . -3.1) e' b e' c' \once \override Beam.positions = #'(-3.1 . -3.2) e' b e' c' \once \override Beam.positions = #'(-3.2 . -3.2) e' b e' c') \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.3 . 4.5) \shape #'((-0.3 . -0.3) (-2.6 . -2.0) (-1.1 . -0.7) (-0.3 . -0.3)) Slur b16^( cis'_\tweak extra-offset #'(-1 . -2.2) -2 e' cis' \once \override Beam.positions = #'(4.4 . 4.4) b cis' e' cis' \once \override Beam.positions = #'(4.3 . 4.4) b cis' e' cis' \once \override Beam.positions = #'(4.5 . 4.3) b cis' e' cis') \bar "||" |
  \once \override Beam.positions = #'(3.8 . 4.6) \shape #'((-0.3 . -0.4) (-1.4 . -1.7) (-5.7 . -1.6) (-0.7 . -0.4)) Slur b16^( cis' b e' \once \override Beam.positions = #'(3.8 . 4.5) b cis' b e' \once \override Beam.positions = #'(3.8 . 4.5) b cis' b e' \once \override Beam.positions = #'(3.8 . 4.5) b cis' b e') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.88)) \euterpes-bars "39.42 74.66 111.33" \euterpes-places "7.55 9.61 11.44 14.42 16.25 18.36 20.14 22.08 23.86 25.69 27.57 29.69 31.69 33.87 35.58 37.47 | 42.96 44.91 47.71 49.54 51.43 53.43 55.26 57.21 59.27 61.44 63.16 65.16 66.93 69.05 70.65 72.65 | 78.89 82.21 83.92 86.15 87.98 89.93 91.65 93.82 95.59 97.77 99.65 101.89 103.72 105.6 107.49 109.55"
  \once \override Beam.positions = #'(4.9 . 4.8) \shape #'((-0.6 . -0.6) (-3.8 . -2.0) (0.6 . -1.7) (-0.5 . -0.3)) Slur b16^( e' b c'! \once \override Beam.positions = #'(4.7 . 4.8) b e' b c' \once \override Beam.positions = #'(4.9 . 4.9) b e' b c' \once \override Beam.positions = #'(4.8 . 4.8) b e' b c') \bar "||" |
  \once \override Beam.positions = #'(4.8 . 4.9) \shape #'((-0.2 . -0.3) (-2.5 . -2.2) (-3.2 . -2.1) (-0.6 . -0.8)) Slur b16^\tweak extra-offset #'(-0.3 . -1.8) -2^( c' es' c' \once \override Beam.positions = #'(4.9 . 4.7) b c' es' c' \once \override Beam.positions = #'(4.8 . 4.8) b c' es' c' \once \override Beam.positions = #'(4.7 . 4.8) b c' es' c') \bar "||" |
  \once \override Beam.positions = #'(4.8 . 4.8) \once \override Accidental.extra-offset = #'(-0.29 . -0.06) \shape #'((-0.4 . -0.2) (-2.8 . -1.8) (-2.9 . -0.1) (0.1 . -0.2)) Slur bes16^( es' c' es' \once \override Beam.positions = #'(4.8 . 4.8) bes es' c' es' \once \override Beam.positions = #'(4.8 . 4.8) bes es' c' es' \once \override Beam.positions = #'(4.6 . 4.6) bes es' c' es') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.93)) \euterpes-bars "40.33 76.37 111.27" \euterpes-places "7.55 10.35 12.36 15.33 17.22 18.82 20.59 22.48 25.34 27.4 29.18 30.89 32.67 34.55 36.33 38.27 | 44.28 47.08 48.91 51.83 53.89 55.66 57.55 59.44 62.13 63.84 65.73 67.5 69.39 71.17 72.94 74.77 | 80.2 82.84 85.75 87.41 89.36 91.19 92.9 94.56 97.42 99.31 101.14 102.63 104.63 106.35 108.06 109.95"
  \once \override Beam.positions = #'(3.8 . 4.8) \shape #'((-0.5 . -0.3) (-1.5 . -0.9) (1.4 . -0.8) (0.3 . -0.3)) Slur c'16^( bes c' es' \once \override Beam.positions = #'(4.0 . 4.8) c' bes c' es' \once \override Beam.positions = #'(3.9 . 4.8) c' bes c' es' \once \override Beam.positions = #'(4.1 . 4.7) c' bes c' es') \bar "||" |
  \once \override Beam.positions = #'(4.7 . 4.8) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.4 . -0.7) (-1.5 . -2.2) (-2.8 . -1.0) (0.1 . -0.5)) Slur ces'16^( es' ces' bes \once \override Beam.positions = #'(4.8 . 4.8) ces' es' ces' bes \once \override Beam.positions = #'(4.7 . 4.8) ces' es' ces' bes \once \override Beam.positions = #'(4.7 . 4.9) ces' es' ces' bes) \bar "||" |
  \once \override Beam.positions = #'(4.7 . 4.9) \shape #'((-0.5 . -0.7) (-3.8 . -2.2) (-3.1 . -0.1) (-0.3 . -0.4)) Slur ces'16^( bes es' bes \once \override Beam.positions = #'(4.8 . 4.8) ces' bes es' bes \once \override Beam.positions = #'(4.8 . 4.8) ces' bes es' bes \once \override Beam.positions = #'(4.8 . 4.8) ces' bes es' bes) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.30)) \euterpes-bars "40.45 76.26 111.38" \euterpes-places "7.84 11.27 13.67 15.62 17.39 19.39 21.05 23.11 24.83 26.72 28.78 31.06 32.95 34.95 36.61 38.61 | 43.82 46.85 49.43 51.37 53.49 55.78 57.49 59.32 61.38 63.5 65.16 67.33 68.88 71.11 72.54 74.6 | 79.52 82.89 84.67 86.67 88.61 90.96 92.62 94.56 96.34 98.4 100.11 102 104 105.95 107.72 109.95"
  \once \override Beam.positions = #'(5.0 . 4.7) \once \override Accidental.extra-offset = #'(-0.29 . 0.00) \shape #'((-0.6 . -0.7) (-3.8 . -2.1) (-0.8 . -0.4) (0.0 . -0.3)) Slur c'!16^( es' bes es' \once \override Beam.positions = #'(4.8 . 4.8) c' es' bes es' \once \override Beam.positions = #'(4.7 . 4.8) c' es' bes es' \once \override Beam.positions = #'(4.7 . 4.9) c' es' bes es') \bar "||" |
  \once \override Beam.positions = #'(4.7 . 4.7) \shape #'((-0.2 . 0.0) (0.6 . -0.6) (-0.5 . -0.5) (0.3 . -0.1)) Slur c'16^\tweak extra-offset #'(-0.3 . -1.5) -2^( \once \override Accidental.extra-offset = #'(-0.29 . -0.06) es' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) b!^\tweak extra-offset #'(0.2 . -0.4) -2 es' \once \override Beam.positions = #'(4.8 . 4.8) c' es' b es' \once \override Beam.positions = #'(4.8 . 4.8) c' es' b es' \once \override Beam.positions = #'(4.8 . 4.8) c' es' b es') \bar "||" |
  \once \override Beam.positions = #'(4.7 . 4.9) \shape #'((-0.2 . -0.1) (-1.4 . -1.0) (1.8 . -1.6) (-0.6 . -0.3)) Slur c'16^( \once \override Accidental.extra-offset = #'(-0.29 . -0.06) e'! c' b \once \override Beam.positions = #'(4.7 . 4.8) c' e' c' b \once \override Beam.positions = #'(4.7 . 4.7) c' e' c' b \once \override Beam.positions = #'(4.7 . 4.7) c' e' c' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.11)) \euterpes-bars "39.47 75.46 111.38" \euterpes-places "7.72 9.27 11.38 13.44 15.22 17.22 18.99 21.22 24.03 26.2 28.09 30.09 31.92 33.52 35.47 37.76 | 42.56 44.56 47.83 49.54 51.66 53.43 55.49 57.44 60.41 62.41 64.36 66.19 68.13 69.85 71.97 73.85 | 78.32 81.29 84.27 86.04 87.98 89.82 91.65 93.42 96.39 98.28 100.34 102.06 104.12 106.12 107.89 109.61"
  \once \override Beam.positions = #'(4.8 . 4.8) \shape #'((-0.3 . -0.2) (2.5 . -1.5) (-0.7 . -0.2) (-0.0 . -0.1)) Slur e'16^( b e' c' \once \override Beam.positions = #'(4.8 . 4.8) e' b e' c' \once \override Beam.positions = #'(4.8 . 4.8) e' b e' c' \once \override Beam.positions = #'(4.8 . 4.8) e' b e' c') \bar "||" |
  \once \override Beam.positions = #'(4.9 . 3.9) \shape #'((-0.1 . -0.2) (-1.2 . -1.3) (-0.7 . -0.6) (0.2 . -0.2)) Slur e'16^( b cis' b \once \override Beam.positions = #'(5.0 . 4.0) e' b cis' b \once \override Beam.positions = #'(4.8 . 4.2) e' b cis' b \once \override Beam.positions = #'(4.7 . 4.1) e' b cis' b) \bar "||" |
  \once \override Beam.positions = #'(4.5 . 3.9) \shape #'((-0.2 . 0.0) (0.6 . -0.5) (1.3 . -0.4) (0.2 . -0.2)) Slur e'16^( cis' bis^\tweak extra-offset #'(0.3 . -0.2) -2 cis'^\tweak extra-offset #'(0.6 . -0.3) -2 \once \override Beam.positions = #'(4.8 . 4.2) e' cis' bis cis' \once \override Beam.positions = #'(4.8 . 4.1) e' cis' bis cis' \once \override Beam.positions = #'(4.7 . 4.0) e' cis' bis cis') \bar "||" |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.75)) \euterpes-bars "31.58 58.64 85.42 111.44" \euterpes-places "6.77 9.02 10.47 12.09 13.36 14.63 16.19 17.87 19.84 21.28 22.84 24.52 25.97 27.3 28.86 30.48 | 34.24 35.57 37.07 38.69 40.02 41.64 43.2 44.82 46.96 48.41 50.08 51.64 52.97 54.36 55.81 57.6 | 60.96 62.63 63.79 65.18 66.85 68.53 69.86 71.37 73.56 75.36 76.57 78.07 79.46 81.25 82.47 84.03 | 87.96 89.64 90.51 91.95 93.4 95.08 96.29 97.74 100.28 102.02 103 104.33 105.72 107.57 108.78 110.23"
  \once \override Beam.positions = #'(4.5 . 4.5) \shape #'((-0.2 . -0.1) (-0.4 . -1.1) (-0.1 . 0.8) (-0.1 . -1.0)) Slur d'16^( b! d' e' \once \override Beam.positions = #'(4.2 . 4.6) d' b d' e' \once \override Beam.positions = #'(4.3 . 4.6) d' b d' e' \once \override Beam.positions = #'(4.3 . 4.7) d' b d' e' |
  \stemNeutral d'16 b d' e' \once \override Beam.positions = #'(-3.1 . -3.2) d' b d' e' \once \override Beam.positions = #'(-3.1 . -3.2) d' b d' e' d' b d' e') \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.5 . 4.5) \shape #'((-0.1 . -0.0) (-0.4 . -0.8) (0.0 . 1.7) (-0.0 . -1.2)) Slur d'16^( e' b e' \once \override Beam.positions = #'(4.5 . 4.5) d' e' b e' \once \override Beam.positions = #'(4.6 . 4.6) d' e' b e' \once \override Beam.positions = #'(4.5 . 4.5) d' e' b e' |
  \stemNeutral d'16 e' b e' \once \override Beam.positions = #'(-3.1 . -3.1) d' e' b e' \once \override Beam.positions = #'(-3.2 . -3.2) d' e' b e' \once \override Beam.positions = #'(-3.1 . -3.1) d' e' b e') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.48)) \euterpes-bars "31.23 58.58 85.01 111.56" \euterpes-places "6.82 8.39 9.72 10.99 12.55 14.11 15.5 17.12 19.37 21.05 22.32 23.77 25.27 26.89 28.28 30.02 | 34.24 35.74 37.07 38.63 40.08 41.58 42.8 44.42 47.02 48.87 50.2 51.53 53.03 54.36 55.64 57.2 | 61.01 62.17 63.79 64.95 66.57 67.9 69.51 71.13 73.22 74.55 76.11 77.61 79.12 80.39 81.95 83.51 | 87.73 88.83 90.33 91.72 93.28 94.5 96.12 97.74 100.28 101.5 103.12 104.27 105.78 107.05 108.84 110.34"
  \stemUp \once \override Beam.positions = #'(4.5 . 4.3) \shape #'((-0.3 . -0.5) (-4.0 . -1.2) (2.5 . 0.6) (0.5 . -1.3)) Slur e'16^( d' b d' \once \override Beam.positions = #'(4.5 . 4.4) e' d' b d' \once \override Beam.positions = #'(4.6 . 4.3) e' d' b d' \once \override Beam.positions = #'(4.6 . 4.2) e' d' b d' |
  \stemNeutral \once \override Beam.positions = #'(-3.2 . -3.2) e'16 d' b d' e' d' b d' \once \override Beam.positions = #'(-3.2 . -3.2) e' d' b d' e' d' b d') \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.6 . 4.6) \shape #'((-0.1 . -0.2) (-0.3 . -1.0) (0.4 . 0.8) (0.4 . -1.7)) Slur e'16^( b e' d' \once \override Beam.positions = #'(4.5 . 4.6) e' b e' d' \once \override Beam.positions = #'(4.5 . 4.5) e' b e' d' \once \override Beam.positions = #'(4.5 . 4.5) e' b e' d' |
  \stemNeutral \once \override Beam.positions = #'(-3.2 . -3.2) e'16 b e' d' \once \override Beam.positions = #'(-3.1 . -3.1) e' b e' d' \once \override Beam.positions = #'(-3.1 . -3.1) e' b e' d' \once \override Beam.positions = #'(-3.1 . -3.1) e' b e' d') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.67)) \euterpes-bars "40.83 76.17 111.88" \euterpes-places "7.52 9.48 11.62 13.42 15.38 17.29 19.43 21.46 24.46 26.55 28.57 30.42 32.44 34.35 36.32 38.34 | 43.66 45.8 47.77 49.56 51.59 53.55 55.58 57.49 60.49 62.57 64.6 66.22 68.47 70.27 72.29 74.14 | 79 82.01 83.86 86.69 88.54 90.57 92.36 94.33 97.04 99.13 100.92 102.6 104.73 106.53 108.15 109.94"
  \stemUp \once \override Beam.positions = #'(4.5 . 4.7) \shape #'((-0.3 . -0.4) (-3.9 . -1.4) (3.7 . 1.1) (0.2 . -1.9)) Slur d'16^( b e' b \once \override Beam.positions = #'(4.7 . 4.6) d' b e' b \once \override Beam.positions = #'(4.6 . 4.6) d' b e' b \once \override Beam.positions = #'(4.6 . 4.6) d' b e' b |
  \stemNeutral d'16 b e' b d' b e' b d' b e' b d' b e' b) \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.6 . 4.6) \shape #'(((-0.3 . -0.2) (-3.6 . -2.2) (-0.4 . -0.8) (0.6 . -1.1)) ((2.0 . 2.5) (-1.5 . 0.8) (-2.8 . 2.9) (0.6 . -0.6))) Slur d'16^( es' d' bes \once \override Beam.positions = #'(4.6 . 4.5) d' es' d' bes \once \override Beam.positions = #'(4.5 . 4.5) d' es' d' bes \once \override Beam.positions = #'(4.5 . 4.5) d' es' d' bes |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.49)) \euterpes-bars "40.77 76.17 111.27" \euterpes-places "7.52 10.53 12.26 15.21 17.23 19.2 20.94 23.08 25.91 27.88 29.61 31.29 33.31 35.28 36.96 39.09 | 44.18 46.32 49.22 51.12 52.8 54.77 56.5 58.47 60.15 62.05 63.91 65.87 67.66 69.69 71.42 73.56 | 78.88 80.85 83.68 85.77 87.44 89.35 91.38 93.4 95.37 97.62 99.41 101.5 103.35 105.31 107.28 109.36"
  \stemNeutral \once \override Beam.positions = #'(-2.2 . -3.1) d'16 es' d' bes \once \override Beam.positions = #'(-2.2 . -3.4) d' es' d' bes \once \override Beam.positions = #'(-2.2 . -3.1) d' es' d' bes \once \override Beam.positions = #'(-2.2 . -3.2) d' es' d' bes) \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.7 . 4.6) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) \shape #'((0.2 . -0.4) (-1.5 . -1.8) (-1.5 . 0.6) (-0.6 . -1.7)) Slur bes16^( d' es' d' \once \override Beam.positions = #'(4.5 . 4.7) bes d' es' d' \once \override Beam.positions = #'(4.6 . 4.6) bes d' es' d' \once \override Beam.positions = #'(4.5 . 4.6) bes d' es' d' |
  \stemNeutral \once \override Beam.positions = #'(-3.2 . -2.1) bes16 d' es' d' \once \override Beam.positions = #'(-3.3 . -2.1) bes d' es' d' \once \override Beam.positions = #'(-3.2 . -2.2) bes d' es' d' \once \override Beam.positions = #'(-3.3 . -2.2) bes d' es' d') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.98)) \euterpes-bars "41.87 76.69 111.7" \euterpes-places "7.75 10.76 12.84 14.86 16.77 18.8 20.88 23.13 25.85 27.93 29.9 31.92 33.89 35.97 38.05 39.96 | 44.53 46.73 48.52 50.31 52.22 54.19 55.98 57.95 61.13 63.5 65.24 67.14 69.11 71.13 73.04 74.89 | 79.58 81.66 83.8 85.94 87.62 89.47 91.38 93.4 95.37 97.39 99.36 101.55 103.46 105.49 107.51 109.77"
  \stemUp \once \override Beam.positions = #'(4.5 . 4.7) \once \override Accidental.extra-offset = #'(-0.29 . 0.06) \shape #'((-0.3 . -0.2) (-4.0 . -1.5) (-1.9 . 1.8) (-0.8 . -1.1)) Slur b!16^( e'! b d' \once \override Beam.positions = #'(4.7 . 4.7) b e' b d' \once \override Beam.positions = #'(4.5 . 4.6) b e' b d' \once \override Beam.positions = #'(4.6 . 4.6) b e' b d' |
  \stemNeutral b16 e' b d' b e' b d' b e' b d' b e' b d') \bar "||" |
  \stemUp \once \override Beam.positions = #'(3.7 . 4.2) \shape #'(((-0.1 . -0.2) (-2.3 . -1.7) (-0.4 . -0.8) (0.5 . -0.9)) ((1.7 . -0.8) (4.4 . 0.1) (1.1 . 0.7) (0.1 . -0.2))) Slur c'16^( a c' d' \once \override Beam.positions = #'(3.8 . 4.1) c' a c' d' \once \override Beam.positions = #'(3.9 . 4.2) c' a c' d' \once \override Beam.positions = #'(3.9 . 4.3) c' a c' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.80)) \euterpes-bars "38.4 71.54 103.46 110.75" \euterpes-places "7.63 9.54 11.57 13.53 15.04 16.94 18.8 20.65 23.54 25.33 27.35 29.26 30.88 32.73 34.53 36.61 | 41.29 43.37 45.05 46.84 48.87 50.83 52.45 54.36 57.08 59.34 60.78 62.57 64.37 66.57 68.13 69.86 | 73.91 75.93 77.61 79.29 81.02 83.11 84.67 86.34 88.89 90.97 92.71 94.56 96.29 98.37 99.82 101.73 | 107.3"
  \once \override Beam.positions = #'(3.9 . 4.3) c'16 a c' d' \once \override Beam.positions = #'(3.9 . 4.3) c' a c' d' \stemNeutral \once \override Beam.positions = #'(-3.9 . -3.8) c' a c' d' \once \override Beam.positions = #'(-3.9 . -3.8) c' a c' d') \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.5 . 4.3) \shape #'((-0.1 . -0.5) (-3.8 . -1.3) (3.1 . 0.4) (-0.5 . -1.6)) Slur c'16^( d' a d' \once \override Beam.positions = #'(4.3 . 4.3) c' d' a d' \once \override Beam.positions = #'(4.3 . 4.3) c' d' a d' \once \override Beam.positions = #'(4.3 . 4.3) c' d' a d' |
  \once \override Beam.positions = #'(4.3 . 4.3) c'16 d' a d' \once \override Beam.positions = #'(4.2 . 4.2) c' d' a d' \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) c' d' a d' \once \override Beam.positions = #'(-3.8 . -3.9) c' d' a d') \bar "||" |
  s1 \bar "|." |
  } \new Voice \fixed c' {
  \time 4/4 \repeat volta 2 { \stemUp \once \override NoteColumn.force-hshift = #0.09 g'2^\tweak extra-offset #'(-0.2 . 2.6) -2 b'2 |
  }
  g'2 \once \override Accidental.extra-offset = #'(-0.17 . 0.23) bes'2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 g'2 \once \override Accidental.extra-offset = #'(-0.23 . 0.11) bes'2 \bar "||" |
  \once \override Accidental.extra-offset = #'(1.09 . 0.06) ges'2 bes'2 \bar "||" |
  \once \override Accidental.extra-offset = #'(0.92 . 0.00) ges'2 \once \override Accidental.extra-offset = #'(-0.11 . 0.23) bes'2 \bar "||" |
  \once \override Accidental.extra-offset = #'(0.97 . 0.11) ges'2 bes'2 \bar "||" |
  \once \override Accidental.extra-offset = #'(0.86 . 0.06) g'!2 \once \override Accidental.extra-offset = #'(-0.11 . 0.23) bes'2 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.09 g'2 b'!2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.1 fis2 \once \override NoteColumn.force-hshift = #1.21 a2_\tweak extra-offset #'(-0.1 . -0.3) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) f!2 \once \override NoteColumn.force-hshift = #1.26 a2_\tweak extra-offset #'(0.1 . -0.4) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 f2 \once \override NoteColumn.force-hshift = #1.25 a2_\tweak extra-offset #'(0 . -0.2) -4 \bar "||" |
  f2_\tweak extra-offset #'(-0.6 . -2.4) \open \once \override NoteColumn.force-hshift = #1.11 a2_\tweak extra-offset #'(-0.7 . -2.3) \open_\tweak extra-offset #'(0.1 . 3) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 f2 \once \override NoteColumn.force-hshift = #1.16 a2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 fis2 \once \override NoteColumn.force-hshift = #1.26 a2 \bar "||" |
  e2 \once \override NoteColumn.force-hshift = #1.46 a2_\tweak extra-offset #'(-0.1 . -0.2) -4 \bar "||" |
  e2 \once \override NoteColumn.force-hshift = #1.31 a2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 es2 \once \override NoteColumn.force-hshift = #1.31 a2 \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.29 . -0.06) es2 \once \override NoteColumn.force-hshift = #0.1 a2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 es2 \once \override NoteColumn.force-hshift = #0.09 a2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.14 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) e!2 a2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 e2 \once \override NoteColumn.force-hshift = #0.09 a2 \bar "||" |
  \stemUp e'2^\tweak extra-offset #'(-0.3 . -1.2) \open \once \override NoteColumn.force-hshift = #0.19 a'2 \bar "||" |
  e'2^\tweak extra-offset #'(-0.5 . -1.4) \open \once \override NoteColumn.force-hshift = #-0.09 a'2 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.17 e'2 a'2 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.26 e'2^\tweak extra-offset #'(0.4 . 0.5) -1 \once \override NoteColumn.force-hshift = #-0.1 a'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.14 e2_\tweak extra-offset #'(-1.1 . -4) -2 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) gis2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.1 e2 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) g!2 \bar "||" |
  e2 \once \override NoteColumn.force-hshift = #0.19 g2 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.09 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) es2 \once \override NoteColumn.force-hshift = #0.09 g2 \bar "||" |
  \once \override Accidental.extra-offset = #'(0.29 . -0.11) es2 \once \override NoteColumn.force-hshift = #0.1 g2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.19 es2 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) ges2 \bar "||" |
  es2_\tweak extra-offset #'(-0.9 . -3.5) -2 \once \override NoteColumn.force-hshift = #0.19 ges2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.15 \once \override Accidental.extra-offset = #'(0.46 . -0.11) es2 \once \override Accidental.extra-offset = #'(-0.29 . 0.00) g!2 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.1 \once \override Accidental.extra-offset = #'(0.51 . -0.12) es2 \once \override NoteColumn.force-hshift = #0.19 g2 \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.29 . -0.12) es2 \once \override NoteColumn.force-hshift = #-0.09 g2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.14 e!2 g2 \bar "||" |
  e2 \once \override Accidental.extra-offset = #'(-0.46 . -0.06) gis2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.14 e2 \once \override NoteColumn.force-hshift = #0.19 gis2 \bar "||" |
  \once \override NoteColumn.force-hshift = #0.09 e2 gis2 \bar "||" |
  e2 \once \override NoteColumn.force-hshift = #0.09 fis2 |
  \stemUp \once \override NoteColumn.force-hshift = #-1.03 e'2 \once \override Accidental.extra-offset = #'(0.23 . 0.06) gis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.14 e2 \once \override NoteColumn.force-hshift = #0.15 f!2 |
  \stemUp \once \override NoteColumn.force-hshift = #-1.03 e'2 gis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.2 e2 \once \override NoteColumn.force-hshift = #0.1 fis2 |
  \stemUp \once \override NoteColumn.force-hshift = #-1.18 e'2 gis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.19 e2 f!2 |
  \stemUp \once \override NoteColumn.force-hshift = #-1.13 e'2 gis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.19 d2 fis2 |
  \stemUp \once \override Accidental.extra-offset = #'(-0.35 . 0.00) g'!2 \once \override NoteColumn.force-hshift = #0.1 fis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.19 d2 \once \override NoteColumn.force-hshift = #0.1 f!2 |
  \stemUp g'2 \once \override NoteColumn.force-hshift = #0.09 f'!2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.2 d2 \once \override NoteColumn.force-hshift = #0.09 f2 |
  \stemUp \once \override NoteColumn.force-hshift = #-0.09 g'2 f'2 \bar "||" |
  \stemDown d2 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis2 |
  \stemUp g'2 \once \override NoteColumn.force-hshift = #0.14 fis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.14 d2 \once \override NoteColumn.force-hshift = #0.09 e2 |
  \once \override NoteColumn.force-hshift = #0.15 d2 \stemUp fis'2 \bar "||" |
  \stemDown \once \override NoteColumn.force-hshift = #0.25 d2 es2 |
  \once \override NoteColumn.force-hshift = #0.14 d2 \stemUp \once \override NoteColumn.force-hshift = #0.19 fis'2 \bar "||" |
  \stemNeutral <g, d b g'>1 \bar "|." |
  } >>
  }
  \layout { \context { \Score \omit BarNumber } }
}
