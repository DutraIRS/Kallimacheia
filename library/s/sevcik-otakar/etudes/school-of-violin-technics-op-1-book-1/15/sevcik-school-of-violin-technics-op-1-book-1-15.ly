\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 15 (G. Schirmer, 1905), page 20 of the scan.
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
  left-margin = 16.95\mm
  right-margin = 12.74\mm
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
  \translate #'(54.19 . -9.16) \fontsize #3.32 "15."
  \translate #'(21.17 . -12.90) \fontsize #1.87 "Oktaven."
  \translate #'(79.96 . -12.90) \fontsize #1.41 "Octaves."
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.64)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.54)) \euterpes-bars "32.79 59.94 84.44 110.73" \euterpes-places "10.07 12.66 15.7 18.41 21.28 24.33 27.09 29.74 | 35.55 38.66 42.57 46.42 49.47 52.35 54.88 57.47 | 62.93 65.81 68.45 70.81 73.57 76.28 78.98 81.63 | 87.15 90.54 93.65 97.27 100.15 102.85 105.5 107.97"
  \clef treble \time 4/4 \once \override Beam.positions = #'(3.7 . 4.1) c8 c' d^\tweak extra-offset #'(0.2 . 0.1) \open d' e e'^\tweak extra-offset #'(0.3 . -0.1) -4 c c' |
  \once \override Beam.positions = #'(2.8 . 2.8) a,8 a^\tweak extra-offset #'(0.4 . -0.3) -4 \once \override Accidental.extra-offset = #'(-0.23 . -0.34) gis,^\tweak extra-offset #'(0.3 . -0.2) -1 gis^\tweak extra-offset #'(0.4 . -0.3) -3 b,^\tweak extra-offset #'(-0.1 . -1) -2 b a, a \bar "||" |
  \once \override Beam.positions = #'(-4.6 . -4.1) f8 f' g g' \once \override Beam.positions = #'(-4.4 . -4.5) a^\tweak extra-offset #'(0.1 . -1.1) \open a' f f' |
  \once \override Beam.positions = #'(3.9 . 3.9) d8^\open d' cis cis' \once \override Beam.positions = #'(4.5 . 4.6) e e'^\tweak extra-offset #'(0 . -0.4) -4 d^\tweak extra-offset #'(0.3 . 0.1) \open d' \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.95)) \euterpes-bars "31.58 58.73 85.31 110.73" \euterpes-places "7.48 11.62 14.55 17.26 20.36 23.24 26 28.82 | 33.88 37.28 40.78 44.64 47.69 50.51 53.15 56.2 | 62.01 65.86 69.26 72.19 75.18 77.66 80.42 82.95 | 87.84 90.71 94.34 97.56 100.38 103.08 105.61 108.26"
  \once \override Beam.positions = #'(3.1 . 3.7) \once \override Accidental.extra-offset = #'(-0.23 . -0.29) bes,8 \once \override Accidental.extra-offset = #'(-0.35 . -0.11) bes c c' \once \override Beam.positions = #'(4.0 . 4.0) d_\tweak extra-offset #'(0.1 . -0.3) \open d' bes, bes |
  \once \override Beam.positions = #'(-4.2 . -4.3) g8 g' fis fis' \once \override Beam.positions = #'(-3.8 . -3.8) a^\tweak extra-offset #'(-0.1 . -0.9) \open a' g g' \bar "||" |
  \once \override Beam.positions = #'(-4.6 . -4.0) \once \override Accidental.extra-offset = #'(-0.29 . -0.11) es8 \once \override Accidental.extra-offset = #'(-0.23 . 0.06) es' f f' \once \override Beam.positions = #'(-4.1 . -4.1) g g' es es' |
  \once \override Beam.positions = #'(3.6 . 3.8) c8 c' b,! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) b! \once \override Beam.positions = #'(3.9 . 3.8) d_\tweak extra-offset #'(0.1 . -0.5) \open d' c c' \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.80)) \euterpes-bars "30.95 55.74 82.89 110.62" \euterpes-places "7.19 10.93 14.44 17.89 20.71 23.18 25.71 28.3 | 34.05 36.99 40.09 42.86 45.44 48.15 50.68 53.15 | 59.42 62.87 66.5 69.66 72.54 75.3 77.77 80.59 | 86.34 90.54 94.45 97.67 100.78 103.2 105.79 108.32"
  \once \override Beam.positions = #'(2.8 . 3.3) \once \override Accidental.extra-offset = #'(-0.35 . -0.17) as,8 \once \override Accidental.extra-offset = #'(-0.23 . -0.11) as bes, \once \override Accidental.extra-offset = #'(-0.29 . -0.06) bes \once \override Beam.positions = #'(3.6 . 3.7) c c' as, as |
  f8 f' e! e'!^4 \once \override Beam.positions = #'(-4.4 . -4.4) g g' f f' \bar "||" |
  \once \override Beam.positions = #'(3.7 . 4.4) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) des8 des' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) es es' \once \override Beam.positions = #'(4.1 . 4.3) f f' des des' |
  \once \override Beam.positions = #'(3.2 . 3.2) \once \override Accidental.extra-offset = #'(-0.29 . -0.17) bes,8 \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes a,! a!_4 \once \override Beam.positions = #'(3.6 . 3.6) c c' bes, bes \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.67)) \euterpes-bars "31.81 57.47 84.79 110.79" \euterpes-places "7.48 10.7 14.21 17.77 21.23 24.62 27.32 29.68 | 34.69 38.43 41.59 45.16 47.69 50.28 52.63 55.28 | 60.8 64.25 67.82 71.27 74.61 78.29 80.53 82.6 | 87.61 90.94 93.99 97.21 100.55 103.77 106.3 108.78"
  \once \override Beam.positions = #'(-3.8 . -3.3) \once \override Accidental.extra-offset = #'(-0.29 . -0.06) ges8 ges' \once \override Accidental.extra-offset = #'(-0.35 . 0.06) as \once \override Accidental.extra-offset = #'(-0.29 . 0.00) as' bes bes' ges ges' |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) es8 es' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d!_\tweak extra-offset #'(0 . -0.4) \open \once \override Accidental.extra-offset = #'(-0.35 . -0.06) d'! \stemUp \once \override Beam.positions = #'(4.3 . 4.5) f f' es es' \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(3.1 . 3.8) \once \override Accidental.extra-offset = #'(-0.29 . -0.11) b,!8 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b! \once \override Accidental.extra-offset = #'(-0.40 . -0.23) cis cis' \once \override Beam.positions = #'(4.2 . 4.1) dis_\tweak extra-offset #'(-0.1 . -0.2) -4 \once \override Accidental.extra-offset = #'(-0.29 . 0.00) dis' b, b |
  gis8 gis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fisis^\tweak extra-offset #'(0 . -2.4) -2 fisis'^1 \once \override Beam.positions = #'(-3.8 . -3.9) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) ais^\tweak extra-offset #'(-0 . -1.5) -4 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) ais' gis gis' \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.50)) \euterpes-bars "30.95 58.04 84.04 110.56" \euterpes-places "7.25 9.89 13 16.39 19.73 23.01 25.66 28.42 | 33.77 36.99 40.67 44.29 48.03 51.31 53.67 55.86 | 60.86 63.28 66.5 70.01 73.63 77.08 79.32 81.63 | 87.09 90.37 93.71 96.75 100.32 103.71 106.25 108.6"
  \once \override Beam.positions = #'(-4.7 . -4.0) e8 e'^\tweak extra-offset #'(-0.1 . -0.2) -4 fis fis' gis gis' e e'^\tweak extra-offset #'(-0.3 . -0.2) -4 |
  \once \override Beam.positions = #'(3.7 . 3.7) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) cis8 cis' \once \override Accidental.extra-offset = #'(-0.12 . -0.29) bis, bis \once \override Beam.positions = #'(3.8 . 3.8) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis_\tweak extra-offset #'(-0.2 . -0.4) -4 dis' cis cis' \bar "||" |
  \once \override Beam.positions = #'(2.9 . 3.2) a,8 a_4 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b,! b! \once \override Beam.positions = #'(3.5 . 3.6) \once \override Accidental.extra-offset = #'(-0.23 . -0.23) cis cis' a, a_4 |
  fis8 fis' eis eis'^\tweak extra-offset #'(-0 . -0.3) -4 \once \override Beam.positions = #'(-4.2 . -4.1) gis gis' fis fis' \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.86)) \euterpes-bars "31.47 58.16 83.52 110.27" \euterpes-places "7.13 9.84 13.4 16.8 20.42 24.27 26.75 29.28 | 34 37.28 40.27 43.66 47.23 50.85 53.27 55.74 | 61.38 63.91 67.53 70.64 73.63 76.16 78.29 80.88 | 86.29 88.93 92.38 96.01 99.57 103.02 105.56 108.14"
  \once \override Beam.positions = #'(3.5 . 4.2) d8_\tweak extra-offset #'(0.1 . -0.2) \open d' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) e! \once \override Accidental.extra-offset = #'(-0.35 . 0.00) e'!_\tweak extra-offset #'(-0.2 . 1.8) -4 fis fis' d_\tweak extra-offset #'(0.1 . -0.5) \open d' |
  \once \override Beam.positions = #'(3.2 . 3.2) b,8 b \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais, ais_4 \once \override Beam.positions = #'(3.6 . 3.7) \once \override Accidental.extra-offset = #'(-0.29 . -0.12) cis cis' b,_\tweak extra-offset #'(1.1 . -2.1) -1 b \bar "||" |
  \once \override Beam.positions = #'(-4.1 . -3.8) g8 g' \once \override Accidental.extra-offset = #'(-0.23 . -0.12) <f' a!>^\tweak extra-offset #'(-0.2 . -1.4) \open \once \override Accidental.extra-offset = #'(-0.23 . 0.23) a'! \once \override Beam.positions = #'(-3.8 . -3.9) b b' g g' |
  \once \override Beam.positions = #'(4.1 . 4.2) e8 e'_\tweak extra-offset #'(-0 . 1.9) -4 \once \override Accidental.extra-offset = #'(-0.23 . -0.12) dis_\tweak extra-offset #'(-0.2 . -0.3) -1 dis'_\tweak extra-offset #'(-0 . 1.8) -3 \stemUp \once \override Beam.positions = #'(4.3 . 4.3) fis fis' e e'_\tweak extra-offset #'(0 . 1.8) -4 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
