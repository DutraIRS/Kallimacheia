\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 17 (G. Schirmer, 1905), page 21 of the scan.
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
  left-margin = 16.70\mm
  right-margin = 7.01\mm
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
  \translate #'(53.92 . -8.52) \fontsize #2.75 "17."
  \translate #'(20.54 . -10.95) \fontsize #1.89 "Dreiklang."
  \translate #'(76.89 . -11.18) \fontsize #1.63 \override #'(line-width . 15.62) \justify-line { "Tonic" "Triads." }
  \translate #'(55.51 . -9.62) \override #'(thickness . 1.9) \draw-line #'(0 . -1.33)
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.76)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.44)) \euterpes-bars "49.39" \euterpes-places "9.6 12.9 16.2 19.57 22.86 26.09 29.5 32.98 36.2 39.53 42.94 46.2"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((0.3 . 0.2) (1.7 . -0.3) (0.8 . 0.6) (0.1 . -0.2)) Slur <g, e>8^\tweak extra-offset #'(0.4 . 0.2) \tenuto_( <c e>^\tweak extra-offset #'(0.2 . 0.3) \tenuto <e c'>^\tweak extra-offset #'(0.3 . 0.4) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.9 . 5.3) <g c'>^\tweak extra-offset #'(0.3 . 0.2) \tenuto <g e'>^\tweak extra-offset #'(0.4 . 0.2) \tenuto <e' g'>^\tweak extra-offset #'(0.4 . 0.3) \tenuto) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral \once \override Beam.positions = #'(1.9 . 3.5) \shape #'((-0.4 . 0.1) (1.2 . -0.6) (2.1 . 1.9) (0.3 . -0.2)) Slur <g, e>^\tweak extra-offset #'(0.3 . 0.2) \tenuto_( <c e>^\tweak extra-offset #'(0.2 . 0.2) \tenuto <e c'>^\tweak extra-offset #'(0.2 . 0.2) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.9 . 5.2) <g c'>^\tweak extra-offset #'(0.4 . 0.2) \tenuto <g e'>^\tweak extra-offset #'(0.4 . 0.2) \tenuto <e' g'>^\tweak extra-offset #'(0.3 . 0.3) \tenuto) } \bar "||" |
  }
  \layout { indent = 62.83\mm short-indent = 62.83\mm line-width = 204.89\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.61)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
