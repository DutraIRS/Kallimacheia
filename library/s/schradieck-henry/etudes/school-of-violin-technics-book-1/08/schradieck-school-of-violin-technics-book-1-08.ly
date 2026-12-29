\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section VIII (G. Schirmer), printed page 11.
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
  left-margin = 19.87\mm
  right-margin = 15.45\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 11
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.2 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.5 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(44.76 . -12.70) \fontsize #8.1 "VIII."
  \translate #'(31.57 . -15.35) \fontsize #0.5 \override #'(line-width . 37.38) \justify-line { "Exercises" "in" "the" "Second" "Position." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.16)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.66)
  \override Staff.KeySignature.padding = #0.17
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.63)) \euterpes-bars "32.04 54.98 77.62 100.18" \euterpes-places "10.98 12.38 13.53 14.87 16.2 17.66 18.93 20.27 21.42 22.94 24.15 25.49 26.64 27.98 29.13 30.59 | 34.04 35.5 36.78 38.17 39.57 40.78 41.93 43.33 44.66 46.06 47.33 48.61 49.82 51.22 52.49 53.89 | 56.26 57.65 58.8 60.2 61.41 62.93 64.14 65.66 66.63 68.09 69.18 70.58 72.34 73.73 74.89 76.28 | 78.77 80.04 81.56 82.84 84.17 85.63 86.9 88.3 89.57 90.54 92.12 93.39 94.61 95.88 97.28 98.55"
  \once \override Staff.TimeSignature.extra-offset = #'(0.4 . 0) \time 4/4 \once \override Staff.KeySignature.extra-offset = #'(-0.8 . 0) \key bes \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.1) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.9 . 0.5) (-2.6 . -1.0) (-5.0 . 1.5) (-0.3 . -0.0)) Slur bes,16_\tweak extra-offset #'(-0.1 . -0.4) -1^( c bes, c bes, c bes, c bes, c bes, c \once \override Beam.positions = #'(0.8 . 0.7) bes, c bes, d |
  c16 d c d c d c d c d c d c d c es) |
  \shape #'((0.8 . -0.1) (0.1 . 0.8) (0.4 . 1.6) (-0.2 . -0.1)) Slur d16^( es d es f g f g a bes a bes c' d' c' d' |
  \once \override Beam.positions = #'(-2.2 . -2.8) es'16 d' es' c' \stemDown \once \override Beam.positions = #'(-3.7 . -3.8) bes a c'^\tweak extra-offset #'(-0 . -1.6) -4 a \stemNeutral g f g es d c es c) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.44)) \euterpes-bars "7.46 32.65 56.07 78.71 100.42" \euterpes-places "11.23 12.56 13.96 15.35 16.45 18.02 19.18 20.57 21.91 23.3 24.58 25.97 27.19 28.64 29.98 31.43 | 33.92 35.32 36.53 38.05 39.26 40.78 42.05 43.63 45.33 46.91 48.06 49.46 50.85 52.31 53.58 54.92 | 57.47 59.05 60.38 61.53 62.99 64.39 65.6 67.06 68.27 69.61 71 72.4 73.73 75.01 76.4 77.8 | 79.8 81.26 82.47 83.81 85.08 86.6 87.75 89.03 90.3 91.7 93.21 94.43 95.82 97.16 98.55 99.58"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.0) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((1.1 . 0.4) (3.1 . 1.1) (-1.8 . 0.5) (-0.0 . -0.3)) Slur bes,16^( c bes, c d es d es f g f g a bes a bes |
  f16 g f g a bes a bes c' d' c' d' es' f' es' f') |
  \shape #'((1.0 . -0.8) (2.8 . 0.7) (-4.8 . 1.7) (0.1 . -0.4)) Slur d'16^( es' d' es' \once \override Beam.positions = #'(-1.1 . -0.8) f' g' a' bes' d''^\tweak extra-offset #'(0.1 . 0.4) -4 bes' d'' bes' a' g' bes' g' |
  f'16 es' g'^4 es' d' c' es' c' \stemDown \once \override Beam.positions = #'(-3.7 . -3.7) bes a c'^\tweak extra-offset #'(-0.1 . -1.1) -4 a \stemNeutral g f es c) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.83)) \euterpes-bars "7.89 29.98 52.37 76.16 100.6" \euterpes-places "11.41 12.68 13.84 14.81 16.02 17.3 18.39 19.54 20.69 21.85 23.12 24.15 25.37 26.4 27.61 28.89 | 31.68 33.07 34.29 35.38 37.02 38.17 39.51 41.63 42.9 43.94 45.45 46.3 47.46 48.61 50 51.16 | 54.31 55.28 56.68 57.89 59.77 61.9 63.29 64.45 65.6 67.48 68.82 69.73 70.94 72.15 73.55 74.76 | 78.41 79.5 80.89 81.86 83.26 84.35 85.69 86.84 87.99 90.97 92.48 93.64 95.15 96.55 98.01 99.46"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(-0.1 . 0.8) \shape #'((1.3 . 0.1) (2.8 . 1.0) (-1.4 . 1.2) (0.0 . 0.2)) Slur bes,16^( c bes, d \once \override Beam.positions = #'(2.0 . 2.7) f g f a bes a bes f \once \override Beam.positions = #'(1.2 . 0.4) es d c bes, |
  \once \override Beam.positions = #'(2.2 . 2.7) f16 g f a \once \override Beam.positions = #'(-2.8 . -2.3) c' d' c' e' f' e' f' c' bes a g f) |
  \shape #'((1.0 . 0.3) (3.1 . 1.1) (0.4 . -0.0) (0.0 . -0.8)) Slur bes16^( a bes f \once \override Beam.positions = #'(-2.2 . -2.9) d' cis' d' bes f' e' f' d' bes' a' bes' f'^4 |
  \once \override Beam.positions = #'(-2.0 . -2.6) es'!16 d' es' c' \once \override Beam.positions = #'(-2.6 . -3.0) es' d' es' bes a gis a f es d es c) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.44)) \euterpes-bars "7.95 31.37 52.9 76.65 100.84" \euterpes-places "11.71 13.05 14.2 15.47 16.63 17.72 18.99 20.27 21.91 23.06 24.27 25.55 26.7 27.92 29.31 30.34 | 32.95 34.29 35.32 36.78 38.84 40.11 41.45 42.48 43.63 44.91 46.12 47.27 48.31 49.64 50.79 52.13 | 56.07 57.23 58.62 59.77 62.14 63.17 64.39 65.6 66.75 68.03 69 70.39 71.91 73.19 74.34 75.37 | 78.71 80.17 81.62 82.84 84.17 85.51 86.78 88.05 89.27 90.78 91.94 93.27 94.43 95.88 97.22 98.8"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(0.3 . 1.1) \shape #'((0.7 . -0.7) (2.5 . 0.2) (-1.5 . -0.9) (-0.1 . -0.3)) Slur bes,16^( c bes, d f a bes d' \once \override Beam.positions = #'(-2.2 . -2.2) es' d' es' c' \once \override Beam.positions = #'(2.5 . 1.6) a f es c |
  \once \override Beam.positions = #'(1.1 . 2.1) d16 es d f \once \override Beam.positions = #'(-3.5 . -2.4) a bes d' f' g' a' g' bes' a' bes' a' c'') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.4 . -0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(0.0 . -0.8) \shape #'((0.9 . 0.1) (0.2 . -0.9) (-5.2 . 1.2) (-0.2 . -0.3)) Slur bes'16^( a' bes' g' e' c' bes g \once \override Beam.positions = #'(2.2 . 2.9) f g f a \once \override Beam.positions = #'(-2.8 . -2.2) c' e' f' d' |
  \once \override Beam.positions = #'(-2.1 . -2.7) es'!16 d' es' c' a g f es \once \override Beam.positions = #'(1.0 . 1.9) d es d f_\tweak extra-offset #'(-0.1 . -0.4) -4 \once \override Beam.positions = #'(0.9 . 2.1) c d c f_4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.46)) \euterpes-bars "8.07 42.72 70.64 102.22" \euterpes-places "11.77 13.35 14.81 17.36 18.99 21.48 22.88 25.37 26.94 29.43 30.95 33.44 34.77 37.26 38.84 41.51 | 44.42 46.97 48.37 50 51.4 53.04 54.5 55.89 57.41 58.74 60.32 62.75 64.2 65.66 67.06 69.48 | 72.22 74.82 75.8 78.16 79.5 81.92 83.14 85.38 86.6 89.03 90.36 92.91 93.94 96.31 97.52 99.89"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(0.1 . 0.0) \shape #'((0.7 . 0.3) (1.2 . 0.8) (-4.5 . -0.3) (-1.0 . -0.2)) Slur bes,16^( c bes, ces \once \override Beam.positions = #'(0.1 . 0.0) bes, c bes, ces \once \override Beam.positions = #'(0.1 . 0.0) bes, c bes, ces \once \override Beam.positions = #'(0.0 . 0.1) bes, c bes, ces |
  \once \override Beam.positions = #'(-0.0 . 1.0) bes,16 c! bes, d \once \override Beam.positions = #'(2.1 . 2.8) f g f a bes a bes as bes g bes ges) |
  \once \override Beam.positions = #'(2.2 . 2.1) \shape #'(((0.3 . -0.3) (-3.0 . -1.9) (-2.4 . 0.4) (0.2 . -0.6)) ((1.3 . -0.3) (-0.2 . -1.0) (-3.8 . 0.9) (0.1 . -0.3))) Slur f16^( g! f ges \once \override Beam.positions = #'(2.2 . 2.1) f g f ges \once \override Beam.positions = #'(2.1 . 2.1) f g f ges \once \override Beam.positions = #'(2.2 . 2.1) f g f ges |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.86)) \euterpes-bars "33.24 59.84 85.26 101.4" \euterpes-places "8.74 10.86 12.14 13.59 15.41 16.69 17.9 19.78 21.3 23.36 24.7 25.67 27 29.31 30.65 31.74 | 37.44 38.6 39.99 41.93 43.39 45.57 46.85 47.94 49.22 50.25 51.58 53.83 54.98 56.01 57.41 58.56 | 61.6 62.63 64.08 65.24 67.54 68.88 71.06 72.28 74.28 75.67 77.8 79.13 80.04 81.38 82.41 83.87 | 87.69 89.87 91.27 93.46 94.85 96.97 98.13 99.71"
  \once \override Beam.positions = #'(2.1 . 2.8) f16 g! f a \once \override Beam.positions = #'(-2.8 . -2.2) c' d' c' e' f' es' f' d' f' des' f' c') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.3 . -0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((0.2 . -0.1) (-1.9 . -0.9) (0.3 . -0.7) (-0.1 . -0.5)) Slur bes16^( a bes as bes a bes g bes a bes ges bes a bes es |
  bes16 a bes bes, ces bes, c bes, des bes, d bes, \once \override Beam.positions = #'(2.8 . 4.2) d f bes d') |
  \shape #'(((0.5 . 0.3) (1.8 . 0.2) (-0.1 . -0.0) (0.4 . 0.3)) ((1.0 . 0.9) (-2.4 . 0.4) (0.8 . -0.1) (0.0 . -0.2))) Slur f'16^( e' f' es' f' e' f' d' \bar ""
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.51)) \euterpes-bars "20.57 49.75 75.55 102.25" \euterpes-places "8.86 10.01 11.53 13.96 15.29 16.51 17.96 19.36 | 22.33 24.76 26.16 27.31 29.92 31.13 33.68 34.95 37.26 38.66 41.14 42.24 43.75 44.91 46.36 47.52 | 53.95 55.41 56.8 58.01 59.59 60.75 62.2 63.54 64.93 66.09 67.54 68.76 70.09 71.43 72.82 74.46 | 77.43 78.77 80.29 81.74 84.29 85.63 87.02 88.24 89.75 91.03 92.61 93.76 95.15 96.43 97.89 100.13"
  f'16 e' f' des' f' e' f' bes |
  \once \override Beam.positions = #'(-2.5 . -4.1) f'16 e' f' f ges f g f as f a f \stemUp \once \override Beam.positions = #'(5.0 . 5.0) c' f f' f) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . -0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \stemNeutral \shape #'((0.3 . -0.4) (2.6 . 0.5) (-2.9 . 0.5) (-0.6 . -0.1)) Slur bes16^( d' f' d' bes f d_3 f \once \override Beam.positions = #'(-2.9 . -2.4) bes d' f' d' \once \override Beam.positions = #'(3.0 . 2.2) bes f d f |
  bes16 a bes f \stemDown \once \override Beam.positions = #'(-4.1 . -3.1) g a bes c' \stemNeutral d' c' d' a \once \override Beam.positions = #'(-3.1 . -2.1) bes c' d' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.36)) \euterpes-bars "28.58 53.09 79.13 102.25" \euterpes-places "9.04 10.26 11.47 12.93 13.84 15.23 16.38 17.84 18.81 20.03 21.36 22.51 23.49 25 26.09 27.49 | 30.52 32.83 34.17 35.2 36.53 37.69 39.08 40.36 41.69 42.97 44.42 45.45 46.73 49.09 50.43 51.52 | 57.1 58.5 59.77 61.35 63.17 64.51 65.96 67.24 68.57 70.09 71.3 72.58 73.85 75.31 76.58 77.98 | 80.77 81.86 83.32 84.72 86.54 87.81 89.09 90.66 92 93.33 94.61 96 97.34 98.61 99.77 101.04"
  \once \override Beam.positions = #'(-1.2 . -0.1) \shape #'((0.3 . -0.4) (-0.2 . -0.2) (-1.4 . 2.0) (0.7 . -1.8)) Slur f'16^( a' c'' a' \once \override Beam.positions = #'(-3.7 . -3.7) f' c' a c' \once \override Beam.positions = #'(-1.2 . -0.1) f' a' c'' a' \once \override Beam.positions = #'(-3.8 . -3.8) f' c' a c' |
  f'16 e' f' g' a' g' a' bes' c'' bes' c'' a' \once \override Beam.positions = #'(-1.9 . -3.4) f' es' c' a) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.7 . -0.1) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(2.9 . 2.1) \shape #'((0.5 . -0.1) (-3.0 . -1.6) (-1.5 . 2.4) (0.6 . -2.1)) Slur bes16^( f d f bes d' f' d' \once \override Beam.positions = #'(3.0 . 2.3) bes f d f bes d' f' d' |
  \once \override Beam.positions = #'(3.0 . 2.2) bes16 bes, d f \once \override Beam.positions = #'(-3.2 . -2.0) bes d' f' bes' d''_\tweak extra-offset #'(-0.2 . 0.6) -4 bes' f' d' \once \override Beam.positions = #'(-2.3 . -3.0) bes' f' d' bes) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.04)) \euterpes-bars "34.47 65.1 102.19" \euterpes-places "9.1 10.68 12.32 13.65 15.35 16.87 18.51 20.15 21.85 23.42 25.06 26.7 28.22 29.92 31.5 33.26 | 36.59 39.38 40.96 42.6 44.12 45.7 47.27 48.91 50.49 52.92 54.43 56.19 57.59 59.29 61.9 63.6 | 70.39 71.97 74.76 76.46 79.07 80.41 82.23 83.81 85.32 88.05 90.72 93.33 95.76 97.16 98.8 100.49"
  \once \override Beam.positions = #'(-3.9 . -4.0) \shape #'((0.9 . -0.4) (-2.7 . 0.4) (-0.3 . 0.8) (-0.2 . -1.4)) Slur f'16^( c' a c' \once \override Beam.positions = #'(-1.3 . -0.8) f' a' c'' a' \once \override Beam.positions = #'(-3.8 . -3.9) f' c' a c' \once \override Beam.positions = #'(-1.1 . -0.2) f' a' c'' a' |
  f'16 e' f' g' a' g' a' bes' c'' b' c'' a' f' e' es' c') |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.5 . -0.1) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(3.0 . 2.2) \shape #'((-0.3 . -0.5) (2.6 . -2.0) (-5.8 . -0.7) (-1.1 . 0.0)) Slur bes16_\tweak extra-offset #'(-0.1 . 1.7) -4_( a_\tweak extra-offset #'(0.1 . 1) -3 as_\tweak extra-offset #'(-0 . 1.5) -3 g_\tweak extra-offset #'(-0.1 . 1.1) -2 ges_\tweak extra-offset #'(-0.2 . 0.1) -2 f_\tweak extra-offset #'(-0.1 . -0.2) -1 d_\tweak extra-offset #'(0 . 1) -3 bes, \once \override Beam.positions = #'(2.8 . 2.5) bes a as g \once \override Beam.positions = #'(2.1 . 1.1) ges f d bes,) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.38)) \euterpes-bars "37.87 69.67 100.84" \euterpes-places "8.92 11.41 14.08 15.41 17.78 19.18 20.81 21.91 23.36 25.85 28.4 30.34 32.53 33.74 35.32 36.71 | 39.51 40.78 43.27 44.54 47.27 48.73 50.91 53.52 54.8 57.47 58.74 61.11 63.29 64.69 67.06 68.39 | 72.64 74.16 76.83 78.41 81.08 82.41 83.75 85.38 87.87 89.21 90.72 92.3 94.97 96.43 97.76 99.34"
  \once \override Beam.positions = #'(-1.2 . -2.2) \shape #'((0.9 . 0.4) (2.8 . 0.0) (-0.3 . -0.4) (0.5 . 0.3)) Slur f'16^\tweak extra-offset #'(-0 . -0.6) -4^( e'^\tweak extra-offset #'(0.1 . -0.2) -3 es'^\tweak extra-offset #'(-0 . 0.2) -3 d'^\tweak extra-offset #'(0 . -0.4) -2 \stemDown \once \override Beam.positions = #'(-2.8 . -4.2) des'^2 c'^\tweak extra-offset #'(0 . -0.2) -1 a^\tweak extra-offset #'(0 . -1.2) -3 f^\tweak extra-offset #'(0.3 . -2.3) -1 \stemNeutral f' e' es' d' \stemDown \once \override Beam.positions = #'(-2.8 . -4.5) des' c' a f) |
  \stemNeutral \once \override Beam.positions = #'(0.1 . -0.9) \shape #'((-0.7 . 1.3) (-0.4 . 1.4) (-0.6 . 1.5) (0.6 . 1.1)) Slur bes'16^\tweak extra-offset #'(-0 . -0.3) -3^( a'^\tweak extra-offset #'(0.2 . -1.1) -2 as'^\tweak extra-offset #'(0.1 . -1.5) -2 g'^\tweak extra-offset #'(0.2 . 0.2) -1 \once \override Beam.positions = #'(-1.1 . -2.1) ges'^\tweak extra-offset #'(0.2 . 0.2) -1 f'^\tweak extra-offset #'(0 . 0.3) -4 e'^\tweak extra-offset #'(0 . 0.2) -3 es'^\tweak extra-offset #'(-0.2 . -0.1) -3 \once \override Beam.positions = #'(-2.1 . -3.1) d'^\tweak extra-offset #'(0.2 . -0.2) -2 des'^\tweak extra-offset #'(-0.2 . -0.2) -2 c'^\tweak extra-offset #'(0.2 . -1.4) -1 b^\tweak extra-offset #'(-0 . -1.9) -1 \stemDown \once \override Beam.positions = #'(-3.2 . -3.9) bes^\tweak extra-offset #'(-0 . -1.3) -4 a^\tweak extra-offset #'(0.1 . -1.4) -3 as^\tweak extra-offset #'(0.1 . -2.1) -3 g^\tweak extra-offset #'(0.2 . -2.3) -2) |
  \stemNeutral \shape #'((1.1 . -0.6) (4.9 . -0.7) (0.5 . 1.0) (-1.0 . -0.3)) Slur ges16^\tweak extra-offset #'(0.5 . 0.1) -2_( f e^\tweak extra-offset #'(0.3 . -0.1) -1 f^\tweak extra-offset #'(0.4 . -0.1) -1 \once \override Beam.positions = #'(2.3 . 1.9) g f e f as f e f a f e f) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.99)) \euterpes-bars "8.31 42.66 71.24 102.35" \euterpes-places "11.77 13.29 15.6 17.05 19.48 21.06 23.73 26.16 27.61 30.1 31.31 33.68 35.02 37.44 39.93 41.51 | 45.15 46.67 49.22 51.46 52.8 55.16 56.56 58.93 60.32 61.78 63.72 64.81 65.9 67.3 68.7 70.46 | 72.58 74.1 76.34 78.65 80.1 82.35 83.75 85.99 87.33 89.69 91.7 92.91 95.03 96.49 98.67 100.98"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . -0.1) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((-1.1 . -0.2) (-0.5 . -0.5) (0.1 . -0.4) (0.6 . -0.5)) RepeatTie bes,16-\tweak direction #DOWN \repeatTie-\tweak extra-offset #'(0.24 . -2.12) ^\upbow \shape #'((0.1 . 0.1) (-3.3 . 0.5) (3.9 . 1.8) (0.1 . -1.0)) Slur bes,^( b,_\tweak extra-offset #'(0.1 . -0.3) -2 c_2 \once \override Beam.positions = #'(0.8 . 1.2) cis_\tweak extra-offset #'(0.2 . -0.3) -3 d_\tweak extra-offset #'(0.1 . -0.3) -3 es!_\tweak extra-offset #'(-0 . -0.2) -4 e_\tweak extra-offset #'(0.1 . -0.2) -1 \once \override Beam.positions = #'(1.8 . 2.3) f_\tweak extra-offset #'(0.2 . -0.1) -1 fis_2 g_2 gis_3 \stemUp \once \override Beam.positions = #'(2.9 . 3.7) a_\tweak extra-offset #'(0.2 . 0.2) -3 bes!_\tweak extra-offset #'(-0.1 . 1.1) -4 b_\tweak extra-offset #'(0.3 . 1) -1 c'_\tweak extra-offset #'(0.3 . 1.8) -1 |
  \stemNeutral cis'16^\tweak extra-offset #'(0.1 . -0.4) -2 d'^\tweak extra-offset #'(-0.1 . -0.3) -2 es'!^3 e'^\tweak extra-offset #'(0 . 0.2) -3 f'^4 fis'^\tweak extra-offset #'(0.2 . 0.3) -1 g'^1 gis'^2 a'^\tweak extra-offset #'(0.1 . 0.2) -2 bes' c'' bes' a' bes' d''^\tweak extra-offset #'(0.1 . 0.2) -4 bes' |
  a'16) \shape #'(((0.8 . 0.5) (0.8 . 0.7) (-0.6 . 0.3) (0.2 . 0.8)) ((0.4 . -0.9) (-2.6 . 0.1) (-4.0 . -2.3) (1.8 . 0.9))) Slur c''^( b'^\tweak extra-offset #'(0.1 . -1.2) -3 bes'^3 \once \override Beam.positions = #'(-0.1 . -1.1) a'^2 as'^2 g'^\tweak extra-offset #'(0 . 0.2) -1 ges'^1 \once \override Beam.positions = #'(-1.1 . -2.0) f'^\tweak extra-offset #'(0.1 . 0.2) -4 e'^\tweak extra-offset #'(-0.2 . -0.1) -3 es'^\tweak extra-offset #'(-0 . -0.3) -3 d'^\tweak extra-offset #'(-0.1 . -0.2) -2 \once \override Beam.positions = #'(-2.2 . -3.0) des'^\tweak extra-offset #'(0.2 . -0.3) -2 c'^\tweak extra-offset #'(0.3 . -2) -1 b^\tweak extra-offset #'(0 . -1.9) -1 bes^\tweak extra-offset #'(-0.1 . -1.4) -4 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.07)) \euterpes-bars "39.13 67.54 93.56 101.4" \euterpes-places "9.22 11.41 12.87 15.29 16.69 19.42 21.85 23.18 25.61 26.82 29.07 30.34 33.01 34.47 36.11 37.38 | 43.21 44.85 46.42 47.94 49.46 51.04 52.55 54.07 55.59 56.98 58.56 59.96 61.6 63.23 64.75 66.15 | 69.06 70.82 72.28 73.73 75.37 76.89 78.47 79.92 81.38 83.02 84.53 86.11 87.75 89.39 90.6 92.24 | 97.95"
  \euterpes-slur-on "down" \once \override Beam.positions = #'(2.7 . 2.1) a!16_\tweak extra-offset #'(-0.1 . 0.7) -3 as_\tweak extra-offset #'(-0 . 1.2) -3 g_2 ges_2 \once \override Beam.positions = #'(1.9 . 1.0) f_\tweak extra-offset #'(0.2 . -0.2) -1 e_1 es_\tweak extra-offset #'(-0.2 . -0.5) -4 d_\tweak extra-offset #'(0.1 . -0.3) -3 \once \override Beam.positions = #'(0.7 . 0.1) des_\tweak extra-offset #'(0.1 . -0.4) -3 c b, c d c es c) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . -0.1) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 2.6) \shape #'((-0.0 . -0.4) (-1.3 . -0.9) (-3.1 . 1.6) (0.2 . -1.4)) Slur bes,16^( d f a \once \override Beam.positions = #'(2.8 . 1.3) bes f d bes, \once \override Beam.positions = #'(2.6 . 4.0) d f bes des' f' des' bes f) |
  \once \override Beam.positions = #'(-2.9 . -1.9) \shape #'((0.1 . -0.9) (-1.4 . -0.5) (-3.8 . 2.1) (-0.1 . 0.0)) Slur bes16^( d' f' bes' \once \override Beam.positions = #'(-1.6 . -2.1) d'' bes' f' d' bes' f' d' bes \once \override Beam.positions = #'(3.9 . 2.7) d' bes f d) |
  }
  bes,1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
