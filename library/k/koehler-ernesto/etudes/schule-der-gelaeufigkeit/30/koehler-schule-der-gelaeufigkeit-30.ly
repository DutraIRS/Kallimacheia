\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 30 of this edition (Jul. Heinr. Zimmermann, 1898), pages 22 to 23 of the scan.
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
  right-margin = 9.52\mm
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

\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.6)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.68)
  \override Staff.KeySignature.padding = #0.1
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #1
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.60))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.00))
%}
  \euterpes-bars "44.76 83.09 120.8" \euterpes-places "10.64 13.59 15.41 18.09 19.68 21.21 23.83 25.71 28.72 30.6 33.61 35.43 38.39 42.14 | 47.55 49.6 52.44 54.37 56.19 59.32 61.25 64.16 66.09 69.1 70.92 73.77 76.84 80.48 | 85.31 88.27 90.26 92.31 95.27 97.03 99.99 101.86 104.76 106.47 108.63 111.42 114.43 117.96"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.8 . 0) \time 4/4 \shape #'((-0.5 . 0.1) (-4.0 . -0.5) (1.1 . -0.6) (0.3 . 0.5)) Slur \once \override Hairpin.shorten-pair = #'(0.07 . -0.38) \once \override Hairpin.rotation = #'(2.59 -1 0) d16
  % facsimile only: begin
  ^\tweak extra-offset #'(-10.16 . 6.86) -\markup \fontsize #-0.6 \bold "24"
  % facsimile only: end
  -\tweak extra-offset #'(0.00 . -0.40) \<_( \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis e eis fis g gis a \stemUp \once \override Beam.positions = #'(2.9 . 3.7) ais b bis cis' \stemNeutral \once \override Beam.positions = #'(4.0 . 2.7) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'!8)\! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d |
  \once \override Beam.positions = #'(1.0 . 1.8) \shape #'((-0.1 . -0.3) (0.6 . 1.1) (3.2 . -1.3) (-0.2 . -1.4)) Slur \once \override Hairpin.shorten-pair = #'(-0.21 . -0.29) \once \override Hairpin.rotation = #'(1.60 -1 0) dis16-\tweak extra-offset #'(0.00 . -0.63) \<^( e eis fis g \once \override Accidental.extra-offset = #'(-0.28 . -0.17) gis a ais \once \override Beam.positions = #'(-3.0 . -2.8) b bis cis' d'! \once \override Beam.positions = #'(4.0 . 2.8) dis'8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.00) dis! |
  \shape #'((0.7 . 0.5) (1.2 . -0.2) (-0.8 . -0.2) (-0.6 . -0.1)) Slur \once \override Hairpin.shorten-pair = #'(-0.03 . -0.42) \once \override Hairpin.rotation = #'(2.04 -1 0) e16-\tweak extra-offset #'(0.00 . -0.74) \<^( eis fis g \once \override Beam.positions = #'(2.6 . 3.0) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) gis a ais b \once \override Beam.positions = #'(-2.8 . -1.9) bis cis' d' dis' \once \override Beam.positions = #'(4.4 . 3.0) e'!8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.56))
