\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XVIII (G. Schirmer), printed page 30 to 31.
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
  left-margin = 18.79\mm
  right-margin = 14.36\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 30
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.5 \lower #11.6 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.5 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.9 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.63 . -13.86) \fontsize #8.2 "XVIII."
  \translate #'(32.84 . -16.57) \fontsize #0.8 \override #'(line-width . 39.29) \justify-line { "Exercises" "in" "the" "Seventh" "Position." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.15)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.41)
  \override Staff.KeySignature.padding = #-0.04
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.54)) \euterpes-bars "55.06 103.24" \euterpes-places "9.07 12.8 16.77 20.68 24.54 28.39 32.24 36.21 39.94 43.8 47.77 51.62 | 57.66 61.52 65.25 69.1 73.01 76.75 80.72 84.69 88.54 92.39 96.18 99.92"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.2 . 0) \time 4/4 \key bes \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.1) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.5 . 0.6) \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.7 . 0.8) (-2.8 . 1.1) (-3.8 . -1.4) (-1.0 . 0.1)) Slur g8_\tweak extra-offset #'(-0.2 . -0.2) -1-\tweak extra-offset #'(0.4 . 2.1) ^\markup { \fontsize #-1.2 "IV" }_( a g } \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.6 . 0.1) \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) a g a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes a bes } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a bes g } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a8 g a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g a bes } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.8 . 3.8) c' bes c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.8 . 3.8) bes c' a) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.69)) \euterpes-bars "54.29 101.85" \euterpes-places "8.83 12.86 16.3 20.09 23.59 27.26 31.53 36.45 39.88 43.56 47 50.73 | 56.95 60.63 64.24 67.92 71.35 75.09 79.95 83.44 87 90.79 94.23 97.9"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \shape #'((1.2 . -0.0) (3.7 . 0.8) (-0.8 . -1.4) (-1.7 . -0.1)) Slur bes8^( a bes } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(2.9 . 3.7) g bes d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override Beam.positions = #'(-1.0 . -1.1) g' fis' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -2.2) fis' g' d' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.1 . -2.1) es'8 d' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' es' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a bes a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.3 . 2.6) c' bes a) } |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.43)) \euterpes-bars "6.64 55.83 103.03" \euterpes-places "10.73 13.81 16.71 19.32 22.22 25.13 27.91 30.88 33.54 36.51 39.11 41.96 45.04 47.89 50.67 53.46 | 57.9 60.63 63.29 66.08 68.92 71.65 74.49 77.34 81.13 83.86 86.7 89.49 92.33 95.12 97.84 100.69"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \stemNeutral \shape #'((0.3 . -0.3) (-3.2 . 0.0) (-3.0 . 2.3) (-0.2 . -1.4)) Slur g16^( a g a g a g a bes a bes a bes a bes g |
  a16 bes a bes a bes a bes c' bes c' bes \once \override Beam.positions = #'(-3.0 . -4.1) c' bes c' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.67)) \euterpes-bars "54.94 101.61" \euterpes-places "8.89 11.85 14.64 17.42 20.15 23.05 25.84 28.62 31.41 35.32 37.99 40.77 43.68 46.46 49.25 52.27 | 57.31 60.27 63 65.9 68.63 71.41 74.26 77.16 79.95 82.73 85.81 88.48 91.38 94.29 97.01 99.68"
  \shape #'((-0.0 . -0.2) (-0.8 . 1.1) (0.0 . -0.8) (-0.7 . -0.3)) Slur bes16^( a bes a \stemUp \once \override Beam.positions = #'(3.2 . 4.2) bes g bes d' \stemNeutral g' fis' g' fis' \once \override Beam.positions = #'(-1.2 . -2.2) g' fis' g' d' |
  es'16 d' es' d' \once \override Beam.positions = #'(-2.1 . -2.8) es' d' es' c' \stemDown \once \override Beam.positions = #'(-3.7 . -3.8) a bes a c' \stemNeutral bes a bes a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.37)) \euterpes-bars "7.94 55.29 101.67" \euterpes-places "11.02 14.58 18.08 21.51 25.13 28.62 32.18 35.68 39.23 42.61 47.53 52.03 | 57.84 62.46 66.02 69.58 73.07 76.45 80.36 84.63 87.89 91.15 94.82 98.5"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . 0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.5 . 0.4) \tuplet 3/2 { \once \override Beam.positions = #'(-4.1 . -3.2) \shape #'((1.3 . 0.9) (8.9 . 2.5) (-3.0 . -0.0) (-0.5 . 0.0)) Slur g8^( bes d' } \once \omit TupletBracket \tuplet 3/2 { g' a' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' bes' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.4) g' fis' e' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'8 fis' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.0 . -1.1) d'' a' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' es'! d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.9 . -3.9) c' bes a) } |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.74)) \euterpes-bars "7.7 54.58 101.61" \euterpes-places "11.14 13.63 15.94 18.55 21.87 24.59 27.02 29.51 32 34.43 36.92 39.47 41.66 44.45 48.06 51.62 | 56.6 60.63 63.12 65.6 68.03 71.89 74.14 77.99 80.54 83.15 85.46 89.49 92.04 94.47 96.96 99.15"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . 0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((-0.2 . -0.3) (-3.7 . -0.6) (0.9 . 2.0) (0.0 . -2.9)) Slur g16^( a g a \once \override Beam.positions = #'(-4.1 . -3.1) g bes d' g' a' bes' a' bes' a' g' fis' e' |
  d'16 e' d' e' d' fis' a' cis'' d'' a' fis' es' \once \override Beam.positions = #'(-2.3 . -3.7) d' c'! bes a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.83)) \euterpes-bars "7.53 35.14 57.49 81.43 101.67" \euterpes-places "11.02 13.81 15.29 17.13 20.09 21.69 24.3 26.08 27.79 30.46 31.94 33.84 | 37.16 38.82 40.36 42.08 44.51 46.17 47.83 49.6 51.38 52.8 54.64 56.12 | 59.09 62.05 63.59 65.07 67.98 69.52 71.12 72.84 74.44 76.81 78.41 80.12 | 83.32 84.69 86.11 87.47 90.2 91.56 93.4 94.47 96.01 97.55 98.91 100.39"
  \once \override Score.RehearsalMark.extra-offset = #'(3.3 . 1.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(1.2 . 0.5) \tuplet 3/2 { \shape #'((0.6 . 0.6) (6.3 . 1.9) (-4.9 . 0.3) (0.2 . -0.4)) Slur g8^( b d' } \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.8 . 0.1) \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -1.8) f' e' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as'^\tweak extra-offset #'(-0.1 . -1) -4 g'^\tweak extra-offset #'(0.1 . 0.2) -4 f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { es' f' d' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.5 . -2.0) c'8 es' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' b' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -1.3) c'' g' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' es' c') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((0.6 . -0.5) (2.6 . 3.3) (-1.4 . 1.6) (0.3 . -1.5)) Slur d'8^( fis' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' b' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { es''^\tweak extra-offset #'(-0 . -1) -4 d''^4 c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.3 . 0.1) bes' c'' a' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'8 bes' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' fis'' a'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' d'' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' bes' g') } |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.43)) \euterpes-bars "7.41 32.42 54.88 78.64 101.49" \euterpes-places "10.85 13.69 15.41 17.19 18.91 20.68 22.4 24.06 25.96 27.68 29.28 30.88 | 34.55 36.27 38.05 39.59 41.43 43.03 44.8 46.64 48.06 50.02 51.68 53.52 | 56.83 59.5 61.28 63.12 64.78 66.67 68.39 70.11 71.53 73.49 74.97 76.63 | 81.13 83.15 84.87 86.52 88.36 90.14 91.74 93.64 95.06 96.84 98.5 100.39"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 1.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -1.8) \shape #'((2.0 . 0.1) (9.5 . 0.6) (-2.8 . -1.0) (-1.3 . -0.4)) Slur es'8^\tweak extra-offset #'(0.1 . -0.5) -2^( fis' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' d' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -1.8) es' fis' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' d' fis' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -1.8) es'8 g' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' d' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -1.8) es' g' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' d' g') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -1.8) \shape #'((0.6 . 0.4) (5.6 . -0.6) (-5.3 . 1.5) (-0.2 . 0.9)) Slur es'8^( fis' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.1 . -2.1) fis' d' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -1.9) es' fis' es' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' d' fis' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'8 bes' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' d'' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.2 . -3.1) g' d' bes } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g bes d') } |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.97)) \euterpes-bars "7.47 53.34 102.73" \euterpes-places "10.96 13.63 16.3 18.85 21.57 24.24 26.96 29.45 32.36 34.85 37.69 40.42 42.97 45.75 48.24 50.85 | 56.3 59.15 63.12 66.97 69.63 72.42 74.91 77.69 80.07 82.91 85.52 88.18 90.97 93.52 96.18 98.61"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.9) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(-4.2 . -4.2) \shape #'((1.1 . -0.2) (3.0 . 0.3) (-3.3 . 0.2) (-1.2 . 0.4)) Slur g'16^( g a bes \once \override Beam.positions = #'(-3.8 . -4.0) c' a bes c' d' bes c' d' \once \override Beam.positions = #'(-2.9 . -2.9) es' c' d' es' |
  d'16) \shape #'(((0.5 . 0.5) (2.6 . 0.2) (-5.5 . 0.6) (-0.8 . -2.0)) ((-0.1 . -0.0) (0.0 . 0.1) (-0.1 . 0.2) (0.0 . 0.1))) Slur d'^( e' fis' \once \override Beam.positions = #'(-1.8 . -1.8) g' e' fis' g' a' d' fis' a' \once \override Beam.positions = #'(-0.0 . -0.4) d'' c'' bes' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.20)) \euterpes-bars "52.09 100.78" \euterpes-places "8.53 11.26 13.87 16.53 19.5 21.99 25.13 27.5 30.17 32.95 35.85 38.4 41.01 43.91 46.7 49.43 | 55.47 58.37 61.75 65.84 68.45 71 73.84 76.33 79.18 82.91 85.75 88.48 91.38 93.93 96.54 99.27"
  \once \override Beam.positions = #'(-1.0 . -0.1) g'16) \shape #'((0.2 . 0.1) (-0.1 . 0.8) (3.2 . -0.1) (-0.5 . -0.5)) Slur g'^( a' bes' c'' a' bes' c'' d'' bes' c'' d'' es'' c'' d'' es'' |
  d''16) \shape #'((0.3 . -0.5) (2.0 . 0.1) (-4.8 . 1.2) (-0.2 . -1.6)) Slur d''^( e'' fis'' g'' e'' fis'' g'' a'' gis'' a'' fis'' d'' c'' bes' a') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.50)) \euterpes-bars "8 52.07 95.68" \euterpes-places "11.26 14.99 17.13 20.39 22.4 25.72 28.09 31.47 33.48 35.68 37.57 40.89 42.97 45.1 47.35 49.37 | 57.43 59.44 61.87 64.12 67.5 69.63 71.65 73.84 76.33 79.95 82.97 84.92 87 90.5 92.57 94.64"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 1.7) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((0.1 . 0.1) (4.3 . 0.6) (-1.5 . -0.0) (0.1 . -0.3)) Slur g'16^( fis' g' f' \once \override Beam.positions = #'(-1.0 . -2.0) g' fis' g' e' \once \override Beam.positions = #'(-1.1 . -2.0) g' fis' g' es' \once \override Beam.positions = #'(-1.2 . -2.9) g' fis' g' c'^\tweak extra-offset #'(0.3 . -1.1) -4) |
  }
  \repeat volta 2 { \shape #'((0.0 . 1.1) (-0.5 . 0.5) (-6.8 . 0.6) (-0.2 . -0.1)) Slur b16^( c' b d'^\tweak extra-offset #'(-0.1 . -1.4) -4 bes^\tweak extra-offset #'(-0 . -0.6) -3 c' bes d' \once \override Beam.positions = #'(-3.7 . -2.2) a cis' e' g' d' fis' a' d'') |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.51)) \euterpes-bars "6.53 55.89 103.53" \euterpes-places "9.51 12.49 15.23 18.34 21.26 24.12 27.29 30.03 33.01 36.05 38.85 41.9 44.88 47.74 50.85 53.77 | 57.5 60.17 63.28 66.02 68.94 71.99 74.97 77.7 80.63 83.61 86.59 89.45 92.44 95.36 98.22 100.95"
  \once \set Staff.explicitKeySignatureVisibility = #all-visible \once \set Staff.printKeyCancellation = ##t \key g \major \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 3.7) \mark \markup \fontsize #-4.2 \number "9" \repeat volta 2 { \once \override Beam.positions = #'(-1.7 . -3.1) \shape #'((1.3 . -0.2) (0.6 . 1.9) (2.3 . -2.2) (-1.3 . -0.8)) Slur b'16-\tweak extra-offset #'(0.05 . 1.77) ^\markup \bold \fontsize #-1.2 \underline "a"^( g' d' b \once \override Beam.positions = #'(-3.7 . -2.3) g b d' g' \once \override Beam.positions = #'(-1.7 . -2.9) b' g' d' c' \once \override Beam.positions = #'(-3.2 . -1.8) b d' g' b' |
  \once \override Beam.positions = #'(-0.3 . -1.8) d''16 b' g' e' d' g' b' d'' g'' d'' b' a' \once \override Beam.positions = #'(-0.9 . -0.0) g' b' d'' g'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.30)) \euterpes-bars "54.02 101.82" \euterpes-places "7.46 10.51 13.43 16.35 19.21 22.13 25.11 28.1 30.96 33.88 36.99 39.78 42.71 45.63 48.61 51.47 | 55.64 58.56 61.54 64.4 67.45 70.31 73.17 76.21 79.01 81.93 85.04 87.84 90.7 93.68 96.48 99.52"
  \shape #'((1.6 . -0.8) (-1.9 . -1.3) (-3.6 . 0.4) (-0.7 . -0.6)) Slur b''16^( g'' d'' c'' b' d'' g'' b'' g'' d'' b' a' \once \override Beam.positions = #'(-0.8 . 0.1) g' b' d'' g'' |
  \once \override Beam.positions = #'(-0.9 . -1.9) d''16 b' g' e' d' g' b' d'' c'' a' fis' e' d' fis' a' c'') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.83)) \euterpes-bars "6.53 54.89 103.35" \euterpes-places "9.51 12.43 15.23 18.09 20.76 23.62 26.54 29.15 32.14 34.94 37.67 40.47 43.39 46.19 48.86 51.97 | 57.13 59.86 62.79 65.52 68.38 70.93 73.97 76.71 79.76 82.49 85.29 88.15 91.13 93.93 96.79 99.59"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . 2.8) \mark \markup \fontsize #-4.2 \number "9" \repeat volta 2 { \shape #'((0.8 . -1.7) (-2.7 . 1.3) (0.8 . 0.6) (0.1 . -1.8)) Slur b'16-\tweak extra-offset #'(-0.89 . 1.8) ^\markup \bold \fontsize #-1.2 \underline "b"^( c'' d'' e'' fis'' g'' a'' g'' fis'' e'' d'' c'' \once \override Beam.positions = #'(0.0 . -1.2) b' a' g' fis' |
  \once \override Beam.positions = #'(-0.8 . 0.1) g'16 a' b' c'' d'' e'' fis'' e'' d'' c'' b' a' g' fis' e' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.26)) \euterpes-bars "54.14 101.76" \euterpes-places "7.4 10.26 13.12 16.22 19.02 21.94 24.87 27.91 30.83 33.82 36.99 39.78 42.83 45.81 48.67 51.53 | 55.7 58.31 61.54 64.34 67.39 70.43 73.42 76.27 79.38 82.12 85.23 88.27 91.38 94.12 97.22 100.27"
  \shape #'((0.3 . -1.4) (-3.1 . 2.0) (3.5 . 0.5) (0.1 . -0.7)) Slur e'16^( fis' g' a' b' c'' d'' c'' \once \override Beam.positions = #'(-0.1 . -1.1) b' a' g' fis' e' d' c' b |
  c'16 d' e' fis' g' a' b' a' \once \override Beam.positions = #'(-1.1 . -2.3) g' fis' e' d' \once \override Beam.positions = #'(3.6 . 2.4) c' b a g) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.16)) \euterpes-bars "6.47 55.7 103.47" \euterpes-places "9.32 12.99 15.29 19.08 21.57 24.24 27.97 30.09 33.88 36.49 40.34 43.76 46.25 48.8 51.41 53.59 | 57.87 61.11 63.66 67.01 69.5 71.67 75.65 77.83 81.19 83.24 86.66 89.89 92.44 94.92 97.35 100.33"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.7) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(2.1 . 2.9) \shape #'((0.2 . 0.1) (-3.1 . 2.2) (3.0 . -0.2) (-0.5 . 0.1)) Slur g16^( gis_\tweak extra-offset #'(0.1 . 0.5) -2 a_\tweak extra-offset #'(0.1 . 1) -2 ais_\tweak extra-offset #'(-0.1 . 0.8) -3 \once \override Beam.positions = #'(-3.0 . -2.5) b^\tweak extra-offset #'(-0 . -1.2) -3 c'^\tweak extra-offset #'(-0.1 . -1) -4 cis'^\tweak extra-offset #'(-0.1 . -0.3) -1 d'^1 \once \override Beam.positions = #'(-2.1 . -1.4) dis'^\tweak extra-offset #'(-0.1 . -0.3) -2 e'^2 f'^\tweak extra-offset #'(-0.2 . -0.1) -3 fis'^3 g'! d' e' fis' |
  \once \override Beam.positions = #'(-0.9 . -0.2) g'16 gis'^1 a'^1 ais' b' c'' cis'' d'' dis''^1 e''^\tweak extra-offset #'(0.2 . -0.2) -1 f''^\tweak extra-offset #'(-0 . -1.3) -2 fis''^\tweak extra-offset #'(0.1 . -1.2) -2 g''! d''^4 e'' fis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.99)) \euterpes-bars "54.58 101.82" \euterpes-places "7.4 9.88 13.43 16.04 19.46 21.94 25.61 29.22 31.7 35.5 37.8 41.46 44.01 46.56 49.3 52.71 | 56.13 58.68 61.85 64.77 68.01 70.31 73.97 77.33 79.88 83.42 85.6 89.02 91.63 95.05 97.35 100.08"
  \shape #'((1.4 . -0.4) (4.3 . 0.9) (3.1 . -2.3) (-0.3 . -0.4)) Slur g''16^( fis'' f'' e'' es''^1 d''^4 cis'' c'' \once \override Beam.positions = #'(-0.1 . -0.8) b' bes' a'^\tweak extra-offset #'(0.1 . 0.2) -1 as'^1 \once \override Beam.positions = #'(-2.1 . -2.1) g'^4 d' e'! fis'! |
  \once \override Beam.positions = #'(-1.8 . -1.8) g'16 fis' f' e' \once \override Beam.positions = #'(-2.6 . -2.7) es' d' cis'^\tweak extra-offset #'(-0.3 . -0.3) -1 c'^\tweak extra-offset #'(-0.2 . -0.4) -4 \once \override Beam.positions = #'(3.3 . 3.0) b bes a as \stemUp \once \override Beam.positions = #'(4.0 . 4.1) g b d'_\tweak extra-offset #'(-0 . 1.9) -4 b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.73)) \euterpes-bars "6.65 55.7 102.01" \euterpes-places "9.76 12.31 16.35 19.27 21.88 24.55 27.29 30.15 32.88 35.62 38.6 42.27 45.07 47.8 50.6 53.52 | 57.75 60.55 64.4 67.07 69.62 72.3 74.6 77.77 80.5 83.17 86.22 89.76 92.44 95.17 97.97 100.83"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.6) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \stemNeutral \once \override Beam.positions = #'(-4.1 . -2.7) \shape #'((0.4 . 2.3) (0.0 . -2.1) (-8.9 . 1.1) (-0.7 . -0.1)) Slur g16^( c' es' g' c'' es'' g'' es'' g'' es'' d'' bes' g' es' d' bes) |
  \once \override Beam.positions = #'(-4.0 . -2.3) \shape #'((0.7 . 2.8) (5.6 . 2.1) (-2.5 . -3.2) (-0.9 . -0.1)) Slur g16^( c' e'! g' c'' e'' g'' e'' g'' e'' d'' b'! \once \override Beam.positions = #'(-2.2 . -3.2) g' e' d' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.17)) \euterpes-bars "6.65 54.77 101.76" \euterpes-places "9.7 12.68 15.42 18.34 21.2 24.06 27.17 29.84 32.76 35.5 38.35 41.34 44.01 47.12 49.73 52.53 | 56.51 59.3 62.35 65.02 67.7 70.87 73.35 76.46 79.32 82.18 84.98 87.77 90.51 94.49 97.1 99.83"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . 0.5) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(-4.2 . -3.0) \shape #'((0.5 . 0.5) (5.8 . 2.8) (-4.7 . 0.2) (-0.1 . -0.5)) Slur g16^( b d' g' \once \override Beam.positions = #'(-2.1 . -2.0) fis' d' e' fis' \once \override Beam.positions = #'(-0.8 . 0.2) g' b' d'' g'' fis'' d'' e'' fis'') |
  \once \override Beam.positions = #'(-0.1 . -1.0) \shape #'((1.4 . -0.4) (3.2 . -0.3) (-5.3 . 0.9) (-0.2 . 0.1)) Slur g''16^( d'' b' g' fis' e' fis' d' \once \override Beam.positions = #'(-2.2 . -3.1) g' d' c' b a gis a b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.42)) \euterpes-bars "6.71 55.08 101.57" \euterpes-places "10.01 12.68 15.48 18.52 21.32 24.31 26.98 29.96 32.76 35.68 38.54 41.34 44.26 47.12 49.79 52.65 | 56.94 60.05 62.91 65.83 68.57 71.61 74.29 77.39 80.07 82.99 85.85 88.58 91.38 94.24 97.22 99.77"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.5) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-4.1 . -3.2) \shape #'((0.7 . 0.1) (3.1 . 1.3) (-4.6 . 0.5) (-0.2 . 0.3)) Slur g16^( a b c' \stemNeutral d' e' fis' g' a' b' c'' d'' e'' fis'' g'' a'') |
  \shape #'((1.4 . -0.2) (0.4 . -0.5) (-5.5 . 2.5) (-0.5 . 0.1)) Slur g''16^( fis'' e'' d'' \once \override Beam.positions = #'(-0.2 . -1.0) c'' b' a' g' fis' e' d' c' \once \override Beam.positions = #'(-3.8 . -3.7) b c' a b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.49)) \euterpes-bars "7.15 55.26 103.19" \euterpes-places "10.32 13.24 15.91 18.77 21.7 24.55 27.35 30.21 33.01 35.93 38.79 41.53 44.32 47.12 49.92 52.65 | 57.63 60.73 63.34 66.33 69.13 71.99 74.91 77.58 80.32 83.11 85.91 88.89 91.57 94.24 97.35 99.83"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . 0.9) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \shape #'((0.3 . -0.5) (-1.9 . 0.3) (0.1 . 0.5) (-0.2 . -0.5)) Slur g16^( g' fis' e' d' c' b a \stemDown \once \override Beam.positions = #'(-4.1 . -3.0) g a b c' \stemNeutral \once \override Beam.positions = #'(-2.2 . -0.9) d' e' fis' g' |
  \once \override Beam.positions = #'(-3.9 . -2.6) b16) \shape #'(((1.3 . -0.0) (-2.3 . -1.3) (0.3 . -0.6) (-0.3 . -1.1)) ((-0.5 . 0.7) (-1.1 . 1.0) (0.2 . 1.1) (0.1 . 0.8))) Slur b'^( a' g' fis' e' d' c' b c' d' e' fis' g' a' b' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.44)) \euterpes-bars "50.79 93.74 102.01" \euterpes-places "7.52 10.26 12.87 15.54 18.34 21.01 23.75 26.3 29.03 31.83 34.5 37.24 39.91 42.77 45.5 48.36 | 52.84 55.51 58.19 60.8 63.53 66.2 69 71.55 74.53 77.95 80.69 83.49 86.1 88.71 91.5 | 97.53 99.6"
  d'16) \shape #'((1.3 . -0.1) (-2.3 . -1.2) (-2.2 . 1.5) (-0.4 . -0.0)) Slur d''^( c'' b' a' g' fis' e' d' e' fis' g' a' b' c'' d'' |
  \once \override Beam.positions = #'(-0.9 . 0.1) g'16) \shape #'((0.3 . -0.1) (3.5 . -0.1) (-4.6 . 1.2) (-0.4 . 0.1)) Slur g''^( fis'' e'' d'' c'' b' a' g'8 fis'16 e' d' c' b a) |
  }
  <g d' b' g''>4 s2. \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
