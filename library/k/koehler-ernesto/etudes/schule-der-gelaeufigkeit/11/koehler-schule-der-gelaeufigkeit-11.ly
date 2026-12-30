\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 11 of this edition (Jul. Heinr. Zimmermann, 1898), page 8 of the scan.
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
  right-margin = 10.52\mm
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
  \translate #'(46.09 . -70.80) \fontsize #3.41 \concat { \bold "A-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(46.09 . -10.54) \fontsize #3.41 \concat { \bold "A-dur." }
%}
% facsimile only: begin
  \translate #'(59.95 . -70.75) \fontsize #0.79 \concat { \bold "(La-majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(59.95 . -10.48) \fontsize #0.79 \concat { \bold "(La-majeur.)" }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.47)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 4.11)
  \override Staff.KeySignature.padding = #0.02
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.10))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.83))
%}
  \euterpes-bars "119.85" \euterpes-places "10.23 17.39 23.75 29.27 35.74 42 47.93 53.93 60.18 66.15 72.06 78.48 84.56 90.64 96.83 102.74 109.05 115.13"
  \once \override Staff.KeySignature.extra-offset = #'(-0.25 . 0) \clef treble \key a \major \once \omit Staff.TimeSignature \time 18/1 a1^\tweak extra-offset #'(-8.87 . 0.09) -\markup \fontsize #0.1 \bold "Ausgehaltene Noten." _\tweak font-size #4.2 -\tweak extra-offset #'(0.91 . 0.89) \espressivo^\tweak extra-offset #'(0.91 . -0.12) \fermata cis'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . 1.86) \espressivo^\tweak extra-offset #'(-0.11 . -0.12) \fermata e'1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.14 . 2.81) \espressivo^\tweak extra-offset #'(-0.17 . 0.06) \fermata a'1_\tweak extra-offset #'(0.33 . 0.25) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.17 . -0.06) \fermata cis''1^\tweak extra-offset #'(-0.11 . 0.06) \fermata e''1^\tweak extra-offset #'(-0.31 . 0.11) \fermata a''1^\tweak extra-offset #'(0.00 . -0.06) \fermata gis''1^\tweak extra-offset #'(-0.17 . 0.06) \fermata e''1^\tweak extra-offset #'(-0.23 . 0.06) \fermata d''1^\tweak extra-offset #'(-0.14 . 0.03) \fermata b'1^\tweak extra-offset #'(0.11 . 0.00) \fermata gis'1^\tweak extra-offset #'(-0.31 . 0.12) \fermata e'1^\tweak extra-offset #'(-0.34 . 0.06) \fermata d'1^\tweak extra-offset #'(-0.28 . -0.06) \fermata b1^\tweak extra-offset #'(-0.34 . -0.17) \fermata gis1^\tweak extra-offset #'(-0.34 . -0.06) \fermata e1^\tweak extra-offset #'(-0.34 . -0.12) \fermata a1^\tweak extra-offset #'(-0.40 . -0.12) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.63))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.36))