%}
  \euterpes-bars "47.6 83.72 121.12" \euterpes-places "9.56 11.72 13.71 16.89 18.94 22.01 24.12 27.36 29.23 31.4 34.52 37.65 40.55 44.48 | 49.88 51.87 54.77 56.53 59.61 61.31 64.27 66.26 68.14 71.38 73.14 76.04 77.92 80.82 | 85.94 88.95 90.89 93.79 95.55 98.56 100.73 102.55 105.5 107.21 110.11 111.99 114.94 118.36"
  \shape #'((0.2 . 0.0) (-3.1 . -0.8) (-0.8 . 1.0) (-0.1 . -0.3)) Slur \once \override Hairpin.rotation = #'(0.41 -1 0) eis16-\tweak extra-offset #'(0.00 . -0.06) \<^( fis g \once \override Accidental.extra-offset = #'(-0.28 . -0.11) gis a \once \override Accidental.extra-offset = #'(-0.23 . -0.11) ais b \once \override Accidental.extra-offset = #'(-0.23 . -0.11) bis cis' d' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) dis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) e'! \once \override Beam.positions = #'(4.5 . 2.9) eis'8)\! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) eis! |
  \shape #'((0.1 . -0.1) (-1.1 . -0.6) (-0.5 . 0.4) (-0.2 . -0.6)) Slur \once \override Hairpin.shorten-pair = #'(0.08 . 0.42) \once \override Hairpin.rotation = #'(0.11 -1 0) fis16-\tweak extra-offset #'(0.00 . 0.51) \<^( g gis a \stemUp \once \override Beam.positions = #'(3.1 . 3.9) ais b bis cis' \stemNeutral d' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis' e' eis' fis'8)\! fis |
  \shape #'((0.0 . -0.4) (0.5 . 0.2) (2.3 . -1.0) (-0.0 . 0.0)) Slur \once \override Hairpin.rotation = #'(1.19 -1 0) g16-\tweak extra-offset #'(0.00 . -0.74) \<^( \once \override Accidental.extra-offset = #'(-0.28 . -0.17) gis a ais \once \override Beam.positions = #'(-2.8 . -2.6) b \once \override Accidental.extra-offset = #'(-0.23 . 0.00) bis cis' d' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis' e' eis' fis' \once \override Beam.positions = #'(-1.9 . -3.5) \once \override Accidental.extra-offset = #'(-0.28 . 0.06) g'!8)\! \once \override Accidental.extra-offset = #'(-0.23 . 0.17) g |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.10))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.20))
%}
  \euterpes-bars "45.78 83.61 121.2" \euterpes-places "9.67 11.49 14.45 16.44 19.34 21.21 23.21 26.28 28.04 31.05 32.99 36 39.02 42.66 | 47.95 51.02 52.72 55.74 57.61 59.55 62.62 64.5 67.45 69.39 71.32 74.28 77.12 80.82 | 86.45 88.27 91.17 93.05 95.04 98.05 100.04 103.06 104.71 106.53 109.37 111.99 114.66 118.3"
  \once \override Beam.positions = #'(2.6 . 3.1) \shape #'((0.1 . -0.2) (-2.3 . -0.8) (1.1 . -0.2) (-0.1 . 0.0)) Slur \once \override Hairpin.rotation = #'(0.11 -1 0) gis16-\tweak extra-offset #'(0.00 . -0.17) \<^( a \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais b \once \override Beam.positions = #'(-2.9 . -2.1) bis cis' d' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis' \once \override Beam.positions = #'(-2.0 . -1.8) e' eis' fis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! gis'8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.00) gis! |
  \shape #'((0.0 . -0.1) (-1.2 . -0.4) (-0.7 . 0.7) (-0.3 . -0.1)) Slur \once \override Hairpin.rotation = #'(-0.11 -1 0) a16-\tweak extra-offset #'(0.00 . 0.17) \<^( ais b \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bis cis' d' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis' e' eis' fis' g' gis' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) a'!8)\! \once \override Accidental.extra-offset = #'(-0.34 . 0.06) a |
  \shape #'((-0.3 . -0.0) (0.6 . 0.4) (-2.3 . -0.0) (-0.1 . -0.6)) Slur \once \override Hairpin.rotation = #'(1.34 -1 0) ais16-\tweak extra-offset #'(0.00 . -0.23) \<^( b bis cis' d' dis' e' eis' fis' g' gis' a'! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) ais'8)\! ais! |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.31))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.76))
