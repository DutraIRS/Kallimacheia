\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section IV (G. Schirmer), printed page 6 to 7.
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
  left-margin = 20.26\mm
  right-margin = 15.83\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 6
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.6 \lower #11.8 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #11.3 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.1 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(49.00 . -14.97) \fontsize #8.6 "IV."
  \translate #'(4.84 . -18.71) \fontsize #0.2 \override #'(line-width . 98.12) \justify-line { "Exercises" "to" "be" "practised" "with" "wrist-movement" "only," "keeping" "the" "right" "arm" "perfectly" "quiet." }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.81)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.65)) \euterpes-bars "53.77 100.27" \euterpes-places "8.72 11.48 14.31 16.84 19.85 22.62 25.21 28.09 30.8 33.86 36.57 39.16 42.05 44.76 47.88 50.53 | 56.24 59.19 61.9 64.78 67.55 70.2 73.03 75.8 78.51 81.51 83.98 86.93 89.93 92.64 95.41 98.18"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.9 . 0) \time 4/4 \key d \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(-0.2 . 0.8) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.7 . 0.7) (-2.8 . 1.5) (0.1 . -1.7) (-0.7 . 0.1)) Slur d16_( d' e d' fis d' g d' \stemUp \once \override Beam.positions = #'(4.0 . 4.0) a_\tweak extra-offset #'(-0 . 0.6) -4 d' g d' \stemNeutral fis d' e d' |
  d16 d' fis d' e d' g d' fis d' a d' g d' e d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.48)) \euterpes-bars "7.89 55.3 99.85" \euterpes-places "11.54 14.31 17.02 19.79 22.44 25.32 27.97 30.8 33.69 36.51 39.22 41.99 44.7 47.47 50.06 52.89 | 56.95 59.78 62.55 65.31 67.85 70.73 73.68 76.39 79.27 81.8 84.87 87.46 90.28 93.05 95.7 98.35"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . 0.9) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((0.8 . 1.0) (-2.7 . 2.4) (3.0 . -0.9) (-0.4 . 0.7)) Slur d16_( d' fis d' e d' d d' e d' g d' fis d' e d' |
  fis16 d' a d' g d' fis d' e d' g d' fis d' e d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.53)) \euterpes-bars "7.83 55.36 99.74" \euterpes-places "11.6 14.19 16.96 19.73 22.32 25.15 28.15 30.74 33.57 36.57 39.28 41.93 44.7 47.29 50.06 52.95 | 57.07 59.66 62.37 65.2 67.85 70.61 73.44 76.27 79.09 81.74 84.63 87.4 90.11 92.93 95.64 98.29"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . 0.9) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(4.1 . 4.1) \shape #'((0.8 . 0.4) (-2.7 . 0.4) (2.1 . 0.9) (-1.5 . 0.1)) Slur d16_( d' cis' d \once \override Beam.positions = #'(4.7 . 4.7) d' d e' d \once \override Beam.positions = #'(4.1 . 3.6) d' d cis' d \once \override Beam.positions = #'(3.4 . 2.8) b d a d |
  \once \override Beam.positions = #'(4.1 . 4.1) b16 d d' d cis' d b d \once \override Beam.positions = #'(4.8 . 4.7) cis' d e' d \once \override Beam.positions = #'(4.3 . 3.9) d' d cis' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.53)) \euterpes-bars "8.48 56.01 100.09" \euterpes-places "12.07 14.96 17.43 20.08 22.85 25.5 28.27 30.92 33.63 36.51 39.22 41.7 44.35 47.23 51 53.53 | 57.89 60.6 63.25 66.14 68.67 71.32 74.03 77.03 79.68 82.39 85.04 87.69 90.34 92.99 95.7 98.35"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . 1.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(4.1 . 2.0) \shape #'((-0.3 . 0.6) (-3.8 . 1.0) (1.8 . -0.3) (-1.7 . 0.3)) Slur d'16_( d e d fis d g d \once \override Beam.positions = #'(4.1 . 4.1) a_\tweak extra-offset #'(-0.1 . 0.5) -0 d d' d cis' d c' d |
  \once \override Beam.positions = #'(3.1 . 2.1) b16 d fis d \once \override Beam.positions = #'(2.8 . 2.8) g d a_\tweak extra-offset #'(0 . 0.6) -0 d \once \override Beam.positions = #'(4.1 . 4.1) b d d' d \once \override Beam.positions = #'(4.7 . 4.8) cis' d e' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.59)) \euterpes-bars "8.42 53.48 100.09" \euterpes-places "12.19 14.55 17.14 19.55 22.2 24.79 27.21 29.68 33.51 35.98 38.46 40.93 43.35 45.94 48.35 50.94 | 56.66 59.25 62.96 65.49 67.96 70.61 73.03 75.5 77.98 80.57 83.04 85.51 88.05 90.52 94.11 97.71"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.9) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(4.8 . 4.7) \shape #'((-0.6 . 0.4) (-4.2 . -2.2) (2.3 . -2.6) (-1.2 . 0.2)) Slur d'16_( d e' d' \once \override Beam.positions = #'(4.1 . 4.0) cis' d d' cis' \once \override Beam.positions = #'(4.0 . 4.1) c' d d' c' \once \override Beam.positions = #'(3.8 . 3.7) b d c' b |
  bes16 d c' bes a d bes a g fis e fis \once \override Beam.positions = #'(2.4 . 3.8) g a b cis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.49)) \euterpes-bars "8.36 56.01 100.03" \euterpes-places "12.01 14.78 17.14 19.91 22.44 25.32 27.86 30.8 34.69 37.34 39.93 42.46 45.05 47.59 50.47 53.06 | 58.66 61.07 63.78 65.96 68.73 71.2 73.68 75.97 78.62 81.1 83.75 86.16 89.87 92.35 94.76 97.35"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 1.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(4.2 . 4.2) \shape #'((-0.6 . 0.5) (-4.0 . -0.1) (-0.2 . -0.9) (-1.1 . 0.4)) Slur d'16_( d cis' d' \once \override Beam.positions = #'(4.8 . 3.2) e' d a_0 d \once \override Beam.positions = #'(4.1 . 4.0) c' d b c' \once \override Beam.positions = #'(4.2 . 2.7) d' d g d |
  bes16 d g d \once \override Beam.positions = #'(2.1 . 2.0) e d g d \once \override Beam.positions = #'(4.3 . 4.3) bes d d' d \once \override Beam.positions = #'(4.6 . 4.5) cis'! d e' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.23)) \euterpes-bars "8.36 54.77 99.85" \euterpes-places "12.13 14.66 17.2 19.79 22.2 24.74 27.33 29.86 32.16 34.98 37.46 41.05 44.41 46.82 49.35 51.83 | 57.19 59.48 62.02 64.61 66.96 69.44 72.09 74.68 77.03 79.62 82.1 86.04 89.64 92.11 94.58 97.12"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 1.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(4.0 . 2.9) \shape #'((0.4 . -0.4) (-3.1 . 0.1) (-2.2 . 1.5) (0.2 . -1.2)) Slur d'16^( d fis a \once \override Beam.positions = #'(4.3 . 4.1) cis' d' d d' \once \override Beam.positions = #'(4.0 . 3.4) cis' d g bes \once \override Beam.positions = #'(-2.8 . -3.6) cis' e' bes cis' |
  \once \override Beam.positions = #'(4.2 . 3.1) d'16 d fis a \once \override Beam.positions = #'(4.3 . 4.3) cis' d' d d' \once \override Beam.positions = #'(3.8 . 3.2) cis' d g bes \once \override Beam.positions = #'(-3.1 . -3.1) cis' e' bes cis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.49)) \euterpes-bars "8.6 54.95 100.09" \euterpes-places "12.31 14.66 17.08 19.55 21.91 25.38 27.62 29.8 32.39 36.04 39.69 42.05 44.41 48.12 50.3 52.59 | 56.71 60.54 64.31 66.31 68.73 71.26 74.85 77.15 79.51 81.86 86.16 88.58 90.76 93.11 95.41 97.76"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 1.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \once \override Beam.positions = #'(4.1 . 2.4) \shape #'((-0.4 . 1.1) (-3.9 . -0.6) (2.1 . -1.3) (-1.4 . 0.3)) Slur d'16_( a fis d \once \override Beam.positions = #'(4.5 . 2.6) d' bes g d \once \override Beam.positions = #'(4.5 . 2.6) d' b gis d d' c' a d |
  \once \override Beam.positions = #'(4.4 . 3.1) d'16 cis'! bes d \once \override Beam.positions = #'(4.7 . 3.6) e' d' b d \stemUp \once \override Beam.positions = #'(4.8 . 3.2) e' d' bes g \stemNeutral \once \override Beam.positions = #'(2.4 . 3.6) d g bes cis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.56)) \euterpes-bars "8.78 56.3 100.21" \euterpes-places "12.6 15.14 17.61 19.97 22.5 25.03 28.5 30.98 33.63 37.34 40.58 43.05 45.64 48.23 51.83 54.36 | 58.13 61.43 64.9 67.08 69.61 72.79 75.21 77.62 79.74 83.39 85.57 87.99 90.46 92.99 95.23 97.35"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . 1.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(2.3 . 3.9) \shape #'((0.9 . 0.6) (3.1 . 0.4) (0.2 . -1.2) (-0.8 . 0.4)) Slur d16_( fis a d' d g bes d' \once \override Beam.positions = #'(2.9 . 4.3) d gis b d' \once \override Beam.positions = #'(3.5 . 4.7) d a_\tweak extra-offset #'(-0.1 . 0.7) -0 c' d' |
  \once \override Beam.positions = #'(3.5 . 4.5) d16 bes cis'! d' \once \override Beam.positions = #'(3.3 . 4.4) d b cis' d' \once \override Beam.positions = #'(3.3 . 4.6) d bes cis' e' \once \override Beam.positions = #'(3.0 . 4.0) d g bes cis') |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.46)) \euterpes-bars "8.07 55.89 101.86" \euterpes-places "11.79 14.56 17.32 20.09 22.85 25.85 28.5 31.38 34.26 36.97 39.55 42.5 45.38 48.08 50.79 53.79 | 57.7 60.34 63.34 65.93 68.87 71.57 74.22 77.04 79.99 82.57 85.45 88.16 90.86 93.74 96.57 99.21"
  \once \override Staff.KeySignature.extra-offset = #'(-0.5 . 0) \key d \major \once \override Score.RehearsalMark.extra-offset = #'(2.4 . 1.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(-4.8 . -3.1) \shape #'((0.9 . -0.3) (-2.5 . 1.3) (3.6 . -1.2) (0.0 . -0.0)) Slur fis16^( d' e' d' d d' e d' \once \override Beam.positions = #'(-4.8 . -3.2) fis d' e' d' e d' fis d' |
  \once \override Beam.positions = #'(-4.3 . -2.9) g16 d' e' d' e d' fis d' g d' e' d' fis d' g d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.81)) \euterpes-bars "56 100.32" \euterpes-places "8.77 11.66 14.9 17.66 20.67 23.85 26.62 29.44 32.26 35.09 37.97 40.49 43.44 46.5 49.57 52.33 | 57.92 60.5 63.45 66.21 68.97 71.74 74.38 77.26 80.09 82.91 85.62 88.38 91.14 93.79 96.49 99.19"
  \once \override Beam.positions = #'(-3.6 . -2.2) \shape #'((1.2 . -0.4) (-2.2 . 1.6) (3.4 . -0.8) (-0.1 . -0.0)) Slur a16^\tweak extra-offset #'(0 . -3.4) -4^( d' e' d' fis d' g d' \once \override Beam.positions = #'(-3.8 . -2.5) a d' e' d' g d' fis d' |
  g16 d' e' d' e d' fis d' g d' e' d' fis d' e d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.54)) \euterpes-bars "8.53 56.42 101.93" \euterpes-places "12.38 15.02 17.66 20.19 24.21 27.04 29.8 32.44 35.09 37.85 40.49 43.14 45.84 48.31 51.07 53.77 | 58.64 61.34 64.05 66.57 70.18 72.88 75.52 78.29 80.93 83.57 86.22 88.98 91.44 94.27 96.91 99.55"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . 1.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(4.0 . 4.1) \shape #'((0.2 . -0.0) (-3.3 . 0.7) (3.2 . -0.8) (-0.3 . -0.1)) Slur d16^( d' cis' d' \once \override Beam.positions = #'(-2.9 . -2.8) e' d' cis' d' d d' e d' fis d' d d' |
  \once \override Beam.positions = #'(4.1 . 4.1) e16 d' cis' d' \once \override Beam.positions = #'(-2.9 . -2.9) e' d' cis' d' e d' fis d' g d' e d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.12)) \euterpes-bars "56.48 100.56" \euterpes-places "9.31 12.32 15.14 17.96 21.87 24.63 27.58 30.34 33.16 36.11 38.81 41.88 44.52 47.4 50.35 53.11 | 58.82 61.4 64.11 66.81 70.42 73.18 75.94 78.59 81.17 83.81 86.34 89.22 91.62 94.45 97.09 99.61"
  \shape #'((0.4 . 0.3) (-3.0 . 1.1) (0.5 . 1.0) (-0.3 . -0.0)) Slur fis16^( d' cis' d' \once \override Beam.positions = #'(-3.0 . -3.0) e' d' cis' d' fis d' g d' a d' fis d' |
  e16 d' cis' d' \once \override Beam.positions = #'(-2.9 . -2.9) e' d' cis' d' e d' fis d' g d' e d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.09)) \euterpes-bars "8.77 55.88 100.56" \euterpes-places "12.68 15.2 17.66 20.25 24.03 26.5 28.9 31.42 33.89 36.65 40.43 42.72 45 47.76 51.43 53.77 | 57.98 60.5 63.09 65.67 69.33 71.86 74.44 77.02 80.63 83.27 85.74 88.26 91.56 94.09 97.21 99.61"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.9) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \shape #'((0.3 . 0.1) (2.9 . 1.7) (3.2 . -0.5) (-0.3 . -0.2)) Slur d16^( d' a_\tweak extra-offset #'(-0 . 0.8) -4 d' \once \override Beam.positions = #'(-4.2 . -4.1) as d' g d' fis d' f d' e d' es d' |
  \once \override Beam.positions = #'(4.1 . 4.1) d16 d' cis' d c' d b d \once \override Beam.positions = #'(3.2 . 2.6) bes d a! d b d cis' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.72)) \euterpes-bars "8.89 57.2 100.68" \euterpes-places "12.86 15.32 19.17 21.21 25.17 27.16 30.76 32.98 36.71 38.99 41.46 43.8 47.46 49.63 53.11 55.33 | 59.84 62 64.53 66.75 70.11 72.64 74.98 77.26 79.73 82.25 86.28 88.38 90.78 93.13 96.85 99.07"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.9) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \shape #'((0.3 . -0.3) (2.8 . 0.8) (-2.8 . -0.3) (-0.3 . 0.0)) Slur d16^( d' es d' e d' f d' fis d' g d' \once \override Beam.positions = #'(-3.8 . -3.8) as d' a^\tweak extra-offset #'(-0.1 . -2.1) -4 d' |
  \once \override Beam.positions = #'(-3.7 . -3.7) bes16^\tweak extra-offset #'(-0 . -1.3) -4 d' a d' \once \override Beam.positions = #'(-4.2 . -4.2) as d' g d' fis d' f d' e d' es d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.95)) \euterpes-bars "8.95 57.2 100.5" \euterpes-places "12.74 15.2 17.72 20.13 23.85 26.32 29.92 32.32 35.93 38.39 42.12 44.34 46.68 49.21 52.93 55.15 | 58.94 61.52 64.89 67.35 69.63 72.04 75.7 78.11 81.53 83.81 86.34 88.56 91.98 94.33 96.73 99.01"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 1.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \once \override Beam.positions = #'(5.0 . 5.0) \shape #'((0.3 . -0.2) (-3.2 . -0.6) (0.6 . -0.5) (-0.4 . -0.2)) Slur d16^( d' fis'_\tweak extra-offset #'(-0.1 . 2.7) -4 d eis'_\tweak extra-offset #'(-0.1 . 2.7) -4 d e'_\tweak extra-offset #'(-0 . 2.7) -4 d dis' d! d' d \once \override Beam.positions = #'(3.9 . 3.9) cis' d c' d |
  \once \override Beam.positions = #'(3.2 . 3.1) b16 d bes d a d ais d \once \override Beam.positions = #'(4.1 . 4.1) b d d' d \once \override Beam.positions = #'(4.7 . 4.8) cis'! d e' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.81)) \euterpes-bars "9.07 54.79 100.44" \euterpes-places "12.92 15.5 17.84 20.49 23.01 25.47 28.06 30.7 33.29 35.75 38.21 40.61 43.38 46.02 49.93 52.39 | 57.44 59.96 62.6 66.75 68.97 71.74 75.34 77.87 80.33 83.09 85.38 87.84 90.36 93.13 95.59 98.23"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.3) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \once \override Beam.positions = #'(4.1 . 3.2) \shape #'((0.3 . -0.3) (2.8 . 1.0) (3.4 . -2.8) (-0.1 . -0.1)) Slur d'16^( d fis a d' d cis' d \once \override Beam.positions = #'(4.3 . 3.2) d' d fis a d' d dis' d! |
  \once \override Beam.positions = #'(4.6 . 3.9) e'16 d g bes \once \override Beam.positions = #'(4.7 . 3.8) e' d d' d \once \override Beam.positions = #'(3.8 . 3.2) cis' d g bes \once \override Beam.positions = #'(4.8 . 4.7) cis' d e' d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.62)) \euterpes-bars "8.89 57.44 101.69" \euterpes-places "12.68 15.32 18.69 20.97 24.45 26.68 30.34 33.77 35.81 39.47 41.64 45.42 47.34 50.05 53.17 55.46 | 60.08 62.18 65.61 67.77 71.38 73.42 75.94 78.05 81.35 83.51 86.94 89.22 92.47 94.81 97.03 99.37"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . 0.9) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \once \override Beam.positions = #'(-2.1 . -3.1) \shape #'((0.8 . -1.4) (14.4 . 3.0) (2.5 . -2.7) (-1.1 . -0.3)) Slur d'16^( cis' c' b \once \override Beam.positions = #'(3.1 . 2.3) bes a_\tweak extra-offset #'(0.1 . 0.5) -0 gis g \once \override Beam.positions = #'(1.9 . 1.2) fis f e es d d' es! d' |
  e!16 d' f d' fis d' g d' \once \override Beam.positions = #'(-3.9 . -3.9) as d' a^\tweak extra-offset #'(0 . -1.4) -4 d' es d' d d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.55)) \euterpes-bars "52.15 92.27 100.9" \euterpes-places "9.85 12.02 15.08 17 20.07 23.55 25.59 27.34 30.87 34.25 37.37 40.86 43.02 44.94 48.31 50.47 | 54.01 56.24 59.24 61.52 64.29 66.63 68.55 70.72 73.96 76.06 78.29 80.33 83.87 85.5 87.78 90 | 96.6"
  \once \override Beam.positions = #'(2.1 . 1.0) \shape #'((0.6 . -1.5) (-0.6 . 0.2) (-2.5 . 0.2) (-0.4 . -0.2)) Slur g16^( d dis e \once \override Beam.positions = #'(2.1 . 3.2) f fis g a_\tweak extra-offset #'(0.1 . 0.6) -0 \once \override Beam.positions = #'(-3.4 . -2.8) bes b c' cis' d'! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  d dis' d! |
  e'16 d dis' d! \once \override Beam.positions = #'(3.9 . 3.5) d' d cis' d c' d b d \once \override Beam.positions = #'(2.9 . 2.6) bes d a d) |
  }
  d'1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