%}
  \euterpes-bars "39.55 67.34 94.22 120.73" \euterpes-places "12.73 15.29 17.05 18.75 20.46 22.16 23.87 25.57 27.16 28.93 30.74 32.33 33.98 35.86 37.51 | 40.97 43.59 45.29 46.94 48.64 50.35 52.05 53.7 55.46 57.17 58.93 60.52 62.23 63.93 65.64 | 68.99 71.43 73.14 74.73 76.32 78.02 79.61 81.32 82.97 84.5 85.98 87.74 89.28 90.81 92.46 | 95.92 98.42 100.02 101.61 103.25 104.96 106.44 108.09 109.73 111.27 112.86 114.56 116.15 117.75 119.45"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.7 . 0) \time 4/4 a8^\tweak extra-offset #'(-11.57 . 0.34) -\markup \fontsize #0.0 \bold "Diatonische Tonleiter." \shape #'((-0.6 . -0.4) (-0.2 . 0.5) (-0.0 . 0.2) (0.4 . 0.1)) Slur b16^( cis' \once \override Beam.positions = #'(-2.6 . -1.9) d' e' fis' gis' \once \override Beam.positions = #'(-1.3 . -2.2) a' gis' fis' e' \once \override Beam.positions = #'(-2.4 . -3.3) d' cis' b a |
  \stemDown \once \override Beam.positions = #'(-3.1 . -2.3) b8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.73) \breathe \shape #'((-0.5 . -0.1) (1.6 . 1.3) (1.4 . -0.2) (0.1 . 0.1)) Slur cis'16^( d'] \stemNeutral e' fis' gis' a' \once \override Beam.positions = #'(-0.8 . -1.8) b' a' gis' fis' \once \override Beam.positions = #'(-2.2 . -3.1) e' d' cis' b |
  \stemDown \once \override Beam.positions = #'(-2.6 . -2.0) cis'8)[  \once \override BreathingSign.extra-offset = #'(-0.74 . -0.51) \breathe \shape #'((-0.3 . -0.4) (-1.6 . 0.6) (1.7 . 0.5) (0.4 . -0.1)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.8 . -1.1) fis' gis' a' b' \once \override Beam.positions = #'(-0.7 . -1.3) cis'' b' a' gis' fis' e' d' cis' |
  \stemDown \once \override Beam.positions = #'(-2.2 . -1.4) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . 0.00) \breathe \shape #'(((-0.4 . 0.0) (-0.5 . 0.8) (1.0 . -0.0) (-0.3 . 0.6)) ((1.0 . -0.0) (0.8 . -0.3) (-0.2 . 0.1) (-0.0 . -0.1))) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-1.1 . -0.2) gis' a' b' cis'' \once \override Beam.positions = #'(0.1 . -0.4) d'' cis'' b' a' \once \override Beam.positions = #'(-0.8 . -1.5) gis' fis' e' d' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.74))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.47))
%}
  \euterpes-bars "39.61 67.45 94.39 120.67" \euterpes-places "11.14 13.92 15.91 17.79 19.55 21.48 23.24 25.17 26.99 28.87 30.8 32.45 34.15 35.91 37.73 | 40.97 43.59 45.35 47.05 48.76 50.46 52.17 53.7 55.52 57.22 59.1 60.69 62.28 64.04 65.81 | 69.04 71.49 73.19 74.84 76.43 78.08 79.67 81.38 83.08 84.56 86.04 87.85 89.45 90.98 92.63 | 95.98 98.42 100.07 101.66 103.31 105.02 106.61 108.31 109.85 111.38 113.09 114.73 116.27 117.86 119.56"
  \stemDown \once \override Beam.positions = #'(-1.9 . -1.2) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.03) \breathe \shape #'((-0.4 . -0.3) (-1.6 . 0.8) (1.3 . -0.2) (0.1 . -0.1)) Slur fis'16^( gis'] \stemNeutral \once \override Beam.positions = #'(-0.8 . 0.1) a' b' cis'' d'' \once \override Beam.positions = #'(0.6 . -0.3) e'' d'' cis'' b' \once \override Beam.positions = #'(-0.7 . -1.3) a' gis' fis' e' |
  \stemDown \once \override Beam.positions = #'(-1.3 . -0.8) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . 0.14) \breathe \shape #'((-0.3 . -0.0) (-0.0 . 0.9) (1.5 . 0.3) (0.3 . 0.1)) Slur gis'16^( a'] \stemNeutral b' cis'' d'' e'' \once \override Beam.positions = #'(0.8 . 0.1) fis'' e'' d'' cis'' b' a' gis' fis' |
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.8) gis'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.77) \breathe \shape #'((-0.1 . 0.1) (0.1 . 0.8) (1.6 . 0.0) (0.3 . 0.1)) Slur a'16^( b'] \stemNeutral cis'' d'' e'' fis'' \once \override Beam.positions = #'(0.7 . 0.2) gis'' fis'' e'' d'' \once \override Beam.positions = #'(-0.1 . -0.8) cis'' b' a' gis' |
  \stemDown \once \override Beam.positions = #'(-0.3 . 0.0) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . 1.35) \breathe \shape #'(((-0.1 . -0.2) (-0.2 . 0.6) (-0.2 . 0.4) (-0.2 . 0.8)) ((0.8 . -0.0) (0.7 . -0.2) (-0.1 . -0.1) (-0.2 . -0.1))) Slur b'16^( cis''] \stemNeutral d'' e'' fis'' gis'' \once \override Beam.positions = #'(0.8 . 0.7) a'' gis'' fis'' e'' d'' cis'' b' a' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.70))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.43))