%}
  \euterpes-bars "45.96 85.37 121.17" \euterpes-places "9.56 12.57 14.33 16.49 19.68 21.5 24.57 26.73 28.49 31.57 33.5 36.46 39.47 43.17 | 48.91 50.9 53.06 56.02 57.9 60.97 62.96 65.07 68.14 69.96 73.14 76.04 79 82.75 | 87.59 89.64 92.76 94.75 97.6 99.47 101.47 104.14 105.9 108.8 110.57 113.64 115.51 118.24"
  \once \override Beam.positions = #'(-2.9 . -2.7) \shape #'((-0.3 . -0.2) (-2.3 . -1.3) (1.5 . 0.5) (0.1 . -0.1)) Slur \once \override Hairpin.rotation = #'(0.63 -1 0) b16-\tweak extra-offset #'(0.00 . -0.29) \<^( bis cis' d' dis' e' eis' fis' g' gis' a' ais' \once \override Beam.positions = #'(-1.9 . -3.0) \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b'!8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b |
  \once \override Beam.positions = #'(-3.0 . -2.3) \shape #'((0.6 . 0.6) (3.6 . 1.2) (1.6 . -0.3) (0.1 . -0.7)) Slur \once \override Hairpin.rotation = #'(0.42 -1 0) bis16-\tweak extra-offset #'(0.00 . -0.17) \<^( cis' d' dis' \once \override Beam.positions = #'(-1.9 . -1.8) e' eis' fis' g' \once \override Beam.positions = #'(-0.9 . -0.1) gis' a' ais' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) b'! \once \override Beam.positions = #'(-2.2 . -3.3) bis'8)\! \once \override Accidental.extra-offset = #'(-0.34 . 0.00) bis! |
  \shape #'((-0.1 . -0.1) (-1.0 . -0.3) (-2.4 . -0.9) (-0.4 . -0.4)) Slur \once \override Hairpin.shorten-pair = #'(-0.27 . -0.02) \once \override Hairpin.rotation = #'(1.78 -1 0) cis'16-\tweak extra-offset #'(0.00 . -1.03) \<^( d' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) dis' e' eis' fis' g' gis' a' ais' b' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bis' \once \override Beam.positions = #'(-1.1 . -3.0) cis''8)\! cis' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.62))
%}
  \euterpes-bars "47.26 85.09 121.09" \euterpes-places "9.56 12.68 14.67 17.63 19.62 21.73 24.85 26.79 29.92 31.91 35.04 37.25 40.27 44.25 | 49.82 51.7 54.66 56.59 58.52 61.43 63.07 66.03 67.91 70.92 72.86 75.81 78.66 82.36 | 87.19 90.09 91.8 93.45 96.18 98 100.9 102.66 105.5 107.21 109.09 111.93 114.77 118.24"
  \shape #'((-0.0 . -0.4) (-0.8 . 0.5) (1.5 . -0.2) (0.2 . 0.0)) Slur \once \override Hairpin.rotation = #'(0.10 -1 0) d'16-\tweak extra-offset #'(0.00 . 0.17) \<^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis' e' eis' fis' g' gis' a' \once \override Accidental.extra-offset = #'(-0.23 . -0.17) ais' b' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bis' cis'' \once \override Beam.positions = #'(-0.3 . -1.9) \once \override Accidental.extra-offset = #'(-0.28 . 0.06) d''!8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.11) d' |
  \shape #'((-1.9 . -0.9) (3.8 . 1.7) (2.3 . -1.2) (-0.3 . -0.5)) Slur \once \override Hairpin.rotation = #'(0.54 -1 0) dis'16-\tweak extra-offset #'(0.00 . -0.06) \<^( e' eis' fis' g' gis' a' \once \override Accidental.extra-offset = #'(-0.23 . -0.17) ais' b' bis' cis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d''! \once \override Beam.positions = #'(-0.4 . -2.1) dis''8)\! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis'! |
  \once \override Beam.positions = #'(-1.8 . -1.8) \shape #'((0.0 . -0.2) (-2.0 . -0.3) (0.0 . 1.0) (0.2 . 0.0)) Slur \once \override Hairpin.shorten-pair = #'(-0.60 . 0.01) \once \override Hairpin.rotation = #'(0.79 -1 0) e'16-\tweak extra-offset #'(0.00 . 0.06) \<^( eis' fis' g' \once \override Beam.positions = #'(-0.9 . -0.3) gis' a' ais' b' bis' cis'' d'' dis'' \once \override Beam.positions = #'(-0.2 . -1.8) \once \override Accidental.extra-offset = #'(-0.34 . 0.06) e''!8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.23))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.39))
