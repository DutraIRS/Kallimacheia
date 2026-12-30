\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 3 of this edition (Jul. Heinr. Zimmermann, 1898), page 3 of the scan.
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
  right-margin = 9.75\mm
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
% facsimile only: begin
  \translate #'(45.39 . -46.78) \fontsize #3.26 \concat { \bold "G-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.39 . -10.48) \fontsize #3.26 \concat { \bold "G-dur." }
%}
% facsimile only: begin
  \translate #'(58.95 . -46.78) \fontsize #0.88 \concat { \bold "(Sol-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(58.95 . -10.48) \fontsize #0.88 \concat { \bold "(Sol-majeur.)" }
%}
  \translate #'(0.46 . -174.88) \fontsize #-1.01 \override #'(line-width . 117.96) \justify-line { "NB.)" "Man" "wende" "bei" "allen" "diatonischen" "Tonleitern," "Accorden" "und" "Terzen," "dieselben" "Bindungen" "an," "welche" "bei" "C-Dur" "angegeben" "sind." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \set Staff.printKeyCancellation = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.69)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.13)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.88))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.57))
%}
  \euterpes-bars "120.29" \euterpes-places "6.83 13.5 20.05 26.37 32.64 38.96 45.39 52.46 58.66 64.82 70.4 77.92 83.44 89.36 95.46 102.92 108.84 114.48"
  \clef treble \once \omit Staff.TimeSignature \time 18/1 g1^\tweak extra-offset #'(-5.30 . 1.14) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.17 . 0.11) \espressivo^\tweak extra-offset #'(0.23 . -0.29) \fermata b1_\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.97) \espressivo^\tweak extra-offset #'(0.11 . -0.06) \fermata d'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.26 . 1.88) \espressivo^\tweak extra-offset #'(-0.23 . -0.06) \fermata g'1_\tweak extra-offset #'(-0.29 . 0.18) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(-0.23 . 0.06) \fermata b'1^\tweak extra-offset #'(-0.23 . -0.06) \fermata d''1^\tweak extra-offset #'(-0.17 . -0.06) \fermata g''1^\tweak extra-offset #'(-0.23 . -0.03) \fermata \once \override Accidental.extra-offset = #'(-0.34 . -0.17) fis''1^\tweak extra-offset #'(-0.17 . -0.74) \fermata d''1^\tweak extra-offset #'(-0.23 . -0.11) \fermata c''1^\tweak extra-offset #'(-0.34 . -0.03) \fermata a'1^\tweak extra-offset #'(0.17 . 0.00) \fermata \once \override Accidental.extra-offset = #'(-0.46 . -0.06) fis'1^\tweak extra-offset #'(-0.17 . -0.68) \fermata d'1^\tweak extra-offset #'(0.11 . -0.17) \fermata c'1^\tweak extra-offset #'(0.11 . -0.23) \fermata a1^\tweak extra-offset #'(0.06 . -0.23) \fermata \once \override Accidental.extra-offset = #'(-0.46 . 0.06) fis1^\tweak extra-offset #'(-0.46 . -0.23) \fermata d1^\tweak extra-offset #'(-0.40 . -0.17) \fermata g1^\tweak extra-offset #'(0.00 . -0.23) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.95))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.73))
