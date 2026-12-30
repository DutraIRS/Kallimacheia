\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 17 of this edition (Jul. Heinr. Zimmermann, 1898), page 12 of the scan.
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
  paper-width = 241.30\mm
  paper-height = 320.00\mm
  left-margin = 14.40\mm
  right-margin = 10.19\mm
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
  \translate #'(44.88 . -11.79) \fontsize #3.33 \concat { \bold "As-dur." }
  \translate #'(58.99 . -11.79) \fontsize #1.04 \concat { \bold "(La" \hspace #0.2 \fontsize #-1 \raise #0.6 \flat \hspace #0.2 \bold "-majeur.)" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.53)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.97)
  \override Staff.KeySignature.padding = #0.2
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.11)) \euterpes-bars "120.26" \euterpes-places "11.49 18.83 24.4 31 37.32 43.12 49.49 55.47 61.61 67.53 73.21 79.47 85.28 91.59 97.34 103.31 109.22 114.91"
  \clef treble \key aes \major \once \omit Staff.TimeSignature \time 18/1 as1^\tweak extra-offset #'(-9.91 . -0.18) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten."
  % facsimile only: begin
  ^\tweak extra-offset #'(-10.65 . 4.70) -\markup \fontsize #0.0 \bold "14"
  % facsimile only: end
  _\tweak font-size #4.2 -\tweak extra-offset #'(0.77 . 0.91) \espressivo^\tweak extra-offset #'(0.91 . -0.11) \fermata c'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 1.87) \espressivo^\tweak extra-offset #'(-0.28 . -0.11) \fermata es'1_\tweak font-size #4.2 -\tweak extra-offset #'(0.26 . 2.84) \espressivo^\tweak extra-offset #'(0.17 . -0.11) \fermata as'1_\tweak extra-offset #'(-0.18 . 0.42) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.28 . -0.03) \fermata c''1^\tweak extra-offset #'(-0.17 . 0.00) \fermata ees''1^\tweak extra-offset #'(-0.23 . 0.09) \fermata as''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata g''1^\tweak extra-offset #'(-0.17 . 0.03) \fermata ees''1^\tweak extra-offset #'(-0.17 . 0.03) \fermata des''1^\tweak extra-offset #'(-0.23 . 0.00) \fermata bes'1^\tweak extra-offset #'(0.11 . -0.17) \fermata g'1^\tweak extra-offset #'(-0.17 . -0.20) \fermata es'1^\tweak extra-offset #'(-0.11 . -0.11) \fermata des'1^\tweak extra-offset #'(-0.17 . -0.23) \fermata bes1^\tweak extra-offset #'(-0.28 . -0.23) \fermata g1^\tweak extra-offset #'(-0.23 . -0.23) \fermata es1^\tweak extra-offset #'(-0.28 . -0.28) \fermata as1^\tweak extra-offset #'(0.11 . -0.28) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.46)) \euterpes-bars "47.62 84.14 120.92" \euterpes-places "13.94 16.95 19.34 21.45 23.67 25.83 27.99 30.21 32.26 34.59 36.75 38.91 40.96 43.46 45.45 | 49.66 52.79 55.01 57.12 59.28 61.38 63.43 65.71 67.75 70.03 72.08 74.64 77.03 79.3 81.63 | 86.24 89.54 91.82 93.98 96.37 98.47 100.86 103.19 105.58 107.75 109.96 112.24 114.46 116.56 118.9"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 as8^\tweak extra-offset #'(-12.67 . 0.50) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.5 . -1.5) (-1.5 . 0.7) (-1.0 . -0.4) (0.0 . -1.0)) Slur bes16^( c' \once \override Beam.positions = #'(-2.4 . -1.4) des' es' f' g' \once \override Beam.positions = #'(-0.5 . -1.8) as' g' f' es' \once \override Beam.positions = #'(-2.1 . -3.3) des' c' bes as |
  \once \override Beam.positions = #'(-3.0 . -2.2) bes8) \shape #'((-0.4 . -0.1) (0.7 . 1.4) (2.5 . -0.6) (0.2 . 0.0)) Slur c'16^( des' es' f' g' as' \once \override Beam.positions = #'(-0.5 . -1.5) bes' as' g' f' es' des' c' bes |
  c'8) \shape #'(((-0.5 . -0.4) (0.2 . 0.8) (0.6 . -0.0) (-0.4 . 0.9)) ((0.9 . 0.3) (0.8 . 0.2) (-0.2 . -0.0) (-0.3 . 0.1))) Slur des'16^( es' \once \override Beam.positions = #'(-1.4 . -0.4) f' g' as' bes' \once \override Beam.positions = #'(0.2 . -0.9) c'' bes' as' g' \once \override Beam.positions = #'(-1.4 . -2.6) f' es' des' c' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.87)) \euterpes-bars "37.77 65.08 92.5 120.8" \euterpes-places "12.06 14.62 16.27 17.98 19.68 21.39 22.98 24.58 26.28 27.93 29.58 31.23 32.77 34.53 36.29 | 39.37 41.87 43.58 45.34 46.99 48.58 50.23 51.88 53.47 55.18 56.66 58.37 59.96 61.67 63.26 | 66.73 69.06 70.77 72.42 74.07 75.66 77.25 78.96 80.67 82.32 83.91 85.39 87.21 88.92 90.79 | 93.92 96.43 98.07 99.95 101.66 103.48 105.24 106.89 108.77 110.42 112.01 113.83 115.54 117.42 119.12"
  \once \override Beam.positions = #'(-2.0 . -1.4) des'8) \shape #'((-0.3 . 0.0) (1.7 . 1.5) (2.6 . -0.3) (0.3 . -0.1)) Slur es'16^( f' \once \override Beam.positions = #'(-1.3 . -0.2) g' as' bes' c'' \once \override Beam.positions = #'(0.1 . -0.4) des'' c'' bes' as' g' f' es' des' |
  es'8) \shape #'((-0.4 . 0.0) (-0.2 . 1.2) (-0.4 . -0.2) (-0.1 . 0.7)) Slur f'16^( g' \once \override Beam.positions = #'(-0.9 . -0.1) as' bes' c'' des'' \once \override Beam.positions = #'(0.1 . -0.8) es'' des'' c'' bes' as' g' f' es' |
  f'8) \shape #'((-0.4 . 0.1) (-1.7 . 0.9) (1.8 . 0.1) (0.5 . -0.0)) Slur g'16^( as' \once \override Beam.positions = #'(-0.5 . 0.0) bes' c'' des'' es'' \once \override Beam.positions = #'(0.1 . -0.3) f'' es'' des'' c'' \once \override Beam.positions = #'(-0.5 . -1.0) bes' as' g' f' |
  \once \override Beam.positions = #'(-0.9 . -0.4) g'8) \shape #'(((-0.2 . 0.1) (-0.1 . 0.9) (1.1 . -0.5) (-0.1 . 0.0)) ((1.1 . 0.2) (0.8 . -0.0) (0.2 . -0.0) (-0.1 . 0.2))) Slur as'16^( bes' c'' des'' es'' f'' g'' f'' es'' des'' \once \override Beam.positions = #'(-0.3 . -0.8) c'' bes' as' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.77)) \euterpes-bars "37.72 65.02 92.5 120.92" \euterpes-places "12.17 14.68 16.38 17.98 19.74 21.45 23.1 24.69 26.4 28.05 29.52 31.29 32.88 34.59 36.29 | 39.37 41.76 43.58 45.34 46.99 48.64 50.23 51.94 53.53 55.18 56.72 58.42 60.07 61.78 63.32 | 66.67 69.23 70.83 72.53 74.13 75.72 77.31 79.02 80.72 82.32 84.02 85.56 87.27 88.86 90.79 | 94.04 96.6 98.25 99.95 101.66 103.48 105.3 107.01 108.83 110.42 112.13 113.83 115.71 117.42 119.24"
  as'8) \shape #'((-0.5 . -0.1) (-0.4 . 0.8) (1.7 . -0.1) (0.7 . 0.0)) Slur bes'16^( c'' des'' es'' f'' g'' as'' g'' f'' es'' des'' c'' bes' as' |
  \once \override Beam.positions = #'(-1.0 . -0.5) g'8) \shape #'((-0.6 . -0.2) (1.4 . 0.5) (0.0 . 0.8) (0.5 . -0.1)) Slur as'16^( bes' c'' des'' es'' f'' g'' f'' es'' des'' \once \override Beam.positions = #'(-0.4 . -0.8) c'' bes' as' g' |
  f'8) \shape #'((-0.4 . 0.0) (-0.2 . 1.1) (1.6 . -0.6) (0.6 . -0.1)) Slur g'16^( as' \once \override Beam.positions = #'(-0.3 . 0.2) bes' c'' des'' es'' f'' es'' des'' c'' \once \override Beam.positions = #'(-0.5 . -1.0) bes' as' g' f' |
  es'8) \shape #'(((-0.4 . 0.1) (1.4 . 2.1) (1.2 . -1.2) (-0.0 . 0.1)) ((1.3 . 0.2) (1.0 . -0.2) (-0.1 . -0.0) (-0.2 . 0.1))) Slur f'16^( g' \once \override Beam.positions = #'(-1.1 . -0.3) as' bes' c'' des'' \once \override Beam.positions = #'(-0.1 . -0.5) es'' des'' c'' bes' \once \override Beam.positions = #'(-0.8 . -1.4) as' g' f' es' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.47)) \euterpes-bars "43.92 76.97 109.28 120.32" \euterpes-places "12.46 15.53 17.35 19.4 21.28 23.27 25.37 27.42 29.41 31.4 33.51 35.55 37.49 39.59 41.64 | 45.85 48.64 50.63 52.56 54.78 56.83 58.82 60.76 62.8 64.62 66.79 68.66 70.71 72.76 74.69 | 78.62 81.52 83.45 85.39 87.49 89.54 91.42 93.58 95.57 97.56 99.55 101.49 103.48 105.47 107.35 | 111.22 114.32 117.07"
  \once \override Beam.positions = #'(-2.1 . -1.4) des'8) \shape #'((-0.3 . -0.1) (2.4 . 1.1) (2.4 . -0.4) (0.3 . 0.3)) Slur es'16^( f' \once \override Beam.positions = #'(-1.2 . -0.4) g' as' bes' c'' \once \override Beam.positions = #'(0.0 . -0.8) des'' c'' bes' as' \once \override Beam.positions = #'(-1.4 . -2.2) g' f' es' des' |
  c'8) \shape #'((-0.2 . -0.1) (0.4 . 0.4) (1.5 . 0.9) (0.5 . 0.2)) Slur des'16^( es' \once \override Beam.positions = #'(-1.9 . -0.9) f' g' as' bes' \once \override Beam.positions = #'(-0.3 . -1.4) c'' bes' as' g' f' es' des' c' |
  \once \override Beam.positions = #'(-3.2 . -2.3) bes8) \shape #'((-0.5 . -0.6) (0.3 . 1.8) (-1.2 . -0.9) (-0.8 . -2.6)) Slur c'16^( des' es' f' g' as' \once \override Beam.positions = #'(0.0 . -1.3) bes' as' g' f' es' des' c' bes |
  as4) r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.74)) \euterpes-bars "40.85 67.25 80.38 108.27 120.2" \euterpes-places "14.11 15.76 17.35 19.06 20.71 22.3 23.95 25.77 27.42 28.84 30.66 32.26 33.96 35.73 37.32 39.03 | 42.27 43.86 45.45 46.93 48.53 50.12 51.65 53.08 54.78 56.38 58.14 59.56 61.33 62.86 64.28 65.76 | 71 74.44 77.7 | 87.55 89.2 90.91 92.67 94.55 96.25 98.02 99.72 101.49 103.25 104.84 106.61 | 111.73 114.72 117.36"
  \time 4/4 \repeat volta 2 { \shape #'((0.4 . 0.5) (1.0 . 0.9) (1.1 . -0.2) (0.2 . -0.3)) Slur as16^\tweak extra-offset #'(-1.69 . 0.47) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-12.78 . -1.58) -\markup \fontsize #0.0 \bold "Accorde."  ^( c' es' as') \shape #'((0.6 . 0.6) (1.0 . 0.8) (0.3 . -0.3) (-0.0 . -0.1)) Slur c'^( es' as' c'') \once \override Beam.positions = #'(-1.8 . -0.2) \shape #'((0.1 . 0.8) (1.6 . 1.7) (2.4 . 0.6) (1.9 . -2.2)) Slur es'^( as' c'' es'') \once \override Beam.positions = #'(0.7 . -0.2) \shape #'((0.5 . -0.2) (-0.2 . -0.3) (-0.6 . 0.8) (-0.1 . 0.6)) Slur as''^( es'' c'' as') |
  \once \override Beam.positions = #'(0.0 . -1.5) \shape #'((0.1 . 0.0) (-0.4 . 0.0) (-0.2 . 0.8) (0.1 . 0.1)) Slur es''16^( c'' as' es') \shape #'((0.0 . 0.1) (-0.6 . 0.1) (-0.8 . 1.0) (-0.2 . 0.8)) Slur c''^( as' es' c') \shape #'((0.1 . -0.0) (-0.5 . -0.2) (-0.8 . 1.0) (-0.3 . 0.7)) Slur as'^( es' c' as) \stemDown \once \override Beam.positions = #'(-2.9 . -5.0) \shape #'((-0.1 . 0.1) (-0.5 . 0.0) (-0.4 . 1.1) (0.2 . 0.3)) Slur es'^( c' as es) |
  }
  \stemNeutral as4 r r2 |
  \time 3/4 \repeat volta 2 { \shape #'((-0.7 . -0.4) (0.6 . -0.3) (1.5 . 0.0) (0.2 . 1.2)) Slur as16^\tweak extra-offset #'(-0.95 . -1.19) -\markup \fontsize #-0.2 "4 mal." ^( c' es' as' c'' es'' as'' es'' \once \override Beam.positions = #'(-0.5 . -2.5) c'' as' es' c') |
  }
  \once \omit Staff.TimeSignature \time 4/4 as4 r r2 \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.22)) \euterpes-bars "54.45 67.98 105.25 120.2" \euterpes-places "15.3 18.03 20.76 24.4 27.53 29.41 31.52 34.53 37.49 39.42 41.64 43.69 46.71 48.75 50.63 52.62 | 58.88 62.15 65.13 | 71.34 73.39 75.43 78.56 80.44 82.37 84.59 87.61 89.48 91.59 93.64 95.69 97.56 99.67 101.66 103.59 | 109.11 112.52 116.34"
  \time 4/4 \repeat volta 2 { \once \override Accidental.extra-offset = #'(-0.28 . 0.00) \shape #'((-1.3 . -1.5) (-0.5 . 0.7) (2.8 . 0.2) (0.0 . 0.2)) Slur a16^\tweak extra-offset #'(1.39 . 0.24) -\markup \fontsize #-0.2 "4 mal." ^( c' es' ges' \once \override Beam.positions = #'(-1.1 . -0.2) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a' c'' es'' ges'') \once \override Beam.positions = #'(0.2 . -1.0) \shape #'((-0.3 . -0.0) (-1.5 . 0.1) (0.5 . 0.3) (0.1 . -0.2)) Slur a''^( ges'' es'' c'' \once \override Beam.positions = #'(-1.5 . -2.7) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a'! ges' es' c') |
  }
  \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a4 r r2 |
  \repeat volta 2 { \shape #'((-0.2 . -0.1) (0.2 . 0.0) (0.0 . 0.1) (0.1 . 0.1)) Slur bes16^\tweak extra-offset #'(-0.61 . -0.40) -\markup \fontsize #-0.2 "4 mal." ^( des' es' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g'! \once \override Beam.positions = #'(-1.3 . -0.2) bes' des'' es'' g''!) \once \override Beam.positions = #'(0.2 . -0.5) \shape #'((0.0 . -0.2) (-0.3 . -0.5) (-0.4 . 0.4) (-0.1 . -0.5)) Slur bes''^( g'' es'' des'' bes' g' es' des') |
  }
  \shape #'((-0.3 . -0.2) (0.0 . 0.7) (0.4 . 0.2) (0.4 . 0.4)) Slur bes4^( es') as2^\tweak extra-offset #'(0.00 . -1.07) \fermata \bar "|." |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.51)) \euterpes-bars "41.76 68.44 95.51 120.15" \euterpes-places "14.34 16.04 17.86 19.63 21.28 22.98 24.75 26.45 28.22 29.92 31.69 33.45 34.99 36.81 38.46 40.22 | 43.41 45.17 46.93 48.75 50.18 51.88 53.65 55.35 57.06 58.77 60.42 61.95 63.66 66.65 | 70.03 71.51 73.33 74.75 76.46 77.88 79.59 80.89 82.54 84.25 85.79 87.27 88.97 90.4 92.22 93.81 | 96.82 98.47 100.12 101.66 103.37 104.84 106.44 107.92 109.57 111.16 112.87 114.34 115.99 118.59"
  \time 4/4 \shape #'((-0.2 . -0.3) (-1.9 . 1.0) (4.4 . -0.3) (0.5 . -0.7)) Slur as16^\tweak extra-offset #'(-13.07 . 0.74) -\markup \fontsize #-0.4 \bold "Terzen." ^( c' bes des' c' es' des' f' es' g' f' as' \once \override Beam.positions = #'(-0.9 . -0.2) g' bes' as' c'' |
  \once \override Beam.positions = #'(-0.7 . 0.1) bes' des'' c'' es'' \once \override Beam.positions = #'(-0.0 . 0.7) des'' f'' es'' g'' \once \override Beam.positions = #'(0.2 . 0.7) f'' as'' g'' bes'' as''8) r |
  \once \override Beam.positions = #'(0.3 . 0.2) \shape #'((-0.4 . -0.4) (-4.2 . -0.8) (4.5 . 2.4) (1.3 . -2.6)) Slur bes''16^( g'' as'' f'' \once \override Beam.positions = #'(0.7 . 0.2) g'' es'' f'' des'' \once \override Beam.positions = #'(0.7 . 0.1) es'' c'' des'' bes' \once \override Beam.positions = #'(-0.1 . -0.8) c'' as' bes' g' |
  as' f' g' es' f' des' es' c' \once \override Beam.positions = #'(3.9 . 2.6) des' bes g es as8) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
