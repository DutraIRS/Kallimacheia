\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 31 of this edition (Jul. Heinr. Zimmermann, 1898), page 23 of the scan.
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
  right-margin = 9.07\mm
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.71)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.82)
  \override Staff.KeySignature.padding = #0.13
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #1
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.64))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.00))
%}
  \euterpes-bars "63.67 121.24" \euterpes-places "10.81 13.48 14.91 17.41 18.66 20.14 22.53 23.95 26.46 27.71 30.21 31.58 33.85 36.36 38.69 41.19 42.44 44.78 47.22 49.67 52.23 54.56 57.12 58.43 60.93 62.7 | 66 67.42 69.92 71.23 72.54 75.16 76.52 79.08 80.45 82.78 84.26 86.65 88.98 91.54 93.99 95.13 97.46 99.91 102.3 104.86 107.13 109.75 110.94 113.45 116.24 118.97"
  \once \override Staff.KeySignature.extra-offset = #'(-0.37 . 0) \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.8 . 0) \time 4/4 \once \override Beam.positions = #'(1.2 . 2.9) \shape #'((-0.1 . -0.5) (-2.0 . -0.3) (2.4 . 0.5) (0.1 . 0.2)) Slur \once \override Hairpin.shorten-pair = #'(0.13 . 0.64) \once \override Hairpin.rotation = #'(-1.27 -1 0) d32-\tweak extra-offset #'(0.00 . 1.42) \<^( dis e eis fis g gis a \once \override Beam.positions = #'(-4.1 . -2.4) ais b bis cis' d'! dis' e'! eis' \once \override Beam.positions = #'(-2.0 . -0.3) fis' g'! gis' a'! ais' b'! bis' cis'' \once \override Beam.positions = #'(-4.0 . -4.9) d''!8)\! \stemDown d!-\tweak extra-offset #'(-0.11 . 0.01) -. |
  \stemNeutral \once \override Beam.positions = #'(2.0 . 3.1) \shape #'((-0.0 . -0.4) (-1.9 . -0.6) (0.2 . -0.2) (-0.1 . -0.7)) Slur \once \override Hairpin.shorten-pair = #'(0.08 . 0.60) \once \override Hairpin.rotation = #'(-1.01 -1 0) dis32-\tweak extra-offset #'(0.00 . 1.13) \<^( e eis fis g gis a ais \once \override Beam.positions = #'(-3.9 . -2.3) b bis cis' d'! dis' e'! eis' fis' \once \override Beam.positions = #'(-1.4 . -0.3) g'! gis' a'! ais' b'! bis' cis'' d''! \once \override Beam.positions = #'(-3.6 . -4.9) dis''8)\! \stemDown dis!-. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.05))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.41))
%}
  \euterpes-bars "65.2 121.3" \euterpes-places "9.33 11.89 13.2 14.62 17.18 18.49 20.82 22.3 24.81 26.17 27.54 30.15 32.49 34.99 36.36 38.63 41.19 43.64 46.14 48.36 50.86 52.29 54.62 57.12 59.8 62.7 | 67.82 69.18 70.55 73.11 74.36 76.81 78.17 80.68 81.99 83.35 85.85 88.07 90.46 91.66 93.99 96.38 98.83 101.44 103.72 106.39 107.87 110.09 112.59 114.87 117.49 119.36"
  \once \override Staff.KeySignature.extra-offset = #'(-0.31 . 0) \stemNeutral \once \override Beam.positions = #'(2.0 . 3.6) \shape #'((0.1 . -0.2) (-3.3 . -0.9) (2.3 . 0.9) (0.1 . -0.1)) Slur \once \override Hairpin.shorten-pair = #'(0.08 . 0.59) \once \override Hairpin.rotation = #'(0.56 -1 0) e32-\tweak extra-offset #'(0.00 . -0.11) \<^( eis fis g gis a ais b \once \override Beam.positions = #'(-3.3 . -2.0) bis cis' d' dis' e'! eis' fis' g'! \once \override Beam.positions = #'(-1.3 . -0.2) gis' a'! ais' b'! bis' cis'' d''! dis'' \once \override Beam.positions = #'(-2.9 . -4.4) \once \override Accidental.extra-offset = #'(-0.23 . 0.06) e''!8)\! \stemDown \once \override Accidental.extra-offset = #'(-0.34 . -0.06) e-\tweak extra-offset #'(-0.05 . -0.04) -. |
  \stemNeutral \once \override Beam.positions = #'(2.8 . 3.9) \shape #'((-0.1 . -0.3) (-2.0 . -0.7) (2.1 . 1.0) (-0.2 . -0.6)) Slur \once \override Hairpin.shorten-pair = #'(0.42 . 0.99) \once \override Hairpin.rotation = #'(-0.13 -1 0) eis32-\tweak extra-offset #'(0.00 . 0.51) \<^( fis g gis a ais b bis \once \override Beam.positions = #'(-3.3 . -1.7) cis' d' dis' e'! eis' fis' g'! gis' \once \override Beam.positions = #'(-1.0 . -0.1) a'! ais' b'! bis' cis'' d''! dis'' e''! \once \override Beam.positions = #'(-3.5 . -4.5) eis''8)\! \stemDown eis!-\tweak extra-offset #'(-0.09 . -0.02) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.68))
