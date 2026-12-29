\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 20 (G. Schirmer, 1905), pages 25 to 26 of the scan.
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

#(set-global-staff-size 20.00)

\paper {
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 15.06\mm
  right-margin = 10.84\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(54.51 . -10.01) \fontsize #3.86 "20."
  \translate #'(9.84 . -14.50) \fontsize #1.23 \override #'(line-width . 35.38) \justify-line { "Verminderter" "Septimenakkord." }
  \translate #'(67.00 . -14.44) \fontsize #1.24 \override #'(line-width . 38.28) \justify-line { "Chord" "of" "the" "Diminished" "Seventh." }
  \translate #'(56.73 . -12.40) \override #'(thickness . 1.4) \draw-line #'(0 . -8.82)
  \translate #'(2.16 . -18.37) \fontsize #-0.07 \override #'(line-width . 51.76) \justify-line { "Die" "ganzen" "Noten" "sind" "zu" "greifen," "ohne" "gespielt" }
  \translate #'(0.00 . -21.27) \fontsize #-0.07 \override #'(line-width . 11.26) \justify-line { "zu" "werden." }
  \translate #'(61.94 . -18.31) \fontsize #-0.07 \override #'(line-width . 49.48) \justify-line { "Hold" "down" "the" "whole" "notes" "without" "playing" "them." }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.47)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.88)) \euterpes-bars "40.2 90.34" \euterpes-places "9.65 13.11 15.63 18.3 20.6 22.91 25.58 27.95 30.4 33.07 35.3 37.68 | 43.73 46.68 48.7 50.93 52.88 54.9 56.77 58.43 60.23 62.32 63.97 65.77 67.79 69.38 71.25 73.41 75.14 77.01 78.96 80.9 82.56 84.79 86.59 88.47"
  \clef treble \time 4/4 \tupletDown \once \override TupletNumber.extra-offset = #'(0.34 . -0.33) \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.1 . 0.0) \shape #'((0.5 . -0.0) (-0.6 . -1.3) (2.7 . -1.3) (0.2 . 1.0)) Slur e8^\tweak extra-offset #'(0.1 . -0.1) \tenuto_( bes,8^\tweak extra-offset #'(0.1 . 0.1) \tenuto g,8^\tweak extra-offset #'(0.2 . -0.2) \tenuto } \once \override TupletNumber.extra-offset = #'(0.02 . -0.12) \once \omit TupletBracket \tuplet 3/2 { bes,8^\tweak extra-offset #'(0.4 . -0) \tenuto g,8^\tweak extra-offset #'(0.4 . -0.1) \tenuto bes,8^\tweak extra-offset #'(0.3 . -0.1) \tenuto } \once \override TupletNumber.extra-offset = #'(-0.04 . -0.01) \once \omit TupletBracket \tuplet 3/2 { e8^\tweak extra-offset #'(0.5 . 0.8) \tenuto bes,8^\tweak extra-offset #'(0.3 . -0.1) \tenuto g,8^\tweak extra-offset #'(0.3 . -0.2) \tenuto } \once \override TupletNumber.extra-offset = #'(-0.30 . -0.19) \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.4 . -0.3) bes,8^\tweak extra-offset #'(0.6 . 0.9) \tenuto g,8^\tweak extra-offset #'(0.6 . 0.9) \tenuto bes,8^\tweak extra-offset #'(0.5 . 0.9) \tenuto) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((1.9 . -0.7) (1.3 . -0.7) (0.6 . -1.1) (0.0 . 0.2)) Slur e16_([ bes, \set stemRightBeamCount = #1 g, \set stemLeftBeamCount = #1 bes, g, bes,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(1.0 . -0.1) e16[ bes, \set stemRightBeamCount = #1 g, \set stemLeftBeamCount = #1 bes, g, bes,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(1.2 . -0.1) e16[ bes, \set stemRightBeamCount = #1 g, \set stemLeftBeamCount = #1 bes, g, bes,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(0.9 . -0.2) e16[ bes, \set stemRightBeamCount = #1 g, \set stemLeftBeamCount = #1 bes, g, bes,)] } \bar "||" |
  }
  \layout { indent = 36.38\mm short-indent = 36.38\mm line-width = 178.44\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
<< {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.66)) \euterpes-bars "19.52 35.83 51.47 66.32 81.28 96.23 112.95" \euterpes-places "8.47 11.26 12.8 14.56 16.27 18.14 | 25.31 26.96 28.95 30.6 32.36 34.13 | 40.72 43.23 44.99 46.69 48.4 50.11 | 56.14 57.73 59.38 61.03 62.85 64.67 | 70.53 72.12 73.6 76.1 77.75 79.57 | 84.74 87.53 89.52 91.23 92.99 94.75 | 101.35 102.83 104.76 107.15 109.31 111.08"
  \clef treble \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(1.1 . 0.2) \shape #'((-0.1 . -0.7) (-0.4 . -0.6) (-0.3 . -1.2) (0.3 . 0.0)) Slur e8*4/3_( bes, g, bes, g, bes,) |
  }
  \once \override Beam.positions = #'(1.1 . 2.0) \once \override Accidental.extra-offset = #'(-2.10 . -0.06) \shape #'((-0.3 . 0.1) (0.2 . 0.4) (-0.4 . 0.5) (-0.0 . 0.1)) Slur bes,!8*4/3_( e g e g e) \bar "||" |
  \shape #'((-0.2 . -1.9) (0.3 . -2.2) (0.4 . -0.6) (0.2 . 0.1)) Slur g8*4/3_( cis_\tweak extra-offset #'(-0.3 . -0) -4 bes, cis bes, cis) \bar "||" |
  \once \override Beam.positions = #'(1.4 . 2.2) \once \override Accidental.extra-offset = #'(-2.10 . -0.11) \shape #'((-0.1 . -0.3) (-0.3 . 0.1) (0.3 . 0.4) (-0.2 . -0.1)) Slur cis!8*4/3_( e g e g e) \bar "||" |
  \once \override Beam.positions = #'(2.2 . 1.1) \shape #'((-0.3 . 0.5) (-0.7 . -0.5) (-1.3 . -1.9) (0.1 . -0.1)) Slur g8*4/3_( e bes, cis_\tweak extra-offset #'(-0 . 0.9) -4 bes, cis) \bar "||" |
  \once \override Beam.positions = #'(-0.1 . 1.3) \shape #'((0.1 . 0.0) (-0.1 . 0.5) (-0.3 . 0.3) (-0.1 . 0.2)) Slur g,8*4/3_( bes, e g e bes,) \bar "||" |
  \once \override Beam.positions = #'(1.0 . 2.2) \once \override Accidental.extra-offset = #'(-2.28 . -0.11) \shape #'((-0.3 . 0.0) (0.2 . -0.8) (-1.2 . -2.0) (0.2 . -0.7)) Slur bes,!8*4/3_( e g cis_\tweak extra-offset #'(-0.1 . 0.7) -4 e g) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.35)) \euterpes-bars "21.9 39.87 58.13 76.04 93.79 112.5" \euterpes-places "8.42 10.35 13.42 15.13 17.35 19.79 | 26.33 28.95 32.02 33.9 36.06 38.05 | 44.36 47.21 50.22 52.04 54.15 56.19 | 61.77 64.67 66.77 68.93 72 74.05 | 79.68 82.41 85.77 87.59 89.69 91.74 | 99.59 101.52 103.63 106.47 108.8 110.57"
  \once \override Beam.positions = #'(2.0 . 2.2) \once \override Accidental.extra-offset = #'(-2.10 . -0.23) \shape #'((-0.2 . -0.2) (-0.2 . -0.8) (-0.4 . -1.0) (0.2 . -0.4)) Slur bes,!8*4/3_( g \once \override Accidental.extra-offset = #'(-0.28 . -0.11) cis_\tweak extra-offset #'(-0.1 . -0.2) -4 bes, cis e) \bar "||" |
  \shape #'((-0.6 . -1.4) (-0.6 . -2.2) (1.3 . 0.0) (0.4 . 0.0)) Slur g8*4/3_( cis_\tweak extra-offset #'(-0.2 . 0.4) -4 \once \override Accidental.extra-offset = #'(-0.23 . -0.17) bes, g, bes, cis) \bar "||" |
  \shape #'((-0.5 . 1.0) (-0.0 . -1.4) (0.9 . 0.7) (0.3 . 0.6)) Slur e8*4/3_( cis_4 bes, g, bes, cis) \bar "||" |
  \once \override Beam.positions = #'(0.1 . 1.2) \shape #'((0.1 . -0.0) (0.0 . -0.3) (-0.5 . -1.2) (0.2 . -0.7)) Slur g,8*4/3_( bes, e \once \override Beam.positions = #'(2.2 . 1.5) g \once \override Accidental.extra-offset = #'(-0.28 . -0.06) cis_\tweak extra-offset #'(-0.1 . 0.9) -4 e) \bar "||" |
  \shape #'((-0.1 . -0.1) (0.6 . -0.5) (0.1 . -0.3) (0.0 . -0.4)) Slur g,8*4/3_( bes, cis_\tweak extra-offset #'(-0.3 . -0.1) -4 g e g) \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.2) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.2 . 0.1) (-0.1 . -0.1) (-0.1 . -0.4) (0.4 . 0.5)) Slur bes,8*4/3_( g, e cis_4 bes, g) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.57)) \euterpes-bars "20.93 38.11 53.12 66.43 81.9 96.29 112.56" \euterpes-places "8.53 11.38 13.31 15.3 17.18 19 | 25.42 27.53 29.58 32.36 34.13 35.89 | 42.37 43.68 45.67 47.66 49.65 51.47 | 55.74 57.61 59.49 61.31 63.07 64.84 | 69.27 71.04 73.94 76.84 78.6 80.54 | 84.63 87.47 89.24 91.17 92.93 94.81 | 101.18 102.77 105.73 107.44 109.26 111.08"
  \once \override Accidental.extra-offset = #'(-2.10 . -0.11) \shape #'((-0.2 . -0.2) (-0.1 . -0.2) (-0.2 . -0.1) (0.0 . 0.2)) Slur bes,!8*4/3_( cis_\tweak extra-offset #'(0 . -0.2) -4 e g e cis) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-4.8 . -4.8) \shape #'((-0.1 . 0.9) (0.2 . 1.1) (-1.0 . 0.5) (-0.4 . 1.4)) Slur e8*4/3^( g e \once \override Beam.positions = #'(-4.7 . -4.7) cis' e g) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(3.7 . 2.7) \once \override Accidental.extra-offset = #'(-1.99 . -0.06) \shape #'((-0.4 . 0.4) (0.5 . -0.8) (1.2 . 1.0) (-0.1 . 0.1)) Slur cis'!8*4/3_( e g e g e) \bar "||" |
  \once \override Beam.positions = #'(3.2 . 2.3) \shape #'((-0.4 . -2.1) (0.7 . -2.9) (0.2 . -0.9) (0.1 . -0.5)) Slur bes8*4/3_\tweak extra-offset #'(-0.2 . 0.8) -1_( g e_\tweak extra-offset #'(-0.1 . -0.2) -1 g e g) \bar "||" |
  \shape #'((-0.4 . 0.2) (-0.8 . -0.5) (-0.7 . 0.7) (0.4 . -0.3)) Slur e8*4/3^( g \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes_\tweak extra-offset #'(-0.2 . 0.9) -1 \once \override Beam.positions = #'(-3.2 . -3.1) cis'^\tweak extra-offset #'(-0 . -0.4) -2 bes cis') \bar "||" |
  \once \override Beam.positions = #'(3.6 . 3.7) \shape #'((-0.4 . -0.4) (-0.1 . -1.1) (-0.8 . -0.4) (0.1 . -0.1)) Slur bes8*4/3_( cis'_\tweak extra-offset #'(-0.1 . 1.4) -2 e g e g) \bar "||" |
  \once \override Beam.positions = #'(3.0 . 3.6) \shape #'((0.3 . -0.1) (0.0 . 0.5) (-1.3 . 0.3) (-0.5 . 0.0)) Slur g8*4/3_( bes cis'_\tweak extra-offset #'(-0.2 . 2.5) -2 \stemUp \once \override Beam.positions = #'(3.7 . 3.8) bes cis' bes) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.27)) \euterpes-bars "20.3 36.29 51.3 66.71 82.19 97.2 112.61" \euterpes-places "8.7 10.41 12.17 14.16 16.21 18.09 | 25.14 26.79 28.32 31.05 32.82 34.58 | 41.18 42.83 44.36 46.01 47.89 49.54 | 53.58 56.25 59.21 60.97 62.85 64.78 | 71.09 73.77 75.64 77.35 79.06 80.76 | 84.63 87.25 89.18 90.89 93.79 95.66 | 99.59 101.12 104.03 106.81 108.92 110.85"
  \stemNeutral \shape #'((-0.2 . 0.6) (0.8 . 2.2) (1.4 . -0.8) (0.0 . -0.2)) Slur g8*4/3^( e'^\tweak extra-offset #'(-0 . -0.8) -4 bes \once \override Beam.positions = #'(-3.2 . -3.2) e' bes e') \bar "||" |
  \once \override Beam.positions = #'(-4.3 . -3.1) \shape #'((-0.3 . -0.4) (-0.9 . 0.5) (-0.3 . -0.1) (-0.3 . 0.1)) Slur g8*4/3^( bes e' \once \override Beam.positions = #'(-3.2 . -3.1) cis' bes cis') \bar "||" |
  \stemDown \once \override Beam.positions = #'(-4.9 . -4.2) \shape #'((0.0 . -0.1) (-1.0 . -0.6) (-0.4 . 0.7) (0.0 . 0.5)) Slur e8*4/3^( cis' g \once \override Beam.positions = #'(-4.7 . -3.9) e g cis') \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(3.6 . 3.6) \shape #'((0.4 . 0.2) (0.5 . 0.8) (0.9 . 0.8) (0.2 . 0.9)) Slur g8*4/3_( cis' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes^\tweak extra-offset #'(-0.3 . -3.1) -1 \once \override Beam.positions = #'(2.7 . 3.8) g e cis') \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.0 . -4.2) \shape #'((-0.2 . 1.4) (-0.5 . 0.6) (1.2 . 0.5) (0.5 . 0.3)) Slur e8*4/3^( cis' g \stemNeutral \once \override Beam.positions = #'(-2.9 . -3.9) e' cis' g) \bar "||" |
  \stemDown \once \override Beam.positions = #'(-4.8 . -3.4) \shape #'((-0.3 . -0.3) (-0.3 . 1.0) (-0.3 . -0.1) (-1.1 . 0.9)) Slur e8*4/3^( cis' e' \stemNeutral \once \override Beam.positions = #'(-3.2 . -3.1) cis' bes cis') \bar "||" |
  \once \override Beam.positions = #'(2.6 . 3.7) \shape #'((-0.2 . 0.1) (-0.9 . -0.8) (-1.4 . 0.3) (-0.5 . 0.0)) Slur g8*4/3^( e cis' bes cis' e'^4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.83)) \euterpes-bars "21.04 39.7 57.27 75.87 94.47 112.33" \euterpes-places "6.6 8.7 10.98 13.65 16.27 18.6 | 23.89 26.22 29.52 32.65 34.98 37.31 | 42.54 44.7 47.6 50.28 52.1 55.11 | 62.39 64.38 67.62 69.62 71.78 73.99 | 81.16 82.92 86.34 88.33 90.55 92.76 | 99.42 102.49 104.59 106.47 108.58 110.57"
  \once \override Beam.positions = #'(3.1 . 4.4) \shape #'((-0.2 . 0.3) (0.8 . -0.1) (0.2 . 1.1) (-0.3 . 0.1)) Slur e8*4/3_( g e' \once \override Beam.positions = #'(3.9 . 3.2) cis' bes g) \bar "||" |
  \shape #'((-0.3 . 0.0) (-1.5 . -0.8) (-1.2 . 0.7) (0.3 . -0.4)) Slur e8*4/3^( g bes \once \override Beam.positions = #'(-2.9 . -2.9) cis' e' cis') \bar "||" |
  \once \override Beam.positions = #'(2.0 . 3.3) \shape #'((-0.3 . -0.1) (1.0 . 0.5) (0.6 . -0.5) (-0.0 . -1.4)) Slur e8*4/3^( g bes \once \override Beam.positions = #'(-3.1 . -3.1) e' bes cis') \bar "||" |
  \once \override Beam.positions = #'(-3.1 . -3.1) \shape #'((0.9 . 0.1) (1.5 . 0.5) (-1.2 . 0.9) (-0.1 . 0.2)) Slur e'8*4/3^\tweak extra-offset #'(0 . -0.6) \open^( bes cis'^\tweak extra-offset #'(0 . -1.5) -2 \once \override Beam.positions = #'(-3.2 . -3.4) bes cis' bes) \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -3.2) \shape #'((-0.3 . -0.2) (-0.4 . -0.4) (-0.7 . 1.0) (0.0 . 0.1)) Slur g'8*4/3^( bes cis'^\tweak extra-offset #'(0 . -0.4) -3 \once \override Beam.positions = #'(-3.3 . -3.4) bes cis' bes) \bar "||" |
  \shape #'((0.1 . 0.7) (-0.7 . 0.5) (-0.2 . 1.7) (0.6 . 0.9)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(0.1 . -1.4) -3 e'^\tweak extra-offset #'(0.1 . -1.8) \open \once \override Beam.positions = #'(-1.8 . -1.8) g'^\tweak extra-offset #'(0.1 . -1) -2 e'^\tweak extra-offset #'(0 . -1.9) \open g') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.66)) \euterpes-bars "19.28 34.47 49.42 64.84 80.99 96.97 112.5" \euterpes-places "8.76 10.41 13.02 14.5 16.1 17.86 | 24.97 26.5 28.04 29.4 31.17 32.87 | 39.07 40.55 42.2 44.76 46.47 48.23 | 53.97 56.7 58.35 60.06 61.54 63.36 | 69.84 72.35 73.77 76.38 78.09 79.91 | 85.65 88.16 89.64 92.2 93.73 95.66 | 101.69 104.25 106.24 108.01 109.71 111.25"
  \once \override Accidental.extra-offset = #'(-2.22 . -0.11) \shape #'((-0.0 . 0.0) (0.2 . -0.3) (-0.4 . -0.0) (0.3 . -0.0)) Slur bes!8*4/3^( g' cis'^\tweak extra-offset #'(-0.1 . -0.4) -3 \once \override Beam.positions = #'(-3.0 . -2.2) bes cis' g') \bar "||" |
  \once \override Beam.positions = #'(-2.4 . -1.9) \shape #'((0.3 . 1.4) (-1.2 . 0.1) (-0.1 . 0.6) (0.3 . 0.0)) Slur cis'8*4/3^\tweak extra-offset #'(0 . -0.9) -3^( g' e'^\tweak extra-offset #'(0.1 . -2) \open cis' bes g') \bar "||" |
  \once \override Accidental.extra-offset = #'(-1.99 . -0.06) \shape #'((-0.5 . 0.7) (-0.7 . 1.4) (0.3 . 0.9) (0.1 . 0.2)) Slur bes!8*4/3^( e'^\tweak extra-offset #'(0.1 . -1.1) \open g' \once \override Beam.positions = #'(-2.4 . -1.4) cis'^\tweak extra-offset #'(0.1 . -0.2) -3 e' g') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -2.4) \once \override Accidental.extra-offset = #'(-1.82 . -0.06) \shape #'((-0.2 . 1.3) (0.9 . 1.9) (1.4 . 1.9) (0.8 . 1.3)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(0.1 . -1.1) -3 e'^\tweak extra-offset #'(0 . -1.3) \open \once \override Beam.positions = #'(-1.5 . -2.4) g'^\tweak extra-offset #'(-0 . -0.2) -2 e'^\tweak extra-offset #'(0.1 . -1.1) \open cis') \bar "||" |
  \once \override Beam.positions = #'(-0.8 . -0.9) \shape #'((-0.5 . 0.2) (-2.0 . 0.2) (0.3 . 1.7) (0.2 . -0.1)) Slur g'8*4/3^( bes' g' cis'^\tweak extra-offset #'(0.1 . -0.4) -3 bes cis') \bar "||" |
  \once \override Accidental.extra-offset = #'(-1.93 . -0.06) \shape #'((-0.1 . 1.0) (-0.3 . -0.8) (-0.7 . 0.2) (0.1 . -0.1)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(0.1 . -0.3) -3 g' \once \override Beam.positions = #'(-0.8 . -0.8) bes' g' bes') \bar "||" |
  \once \override Beam.positions = #'(-1.3 . -2.4) \shape #'((-0.4 . -0.0) (-1.8 . 0.5) (0.6 . 2.0) (0.5 . -1.2)) Slur g'8*4/3^( bes' cis'^\tweak extra-offset #'(-0.1 . -0.3) -3 \once \override Beam.positions = #'(-3.3 . -3.3) bes cis' bes) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.52)) \euterpes-bars "19.68 35.55 50.85 66.43 82.41 97.6 112.5" \euterpes-places "8.87 10.12 12.97 14.62 16.38 18.09 | 24.91 26.28 29.18 30.94 32.65 34.35 | 39.98 41.23 42.94 45.96 47.6 49.31 | 55.62 56.99 58.7 60.4 63.25 65.07 | 71.44 74.11 75.82 77.64 79.4 81.16 | 86.96 88.61 90.26 92.76 94.24 95.95 | 102.03 104.31 106.02 107.84 109.49 111.13"
  \once \override Beam.positions = #'(-3.1 . -3.1) \shape #'((-0.3 . -0.1) (-0.4 . -0.3) (-1.1 . 0.8) (-0.1 . 1.3)) Slur g'8*4/3^( bes cis'^\tweak extra-offset #'(-0.1 . -0.4) -3 \once \override Beam.positions = #'(-2.9 . -2.9) e'^\tweak extra-offset #'(-0 . -0.2) -4 cis' e'^\tweak extra-offset #'(0 . -0.7) -4) \bar "||" |
  \shape #'((-0.0 . -0.1) (-1.6 . -0.7) (-1.1 . 2.1) (0.2 . 0.5)) Slur g'8*4/3^( bes cis'^\tweak extra-offset #'(-0.1 . -0.4) -3 \once \override Beam.positions = #'(-2.6 . -3.2) e'^\tweak extra-offset #'(-0.1 . -1.4) -4 cis' bes) \bar "||" |
  \shape #'((-0.0 . -0.2) (-0.2 . -0.4) (-0.3 . 0.3) (-0.1 . 0.3)) Slur g'8*4/3^( bes e'^\tweak extra-offset #'(-0 . -0.2) -4 cis'^\tweak extra-offset #'(-0.2 . -0.4) -3 bes e') \bar "||" |
  \shape #'((-0.2 . -0.2) (-0.3 . -0.4) (-0.0 . 0.5) (0.3 . 1.0)) Slur g'8*4/3^( bes e'^\tweak extra-offset #'(-0.1 . -0.2) -4 bes cis'^\tweak extra-offset #'(-0.2 . -0.3) -3 e'^\tweak extra-offset #'(0 . -0.7) -4) \bar "||" |
  \once \override Beam.positions = #'(-2.2 . -3.0) \shape #'((-0.1 . -0.1) (-0.2 . 0.1) (-1.1 . 0.9) (-0.1 . 1.3)) Slur g'8*4/3^( cis'^\tweak extra-offset #'(-0.1 . -0.2) -3 bes \once \override Beam.positions = #'(-2.4 . -1.9) cis' e'^4 e'^\tweak extra-offset #'(0.1 . -0.7) \open) \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -2.3) \shape #'((-0.5 . -0.1) (-0.7 . -0.7) (-1.2 . 0.3) (0.2 . 0.4)) Slur bes!8*4/3^( e'^\tweak extra-offset #'(0 . -0.2) -4 e'^\tweak extra-offset #'(-0.1 . -2.9) \open \once \override Beam.positions = #'(-1.9 . -1.9) bes' e'^\tweak extra-offset #'(0 . -2.5) \open e'^\tweak extra-offset #'(0.1 . -1.3) -4) \bar "||" |
  \once \override Beam.positions = #'(-3.1 . -2.0) \shape #'((-0.8 . -0.0) (0.2 . 2.1) (1.5 . -0.5) (-0.1 . -0.3)) Slur bes!8*4/3^( bes' e'^\tweak extra-offset #'(0.1 . -2.9) \open \once \override Beam.positions = #'(-1.8 . -1.8) g' e'^\tweak extra-offset #'(0.1 . -2.8) \open e'^4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.82)) \euterpes-bars "23.6 43.11 61.82 79.28 96.8 112.73" \euterpes-places "9.27 12.34 14.45 16.78 19.74 21.95 | 29.01 30.83 34.13 37.08 39.24 41.35 | 48.4 51.3 54.26 56.31 58.13 60.29 | 66.43 69.22 71.09 73.94 76.04 78.03 | 85.31 86.91 88.78 90.77 92.59 95.32 | 101.58 103.46 105.56 107.32 109.37 111.08"
  \shape #'((0.1 . 0.9) (0.2 . -0.1) (0.6 . -0.5) (0.3 . 0.3)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(-0.1 . -0.4) -3 e'^\tweak extra-offset #'(-0.1 . -3) \open \once \override Beam.positions = #'(-0.9 . -0.9) g' bes' g') \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.28 . -0.06) \shape #'((-0.1 . 1.0) (-1.3 . -1.5) (-1.0 . 1.0) (0.2 . 0.4)) Slur bes!8*4/3^( g' cis'^\tweak extra-offset #'(-0.1 . -0.3) -3 \once \override Beam.positions = #'(-1.2 . -2.4) bes' g' cis') \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -2.4) \once \override Accidental.extra-offset = #'(-1.99 . -0.11) \shape #'((-0.5 . 1.4) (-0.9 . 0.1) (0.0 . 0.3) (0.3 . 1.2)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(0.1 . -0.3) -3 bes' \once \override Beam.positions = #'(-1.4 . -2.4) g' e'^\tweak extra-offset #'(0.2 . -1.8) \open cis') \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.05 . -0.11) \shape #'((-0.1 . 1.7) (1.9 . 0.9) (0.7 . -0.4) (0.3 . -0.0)) Slur bes!8*4/3^( cis'^\tweak extra-offset #'(0.1 . -0.3) -3 e'^\tweak extra-offset #'(-0 . -2.8) \open \once \override Beam.positions = #'(-1.8 . -1.9) bes' e' g') \bar "||" |
  \shape #'((-0.2 . 1.9) (1.4 . 2.2) (1.4 . 0.3) (0.3 . 0.1)) Slur cis'8*4/3^\tweak extra-offset #'(-0.1 . -0.6) -3^( bes g' \once \override Beam.positions = #'(-1.3 . -0.1) e'^\tweak extra-offset #'(0.1 . -2.6) \open g' \once \override Accidental.extra-offset = #'(-0.11 . 0.23) bes') \bar "||" |
  \once \override Beam.positions = #'(1.8 . 1.8) \once \override Accidental.extra-offset = #'(-2.16 . -0.11) \shape #'((-0.3 . -0.2) (-1.4 . 0.0) (-1.4 . -1.3) (0.0 . -0.3)) Slur gis,!8*4/3_( f_\tweak extra-offset #'(-0 . -0.3) -2 d_\tweak extra-offset #'(0.1 . 2.4) \open \once \override Beam.positions = #'(1.8 . 1.8) f d f) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.07)) \euterpes-bars "22.07 40.15 57.73 75.64 93.73 112.56" \euterpes-places "9.04 11.32 13.25 15.3 17.57 19.91 | 26.9 28.89 31.22 33.39 35.72 38.16 | 44.93 46.92 49.08 51.19 53.41 55.62 | 62.68 64.55 66.71 68.65 71.21 73.6 | 80.76 82.92 85.14 87.42 89.52 91.68 | 98.68 101.98 104.42 106.3 108.58 110.68"
  \once \override Beam.positions = #'(1.9 . 2.0) \shape #'((-0.1 . -1.5) (1.3 . -1.1) (0.2 . 0.6) (0.0 . 0.2)) Slur d8*4/3_\tweak extra-offset #'(0.1 . 0.9) \open_( f b,_\tweak extra-offset #'(-0 . -0.3) -3 gis, b, gis,) \bar "||" |
  \once \override Beam.positions = #'(1.9 . 1.9) \once \override Accidental.extra-offset = #'(-2.10 . 0.00) \shape #'((0.0 . 0.0) (-0.2 . -0.1) (-0.6 . -1.0) (0.0 . -0.7)) Slur gis,!8*4/3_( f b,_3 \once \override Beam.positions = #'(0.2 . 1.4) gis, b, f) \bar "||" |
  \once \override Beam.positions = #'(1.8 . 1.9) \shape #'((0.7 . -1.2) (1.5 . -0.6) (0.3 . 0.3) (0.3 . 0.5)) Slur b,8*4/3_\tweak extra-offset #'(0 . 0.3) -3_( f d_\tweak extra-offset #'(0.2 . 2.5) \open \once \override Beam.positions = #'(0.2 . 1.4) b, gis, f) \bar "||" |
  \once \override Beam.positions = #'(0.6 . 1.1) \once \override Accidental.extra-offset = #'(-2.05 . -0.06) \shape #'((-0.0 . -0.0) (0.6 . -0.6) (0.2 . -0.8) (0.1 . -1.4)) Slur gis,!8*4/3_( d_\tweak extra-offset #'(0.1 . 2.5) \open f \once \override Beam.positions = #'(0.2 . 1.4) b,_\tweak extra-offset #'(0.2 . 0.9) -3 d_\tweak extra-offset #'(0 . 1.5) \open f) \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.05 . -0.11) \shape #'((-0.2 . 0.2) (-0.3 . 0.4) (-0.9 . 0.3) (-0.7 . -0.1)) Slur gis,!8*4/3_( b,_\tweak extra-offset #'(-0.1 . -0.4) -3 d_\tweak extra-offset #'(0.2 . 3.1) \open \once \override Beam.positions = #'(1.4 . 0.2) f d_\tweak extra-offset #'(0 . 2.6) \open b,_\tweak extra-offset #'(-0 . 0.3) -3) \bar "||" |
  \once \override Beam.positions = #'(2.0 . 2.2) \shape #'((-0.3 . -0.8) (-1.1 . -0.3) (-1.7 . -1.0) (0.2 . 0.9)) Slur f8*4/3_( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis_\tweak extra-offset #'(-0.3 . -0.1) -4 f b,_\tweak extra-offset #'(-0.1 . -0.2) -3 gis, b,) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.27)) \euterpes-bars "22.47 40.55 58.7 76.84 94.47 112.5" \euterpes-places "9.27 10.86 12.91 15.93 18.14 20.48 | 27.3 29.01 31.05 33.04 36.46 38.62 | 45.16 46.98 50.39 52.44 54.49 56.65 | 63.7 65.63 67.97 71.09 73.08 75.02 | 81.9 83.95 85.94 87.93 90.15 92.88 | 99.7 101.47 103.34 106.7 108.8 110.4"
  \once \override Accidental.extra-offset = #'(-2.10 . 0.00) \shape #'((-0.4 . -0.3) (0.3 . -0.2) (-1.8 . -1.0) (-0.0 . -0.4)) Slur gis,!8*4/3_( b,_\tweak extra-offset #'(-0.1 . -0.4) -3 f gis_\tweak extra-offset #'(-0.3 . -0.1) -4 f gis) \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.16 . -0.23) \shape #'((-0.3 . -0.3) (-0.6 . -0.4) (-0.9 . -0.6) (-0.1 . -0.6)) Slur gis,!8*4/3_( b,_\tweak extra-offset #'(0.1 . -0.4) -3 d_\tweak extra-offset #'(-0.2 . 2.5) \open \once \override Beam.positions = #'(2.1 . 2.2) f \once \override Accidental.extra-offset = #'(-0.28 . 0.12) gis_4 f) \bar "||" |
  \once \override Beam.positions = #'(0.1 . 1.9) \once \override Accidental.extra-offset = #'(-1.93 . -0.17) \shape #'((-0.2 . -0.2) (0.5 . -0.0) (-1.2 . 0.1) (-1.0 . -0.3)) Slur gis,!8*4/3_( b,_\tweak extra-offset #'(-0 . -0.3) -3 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis_\tweak extra-offset #'(-0.1 . -0.2) -4 f d_\tweak extra-offset #'(0.1 . 2.8) \open b,_3) \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.10 . -0.06) \shape #'((-0.1 . -0.5) (-0.4 . -0.4) (-1.7 . -1.7) (-0.1 . -1.6)) Slur gis,!8*4/3_( b,_\tweak extra-offset #'(0 . -0.4) -3 d_\tweak extra-offset #'(0 . 2.5) \open \once \override Beam.positions = #'(2.1 . 2.1) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) gis_4 d_\tweak extra-offset #'(-0.1 . 1) \open f) \bar "||" |
  \once \override Beam.positions = #'(0.3 . 1.4) \shape #'((-0.0 . 0.8) (-1.2 . 0.3) (-1.8 . -2.0) (-0.3 . -1.8)) Slur b,8*4/3_\tweak extra-offset #'(0.1 . 0.8) -3_( gis, f d f gis_\tweak extra-offset #'(-0.1 . 0.3) -4) \bar "||" |
  \once \override Beam.positions = #'(1.8 . 1.8) \once \override Accidental.extra-offset = #'(-2.22 . 0.12) \shape #'((-0.1 . -0.0) (0.7 . -0.0) (0.3 . 0.7) (-0.2 . 0.1)) Slur gis,!8*4/3_( f b,_\tweak extra-offset #'(0.1 . -0.4) -3 \once \override Beam.positions = #'(2.2 . 1.3) gis_\tweak extra-offset #'(-0.3 . 0.2) -4 f b,) \bar "||" |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.52)) \euterpes-bars "22.1 39.19 56.83 75.03 92.85 112" \euterpes-places "9.24 10.97 13.47 15.75 17.7 20.15 | 26.61 28.67 30.73 33.06 35.18 37.18 | 43.7 45.64 48.15 50.32 52.66 55 | 61.84 63.57 66.13 68.08 70.47 72.92 | 79.99 81.99 84.11 86.28 88.67 90.9 | 97.91 99.86 101.92 105.59 107.88 109.88"
  \once \override Beam.positions = #'(1.4 . 0.4) \shape #'((-0.5 . 0.4) (-0.9 . 0.1) (-1.1 . 0.1) (-0.2 . 0.3)) Slur f8*4/3_( gis, b,_\tweak extra-offset #'(-0 . -0.4) -3 d_\tweak extra-offset #'(-0 . -0.2) -4 b, gis,) \bar "||" |
  \once \override Beam.positions = #'(1.3 . 0.4) \shape #'((-0.6 . 0.7) (0.7 . -1.2) (2.6 . 0.3) (0.6 . 0.4)) Slur f8*4/3_( gis, b,_\tweak extra-offset #'(-0 . -0.3) -3 \once \override Beam.positions = #'(0.8 . 0.8) d_\tweak extra-offset #'(0 . -0.2) -4 b, d_\tweak extra-offset #'(0 . 1.6) \open) \bar "||" |
  \once \override Beam.positions = #'(1.4 . 0.9) \shape #'((-0.3 . 0.8) (-0.8 . -0.2) (0.2 . -1.0) (0.6 . 0.1)) Slur f8*4/3_( gis, d_\tweak extra-offset #'(-0 . -0.3) -4 b,_\tweak extra-offset #'(-0 . -0.3) -3 gis, d_\tweak extra-offset #'(0 . 1.4) \open) \bar "||" |
  \shape #'((-0.5 . 1.2) (-1.3 . -0.0) (-1.4 . -1.6) (0.1 . -1.9)) Slur f8*4/3_( gis, d_\tweak extra-offset #'(0 . -0.2) -4 gis, b,_\tweak extra-offset #'(0.1 . 0.6) -3 d_\tweak extra-offset #'(0 . 0.3) \open) \bar "||" |
  \once \override Beam.positions = #'(1.3 . 0.6) \shape #'((-0.1 . -2.3) (-0.4 . -0.8) (-0.1 . -0.3) (-0.3 . -1.7)) Slur f8*4/3_( b,_\tweak extra-offset #'(-0.1 . 0.2) -3 gis, \once \override Beam.positions = #'(0.9 . 0.9) b, d_\tweak extra-offset #'(-0 . -0.2) -4 d_\tweak extra-offset #'(0.1 . 0.8) \open) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.8) \once \override Accidental.extra-offset = #'(-2.12 . 0.00) \shape #'((0.2 . 0.1) (1.0 . -0.5) (1.2 . -0.1) (0.2 . -0.6)) Slur gis,!8*4/3_( d_\tweak extra-offset #'(-0.2 . -0.1) -4 d_\tweak extra-offset #'(0.1 . 3.1) \open \once \override Beam.positions = #'(2.0 . 1.2) gis_4 d_\tweak extra-offset #'(0 . 1.8) \open d_\tweak extra-offset #'(0 . 0.5) -4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.24)) \euterpes-bars "20.21 34.51 50.93 66.35 81.38 96.35 111.77" \euterpes-places "8.91 11.47 13.14 14.92 16.59 18.48 | 23.6 25.33 26.94 28.83 30.78 32.79 | 38.85 41.36 43.53 45.2 47.26 49.21 | 54.05 55.94 58.06 59.78 62.68 64.4 | 69.41 71.31 74.31 76.2 78.1 79.77 | 84.61 86.39 88.23 90.84 92.79 94.74 | 99.92 102.76 104.59 106.43 108.32 109.99"
  \once \override Accidental.extra-offset = #'(-1.95 . 0.00) \shape #'((-0.0 . 0.2) (0.5 . -0.5) (0.5 . -0.4) (0.2 . -1.3)) Slur gis,!8*4/3_( gis_4 d_\tweak extra-offset #'(0.1 . 2.6) \open \once \override Beam.positions = #'(1.4 . 0.9) f d_\tweak extra-offset #'(0.1 . 1.8) \open d_\tweak extra-offset #'(0.1 . 0.6) -4) \bar "||" |
  \once \override Beam.positions = #'(3.1 . 3.1) \shape #'((-0.5 . -0.7) (-2.0 . -1.3) (-0.4 . -2.6) (0.1 . -1.0)) Slur d8*4/3_\tweak extra-offset #'(0.2 . 0.3) \open_( b f d_\tweak extra-offset #'(0.1 . 0.4) \open f b) \bar "||" |
  \once \override Beam.positions = #'(3.8 . 2.8) \shape #'((-0.3 . -1.8) (0.4 . -2.6) (2.6 . -0.0) (0.1 . -1.3)) Slur d'8*4/3_( gis_\tweak extra-offset #'(-0.1 . 0.2) -4 f d f gis_4) \bar "||" |
  \shape #'((0.9 . -0.5) (0.4 . -0.3) (-0.2 . -1.5) (0.1 . -1.5)) Slur d8*4/3_\tweak extra-offset #'(0.1 . 0.3) \open_( f b \stemUp \once \override Beam.positions = #'(3.9 . 3.3) d' gis_\tweak extra-offset #'(-0 . 0.5) -4 b) \bar "||" |
  \stemNeutral \shape #'((-0.2 . 0.2) (0.2 . -0.4) (-1.7 . -1.3) (-0.1 . -1.3)) Slur d8*4/3_( f gis_\tweak extra-offset #'(-0.1 . 1.3) -4 \stemUp \once \override Beam.positions = #'(3.9 . 3.9) d' b d') \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(2.3 . 3.3) \shape #'((-0.5 . -0.1) (0.3 . -0.6) (-1.2 . -1.1) (0.2 . -0.5)) Slur f8*4/3_( d b \once \override Beam.positions = #'(2.7 . 4.0) gis_\tweak extra-offset #'(-0 . 1.2) -4 f d') \bar "||" |
  \once \override Beam.positions = #'(2.3 . 3.2) \shape #'((0.3 . -0.4) (0.2 . -0.2) (-0.9 . -0.2) (-0.0 . -0.0)) Slur f8*4/3_( gis_\tweak extra-offset #'(0.1 . 1.4) -4 b \stemUp \once \override Beam.positions = #'(4.0 . 3.0) d' b gis) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.30)) \euterpes-bars "22.71 40.86 58.17 75.76 93.13 111.66" \euterpes-places "8.46 10.8 14.08 16.09 18.15 20.43 | 27.22 29.22 31.39 33.51 36.85 38.96 | 44.98 46.98 49.1 52.05 54.11 56.16 | 62.18 63.68 67.13 69.08 71.25 73.59 | 79.6 81.77 85 86.89 88.95 91.07 | 97.08 99.3 102.7 105.04 107.1 109.43"
  \stemNeutral \shape #'((-0.1 . 0.2) (0.9 . -0.2) (0.3 . 0.5) (-0.1 . 0.0)) Slur d8*4/3_( f gis_\tweak extra-offset #'(-0.3 . -0.2) -3 \once \override Beam.positions = #'(3.2 . 3.2) f b gis) \bar "||" |
  \shape #'((-0.4 . 1.2) (-0.8 . -0.0) (-0.1 . -1.3) (0.1 . -0.2)) Slur b8*4/3_( f d \once \override Beam.positions = #'(3.2 . 2.2) b \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis_\tweak extra-offset #'(-0.1 . 1) -3 f) \bar "||" |
  \once \override Beam.positions = #'(4.2 . 3.1) \shape #'((-0.2 . 0.2) (-0.5 . -1.4) (-0.6 . -2.0) (0.5 . 0.0)) Slur d'8*4/3_( b f \once \override Beam.positions = #'(2.4 . 3.2) gis_\tweak extra-offset #'(-0.1 . 0.3) -3 f b) \bar "||" |
  \shape #'((-0.4 . 0.7) (-2.5 . 0.4) (-2.2 . -2.9) (-0.1 . 0.5)) Slur d'8*4/3_( f gis_\tweak extra-offset #'(-0 . 0.9) -3 \once \override Beam.positions = #'(3.9 . 3.9) f d' b) \bar "||" |
  \stemUp \once \override Beam.positions = #'(4.1 . 2.9) \shape #'((0.1 . -0.8) (-0.3 . -2.2) (-0.8 . -2.1) (0.1 . -0.1)) Slur d'8*4/3_( b gis_3 \stemNeutral \once \override Beam.positions = #'(2.4 . 3.1) f gis b) \bar "||" |
  \shape #'((-0.0 . 0.2) (-0.2 . -0.0) (0.1 . -0.7) (-0.1 . -0.0)) Slur d8*4/3_( f gis_3 \stemUp \once \override Beam.positions = #'(3.7 . 3.9) b d' b) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.15)) \euterpes-bars "19.93 33.62 49.21 65.02 81.21 96.74 111.49" \euterpes-places "9.02 10.69 12.8 14.58 16.37 18.09 | 22.1 24.05 25.88 27.78 29.61 31.67 | 36.18 38.13 39.91 43.2 45.37 47.2 | 51.77 53.66 55.61 58.73 60.84 62.84 | 69.86 71.58 74.26 76.15 78.1 79.71 | 85.67 87.28 88.89 91.46 93.29 94.96 | 99.36 102.25 104.43 106.32 108.15 109.94"
  \stemNeutral \once \override Accidental.extra-offset = #'(-2.23 . 0.00) \shape #'((-0.1 . 0.1) (0.3 . 0.5) (-0.3 . 1.8) (0.2 . 1.3)) Slur gis'!8*4/3^( b d' f'^\tweak extra-offset #'(-0.1 . -0.8) -4 d' b) \bar "||" |
  \shape #'((0.7 . -0.2) (-0.8 . -1.1) (-0.7 . 0.0) (0.1 . 0.0)) Slur f'8*4/3^\tweak extra-offset #'(-0 . -0.4) -1^( d' b \once \override Beam.positions = #'(-3.3 . -3.2) d' b d') \bar "||" |
  \once \override Beam.positions = #'(-3.1 . -2.2) \shape #'((-0.0 . 0.9) (0.5 . 2.0) (1.0 . 1.1) (0.1 . 0.4)) Slur b8*4/3^( d' f'^\tweak extra-offset #'(-0.1 . -1.1) -1 \once \override Beam.positions = #'(-1.2 . -1.1) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis'^\tweak extra-offset #'(-0.2 . -1) -2 f' gis') \bar "||" |
  \shape #'((0.0 . 1.3) (1.4 . 2.1) (1.1 . 0.7) (0.2 . 0.1)) Slur b8*4/3^( d' f'^\tweak extra-offset #'(0.1 . -1.1) -4 gis'^\tweak extra-offset #'(-0 . -1.1) -2 f'^\tweak extra-offset #'(-0.1 . -1.5) -1 gis') \bar "||" |
  \once \override Beam.positions = #'(-2.1 . -0.9) \shape #'((-0.1 . 0.9) (1.1 . 1.4) (0.3 . 0.4) (0.1 . -0.1)) Slur d'8*4/3^( f' gis'^\tweak extra-offset #'(0.1 . -1.5) -2 f' b' f') \bar "||" |
  \once \override Beam.positions = #'(-2.2 . -1.1) \shape #'((-0.1 . -0.2) (-0.7 . -0.3) (-0.6 . 1.1) (0.1 . 0.2)) Slur d'8*4/3^( f' b' gis'^\tweak extra-offset #'(-0.1 . -1.5) -2 f' gis') \bar "||" |
  \once \override Beam.positions = #'(-2.2 . -1.3) \shape #'((-0.1 . 1.4) (0.2 . 1.2) (-0.0 . 0.5) (-0.1 . -0.2)) Slur d'8*4/3^( gis'^\tweak extra-offset #'(0 . -0.9) -2 f'^\tweak extra-offset #'(-0.1 . -0.2) -1 d' b gis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.60)) \euterpes-bars "18.37 33.12 48.54 63.79 78.71 93.9 111.49" \euterpes-places "6.96 8.79 11.52 13.19 14.97 16.98 | 21.15 22.77 24.66 27.5 29.33 31 | 37.46 39.86 41.69 43.47 45.37 47.09 | 53.6 55.39 57 58.73 60.17 62.07 | 66.02 67.69 70.41 73.03 74.92 76.7 | 81.1 82.99 85.83 88.78 90.62 92.35 | 100.03 102.59 104.48 106.43 108.15 109.88"
  \shape #'((0.1 . 0.5) (0.6 . 1.0) (-0.2 . 0.4) (0.3 . 0.1)) Slur d'8*4/3^( b gis'^\tweak extra-offset #'(-0.1 . -0.2) -2 \once \override Beam.positions = #'(-1.2 . -0.6) f'^1 gis' b') \bar "||" |
  \once \override Beam.positions = #'(-3.1 . -2.1) \shape #'((-0.3 . 1.1) (-1.3 . -1.0) (-0.5 . 1.8) (0.4 . 0.6)) Slur b8*4/3^( d' b' gis'^\tweak extra-offset #'(-0.1 . -1.4) -2 f'^\tweak extra-offset #'(-0.1 . -1.2) -1 d') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -2.2) \shape #'((-0.4 . 1.6) (0.2 . 0.1) (-0.3 . 0.1) (0.4 . 0.8)) Slur b8*4/3^( gis' d' \once \override Beam.positions = #'(-1.1 . -2.1) b' gis' d') \bar "||" |
  \shape #'((-0.3 . 0.0) (0.3 . -0.4) (0.5 . 0.5) (0.1 . 0.1)) Slur a,8*4/3_( c a, \once \override Beam.positions = #'(1.3 . 0.8) fis a, c) \bar "||" |
  \shape #'((0.4 . 0.1) (-0.7 . 0.4) (-1.4 . -1.1) (-0.1 . -0.6)) Slur a,8*4/3_( c dis_\tweak extra-offset #'(-0.1 . -0.4) -1 \once \override Beam.positions = #'(2.0 . 2.0) fis_\tweak extra-offset #'(0.1 . -0.2) -2 dis fis) \bar "||" |
  \shape #'((0.5 . 0.1) (-0.6 . 0.4) (-0.4 . -1.3) (0.1 . -1.2)) Slur a,8*4/3_( c dis_\tweak extra-offset #'(-0.2 . -0.3) -4 \once \override Beam.positions = #'(1.9 . 2.0) fis_\tweak extra-offset #'(-0.1 . -0.3) -2 dis_\tweak extra-offset #'(-0.1 . 0.5) -1 fis) \bar "||" |
  \once \override Beam.positions = #'(1.8 . 1.9) \shape #'((-0.3 . 0.0) (0.5 . -1.0) (0.7 . -0.7) (0.5 . -0.5)) Slur c8*4/3_( fis dis_\tweak extra-offset #'(-0.1 . -0.3) -1 \once \override Beam.positions = #'(2.8 . 2.9) a_\tweak extra-offset #'(-0.1 . 0.2) -4 dis a_\tweak extra-offset #'(0 . 0.6) -4) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.74)) \euterpes-bars "23.43 40.58 58.06 75.98 92.79 111.38" \euterpes-places "10.35 12.36 14.31 17.53 19.7 21.49 | 28.61 30.5 32.17 34.4 36.68 38.57 | 42.97 46.37 48.43 50.54 53.6 55.94 | 60.9 63.01 66.18 69.41 71.58 73.81 | 78.6 80.66 83.05 86 88.84 91.07 | 97.91 99.42 101.53 104.76 106.93 109.16"
  \once \override Beam.positions = #'(1.4 . 2.5) \shape #'((-0.2 . 0.3) (0.7 . -0.0) (-0.4 . -0.2) (0.1 . -0.3)) Slur c8*4/3_( dis a_4 \once \override Beam.positions = #'(2.0 . 2.0) fis dis fis) \bar "||" |
  \once \override Beam.positions = #'(1.9 . 2.0) \shape #'((-0.1 . 0.2) (-0.2 . 0.7) (-1.1 . 0.2) (-0.1 . 0.1)) Slur a,8*4/3_( fis c \once \override Beam.positions = #'(2.4 . 1.3) a_4 fis c) \bar "||" |
  \once \override Beam.positions = #'(1.3 . 2.4) \shape #'((0.2 . 0.3) (1.2 . -0.6) (0.4 . -1.6) (0.2 . -0.4)) Slur a,8*4/3_( fis a_4 \once \override Beam.positions = #'(1.9 . 2.0) fis dis_\tweak extra-offset #'(-0.1 . 0.5) -1 fis) \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.6) \shape #'((-0.2 . 1.0) (-1.3 . 0.2) (-0.3 . -2.2) (-0.3 . -2.2)) Slur c8*4/3_( a, fis \once \override Beam.positions = #'(1.1 . 2.5) dis_\tweak extra-offset #'(-0.1 . 0.9) -1 fis a_4) \bar "||" |
  \once \override Beam.positions = #'(1.0 . 2.6) \shape #'((0.4 . 0.5) (1.4 . 0.0) (0.4 . 0.3) (-0.1 . -0.1)) Slur a,8*4/3_( c a_4 \once \override Beam.positions = #'(1.3 . 0.7) fis dis_\tweak extra-offset #'(-0.1 . -0.5) -1 c) \bar "||" |
  \once \override Beam.positions = #'(1.3 . 0.8) \once \override Accidental.extra-offset = #'(-2.12 . 0.00) \shape #'((-0.3 . 0.4) (-0.1 . 0.3) (-0.3 . 0.6) (-0.1 . 0.8)) Slur fis!8*4/3_( a, c \once \override Beam.positions = #'(0.9 . 0.9) dis_\tweak extra-offset #'(0.1 . -0.2) -4 c dis) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.14)) \euterpes-bars "23.1 42.69 60.78 76.37 93.4 111.66" \euterpes-places "9.35 11.58 13.75 16.98 19.2 21.15 | 28.67 30.67 34.18 36.18 38.41 40.41 | 47.76 49.43 52.71 54.77 56.94 59.23 | 64.18 66.13 68.3 70.3 72.36 74.37 | 79.54 82.77 84.78 87.11 89.12 91.34 | 96.08 99.25 101.64 104.87 107.15 109.49"
  \once \override Beam.positions = #'(1.3 . 0.8) \once \override Accidental.extra-offset = #'(-2.12 . -0.06) \shape #'((-0.3 . 0.7) (0.1 . -0.6) (1.5 . 1.2) (0.0 . 0.4)) Slur fis!8*4/3_( a, c dis_\tweak extra-offset #'(-0.1 . -0.2) -4 c a,) \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.12 . -0.06) \shape #'((-0.3 . 0.7) (0.0 . -1.6) (2.1 . 0.1) (0.4 . -0.4)) Slur fis!8*4/3_( a, \once \override Accidental.extra-offset = #'(-0.22 . 0.00) dis_\tweak extra-offset #'(-0.2 . -0.3) -4 c a, dis_\tweak extra-offset #'(-0.2 . 0.5) -4) \bar "||" |
  \once \override Accidental.extra-offset = #'(-2.12 . -0.06) \shape #'((-0.3 . 0.9) (-0.4 . -0.4) (-0.9 . -0.0) (-0.6 . -0.0)) Slur fis!8*4/3_( a, dis_\tweak extra-offset #'(-0.2 . -0.3) -4 a, c dis_\tweak extra-offset #'(-0.1 . 0.3) -4) \bar "||" |
  \once \override Beam.positions = #'(2.6 . 3.6) \shape #'((0.6 . -1.6) (0.3 . -1.5) (-0.2 . -2.1) (-0.1 . -2.4)) Slur fis8*4/3_2_( a_\tweak extra-offset #'(0 . 1.1) \open c' \once \override Beam.positions = #'(2.9 . 2.9) a_\tweak extra-offset #'(0.2 . 1.1) \open fis_\tweak extra-offset #'(0.2 . 0.3) -2 a_4) \bar "||" |
  \once \override Beam.positions = #'(4.0 . 4.4) \shape #'((-0.2 . -0.0) (-0.0 . -1.3) (0.7 . -1.7) (0.4 . -2.0)) Slur fis8*4/3_( dis'_\tweak extra-offset #'(-0.1 . 2.9) -3 c'_\tweak extra-offset #'(-0.2 . 1.9) -2 \once \override Beam.positions = #'(2.9 . 3.0) a_\tweak extra-offset #'(-0 . 1.1) \open fis_\tweak extra-offset #'(-0 . 0.3) -2 a_4) \bar "||" |
  \stemUp \once \override Beam.positions = #'(3.8 . 3.8) \shape #'((1.4 . -2.6) (1.8 . -1.7) (0.3 . -0.5) (0.1 . 0.1)) Slur a8*4/3_\open_( dis'_\tweak extra-offset #'(-0.2 . 2.9) -3 a_\tweak extra-offset #'(-0.2 . -0.1) -4 \stemNeutral \once \override Beam.positions = #'(2.7 . 2.9) dis_\tweak extra-offset #'(-0.1 . 0.8) -1 a_4 dis) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.61)) \euterpes-bars "22.88 41.97 59.67 76.87 94.41 111.66" \euterpes-places "9.3 12.36 14.75 16.87 18.93 21.21 | 27.72 30.62 32.62 34.73 38.24 40.08 | 46.7 48.65 50.93 53.77 55.89 58 | 64.74 67.41 69.58 71.42 73.31 75.2 | 82.88 84.83 86.5 88.17 90.34 92.35 | 99.08 100.75 102.76 104.81 108.21 109.88"
  \once \override Beam.positions = #'(1.4 . 2.3) \once \override Accidental.extra-offset = #'(-2.17 . -0.11) \shape #'((-0.3 . -0.1) (-0.2 . -0.4) (-0.4 . -0.3) (0.0 . -0.2)) Slur dis!8*4/3_( fis_\tweak extra-offset #'(-0.2 . -0.4) -2 a_4 \once \override Beam.positions = #'(3.6 . 2.7) c' a_4 fis) \bar "||" |
  \once \override Beam.positions = #'(1.5 . 2.5) \once \override Accidental.extra-offset = #'(-1.89 . 0.00) \shape #'((-0.0 . -0.0) (-0.2 . 0.2) (-1.1 . -0.4) (-0.6 . -0.7)) Slur dis!8*4/3_( fis_\tweak extra-offset #'(-0.1 . -0.4) -2 a_4 \stemUp \once \override Beam.positions = #'(4.3 . 4.2) c' dis'_\tweak extra-offset #'(-0.2 . 2.5) -3 a_\open) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(2.4 . 3.7) \once \override Accidental.extra-offset = #'(-2.12 . -0.06) \shape #'((-0.1 . -0.1) (-0.4 . -1.0) (0.3 . -1.8) (0.3 . -2.0)) Slur dis!8*4/3_( a_\tweak extra-offset #'(0.2 . 1.7) \open c' \once \override Beam.positions = #'(2.4 . 3.7) fis_\tweak extra-offset #'(-0 . 0.6) -3 a_\tweak extra-offset #'(0.1 . 0.3) \open c') \bar "||" |
  \once \override Beam.positions = #'(1.3 . 2.3) \once \override Accidental.extra-offset = #'(-2.06 . 0.00) \shape #'((-0.4 . 0.0) (-1.1 . -0.2) (-1.2 . -1.2) (-0.0 . -1.7)) Slur dis!8*4/3_( fis_3 a_\tweak extra-offset #'(-0 . 2.3) \open \once \override Beam.positions = #'(3.7 . 2.9) c' a fis_3) \bar "||" |
  \once \override Beam.positions = #'(3.5 . 3.4) \shape #'((-0.6 . -1.1) (-0.4 . -1.5) (0.8 . -2.0) (0.4 . -0.2)) Slur fis8*4/3_\tweak extra-offset #'(-0.1 . 0.4) -3_( c' a_\tweak extra-offset #'(0.1 . 1.6) \open \once \override Beam.positions = #'(2.6 . 3.8) fis dis_\tweak extra-offset #'(-0.1 . 0.2) -1 c') \bar "||" |
  \once \override Beam.positions = #'(3.3 . 3.4) \once \override Accidental.extra-offset = #'(-2.06 . -0.06) \shape #'((-0.2 . 0.1) (-0.3 . -0.8) (-0.3 . -3.0) (0.4 . -1.6)) Slur dis!8*4/3_( c' a_\tweak extra-offset #'(-0.1 . 1.7) \open \once \override Beam.positions = #'(2.2 . 3.5) dis fis_3 c') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.14)) \euterpes-bars "23.1 41.86 59.89 76.31 94.24 111.66" \euterpes-places "9.35 12.19 14.31 17.65 19.54 21.6 | 28.28 31.17 33.23 36.24 38.19 40.08 | 46.7 49.37 52.38 54.22 56.33 58.17 | 64.4 65.79 68.86 70.58 72.53 74.42 | 81.32 82.83 85.11 87.17 90.29 92.12 | 98.47 101.47 103.7 105.65 107.76 109.88"
  \once \override Beam.positions = #'(2.3 . 3.5) \shape #'((-0.2 . 0.2) (0.5 . -0.4) (-1.1 . -0.6) (-0.3 . -0.2)) Slur dis!8*4/3_( fis_\tweak extra-offset #'(-0 . -0.2) -3 c' \stemUp \once \override Beam.positions = #'(4.0 . 4.0) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) dis'_\tweak extra-offset #'(-0.2 . 2.4) -4 c' dis') \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(1.3 . 2.5) \once \override Accidental.extra-offset = #'(-2.06 . -0.06) \shape #'((-0.1 . -0.0) (0.6 . -0.4) (-0.7 . -0.8) (0.0 . -0.8)) Slur dis!8*4/3_( fis_\tweak extra-offset #'(0 . -0.2) -3 a_\tweak extra-offset #'(-0.1 . 1.6) \open \stemUp \once \override Beam.positions = #'(4.1 . 3.8) dis'_\tweak extra-offset #'(-0.1 . 2.7) -4 a c') \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(2.0 . 3.6) \shape #'((0.1 . 0.0) (0.1 . 0.3) (-0.3 . -0.2) (-0.0 . -0.6)) Slur dis!8*4/3_( fis_3 dis'_\tweak extra-offset #'(-0.1 . 1.8) -4 \once \override Beam.positions = #'(3.5 . 2.6) c' a_\tweak extra-offset #'(0.1 . 1.9) \open fis) \bar "||" |
  \once \override Beam.positions = #'(3.6 . 2.8) \shape #'((-0.7 . 1.0) (-0.7 . -0.7) (-0.1 . 0.0) (-0.8 . -0.5)) Slur c'8*4/3_( dis fis_\tweak extra-offset #'(-0 . -0.3) -3 \once \override Beam.positions = #'(2.9 . 2.9) a_4 fis a_\tweak extra-offset #'(0.1 . 1.3) \open) \bar "||" |
  \once \override Beam.positions = #'(3.5 . 2.9) \shape #'((-0.5 . 0.8) (-0.5 . -1.3) (0.3 . -1.2) (0.0 . -2.2)) Slur c'8*4/3_( dis a_\tweak extra-offset #'(0 . 0.2) -4 \once \override Beam.positions = #'(1.8 . 2.3) dis fis_\tweak extra-offset #'(-0.1 . 0.4) -3 a_4) \bar "||" |
  \once \override Beam.positions = #'(3.5 . 2.5) \shape #'((-0.3 . -1.5) (-0.5 . -2.1) (2.7 . -0.7) (0.7 . -1.4)) Slur c'8*4/3_( fis_\tweak extra-offset #'(-0 . 0.4) -3 dis \once \override Beam.positions = #'(2.7 . 2.8) fis a_\tweak extra-offset #'(-0.1 . 0.8) -4 a_\open) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.92)) \euterpes-bars "22.71 39.8 56.72 75.7 94.13 111.77" \euterpes-places "9.35 11.36 13.14 16.59 18.7 20.93 | 27.83 30.39 32.17 33.95 36.13 38.07 | 44.75 46.7 48.32 50.54 52.88 55.16 | 61.73 65.02 67.35 69.25 71.47 73.75 | 80.43 82.55 84.66 86.78 89.9 92.01 | 98.97 101.14 104.26 106.15 108.21 110.27"
  \once \override Beam.positions = #'(2.9 . 3.0) \shape #'((-0.1 . 0.1) (-1.0 . -0.2) (-0.5 . -1.7) (0.1 . -1.9)) Slur dis!8*4/3_( a_\tweak extra-offset #'(-0.2 . 0.1) -4 a_\tweak extra-offset #'(0.1 . 2.1) \open \stemUp \once \override Beam.positions = #'(3.8 . 3.0) \once \override Accidental.extra-offset = #'(-0.22 . 0.06) dis'_\tweak extra-offset #'(0.1 . 1.8) -3 a_\tweak extra-offset #'(0 . 1.2) \open a_\tweak extra-offset #'(0 . 0.2) -4) \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(4.0 . 4.0) \once \override Accidental.extra-offset = #'(-2.06 . 0.00) \shape #'((0.0 . 0.0) (-0.3 . -0.3) (-0.6 . -1.5) (-0.2 . -2.3)) Slur dis!8*4/3_( dis'_\tweak extra-offset #'(-0 . 1.8) -3 a_\tweak extra-offset #'(0.1 . 1.9) \open \once \override Beam.positions = #'(3.5 . 2.8) c' a_\tweak extra-offset #'(0.1 . 1) \open a_4) \bar "||" |
  \once \override Beam.positions = #'(-3.7 . -2.9) \shape #'((0.3 . 0.4) (1.3 . 0.1) (0.1 . 0.0) (-0.1 . 0.1)) Slur a8*4/3^\tweak extra-offset #'(0.1 . -2.4) \open^( fis' c' \once \override Beam.positions = #'(-3.5 . -2.8) a^\tweak extra-offset #'(0.1 . -2.9) \open c' fis') \bar "||" |
  \once \override Beam.positions = #'(-1.8 . -2.4) \shape #'((1.1 . -0.2) (1.5 . -1.0) (-1.4 . 0.4) (-0.4 . 0.6)) Slur a'8*4/3^\tweak extra-offset #'(0.4 . -0.5) -3^( dis'^\tweak extra-offset #'(-0.1 . -0.3) -4 c' \once \override Beam.positions = #'(-3.5 . -2.7) a^\tweak extra-offset #'(0.1 . -3.4) \open c' dis'^\tweak extra-offset #'(0.2 . -0.6) -4) \bar "||" |
  \once \override Beam.positions = #'(-3.7 . -2.3) \shape #'((0.4 . 1.4) (1.0 . 0.5) (-0.6 . 0.0) (-0.2 . -0.0)) Slur a8*4/3^( c' fis' a' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) dis'^\tweak extra-offset #'(-0 . -0.3) -4 fis') \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -2.4) \shape #'((-0.3 . 0.0) (-1.0 . 0.4) (-0.5 . 0.4) (0.2 . -0.3)) Slur a8*4/3^\tweak extra-offset #'(0.1 . -1.9) \open^( c' dis'^\tweak extra-offset #'(-0 . -0.2) -4 a' fis' a') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.38)) \euterpes-bars "22.54 40.97 58.5 76.2 93.85 111.83" \euterpes-places "9.07 11.08 13.14 16.09 18.37 20.65 | 27.72 30.89 33.29 35.46 37.68 39.47 | 45.48 47.59 50.54 52.77 54.88 56.83 | 63.62 65.13 66.91 68.8 72.47 74.7 | 81.05 82.94 84.66 87.78 90.12 92.18 | 99.03 100.7 104.2 106.04 108.04 110.16"
  \once \override Beam.positions = #'(-3.4 . -3.4) \shape #'((0.3 . 0.9) (0.0 . 0.1) (-0.1 . -0.4) (-0.4 . -0.3)) Slur c'8*4/3^( a^\tweak extra-offset #'(0 . -2.1) \open fis' \once \override Beam.positions = #'(-2.9 . -2.8) dis'^\tweak extra-offset #'(-0.1 . -0.2) -4 c' a') \bar "||" |
  \once \override Beam.positions = #'(-2.4 . -1.9) \shape #'((-0.2 . 0.6) (0.2 . 0.7) (0.8 . 0.4) (0.1 . -0.2)) Slur c'8*4/3^( \once \override Accidental.extra-offset = #'(-0.22 . 0.06) dis'^\tweak extra-offset #'(-0.1 . -1.6) -4 fis' a' fis' dis') \bar "||" |
  \once \override Beam.positions = #'(-3.8 . -2.7) \shape #'((0.3 . 1.3) (1.6 . 2.1) (0.0 . 0.5) (-0.3 . 0.9)) Slur a8*4/3^( c' dis'^\tweak extra-offset #'(0 . -0.9) -3 c' fis' dis'^\tweak extra-offset #'(0.3 . -0.7) -3) \bar "||" |
  \once \override Beam.positions = #'(-2.7 . -3.4) \once \override Accidental.extra-offset = #'(-2.12 . -0.11) \shape #'((-0.0 . 0.0) (0.8 . 0.1) (-0.2 . 0.7) (0.3 . 1.0)) Slur fis'!8*4/3^( c' a^\tweak extra-offset #'(0 . -2.6) \open \once \override Beam.positions = #'(-1.8 . -2.5) fis' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) dis'^\tweak extra-offset #'(0 . -1) -3 c') \bar "||" |
  \once \override Beam.positions = #'(-1.2 . -2.4) \shape #'((-0.5 . -0.3) (-0.4 . -0.8) (-1.4 . 0.1) (-0.1 . -0.1)) Slur a'8*4/3^( fis' c' \once \override Beam.positions = #'(-2.7 . -2.7) dis'^\tweak extra-offset #'(-0.3 . -0.2) -3 c' fis') \bar "||" |
  \once \override Beam.positions = #'(-2.8 . -2.8) \shape #'((-0.3 . -0.1) (0.5 . -0.3) (-0.6 . 0.2) (-0.3 . 0.0)) Slur a'8*4/3^( c' dis'^\tweak extra-offset #'(0 . -0.4) -3 \once \override Beam.positions = #'(-2.4 . -1.3) c' a' fis') \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.70)) \euterpes-bars "21.49 38.24 53.99 70.86 87.61 104.54 111.33" \euterpes-places "9.52 11.24 14.47 16.25 18.09 20.15 | 26.38 28.22 31.17 33.06 34.85 36.57 | 43.14 44.86 46.7 48.59 50.49 52.55 | 59.23 60.9 62.79 64.74 66.8 69.64 | 75.7 78.6 80.55 82.27 84.16 85.89 | 92.74 94.41 97.36 99.19 101.09 102.81 | 108.27"
  \shape #'((-0.2 . -0.4) (1.6 . -0.6) (-1.1 . -0.1) (0.1 . -0.3)) Slur a'8*4/3^( fis' dis'^\tweak extra-offset #'(-0.1 . -0.4) -3 \once \override Beam.positions = #'(-2.4 . -1.5) c' dis' fis') \bar "||" |
  \once \override Beam.positions = #'(-3.6 . -2.8) \shape #'((0.3 . 1.3) (1.0 . 2.0) (1.4 . -0.3) (0.2 . -0.5)) Slur a8*4/3^\tweak extra-offset #'(0.1 . -1.9) \open^( c' dis'^\tweak extra-offset #'(-0 . -0.4) -3 fis' a' fis') \bar "||" |
  \shape #'((-0.4 . 1.2) (0.5 . 2.5) (0.9 . 1.7) (0.6 . 0.3)) Slur c'8*4/3^( fis' a'^\tweak extra-offset #'(0.1 . -0.8) -3 c''^\tweak extra-offset #'(0 . -0.5) -4 a' c'') \bar "||" |
  \shape #'((-0.5 . -0.5) (-0.2 . 2.1) (0.9 . 0.0) (0.4 . -0.7)) Slur c'8*4/3^( c''^\tweak extra-offset #'(-0 . -1.1) -4 a'^\tweak extra-offset #'(0 . -0.3) -3 \once \override Beam.positions = #'(-3.0 . -3.0) fis' c' dis'^3) \bar "||" |
  \once \override Beam.positions = #'(-2.4 . -1.9) \shape #'((-0.0 . -0.3) (0.4 . 2.0) (0.3 . 1.8) (0.1 . 1.1)) Slur c'8*4/3^( dis'^\tweak extra-offset #'(-0.1 . -0.4) -3 c''^\tweak extra-offset #'(0.1 . -0.6) -4 \once \override Beam.positions = #'(-1.2 . -0.5) fis' c'' a'^\tweak extra-offset #'(0.1 . -1) -3) \bar "||" |
  \shape #'((-0.5 . -0.5) (-1.0 . 0.1) (0.1 . 0.3) (0.3 . -0.2)) Slur c'8*4/3^( c''^4 dis'^\tweak extra-offset #'(-0 . -0.2) -3 \once \override Beam.positions = #'(-1.1 . -2.2) fis' c'' dis'^\tweak extra-offset #'(0 . -0.4) -3) \bar "||" |
  c'1 \bar "|." |
  } \new Voice \fixed c' {
  \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \once \override NoteColumn.force-hshift = #-0.91 e1 |
  }
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(0.97 . -0.06) <bes,! e>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(-0.28 . -0.28) <bes, e g>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <cis e>1_\tweak extra-offset #'(-0.1 . -0.4) -4 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.85 \once \override Accidental.extra-offset = #'(-0.06 . -0.23) <bes, e>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.57 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 \once \override Accidental.extra-offset = #'(0.85 . -0.11) <bes,! e>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 <bes, e>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <e g>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.04 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.57 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.6 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.65 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <bes, e>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 e1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 <e cis'!>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <g bes>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) <g bes>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 \once \override Accidental.extra-offset = #'(-0.34 . -0.11) <g bes>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 <e cis'>1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.94 e1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.01 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(0.85 . -0.11) <bes! g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.51 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(-0.34 . -0.06) <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 \once \override Accidental.extra-offset = #'(0.97 . -0.06) <bes! g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.91 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <bes g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.97 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(0.80 . -0.06) <bes! g'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.94 bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.68 \once \override Accidental.extra-offset = #'(0.91 . -0.11) bes1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.04 gis,1_\tweak extra-offset #'(-0.2 . -0.3) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.94 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 \once \override Accidental.extra-offset = #'(0.97 . 0.00) <gis,! f>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <gis, f>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <gis, f>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.98 <gis, f>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.05 <gis, f>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.92 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.86 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.92 \once \override Accidental.extra-offset = #'(-0.22 . 0.17) gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 gis,1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.56 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.05 <b d'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.53 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.53 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.5 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.6 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.76 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.95 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.86 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.76 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.76 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.76 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 <b gis'>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 <d' f'>1^\tweak extra-offset #'(-1.7 . -1.6) -1_\tweak extra-offset #'(-1.6 . 3.7) -3 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 <d' f'>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.95 b1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 <a, fis>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.9 \once \override Accidental.extra-offset = #'(0.04 . -0.06) <c dis>1_\tweak extra-offset #'(-0.15 . 0.9) -1_\tweak extra-offset #'(-0 . -2.04) -3 \bar "||" |
  \once \override NoteColumn.force-hshift = #-2.0 \once \override Accidental.extra-offset = #'(-0.05 . -0.11) <c dis>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <a, fis>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 <a, fis>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 \once \override Accidental.extra-offset = #'(1.00 . -0.06) <a, fis!>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 \once \override Accidental.extra-offset = #'(1.00 . -0.06) <a, fis!>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.05 <a, fis>1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  s1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.02 dis1_\tweak extra-offset #'(-0.4 . -0.2) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.89 dis1_\tweak extra-offset #'(-0.4 . -0.6) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.92 dis1_\tweak extra-offset #'(-0.5 . -0.5) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.96 dis1_\tweak extra-offset #'(-0.3 . -0.5) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.64 \once \override Accidental.extra-offset = #'(0.89 . 0.00) dis1_\tweak extra-offset #'(-0.4 . -0.3) -1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.95 dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.05 \once \override Accidental.extra-offset = #'(1.11 . -0.06) <dis! c'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 \once \override Accidental.extra-offset = #'(-2.2 . -0.1) dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.89 dis1_\tweak extra-offset #'(-0.9 . -3.9) -3 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <dis c'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.63 dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 \once \override Accidental.extra-offset = #'(-2.2 . -0.1) dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 dis1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.92 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.89 <fis' a'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.72 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.86 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.66 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.66 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.92 <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-1.06 <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.96 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.89 fis'1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.95 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <c' fis'>1 \bar "||" |
  \once \override NoteColumn.force-hshift = #-0.99 <c' fis'>1 \bar "||" |
  s1 \bar "|." |
  } >>
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 202.70\mm \context { \Score \omit BarNumber } }
}