<< {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.24)) \euterpes-bars "19.67 31.2 45.01 57.27 70.35 83.42 97.48 110.85" \euterpes-places "10.04 13.42 16.69 | 21.81 25.46 28.75 | 35.03 38.1 41.45 | 47.32 50.74 54.09 | 59.88 63.35 66.73 | 72.95 76.37 79.9 | 86.84 90.42 93.95 | 100.17 103.7 107.29"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(0.3 . 0) \time 3/4 \repeat volta 2 { \shape #'((-0.0 . 0.1) (-0.1 . 0.0) (-0.3 . -0.5) (0.1 . -0.4)) Slur <g, e>4^\tweak extra-offset #'(0.2 . 0) \tenuto_( <e c>^\tweak extra-offset #'(0.4 . 0.4) \tenuto <e c'>^\tweak extra-offset #'(0.6 . 0) \tenuto) |
  \shape #'((-0.7 . -0.1) (-0.2 . 0.0) (-0.7 . 0.0) (-0.2 . 0.1)) Slur <g c'>4^\tweak extra-offset #'(0.3 . 0.1) \tenuto_( <g e'>^\tweak extra-offset #'(-0.1 . 0.3) -4^\tweak extra-offset #'(-0 . 0.5) \tenuto <g' e'>_\tweak extra-offset #'(0.3 . 0.7) -4^\tweak extra-offset #'(0.1 . 0.5) \tenuto) |
  }
  \shape #'((-0.3 . -0.0) (-0.0 . -0.0) (-0.1 . 0.1) (0.1 . 0.1)) Slur <e a,>4_( <e c> <c a>^\tweak extra-offset #'(-0.2 . -0.3) -4) |
  \shape #'((-0.4 . -0.8) (0.6 . -0.2) (-0.5 . -0.1) (0.1 . 0.6)) Slur <c' a>4_( <e' c'>^\tweak extra-offset #'(-0.1 . 0.3) \open <e' a'>) \bar "||" |
  \shape #'((0.4 . -0.4) (0.6 . -0.2) (0.2 . 0.1) (0.2 . 0.2)) Slur <f a,>4_( <f c> <c a>^\tweak extra-offset #'(-0.2 . -0.3) -4) |
  \shape #'((0.2 . 0.6) (0.1 . 0.2) (0.1 . 0.0) (-0.0 . -0.3)) Slur <c' a>4_\tweak extra-offset #'(0.1 . -0.2) -4^( <f' c'> <c' a'>) \bar "||" |
  \shape #'((0.4 . -0.2) (0.2 . 0.2) (-1.0 . -1.1) (-0.2 . -1.0)) Slur <f a,>4_( <f d>_\tweak extra-offset #'(-0 . -0.3) -4 <f a>^\tweak extra-offset #'(-0.1 . -0.5) \open) |
  \stemDown \shape #'((0.5 . 0.1) (0.4 . -0.1) (0.3 . -0.5) (-0.1 . -0.1)) Slur <f d'>4^( \stemNeutral <d' a>_\tweak extra-offset #'(0.2 . -0.2) -4 <f' d'>) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.83)) \euterpes-bars "18.98 31.93 44.95 58.03 71.68 84.47 97.37 110.79" \euterpes-places "8.04 10.98 15.77 | 21.98 25.28 28.64 | 35.17 38.33 41.57 | 47.61 51.58 54.79 | 61.44 65.17 68.61 | 74.28 78.16 81.46 | 87.85 91.12 94.42 | 99.91 104.22 107.4"
  \once \override Accidental.extra-offset = #'(-0.29 . -0.29) \shape #'((0.3 . -1.0) (0.4 . -0.9) (-1.5 . -1.6) (-0.4 . -1.7)) Slur <d bes,>4^\tweak extra-offset #'(-0.2 . -2) \open_( \once \override Stem.direction = #UP d^\tweak extra-offset #'(0 . -2.1) \open_\tweak extra-offset #'(1.8 . -1.2) -4 <f d>_4) |
  \shape #'((-0.4 . -0.2) (0.2 . -0.4) (-0.2 . -0.3) (0.2 . -0.4)) Slur <f bes>4^( <f d'> <f' d'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.29 . -0.23) \shape #'((0.2 . -0.1) (0.1 . -0.1) (-0.9 . -0.3) (-0.5 . -0.4)) Slur <d bes,>4^\tweak extra-offset #'(-0 . -0.8) \open_( <g bes,> <g d>_\tweak extra-offset #'(-0 . 0.3) -4) |
  \shape #'((-0.3 . -0.3) (0.2 . -0.1) (0.1 . 0.3) (0.0 . 0.4)) Slur <g bes>4_( <g' bes> <g' d'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.46 . -0.06) \shape #'((0.0 . -0.1) (0.2 . 0.2) (-0.3 . 0.0) (-0.3 . 0.0)) Slur <g, es>4_( \once \override Accidental.extra-offset = #'(-0.29 . -0.35) <es bes,> <g bes,>) |
  \shape #'((-0.2 . 0.2) (0.2 . 0.5) (-0.4 . 0.3) (0.1 . 0.7)) Slur <g bes>4_( <g es'> <g' es'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.1 . -0.1) (-0.2 . 0.1) (-0.5 . -0.5) (-0.2 . -0.3)) Slur <g, es>4_( <es c> <es c'>) |
  \shape #'((-0.3 . 0.1) (0.1 . 0.3) (-0.7 . 0.1) (-0.2 . 0.4)) Slur <g c'>4_( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <g es'> <g' es'>) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.11)) \euterpes-bars "18.74 32.34 45.3 57.85 71.62 85.16 98.41 111.02" \euterpes-places "8.16 11.19 15.45 | 22.04 25.98 29.79 | 35.67 38.91 42.7 | 48.19 51.2 55.19 | 60.98 64.91 68.73 | 75.32 78.33 82.38 | 88.11 91.67 95.49 | 101.36 104.6 108.01"
  \shape #'((0.4 . -0.2) (0.5 . 0.1) (-0.6 . -0.3) (-0.1 . -0.2)) Slur <\tweak Accidental.extra-offset #'(-0.35 . -0.06) es \tweak Accidental.extra-offset #'(0.23 . -0.29) as,>4_( <es c> \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <c as>) |
  \once \override Accidental.extra-offset = #'(-0.35 . -0.06) \shape #'((0.1 . 0.1) (0.2 . -0.0) (-0.0 . -0.4) (0.2 . -0.6)) Slur <es c'>4_( <es' es> <es' as'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.40 . -0.12) \shape #'((0.0 . -0.1) (0.2 . -0.0) (-0.2 . 0.2) (-0.2 . 0.0)) Slur <f as,>4_( <f c> \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <c as>) |
  \shape #'((-0.3 . -1.0) (-0.9 . -0.5) (0.1 . -0.7) (0.1 . -0.2)) Slur <c' as>4_( <f' c'> \once \override Accidental.extra-offset = #'(-0.35 . -0.06) <c' as'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.12) \shape #'((0.8 . 0.3) (-0.0 . 0.8) (-1.0 . -0.6) (-0.3 . -0.3)) Slur <f as,>4_( <f des> <f des'>) |
  \shape #'((0.1 . 0.5) (0.3 . 0.6) (-0.1 . -0.1) (-0.1 . 0.2)) Slur <des' \tweak Accidental.extra-offset #'(0.35 . 0.00) as>4^( <f' des'> \once \override Accidental.extra-offset = #'(-0.35 . 0.06) <des' as'>) \bar "||" |
  \shape #'((0.5 . 0.1) (0.4 . 0.2) (-0.3 . -0.1) (-0.1 . -0.3)) Slur <f bes,>4_( <f des> <f bes>) |
  \stemDown \shape #'((-0.2 . 0.9) (-0.7 . 0.3) (-0.0 . 0.4) (-0.1 . 0.0)) Slur <f des'>4^( \stemNeutral <f' des'> \once \override Accidental.extra-offset = #'(-0.12 . 0.23) <des' bes'>) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.34)) \euterpes-bars "19.15 32.8 47.32 61.15 74.17 87.47 98.93 111.02" \euterpes-places "8.13 12.24 16.2 | 22.68 26.44 29.91 | 37.14 40.87 44.69 | 50.56 54.79 58.37 | 65.17 68.9 71.94 | 77.64 81.23 84.87 | 90.63 93.78 96.59 | 101.59 105 108.39"
  \shape #'((0.5 . 0.1) (0.4 . 0.3) (-0.4 . -0.0) (-0.1 . -0.1)) Slur <\tweak Accidental.extra-offset #'(-0.29 . 0.00) ges \tweak Accidental.extra-offset #'(0.69 . -0.23) bes,>4_( \once \override Accidental.extra-offset = #'(-0.29 . -0.06) <ges des> \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <ges bes>) |
  \shape #'((0.4 . 0.4) (0.9 . 0.3) (-0.2 . -0.1) (-0.1 . 0.3)) Slur <\tweak Accidental.extra-offset #'(-0.23 . 0.00) ges' \tweak Accidental.extra-offset #'(0.58 . -0.06) bes>4^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <ges' des'> <des' bes'>) \bar "||" |
  \shape #'((0.2 . -0.2) (0.3 . 0.3) (-0.7 . -0.5) (0.1 . -0.0)) Slur <\tweak Accidental.extra-offset #'(-0.23 . -0.06) es \tweak Accidental.extra-offset #'(0.23 . -0.29) bes,>4_( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <ges bes,> \once \override Accidental.extra-offset = #'(-0.29 . 0.00) <ges bes>) |
  \shape #'((0.5 . 1.0) (1.3 . 1.3) (1.2 . -0.1) (0.1 . 0.4)) Slur <\tweak Accidental.extra-offset #'(0.58 . -0.06) ges es'>4^( <ges' \tweak Accidental.extra-offset #'(0.64 . -0.06) bes> \once \override Accidental.extra-offset = #'(-0.29 . 0.29) <bes' bes>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.32 . -0.15) \shape #'((0.6 . -0.2) (0.6 . -0.3) (0.4 . -0.3) (-0.1 . -0.2)) Slur <dis b,!>4^\tweak extra-offset #'(-0.3 . -2.2) -1_2_( \once \override Accidental.extra-offset = #'(-0.29 . 0.00) <fis b,> <fis dis>_\tweak extra-offset #'(-0.1 . 0.3) -4) |
  \shape #'((-0.1 . -0.3) (-0.4 . -0.6) (0.3 . -1.3) (0.6 . -1.5)) Slur <fis b!>4_( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <fis dis'> \once \override Accidental.extra-offset = #'(-0.29 . -0.06) <fis' dis'>) \bar "||" |
  \shape #'((0.0 . -0.3) (0.1 . -0.1) (-0.2 . -0.1) (-0.2 . -0.3)) Slur <dis b,>4^\tweak extra-offset #'(-0.5 . -2.3) -1_( <gis b,> <gis dis>_4) |
  \shape #'((0.0 . -0.1) (0.5 . 0.1) (0.5 . 0.4) (0.5 . 0.4)) Slur <gis b>4_( <gis' b> <gis' dis'>) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.27)) \euterpes-bars "18.17 31.93 45.36 58.2 71.56 83.66 97.25 111.08" \euterpes-places "8.13 12.12 14.96 | 20.83 24.04 28.93 | 35.17 38.85 42.64 | 48.05 51 55.05 | 61.7 64.97 68.73 | 74.4 77.29 80.36 | 87.1 90.74 93.92 | 100.52 104.43 107.46"
  \shape #'((0.0 . -0.5) (0.0 . -0.1) (-0.9 . -1.0) (-0.1 . -0.8)) Slur <e b,>4_( \once \override Accidental.extra-offset = #'(-0.35 . 0.00) <gis b,> <gis b>) |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((0.5 . -1.5) (0.4 . -1.4) (-0.8 . -2.9) (0.0 . -3.1)) Slur <gis e'>4_( \stemUp \once \override Stem.direction = #UP e'^\tweak extra-offset #'(-0.1 . -0.3) \open_\tweak extra-offset #'(1.6 . 0.4) -4 \stemNeutral \once \override Accidental.extra-offset = #'(-0.35 . 0.06) <gis' e'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.29 . -0.23) \shape #'((0.5 . 0.2) (-0.6 . 0.6) (-0.9 . -0.6) (-0.2 . -0.4)) Slur <e cis>4_( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <e cis'> \once \override Accidental.extra-offset = #'(-0.35 . -0.06) <gis cis'>) |
  \shape #'((0.0 . 0.3) (0.1 . 0.2) (-0.3 . -0.2) (-0.1 . -0.5)) Slur <gis e'>4_( \stemDown <e' e> \stemNeutral <gis' e'>) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.35 . -0.17) \shape #'((0.0 . -0.0) (-0.6 . 0.3) (-1.1 . -0.8) (-0.3 . -0.4)) Slur <e cis>4_( <cis a> \stemUp <cis' a>) |
  \stemNeutral \shape #'((-0.5 . 0.4) (0.8 . 0.9) (-0.2 . -0.2) (-0.1 . 0.4)) Slur <e' cis'>4^( <cis' a'> <e' a'>) \bar "||" |
  \shape #'((-0.1 . -0.2) (0.1 . 0.1) (-0.2 . -0.1) (-0.2 . 0.0)) Slur <fis a,>4_( \once \override Accidental.extra-offset = #'(-0.17 . -0.23) <fis cis> <cis a>) |
  \shape #'((0.3 . 0.4) (0.2 . 0.3) (0.2 . -0.1) (0.1 . -0.1)) Slur <cis' a>4^( <fis' cis'> <cis' a'>) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.27)) \euterpes-bars "19.03 32.86 46.69 60.4 73.07 85.33 98.18 110.44" \euterpes-places "8.04 11.78 15.18 | 21.38 26.03 29.54 | 36.3 39.76 43.3 | 49.64 54.05 57.32 | 63.43 66.61 70.18 | 75.3 78.55 82.12 | 88.21 91.67 95.21 | 100.37 103.97 107.62"
  \shape #'((-0.2 . 0.1) (-0.8 . 0.4) (-1.1 . -0.8) (-0.1 . -0.2)) Slur <fis a,>4_( <fis d> <fis d'>) |
  \shape #'((0.5 . 0.4) (0.6 . 0.5) (0.4 . -0.1) (-0.2 . -0.0)) Slur <d' a>4^( <fis' d'> <d' a'>) \bar "||" |
  \shape #'((-0.2 . -0.2) (-0.6 . 0.2) (-0.8 . -0.8) (0.1 . -0.1)) Slur <fis b,>4_( <fis d> <fis b>) |
  \stemDown \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((0.0 . 0.2) (1.0 . 0.7) (0.4 . -0.4) (-0.1 . -0.1)) Slur <fis d'>4^( \stemNeutral \once \override Accidental.extra-offset = #'(-0.35 . 0.06) <fis' d'> <d' b'>) \bar "||" |
  \shape #'((0.1 . -0.1) (-0.0 . 0.2) (-0.9 . -0.8) (-0.1 . -0.4)) Slur <g b,>4_( <g d> <g b>) |
  \shape #'((0.0 . -0.1) (0.7 . 0.5) (1.0 . -0.3) (0.2 . 0.2)) Slur <g' b>4^( <g' d'> <d' b'>) \bar "||" |
  \shape #'((0.3 . -0.2) (0.3 . 0.0) (-0.3 . -0.1) (-0.1 . 0.0)) Slur <e b,>4_( <g b,> <g b>) |
  \shape #'((0.1 . 0.2) (0.3 . 0.3) (-0.2 . -0.3) (-0.2 . -0.2)) Slur <g e'>4^( <g' e'> <b' b>) \bar "|." |
  } \new Voice \fixed c' {
  s1*3/4 | % 1.1
  s1*3/4 | % 1.2
  s1*3/4 | % 1.3
  s1*3/4 | % 1.4
  s1*3/4 | % 1.5
  s1*3/4 | % 1.6
  s1*3/4 | % 1.7
  s1*3/4 | % 1.8
  s4 \stemDown \once \override NoteColumn.force-hshift = #1.15 d4 s4 | % 2.1
  s1*3/4 | % 2.2
  s1*3/4 | % 2.3
  s1*3/4 | % 2.4
  s1*3/4 | % 2.5
  s1*3/4 | % 2.6
  s1*3/4 | % 2.7
  s1*3/4 | % 2.8
  s1*3/4 | % 3.1
  s1*3/4 | % 3.2
  s1*3/4 | % 3.3
  s1*3/4 | % 3.4
  s1*3/4 | % 3.5
  s1*3/4 | % 3.6
  s1*3/4 | % 3.7
  s1*3/4 | % 3.8
  s1*3/4 | % 4.1
  s1*3/4 | % 4.2
  s1*3/4 | % 4.3
  s1*3/4 | % 4.4
  s1*3/4 | % 4.5
  s1*3/4 | % 4.6
  s1*3/4 | % 4.7
  s1*3/4 | % 4.8
  s1*3/4 | % 5.1
  s4 \stemDown \once \override NoteColumn.force-hshift = #1.15 e'4 s4 | % 5.2
  s1*3/4 | % 5.3
  s1*3/4 | % 5.4
  s1*3/4 | % 5.5
  s1*3/4 | % 5.6
  s1*3/4 | % 5.7
  s1*3/4 | % 5.8
  s1*3/4 | % 6.1
  s1*3/4 | % 6.2
  s1*3/4 | % 6.3
  s1*3/4 | % 6.4
  s1*3/4 | % 6.5
  s1*3/4 | % 6.6
  s1*3/4 | % 6.7
  s1*3/4 | % 6.8
  } >>
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 199.42\mm \context { \Score \omit BarNumber } }
}