%}
  \euterpes-bars "36.51 65.04 93.86 121.12" \euterpes-places "10.59 13.04 14.75 16.4 17.94 19.54 21.13 23.01 24.6 26.2 27.91 29.56 31.21 32.75 34.4 | 38.05 40.67 42.43 44.25 45.91 47.56 49.32 51.09 52.8 54.45 56.27 57.98 59.75 61.46 63.28 | 66.87 69.32 71.08 72.96 74.73 76.38 78.09 79.85 81.56 83.38 85.04 86.74 88.4 90.16 91.93 | 95.46 98.08 99.79 101.38 102.98 104.57 106.11 107.82 109.47 111.01 112.83 114.54 116.13 117.78 119.49"
  \key g \major \once \override Staff.TimeSignature.extra-offset = #'(-0.8 . 0) \time 4/4 \stemDown \once \override Beam.positions = #'(-3.6 . -2.9) g8^\tweak extra-offset #'(-9.15 . 0.77) -\markup \fontsize #0.3 \concat { \bold "Diatonische Dur-Tonleiter." " (NB.)" } \shape #'((-0.4 . -0.1) (-0.3 . 0.4) (0.3 . -0.7) (-1.1 . 1.6)) Slur a16^( b \stemNeutral c' d' e' fis' \once \override Beam.positions = #'(-1.1 . -2.1) g' fis' e' d' \stemDown \once \override Beam.positions = #'(-2.8 . -4.0) c' b a g |
  \once \override Beam.positions = #'(-3.3 . -2.7) a8)[  \once \override BreathingSign.extra-offset = #'(-0.63 . -0.74) \breathe \shape #'((-0.3 . -0.0) (0.1 . 0.3) (1.4 . 0.3) (0.2 . 0.4)) Slur b16^( c'] \stemNeutral d' e' fis' g' \once \override Beam.positions = #'(-0.5 . -1.6) a' g' fis' e' \once \override Beam.positions = #'(-2.2 . -3.2) d' c' b a |
  \stemDown \once \override Beam.positions = #'(-2.9 . -2.3) b8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.85) \breathe \shape #'((-0.3 . -0.2) (-1.6 . 0.0) (1.3 . 0.3) (0.0 . 0.1)) Slur c'16^( d'] \stemNeutral e' fis' g' a' \once \override Beam.positions = #'(-0.2 . -1.2) b' a' g' fis' e' d' c' b |
  \stemDown \once \override Beam.positions = #'(-2.5 . -1.8) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.68) \breathe \shape #'(((-0.4 . -0.5) (-0.5 . -0.1) (-2.1 . 1.1) (-0.3 . 1.9)) ((1.1 . 0.3) (0.8 . 0.1) (0.4 . 0.1) (-0.0 . 0.1))) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.1 . -0.1) fis' g' a' b' \once \override Beam.positions = #'(0.1 . -0.8) c'' b' a' g' \once \override Beam.positions = #'(-1.4 . -2.3) fis' e' d' c' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.18))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.88))
%}
  \euterpes-bars "36.79 64.76 93.12 121" \euterpes-places "9.23 11.79 13.67 15.38 17.2 18.91 20.68 22.44 24.15 25.91 27.85 29.67 31.27 33.03 34.8 | 38.05 41.01 42.72 44.54 46.31 47.96 49.55 51.43 53.31 55.25 56.96 58.61 60.2 61.74 63.39 | 66.64 69.26 71.02 72.79 74.44 76.09 77.8 79.57 81.28 82.98 84.75 86.35 88.22 89.82 91.59 | 94.49 97.17 98.88 100.53 102.18 103.83 105.54 107.25 108.96 110.67 112.32 113.97 115.73 117.39 119.15"
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.4) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.75) \breathe \shape #'((-0.5 . 0.1) (1.8 . 1.7) (1.3 . -0.2) (0.0 . 0.4)) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.3) g' a' b' c'' \once \override Beam.positions = #'(0.2 . -0.8) d'' c'' b' a' g' fis' e' d' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -1.1) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.63) \breathe \shape #'((-0.1 . -0.1) (-1.4 . 0.9) (-0.1 . 1.8) (0.2 . 0.2)) Slur fis'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.8 . 0.0) a' b' c'' d'' \once \override Beam.positions = #'(0.2 . -0.5) e'' d'' c'' b' a' g' fis' e' |
  \stemDown \once \override Beam.positions = #'(-1.3 . -0.8) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.06) \breathe \shape #'((-0.2 . -0.2) (1.8 . 1.6) (3.1 . -0.6) (0.1 . 0.1)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.3 . 0.1) b' c'' d'' e'' fis'' e'' d'' c'' \once \override Beam.positions = #'(-0.6 . -1.0) b' a' g' fis' |
  \stemDown \once \override Beam.positions = #'(-0.7 . -0.9) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.40) \breathe \shape #'(((-0.2 . 0.1) (-0.2 . 0.9) (1.0 . -0.1) (-0.2 . 0.2)) ((1.4 . -0.0) (1.0 . -0.4) (0.3 . -0.3) (-0.0 . -0.1))) Slur a'16^( b'] \stemNeutral c'' d'' e'' fis'' g'' fis'' e'' d'' \once \override Beam.positions = #'(-0.1 . -0.8) c'' b' a' g' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.65))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.34))
