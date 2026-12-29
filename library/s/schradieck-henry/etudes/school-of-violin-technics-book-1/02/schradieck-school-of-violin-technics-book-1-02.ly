\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section II (G. Schirmer), printed page 4.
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
  left-margin = 21.56\mm
  right-margin = 17.13\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 4
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.2 \lower #10.4 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(48.58 . -13.51) \fontsize #7.1 "II."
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.07)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.26)) \euterpes-bars "54.3 100.52" \euterpes-places "11.2 13.93 17.73 20.33 22.82 25.55 28.28 30.77 33.67 35.98 38.83 41.5 44.17 46.66 49.32 51.81 | 56.32 58.93 62.66 65.39 68.12 70.66 73.15 76 79.56 82.34 84.89 87.38 90.05 92.72 95.39 97.93"
  \once \override Staff.TimeSignature.extra-offset = #'(2.2 . 0) \time 4/4 \key a \minor \clef treble \once \override Score.RehearsalMark.extra-offset = #'(4.5 . -0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -2.4) \shape #'((2.4 . 0.8) (1.3 . 1.2) (-0.9 . 0.1) (-2.0 . 0.3)) Slur a16^( e' dis' e' \once \override Beam.positions = #'(-3.8 . -2.9) a e' b e' c' e' b e' \once \override Beam.positions = #'(-3.7 . -3.7) c' e' a e' |
  \once \override Beam.positions = #'(-3.3 . -2.4) b16 e' dis' e' \once \override Beam.positions = #'(-3.5 . -2.5) b e' c' e' \once \override Beam.positions = #'(-3.1 . -3.2) d' e' c' e' \once \override Beam.positions = #'(-3.0 . -3.2) d' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.19)) \euterpes-bars "5.38 54.88 100.08" \euterpes-places "9.88 12.67 16.58 19.01 21.56 24.11 26.9 29.27 33.06 35.73 39.52 42.19 44.8 47.29 49.9 52.57 | 57.49 60.21 64.66 66.97 69.58 72.07 74.74 77.29 79.95 82.44 84.87 87.54 90.15 92.64 95.07 97.74"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . -0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \once \override Beam.positions = #'(-2.7 . -1.8) \shape #'((1.3 . 0.6) (-2.2 . -0.1) (2.2 . -0.1) (-1.3 . -0.2)) Slur c'16^( e' dis' e' \once \override Beam.positions = #'(-2.9 . -2.1) c' e' dis' e' d'! e' dis' e' \once \override Beam.positions = #'(-2.8 . -2.0) c' e' dis' e' |
  b16 e' dis' e' b e' dis' e' \once \override Beam.positions = #'(-2.8 . -2.1) c' e' dis' e' b e' dis' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.88)) \euterpes-bars "5.71 56.1 100.24" \euterpes-places "9.92 12.59 16.32 18.81 21.36 23.85 27.35 30.13 32.62 36.18 39.44 41.99 44.66 48.27 51.59 54.26 | 58.77 61.2 63.81 66.18 68.79 71.33 75.13 77.56 80.05 82.42 85.03 87.58 91.02 93.57 96 98.6"
  \once \override Score.RehearsalMark.extra-offset = #'(3.5 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -2.1) \shape #'((1.0 . 0.7) (-2.5 . 1.3) (2.5 . -0.8) (-1.0 . -0.3)) Slur c'16^( d' dis' e' c' b bes a c' d' dis' e' c' b bes a |
  \once \override Beam.positions = #'(-3.8 . -3.1) ais16 e' b e' c' e' cis' e' \once \override Beam.positions = #'(-2.8 . -2.8) d' e' cis' e' c' e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.16)) \euterpes-bars "5.57 60.29 100.1" \euterpes-places "10.2 14.05 17.31 20.87 24.54 27.21 30.77 33.08 35.63 39.01 42.92 46.42 49.97 52.41 55.84 58.22 | 62.13 64.44 66.63 69.83 72.15 75.47 77.78 81.22 83.41 85.78 88.03 90.29 92.66 94.97 97.28 99.48"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . 0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((2.3 . 0.5) (1.3 . -0.3) (2.5 . -0.6) (-1.0 . 0.1)) Slur e'16^( dis' d' cis' \once \override Beam.positions = #'(-2.6 . -3.5) c' b bes a e' dis' d' cis' c' b bes a |
  e'16 b! e' dis' e' d' e' dis' \once \override Beam.positions = #'(-2.9 . -2.9) e' c' e' dis' \once \override Beam.positions = #'(-3.1 . -3.1) e' b e' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.10)) \euterpes-bars "5.69 54.78 99.98" \euterpes-places "10.2 12.8 16.42 19.03 22.53 24.84 27.45 30 33.85 36.34 38.71 41.44 44.94 47.49 50.03 52.64 | 56.61 59.1 61.89 64.38 66.93 69.48 71.97 74.52 77.19 79.79 83.29 85.9 88.45 91.89 94.5 98.11"
  \once \override Score.RehearsalMark.extra-offset = #'(3.5 . -0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.7) \shape #'((1.1 . 0.2) (-2.4 . 0.3) (3.0 . -0.4) (-0.5 . -0.0)) Slur e'16^( a cis' d' \once \override Beam.positions = #'(-3.7 . -3.7) dis' e' a e' d' cis' d' cis' c' b c' b |
  d'16 c' d' c' \stemDown \once \override Beam.positions = #'(-3.8 . -3.7) b a b a \stemNeutral c' b ais b \once \override Beam.positions = #'(-3.1 . -2.2) c' cis' d' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.64)) \euterpes-bars "5.81 55.37 100.1" \euterpes-places "10.37 13.16 16.95 21.1 23.3 26.2 28.81 31.36 34.15 36.81 39.48 42.21 44.64 47.25 50.03 52.58 | 58.27 60.7 63.37 65.98 68.59 71.32 73.69 76.59 79.14 81.87 84.83 87.26 89.93 92.48 95.39 97.82"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . 0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((1.3 . 0.4) (-2.2 . 0.4) (-3.3 . 1.0) (-0.8 . -0.1)) Slur e'16^( a bes cis' \once \override Beam.positions = #'(-3.8 . -3.7) e' a bes cis' \once \override Beam.positions = #'(-3.8 . -3.7) e' a bes cis' \once \override Beam.positions = #'(-3.8 . -3.8) e' a bes cis' |
  d'16 f'^\tweak extra-offset #'(-0 . 0.2) -4 d' f' b! d' b d' c'! e' c' e' b e' b e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.53)) \euterpes-bars "6.17 53.47 100.04" \euterpes-places "10.73 13.4 15.71 18.5 22.05 24.6 27.03 29.7 32.37 34.98 37.47 40.19 43.69 46.12 48.37 51.46 | 55.67 58.33 62.07 64.68 68.71 71.02 73.63 76.24 78.73 81.39 84.06 86.49 90.17 92.78 95.33 97.82"
  \once \override Score.RehearsalMark.extra-offset = #'(3.8 . -0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(-3.7 . -3.7) \shape #'((1.2 . 0.7) (-2.3 . 2.0) (3.3 . 0.8) (-0.2 . -0.0)) Slur c'16^( a c' d' dis' e' b e' \once \override Beam.positions = #'(-3.7 . -3.7) c' a c' d' \once \override Beam.positions = #'(-3.1 . -3.1) dis' e' b e' |
  \once \override Beam.positions = #'(-3.8 . -3.8) c'16 a bes d'! \once \override Beam.positions = #'(-3.8 . -3.7) cis' a cis' e' \once \override Beam.positions = #'(-3.7 . -3.8) d' a d' f'^\tweak extra-offset #'(-0 . -1) -4 \once \override Beam.positions = #'(-3.8 . -3.8) b a b d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.40)) \euterpes-bars "6.46 53.12 100.34" \euterpes-places "10.79 13.58 16.42 18.85 21.4 24.19 26.8 29.58 32.07 34.68 37.35 39.9 42.51 45.17 47.78 50.57 | 55.84 58.63 61.18 64.08 66.75 69.66 72.44 75.17 77.96 80.62 83.47 86.31 89.22 91.83 94.56 97.4"
  \once \override Score.RehearsalMark.extra-offset = #'(3.9 . -0.1) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -2.1) \shape #'((0.6 . -0.3) (-2.9 . 0.8) (3.7 . 0.7) (0.2 . 0.4)) Slur c'16^( f'^4 e' d' c' e' d' c' b e' d' c' b d' c' b |
  \once \override Beam.positions = #'(-3.4 . -2.9) a16 d' c' b \stemDown \once \override Beam.positions = #'(-3.8 . -3.8) a c' b a \stemNeutral b e' d' c' b d' c' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.70)) \euterpes-bars "6.34 55.84 100.04" \euterpes-places "10.49 13.22 15.53 18.32 21.93 24.72 28.1 30.71 34.5 36.99 40.61 42.92 45.41 48.02 50.57 53.24 | 58.57 60.65 63.55 66.04 69.6 72.09 74.58 77.24 79.73 81.99 84.48 87.03 90.7 93.19 95.68 98.11"
  \once \override Score.RehearsalMark.extra-offset = #'(3.8 . -0.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((1.5 . 0.3) (0.5 . 0.5) (-3.8 . -0.6) (-1.4 . 0.3)) Slur c'16^( a e' a \once \override Beam.positions = #'(-3.9 . -3.8) dis' a d' a \once \override Beam.positions = #'(-3.8 . -3.8) cis' a c' a \once \override Beam.positions = #'(-3.8 . -3.8) b a d' a |
  \once \override Beam.positions = #'(-3.8 . -3.8) c'16 a b c' \once \override Beam.positions = #'(-3.8 . -3.8) cis' a b cis' \once \override Beam.positions = #'(-3.8 . -3.8) d' a f' d' \once \override Beam.positions = #'(-3.1 . -3.2) c' b e' d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.81)) \euterpes-bars "6.58 55.25 100.04" \euterpes-places "10.49 13.16 15.71 18.32 22.05 24.48 28.28 30.59 32.96 35.63 39.54 42.03 44.52 46.89 50.63 52.88 | 57.09 59.58 62.13 64.68 68.23 70.78 74.28 76.71 79.14 81.75 85.19 87.56 90.05 92.42 95.8 98.05"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . -0.1) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.2 . -0.3) (-3.3 . 1.8) (2.3 . -1.3) (-1.2 . 0.2)) Slur c'16^( e' a e' bes e' b e' c' e' cis' e' d' e' dis' e' |
  \once \override Beam.positions = #'(-3.7 . -3.8) c'16 e' a e' bes e' b e' c' e' cis' e' d' e' dis' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.22)) \euterpes-bars "6.88 55.61 99.92" \euterpes-places "10.91 13.4 17.07 19.09 23 25.37 28.93 31.54 34.74 37.41 39.66 42.39 46.06 48.61 50.92 53.59 | 57.39 59.76 63.08 65.68 69.06 71.55 74.87 77.36 80.68 83.23 85.37 88.15 91.47 93.84 96.27 98.76"
  \once \override Score.RehearsalMark.extra-offset = #'(3.9 . -0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(-2.9 . -2.2) \shape #'((1.0 . 0.1) (0.1 . 1.0) (-7.8 . 0.8) (-0.0 . -0.3)) Slur c'16^( e' dis' e' d' e' cis' e' c' e' b e' \once \override Beam.positions = #'(-3.9 . -3.8) bes e' a e' |
  \once \override Beam.positions = #'(-2.9 . -2.2) c'16 e' dis' e' d' e' cis' e' \once \override Beam.positions = #'(-3.1 . -3.1) c' e' b e' \once \override Beam.positions = #'(-3.9 . -3.9) bes e' a e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.81)) \euterpes-bars "6.82 52.29 91.74 100.36" \euterpes-places "12.63 14.88 17.13 19.33 22.76 26.02 28.16 30.35 32.61 36.04 38.3 40.37 43.69 45.83 47.84 50.15 | 55.19 57.15 60.82 62.84 65.15 67.23 69.54 71.73 73.81 76.12 78.31 80.45 82.82 85.01 87.14 89.46 | 95.92"
  \once \override Score.RehearsalMark.extra-offset = #'(3.9 . 0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(-3.7 . -3.9) \shape #'((0.7 . 0.0) (-2.8 . -0.2) (-2.4 . -0.5) (-0.7 . -0.0)) Slur dis'16^( e' a e' \once \override Beam.positions = #'(-3.8 . -3.8) cis' d' a d' \once \override Beam.positions = #'(-3.8 . -3.8) b c' a c' \once \override Beam.positions = #'(-3.8 . -3.9) cis' d' a d' |
  dis'16 e' c'! e' dis' e' b e' \once \override Beam.positions = #'(-2.9 . -2.9) dis' e' c' e' \once \override Beam.positions = #'(-3.2 . -3.2) dis' e' b e') |
  }
  a1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