%}
  \euterpes-bars "45.96 82.87 121.09" \euterpes-places "9.84 11.66 13.76 16.72 18.6 21.5 23.26 26.33 28.15 30.31 33.33 36.17 39.24 42.77 | 48.06 50.05 53.12 55.11 58.24 60.12 63.02 65.07 67.11 70.18 72.06 74.96 76.95 79.8 | 85.2 88.1 89.98 92.99 94.92 98 99.76 101.81 104.88 106.64 109.6 111.59 114.43 118.19"
  \shape #'((-0.2 . -0.0) (-1.0 . 0.3) (-0.2 . 0.2) (0.1 . -0.5)) Slur \once \override Hairpin.rotation = #'(0.11 -1 0) eis'16-\tweak extra-offset #'(0.00 . 0.34) \<^( fis' g' gis' a' ais' b' bis' cis'' d'' dis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) e''! \once \override Beam.positions = #'(-0.9 . -2.0) eis''8)\! eis'! |
  \shape #'((0.0 . -0.1) (-0.8 . 0.1) (1.5 . 0.2) (0.0 . -0.0)) Slur \once \override Hairpin.shorten-pair = #'(-0.26 . 0.01) \once \override Hairpin.rotation = #'(0.43 -1 0) fis'16-\tweak extra-offset #'(0.00 . 0.06) \<^( g' gis' a' ais' b' \once \override Accidental.extra-offset = #'(-0.17 . -0.23) bis' cis'' d'' dis'' e'' eis'' \once \override Beam.positions = #'(0.1 . -1.1) fis''8)\! fis' |
  \shape #'((-0.3 . -0.3) (-1.1 . 0.3) (2.7 . -0.2) (0.1 . -0.2)) Slur \once \override Hairpin.shorten-pair = #'(-0.72 . -0.03) \once \override Hairpin.rotation = #'(-0.32 -1 0) g'16-\tweak extra-offset #'(0.00 . 0.45) \<^( gis' a' ais' b' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) bis' cis'' d'' \once \override Accidental.extra-offset = #'(-0.11 . -0.28) dis'' e'' eis'' fis'' \once \override Beam.positions = #'(0.2 . -0.9) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g''!8)\! \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.46))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.97))
%}
  \euterpes-bars "45.56 81.67 121.14" \euterpes-places "9.9 11.77 14.79 16.66 19.62 21.5 23.32 26.39 28.1 31.28 32.99 36.06 39.07 42.94 | 47.66 50.62 52.44 55.51 57.39 59.26 62.28 64.21 67.28 69.05 71.09 74.11 76.9 79.51 | 84 87.13 90.15 92.19 95.32 97.37 100.38 103.51 105.39 108.4 110.34 113.41 115.29 118.13"
  \once \override Staff.KeySignature.extra-offset = #'(0.26 . 0) \once \override Beam.positions = #'(-0.8 . -0.2) \shape #'((-0.4 . -0.2) (-3.2 . -1.0) (2.4 . 0.2) (-0.3 . -0.6)) Slur \once \override Hairpin.rotation = #'(-0.54 -1 0) gis'16-\tweak extra-offset #'(0.00 . 0.63) \<^( a' \once \override Accidental.extra-offset = #'(-0.11 . -0.23) ais' b' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) bis' cis'' d'' dis'' \once \override Beam.positions = #'(0.2 . 0.8) e'' eis'' fis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) g''! \once \override Beam.positions = #'(0.2 . -0.9) gis''8)\! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gis'! |
  \shape #'((-0.0 . -0.2) (-0.9 . -0.1) (-2.7 . -0.4) (-0.5 . -0.3)) Slur \once \override Hairpin.shorten-pair = #'(0.31 . 0.59) \once \override Hairpin.rotation = #'(0.32 -1 0) a'16-\tweak extra-offset #'(0.00 . 0.17) \<^( \once \override Accidental.extra-offset = #'(-0.23 . -0.17) ais' b' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) bis' cis'' d'' dis'' e'' \once \override Beam.positions = #'(0.2 . 0.8) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) eis'' fis'' g'' gis'' \once \override Beam.positions = #'(0.6 . -0.2) \once \override Accidental.extra-offset = #'(-0.17 . -0.34) a''!8)\! a' |
  \shape #'((0.0 . -0.2) (-1.4 . 0.1) (0.6 . 1.2) (-0.2 . -0.1)) Slur \once \override Hairpin.rotation = #'(-0.50 -1 0) a''16-\tweak extra-offset #'(0.00 . 0.29) \>^( gis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) g'' fis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) f'' e'' dis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c'' b' bes' \once \override Beam.positions = #'(-0.2 . 0.7) a'8)\! a''-\tweak extra-offset #'(0.11 . 0.31) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.39))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.25))