%}
  \euterpes-bars "44.14 83.27 121.12" \euterpes-places "9.45 12.59 14.87 17.14 19.48 21.7 24.04 26.31 28.59 30.76 32.92 35.26 37.65 39.87 42.15 | 46.19 49.78 52.11 54.56 56.73 59.18 61.51 63.96 66.35 68.75 71.08 73.47 75.81 78.26 80.65 | 85.32 88.74 90.79 93.29 95.57 97.74 100.07 102.35 104.69 106.96 109.24 111.69 113.91 116.47 118.98"
  \stemDown \once \override Beam.positions = #'(-1.1 . -0.5) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . 0.00) \breathe \shape #'((-0.5 . -0.3) (-1.5 . 0.7) (2.6 . 0.2) (0.4 . 0.4)) Slur g'16^( a'] \stemNeutral b' c'' d'' e'' fis'' e'' d'' c'' \once \override Beam.positions = #'(-0.6 . -1.2) b' a' g' fis' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -0.9) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . -0.63) \breathe \shape #'((-0.3 . -0.3) (-2.7 . -0.8) (-7.1 . 2.0) (-0.5 . 0.8)) Slur fis'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.4 . 0.1) a' b' c'' d'' \once \override Beam.positions = #'(0.2 . -0.4) e'' d'' c'' b' a' g' fis' e' |
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.3) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.28 . -0.63) \breathe \shape #'(((-0.3 . -0.1) (-1.4 . 0.6) (-1.4 . 0.8) (-0.5 . 1.3)) ((1.5 . 0.4) (0.8 . 0.4) (-0.0 . -0.0) (-0.5 . 0.5))) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.1) g' a' b' c'' \once \override Beam.positions = #'(0.2 . -0.7) d'' c'' b' a' g' fis' e' d' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.71))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.40))
%}
  \euterpes-bars "43.69 77.69 111.46 120.46" \euterpes-places "9.57 12.53 14.75 17.09 19.02 21.53 23.58 25.8 27.97 30.36 32.52 34.91 37.19 39.24 41.58 | 45.74 48.58 50.69 52.63 54.62 56.79 58.89 60.89 62.88 64.93 67.09 69.09 71.08 73.42 75.35 | 79.62 82.42 84.58 86.57 88.62 90.79 92.95 94.95 96.88 98.93 101.21 103.26 105.08 107.36 109.41 | 113.57 117.32"
  \once \override Staff.KeySignature.extra-offset = #'(0.37 . 0) \stemDown \once \override Beam.positions = #'(-2.6 . -1.9) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.77) \breathe \shape #'((-1.7 . -0.5) (4.5 . 0.5) (-6.9 . 0.8) (-0.5 . 1.0)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.5 . -0.7) fis' g' a' b' \once \override Beam.positions = #'(0.0 . -1.0) c'' b' a' g' fis' e' d' c' |
  \stemDown \once \override Beam.positions = #'(-3.3 . -2.4) b8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.80) \breathe \shape #'((-0.4 . -0.1) (-2.9 . -1.2) (-3.3 . 2.6) (-0.2 . 0.6)) Slur c'16^( d'] \stemNeutral e' fis' g' a' \once \override Beam.positions = #'(-0.4 . -1.5) b' a' g' fis' \once \override Beam.positions = #'(-1.9 . -3.2) e' d' c' b |
  \stemDown \once \override Beam.positions = #'(-3.5 . -2.8) a8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.80) \breathe \shape #'((-0.0 . -0.6) (-0.9 . 0.6) (-0.5 . -0.1) (0.2 . -2.9)) Slur b16^( c'] \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.3) d' e' fis' g' a' g' fis' e' \once \override Beam.positions = #'(-2.5 . -3.7) d' c' b a |
  g2) r \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.11))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.80))