%}
  \euterpes-bars "47.45 84.27 120.67" \euterpes-places "11.02 14.43 16.59 18.81 21.14 23.64 26.03 28.36 30.63 32.96 35.29 37.51 39.95 42.22 44.72 | 49.44 52.96 55.07 57.4 59.78 62.17 64.16 66.54 68.7 70.92 73.19 75.24 77.46 79.79 81.94 | 86.55 89.56 91.78 93.82 96.21 98.48 100.53 102.69 104.96 107.29 109.39 111.61 113.94 116.15 118.43"
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.4) gis'8)[  \once \override BreathingSign.extra-offset = #'(-0.23 . 0.37) \breathe \shape #'((-0.6 . -0.4) (0.6 . 1.7) (0.9 . 0.4) (0.2 . 0.3)) Slur a'16^( b'] \stemNeutral \once \override Beam.positions = #'(-0.3 . 0.1) cis'' d'' e'' fis'' \once \override Beam.positions = #'(0.2 . -0.3) gis'' fis'' e'' d'' \once \override Beam.positions = #'(-0.8 . -0.8) cis'' b' a' gis' |
  \stemDown \once \override Beam.positions = #'(-1.1 . -0.8) fis'8)[  \once \override BreathingSign.extra-offset = #'(-0.06 . 0.40) \breathe \shape #'((-0.5 . -0.3) (-1.6 . 1.0) (0.8 . 0.8) (-0.0 . 0.0)) Slur gis'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.4 . 0.1) b' cis'' d'' e'' \once \override Beam.positions = #'(0.2 . -0.3) fis'' e'' d'' cis'' \once \override Beam.positions = #'(-0.4 . -1.0) b' a' gis' fis' |
  \stemDown \once \override Beam.positions = #'(-1.9 . -1.1) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . 0.00) \breathe \shape #'(((-0.5 . -0.3) (0.2 . 1.2) (0.5 . 0.1) (-0.6 . 0.4)) ((1.0 . 0.1) (0.6 . 0.0) (0.7 . -0.2) (-0.1 . -0.2))) Slur fis'16^( gis'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.0) a' b' cis'' d'' \once \override Beam.positions = #'(0.3 . -0.5) e'' d'' cis'' b' a' gis' fis' e' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.28))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.01))
%}
  \euterpes-bars "43.59 77.28 111.15 120.02" \euterpes-places "11.19 14.21 16.31 18.36 20.51 22.45 24.55 26.6 28.75 30.8 32.85 34.84 36.99 39.04 41.14 | 45.63 48.47 50.46 52.68 54.44 56.54 58.65 60.86 62.91 64.95 66.89 68.99 71.03 72.8 75.13 | 79.22 82.29 84.39 86.43 88.31 90.47 92.51 94.56 96.44 98.42 100.75 102.69 104.68 106.66 108.99 | 113.37 117.46"
  \stemDown \once \override Beam.positions = #'(-2.1 . -1.2) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.45 . -0.57) \breathe \shape #'((-0.3 . -0.1) (-1.5 . 0.5) (-1.4 . 0.3) (-0.5 . 0.4)) Slur e'16^( fis'] \stemNeutral \once \override Beam.positions = #'(-1.0 . 0.1) gis' a' b' cis'' \once \override Beam.positions = #'(0.2 . -0.6) d'' cis'' b' a' gis' fis' e' d' |
  \stemDown \once \override Beam.positions = #'(-2.7 . -1.9) cis'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.57) \breathe \shape #'((-0.4 . -0.4) (2.4 . 1.3) (0.8 . -0.2) (-0.2 . 0.3)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.3) fis' gis' a' b' \once \override Beam.positions = #'(0.1 . -1.0) cis'' b' a' gis' \once \override Beam.positions = #'(-1.5 . -2.7) fis' e' d' cis' |
  \stemDown \once \override Beam.positions = #'(-3.5 . -2.5) b8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.63) \breathe \shape #'((-0.3 . -0.5) (-2.5 . -0.2) (-3.2 . -0.0) (-0.3 . -2.6)) Slur cis'16^( d'] \stemNeutral e' fis' gis' a' \once \override Beam.positions = #'(-0.7 . -1.4) b' a' gis' fis' e' d' cis' b |
  a2) r \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.54))
