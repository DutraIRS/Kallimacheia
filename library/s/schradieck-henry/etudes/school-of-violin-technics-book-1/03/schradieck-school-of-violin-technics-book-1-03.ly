\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section III (G. Schirmer), printed page 5.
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
  left-margin = 19.52\mm
  right-margin = 15.09\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 5
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.2 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.3 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(48.03 . -13.58) \fontsize #7.3 "III."
  \translate #'(36.85 . -16.23) \fontsize #0.9 \override #'(line-width . 30.37) \justify-line { "Exercises" "on" "Two" "Strings." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.13)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.69)
  \override Staff.KeySignature.padding = #-0.01
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.10)) \euterpes-bars "41.25 71.05 102.73" \euterpes-places "12.48 14.32 15.93 17.77 19.49 21.1 22.88 24.72 26.51 28.35 30.13 31.97 34.41 36.25 37.92 39.58 | 42.97 44.63 46.36 48.02 49.63 51.53 53.07 55.03 56.64 58.48 60.2 61.81 63.89 65.79 67.45 69.53 | 74.59 76.25 77.97 79.7 81.3 83.03 84.81 86.59 88.02 89.86 91.58 93.43 95.68 97.41 99.19 101.09"
  \once \override Staff.TimeSignature.extra-offset = #'(1.2 . 0) \time 4/4 \key d \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.2) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \override Beam.positions = #'(1.3 . 2.2) \shape #'((1.1 . -0.3) (1.4 . 0.5) (3.5 . -0.6) (-0.1 . -0.4)) Slur d16^( e fis g a g fis e d e fis g a b cis' d' |
  a16 b cis' d' \once \override Beam.positions = #'(-2.3 . -3.3) e' d' cis' b \once \override Beam.positions = #'(-3.8 . -3.2) a b cis' b a g fis e) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.2 . -0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 2.1) \shape #'(((0.4 . 0.1) (2.7 . 0.9) (2.3 . -1.1) (-0.0 . 0.5)) ((1.4 . 2.4) (4.2 . 2.5) (-0.2 . -0.3) (0.1 . -0.4))) Slur d16^( fis e g \once \override Beam.positions = #'(2.9 . 2.8) fis a g e \once \override Beam.positions = #'(1.2 . 2.1) d e fis g \once \override Beam.positions = #'(-3.9 . -2.6) a b cis' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.77)) \euterpes-bars "37.77 70.13 101.19" \euterpes-places "9.39 10.94 12.66 14.44 15.99 17.83 19.55 21.22 23.06 24.66 26.51 28.23 30.43 32.15 34.17 35.96 | 42.85 44.22 46.12 47.72 49.45 51.11 52.77 54.5 56.16 57.95 59.79 61.39 63.12 64.84 66.56 68.41 | 72.57 74.23 75.83 77.56 79.28 81.06 82.79 84.33 86.18 87.78 89.5 91.41 93.78 95.62 97.59 99.31"
  \once \override Beam.positions = #'(-4.0 . -3.2) a16 cis' b d' \once \override Beam.positions = #'(-3.0 . -3.4) cis' e' d' b \once \override Beam.positions = #'(-3.7 . -3.1) a d' cis' b a g fis e) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.8 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(1.7 . 2.2) \shape #'((0.9 . 0.2) (1.1 . 0.4) (-3.8 . -0.0) (-0.3 . -0.3)) Slur d16^( fis e g \once \override Beam.positions = #'(2.8 . 2.9) fis a e g \once \override Beam.positions = #'(1.9 . 2.1) d fis e g \once \override Beam.positions = #'(2.4 . 3.0) fis a g b |
  \once \override Beam.positions = #'(-3.9 . -3.2) a16 cis' b d' cis' e' d' b \stemDown \once \override Beam.positions = #'(-3.5 . -4.2) cis' a b g \stemNeutral a fis g e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.03)) \euterpes-bars "9.21 39.76 69.39 102.61" \euterpes-places "13.02 14.68 16.52 18.13 19.67 21.45 23.12 24.78 26.45 28.29 30.01 31.74 33.34 35.01 36.73 38.33 | 41.3 42.97 44.81 46.36 48.02 49.8 51.47 53.19 55.39 57.17 58.72 60.56 62.17 63.83 65.43 67.1 | 74.65 76.37 78.09 79.76 81.48 83.14 84.75 86.65 88.37 90.22 91.94 93.49 95.27 96.93 98.72 100.56"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((0.5 . 0.2) (-3.1 . 0.8) (-3.6 . 1.4) (-0.3 . 0.1)) Slur d16^( g e a fis g e fis d g e a fis b g cis' |
  a16 d' b e' \once \override Beam.positions = #'(-3.2 . -3.1) cis' d' b cis' a b g a \once \override Beam.positions = #'(2.1 . 2.1) fis g e fis) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.8 . -0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'(((0.8 . 0.2) (3.0 . -0.2) (-0.1 . -0.9) (0.2 . -0.6)) ((2.4 . 1.8) (2.8 . 1.0) (-0.5 . -0.0) (-0.4 . 0.1))) Slur d16^( a e a g a fis a e a d a e a fis a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.59)) \euterpes-bars "38.66 72.74 101.25" \euterpes-places "9.45 11.29 13.13 14.86 16.76 18.6 20.27 22.17 23.89 25.67 27.4 29.12 31.08 33.1 34.71 36.55 | 43.56 45.46 47.01 48.85 50.64 52.6 54.38 56.04 57.89 59.97 61.63 63.41 65.79 67.63 69.42 71.2 | 74.35 76.07 77.8 79.64 81.3 83.03 84.87 86.47 88.37 89.98 91.7 93.43 95.21 96.69 98.36 100.14"
  \once \override Beam.positions = #'(-3.7 . -3.1) a16 e' b e' \once \override Beam.positions = #'(-2.9 . -2.9) d' e' cis' e' \once \override Beam.positions = #'(-3.9 . -4.0) b e' a e' \once \override Beam.positions = #'(-3.0 . -2.6) b e' cis' e') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(-2.8 . -2.9) \shape #'((1.2 . -0.6) (5.0 . 0.2) (2.1 . -1.1) (0.0 . -0.2)) Slur d'16^( e' cis' d' \once \override Beam.positions = #'(-4.0 . -4.0) b cis' a cis' \once \override Beam.positions = #'(-3.9 . -3.9) b cis' a b g a fis a |
  \once \override Beam.positions = #'(2.8 . 2.9) g16 a fis g e fis d fis e g fis a \once \override Beam.positions = #'(3.0 . 4.0) g b a cis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.46)) \euterpes-bars "9.45 40.59 70.94 102.64" \euterpes-places "13.07 14.98 16.7 18.42 20.21 21.99 23.59 25.32 27.1 28.88 30.55 32.21 34.17 36.02 37.74 39.4 | 42.2 43.92 45.76 47.43 49.27 50.99 52.66 54.38 56.16 57.89 59.85 61.63 63.89 65.55 67.45 69.12 | 75.06 76.61 78.57 80.17 81.96 83.74 85.28 87.19 88.97 90.69 92.59 94.08 96.28 98 99.73 101.45"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 0.1) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((1.3 . -0.2) (1.2 . 1.1) (-2.6 . 0.4) (-2.6 . 0.1)) Slur d'16^( e' d' fis'^4 cis' d' cis' e' b cis' b d' \stemDown \once \override Beam.positions = #'(-4.0 . -3.9) a b a cis' |
  \stemNeutral g16 a g b_\tweak extra-offset #'(-0.1 . 1.1) -4 \once \override Beam.positions = #'(2.2 . 2.9) fis g fis a \once \override Beam.positions = #'(2.0 . 2.5) e fis e g \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) a b a cis') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.9 . 0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \stemNeutral \shape #'((1.1 . 0.7) (1.5 . 0.2) (-1.4 . 0.2) (0.6 . 0.1)) Slur d'16^( b e' b \once \override Beam.positions = #'(-3.9 . -3.9) cis' a d' a \stemDown \once \override Beam.positions = #'(-4.3 . -4.3) b g cis' g \stemNeutral a fis b fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.49)) \euterpes-bars "35.63 69.95 101.19" \euterpes-places "9.39 10.99 12.6 14.03 15.51 17.29 18.9 20.33 22.11 23.71 25.32 26.92 28.88 30.43 31.97 33.58 | 39.58 41.19 44.04 45.58 48.32 49.68 52.54 53.96 56.58 58.24 59.85 61.33 64.07 65.43 67.04 68.76 | 72.27 73.75 75.3 76.84 78.33 79.99 82.79 84.21 86.71 88.26 90.87 92.48 94.73 96.46 98.83 100.32"
  \once \override Beam.positions = #'(3.0 . 2.9) \shape #'((-1.8 . 0.0) (-1.5 . -0.3) (-2.6 . 0.4) (-0.6 . -1.4)) Slur g16^( e a e \once \override Beam.positions = #'(2.1 . 2.1) fis d g d \once \override Beam.positions = #'(3.0 . 4.0) e g b d' \once \override Beam.positions = #'(-4.2 . -4.1) a d' a cis') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(4.0 . 2.5) \shape #'((0.3 . -0.2) (-3.4 . -0.8) (3.9 . 1.4) (0.4 . -1.1)) Slur d'16^( d es d e d f d fis d g d \once \override Beam.positions = #'(2.8 . 2.8) gis d a_\tweak extra-offset #'(0 . 0.6) -4 d |
  \once \override Beam.positions = #'(-3.9 . -3.9) bes16 d' a d' bes d' b d' c' d' cis' d' \once \override Beam.positions = #'(-2.5 . -3.7) dis' e' bes a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.12)) \euterpes-bars "9.63 40.59 71.65 102.61" \euterpes-places "13.43 15.15 16.58 18.07 19.61 21.28 24.07 25.5 27.04 28.71 30.31 31.91 33.4 35.01 37.68 39.28 | 43.21 44.63 46.12 47.78 50.52 52.12 54.8 56.22 57.89 59.55 62.17 63.53 65.2 66.62 68.41 69.83 | 76.13 77.74 79.22 80.71 82.25 83.92 85.46 87.07 88.55 90.22 91.52 92.89 95.45 97.05 99.37 101.03"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . -0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(-2.8 . -2.9) \shape #'((0.3 . 0.1) (4.1 . 1.2) (1.7 . -1.6) (-0.3 . -0.2)) Slur d'16^( e' cis' d' cis' d' c' d' c' d' b d' b d' bes d' |
  \once \override Beam.positions = #'(-3.9 . -4.0) bes16 d' a d' a_\tweak extra-offset #'(-0.1 . 0.5) -0 a_\tweak extra-offset #'(-0.1 . 0.9) -4 gis a gis a g a fis a e a) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.2 . -0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((0.3 . 0.3) (2.3 . 0.4) (-1.1 . 0.7) (1.0 . 0.8)) Slur d16^( a fis a g a e a fis a d a es a e a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.00)) \euterpes-bars "38.31 70.25 100.95" \euterpes-places "9.63 10.99 13.43 14.86 16.28 17.71 20.27 21.75 24.49 25.85 28.41 29.83 31.86 32.69 35.3 36.37 | 42.67 44.16 45.46 48.26 50.81 52.3 53.61 54.97 56.28 57.71 60.38 61.99 64.48 65.85 67.16 68.7 | 72.86 74.29 75.6 77.02 80.17 81.66 83.2 86.12 87.42 88.91 91.94 93.31 94.79 96.34 97.76 99.25"
  \shape #'((-2.6 . -0.1) (-1.8 . -0.9) (-5.2 . -0.7) (-0.2 . -0.1)) Slur f16^( a fis a g a gis a_\tweak extra-offset #'(-0.1 . 0.7) -4 bes a b a \stemUp \once \override Beam.positions = #'(3.8 . 3.7) c' a cis' a) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \stemNeutral \shape #'((0.8 . -0.2) (-1.1 . 0.5) (-7.7 . 1.9) (-0.2 . -0.3)) Slur d'16^( e' d' es' cis'! es' cis' d' cis' d' c' d' \once \override Beam.positions = #'(-3.6 . -3.7) bes d' a d' |
  \once \override Beam.positions = #'(4.1 . 4.1) bes16 d' e g \once \override Beam.positions = #'(2.7 . 3.1) f a g bes_\tweak extra-offset #'(-0.4 . 0.8) -4 g a fis a \once \override Beam.positions = #'(2.2 . 3.0) fis g e a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.57)) \euterpes-bars "9.87 40.18 69.03 102.61" \euterpes-places "13.43 15.27 17 18.72 20.27 21.81 23.48 25.08 26.51 28.23 30.07 31.44 33.94 35.42 37.14 38.63 | 41.78 43.44 44.99 46.59 48.08 49.98 51.47 53.19 54.74 56.46 57.89 59.79 61.87 63.47 65.08 66.8 | 74.76 76.55 78.45 80.23 81.84 83.68 85.46 87.13 88.91 90.57 92.36 94.26 95.92 97.76 99.61 101.33"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \shape #'((0.5 . 0.2) (0.6 . 0.5) (-3.5 . -0.3) (-0.3 . -0.2)) Slur d16^( g e a \once \override Beam.positions = #'(2.8 . 3.1) fis a fis b_\tweak extra-offset #'(-0.2 . 0.6) -4 g b g cis' \once \override Beam.positions = #'(-3.8 . -3.8) a cis' a d' |
  b16 d' b e' cis' e' cis' fis'^4 d' fis' d' b \once \override Beam.positions = #'(2.8 . 2.8) g e a fis) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \once \override Beam.positions = #'(2.9 . 2.8) \shape #'(((0.8 . 0.0) (3.0 . -0.1) (-0.3 . -1.3) (-0.1 . -0.7)) ((1.6 . -0.4) (4.2 . -0.4) (-2.8 . -0.2) (0.1 . -0.2))) Slur d16^( fis a_\tweak extra-offset #'(-0.2 . 0.7) -4 fis a fis b_\tweak extra-offset #'(-0.2 . 0.7) -4 fis \once \override Beam.positions = #'(3.0 . 2.8) b fis a fis \once \override Beam.positions = #'(2.9 . 3.2) a fis b_\tweak extra-offset #'(0 . 0.9) -4 fis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.83)) \euterpes-bars "39.73 70.72 101.01" \euterpes-places "9.98 11.83 13.49 15.21 17.59 19.32 20.98 22.7 24.31 25.97 27.64 29.48 32.09 33.82 35.6 37.32 | 44.22 46.06 47.72 49.39 51.11 52.83 54.38 56.16 57.83 59.43 61.04 62.76 64.48 66.09 67.63 69.53 | 72.57 74.17 75.83 77.5 80.05 81.96 83.38 85.11 86.71 88.37 90.16 91.88 94.26 95.92 97.59 99.43"
  b16_\tweak extra-offset #'(-0.1 . 0.8) -4 g b g b d' fis'^4 d' fis' d' e' cis' b a g e) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.6 . -0.0) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \once \override Beam.positions = #'(2.9 . 3.1) \shape #'((0.5 . 0.0) (0.7 . -0.0) (2.0 . -0.6) (-0.0 . -0.1)) Slur d16^( fis b_\tweak extra-offset #'(0.1 . 0.8) -4 fis a fis d fis \once \override Beam.positions = #'(3.1 . 3.0) e g b_\tweak extra-offset #'(-0 . 0.8) -4 g \once \override Beam.positions = #'(2.9 . 2.2) a g e g |
  fis16 a b cis' \once \override Beam.positions = #'(-3.8 . -3.8) d' a fis'^4 d' cis' e' b e' \once \override Beam.positions = #'(3.1 . 3.0) a b g e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.25)) \euterpes-bars "9.93 52.18 91.5 101.39" \euterpes-places "13.67 16.76 18.66 21.57 24.43 26.21 29 30.79 33.88 36.85 39.52 42.14 44.16 47.01 48.73 50.75 | 53.9 55.69 57.65 60.32 63.12 64.9 67.69 69.59 72.45 73.99 77.2 80.05 81.72 84.81 86.41 89.15 | 96.4"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \once \override Beam.positions = #'(1.0 . 2.0) \shape #'((0.2 . 0.0) (-3.3 . 1.5) (4.0 . -0.6) (0.5 . -1.0)) Slur d16^( dis e f \once \override Beam.positions = #'(2.1 . 2.8) fis g gis_\tweak extra-offset #'(-0.3 . 0.1) -4 a_\tweak extra-offset #'(-0 . 0.6) -0 bes b c' cis' \once \override Beam.positions = #'(-2.7 . -3.9) d'! dis' e' a |
  d'16 fis'^\tweak extra-offset #'(-0.1 . 0.2) -4 e' dis' \once \override Beam.positions = #'(-2.3 . -3.3) d' cis' c' b \once \override Beam.positions = #'(3.0 . 2.2) bes a_\tweak extra-offset #'(0.1 . 0.7) -0 gis_\tweak extra-offset #'(-0.2 . -0.1) -3 g_\tweak extra-offset #'(-0.2 . 0) -3 \once \override Beam.positions = #'(2.0 . 1.2) fis f e es) |
  }
  d1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