%}
  \euterpes-bars "63.67 121.44" \euterpes-places "9.44 10.98 13.31 14.62 17.07 18.55 20.99 22.25 23.61 26.17 27.54 29.87 31.29 33.45 35.9 38.23 40.62 43.01 45.4 46.88 49.27 51.77 54.11 56.61 58.26 60.76 | 64.86 67.59 68.84 71.46 72.83 75.27 76.64 78.06 80.62 81.93 84.37 85.74 87.96 90.35 92.62 95.07 96.49 99.05 100.42 102.98 105.77 108.27 110.94 112.48 115.33 118.68"
  \once \override Staff.KeySignature.extra-offset = #'(-0.25 . 0) \stemNeutral \once \override Beam.positions = #'(2.8 . 3.9) \shape #'((0.1 . -0.4) (-3.3 . -0.8) (2.2 . 0.3) (-0.1 . -0.2)) Slur \once \override Hairpin.shorten-pair = #'(1.73 . 0.70) \once \override Hairpin.rotation = #'(0.32 -1 0) fis32-\tweak extra-offset #'(0.00 . 0.29) \<^( g gis a ais b bis cis' \once \override Beam.positions = #'(-2.7 . -1.3) d' dis' e' eis' fis' g'! gis' a'! \once \override Beam.positions = #'(-1.1 . -0.2) ais' b'! bis' cis'' d''! dis'' e''! eis'' \once \override Beam.positions = #'(-2.5 . -4.3) fis''8)\! \stemDown fis-\tweak extra-offset #'(0.03 . -0.04) -. |
  \stemNeutral \once \override Beam.positions = #'(3.0 . 4.6) \shape #'((0.1 . -0.4) (-3.3 . -1.0) (-2.8 . 0.9) (-0.1 . -0.1)) Slur \once \override Hairpin.shorten-pair = #'(0.65 . -0.17) \once \override Hairpin.rotation = #'(1.25 -1 0) g32-\tweak extra-offset #'(0.00 . -0.52) \<^( gis a ais b bis cis' d' \once \override Beam.positions = #'(-2.8 . -1.2) dis' e' eis' fis' g'! gis' a'! ais' \once \override Beam.positions = #'(-0.9 . -0.3) b' bis' cis'' d''! dis'' e''! eis'' fis'' \once \override Beam.positions = #'(-2.0 . -3.6) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g''!8)\! \stemDown \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g-\tweak extra-offset #'(-0.07 . -0.02) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.60))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.96))