%}
  \euterpes-bars "46.52 85.82 121.14" \euterpes-places "9.84 12.8 14.67 17.63 19.45 22.41 25.25 27.3 30.2 32.08 35.04 36.68 39.81 43.57 | 49.42 51.36 54.37 56.14 59.09 61.88 63.64 66.83 68.59 71.61 73.6 76.55 79.4 83.27 | 87.76 90.72 92.48 95.27 98.05 99.47 102.2 103.85 106.75 108.4 111.08 113.47 116.31 119.38"
  \shape #'((-0.1 . -0.2) (-1.5 . 1.1) (2.1 . 1.0) (0.1 . -0.3)) Slur \once \override Hairpin.rotation = #'(0.10 -1 0) gis''16-\tweak extra-offset #'(0.00 . 0.11) \>^( \once \override Accidental.extra-offset = #'(-0.40 . -0.06) g'' fis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.11) f'' e'' \once \override Accidental.extra-offset = #'(-0.23 . -0.17) dis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.11) c'' b' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) bes' a' \once \override Beam.positions = #'(-0.8 . 0.1) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) gis'8)\! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) gis''-\tweak extra-offset #'(0.01 . 0.27) -. |
  \once \override Beam.positions = #'(0.6 . 0.2) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) \shape #'((-0.0 . 0.2) (0.3 . 0.8) (1.6 . -0.5) (-0.5 . 0.0)) Slur \once \override Hairpin.rotation = #'(0.31 -1 0) g''!16-\tweak extra-offset #'(0.00 . 0.11) \>^( fis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) f'' e'' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) dis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) c'' \once \override Beam.positions = #'(-0.1 . -0.9) b' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) bes' a' gis' \once \override Beam.positions = #'(-0.8 . 0.1) \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g'8)\! \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g''!-\tweak extra-offset #'(-0.02 . 0.28) -. |
  \once \override Beam.positions = #'(0.8 . 0.1) \shape #'((0.3 . 0.2) (0.5 . 0.5) (1.0 . -0.2) (0.2 . 0.1)) Slur \once \override Hairpin.rotation = #'(-0.11 -1 0) fis''16-\tweak extra-offset #'(0.00 . 0.17) \>^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f'' e'' \once \override Accidental.extra-offset = #'(-0.17 . -0.23) dis'' \once \override Beam.positions = #'(0.6 . 0.2) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d'' cis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) c'' b' bes' a' gis' g' \once \override Beam.positions = #'(-1.1 . -0.0) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) fis'!8)\! \once \override Accidental.extra-offset = #'(-0.23 . -0.17) fis''-\tweak extra-offset #'(0.14 . 0.35) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.90))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.11))
%}
  \euterpes-bars "46.18 82.64 121.2" \euterpes-places "9.84 11.72 14.62 17.52 19.22 22.07 23.94 26.85 28.61 31.57 34.18 37.03 39.81 43.57 | 48.12 51.19 53.92 55.62 58.52 60.29 63.07 64.95 67.85 70.64 72.35 75.25 76.9 79.91 | 85.31 88.21 90.09 92.93 94.75 97.83 99.82 102.83 105.5 107.44 110.34 112.04 115 118.64"
  \once \override Accidental.extra-offset = #'(-0.34 . 0.00) \shape #'((-0.1 . -0.3) (-1.5 . 0.1) (0.5 . 0.2) (-0.4 . -0.0)) Slur \once \override Hairpin.rotation = #'(0.31 -1 0) f''16-\tweak extra-offset #'(0.00 . 0.23) \>^( e'' \once \override Accidental.extra-offset = #'(-0.17 . -0.23) dis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) c'' b' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes' \once \override Beam.positions = #'(-0.2 . -0.9) a' gis' g' fis'! \once \override Beam.positions = #'(-1.2 . 0.2) \once \override Accidental.extra-offset = #'(-0.28 . 0.11) f'8)\! \once \override Accidental.extra-offset = #'(-0.40 . -0.17) f''!-\tweak extra-offset #'(-0.04 . 0.17) -. |
  \shape #'((0.0 . -0.1) (0.2 . -0.0) (-1.0 . 0.8) (-0.1 . 0.1)) Slur \once \override Hairpin.rotation = #'(0.11 -1 0) e''16-\tweak extra-offset #'(0.00 . 0.00) \>^( dis'' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) c'' b' bes' a' gis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g' fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.23) f' \once \override Beam.positions = #'(-1.5 . -0.4) e'8)\! e''-\tweak extra-offset #'(-0.08 . 0.33) -. |
  \shape #'((-0.1 . 0.2) (-1.6 . 0.9) (0.9 . 0.7) (0.1 . 0.1)) Slur \once \override Hairpin.rotation = #'(-0.42 -1 0) dis''16-\tweak extra-offset #'(0.00 . 0.17) \>^( \once \override Accidental.extra-offset = #'(-0.34 . -0.06) d'' cis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) c'' \once \override Beam.positions = #'(-0.0 . -0.8) b' bes' a' gis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g' fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) f' e' \once \override Beam.positions = #'(-1.9 . -0.3) dis'8)\! \once \override Accidental.extra-offset = #'(-0.23 . -0.11) dis''-\tweak extra-offset #'(-0.10 . 0.44) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.47))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.03))
