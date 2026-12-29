\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section VI (G. Schirmer), printed page 9.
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

#(set-global-staff-size 21.00)

\paper {
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 19.33\mm
  right-margin = 14.90\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 9
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.0 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.7 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(48.13 . -12.00) \fontsize #7.6 "VI."
  \translate #'(34.55 . -14.75) \fontsize #1.1 \override #'(line-width . 31.57) \justify-line { "Exercises" "on" "Four" "Strings." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \set Staff.printKeyCancellation = ##f
  \override Staff.TimeSignature.break-visibility = #end-of-line-invisible
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.21)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.54)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.40)) \euterpes-bars "28.91 52.12 78.99 102.82" \euterpes-places "7.86 9.29 10.71 12.01 13.19 14.61 15.91 17.33 18.69 19.93 21.11 22.53 23.83 25.19 26.49 27.86 | 30.58 31.88 33.3 34.67 35.97 37.2 38.5 39.93 41.35 42.53 43.95 45.25 46.37 47.85 49.34 50.82 | 56.39 57.88 59.24 60.85 62.34 63.64 65 66.48 67.85 69.27 70.69 72.05 73.48 74.9 76.45 77.94 | 80.35 81.9 83.2 84.62 86.11 87.59 88.95 90.38 91.74 93.1 94.4 96.07 97.25 98.67 100.03 101.46"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.8 . 0) \time 4/4 \key g \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(1.2 . -0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.6 . 0.6) (-1.6 . -0.8) (-8.1 . 3.7) (0.3 . -0.1)) Slur g,16^( a, b, c \once \override Beam.positions = #'(1.2 . 2.2) d e fis g \once \override Beam.positions = #'(-3.6 . -2.6) a b c' d' \once \override Beam.positions = #'(-2.1 . -1.1) e' fis' g' a' |
  \once \override Beam.positions = #'(-0.2 . -1.1) b'16 a' g' fis' e'^4 d' c' b a_\tweak extra-offset #'(-0.2 . 0.7) -4 g fis e \once \override Beam.positions = #'(0.8 . -0.1) d_4 c b, a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.3 . -0.0) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((1.3 . 0.1) (3.5 . 1.7) (-5.1 . 2.1) (-0.0 . -1.5)) Slur g,16^( a, b, c \once \override Beam.positions = #'(1.2 . 2.2) d e fis g a g fis e \once \override Beam.positions = #'(0.8 . -0.1) d_4 c b, a, |
  \once \override Beam.positions = #'(0.3 . 1.3) b,16 c d e \once \override Beam.positions = #'(2.2 . 3.2) fis g a b \once \override Beam.positions = #'(3.4 . 2.5) c' b a g \once \override Beam.positions = #'(1.7 . 0.6) fis e d c) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.57)) \euterpes-bars "30.64 54.72 77.87 102.85" \euterpes-places "7.99 9.53 10.96 12.44 14.42 15.85 17.21 18.51 19.99 21.17 22.53 23.89 25.38 26.8 27.98 29.53 | 32.25 33.61 35.04 36.71 38.44 39.99 41.17 42.59 43.89 45.31 46.61 48.04 49.27 50.7 52 53.48 | 56.21 57.63 59.12 60.54 61.84 63.26 64.56 65.93 67.16 68.59 70.01 71.25 72.61 73.97 75.21 76.82 | 79.42 80.78 81.96 83.51 84.87 86.35 87.53 89.02 90.32 91.74 93.1 94.59 96.51 97.99 99.29 100.96"
  \once \override Beam.positions = #'(1.2 . 2.4) \shape #'((1.2 . 0.2) (6.4 . 1.4) (0.1 . -1.1) (-0.6 . -0.3)) Slur d16_(^( e fis g \once \override Beam.positions = #'(-3.7 . -2.6) a b c' d' e' d' c' b a_\tweak extra-offset #'(-0.2 . 0.5) -4 g fis e |
  \once \override Beam.positions = #'(2.5 . 3.2) fis16 g a b c' d' e' fis' \once \override Beam.positions = #'(-1.7 . -2.1) g' fis' e' d' e' fis' g' a') |
  \shape #'((2.5 . -0.1) (1.7 . -1.6) (-8.8 . 0.7) (-0.6 . -0.1)) Slur b'16^( a' g' fis' \once \override Beam.positions = #'(-2.4 . -3.0) e'^4 d' c' b \once \override Beam.positions = #'(-3.4 . -2.5) a b c' d' e' fis' g' a' |
  g'16 fis' e' d' \once \override Beam.positions = #'(3.4 . 2.7) c' b a g fis g a b c' d' e' fis')) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.56)) \euterpes-bars "28.23 50.76 77.75 102.94" \euterpes-places "8.05 9.53 10.77 12.07 13.31 14.61 15.72 17.09 18.2 19.5 20.68 22.22 23.21 24.51 25.88 27.24 | 29.78 31.01 32.38 33.74 35.04 36.4 37.51 38.75 39.99 41.47 42.71 43.95 45.31 46.37 47.66 48.96 | 55.03 56.33 57.69 59.06 60.35 61.72 63.2 64.75 66.67 68.09 69.33 70.69 72.12 73.48 74.78 76.51 | 79.48 80.97 82.27 83.75 85.12 86.48 87.72 89.26 91.12 92.67 93.91 95.33 96.75 98.05 99.35 100.84"
  \shape #'((1.3 . 0.4) (5.6 . 0.4) (-2.0 . 0.6) (-0.2 . 0.7)) Slur e'16^\tweak extra-offset #'(-0 . -0.4) -4^( d' c' b a_\tweak extra-offset #'(0.1 . 0.7) -4 g fis e \once \override Beam.positions = #'(1.7 . 2.0) d e fis g \stemUp \once \override Beam.positions = #'(3.1 . 3.8) a b c' d' |
  \stemNeutral \once \override Beam.positions = #'(3.5 . 2.6) c'16 b a g fis e d c \once \override Beam.positions = #'(0.8 . 0.8) b, d c b, a, c b, a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.5 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \shape #'((1.1 . 0.1) (10.0 . 2.9) (0.4 . -1.2) (-0.3 . -0.4)) Slur g,16^( a, b, c \once \override Beam.positions = #'(1.7 . 1.9) d e fis g \once \override Beam.positions = #'(-3.7 . -2.6) a b c' d' e' d' c' b |
  a16 g fis e \once \override Beam.positions = #'(1.9 . 2.3) d e fis g \once \override Beam.positions = #'(-3.5 . -2.6) a b c' d' e' fis' g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.40)) \euterpes-bars "29.09 52.68 78.62 102.79" \euterpes-places "8.05 9.35 10.71 12.19 13.43 14.79 16.09 17.46 18.69 19.93 21.36 22.59 24.02 25.26 26.62 28.1 | 30.77 32.13 33.43 34.73 35.97 37.39 38.75 40.11 41.41 42.77 44.07 45.37 46.74 48.04 49.34 50.64 | 56.89 58.31 59.8 60.85 62.46 63.76 64.94 66.48 67.85 69.21 70.51 71.93 73.23 74.65 75.89 77.44 | 80.6 82.08 83.26 84.68 86.17 87.59 88.95 90.32 91.62 92.98 94.15 95.64 96.94 98.36 99.54 101.15"
  \shape #'((1.2 . -0.1) (0.3 . -0.3) (-2.5 . 1.9) (-0.5 . -0.2)) Slur b'16^( a' g' fis' e' d' c' b a b c' d' e' d' c' b |
  a16 g fis e \once \override Beam.positions = #'(1.7 . 2.2) d e fis g a g fis e \once \override Beam.positions = #'(0.9 . 0.1) d c b, a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.5 . -0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((1.3 . 0.4) (6.3 . 1.3) (0.2 . -0.9) (-0.7 . -0.3)) Slur g,16^( a, g, a, b, c b, c d_\tweak extra-offset #'(0.1 . -0.2) -0 e d e fis g fis g |
  \stemDown \once \override Beam.positions = #'(-3.7 . -3.8) a16^\tweak extra-offset #'(-0 . -2) -0 b a b \stemNeutral c' d' c' d' e'^0 fis' e' fis' g' a' g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.41)) \euterpes-bars "29.22 53.11 78.8 102.85" \euterpes-places "8.29 9.53 11.02 12.26 13.62 15.04 16.28 17.64 18.82 20.12 21.48 22.78 24.02 25.44 26.87 28.1 | 30.89 32.38 33.67 34.97 36.15 37.7 39.06 40.3 41.66 43.02 44.14 45.56 46.74 48.16 49.34 50.82 | 57.26 58.5 60.05 61.28 62.71 64.13 65.43 66.92 68.03 69.45 70.75 71.99 73.42 74.84 76.26 77.56 | 80.91 82.27 83.51 84.93 86.29 87.72 89.02 90.5 91.8 93.23 94.34 95.7 97.06 98.67 99.6 101.15"
  \shape #'((2.4 . 0.3) (-0.2 . -0.7) (-5.1 . 3.2) (-0.3 . 0.6)) Slur b'16^( a' b' a' g' fis' g' fis' e'^4 d' e' d' c' b c' b |
  a16_\tweak extra-offset #'(-0 . 0.6) -4 g a g fis e fis e d_\tweak extra-offset #'(-0.2 . -0.2) -4 c d c b, a, b, a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.4 . -0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'((0.6 . -0.0) (2.9 . -0.4) (-5.0 . -0.7) (-0.1 . -0.3)) Slur g,16^( b, g, b, a, c a, c b, d b, d c e_\tweak extra-offset #'(-0 . -0.2) -4 c e_1 |
  d16 fis d fis e g e g fis a fis a g b_\tweak extra-offset #'(-0.2 . 0.4) -4 g b_\tweak extra-offset #'(-0.1 . 0.9) -1) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.15)) \euterpes-bars "30.02 53.61 77.81 102.57" \euterpes-places "8.23 9.66 10.96 12.57 13.87 15.17 16.47 17.83 19.25 20.68 21.91 23.4 24.64 26.06 27.36 28.85 | 31.63 33.12 34.36 35.97 37.14 38.63 39.87 41.35 42.65 44.01 45.44 46.86 48.22 49.46 50.88 52.25 | 55.77 57.2 58.5 59.74 61.22 62.65 64.01 65.37 66.67 68.09 69.7 70.88 72.36 73.48 75.03 76.39 | 79.61 81.15 82.52 83.88 85.49 86.79 88.21 89.57 91.12 92.61 94.03 95.33 96.94 98.49 99.91 101.33"
  \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((1.0 . 0.3) (3.4 . 1.8) (2.7 . 0.1) (0.2 . 0.3)) Slur a16^( c' a c' b d' b d' c' e' c' e' d' fis'^4 d' fis'^\tweak extra-offset #'(0.2 . 0.1) -1 |
  e'16 g' e' g' fis' a' fis' a' g' b' g' b' a' c''^\tweak extra-offset #'(0 . -1.2) -4 a' c'') |
  \shape #'((1.2 . -0.3) (-2.4 . -1.6) (3.5 . -1.3) (-0.1 . -0.1)) Slur b'16^( g' b' g' a' fis' a' fis' g' e' g' e' fis'^1 d' fis'^4 d' |
  e'16^\tweak extra-offset #'(-0 . -0.2) -4 c' e' c' d' b d' b \once \override Beam.positions = #'(-3.9 . -3.9) c' a c' a b_\tweak extra-offset #'(-0.2 . 1.1) -4 g b_\tweak extra-offset #'(-0.3 . 0.8) -4 g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.10)) \euterpes-bars "28.97 51.56 76.94 101.33" \euterpes-places "8.17 9.59 11.08 12.38 13.99 14.92 16.28 17.46 18.88 20.12 21.48 22.72 24.08 25.32 26.87 28.23 | 30.52 31.76 33.06 34.48 35.9 36.96 38.38 39.56 41.17 42.22 43.58 44.82 46.12 47.11 48.66 50.08 | 55.59 56.95 58.06 59.36 61.59 62.95 64.32 65.49 66.73 68.09 69.39 70.82 71.99 73.29 74.65 75.77 | 78.55 80.04 81.09 82.7 84.68 86.23 87.34 88.71 90.25 91.55 92.92 94.28 95.58 97.13 98.49 99.91"
  \shape #'((0.1 . -0.1) (-2.3 . -0.6) (-0.2 . 0.9) (-0.7 . 0.5)) Slur a16_\tweak extra-offset #'(0 . 0.6) -4^( fis a fis g e g e fis d fis d e_\tweak extra-offset #'(-0 . -0.4) -1 c e_\tweak extra-offset #'(-0 . -0.4) -4 c |
  d16 b, d b, c a, c a, b, g, b, g, a, d a, d) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.5 . -0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(1.0 . 2.0) \shape #'((1.1 . 0.1) (6.0 . 1.2) (-5.9 . 1.5) (-1.1 . -0.6)) Slur g,16^( b, d fis \once \override Beam.positions = #'(-3.9 . -3.1) g b d' b c' e' c' g \once \override Beam.positions = #'(2.1 . 2.1) e g e c |
  \once \override Beam.positions = #'(2.1 . 3.1) b,16 d g b d' g' b' g' \once \override Beam.positions = #'(-2.5 . -3.8) fis' d' c' a \once \override Beam.positions = #'(1.6 . 0.6) fis d c a,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.98)) \euterpes-bars "7.3 39.56 69.95 102.6" \euterpes-places "10.77 12.57 14.18 15.72 17.58 19 20.74 22.53 24.14 26.74 28.41 30.89 32.56 35.04 36.58 38.07 | 41.17 42.65 44.38 46.98 49.4 51.01 52.56 54.23 55.77 57.63 60.29 61.84 63.57 65.12 66.85 68.53 | 71.93 73.35 75.09 76.7 78.31 79.98 81.77 83.14 84.99 87.9 89.45 92.11 93.6 96.38 98.18 100.1"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . -0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(0.7 . 2.0) \shape #'((0.6 . 0.7) (-2.9 . 1.3) (3.6 . -0.7) (-0.1 . 1.1)) Slur g,16^( b, d fis \once \override Beam.positions = #'(2.3 . 1.0) g e d b, \once \override Beam.positions = #'(0.9 . 2.5) a, cis e gis a g fis e |
  \once \override Beam.positions = #'(2.3 . 3.5) d16 fis a c'! \once \override Beam.positions = #'(-2.9 . -2.9) d' e' c' e' d' e' c'! d') \once \override Beam.positions = #'(-3.7 . -3.8) \shape #'((-1.6 . 2.3) (-1.9 . 1.0) (-0.8 . 0.0) (-0.1 . 0.2)) Slur b^( c' a b) |
  \once \override Beam.positions = #'(-4.0 . -3.0) \shape #'(((0.3 . -0.1) (-0.8 . 1.0) (-2.8 . 1.9) (-0.1 . -0.2)) ((1.2 . 1.2) (-0.1 . -1.1) (-5.0 . 2.5) (-0.0 . -0.2))) Slur g16^( b d' fis' g' e' d' b \once \override Beam.positions = #'(-3.8 . -2.2) a cis' e' gis' a' g' fis' e' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.69)) \euterpes-bars "36.95 68.03 100.9" \euterpes-places "8.11 9.78 11.45 13.99 15.91 17.46 20.06 21.6 23.34 24.95 26.62 28.23 29.78 31.45 33.12 34.79 | 40.98 42.65 44.32 45.99 48.47 50.08 51.75 53.36 55.03 56.7 58.19 59.86 61.53 63.08 64.81 66.42 | 70.14 71.93 73.54 75.21 77.75 80.66 83.44 85.12 86.54 88.09 89.7 91.55 93.29 94.83 96.44 98.3"
  \once \override Beam.positions = #'(-2.3 . -0.9) d'16 e' fis' g'! a' b' c''!^\tweak extra-offset #'(-0.1 . -1) -4 a' \once \override Beam.positions = #'(-2.3 . -3.5) fis' d' c' a \once \override Beam.positions = #'(1.8 . 0.8) fis d c a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.7 . -0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \once \override Beam.positions = #'(1.1 . 2.4) \shape #'((0.3 . 0.2) (-1.0 . -0.2) (-4.0 . 1.9) (-0.1 . -0.0)) Slur g,16^( b, d g \once \override Beam.positions = #'(-3.1 . -1.8) b d' g' b' \once \override Beam.positions = #'(-1.4 . -2.7) a' fis' d' c' \once \override Beam.positions = #'(2.7 . 1.8) a fis d c) |
  \once \override Beam.positions = #'(1.8 . 3.1) \shape #'((0.2 . -0.6) (0.5 . -0.0) (-2.4 . 1.4) (0.1 . -0.4)) Slur b,16^( d g b \once \override Beam.positions = #'(-2.3 . -3.1) d' cis' c' b a g fis e \once \override Beam.positions = #'(0.9 . 0.0) d c b, a,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.09)) \euterpes-bars "6.81 30.39 51.87 76.39 101.15" \euterpes-places "10.46 11.89 13.25 14.18 15.6 17.02 18.14 19.5 20.74 22.16 23.15 24.58 25.81 27.11 28.41 29.47 | 31.88 33.06 34.36 35.72 36.96 38.32 39.49 40.61 42.03 43.33 44.57 45.87 47.17 48.28 49.65 51.01 | 53.48 54.97 56.15 57.51 59.36 60.54 61.84 63.14 64.38 65.74 67.97 69.39 71.19 72.43 73.54 75.03 | 77.94 79.3 81.77 83.2 85.05 86.54 87.78 89.08 90.32 91.68 93.04 94.28 95.76 97 98.55 99.97"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . -0.3) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \shape #'((0.9 . -0.3) (2.7 . 0.4) (0.7 . -1.0) (-0.2 . -0.6)) Slur g,16^( b, d g \once \override Beam.positions = #'(3.2 . 2.1) b g d b, \once \override Beam.positions = #'(1.4 . 2.7) a, c fis a \once \override Beam.positions = #'(3.6 . 2.4) c' a fis c |
  \once \override Beam.positions = #'(2.2 . 3.3) b,16 d g b \once \override Beam.positions = #'(3.7 . 2.6) d' b g d \once \override Beam.positions = #'(2.5 . 3.6) c e g c' \once \override Beam.positions = #'(4.2 . 3.3) e' c' g e) |
  \once \override Beam.positions = #'(2.8 . 4.1) \shape #'((-0.0 . -1.1) (-0.4 . -0.6) (-2.6 . 1.7) (0.0 . -1.0)) Slur d16^( fis a d' fis' d' a fis e g cis' e' \once \override Beam.positions = #'(-2.9 . -3.8) g' e' cis' g |
  fis16 a c'! d' \once \override Beam.positions = #'(-1.0 . -0.7) fis' a' c'' a' \once \override Beam.positions = #'(-2.4 . -3.6) fis' d' c' a \once \override Beam.positions = #'(1.8 . 0.9) fis d c a,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.87)) \euterpes-bars "6.75 37.2 68.53 102.42" \euterpes-places "10.34 12.13 13.68 15.29 16.78 18.32 19.93 21.29 22.97 25.57 27.05 28.66 31.26 32.87 34.17 35.84 | 39.18 41.78 43.27 44.82 46.3 47.97 49.46 51.13 54.16 56.76 59.18 60.66 62.15 63.95 65.43 66.98 | 70.82 72.36 74.04 75.64 77.19 78.68 80.47 81.96 83.51 86.17 88.77 90.63 92.73 95.52 98.55 100.03"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . -0.2) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(1.0 . 2.3) \shape #'((1.0 . -0.6) (-2.6 . -0.3) (3.7 . -1.2) (0.1 . -0.6)) Slur g,16^( b, d g \once \override Beam.positions = #'(3.0 . 1.5) b g d b, g, bes, d g \once \override Beam.positions = #'(3.1 . 1.8) bes g d a, |
  \once \override Beam.positions = #'(1.2 . 2.4) g,16 cis e g \once \override Beam.positions = #'(3.0 . 2.0) a g e cis \once \override Beam.positions = #'(1.0 . 2.2) g, c es fis \once \override Beam.positions = #'(2.6 . 1.6) a fis es c) |
  \once \override Beam.positions = #'(0.8 . 2.0) \shape #'(((1.2 . 0.7) (1.8 . -0.1) (-0.5 . 0.2) (-0.1 . -0.3)) ((0.5 . -1.1) (2.5 . 0.3) (-3.8 . 1.0) (-1.1 . 0.4))) Slur g,16^( b, d fis g d b, a, \once \override Beam.positions = #'(-0.0 . 1.2) g, bes, cis e g bes cis' e' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.69)) \euterpes-bars "35.71 68.22 95.39 101.71" \euterpes-places "8.17 9.78 11.45 12.81 14.49 17.09 18.82 20.24 21.67 24.14 25.81 27.36 28.91 30.52 32 33.67 | 40.48 43.02 44.57 47.36 48.84 50.45 51.94 54.6 56.02 57.57 59.06 60.54 61.96 64.01 65.49 66.92 | 69.45 71.62 73.35 74.72 76.33 77.87 79.42 81.65 83.2 85.24 86.91 88.4 89.94 91.37 92.79 94.4 | 99.23"
  \once \override Beam.positions = #'(-1.1 . -1.1) g'16 fis' c'' a' fis' es' c' a \once \override Beam.positions = #'(1.9 . 0.3) fis es c a, es_\tweak extra-offset #'(0 . -0.3) -4 d_\tweak extra-offset #'(0.1 . -0.3) -4 c a,) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.9 . 0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((1.1 . 0.7) (3.2 . 1.5) (-1.7 . 0.1) (-0.1 . -0.4)) Slur g,16^( ais, b, cis d fis g ais b fis g ais \once \override Beam.positions = #'(-3.2 . -2.5) b cis' d' fis') |
  \once \override Beam.positions = #'(-1.0 . -0.3) \shape #'((1.5 . 0.3) (1.2 . -0.3) (-4.3 . 1.0) (-0.8 . 0.3)) Slur g'16^( ais' b' ais' b' fis' g' cis'^\tweak extra-offset #'(-0.2 . -1.1) -3 d'_\tweak extra-offset #'(-0.2 . 1.9) -3 ais_\tweak extra-offset #'(-0.1 . 0.8) -1 b fis \once \override Beam.positions = #'(2.0 . 1.8) g cis_\tweak extra-offset #'(-0.2 . 0.1) -4 d_4 b,) |
  }
  g,1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