%}
  \euterpes-bars "63.67 121.44" \euterpes-places "9.73 11.09 13.77 15.19 17.69 19 20.31 22.87 24.24 26.68 28.11 30.38 32.83 35.22 37.72 40.05 42.61 44.04 46.37 48.82 51.15 53.65 55.02 57.35 59.97 61.9 | 65.26 67.82 69.13 71.63 72.94 74.3 76.92 78.29 80.85 82.21 83.52 86.02 88.41 90.92 93.25 95.7 97.01 99.22 101.73 103.95 106.39 107.7 110.09 112.59 114.93 118.45"
  \stemNeutral \once \override Beam.positions = #'(-4.5 . -2.8) \shape #'((-1.5 . -0.5) (5.6 . 2.7) (-10.8 . -1.3) (-0.4 . -0.1)) Slur \once \override Hairpin.shorten-pair = #'(-0.15 . 0.69) \once \override Hairpin.rotation = #'(0.89 -1 0) gis32-\tweak extra-offset #'(0.00 . 0.11) \<^( a ais b bis cis' d' dis' \once \override Beam.positions = #'(-2.3 . -0.8) e' eis' fis' g'! gis' a'! ais' b'! \once \override Beam.positions = #'(-0.3 . 0.1) bis'! cis'' d''! dis'' e''! eis'' fis'' g''! \once \override Beam.positions = #'(-2.9 . -3.8) gis''8)\! \stemDown gis!-\tweak extra-offset #'(-0.02 . -0.07) -. |
  \stemNeutral \once \override Beam.positions = #'(-4.3 . -3.1) \shape #'((-0.3 . -0.1) (-1.9 . 1.0) (0.2 . 0.6) (-0.3 . -0.6)) Slur \once \override Hairpin.shorten-pair = #'(-0.04 . 0.66) \once \override Hairpin.rotation = #'(1.93 -1 0) a32-\tweak extra-offset #'(0.00 . 0.06) \<^( ais b bis cis' d' dis' e' \once \override Beam.positions = #'(-2.3 . -0.8) eis' fis' g' gis' a'! ais' b'! bis' \once \override Beam.positions = #'(-0.4 . 0.1) cis'' d''! dis'' e''! eis'' fis'' g''! gis'' \once \override Beam.positions = #'(-1.8 . -3.3) a''!8)\! \stemDown \once \override Accidental.extra-offset = #'(-0.28 . 0.00) a-\tweak extra-offset #'(0.01 . 0.01) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.15))
%}
  \euterpes-bars "61.67 121.5" \euterpes-places "9.56 12.06 14.34 15.53 17.81 19 21.34 23.61 24.75 27.14 28.28 30.55 31.69 34.08 36.3 38.63 40.91 41.99 44.38 46.65 48.93 51.21 53.31 55.64 56.95 59.17 | 63.78 66.28 67.48 70.04 71.35 73.96 76.41 77.77 80.39 81.64 84.09 85.23 87.73 90.01 92.45 94.79 95.98 98.54 100.93 103.32 105.71 108.1 110.49 111.85 114.87 118.74"
  \stemNeutral \once \override Beam.positions = #'(0.2 . -0.2) \shape #'((-0.1 . -0.1) (-4.0 . 0.6) (-0.4 . 2.1) (-0.2 . 0.0)) Slur \once \override Hairpin.shorten-pair = #'(0.17 . 0.52) \once \override Hairpin.rotation = #'(-1.35 -1 0) a''32-\tweak extra-offset #'(0.00 . 1.07) \>^( \once \override Accidental.extra-offset = #'(0.06 . -0.23) gis'' g'' fis'' f'' e'' \once \override Accidental.extra-offset = #'(0.11 . -0.28) dis'' d'' \once \override Beam.positions = #'(-0.4 . -1.3) cis'' c'' b' bes' a' gis' g' fis'! \once \override Beam.positions = #'(-2.2 . -3.7) f' e' dis' d' cis'! c' b! bes \stemDown \once \override Beam.positions = #'(-3.2 . -2.0) a8)\! \stemNeutral a''-\tweak extra-offset #'(-0.01 . 0.25) -. |
  \once \override Beam.positions = #'(0.1 . -0.4) \shape #'((-0.4 . -0.4) (-0.7 . 1.1) (3.5 . 0.6) (0.3 . -0.5)) Slur \once \override Hairpin.shorten-pair = #'(0.40 . 0.05) \once \override Hairpin.rotation = #'(-1.87 -1 0) gis''32-\tweak extra-offset #'(0.00 . 1.59) \>^( g'' fis'' f'' e'' dis'' d'' cis'' \once \override Beam.positions = #'(-0.9 . -1.8) c'' b' bes' a' gis' g' fis'! f' \once \override Beam.positions = #'(-2.4 . -4.1) e' dis' d' cis'! c' b! bes a \stemDown \once \override Beam.positions = #'(-3.7 . -2.0) gis8)\! \stemNeutral \once \override Accidental.extra-offset = #'(-0.28 . -0.17) gis''-\tweak extra-offset #'(0.10 . 0.20) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.54))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.90))