%}
  \euterpes-bars "44.87 83.32 121.2" \euterpes-places "9.84 11.49 14.39 16.21 19.22 21.04 23.94 26.73 28.21 30.94 32.87 35.89 38.68 42.32 | 46.98 49.77 51.64 54.66 56.42 59.15 62.05 63.81 66.54 68.31 71.38 73.99 76.84 80.59 | 85.71 87.42 90.26 92.08 94.92 97.77 99.42 102.49 104.02 106.87 109.48 111.99 114.72 118.53"
  \once \override Beam.positions = #'(0.5 . 0.2) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.0 . 0.1) (-1.5 . 0.2) (0.6 . 1.1) (-0.2 . -0.0)) Slur \once \override Hairpin.rotation = #'(-0.22 -1 0) d''!16-\tweak extra-offset #'(0.00 . 0.23) \>^( cis'' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) c'' b' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) bes' a' gis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g' \once \override Beam.positions = #'(-1.4 . -2.0) fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.17) f' e' dis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) d'8)\! \once \override Accidental.extra-offset = #'(-0.40 . 0.00) d''!-\tweak extra-offset #'(0.03 . 0.21) -. |
  \shape #'((-0.1 . 0.0) (-2.7 . 0.6) (1.2 . 1.4) (0.4 . -0.1)) Slur \once \override Hairpin.shorten-pair = #'(0.30 . -0.21) \once \override Hairpin.rotation = #'(-0.42 -1 0) cis''16-\tweak extra-offset #'(0.00 . 0.17) \>^( \once \override Accidental.extra-offset = #'(-0.40 . 0.06) c'' b' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) bes' a' gis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g' fis' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) f' e' dis' d' \once \override Beam.positions = #'(-2.7 . -1.1) cis'!8)\! \once \override Accidental.extra-offset = #'(-0.28 . -0.11) cis''-\tweak extra-offset #'(0.10 . 0.09) -. |
  \shape #'((-0.1 . -0.1) (-1.6 . 0.3) (-0.9 . 0.8) (-0.0 . -0.2)) Slur \once \override Hairpin.shorten-pair = #'(0.07 . -0.49) \once \override Hairpin.rotation = #'(-0.65 -1 0) c''16-\tweak extra-offset #'(0.00 . 0.46) \>^( b' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) bes' a' \once \override Beam.positions = #'(-1.2 . -1.1) gis' g' fis' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) f' e' dis' d' cis'! \once \override Beam.positions = #'(-2.9 . -1.3) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c'8)\! \once \override Accidental.extra-offset = #'(-0.34 . -0.17) c''!-\tweak extra-offset #'(0.07 . 0.27) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.91))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "35.83 63.76 90.49 121.14" \euterpes-places "9.73 12.17 13.37 15.64 17.8 18.88 21.04 22.24 24.57 26.67 27.7 29.97 32.25 34.47 | 38.05 39.36 41.75 43.96 44.99 47.21 48.29 50.68 52.84 53.86 56.02 58.18 60.52 62.68 | 64.84 67.45 69.73 70.87 73.03 74.11 76.5 78.72 79.74 81.9 82.92 85.37 86.79 89.01 | 92.93 95.21 96.57 98.91 100.04 102.66 104.93 106.13 108.52 109.77 112.33 113.64 116.31 118.93"
  \shape #'((0.1 . 0.2) (-0.3 . 0.6) (0.9 . -0.0) (-0.2 . -0.0)) Slur \once \override Hairpin.rotation = #'(0.56 -1 0) b'16-\tweak extra-offset #'(0.00 . 0.00) \>^( bes' a' gis' g' fis' f' e' \once \override Beam.positions = #'(-2.7 . -2.6) dis' d' cis' c' \once \override Beam.positions = #'(-2.6 . -1.9) b!8)\! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b'-\tweak extra-offset #'(-0.12 . 0.23) -. |
  \once \override Beam.positions = #'(-0.4 . -0.9) \shape #'((0.2 . -0.2) (-0.2 . 0.3) (1.0 . 0.5) (-0.0 . -0.5)) Slur \once \override Hairpin.shorten-pair = #'(0.41 . -0.03) \once \override Hairpin.rotation = #'(-0.84 -1 0) bes'16-\tweak extra-offset #'(0.00 . 0.23) \>^( a' gis' g' \once \override Beam.positions = #'(-1.2 . -1.9) fis' f' e' dis' \once \override Beam.positions = #'(-2.6 . -2.9) d' cis' c' b!
  % facsimile only: begin
  _\tweak extra-offset #'(0.59 . -3.30) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  \once \override Beam.positions = #'(-2.6 . -1.7) bes8)\! bes'!-\tweak extra-offset #'(0.01 . 0.12) -. |
  \once \override Beam.positions = #'(-0.1 . -1.0) \shape #'((-0.1 . -0.1) (-0.5 . 0.2) (-0.1 . 0.1) (0.3 . 0.0)) Slur \once \override Hairpin.shorten-pair = #'(0.41 . 0.02) \once \override Hairpin.rotation = #'(-0.86 -1 0) a'16-\tweak extra-offset #'(0.00 . 0.34) \>^( gis' g' fis' f' e' dis' d' cis' c' b bes \once \override Beam.positions = #'(-3.2 . -2.2) a8)\! a'-\tweak extra-offset #'(0.05 . 0.26) -. |
  \once \override Beam.positions = #'(-1.1 . -1.1) \shape #'((-0.2 . -0.6) (-1.9 . 0.0) (-0.5 . 0.2) (-0.0 . -0.4)) Slur \once \override Hairpin.rotation = #'(-1.20 -1 0) gis'16-\tweak extra-offset #'(0.00 . 0.56) \>^( g' fis' f' e' dis' d' cis' c' b bes a \once \override Beam.positions = #'(-3.6 . -2.5) gis8)\! gis'-\tweak extra-offset #'(-0.02 . 0.19) -. |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.37))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.14))