%}
  \euterpes-bars "39.84 67.86 81.38 108.55 120.02" \euterpes-places "12.96 15.23 17.39 19.32 21.76 23.75 26.08 28.41 30.63 32.85 34.95 37.16 | 41.43 43.81 46.03 48.3 50.52 52.68 54.84 57.11 59.1 61.37 63.65 65.81 | 71.32 74.82 78.3 | 84.45 86.38 88.42 90.41 92.34 94.33 96.49 98.54 100.58 102.57 104.56 106.84 | 112.06 115.33 117.8"
  \time 3/4 \repeat volta 2 { \shape #'((-0.2 . -0.4) (0.5 . 0.5) (0.4 . -0.2) (0.1 . 0.2)) Slur a16^\tweak extra-offset #'(-0.38 . 0.16) -\markup \fontsize #-0.2 "4 mal."^\tweak extra-offset #'(-11.63 . -1.89) -\markup \fontsize #0.0 \bold "Accorde."  ^( cis' e' a') \shape #'((0.0 . -0.1) (1.3 . 1.4) (1.6 . -0.4) (0.4 . -0.0)) Slur cis'^( e' a' cis'') \once \override Beam.positions = #'(-1.8 . -0.1) \shape #'((-0.2 . 0.0) (0.5 . 0.5) (0.4 . -0.3) (0.3 . -0.1)) Slur e'^( a' cis'' e'') |
  \once \override Beam.positions = #'(0.6 . -0.4) \shape #'((0.3 . -0.0) (-0.5 . -0.4) (-0.9 . 0.9) (0.3 . 0.1)) Slur a''16^( e'' cis'' a') \once \override Beam.positions = #'(0.1 . -1.8) \shape #'((-0.1 . 0.1) (-0.3 . -0.3) (-1.1 . 1.0) (0.1 . 0.2)) Slur e''^( cis'' a' e') \once \override Beam.positions = #'(-0.2 . -2.6) \shape #'((-0.0 . -0.1) (-0.8 . -0.4) (-1.1 . 1.0) (0.0 . 0.4)) Slur cis''^( a' e' cis') |
  }
  \once \omit Staff.TimeSignature \time 4/4 a4 r r2 |
  \once \omit Staff.TimeSignature \time 3/4 \repeat volta 2 { \shape #'((-0.4 . -0.1) (1.7 . 0.9) (2.0 . -0.6) (0.3 . 0.5)) Slur a16^\tweak extra-offset #'(-0.32 . -0.67) -\markup \fontsize #-0.2 "4 mal." ^( cis' e' a' \once \override Beam.positions = #'(-1.2 . 0.5) cis'' e'' a'' e'' \once \override Beam.positions = #'(-0.3 . -2.5) cis'' a' e' cis') |
  }
  \once \omit Staff.TimeSignature \time 4/4 a4 r r2 \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 147.33))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.06))