%}
  \euterpes-bars "65.32 121.53" \euterpes-places "9.79 11.09 13.6 14.96 17.47 19.86 21.11 23.44 24.58 27.08 28.33 30.78 33.17 35.56 37.89 39.09 41.53 43.87 46.2 48.42 50.69 53.03 54.22 56.72 59.17 62.75 | 66.79 69.47 70.72 73.22 75.67 76.92 79.37 80.68 83.01 84.26 86.82 89.15 91.6 93.93 95.18 97.69 99.96 102.41 104.63 106.9 109.12 110.38 112.71 114.76 117.2 119.65"
  \once \override Beam.positions = #'(-0.0 . -0.8) \shape #'((-0.1 . -0.2) (-4.1 . -0.1) (1.7 . 2.0) (0.0 . -0.0)) Slur \once \override Hairpin.shorten-pair = #'(-0.01 . -0.54) \once \override Hairpin.rotation = #'(-2.40 -1 0) g''!32-\tweak extra-offset #'(0.00 . 1.92) \>^( fis'' f'' e'' dis'' d'' cis'' c'' \once \override Beam.positions = #'(-1.0 . -2.1) b' bes' a' gis' g' fis'! f' e' \once \override Beam.positions = #'(-2.7 . -4.4) dis' d' cis'! c' b! bes a gis \stemDown \once \override Beam.positions = #'(-3.9 . -1.9) g8)\! \stemNeutral \once \override Accidental.extra-offset = #'(-0.40 . 0.00) g''!-\tweak extra-offset #'(0.13 . 0.11) -. |
  \once \override Beam.positions = #'(-0.2 . -0.9) \shape #'((-0.2 . -0.6) (-4.2 . 0.0) (-0.3 . 3.6) (0.2 . 0.0)) Slur \once \override Hairpin.shorten-pair = #'(0.23 . 0.67) \once \override Hairpin.rotation = #'(-2.03 -1 0) fis''32-\tweak extra-offset #'(0.00 . 1.87) \>^( f'' e'' dis'' d'' cis'' c'' b' \once \override Beam.positions = #'(-1.0 . -2.5) bes' a' gis' g' fis'! f' e' dis' \stemDown \once \override Beam.positions = #'(-3.0 . -4.3) d' cis'! c' b! bes a gis g \once \override Beam.positions = #'(-4.0 . -2.6) fis!8)\! \stemNeutral fis''-\tweak extra-offset #'(-0.08 . 0.23) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.08))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.44))
