\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section VII (G. Schirmer), printed page 10.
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

% an ending is closed at a double bar line and at the beginning of a repeat too
#(allow-volta-hook "||")
#(allow-volta-hook ".|:")

#(set-global-staff-size 21.00)

\paper {
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 20.36\mm
  right-margin = 15.93\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 10
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.9 \lower #10.1 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(47.19 . -12.15) \fontsize #7.5 "VII."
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.19)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.59)
  \override Score.VoltaBracket.font-size = #-1
  \override Score.VoltaBracket.volta-number-offset = #'(0.9 . -0.6)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.57)) \euterpes-bars "25.79 42.34 60.82 80.07 101.25" \euterpes-places "10.93 12.92 14.55 16.25 17.76 19.57 21.14 22.77 24.46 | 27.66 29.17 30.92 32.67 34.36 36.06 37.75 39.07 40.95 | 44.21 46.93 49.4 51.21 52.78 54.54 56.17 57.8 59.49 | 62.45 65.1 66.67 69.39 71.2 73.44 75.07 76.76 78.33 | 85.52 87.15 88.78 90.35 91.98 93.67 95.24 96.87 98.62"
  \once \override Staff.TimeSignature.extra-offset = #'(0.5 . 0) \time 3/4 \once \override Staff.KeySignature.extra-offset = #'(-0.4 . 0) \key f \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(-0.1 . -0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.9 . 1.4) \shape #'((0.3 . 0.4) (5.1 . -0.9) (0.7 . 0.4) (-0.3 . -0.4)) Slur d8_( e f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g f g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.7 . 1.9) e f g } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.5 . 2.8) a8 g a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.4) f g a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes a bes) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.2 . -2.7) \shape #'((0.2 . 0.5) (6.3 . 2.3) (-3.9 . 0.5) (-0.9 . 0.1)) Slur a8^( b cis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -2.9) d' cis' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b cis' d' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'8 dis' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.3 . -1.8) cis' e' gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -0.8) a' gis' a') } |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.3 . -0.0) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -0.8) \shape #'(((0.3 . 0.3) (1.2 . 0.4) (-0.1 . -0.9) (0.2 . -0.2)) ((0.2 . 0.2) (-0.1 . -0.1) (-1.5 . -0.1) (-0.9 . -0.0))) Slur fis'8^( g' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' a' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -0.4) fis' a' c'' } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.70)) \euterpes-bars "25 43.54 63.05 82.68 101.58" \euterpes-places "7.97 9.9 11.78 13.71 15.58 17.57 19.69 21.44 23.49 | 26.81 28.63 30.5 32.61 34.55 36.3 38.41 40.22 42.22 | 45.3 47.17 50.25 52 53.87 55.8 57.62 59.55 61.72 | 64.92 66.74 69.69 71.39 73.5 75.19 77.3 79.18 81.11 | 84.13 86 87.81 89.5 91.62 93.43 95.18 97.17 99.17"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -0.9) fis'8 g' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes' a' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -0.8) fis' g' bes') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.3 . -0.8) \shape #'((0.6 . -0.1) (1.7 . 1.9) (-1.1 . 0.3) (-0.1 . -0.3)) Slur e'8^( g' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes' a' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -0.8) e' g' bes' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.3 . -0.9) e'8 f' gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -0.8) a' gis' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.3 . -0.8) e' f' a') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.8 . -3.8) \shape #'((0.3 . 0.4) (3.8 . 2.6) (-3.0 . 2.7) (0.5 . 0.1)) Slur bes8^( a cis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -2.7) e' cis' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.8 . -3.7) bes a cis' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'8 f'^\tweak extra-offset #'(-0.3 . 0.2) -4 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.7 . -3.7) a d' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes d' bes) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.16)) \euterpes-bars "25.43 44.31 63.84 83.1 101.61" \euterpes-places "8.09 10.09 11.84 13.53 15.16 18.12 19.75 21.5 24.04 | 27.36 30.32 31.89 33.64 35.33 37.02 39.26 41.07 42.76 | 48.68 50.43 52.12 53.75 55.5 57.31 58.94 60.76 62.45 | 66.01 68.67 70.6 72.05 73.74 76.64 78.33 79.9 81.59 | 84.91 86.67 88.24 89.93 92.64 94.34 95.85 97.54 99.29"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.8 . 2.3) \shape #'((-0.4 . 0.0) (3.1 . 0.2) (-1.2 . -0.3) (-0.1 . 0.0)) Slur e8^( g a_\tweak extra-offset #'(-0.2 . 0.4) -4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes_\tweak extra-offset #'(-0.2 . 1.7) -4 a_\tweak extra-offset #'(0 . 0.5) -4 gis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a e g } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.5) f8 gis a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.4) d f a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.1 . -1.8) d' e' f') } |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.1 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -2.0) \shape #'((0.4 . 0.2) (1.0 . 0.3) (-4.3 . 1.6) (-1.1 . 0.8)) Slur a'8^( f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.4 . -3.6) f'^4 d' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.8 . 2.9) d' a f } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.4) e8 gis a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes, a, cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.0 . 0.7) e_\tweak extra-offset #'(-0.1 . -0.2) -4 cis a,) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.9 . 1.3) \shape #'((-0.5 . 0.1) (-1.6 . -0.9) (-2.2 . 1.2) (1.0 . 0.3)) Slur d8_4^( a, f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.4) d_\tweak extra-offset #'(0.1 . -0.2) -0 gis a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.8 . 1.8) e f d_4) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.87)) \euterpes-bars "25.47 45.84 64.44 82.86 100.24" \euterpes-places "8.52 9.97 11.66 13.23 15.94 17.51 19.57 21.38 23.8 | 29.59 32.31 35.03 36.72 38.11 39.56 41.19 42.64 44.39 | 47.65 49.28 51.94 53.45 55.02 57.5 60.03 61.6 62.99 | 66.43 67.88 69.45 72.11 74.47 76.52 77.85 79.9 81.53 | 84.31 85.88 88.18 89.75 91.38 93.07 95.36 96.87 98.32"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((-1.8 . 1.7) (-1.6 . 0.7) (-2.0 . 0.5) (-0.3 . -0.1)) Slur cis8^( a, cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.9 . 2.2) e gis a_\tweak extra-offset #'(-0.1 . 0.4) -4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.3 . -1.9) cis' e'^\tweak extra-offset #'(-0.2 . -0.2) -4 gis') } |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.7 . 0.1) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -1.3) \shape #'((0.6 . 0.1) (1.3 . -0.0) (-6.4 . 2.2) (-0.4 . 0.3)) Slur a'8^( fis' es'^3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -2.3) fis'^\tweak extra-offset #'(-0.1 . 0.4) -4 es' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -2.3) es'^\tweak extra-offset #'(-0.1 . 0.2) -4 d' c' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.2 . 2.3) bes8 g fis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 1.9) a g es_4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.8 . 0.8) cis d g,) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((-0.6 . -1.5) (0.3 . -0.1) (-3.5 . 0.8) (-0.6 . -0.4)) Slur gis,8^( a, bes, } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis e! g! } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes_4 gis a } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.9 . 1.8) e8 f cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 2.5) d_\tweak extra-offset #'(-0.1 . -0.2) -4 f a_\tweak extra-offset #'(-0 . 0.6) -4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.4 . -2.0) cis' d' f') } |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.56)) \euterpes-bars "6.22 31.16 53.21 75.98 100.24" \euterpes-places "9.66 12.62 14.01 15.76 17.39 19.08 20.72 22.35 23.98 26.51 28.14 29.96 | 32.73 35.27 36.96 38.59 40.04 41.73 43.3 45.05 46.81 48.38 49.89 51.88 | 54.96 56.71 58.52 60.21 62.15 63.72 65.17 67.22 68.85 70.54 72.47 74.22 | 78.15 81.47 83.16 84.85 86.67 88.36 89.99 91.62 93.43 94.94 96.75 98.38"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . 0.1) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'((0.9 . 0.2) (2.6 . -0.3) (-1.8 . 1.6) (0.3 . -0.4)) Slur a'16^( gis' a' gis' a' e' f' e' \once \override Beam.positions = #'(-2.2 . -2.0) f' cis' d' f'^\tweak extra-offset #'(-0.2 . -0.1) -4 |
  e'16^\tweak extra-offset #'(0 . 0.2) -4 cis' bes a e' cis' bes a e' cis' bes a) |
  \shape #'((0.7 . 0.0) (-2.9 . -0.4) (-5.4 . 1.8) (-0.3 . -0.2)) Slur f'16^\tweak extra-offset #'(-0.1 . -0.5) -4^( d' f' d' \once \override Beam.positions = #'(-3.8 . -3.9) bes a d' a \once \override Beam.positions = #'(2.2 . 1.3) g f e d |
  \once \override Beam.positions = #'(1.2 . 0.1) e16_4 cis bes, a, \once \override Beam.positions = #'(1.1 . 0.3) e cis bes, a, \once \override Beam.positions = #'(1.3 . 0.5) e cis bes, a,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.37)) \euterpes-bars "6.64 29.29 51.7 75.07 100.3" \euterpes-places "9.97 11.66 14.19 15.58 17.15 18.54 20.23 21.68 23.19 24.52 26.33 27.9 | 30.98 34.06 35.45 37.02 38.71 40.16 41.73 43.12 44.75 46.08 48.56 50.19 | 53.15 54.78 57.5 60.09 61.48 62.69 64.38 66.19 67.88 70.24 71.93 73.2 | 77.24 78.93 82.14 83.46 84.85 86.48 87.99 91.01 93.25 95.97 97.42 99.17"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.1) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \shape #'((0.2 . 0.1) (-0.6 . -0.8) (-1.8 . 2.2) (0.0 . -0.0)) Slur a'16^( g' fis' a' c'' a' c'' a' c'' a' g' fis' |
  a'16 fis' g' a' bes' a' bes' a' bes' g' f' e') |
  \once \override Beam.positions = #'(-2.8 . -4.2) \shape #'((1.0 . -0.0) (0.5 . -0.2) (-2.9 . 0.6) (-0.7 . -0.2)) Slur f'16^\tweak extra-offset #'(-0 . -0.4) -4^( d' b gis \once \override Beam.positions = #'(1.9 . 1.0) f d_\tweak extra-offset #'(-0.5 . 0.3) -0 b, gis, d_\tweak extra-offset #'(0.1 . -0.3) -4 cis d gis, |
  a,16 d_\tweak extra-offset #'(-0.1 . -0.2) -4 cis e_\tweak extra-offset #'(-0 . -0.5) -4 \once \override Beam.positions = #'(1.8 . 1.8) cis d_\tweak extra-offset #'(-0 . -0.3) -4 f gis \once \override Beam.positions = #'(-3.9 . -2.6) a^\tweak extra-offset #'(-0.2 . -1.4) -4 cis' d' f') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.15)) \euterpes-bars "6.64 30.2 55.14 76.76 100.3" \euterpes-places "9.97 11.84 12.98 14.55 16.31 18.84 20.23 21.86 23.19 24.64 26.27 28.81 | 32.13 35.33 36.72 39.32 40.77 42.22 43.85 46.5 47.71 49.28 50.85 53.51 | 56.77 58.28 59.91 61.48 63.11 65.89 67.34 68.73 70.24 71.75 73.44 75.61 | 78.21 81.11 82.56 84.97 86.3 88.05 89.62 91.92 93.37 94.94 96.69 98.86"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.1) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \once \override Beam.positions = #'(-2.0 . -2.0) \shape #'((0.4 . -0.1) (2.2 . -0.1) (-9.1 . 1.9) (-0.5 . 0.4)) Slur a'16^( f' d' f'^4 \once \override Beam.positions = #'(-3.8 . -3.8) e'^4 cis' a cis' d' cis' d' c' |
  \once \override Beam.positions = #'(-2.7 . -3.2) d'16 cis' d' b \once \override Beam.positions = #'(-2.7 . -3.0) d' cis' d' bes d' cis' d' gis^\tweak extra-offset #'(-0.2 . -2.2) -4) |
  \shape #'((-0.5 . -0.2) (-1.2 . -0.9) (-5.3 . 1.4) (-0.2 . 0.1)) Slur a16_\tweak extra-offset #'(-0.1 . 0.6) -4^( f d f \once \override Beam.positions = #'(1.2 . 0.8) e cis a, cis d cis d c |
  d16 cis d b, d cis d bes, d cis d g,!) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.82)) \euterpes-bars "6.52 31.53 56.77 79.84 100.36" \euterpes-places "11.23 12.62 14.13 15.64 18.42 19.99 22.29 23.92 25.31 27 28.51 30.08 | 33.34 34.91 36.36 38.11 40.71 42.28 43.66 45.24 47.77 50.37 52.97 55.62 | 59.67 61.18 62.63 64.02 67.04 68.61 71.02 72.59 74.22 75.73 77.06 78.51 | 81.53 83.16 84.55 85.94 87.69 89.2 91.19 92.89 94.46 95.6 97.78 99.35"
  \once \override Score.RehearsalMark.extra-offset = #'(2.2 . 0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \once \override Beam.positions = #'(3.0 . 3.1) \shape #'((-1.0 . -0.3) (1.4 . -0.2) (-5.6 . 1.3) (-0.3 . -2.1)) Slur gis,16^( a, bes_\tweak extra-offset #'(-0 . 0.8) -4 a_\tweak extra-offset #'(-0.1 . 0.2) -4 gis a g a f a e a |
  \once \override Beam.positions = #'(1.8 . 2.8) d16 e f a \once \override Beam.positions = #'(4.8 . 4.9) dis e f'_\tweak extra-offset #'(-0.1 . 3.6) -4 e'_\tweak extra-offset #'(0 . 2.8) -4 \once \override Beam.positions = #'(-2.1 . -3.0) dis' d' cis' b) |
  \once \override Beam.positions = #'(-4.1 . -3.1) \shape #'((-0.0 . -0.3) (1.6 . 0.9) (-4.8 . 0.7) (-0.3 . -0.2)) Slur gis16^( a^\tweak extra-offset #'(-0.1 . -1.3) -0 bes' a' gis' a' g' a' \once \override Beam.positions = #'(-1.8 . -1.8) f' a' e' a' |
  \once \override Beam.positions = #'(-3.0 . -3.6) cis'16 d' f'^4 a \once \override Beam.positions = #'(4.1 . 3.3) bes d' fis g \once \override Beam.positions = #'(3.1 . 2.6) bes_\tweak extra-offset #'(-0.4 . 0.9) -4 a_\tweak extra-offset #'(0 . 0.6) -4 f d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.51)) \euterpes-bars "6.46 39.14 69.69 101.52" \euterpes-places "9.97 11.66 13.23 14.86 16.61 18.18 19.93 21.38 23.01 24.46 26.21 27.96 29.65 31.04 32.98 34.42 36.18 37.75 | 40.77 42.34 43.97 45.66 47.41 48.92 50.43 51.94 53.69 55.26 56.95 58.7 60.27 61.84 63.47 65.29 66.8 68.43 | 71.81 73.38 74.89 77.73 79.36 80.57 82.26 83.95 85.46 87.09 88.9 90.23 91.98 93.55 95.3 96.87 98.5 100.07"
  \once \override Score.RehearsalMark.extra-offset = #'(2.2 . -0.1) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.4 . -1.9) (4.9 . -2.3) (-4.7 . -0.9) (-0.6 . -0.1)) Slur bes16-\tweak extra-offset #'(0.3 . 0.6) _>_\tweak extra-offset #'(-0 . 0.8) -4_( a_\tweak extra-offset #'(0.1 . 0.4) -4 g f g e } \once \omit TupletBracket \tuplet 6/4 { bes-\tweak extra-offset #'(0.25 . 0.9) _> a g f g e } \once \omit TupletBracket \tuplet 6/4 { bes-\tweak extra-offset #'(0.25 . 0.9) _> a g f g e) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.4 . 0.2) (0.8 . 0.1) (-0.8 . 0.6) (-0.7 . 0.1)) Slur bes16_( a f e f d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { bes a f e f d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { bes a f e f d) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.2 . -3.4) \shape #'((0.3 . -0.1) (0.7 . -0.4) (-2.3 . 1.1) (0.3 . -0.3)) Slur es'16^( d' c' b c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.3 . -3.5) es' d' c' b c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.2 . -3.6) es' d' c' b c' a) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.02)) \euterpes-bars "38.29 68.49 101.82" \euterpes-places "7.85 9.3 11.47 12.98 14.86 16.61 17.7 19.75 21.44 23.25 24.94 26.51 28.32 29.77 31.47 33.04 34.85 36.78 | 39.32 40.95 42.4 44.81 46.56 48.32 49.52 51.21 53.03 54.48 56.11 57.62 59.13 60.82 62.45 63.72 65.47 67.1 | 70.12 71.69 74.34 75.67 77.18 78.63 80.32 81.89 84.55 87.15 88.66 90.23 91.98 93.37 94.76 97.29 98.68 100.25"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.3 . -3.9) \shape #'((0.3 . 0.1) (-2.3 . -1.0) (-4.9 . 3.0) (0.1 . 0.5)) Slur es'16^( d' bes! a bes g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { es' d' bes a bes g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-3.2 . -4.2) es' d' bes a bes g) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.5 . 0.1) (0.7 . -0.8) (-4.7 . 1.4) (-0.1 . 0.1)) Slur bes'16^( a' g' fis' g' e'! } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-1.0 . -1.9) bes' a' g' fis' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-1.0 . -2.0) bes' a' g' fis' g' e')) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.5 . 0.2) (-2.2 . -0.5) (-5.4 . 3.4) (0.0 . -0.5)) Slur bes'16^( a' f'! e' f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(-2.2 . -3.6) f'^4 e'^\tweak extra-offset #'(0.3 . -0.1) -4 cis' bis cis' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \stemDown \once \override Beam.positions = #'(-3.1 . -4.6) e' d' a^\tweak extra-offset #'(0.1 . -2.5) -4 gis a f) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.62)) \euterpes-bars "37.87 69.01 101.58" \euterpes-places "7.55 9.3 10.99 12.56 14.25 16 17.7 19.21 20.9 22.41 24.16 25.85 27.48 29.17 30.8 32.31 33.94 36.84 | 39.26 41.67 43.3 44.69 46.44 47.83 49.52 51.09 52.78 54.35 55.8 57.43 59.37 60.64 62.33 63.84 65.53 67.04 | 72.05 74.53 76.22 77.73 79.48 80.81 82.56 84.07 85.52 87.03 88.66 90.11 91.8 93.37 94.94 96.39 98.14 99.89"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \stemNeutral \once \override Beam.positions = #'(3.1 . 2.9) \shape #'((0.2 . -0.5) (5.3 . -2.3) (3.1 . 0.9) (-0.4 . -0.1)) Slur a16_( g bes_\tweak extra-offset #'(-0.3 . 1.5) -4 g f e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(2.9 . 2.8) g f a f e d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(2.2 . 2.0) f e g e d cis) } |
  } \alternative { { \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Score.VoltaBracket.text = \markup \volta-number "1" \shape #'((-0.3 . -1.2) (0.1 . -0.1) (-5.0 . -2.0) (-0.4 . -0.1)) Slur \once \override Score.VoltaBracket.extra-offset = #'(0 . -1.6) \once \override Score.VoltaBracket.shorten-pair = #'(-0.5 . 0) e16_\tweak extra-offset #'(-0 . 0.5) -4_( cis d cis d a, } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { d cis d bes, d cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(1.9 . 1.8) d a, f e f d) } |
  }
  { \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Score.VoltaBracket.text = \markup \volta-number "2" \shape #'((0.1 . -0.0) (4.7 . -0.6) (-0.3 . -0.8) (0.2 . -0.2)) Slur \once \override Score.VoltaBracket.extra-offset = #'(0 . -1.5) \once \override Score.VoltaBracket.shorten-pair = #'(0.9 . 0) e16-\tweak extra-offset #'(1.2 . -0.8) ^\markup "Coda."_\tweak extra-offset #'(-0.1 . -0.3) -4^( cis d_4 cis d cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { d bes, d cis d cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { d g, d cis d cis) } |
  } }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.67)) \euterpes-bars "34 67.22 95.3 100.98" \euterpes-places "7.85 10.21 11.66 12.8 14.37 15.64 17.21 18.66 20.05 21.32 23.07 24.28 25.91 27 28.45 29.65 31.22 32.55 | 40.04 41.31 43 44.21 45.84 46.99 48.62 51.15 52.72 53.81 55.38 56.41 58.1 60.45 61.84 63.23 64.62 66.07 | 68.55 70.12 71.57 72.65 74.41 75.31 77 79.12 80.57 81.83 83.59 84.85 86.12 88.18 89.75 90.95 92.64 94.09 | 97.29"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((-0.6 . -1.2) (-0.3 . -0.3) (-2.1 . -0.8) (-0.3 . 0.2)) Slur e16_\tweak extra-offset #'(-0.3 . 0.1) -4_( cis d cis d cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { d bes, d cis d cis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { d g, d cis d cis) } \bar "||" |
  \once \set Staff.printKeyCancellation = ##t \key d \major \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.1 . -0.2) (-1.3 . 0.6) (-2.4 . -2.2) (-0.3 . -0.4)) Slur e16_\tweak extra-offset #'(-0.3 . -0.4) -4_( cis d cis d a, } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { g eis fis eis fis d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(3.0 . 2.7) b_\tweak extra-offset #'(-0 . 0.2) -4 gis a gis a fis) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.2 . 0.1) (0.6 . -0.4) (-6.3 . -0.8) (-2.6 . -1.8)) Slur e'16^( cis' d' cis' d' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { g'! eis'^1 fis'^2 eis' fis'^1 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { b' gis' a' gis' a' fis' } |
  \partial 4 <d d' d''>4) \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
