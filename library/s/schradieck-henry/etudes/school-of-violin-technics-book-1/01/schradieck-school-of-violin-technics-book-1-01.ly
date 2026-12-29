\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section I (G. Schirmer), printed page 2 to 3.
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
  left-margin = 21.65\mm
  right-margin = 17.23\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 2
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #11.2 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #0.3 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(45.88 . -11.34) \fontsize #1.7 "Schradieck"
  \translate #'(34.62 . -14.66) \fontsize #1.9 \override #'(line-width . 35.89) \justify-line { "The" "School" "of" "Violin" "Technics" }
  % facsimile only: begin
  \translate #'(13.39 . -17.94) \fontsize #2.1 \override #'(line-width . 78.13) \justify-line { "Book1:" "Exercises" "for" "Promoting" "Dexterity" "in" "the" "various" "Positions" }
  % facsimile only: end
  %{ optimized only:
  \translate #'(13.40 . -17.93) \fontsize #1.7 \override #'(line-width . 78.13) \justify-line { "Book" "I:" "Exercises" "for" "Promoting" "Dexterity" "in" "the" "Various" "Positions" }
  %}
  \translate #'(50.73 . -23.57) \fontsize #6.8 "I."
  % facsimile only: begin
  \translate #'(35.77 . -27.08) \bold \fontsize #-0.7 \override #'(line-width . 29.91) \justify-line { "Exercises" "On" "One" "String" }
  % facsimile only: end
  %{ optimized only:
  \translate #'(35.72 . -27.08) \fontsize #1.2 \override #'(line-width . 29.91) \justify-line { "Exercises" "on" "One" "String." }
  %}
  \translate #'(2.38 . -149.07) \fontsize #-1.4 \override #'(line-width . 99.55) \justify-line { "The" "pupil" "should" "be" "careful" "in" "all" "the" "exercises" "to" "keep" "the" "hand" "perfectly" "quiet," "letting" "the" "fingers" "fall" "strongly," "and" "rais-" }
  \translate #'(0.50 . -150.88) \fontsize #-1.2 \override #'(line-width . 20.16) \justify-line { "ing" "them" "with" "elasticity." }
  \translate #'(2.20 . -153.25) \fontsize #-1.2 \override #'(line-width . 90.34) \justify-line { "The" "tempo" "must" "be" "lessened" "or" "accelerated," "according" "to" "the" "ability" "of" "the" "pupil," "but" "is" "generally" "moderate." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.25)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.81)
  \override Staff.KeySignature.padding = #0.07
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.24)) \euterpes-bars "56.36 100.25" \euterpes-places "14 16.57 19.08 21.9 24.59 27.34 29.91 32.43 35.3 37.99 40.92 43.55 46.24 48.76 51.51 54.14 | 58.33 60.78 63.47 66.05 69.1 71.55 74.36 76.76 79.45 82.32 84.77 87.58 90.1 92.97 95.54 97.93"
  \once \override Staff.TimeSignature.extra-offset = #'(0.9 . 0) \time 4/4 \once \override Staff.KeySignature.extra-offset = #'(-0.7 . 0) \key a \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(3.3 . 0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -2.4) \shape #'((1.4 . 0.3) (-2.1 . 0.5) (3.3 . 1.1) (-0.2 . -0.4)) Slur a16^( b cis' d' e' d' cis' b \once \override Beam.positions = #'(-3.6 . -2.3) a b cis' d' \once \override Beam.positions = #'(-1.9 . -3.3) e' d' cis' b |
  \once \override Beam.positions = #'(-3.9 . -2.6) a16 b cis' d' \once \override Beam.positions = #'(-2.0 . -3.2) e' d' cis' b \once \override Beam.positions = #'(-3.8 . -2.5) a b cis' d' \once \override Beam.positions = #'(-1.7 . -3.2) e' d' cis' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.57)) \euterpes-bars "9.93 56.24 100.01" \euterpes-places "14 16.51 19.08 21.84 24.53 27.16 29.85 32.43 35.12 37.93 40.62 43.43 46.13 48.64 51.39 53.96 | 58.09 60.84 63.41 66.05 68.86 71.49 74.24 76.76 79.27 82.2 84.71 87.28 90.04 92.85 95.36 97.93"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.0) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \once \override Beam.positions = #'(-3.7 . -2.5) \shape #'((1.7 . 0.1) (-1.8 . 0.9) (3.7 . -0.1) (0.2 . -0.4)) Slur a16^( b cis' d' cis' d' cis' d' cis' d' cis' d' \once \override Beam.positions = #'(-2.6 . -3.9) cis' d' cis' a |
  b16 cis' d' e' d' e' d' e' d' e' d' e' \once \override Beam.positions = #'(-2.1 . -3.2) d' e' d' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.76)) \euterpes-bars "10.23 56.3 100.13" \euterpes-places "14.3 16.69 19.5 21.84 24.59 27.22 29.97 32.54 35.3 38.17 40.68 43.31 46.13 48.64 51.51 53.96 | 58.21 60.78 63.53 65.99 68.86 71.49 74.3 76.88 79.45 82.26 84.77 87.58 90.22 92.91 95.66 98.17"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \shape #'((1.4 . 0.1) (-2.1 . 0.1) (3.6 . -0.1) (0.0 . -0.2)) Slur cis'16^( b cis' d' e' d' e' d' e' d' e' d' \once \override Beam.positions = #'(-2.0 . -2.9) e' d' e' cis' |
  \once \override Beam.positions = #'(-3.8 . -3.9) b16 a b cis' d' cis' d' cis' d' cis' d' cis' \once \override Beam.positions = #'(-2.2 . -3.1) d' cis' d' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.69)) \euterpes-bars "10.35 56.24 100.13" \euterpes-places "14.36 16.75 19.2 21.72 24.71 27.16 29.85 32.31 35.06 37.93 40.56 43.31 46.07 48.58 51.27 53.9 | 58.15 60.72 63.47 65.99 68.92 71.55 74.36 76.99 79.57 82.38 84.89 87.58 90.22 92.85 95.54 98.23"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . -0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((1.4 . 0.2) (-2.1 . -0.1) (3.1 . -1.3) (-0.4 . -0.8)) Slur cis'16^( d' cis' b \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) a b a b \once \override Beam.positions = #'(-3.8 . -3.7) a b a b \once \override Beam.positions = #'(-3.9 . -3.8) a b a cis' |
  \stemNeutral \once \override Beam.positions = #'(-2.0 . -2.9) d'16 e' d' cis' b cis' b cis' b cis' b cis' b cis' b d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.32)) \euterpes-bars "10.53 56.3 100.19" \euterpes-places "14.36 16.81 19.5 21.9 24.59 27.16 29.85 32.43 35.18 37.93 40.62 43.43 46.07 48.64 51.33 53.96 | 58.15 60.84 63.41 66.05 69.04 71.55 74.42 77.11 79.75 82.44 85.01 87.7 90.4 93.21 95.84 98.53"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -3.9) \shape #'((0.0 . 0.1) (-1.0 . 0.1) (3.1 . 1.2) (-0.3 . 0.1)) Slur cis'16^( a cis' a \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) b a b a \stemNeutral \once \override Beam.positions = #'(-3.9 . -3.9) cis' a cis' a \once \override Beam.positions = #'(-3.8 . -3.8) d' a d' a |
  \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) b16 a b a \stemNeutral \once \override Beam.positions = #'(-3.9 . -3.8) cis' a cis' a \once \override Beam.positions = #'(-3.8 . -3.8) d' a d' a \stemDown \once \override Beam.positions = #'(-3.8 . -3.9) b a b a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.17)) \euterpes-bars "10.71 56.18 100.25" \euterpes-places "14.54 17.05 19.56 22.08 24.77 27.46 30.03 32.6 35.18 37.93 40.68 43.49 46.13 48.76 51.39 54.02 | 58.33 60.9 63.53 66.11 68.92 71.61 74.54 77.11 79.81 82.56 85.07 87.76 90.46 93.15 95.84 98.59"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . -0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \stemNeutral \shape #'((1.6 . 0.4) (-1.9 . -0.5) (3.4 . -1.0) (-0.2 . -0.2)) Slur cis'16^( e' cis' e' b e' b e' cis' e' cis' e' d' e' d' e' |
  b16 e' b e' cis' e' cis' e' d' e' d' e' b e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.23)) \euterpes-bars "10.65 56.18 100.19" \euterpes-places "14.66 17.23 19.74 22.08 24.71 27.4 30.09 32.66 35.12 38.11 40.62 43.37 46.13 48.52 51.39 54.08 | 58.15 60.9 63.71 66.11 68.98 71.61 74.42 76.99 79.75 82.5 85.01 87.82 90.52 93.21 96.02 98.83"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((1.2 . 0.1) (-2.3 . 0.1) (3.1 . -0.8) (-0.5 . 0.0)) Slur cis'16^( e' cis' e' d' e' d' e' d' e' d' e' cis' e' cis' e' |
  b16 e' b e' cis' e' cis' e' cis' e' cis' e' b e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.89)) \euterpes-bars "10.59 56.06 100.13" \euterpes-places "14.6 17.23 19.62 21.96 24.65 27.4 29.91 32.48 35.12 37.81 40.5 43.55 46.01 48.52 51.33 53.84 | 58.09 60.84 63.65 66.05 68.8 71.43 74.54 77.11 79.75 82.44 85.13 87.88 90.4 93.15 95.84 98.65"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.1) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((1.4 . 0.3) (-2.1 . 0.3) (2.2 . -1.8) (-1.4 . -0.2)) Slur a16^( e' a e' b e' b e' b e' b e' a e' a e' |
  b16 e' b e' cis' e' cis' e' cis' e' cis' e' b e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.56)) \euterpes-bars "10.47 56 99.89" \euterpes-places "14.42 17.11 19.62 21.84 24.59 27.1 29.91 32.43 35 37.75 40.38 43.25 45.89 48.4 51.15 53.72 | 57.97 60.72 63.47 65.93 68.8 71.55 74.36 77.11 79.75 82.44 85.07 87.64 90.4 93.15 95.84 98.53"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . 0.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((2.1 . 0.7) (-1.4 . 0.2) (-2.7 . -0.6) (-0.6 . -0.7)) Slur a16^( b a b \once \override Beam.positions = #'(-3.8 . -3.8) a b a cis' \once \override Beam.positions = #'(-3.8 . -3.7) a b a b \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) a b a d' |
  \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) a16 b a b \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) a b a e' \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) a b a b \stemNeutral \once \override Beam.positions = #'(-3.9 . -3.9) a b a d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.35)) \euterpes-bars "10.65 56.06 100.01" \euterpes-places "14.6 17.29 19.8 21.96 24.71 27.28 29.85 32.37 35.06 37.93 40.44 43.19 45.89 48.46 51.21 53.72 | 58.03 60.78 63.47 65.87 68.92 71.49 74.54 77.23 79.93 82.68 85.07 87.88 90.52 93.33 96.08 98.65"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-3.7 . -3.8) \shape #'((1.1 . 0.7) (-2.3 . 0.3) (1.8 . -0.9) (-1.8 . -0.0)) Slur a16^( b a b \once \override Beam.positions = #'(-3.7 . -3.8) a b a cis' \stemNeutral b cis' b cis' b cis' b d' |
  cis'16 d' cis' d' cis' d' cis' e' b cis' b cis' b cis' b d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.39)) \euterpes-bars "10.83 56.06 100.13" \euterpes-places "14.9 17.53 19.98 22.08 24.77 27.28 29.97 32.48 35.12 37.87 40.38 43.25 45.89 48.52 51.21 53.78 | 58.15 60.9 63.35 65.99 68.92 71.49 74.54 77.23 79.81 82.62 85.31 87.88 90.75 93.45 96.02 98.65"
  \once \override Score.RehearsalMark.extra-offset = #'(3.5 . -0.1) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((0.6 . -0.3) (-2.9 . -0.3) (3.4 . -0.8) (-0.1 . -0.4)) Slur e'16^( d' e' d' \once \override Beam.positions = #'(-2.1 . -2.8) e' d' e' cis' d' cis' d' cis' \once \override Beam.positions = #'(-2.8 . -2.9) d' cis' d' b |
  cis'16 b cis' b \once \override Beam.positions = #'(-3.1 . -3.9) cis' b cis' a d' cis' d' cis' \once \override Beam.positions = #'(-2.6 . -3.2) d' cis' d' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.68)) \euterpes-bars "11.07 56.18 100.25" \euterpes-places "14.96 17.65 20.04 22.14 24.71 27.34 30.03 32.6 35.24 37.93 40.68 43.37 46.01 48.52 51.15 53.84 | 58.27 61.02 63.65 66.29 69.1 71.79 74.72 77.41 79.99 82.68 85.25 88 90.58 93.63 96.2 98.83"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . -0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \shape #'((1.3 . 0.0) (-2.3 . -0.7) (2.1 . -0.4) (-1.5 . 0.0)) Slur e'16^( d' e' d' \once \override Beam.positions = #'(-2.2 . -2.9) e' d' e' cis' e' d' e' d' \once \override Beam.positions = #'(-2.1 . -3.1) e' d' e' b |
  e'16 d' e' d' \once \override Beam.positions = #'(-2.5 . -4.0) e' d' e' a e' d' e' d' e' d' e' b) |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.15)) \euterpes-bars "10.22 56.45 100.06" \euterpes-places "14.11 16.77 19.55 22.2 24.8 27.46 30.18 32.83 35.43 38.32 40.75 43.34 46.06 48.78 51.49 54.15 | 58.28 60.88 63.42 66.2 68.91 71.57 74.35 76.89 79.66 82.26 84.92 87.34 90.29 93.01 95.72 98.08"
  \key a \major \once \override Score.RehearsalMark.extra-offset = #'(2.7 . -0.0) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \shape #'((0.9 . 0.2) (-2.6 . 1.4) (0.7 . 0.0) (-0.3 . -0.4)) Slur cis'16^( e' cis' e' cis' e' cis' e' \once \override Beam.positions = #'(-2.9 . -2.9) d' e' cis' e' \once \override Beam.positions = #'(-3.0 . -2.9) d' e' cis' e' |
  b16 e' b e' b e' b e' cis' e' b e' \once \override Beam.positions = #'(-3.1 . -3.2) cis' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.46)) \euterpes-bars "10.32 56.44 100.16" \euterpes-places "14.21 16.93 19.53 22.24 24.78 27.62 30.22 32.81 35.47 38.37 40.85 43.44 46.16 49.05 51.53 54.25 | 58.15 60.92 63.52 66.24 68.95 71.67 74.45 76.93 79.58 82.24 84.9 87.5 90.39 93.11 95.53 98.13"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . -0.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((1.3 . 0.7) (-2.3 . 0.8) (-3.5 . 0.4) (-1.3 . -0.5)) Slur a16^( e' a e' \once \override Beam.positions = #'(-3.8 . -3.8) a e' a e' \once \override Beam.positions = #'(-3.7 . -3.7) b e' a e' \once \override Beam.positions = #'(-3.7 . -3.7) b e' a e' |
  b16 e' b e' b e' b e' \once \override Beam.positions = #'(-3.0 . -3.2) cis' e' b e' \once \override Beam.positions = #'(-2.9 . -3.2) cis' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.57)) \euterpes-bars "10.63 56.51 100.18" \euterpes-places "14.35 16.89 19.72 22.32 24.92 27.46 30.18 32.95 35.55 38.21 40.86 43.4 46.36 49.01 51.73 54.27 | 58.28 60.94 63.48 66.31 68.97 71.69 74.35 77 79.66 82.14 85.03 87.51 90.47 93.36 95.78 98.26"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . -0.1) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -2.8) \shape #'((2.5 . 0.9) (-1.0 . 0.5) (3.2 . 1.0) (-0.4 . -0.4)) Slur a16^( e' d' cis' \once \override Beam.positions = #'(-3.3 . -2.0) b cis' d' e' cis' e' d' cis' \once \override Beam.positions = #'(-3.1 . -1.9) b cis' d' e' |
  cis'16 e' d' cis' b cis' d' e' cis' e' d' cis' b cis' d' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.71)) \euterpes-bars "10.75 56.57 100.18" \euterpes-places "14.35 16.89 19.61 22.32 24.86 27.4 30.29 32.89 35.55 38.38 40.8 43.58 46.3 49.13 51.61 54.15 | 58.34 60.76 63.48 66.31 68.91 71.63 74.35 76.94 79.66 82.26 85.03 87.87 90.59 93.36 95.84 98.38"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . -0.1) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.8 . 0.1) (-2.7 . 0.5) (3.2 . -0.7) (-0.4 . -0.6)) Slur cis'16^( a b cis' \once \override Beam.positions = #'(-3.1 . -3.2) d' b cis' d' \once \override Beam.positions = #'(-3.8 . -3.8) e' a b cis' d' b cis' d' |
  \once \override Beam.positions = #'(-3.9 . -3.8) e'16 a b cis' d' b cis' d' \once \override Beam.positions = #'(-3.8 . -3.8) e' a b cis' \once \override Beam.positions = #'(-3.1 . -3.2) d' b cis' d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.07)) \euterpes-bars "10.39 56.22 99.89" \euterpes-places "14.17 16.71 19.43 22.03 24.57 27.22 30 32.66 35.31 38.03 40.57 43.28 46 48.78 51.26 53.97 | 57.81 60.65 63.24 65.96 68.68 71.28 73.99 76.71 79.25 81.73 84.92 87.46 90.23 93.18 95.55 98.08"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . -0.1) \mark \markup \fontsize #-4.2 \number "17." \repeat volta 2 { \once \override Beam.positions = #'(-2.8 . -2.8) \shape #'((1.7 . 0.3) (3.9 . 1.0) (3.0 . 0.6) (-0.5 . 0.2)) Slur e'16^( d' cis' e' d' cis' d' cis' d' cis' b d' cis' b cis' b |
  \once \override Beam.positions = #'(-4.0 . -3.9) cis'16 b a cis' \stemDown \once \override Beam.positions = #'(-4.0 . -3.9) b a b a \stemNeutral \once \override Beam.positions = #'(-3.1 . -3.2) d' cis' b d' cis' b cis' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.46)) \euterpes-bars "11.1 56.63 100.36" \euterpes-places "14.64 17.24 19.78 22.38 24.98 27.58 30.47 33.01 35.73 38.5 41.04 43.7 46.36 49.19 51.67 54.39 | 58.28 61.12 63.54 66.43 69.03 71.57 74.46 77 79.78 82.32 85.15 87.87 90.82 93.6 96.14 98.56"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . -0.1) \mark \markup \fontsize #-4.2 \number "18." \repeat volta 2 { \once \override Beam.positions = #'(-3.0 . -2.3) \shape #'((1.5 . 0.6) (0.5 . 1.2) (3.2 . 0.5) (-0.4 . -0.7)) Slur cis'16^( d' e' d' cis' d' cis' d' b cis' d' cis' b cis' b cis' |
  \once \override Beam.positions = #'(-3.7 . -3.2) a16 b cis' b \stemDown \once \override Beam.positions = #'(-3.9 . -3.9) a b a cis' \stemNeutral b cis' d' cis' b cis' b d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.12)) \euterpes-bars "11.4 56.63 100.42" \euterpes-places "14.88 17.42 20.02 22.68 25.27 27.87 30.53 33.25 35.79 38.68 41.22 43.82 46.53 49.43 51.91 54.56 | 58.46 61.3 63.6 66.61 69.33 71.92 74.64 77.3 79.78 82.44 85.21 88.11 90.94 93.66 96.08 98.73"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . -0.1) \mark \markup \fontsize #-4.2 \number "19." \repeat volta 2 { \once \override Beam.positions = #'(-3.1 . -3.1) \shape #'((0.9 . 0.1) (-2.6 . 0.8) (2.8 . -0.5) (-0.8 . -0.4)) Slur cis'16^( e' b e' \once \override Beam.positions = #'(-2.9 . -2.2) cis' e' d' e' \once \override Beam.positions = #'(-3.9 . -3.8) b e' a e' \once \override Beam.positions = #'(-3.2 . -2.6) b e' cis' e' |
  a16 e' b e' \once \override Beam.positions = #'(-3.7 . -3.7) cis' e' a e' b e' cis' e' \once \override Beam.positions = #'(-3.1 . -3.1) d' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.20)) \euterpes-bars "10.92 56.45 100.24" \euterpes-places "14.7 17.24 19.9 22.38 25.1 27.64 30.47 33.01 35.67 38.44 40.98 43.7 46.3 49.07 51.73 54.27 | 58.28 60.76 63.6 66.37 69.21 71.69 74.23 76.89 79.42 82.02 84.98 87.75 90.7 93.36 95.84 98.56"
  \once \override Score.RehearsalMark.extra-offset = #'(3.3 . -0.1) \mark \markup \fontsize #-4.2 \number "20." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.7 . 0.2) (-2.8 . 0.8) (4.1 . 1.1) (0.5 . -0.4)) Slur cis'16^( a b a \stemNeutral cis' a d' a \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) b a cis' a \stemNeutral d' a b a |
  cis'16 a d' a e' a cis' a \stemDown \once \override Beam.positions = #'(-3.8 . -3.6) b a cis' a \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) d' a e' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.75)) \euterpes-bars "11.04 56.51 100.12" \euterpes-places "14.64 17.24 19.78 22.38 24.92 27.64 30.35 32.95 35.55 38.32 40.86 43.4 46.24 49.07 51.61 54.27 | 58.28 60.59 63.24 66.14 68.74 71.51 74.17 76.89 79.37 81.79 84.8 87.63 90.7 93.24 95.9 98.38"
  \once \override Score.RehearsalMark.extra-offset = #'(3.3 . -0.1) \mark \markup \fontsize #-4.2 \number "21." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.4 . -0.1) (-3.1 . 1.0) (3.8 . 1.2) (0.3 . 0.1)) Slur cis'16^( a b a \once \override Beam.positions = #'(-3.8 . -3.8) b a cis' a \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.7) d' a b a b a d' a |
  \once \override Beam.positions = #'(-3.8 . -3.8) e'16 a b a \once \override Beam.positions = #'(-3.9 . -3.8) b a e' a \once \override Beam.positions = #'(-3.8 . -3.7) d' a b a b a d' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.43)) \euterpes-bars "11.22 56.1 99.89" \euterpes-places "14.7 17.3 19.66 22.14 24.92 27.52 30.29 32.83 35.49 38.27 40.8 43.4 46.3 49.01 51.49 54.03 | 57.93 60.76 63.19 66.08 68.68 71.33 74.11 76.77 79.13 81.73 84.8 87.57 90.47 93.12 95.66 98.44"
  \once \override Score.RehearsalMark.extra-offset = #'(3.3 . -0.1) \mark \markup \fontsize #-4.2 \number "22." \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -1.9) \shape #'((0.4 . 0.2) (-3.1 . 1.5) (3.0 . -0.5) (-0.5 . -0.1)) Slur cis'16^( e' d' e' \once \override Beam.positions = #'(-2.9 . -2.9) d' e' cis' e' \once \override Beam.positions = #'(-3.2 . -2.9) b e' cis' e' \once \override Beam.positions = #'(-3.2 . -3.2) cis' e' b e' |
  \once \override Beam.positions = #'(-4.0 . -3.0) a16 e' b e' \once \override Beam.positions = #'(-3.8 . -3.7) b e' a e' \once \override Beam.positions = #'(-3.2 . -2.8) b e' cis' e' \once \override Beam.positions = #'(-3.2 . -3.2) cis' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.08)) \euterpes-bars "11.4 56.16 99.83" \euterpes-places "14.82 17.36 19.78 22.26 24.86 27.46 30.23 32.89 35.55 38.27 40.92 43.28 46.3 48.89 51.67 54.21 | 57.99 60.65 63.3 66.02 68.8 71.33 73.99 76.77 79.42 81.73 84.56 87.57 90.47 93.24 95.84 98.14"
  \once \override Score.RehearsalMark.extra-offset = #'(3.3 . -0.2) \mark \markup \fontsize #-4.2 \number "23." \repeat volta 2 { \once \override Beam.positions = #'(-3.7 . -3.7) \shape #'((0.9 . 0.3) (-2.6 . 0.9) (3.2 . 1.1) (-0.3 . -0.3)) Slur cis'16^( a cis' e' \once \override Beam.positions = #'(-3.7 . -3.7) d' a d' e' \once \override Beam.positions = #'(-3.8 . -3.8) cis' a cis' e' \once \override Beam.positions = #'(-3.8 . -3.8) b a b e' |
  \once \override Beam.positions = #'(-2.8 . -3.9) cis'16 e' cis' a \once \override Beam.positions = #'(-2.4 . -3.7) d' e' d' a \once \override Beam.positions = #'(-3.0 . -3.9) cis' e' cis' a \once \override Beam.positions = #'(-3.2 . -3.9) b e' b a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.78)) \euterpes-bars "11.34 56.16 99.89" \euterpes-places "14.94 17.48 19.84 22.38 25.04 27.64 30.35 32.95 35.61 38.44 40.86 43.52 46.24 49.01 51.43 54.21 | 57.93 60.82 63.01 66.14 68.85 71.33 74.11 76.71 79.31 81.73 84.62 87.51 90.53 93.18 95.66 98.56"
  \once \override Score.RehearsalMark.extra-offset = #'(3.5 . -0.1) \mark \markup \fontsize #-4.2 \number "24." \repeat volta 2 { \shape #'((0.5 . 0.3) (-3.0 . 0.9) (3.4 . -0.5) (-0.1 . -0.4)) Slur cis'16^( a cis' a e' d' e' d' cis' b cis' b d' cis' d' cis' |
  \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) b16 a b a \stemNeutral cis' b cis' b d' cis' d' cis' e' d' e' d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.68)) \euterpes-bars "11.16 50.9 89.02 100.33" \euterpes-places "15 17.36 19.61 22.03 24.15 26.4 28.64 30.94 33.13 35.55 37.67 40.16 42.22 44.47 46.95 48.89 | 52.91 55.15 57.52 59.94 62.18 64.31 66.73 69.03 71.16 73.34 75.7 78.24 80.31 82.61 84.8 86.98 | 93.95"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . -0.1) \mark \markup \fontsize #-4.2 \number "25." \repeat volta 2 { \shape #'((0.5 . 0.2) (-3.1 . 0.2) (-1.7 . -0.9) (-0.3 . -0.1)) Slur cis'16^( e' d' cis' b cis' b d' cis' e' d' cis' b cis' b d' |
  \once \override Beam.positions = #'(-3.9 . -3.9) cis'16 a b cis' \once \override Beam.positions = #'(-2.9 . -2.8) d' cis' d' e' \once \override Beam.positions = #'(-3.8 . -3.8) cis' a b cis' \once \override Beam.positions = #'(-2.9 . -2.8) d' cis' d' e') |
  }
  a1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