%}
  \euterpes-bars "66.57 121.56" \euterpes-places "9.84 11.32 13.77 16.1 17.24 19.86 21.05 23.55 24.86 27.48 29.76 32.26 34.48 35.67 38.12 40.4 42.96 45.17 47.45 49.73 50.86 53.31 55.42 57.86 60.31 63.72 | 67.99 70.61 72.88 74.08 76.64 77.72 80.11 81.3 83.92 86.2 87.33 89.67 90.86 93.42 95.7 98.03 100.25 102.52 104.8 105.99 108.5 110.77 113.11 115.33 116.86 119.48"
  \once \override Beam.positions = #'(-0.2 . -0.3) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) \shape #'((-0.3 . -0.1) (-4.1 . 0.1) (2.2 . 2.3) (0.4 . -1.9)) Slur \once \override Hairpin.shorten-pair = #'(-0.05 . -0.68) \once \override Hairpin.rotation = #'(-1.76 -1 0) f''32-\tweak extra-offset #'(0.00 . 1.37) \>^( e'' dis'' d'' cis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c'' b' bes' \once \override Beam.positions = #'(-0.9 . -2.5) a' gis' g' fis'! f' e' dis' d' \once \override Beam.positions = #'(4.4 . 2.3) cis'! c' b! bes a gis g fis! \stemDown \once \override Beam.positions = #'(-3.9 . -2.1) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) f8)\! \stemNeutral \once \override Accidental.extra-offset = #'(-0.34 . 0.11) f''!-\tweak extra-offset #'(0.02 . 0.27) -. |
  \once \override Beam.positions = #'(-0.0 . -0.8) \shape #'((0.3 . 0.2) (-0.1 . -0.2) (-2.8 . 1.7) (0.2 . -1.1)) Slur \once \override Hairpin.rotation = #'(-2.40 -1 0) e''32-\tweak extra-offset #'(0.00 . 2.23) \>^( dis'' d'' cis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) c'' b' bes' a' \once \override Beam.positions = #'(-1.4 . -2.9) gis' g' fis' f' e' dis' d' cis'! \once \override Beam.positions = #'(4.0 . 2.3) c' b! bes a gis g fis! f \stemDown \once \override Beam.positions = #'(-4.7 . -3.2) e8)\! \stemNeutral e''-\tweak extra-offset #'(0.06 . 0.32) -. |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.31))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.67))
%}
  \euterpes-bars "65.66 120.56" \euterpes-places "9.79 12.18 13.43 15.82 16.95 19.29 20.71 23.5 25.89 27.08 29.53 30.78 33.45 35.79 38.23 40.45 42.78 45.06 46.26 48.76 51.09 53.42 55.59 56.72 59.4 62.87 | 68.1 69.35 71.91 73.11 75.61 77.04 79.82 82.1 83.29 85.74 87.05 89.67 91.88 94.16 96.44 98.77 100.93 102.01 104.63 106.9 109.07 111.34 112.42 114.98 117.66"
  \once \override Beam.positions = #'(-0.2 . -1.0) \once \override Accidental.extra-offset = #'(-0.17 . -0.23) \shape #'((0.0 . -0.5) (-3.8 . 0.1) (3.6 . 2.4) (0.2 . -2.5)) Slur \once \override Hairpin.rotation = #'(-2.51 -1 0) dis''32-\tweak extra-offset #'(0.00 . 2.21) \>^( d'' cis'' c'' b' bes' a' gis' \once \override Beam.positions = #'(-2.0 . -2.7) g' fis' f' e' dis' d' cis'! c' \once \override Beam.positions = #'(3.6 . 2.2) b! bes a gis g fis! f e \stemDown \once \override Beam.positions = #'(-5.0 . -3.1) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) dis8
  % facsimile only: begin
  _\tweak extra-offset #'(-0.27 . -0.55) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  )\! \stemNeutral dis''-\tweak extra-offset #'(0.08 . 0.14) -. |
  \once \override Beam.positions = #'(0.0 . -1.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.11) \shape #'((-0.3 . -0.3) (-2.6 . 0.3) (1.2 . 2.0) (-0.7 . -1.5)) Slur \once \override Hairpin.rotation = #'(-1.67 -1 0) d''!32-\tweak extra-offset #'(0.00 . 1.19) \>^( cis'' c'' b' bes' a' gis' g' \once \override Beam.positions = #'(-2.0 . -3.5) fis' f' e' dis' d' cis'! c' b! \once \override Beam.positions = #'(3.3 . 1.5) bes a gis g fis! f e dis \once \override Accidental.extra-offset = #'(-0.28 . -0.11) d4)\!^\tweak extra-offset #'(-0.06 . -0.48) \fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
