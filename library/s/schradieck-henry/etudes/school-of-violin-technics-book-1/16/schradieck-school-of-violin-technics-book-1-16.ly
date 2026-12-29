\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XVI (G. Schirmer), printed page 26 to 27.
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
  left-margin = 18.78\mm
  right-margin = 14.35\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 26
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #1.3 \lower #11.3 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.9 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #3.8 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(47.39 . -13.61) \fontsize #8.3 "XVI."
  \translate #'(33.39 . -15.91) \fontsize #1.3 \override #'(line-width . 38.17) \justify-line { "Exercises" "in" "the" "Sixth" "Position." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.22)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.57)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.53)) \euterpes-bars "53.86 102.49" \euterpes-places "7.47 10.61 13.51 16.36 19.32 22.04 24.89 27.91 30.82 33.72 36.68 39.47 42.49 45.33 48.18 51.08 | 55.68 58.52 61.37 64.39 68.44 71.53 74.25 77.22 80.06 82.78 85.68 88.53 91.49 94.34 97.18 99.96"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 \key f \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(0.9 . -0.1) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.7 . 0.4) (-3.0 . -7.4) (2.9 . -0.5) (-0.3 . 2.4)) Slur f16_1^( g f g f g f g \once \override Beam.positions = #'(1.9 . 2.8) f g f a \stemUp \once \override Beam.positions = #'(3.6 . 3.8) c'_\tweak extra-offset #'(-0.1 . 1.5) -4 a c' a |
  \stemNeutral \once \override Beam.positions = #'(2.2 . 4.1) f16 g a c' \once \override Beam.positions = #'(-1.1 . -0.2) f' g' a' c'' f''_\tweak extra-offset #'(-0.3 . 1.5) -3 a'' f'' c''^4 \once \override Beam.positions = #'(-2.0 . -4.0) a' f' c' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.40)) \euterpes-bars "6.78 55.84 101.98" \euterpes-places "10.16 13.19 15.91 18.27 21.11 23.83 26.56 29.22 33.15 35.87 38.41 41.32 43.74 46.64 49.3 53.36 | 57.65 61.4 64.18 66.73 69.33 72.11 74.95 77.67 81.43 83.78 86.69 89.53 92.38 94.98 97.58 100.3"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((-0.7 . -0.0) (-4.1 . 0.1) (-3.8 . 1.3) (-1.1 . -0.6)) Slur f16^( g f g \once \override Beam.positions = #'(1.9 . 2.8) f g f a c' d' c' d' c' d' c' es' |
  d'16 es' d' es' d' es' d' f' e' f' e' f' e' f' e' g'^4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.41)) \euterpes-bars "6.9 55.11 103.54" \euterpes-places "10.47 13.31 15.97 18.81 21.35 24.14 26.68 29.58 33.57 36.18 38.84 41.56 44.28 46.88 49.73 52.45 | 57.05 60.8 63.34 66.12 68.72 71.5 74.23 76.95 79.61 84.15 86.51 89.29 92.07 94.67 97.46 100.18"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \shape #'((1.3 . -0.2) (-2.2 . -0.3) (3.2 . 0.2) (-0.3 . -0.1)) Slur f'16^4^( e' f' e' f' e' f' d' bes a bes a bes a bes g |
  e'16 dis' e' dis' \once \override Beam.positions = #'(-2.1 . -2.9) e' dis' e' c' a gis a gis a gis a f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.90)) \euterpes-bars "53.6 101.98" \euterpes-places "7.2 11.31 13.97 16.88 19.6 22.38 25.04 28.01 30.79 34.78 37.26 39.99 42.95 45.73 48.46 51 | 55.59 59.59 62.49 65.03 67.75 70.48 73.38 76.16 79.73 83.66 86.33 89.11 91.89 94.43 97.21 100.06"
  \shape #'((1.3 . 0.5) (9.6 . 2.8) (2.7 . -0.5) (-0.8 . -0.3)) Slur d'!16^( cis' d' cis' \once \override Beam.positions = #'(-2.5 . -3.2) d' cis' d' bes g! fis g fis \once \override Beam.positions = #'(2.3 . 3.3) g fis g bes |
  a16 gis a gis \once \override Beam.positions = #'(2.9 . 3.8) a gis a c' e' dis' e' dis' \once \override Beam.positions = #'(-2.1 . -2.1) e' dis' e' g'!^\tweak extra-offset #'(0 . 0.4) -4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.95)) \euterpes-bars "7.14 55.84 103.54" \euterpes-places "10.59 13.73 16.45 19.3 22.38 24.92 27.83 30.37 33.27 36.05 38.53 41.56 44.4 47.13 49.85 52.63 | 57.83 60.86 63.76 66.24 69.02 71.87 74.77 77.67 80.28 83 85.84 88.62 91.29 93.89 96.91 99.88"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.1) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((1.9 . 0.2) (4.6 . 2.6) (3.0 . -0.9) (-0.6 . -0.7)) Slur f'16^( c' a c'^4 \once \override Beam.positions = #'(-4.7 . -3.3) f a c' f' \once \override Beam.positions = #'(-2.9 . -2.8) a' f' c' f' \once \override Beam.positions = #'(-3.7 . -2.6) a c' f' a' |
  \once \override Beam.positions = #'(-1.2 . -1.1) c''16 a' f' a' c' f' a' c'' f'' c'' a' c'' \once \override Beam.positions = #'(-1.2 . 0.0) f' a' c'' f''^\tweak extra-offset #'(0.1 . -0.6) -3) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.38)) \euterpes-bars "55.23 101.98" \euterpes-places "7.5 10.65 13.79 16.7 19.9 22.81 26.07 29.04 32.18 35.33 38.23 41.32 44.34 47.73 50.51 53.54 | 56.93 59.41 62.43 65.39 68.42 71.32 74.47 77.31 80.34 83.18 86.02 89.05 92.01 94.79 97.76 100.72"
  \shape #'((2.1 . -0.5) (-1.4 . -1.1) (-9.0 . 2.0) (-0.6 . -0.7)) Slur a''16^( f'' c'' f'' a' c'' f'' a'' f'' c'' a' c'' \once \override Beam.positions = #'(-1.2 . -0.0) f' a' c'' f'' |
  c''16 a' f' a' c' f' a' c'' \once \override Beam.positions = #'(-2.7 . -2.8) a' f' c' f' \once \override Beam.positions = #'(-3.6 . -2.3) a c' f' a') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.18)) \euterpes-bars "6.27 56.11 102.97" \euterpes-places "9.29 12.26 14.98 18 20.73 23.63 26.53 29.44 33.19 36.15 39.06 42.02 44.68 47.58 50.37 53.39 | 58.11 60.83 63.92 66.76 69.48 72.15 75.11 77.83 80.74 83.7 86.54 89.33 92.11 94.95 97.67 100.58"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.1) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(-4.7 . -4.7) \shape #'((1.3 . 0.0) (-2.1 . 0.1) (3.2 . -1.9) (-0.3 . -0.3)) Slur f'16^( f g a \once \override Beam.positions = #'(2.8 . 3.3) bes g a bes \once \override Beam.positions = #'(-3.8 . -3.9) c' a bes c' \once \override Beam.positions = #'(-3.1 . -3.1) d' bes c' d' |
  \once \override Beam.positions = #'(-2.8 . -2.8) e'16 c' d' e' f' d' e' f' \once \override Beam.positions = #'(-1.8 . -1.8) g' e' f' g' a' f' g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.91)) \euterpes-bars "53.96 101.74" \euterpes-places "7.26 10.34 13.19 16.15 19.24 22.02 25.17 27.95 31.09 33.94 36.78 39.81 42.77 45.73 48.7 51.54 | 56.08 58.8 61.52 64.55 68.18 71.14 74.11 76.77 79.43 82.15 84.99 87.84 91.29 93.95 98.06 100.54"
  \once \override Beam.positions = #'(-0.8 . -0.9) \shape #'((1.5 . -0.5) (9.9 . 2.2) (0.2 . -0.1) (-0.5 . -1.5)) Slur bes'16^( g' a' bes' c'' a' bes' c'' d'' bes' c'' d'' e'' c'' d'' e'' |
  f''16 d'' e'' f'' fis''^\tweak extra-offset #'(0.1 . -1.5) -3 g'' e'' c'' bes' g' e' c' \once \override Beam.positions = #'(-2.9 . -2.3) cis'^2 d'^2 dis'^\tweak extra-offset #'(-0.3 . 0.3) -3 e'^\tweak extra-offset #'(0 . 0.5) -3) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.76)) \euterpes-bars "7.2 55.23 101.25" \euterpes-places "10.71 13.25 16.45 19 22.56 24.92 27.28 29.76 32.24 35.87 39.14 42.53 45.92 48.15 50.63 53.05 | 57.29 59.65 62.97 66.3 68.9 72.41 74.71 77.13 79.67 82.21 85.48 88.62 92.13 95.16 97.58 100.06"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \shape #'((0.7 . 0.6) (-0.0 . 3.0) (4.0 . 0.1) (0.5 . -0.5)) Slur f'16^( e'^3 es'^3 d'^\tweak extra-offset #'(-0.1 . 0.2) -2 des'^2 c' des' c' f' e' es' d' des' c' des' c' |
  \once \override Beam.positions = #'(-1.2 . -0.9) f'16 g' as'^2 a'^2 \once \override Beam.positions = #'(-1.1 . -2.7) bes'^\tweak extra-offset #'(0.1 . 0.2) -3 b'^3 c'' c' \once \override Beam.positions = #'(-1.2 . -0.8) f' g' as' a' \once \override Beam.positions = #'(-0.7 . -2.7) bes' b' c'' c') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.23)) \euterpes-bars "7.08 54.75 100.59" \euterpes-places "10.77 12.52 15.06 17.79 20.81 23.77 26.32 29.4 32.3 35.15 38.11 40.89 43.92 46.7 49.48 52.27 | 56.2 58.98 61.95 64.67 67.57 71.14 73.86 76.89 79.97 82.57 85.54 88.2 90.98 93.95 96.97 99.82"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . -0.2) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(-4.8 . -4.8) \shape #'((0.4 . 0.0) (3.3 . 2.8) (-3.2 . -0.4) (-0.6 . -0.6)) Slur f'16^( f a c' \once \override Beam.positions = #'(-2.1 . -3.2) f' e' f' c' \once \override Beam.positions = #'(-3.1 . -3.2) d' bes d' f' \once \override Beam.positions = #'(-0.2 . -1.2) bes' a' bes' f' |
  \once \override Beam.positions = #'(-2.8 . -2.8) g'16 c' e' g' \once \override Beam.positions = #'(0.0 . -0.8) c'' b' c'' g' a' f' a' c'' f'' e'' f'' a'') |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.10)) \euterpes-bars "5.84 54.57 101.16" \euterpes-places "9.13 11.8 14.54 17.95 20.62 24.15 26.71 29.32 32.18 34.8 37.35 41.13 43.68 46.18 48.97 51.59 | 56.46 59.19 61.81 65.7 68.2 72.03 74.77 77.51 79.94 82.68 85.35 89.19 91.8 94.42 96.91 99.59"
  \once \override Score.RehearsalMark.extra-offset = #'(1.2 . 1.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((0.9 . 0.1) (-2.7 . 2.2) (-3.1 . 3.5) (-0.1 . -0.0)) Slur f''16^( e'' f'' es'' f'' e'' f'' d'' f'' e'' f'' des''^\tweak extra-offset #'(-0.1 . -0.9) -1 \once \override Beam.positions = #'(-0.1 . -0.9) c''^\tweak extra-offset #'(0.1 . 0.2) -4 a' bes' g' |
  f'16^\tweak extra-offset #'(-0.1 . 0.4) -4 e' f' es' f' e' f' d' f' e' f' des' \stemDown \once \override Beam.positions = #'(-3.2 . -4.4) c' a bes g) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.86)) \euterpes-bars "6.08 54.14 101.34" \euterpes-places "9.43 12.11 14.84 17.28 20.02 22.81 25.25 29.02 31.57 34.37 38.21 40.76 44.05 46.6 49.28 51.77 | 56.7 59.26 61.93 64.55 67.16 71.3 74.04 76.35 78.91 81.7 85.78 88.34 91.13 93.51 96.18 98.86"
  \once \override Score.RehearsalMark.extra-offset = #'(1.7 . 0.9) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \stemNeutral \once \override Beam.positions = #'(2.2 . 2.8) \shape #'((-0.7 . -0.3) (1.4 . 1.1) (-5.7 . 0.3) (-1.0 . 0.3)) Slur f16^( g f a \once \override Beam.positions = #'(2.1 . 2.8) f g f a! f g b d' \once \override Beam.positions = #'(-3.1 . -1.8) c' e' g' c'') |
  \once \override Beam.positions = #'(-1.3 . -0.3) \shape #'((0.2 . 1.1) (4.8 . 1.7) (0.6 . -1.9) (0.5 . 1.3)) Slur f'16^( a' c'' f'' \once \override Beam.positions = #'(-0.8 . -0.8) d'' b' g' g'' \once \override Beam.positions = #'(0.2 . -1.0) e'' c'' bes' g' \once \override Beam.positions = #'(-2.5 . -4.3) e' c' bes g) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.42)) \euterpes-bars "6.27 53.84 102.88" \euterpes-places "9.73 12.29 14.84 18.07 20.81 23.6 26.46 29.32 32.3 34.92 37.66 40.46 43.32 46.11 48.85 51.59 | 55.6 58.34 60.96 64.73 68.32 71.06 73.92 76.72 79.45 82.37 85.05 87.91 90.65 93.51 96.3 99.04"
  \once \override Score.RehearsalMark.extra-offset = #'(1.8 . 0.9) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \shape #'((-1.1 . -0.9) (-4.6 . 0.3) (-0.1 . 1.5) (-0.8 . -2.2)) Slur f16^( a c' d' \once \override Beam.positions = #'(4.0 . 3.0) c' bes g a f a c' d' \once \override Beam.positions = #'(3.7 . 3.2) c' bes g a |
  \stemUp \once \override Beam.positions = #'(3.2 . 4.8) f16 a c' es' \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) d' c' a bes \once \override Beam.positions = #'(-4.1 . -2.7) g bes d' es' \once \override Beam.positions = #'(-3.9 . -3.8) d' c' a bes) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.89)) \euterpes-bars "53.11 101.46" \euterpes-places "7.42 10.28 14.17 16.85 19.71 22.45 25.37 28.17 30.78 33.64 36.44 39.24 41.92 44.84 47.64 50.37 | 55.6 58.4 61.26 64 68.02 70.75 73.73 76.35 79.15 81.95 84.75 87.73 91.5 94.24 97.64 100.32"
  \once \override Beam.positions = #'(-4.3 . -2.6) \shape #'((0.4 . 1.6) (-3.1 . -1.8) (2.4 . -2.8) (-1.0 . 1.2)) Slur g16^( bes es' g' \once \override Beam.positions = #'(-2.9 . -2.9) f' es' c' d' bes d' es' g' \once \override Beam.positions = #'(-2.8 . -2.8) f' es' c' d' |
  \once \override Beam.positions = #'(-3.2 . -2.3) bes16 d' f' d' \once \override Beam.positions = #'(-3.3 . -2.3) b d' f' d' \once \override Beam.positions = #'(-2.6 . -1.6) c' f' a' f' e'! c' bes g) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.27)) \euterpes-bars "6.75 54.87 101.46" \euterpes-places "10.22 13.26 16 18.74 21.54 24.33 26.95 29.87 32.55 35.35 38.21 40.82 43.74 46.42 49.28 52.02 | 57.13 60.23 62.84 65.83 68.5 71.42 74.1 76.96 79.64 82.43 85.23 88.03 90.77 93.69 96.37 99.22"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . 0.9) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-4.6 . -3.0) \shape #'((0.4 . -3.9) (8.5 . 2.6) (3.1 . -0.3) (-0.4 . -1.2)) Slur f16^( a bes d' \stemNeutral \once \override Beam.positions = #'(-2.9 . -1.4) c' e' g' a' \once \override Beam.positions = #'(-1.1 . -0.1) f' a' bes' d'' c'' e'' g'' e'' |
  f''16 c'' d'' a' \once \override Beam.positions = #'(-0.8 . -0.9) bes' g' c'' a' \once \override Beam.positions = #'(-2.8 . -3.6) f' c' d' a \once \override Beam.positions = #'(3.7 . 3.8) bes g c' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.89)) \euterpes-bars "6.63 55.06 101.16" \euterpes-places "9.92 14.05 16.73 20.81 23.3 25.92 28.65 31.33 33.95 36.56 39.24 41.92 44.41 47.09 49.58 52.44 | 57.31 59.99 64 67.83 70.33 73.07 75.68 78.36 80.85 83.59 86.21 88.76 91.62 94.11 96.67 99.47"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . 1.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(2.7 . 4.3) \shape #'((-0.5 . -1.6) (2.3 . 0.6) (-8.9 . 1.2) (-0.8 . -0.4)) Slur f16^( as bes des' \once \override Beam.positions = #'(-2.8 . -1.7) c' e' g' as' f' as' bes' des'' c'' e'' g'' e'' |
  f''16 c'' des'' as' \once \override Beam.positions = #'(-0.9 . -0.9) bes' g' c'' as' \once \override Beam.positions = #'(-2.9 . -3.7) f' c' des' as \once \override Beam.positions = #'(3.7 . 3.8) bes g c' as) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.12)) \euterpes-bars "7 56.33 101.59" \euterpes-places "10.22 14.3 18.13 20.87 23.67 26.52 29.26 31.76 34.43 37.17 40.03 42.71 45.57 48.18 51.16 53.84 | 58.22 61.69 64.43 67.1 69.9 72.58 75.19 77.99 80.79 83.41 86.08 88.94 91.8 94.66 97.22 99.89"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.9) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \once \override Beam.positions = #'(2.2 . 3.9) \shape #'((-0.8 . 0.6) (4.1 . 1.7) (-2.6 . 1.0) (-0.2 . 0.6)) Slur f16^( as b_\tweak extra-offset #'(0 . 1.7) -4 d' \once \override Beam.positions = #'(-1.1 . 0.2) f' as' b'^\tweak extra-offset #'(-0.2 . -0.1) -3 d''^\tweak extra-offset #'(0.1 . -1) -1 f'' d'' b' as' f' d' b^\tweak extra-offset #'(-0 . -2.1) -4 as) |
  \shape #'((0.1 . 1.9) (5.2 . 1.3) (-4.8 . -0.0) (-0.6 . 1.0)) Slur f16^( a! c' e' f' a' c'' f'' a'' f'' c'' a' \once \override Beam.positions = #'(-3.8 . -3.8) f' c' a c'^\tweak extra-offset #'(0.1 . -0.3) -4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.84)) \euterpes-bars "6.87 54.63 102.91" \euterpes-places "10.22 12.84 15.57 18.13 21.05 23.97 26.71 29.38 32.18 35.04 37.72 40.4 43.13 45.75 48.61 51.29 | 57 59.68 62.3 65.16 67.77 70.63 73.31 76.11 79.27 81.95 84.62 87.3 91.13 93.99 96.67 99.77"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . 0.9) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \shape #'((-1.0 . -0.3) (-1.8 . 0.7) (-3.7 . -1.1) (-0.9 . -0.8)) Slur bes16_\tweak extra-offset #'(0 . 0.9) -4^( a bes g c'_\tweak extra-offset #'(-0.1 . 1.7) -4 g c' g a g a f \stemUp \once \override Beam.positions = #'(3.7 . 3.7) c' a c' a |
  \stemNeutral bes16 a bes g c' g c' g \once \override Beam.positions = #'(2.8 . 3.9) a f a c' e' f' a' c'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.59)) \euterpes-bars "54.21 101.46" \euterpes-places "7.24 10.04 13.2 16.06 19.04 22.02 24.88 28.11 30.84 33.7 36.5 39.54 42.52 45.51 48.43 51.41 | 56.4 59.26 61.99 65.16 67.95 71.06 73.92 77.02 79.88 82.86 85.72 88.46 91.44 94.48 97.46 100.2"
  \once \override Beam.positions = #'(-0.0 . -1.1) \shape #'((0.4 . 0.1) (-3.1 . -0.4) (2.8 . 2.2) (-0.6 . -1.4)) Slur bes'16^( a' bes' g' c'' g' c'' g' a' g' a' f' c'' a' c'' a' |
  \once \override Beam.positions = #'(-0.8 . -0.9) bes'16 a' bes' g' c'' g' c'' g' \once \override Beam.positions = #'(-0.5 . -1.1) a' c'' a' f' \once \override Beam.positions = #'(-2.9 . -3.9) c' f' c' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.18)) \euterpes-bars "4.99 54.45 102.84" \euterpes-places "7.24 10.46 13.08 16.06 19.22 21.84 24.7 27.56 31.7 34.68 37.72 40.21 43.56 46.54 49.28 52.44 | 56.4 59.13 62.11 65.1 67.89 70.75 73.73 76.72 79.64 82.43 85.35 88.4 91.13 93.99 96.85 99.71"
  \once \override Score.RehearsalMark.extra-offset = #'(0.6 . 0.3) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \shape #'((-1.0 . -0.1) (-4.3 . 1.6) (2.7 . -1.7) (-0.7 . -0.5)) Slur f16^( g a bes \once \override Beam.positions = #'(2.6 . 3.8) g a bes c' a bes c' d' bes c' d' e' |
  c'16 d' e' f' \once \override Beam.positions = #'(-2.2 . -1.2) d' e' f' g' e' f' g' a' \once \override Beam.positions = #'(-1.2 . -0.5) f' g' a' bes') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.24)) \euterpes-bars "34.56 65.08 97.39 101.96" \euterpes-places "7.3 9.06 10.83 12.59 14.3 15.94 17.64 19.35 21.05 22.81 24.64 26.28 27.8 29.57 31.27 33.16 | 36.62 38.27 40.09 41.86 43.5 45.32 47.09 48.73 50.74 52.26 54.02 55.73 57.43 59.26 61.26 63.09 | 69.84 71.54 73.37 75.19 76.9 78.6 80.43 82.07 83.77 85.54 87.24 88.94 90.83 92.59 94.3 96.18 | 100.02"
  \once \override Beam.positions = #'(-0.9 . 0.2) \shape #'((0.3 . -0.2) (4.0 . 2.5) (-3.8 . 1.7) (-0.2 . -2.2)) Slur g'16^( a' bes' c'' a' bes' c'' d'' bes' c'' d'' e'' c'' d'' e'' f'' |
  d''16 e'' f'' g'' e'' g'' e'' c'' \once \override Beam.positions = #'(-2.1 . -2.8) bes' g' e' c' bes a bes g) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.5 . 0.7) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \shape #'((0.0 . 3.2) (0.6 . -0.6) (-3.8 . -0.2) (0.3 . 1.2)) Slur f16^( a c' e' f' a' c'' e'' \once \override Beam.positions = #'(-0.0 . -0.9) f'' c'' a' g' \once \override Beam.positions = #'(-2.8 . -3.9) f' c' a g) |
  }
  <f c' a' f''>1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