%}
  \euterpes-bars "39.01 68.93 81.28 110.27 120.58" \euterpes-places "11.16 13.44 15.66 18.06 20.33 22.67 24.89 27.45 29.9 32.07 34.46 36.62 | 40.84 43.23 45.51 47.79 50.24 52.51 55.02 57.3 59.75 61.91 64.13 66.41 | 72.28 76.18 78.74 | 84.86 86.91 89.08 91.07 93.29 95.4 97.45 99.84 101.95 104.12 106.34 108.16 | 113.06 117.36"
  \once \override Staff.KeySignature.extra-offset = #'(0.26 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 3/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.0 . -2.4) \shape #'((0.1 . -0.3) (0.2 . -0.2) (0.3 . -0.4) (0.1 . -0.3)) Slur g16^\tweak extra-offset #'(1.39 . 0.45) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-9.72 . -1.60) -\markup \fontsize #0.0 \bold "Accorde."  ^( b d' g') \shape #'((0.1 . -0.2) (0.7 . 0.2) (0.3 . -0.5) (0.1 . -0.4)) Slur b^( d' g' b') \once \override Beam.positions = #'(-2.2 . -0.3) \shape #'((-0.2 . -0.2) (0.4 . 0.4) (0.3 . -0.3) (0.1 . -0.0)) Slur d'^( g' b' d'') |
  \once \override Beam.positions = #'(0.7 . -0.8) \shape #'((0.1 . -0.0) (-0.2 . -0.3) (-0.7 . 0.4) (-0.1 . 0.2)) Slur g''16^( d'' b' g') \once \override Beam.positions = #'(0.2 . -2.1) \shape #'((0.5 . 0.1) (-0.4 . -0.4) (-1.0 . 0.8) (-0.0 . 0.0)) Slur d''^( b' g' d') \shape #'((0.0 . -0.1) (0.3 . -0.3) (-0.1 . -0.3) (0.1 . -0.2)) Slur b'^( g' d' b) |
  }
  g4 r r |
  \repeat volta 2 { \shape #'((-0.2 . -0.1) (0.3 . -0.3) (2.2 . 0.4) (0.6 . 0.5)) Slur g16^\tweak extra-offset #'(-0.43 . -0.33) -\markup \fontsize #-0.2 "4 mal." ^( b d' g' \once \override Beam.positions = #'(-1.4 . 0.1) b' d'' g'' d'' b' g' d' b) |
  }
  g2^\tweak extra-offset #'(0.68 . -0.63) \fermata r4 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.01))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.68))
