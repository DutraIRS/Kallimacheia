\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XI (G. Schirmer), printed page 16 to 17.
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
  left-margin = 19.23\mm
  right-margin = 14.80\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 16
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.8 \lower #10.9 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.3 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.7 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(47.81 . -12.58) \fontsize #8.2 "XI."
  \translate #'(26.40 . -14.93) \fontsize #0.4 \override #'(line-width . 55.86) \justify-line { "Exercises" "in" "the" "First," "Second" "and" "Third" "Positions." }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.6)
  \override Staff.KeySignature.padding = #-0.03
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.48)) \euterpes-bars "54.79 100.54" \euterpes-places "9.61 12.33 15.24 17.85 20.75 23.48 26.15 29.29 32.91 35.7 38.43 41.33 43.94 46.73 49.34 52.36 | 57.1 59.77 62.68 65.52 68.07 70.92 73.65 76.49 79.22 81.89 84.86 87.52 90.25 93.04 95.59 98.26"
  \once \override Staff.TimeSignature.extra-offset = #'(-1.7 . 0) \time 4/4 \once \override Staff.KeySignature.extra-offset = #'(-0.7 . 0) \key as \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(1.2 . -0.3) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \override Beam.positions = #'(-0.3 . 0.8) \shape #'((1.5 . 0.8) (4.2 . 1.5) (-7.9 . 1.1) (-0.1 . -0.2)) Slur as,16^( bes, c des es f g as \once \override Beam.positions = #'(-3.4 . -2.2) bes c' des'^1 es' \once \override Beam.positions = #'(-1.4 . -0.7) f' g' as' bes' |
  \once \override Beam.positions = #'(-0.1 . -0.8) c''16 bes' as' g' f' es' des' c' bes as g f \once \override Beam.positions = #'(1.2 . 0.8) es des c bes,_2) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.42)) \euterpes-bars "8.6 56.45 101.73" \euterpes-places "12.51 15.3 18.2 20.4 23.72 26.45 29.23 31.9 34.63 37.48 40.2 43.05 45.84 48.68 51.53 54.38 | 57.88 60.48 63.27 66 68.79 71.57 74.36 77.09 79.99 82.48 85.51 88.24 91.02 93.75 96.6 99.03"
  \once \override Score.RehearsalMark.extra-offset = #'(1.1 . -0.2) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((0.4 . -0.0) (-3.0 . 0.7) (3.1 . -2.2) (-0.5 . -0.3)) Slur as,16^( bes, c bes, c bes, as, c bes, c des c des c bes, des_\tweak extra-offset #'(-0.1 . -0.3) -2 |
  \once \override Beam.positions = #'(1.1 . 1.1) c16 des es des es des c es \once \override Beam.positions = #'(1.8 . 1.8) des es f es f es des f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.25)) \euterpes-bars "55.15 100.54" \euterpes-places "9.78 12.81 15.6 18.38 21.05 23.96 26.74 29.53 32.26 35.05 37.95 40.74 43.47 46.25 49.04 51.89 | 57.1 59.83 62.62 65.41 68.31 70.86 73.77 76.49 79.4 82.25 84.97 87.52 90.43 93.34 96.18 98.61"
  \once \override Beam.positions = #'(2.2 . 2.2) \shape #'((0.6 . 0.7) (-2.9 . 2.1) (-8.6 . -2.9) (-0.6 . -0.2)) Slur es16_1_( f g f g f es g \once \override Beam.positions = #'(2.9 . 2.8) f g as g as g f as_2 |
  \once \override Beam.positions = #'(3.1 . 3.1) g16 as bes as bes as g bes \stemUp \once \override Beam.positions = #'(3.7 . 3.8) as bes c' bes \once \override Beam.positions = #'(3.8 . 3.7) c' bes as c') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.66)) \euterpes-bars "8.78 56.75 101.73" \euterpes-places "12.93 15.95 18.56 20.81 23.96 26.74 29.47 32.38 35.1 37.89 40.8 43.35 46.25 49.1 51.95 54.61 | 58.23 60.84 63.69 66.53 69.26 72.05 74.83 77.5 80.53 83.2 85.98 88.59 91.5 93.93 96.66 99.21"
  \once \override Score.RehearsalMark.extra-offset = #'(1.6 . -0.3) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(3.7 . 3.7) \shape #'((0.1 . -0.3) (-3.3 . -2.2) (2.1 . 0.3) (-1.5 . 0.2)) Slur c'16_( as bes c' \once \override Beam.positions = #'(3.7 . 3.7) bes c' bes as \stemNeutral bes g as bes as bes as g |
  as16 f_2 g as \once \override Beam.positions = #'(2.9 . 2.9) g as g f g es f g f g f es) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.42)) \euterpes-bars "55.56 100.66" \euterpes-places "10.32 13.28 15.77 18.74 21.41 24.31 27.16 29.77 32.55 35.4 38.37 41.09 43.76 46.67 49.51 52.36 | 57.28 59.95 62.8 65.58 68.73 71.28 74.18 76.91 79.76 82.48 85.21 87.94 90.67 93.45 96.18 98.67"
  \shape #'((0.1 . -0.1) (-3.4 . -0.6) (3.3 . 1.7) (-0.1 . 0.7)) Slur f16_\tweak extra-offset #'(-0.3 . -0.3) -4^( des es f \once \override Beam.positions = #'(1.9 . 1.9) es f es des es c des es des es des c |
  des16 bes,_\tweak extra-offset #'(0.1 . -0.3) -2 c des c des c bes, c as, bes, c bes, c bes, as,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.70)) \euterpes-bars "9.25 56.45 100.6" \euterpes-places "13.28 16.07 18.62 21.35 24.73 27.46 30.3 32.91 35.64 38.31 41.09 43.64 46.13 48.92 51.59 54.14 | 58.23 61.91 64.46 67.18 70.27 73 75.78 78.33 81 83.67 86.34 88.95 91.68 94.34 96.83 99.5"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . -0.2) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(2.2 . 4.0) \shape #'((0.9 . 0.2) (0.0 . -1.3) (-8.0 . 2.3) (-0.3 . 0.4)) Slur c16_\tweak extra-offset #'(-0.2 . -0.2) -1^( es as c' \once \override Beam.positions = #'(-1.9 . -0.8) es' as' c'' as' \once \override Beam.positions = #'(-1.0 . -1.9) es'' bes' g' es' \once \override Beam.positions = #'(3.2 . 1.5) bes g es bes,_\tweak extra-offset #'(0.1 . -0.4) -2) |
  \shape #'((0.7 . -0.7) (2.6 . 0.1) (-1.7 . -0.8) (-0.0 . -0.3)) Slur as,16^( d_\tweak extra-offset #'(-0.1 . -0.3) -4 f as d' f'^4 d' bes bes' g' es' bes \once \override Beam.positions = #'(3.0 . 3.0) g bes_\tweak extra-offset #'(-0.1 . 1) -4 g es) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.90)) \euterpes-bars "9.61 56.93 100.66" \euterpes-places "13.28 16.01 18.86 21.64 24.13 26.74 29.23 32.26 34.81 37.6 41.33 43.94 46.61 49.34 52.12 54.67 | 58.53 61.37 65.23 67.66 70.33 73.11 75.84 78.39 80.88 83.85 86.46 89.01 91.5 94.23 96.95 99.32"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.2) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'((-0.1 . 0.4) (1.6 . -0.6) (1.9 . 1.6) (-1.7 . 0.2)) Slur as16_( es c as, as f des as, bes_\tweak extra-offset #'(-0.2 . 0.6) -4 f_\tweak extra-offset #'(-0.3 . -0.1) -1 d bes, \once \override Beam.positions = #'(3.4 . 1.5) bes g es bes,) |
  \once \override Beam.positions = #'(3.7 . 2.0) \shape #'((0.2 . -0.7) (1.8 . -0.7) (-2.8 . -0.3) (-1.3 . 0.1)) Slur c'16_\tweak extra-offset #'(-0.1 . 1.1) -4_( g_\tweak extra-offset #'(-0.1 . 1.2) -1 e c \once \override Beam.positions = #'(3.7 . 2.2) c' as f c \once \override Beam.positions = #'(4.7 . 3.1) es'_\tweak extra-offset #'(-0 . 2.7) -4 bes g e \once \override Beam.positions = #'(4.9 . 3.0) es' c' as e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.94)) \euterpes-bars "9.9 57.58 100.66" \euterpes-places "13.52 16.25 18.8 21.53 24.13 27.04 29.59 32.26 34.87 38.43 42.22 44.53 47.14 49.99 52.54 55.03 | 59.48 62.8 65.17 67.96 70.68 73.41 75.84 78.51 81.18 84.03 86.63 89.48 91.91 94.52 97.31 99.62"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . -0.2) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -2.7) \shape #'((0.3 . -0.1) (-0.3 . -0.0) (0.0 . -0.7) (-0.7 . -0.3)) Slur as16^\tweak extra-offset #'(-0.1 . -2.6) -2^( c' es' as' \once \override Beam.positions = #'(-3.6 . -2.2) as des' f' as' \once \override Beam.positions = #'(-4.2 . -2.9) g b d' g' \once \override Beam.positions = #'(-4.1 . -2.7) g c' es' g') |
  \once \override Beam.positions = #'(-4.5 . -3.2) \shape #'((1.2 . 0.6) (-1.1 . -0.7) (-7.6 . 1.9) (-0.4 . 0.2)) Slur f16^\tweak extra-offset #'(-0.3 . -3.1) -4^( a c' f' \once \override Beam.positions = #'(-4.6 . -3.3) f bes! des'! f' \stemDown \once \override Beam.positions = #'(-5.1 . -3.5) es^\tweak extra-offset #'(-0.2 . -3.3) -1 g bes es' \once \override Beam.positions = #'(-5.1 . -3.5) es as c' es') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.11)) \euterpes-bars "9.84 56.16 101.76" \euterpes-places "13.46 15.95 18.38 20.58 24.43 26.62 30.12 32.44 36.05 38.37 42.22 44.47 47.02 49.4 51.65 54.14 | 58.53 61.14 64.58 66.89 70.51 72.64 76.44 78.75 81 83.67 87.35 89.36 91.79 94.28 96.72 98.97"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.2) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \stemNeutral \once \override Beam.positions = #'(4.1 . 2.4) \shape #'((0.6 . -0.3) (-2.9 . -2.0) (-3.3 . 1.0) (-0.9 . -0.2)) Slur des'16^( bes g es fes es f es ges es g es \stemUp \once \override Beam.positions = #'(3.2 . 4.4) as bes c'_\tweak extra-offset #'(0.1 . 1.9) -1 des' |
  \stemNeutral es'16 c' a f ges f g f as f a f bes c' des'^\tweak extra-offset #'(-0.3 . -0.2) -1 es') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.55)) \euterpes-bars "56.63 100.54" \euterpes-places "10.61 14.65 18.5 20.99 23.48 26.09 29.53 31.9 35.88 38.37 42.1 44.24 46.9 49.4 51.77 54.26 | 59.36 61.67 64.16 66.65 69.44 71.81 74.24 76.85 80.29 82.78 85.21 89.07 91.56 93.81 96.42 99.03"
  \once \override Beam.positions = #'(-2.3 . -4.0) \shape #'((1.5 . -0.2) (4.1 . 1.4) (2.6 . -2.7) (-0.9 . -0.4)) Slur f'16^( d' b g as g a g bes g b g c' d' es' f' |
  \once \override Beam.positions = #'(-2.3 . -4.1) ges'16 es' c' ges \once \override Beam.positions = #'(-4.7 . -3.0) f^\tweak extra-offset #'(-0.2 . -2.3) -1 as^\tweak extra-offset #'(-0.2 . -2) -3 des' f' \once \override Beam.positions = #'(-2.4 . -4.2) fes'^\tweak extra-offset #'(-0.1 . 0.2) -4 des'^\tweak extra-offset #'(-0.1 . -0.3) -3 bes g \once \override Beam.positions = #'(2.7 . 3.9) fes_2 g bes c') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.83)) \euterpes-bars "10.14 56.45 101.84" \euterpes-places "13.52 16.54 19.03 21.64 24.25 26.92 29.71 32.26 35.05 37.71 40.5 43.11 45.66 48.39 51.06 53.96 | 58.47 61.14 63.57 66.59 69.32 72.05 74.66 77.15 79.76 82.48 84.97 87.94 90.61 93.39 95.94 98.67"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . -0.2) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \once \override Beam.positions = #'(2.8 . 1.1) \shape #'((0.5 . -0.2) (-0.5 . -0.6) (-7.6 . 1.3) (-0.0 . -0.1)) Slur as16^( as, bes, c as, bes, c as, \once \override Beam.positions = #'(0.2 . 0.8) c bes, c des \once \override Beam.positions = #'(0.8 . 0.8) bes,_\tweak extra-offset #'(-0.1 . -0.4) -1 c des bes, |
  des16 c des es \once \override Beam.positions = #'(1.1 . 1.1) c_1 des es c \once \override Beam.positions = #'(1.1 . 2.1) es des es f \once \override Beam.positions = #'(1.7 . 1.6) des es f des) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.83)) \euterpes-bars "53.9 100.37" \euterpes-places "10.91 13.82 16.43 19.21 21.76 24.67 27.1 30 32.79 35.05 37.89 40.62 43.29 45.96 48.86 51.41 | 56.27 59.24 61.97 64.52 67.07 70.09 72.4 75.25 79.04 81.83 84.38 87.23 89.84 92.51 95.17 97.84"
  \shape #'((-0.2 . 0.1) (2.3 . 0.8) (-14.8 . -1.8) (-1.0 . -0.4)) Slur f16_\tweak extra-offset #'(-0 . 0.3) -2_( es f g es f g es \once \override Beam.positions = #'(2.1 . 2.9) g f g as \once \override Beam.positions = #'(2.9 . 2.9) f_1 g as f |
  as16 g as bes g_\tweak extra-offset #'(-0.1 . 0.2) -1 as bes g \stemUp \once \override Beam.positions = #'(3.3 . 4.0) bes as bes c' \stemNeutral \once \override Beam.positions = #'(3.8 . 3.7) as bes c' as) |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.86)) \euterpes-bars "9.46 57.07 102.75" \euterpes-places "12.97 15.77 18.51 21.25 23.98 26.84 29.46 32.38 34.88 37.61 40.71 43.33 46.18 48.86 51.54 54.51 | 58.92 61.66 64.39 67.13 69.93 72.79 75.58 78.32 81 83.91 86.47 89.15 92.01 94.75 97.37 100.1"
  \key as \major \once \override Score.RehearsalMark.extra-offset = #'(2.2 . 0.1) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \shape #'((0.9 . 0.4) (-0.1 . 0.8) (-3.2 . 1.9) (-0.6 . 0.1)) Slur c''16^( as' bes' c'' as' bes' c'' as' \once \override Beam.positions = #'(-0.8 . -0.9) c'' g'^\tweak extra-offset #'(0 . 0.3) -1 as' bes' g' as' bes' g' |
  \once \override Beam.positions = #'(-1.1 . -1.1) bes'16 f'^\tweak extra-offset #'(-0.2 . 0.2) -1 g' as' f' g' as' f' \once \override Beam.positions = #'(-1.8 . -1.8) as' es'^2 f' g' es' f' g' es') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.83)) \euterpes-bars "55.53 101.27" \euterpes-places "10.53 13.27 16.31 19.1 21.84 24.58 27.26 30.17 32.67 35.71 38.45 41.36 43.98 46.72 49.58 52.31 | 57.91 60.76 63.5 66.3 69.04 71.71 74.63 77.43 80.11 83.2 85.88 88.68 91.41 94.15 96.95 99.63"
  \shape #'((1.6 . 0.2) (0.6 . 0.0) (-3.2 . 2.4) (-0.5 . 0.0)) Slur g'16^( des' es' f' des' es' f' des' \once \override Beam.positions = #'(-2.9 . -2.9) f' c'^\tweak extra-offset #'(-0.1 . -1.2) -1 des' es' c' des' es' c' |
  \once \override Beam.positions = #'(-3.2 . -3.2) es'16 bes^\tweak extra-offset #'(-0.1 . -1.1) -1 c' des' bes c' des' bes \once \override Beam.positions = #'(-3.9 . -3.9) des' as^\tweak extra-offset #'(-0.1 . -3.1) -2 bes c' \stemDown \once \override Beam.positions = #'(-3.8 . -4.0) as bes c' as) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.37)) \euterpes-bars "10.18 57.79 102.96" \euterpes-places "13.93 17.97 20.53 23.09 25.47 28.21 30.71 33.33 36.66 40.47 42.85 45.35 47.97 50.59 53.21 55.71 | 60.41 62.73 65.23 67.85 70.29 72.85 75.52 78.14 80.64 84.39 86.65 89.33 91.95 94.33 96.89 99.45"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \stemNeutral \once \override Beam.positions = #'(-3.4 . -3.8) \shape #'((-0.7 . -0.4) (-1.5 . 1.4) (3.2 . 0.9) (-0.3 . 0.2)) Slur c'16^\tweak extra-offset #'(-0.3 . -0.4) -4^( b c' as c' b c' as bes a bes g bes a bes g |
  as!16 g as f_2 as g as f g fis g es g fis g es) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.93)) \euterpes-bars "56.24 102.87" \euterpes-places "11.13 15.18 17.68 20.35 23.09 25.47 28.09 30.71 35.11 38.68 41.01 43.5 46.06 48.56 51.24 53.68 | 59.16 62.01 64.75 67.31 69.81 72.37 75.05 77.67 80.4 84.03 86.71 89.27 91.77 94.33 96.77 99.45"
  \shape #'((0.4 . 0.2) (-3.2 . -0.0) (0.7 . 2.6) (-0.0 . 0.0)) Slur f!16_4^( e f des f e f des es d es c es d es c |
  des!16 c des bes,^\tweak extra-offset #'(0.2 . -2.3) -2 des c des bes, c b, c as, c b, c as,) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.11)) \euterpes-bars "56.24 102.84" \euterpes-places "11.31 15.65 18.03 20.65 23.09 25.83 28.45 30.89 33.45 37.55 39.93 42.61 45.05 47.67 50.41 52.85 | 59.45 62.01 64.57 67.19 69.81 72.43 75.05 77.67 80.11 84.09 86.65 89.15 91.65 94.15 96.89 99.45"
  \once \override Beam.positions = #'(-0.2 . -0.2) \shape #'((1.1 . -0.2) (3.6 . 0.0) (3.5 . 0.2) (0.1 . -0.3)) Slur c''16^\tweak extra-offset #'(-0.2 . -0.1) -3^( b' c'' as' \once \override Beam.positions = #'(-0.1 . -0.1) c'' b' c'' as' \once \override Beam.positions = #'(-0.1 . -0.8) bes' a' bes' g'^2 \once \override Beam.positions = #'(-0.2 . -0.8) bes' a' bes' g' |
  as'!16 g' as' f' as' g' as' f' \once \override Beam.positions = #'(-1.1 . -1.9) g' fis' g' es' \once \override Beam.positions = #'(-0.9 . -1.7) g'^\tweak extra-offset #'(-0.1 . -1.2) -4 fis' g' es') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.85)) \euterpes-bars "56.54 101.33" \euterpes-places "11.49 15.53 17.91 21.96 24.4 27.02 29.4 31.9 34.7 38.33 40.83 43.45 46.06 48.5 51.12 53.62 | 59.75 62.19 64.69 67.31 69.75 72.25 74.93 77.55 80.34 84.45 86.71 89.27 91.65 94.63 97.13 99.63"
  \shape #'((0.8 . -0.2) (-2.8 . 0.8) (3.3 . 1.8) (-0.1 . 0.5)) Slur f'!16^( e' f' des'! f' e' f' des' \once \override Beam.positions = #'(-2.0 . -2.6) es' d' es' c'^\tweak extra-offset #'(-0.2 . -0.3) -2 \once \override Beam.positions = #'(-2.3 . -2.8) es' d' es' c' |
  \once \override Beam.positions = #'(-2.7 . -3.1) des'!16 c' des' bes \once \override Beam.positions = #'(-2.7 . -3.2) des' c' des' bes c' b c' as \once \override Beam.positions = #'(-3.3 . -3.9) c'^\tweak extra-offset #'(-0 . -1.2) -4 b c' as) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.48)) \euterpes-bars "10.77 58.38 103.05" \euterpes-places "16.54 18.93 22.97 25.23 27.97 30.41 32.73 35.23 39.04 41.48 43.92 46.36 48.98 51.48 53.86 56.42 | 61.36 63.8 67.25 69.75 72.13 74.57 77.07 79.63 83.32 85.76 88.14 90.76 92.9 95.46 97.9 100.28"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . -0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(1.7 . 1.7) \shape #'((0.1 . -0.1) (-3.4 . 0.4) (3.2 . 0.4) (-0.3 . -0.2)) Slur fes16_\tweak extra-offset #'(-0.4 . -0.3) -4^( es d es fes es fes es \once \override Beam.positions = #'(2.0 . 1.2) f es d es f es f es |
  \once \override Beam.positions = #'(1.9 . 1.1) fes16 es d es fes es fes es \once \override Beam.positions = #'(1.8 . 1.0) f es d es f es c_\tweak extra-offset #'(0.1 . -0.2) -3 as,) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.27)) \euterpes-bars "55.65 101.33" \euterpes-places "13.33 15.77 19.7 21.9 24.4 26.96 29.4 31.96 35.95 38.39 40.77 43.45 45.77 48.33 50.88 53.09 | 58.32 60.94 64.81 67.01 69.57 72.07 74.51 77.07 81.18 83.44 85.88 88.2 90.7 93.38 95.88 98.32"
  \shape #'((1.0 . -0.3) (-2.5 . -0.4) (3.9 . 0.5) (0.4 . 0.2)) Slur fes'16^\tweak extra-offset #'(-0.3 . -0.1) -3^( es' d' es' fes' es' fes' es' f' es' d' es' f' es' f' es' |
  fes'16 es' d' es' fes' es' fes' es' f' es' d' es' f' es' c'^\tweak extra-offset #'(-0.1 . -1.4) -4 as) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.37)) \euterpes-bars "10.89 57.31 102.57" \euterpes-places "14.7 17.14 19.88 22.79 25.59 28.27 30.95 33.63 36.36 39.04 41.84 44.4 47.25 50.17 52.67 55.35 | 59.16 61.72 64.51 67.13 69.93 72.67 75.17 78.02 80.58 83.5 86.24 88.85 91.59 94.27 96.89 99.69"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . 0.1) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \shape #'((0.7 . -0.6) (8.3 . 4.1) (3.4 . -1.4) (-0.2 . -0.9)) Slur as,16^( bes, c bes, \once \override Beam.positions = #'(1.0 . 0.1) des c bes, as, bes,_\tweak extra-offset #'(-0.1 . -0.2) -1 c des c \once \override Beam.positions = #'(1.3 . 0.0) es des c bes, |
  \once \override Beam.positions = #'(1.2 . 1.2) c16_\tweak extra-offset #'(-0 . -0.2) -1 des es des f es des c \once \override Beam.positions = #'(2.3 . 4.1) des f as des' \stemUp \once \override Beam.positions = #'(4.9 . 3.1) f' des' as f_\tweak extra-offset #'(-0 . -0.2) -2) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.39)) \euterpes-bars "55.11 102.6" \euterpes-places "11.96 14.82 17.5 20.12 22.79 25.65 28.33 31.07 33.69 36.42 39.22 41.9 44.7 47.37 49.93 52.55 | 57.49 60.35 63.03 65.7 68.32 71.12 73.8 76.48 79.27 82.01 84.69 87.37 90.82 94.33 97.01 99.75"
  \stemNeutral \shape #'((0.8 . 0.5) (-2.7 . 0.0) (0.3 . 0.7) (-0.6 . -0.9)) Slur es16^( f g f \once \override Beam.positions = #'(2.8 . 2.1) as g f es \once \override Beam.positions = #'(2.8 . 3.0) f_1 g as g bes as g f |
  \once \override Beam.positions = #'(3.1 . 3.1) g16_\tweak extra-offset #'(-0.3 . -0.1) -1 as bes as c' bes as g \once \override Beam.positions = #'(3.3 . 3.8) as g as c' \once \override Beam.positions = #'(-2.1 . -2.1) es' d' es' g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.07)) \euterpes-bars "54.69 102.33" \euterpes-places "11.66 14.4 17.14 19.82 22.62 25 27.73 30.29 33.21 35.95 38.45 41.06 43.8 46.78 49.28 51.84 | 56.66 59.51 62.19 64.69 67.55 70.23 72.9 75.7 78.2 80.82 83.62 86.3 89.63 92.31 96.12 98.79"
  \shape #'((0.4 . -0.6) (-3.1 . 1.0) (0.5 . 1.1) (-0.4 . -0.9)) Slur as'16^( bes' c'' bes' des'' c'' bes' as' \once \override Beam.positions = #'(-0.9 . 0.0) g'^\tweak extra-offset #'(0 . 0.2) -1 as' bes' as' \once \override Beam.positions = #'(-0.0 . -0.9) c'' bes' as' g' |
  f'16^\tweak extra-offset #'(-0.1 . 0.2) -1 g' as' g' \once \override Beam.positions = #'(0.0 . -1.1) bes' as' g' f' \once \override Beam.positions = #'(4.6 . 2.6) es' bes g es \once \override Beam.positions = #'(-4.3 . -2.5) g bes d'^\tweak extra-offset #'(-0 . -0.6) -1 es') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.52)) \euterpes-bars "53.44 95.67 101.41" \euterpes-places "12.02 14.52 17.08 19.34 22.02 24.52 27.2 29.94 32.44 35.05 37.55 40.29 42.61 45.23 48.03 50.35 | 55.23 57.97 60.7 63.09 65.64 68.38 70.88 73.38 76 78.62 81.36 83.86 86.36 88.85 91.41 93.85 | 98.56"
  \shape #'((0.8 . -0.2) (-2.7 . 1.2) (3.4 . 0.6) (-0.1 . -2.1)) Slur des'!16^( es' f' es' \once \override Beam.positions = #'(-1.1 . -2.2) g' f' es' des' \once \override Beam.positions = #'(-2.7 . -2.0) c'^\tweak extra-offset #'(-0.2 . -0.3) -1 des' es' des' \once \override Beam.positions = #'(-1.0 . -2.6) f' es' des' c' |
  bes16^\tweak extra-offset #'(-0.3 . -1.2) -1 c' des' c' es' des' c' bes as g as f es des c bes,) |
  }
  as,1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