%}
  \euterpes-bars "44.15 82.21 121.3" \euterpes-places "9.56 11.38 14.17 15.76 18.72 21.51 23.1 25.94 27.71 30.5 32.26 35.16 38.01 41.93 | 46.71 49.67 51.49 54.16 56.78 58.54 61.45 63.1 65.88 67.59 70.55 73.17 76.01 79.42 | 85 86.82 89.61 92.28 94.1 96.95 98.54 101.22 103.15 105.99 108.84 111.8 114.76 118.45"
  \once \override Accidental.extra-offset = #'(-0.28 . 0.00) \shape #'((-0.2 . -0.2) (-3.5 . -0.9) (1.1 . 1.4) (0.0 . -1.4)) Slur \once \override Hairpin.shorten-pair = #'(-0.06 . 0.29) \once \override Hairpin.rotation = #'(-2.09 -1 0) g'!16-\tweak extra-offset #'(0.00 . 1.14) \>^( fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) f' e' \once \override Beam.positions = #'(-2.2 . -2.8) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) dis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d' cis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c' \once \override Beam.positions = #'(3.0 . 2.6) b bes a gis \once \override Beam.positions = #'(-3.9 . -2.6) \once \override Accidental.extra-offset = #'(-0.34 . 0.11) g8)\! \once \override Accidental.extra-offset = #'(-0.34 . 0.00) g'!-\tweak extra-offset #'(-0.00 . 0.25) -. |
  \shape #'((-0.2 . -0.1) (-2.6 . 0.4) (0.9 . 1.0) (-0.3 . -2.2)) Slur \once \override Hairpin.rotation = #'(-2.78 -1 0) fis'16-\tweak extra-offset #'(0.00 . 1.65) \>^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f' e' dis' \once \override Beam.positions = #'(-2.4 . -3.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d' cis' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) c' b \once \override Beam.positions = #'(3.0 . 2.6) bes a \once \override Accidental.extra-offset = #'(-0.23 . -0.17) gis g \once \override Beam.positions = #'(-4.5 . -3.1) fis!8)\! fis'-\tweak extra-offset #'(-0.01 . 0.21) -. |
  \once \override Accidental.extra-offset = #'(-0.28 . 0.17) \shape #'((-0.1 . -0.1) (-1.4 . 0.1) (0.8 . 0.5) (-0.3 . -1.1)) Slur \once \override Hairpin.rotation = #'(-2.00 -1 0) f'16-\tweak extra-offset #'(0.00 . 0.97) \>^( e' dis' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d' cis' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c' b bes a gis g fis! \once \override Beam.positions = #'(-4.2 . -2.7) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) f8)\! \once \override Accidental.extra-offset = #'(-0.28 . 0.06) f'!
  % facsimile only: begin
  ^\tweak extra-offset #'(1.11 . 6.10) -\markup \fontsize #-1.0 \bold "25"
  % facsimile only: end
  -\tweak extra-offset #'(-0.07 . 0.20) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.52))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.29))