%}
  \euterpes-bars "52.86 65.56 106.69 120.63" \euterpes-places "11.16 13.44 15.66 19.37 22.61 24.89 27.28 30.81 34.12 36.45 38.84 41.29 43.86 46.13 48.53 50.92 | 57.35 61.96 | 68.86 71.14 73.36 76.66 78.88 80.99 83.5 86.4 88.57 91.13 93.41 95.63 97.96 100.19 102.46 104.86 | 110.21 113.68 116.99"
  \once \override Staff.KeySignature.extra-offset = #'(-0.32 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-0.2 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(-4.2 . -2.0) \shape #'((-0.3 . -0.5) (0.3 . 0.2) (-2.2 . 0.3) (-0.1 . 0.1)) Slur gis16^\tweak extra-offset #'(-0.09 . -0.33) -\markup \fontsize #-0.2 "4 mal." ^( b d' f' \once \override Beam.positions = #'(-1.1 . 0.3) gis' b' d'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) f'') \once \override Beam.positions = #'(0.1 . -1.2) \shape #'((-0.1 . -0.0) (1.3 . -0.2) (0.4 . 0.3) (-0.2 . -0.1)) Slur gis''^( f'' d'' b' \once \override Beam.positions = #'(-1.8 . -3.1) gis' f' d' b) |
  }
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis2^\tweak extra-offset #'(-0.17 . -0.74) \fermata r |
  \repeat volta 2 { \once \override Beam.positions = #'(-3.1 . -1.8) \shape #'((-0.3 . -0.1) (-0.8 . -0.4) (-1.6 . -0.1) (0.1 . 0.0)) Slur a16^\tweak extra-offset #'(-0.26 . 0.39) -\markup \fontsize #-0.2 "4 mal." ^( c' d' fis'! \once \override Beam.positions = #'(-1.1 . 0.2) a' c'' d'' fis''!) \once \override Beam.positions = #'(0.9 . -0.5) \shape #'((-0.2 . -0.1) (1.2 . -0.3) (1.2 . -0.7) (0.0 . -0.0)) Slur a''^( fis'' d'' c'' \once \override Beam.positions = #'(-1.2 . -2.7) a' fis' d' c') |
  }
  \shape #'((-0.5 . 0.8) (0.2 . 1.3) (0.5 . 0.1) (0.5 . 0.1)) Slur a4^( d') g2^\tweak extra-offset #'(-0.17 . -0.62) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.08))
%}
  \euterpes-bars "65.73 121.17" \euterpes-places "8.77 12.19 15.72 19.19 22.55 26.14 29.67 32.64 36.34 40.1 43.63 47.22 50.75 54.62 58.04 61.8 | 69.03 72.62 76.09 79.68 83.44 87.09 90.79 94.15 98.02 101.55 105.43 108.9 112.49 117.6"
  \stemDown \once \override Beam.positions = #'(-3.8 . -3.1) \shape #'((-0.4 . -0.5) (-3.8 . 0.3) (4.1 . 0.6) (0.3 . -0.1)) Slur g16^( b a c' \stemNeutral \once \override Beam.positions = #'(-2.8 . -2.3) b d' c' e' \once \override Beam.positions = #'(-1.8 . -1.8) d' fis' e' g' \once \override Beam.positions = #'(-1.4 . -0.8) fis' a' g' b') |
  \once \override Beam.positions = #'(-0.3 . -0.1) \shape #'((-0.3 . -0.1) (-2.2 . 1.2) (2.8 . 1.7) (0.4 . -0.0)) Slur a'^( c'' b' d'' c'' e'' d'' fis'' \once \override Beam.positions = #'(0.1 . 0.7) e'' g'' fis'' a'' g''8) r |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.31))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.94))
%}
  \euterpes-bars "58.38 109.13 120.29" \euterpes-places "8.66 11.96 15.21 18.23 21.24 24.32 27.57 30.7 33.66 36.79 39.87 42.94 45.96 49.15 52.17 55.42 | 60.72 63.68 66.81 69.83 72.73 75.81 78.71 81.9 84.81 87.94 90.9 93.98 97 100.13 102.92 106 | 111.8 116.93"
  \shape #'((-0.1 . -0.1) (-2.5 . 0.1) (-0.0 . 1.0) (-0.0 . 0.2)) Slur a''16^( fis'' g'' e'' \once \override Beam.positions = #'(-0.2 . -0.5) fis'' d'' e'' c'' \once \override Beam.positions = #'(-0.7 . -0.7) d'' b' c'' a' \once \override Beam.positions = #'(-0.9 . -1.0) b' g' a' fis'
  % facsimile only: begin
  _\tweak extra-offset #'(2.87 . -7.28) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ) |
  \once \override Beam.positions = #'(-1.9 . -2.4) \shape #'((-0.4 . -0.3) (-0.4 . 1.2) (4.0 . 0.1) (0.6 . -1.2)) Slur g'16^( e' fis' d' e' c' d' b c' a b g \once \override Beam.positions = #'(2.6 . 1.9) a e fis d |
  g2) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