%}
  \euterpes-bars "55.02 68.65 105.48 120.02" \euterpes-places "13.7 16.2 18.75 22.56 25.91 28.07 30 33.3 36.26 38.7 40.97 43.47 45.92 48.36 50.63 52.96 | 59.9 64.61 | 72.23 74.27 76.38 78.59 80.81 82.85 85.07 87.23 89.28 91.32 93.54 95.98 97.91 99.96 101.83 103.88 | 108.6 112.86 116.5"
  \once \override Staff.KeySignature.extra-offset = #'(0.25 . 0) \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \repeat volta 2 { \shape #'((-0.4 . -0.1) (-0.8 . -2.3) (-1.1 . 2.0) (0.4 . -0.1)) Slur ais16^\tweak extra-offset #'(-0.49 . -0.82) -\markup \fontsize #-0.2 "4 mal." ^( cis' e' g' \once \override Beam.positions = #'(-1.2 . -0.2) ais' cis'' e'' \once \override Accidental.extra-offset = #'(-0.28 . -0.11) g'' \once \override Beam.positions = #'(0.2 . -0.9) ais'' g'' e'' cis'' \once \override Beam.positions = #'(-1.3 . -2.5) ais' g' e' cis') |
  }
  \once \override Accidental.extra-offset = #'(-0.28 . -0.11) ais2 r^\tweak extra-offset #'(-0.11 . -0.11) \fermata |
  \repeat volta 2 { \shape #'((-0.3 . -0.0) (5.2 . 0.7) (1.1 . -0.1) (0.3 . 0.9)) Slur b16^\tweak extra-offset #'(-0.09 . -0.48) -\markup \fontsize #-0.2 "4 mal." ^( d' e' gis' \once \override Beam.positions = #'(-1.2 . -0.0) b' d'' e'' gis'' \once \override Beam.positions = #'(-0.1 . -1.4) e'' d'' b' gis' \once \override Beam.positions = #'(-2.8 . -4.0) e' d' b gis) |
  }
  \shape #'((-0.1 . 2.1) (0.6 . 2.1) (0.8 . 0.5) (0.3 . -0.1)) Slur e4^( e') a2^\tweak extra-offset #'(-0.11 . -1.19) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.75))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.48))
%}
  \euterpes-bars "43.59 66.77 98.71 120.08" \euterpes-places "12.9 14.72 16.59 18.47 20.51 22.56 24.55 26.2 28.02 30.12 31.88 33.81 35.8 37.62 39.44 41.43 | 45.35 47.22 49.04 50.97 52.85 54.67 56.66 58.59 60.58 63.73 | 68.36 70.47 72.4 74.16 76.03 78.02 80.07 81.72 83.59 85.52 87.46 89.33 91.26 93.14 95.07 96.83 | 100.41 102.29 104.05 105.93 107.97 109.56 111.32 113.14 115.02 117.89"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \shape #'((-0.4 . -0.7) (-3.5 . 0.0) (0.4 . 0.4) (-0.1 . -0.2)) Slur a16^\tweak extra-offset #'(-11.74 . 0.47) -\markup \fontsize #-0.4 \bold "Terzen." ^( cis' b d' cis' e' d' fis' \once \override Beam.positions = #'(-1.9 . -1.4) e' gis' fis' a' \once \override Beam.positions = #'(-1.2 . -0.7) gis' b' a' cis'' |
  \once \override Beam.positions = #'(-0.4 . -0.0) b' d'' cis'' e'' d'' fis'' e''
  % facsimile only: begin
  _\tweak extra-offset #'(1.50 . -5.05) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  gis'' a''4) r |
  \shape #'((0.0 . -0.3) (2.1 . -0.2) (-0.3 . 2.0) (-0.1 . 0.1)) Slur a''16^( fis'' gis'' e'' fis'' d'' e'' cis'' \once \override Beam.positions = #'(-0.3 . -0.8) d'' b' cis'' a' b' gis' a' fis' |
  \once \override Beam.positions = #'(-1.8 . -2.1) gis' e' fis' d' \once \override Beam.positions = #'(-2.3 . -2.8) e' cis' d' b a4) r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