%}
  \euterpes-bars "40.68 75.73 112.08 120.67" \euterpes-places "9.22 11.72 14.34 15.82 18.55 20.08 22.7 24.35 26.97 29.64 31.29 33.97 35.67 38.18 | 43.3 45.8 47.51 50.07 51.6 54.28 55.7 58.37 61.1 62.53 65.2 66.91 69.7 73 | 78.4 80.16 83.01 84.77 87.56 89.32 92.11 94.73 96.72 99.39 101.04 103.78 106.85 109.24 | 116.35"
  \shape #'((-0.1 . -0.1) (-1.3 . -0.1) (2.8 . -0.0) (0.5 . -0.6)) Slur \once \override Hairpin.rotation = #'(-2.00 -1 0) e'16-\tweak extra-offset #'(0.00 . 0.74) \>^( dis' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) d' cis' \once \override Beam.positions = #'(-2.6 . -3.4) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c' b bes a gis \once \override Accidental.extra-offset = #'(-0.23 . 0.11) g fis f \once \override Beam.positions = #'(3.2 . 4.2) e8)\! e'-\tweak extra-offset #'(-0.04 . -0.10) -. |
  \once \override Beam.positions = #'(-2.2 . -2.7) \shape #'((-1.7 . -0.9) (-1.3 . -2.1) (-10.3 . 3.5) (-0.6 . -0.2)) Slur \once \override Hairpin.rotation = #'(-0.59 -1 0) dis'16-\tweak extra-offset #'(0.00 . 0.45) \>^( d' cis' c' \once \override Beam.positions = #'(2.8 . 2.0) b bes a gis \once \override Beam.positions = #'(2.1 . 1.3) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g fis f e \once \override Beam.positions = #'(2.8 . 4.0) dis8)\! dis'-\tweak extra-offset #'(-0.11 . 0.07) -. |
  \once \override Beam.positions = #'(-2.4 . -2.9) \once \override Accidental.extra-offset = #'(-0.28 . 0.11) \shape #'((-0.1 . -0.2) (-2.6 . -0.8) (-0.9 . 1.7) (-0.3 . 0.2)) Slur \once \override Hairpin.shorten-pair = #'(-0.05 . -0.56) \once \override Hairpin.rotation = #'(-1.54 -1 0) d'!16-\tweak extra-offset #'(0.00 . 0.57) \>^( cis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) c' b \once \override Beam.positions = #'(3.1 . 2.7) bes a gis g fis f e dis \once \override Beam.positions = #'(2.9 . 3.8) d8)\! d'-\tweak extra-offset #'(0.02 . 0.04) -. |
  d'1^\tweak extra-offset #'(-0.23 . -0.14) \fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
