\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 29 of this edition (Jul. Heinr. Zimmermann, 1898), page 21 of the scan.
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
  right-margin = 11.21\mm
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.4)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.93)
  \override Staff.KeySignature.padding = #0.07
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.19))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.00))
%}
  \euterpes-bars "84.74 120.34" \euterpes-places "11.55 14.09 15.85 18.57 21.11 23.83 26.38 28.08 30.79 33.4 35.09 36.85 39.57 41.32 43.13 45.79 47.43 49.98 52.58 54.28 57.06 59.49 61.25 63.85 66.45 69 71.55 73.3 76.02 78.68 80.26 82.87 | 87.45 89.09 91.58 93.17 95.72 98.09 99.74 101.43 103.92 105.51 107.38 109.81 111.45 114.06 116.49 118.13"
  \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.4 . 0) \time 4/4 \shape #'((-0.0 . 0.0) (0.2 . 0.3) (-0.9 . 0.2) (-0.6 . 0.1)) Slur d32_([ dis e eis)] \shape #'((0.1 . -0.0) (0.2 . 0.4) (-0.9 . 0.0) (-0.4 . -0.0)) Slur dis!_([ e eis fis)] \shape #'((-0.3 . -0.1) (0.4 . 0.1) (-0.6 . 0.4) (0.1 . 0.2)) Slur \once \override Beam.positions = #'(2.1 . 2.6) e_([ eis fis g)] \shape #'((-0.2 . 0.1) (0.6 . 0.4) (-1.0 . 0.3) (0.2 . 0.2)) Slur \once \override Beam.positions = #'(2.1 . 2.6) eis!_([ fis g gis)] \shape #'((0.3 . -0.0) (0.4 . 0.3) (-0.7 . -0.1) (-0.2 . -0.2)) Slur \once \override Beam.positions = #'(2.4 . 3.2) fis_([ g gis a)] \shape #'((0.5 . -0.0) (0.2 . 0.5) (-1.4 . 0.2) (-1.4 . -0.7)) Slur g_([ gis a ais)] \shape #'((0.2 . 0.2) (0.8 . 0.2) (-0.6 . 0.2) (-0.1 . 0.2)) Slur gis!_([ a ais b)] \shape #'((-0.2 . -0.2) (0.1 . 0.1) (-0.7 . -0.2) (-0.2 . 0.0)) Slur a_([ ais b bis)] |
  \shape #'((-0.5 . 0.2) (0.7 . 0.6) (-0.1 . -0.4) (0.2 . 0.4)) Slur \once \override Beam.positions = #'(-4.0 . -3.4) ais32^([ b bis cis')] \shape #'((-0.3 . -0.1) (1.6 . 0.7) (0.2 . -0.3) (0.5 . 0.1)) Slur b^([ bis cis' d')] \shape #'((-0.2 . 0.0) (1.0 . 0.0) (-0.5 . -0.1) (0.3 . 0.1)) Slur bis!^([ cis' d' dis')] \shape #'((-0.3 . -0.6) (0.8 . 0.2) (-0.4 . -0.4) (-0.1 . 0.1)) Slur \once \override Beam.positions = #'(-3.1 . -2.5) cis'^([ d' dis' e')] \bar ""
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.89))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.90))
%}
  \euterpes-bars "46.08 120.34" \euterpes-places "9.79 12.45 14.26 16.87 19.42 22.02 24.85 26.49 29.09 31.81 33.4 35.26 37.98 39.68 41.49 44.21 | 47.94 49.75 52.53 54.28 56.94 59.55 61.02 63.74 66.45 69.17 71.72 73.36 76.02 78.57 80.32 82.92 85.53 88.19 90.85 92.55 95.15 97.58 99.17 101.83 104.21 105.85 107.55 110.21 111.68 114.28 116.77 118.41"
  \shape #'((-0.0 . -0.4) (0.5 . 0.1) (-0.4 . 0.0) (-0.0 . 0.2)) Slur \once \override Beam.positions = #'(-2.2 . -2.2) d'!32^([ dis' e' eis')] \shape #'((-1.9 . -1.3) (-0.9 . -0.3) (0.0 . 0.3) (-0.6 . 0.2)) Slur \once \override Beam.positions = #'(-2.6 . -2.0) dis'!^([ e' eis' fis')] \shape #'((-0.0 . 0.1) (0.6 . 0.2) (0.1 . -0.3) (0.3 . -0.1)) Slur \once \override Beam.positions = #'(-2.1 . -2.1) e'^([ eis' fis' g')] \shape #'((-0.1 . -0.3) (0.5 . 0.1) (-0.1 . -0.1) (0.3 . 0.3)) Slur \once \override Beam.positions = #'(-2.2 . -1.3) eis'!^([ fis' g' gis')] |
  \shape #'((-0.0 . 0.0) (0.6 . 0.2) (0.0 . -0.2) (0.2 . 0.0)) Slur \once \override Beam.positions = #'(-1.7 . -1.0) fis'32^([ g' gis' a')] \shape #'((0.2 . 0.1) (0.6 . 0.1) (-0.3 . -0.1) (-0.1 . 0.2)) Slur \once \override Beam.positions = #'(-1.2 . -1.0) g'^([ gis' a' ais')] \shape #'((0.0 . 0.0) (0.6 . -0.0) (-0.3 . -0.4) (-0.2 . -0.2)) Slur \once \override Beam.positions = #'(-1.2 . -0.5) gis'!^([ a' ais' b')] \shape #'((-0.2 . 0.0) (0.4 . 0.3) (-0.4 . 0.0) (-0.1 . 0.1)) Slur a'^([ ais' b' bis')] \shape #'((-0.1 . -0.2) (0.4 . -0.2) (-1.1 . -0.1) (-0.3 . 0.0)) Slur \once \override Beam.positions = #'(-0.8 . -0.3) ais'!^([ \once \override Accidental.extra-offset = #'(-0.23 . 0.06) b' bis' cis'')] \once \override Accidental.extra-offset = #'(-0.28 . 0.06) \shape #'((0.2 . 0.3) (0.7 . 0.3) (-0.2 . -0.0) (-0.1 . 0.3)) Slur \once \override Beam.positions = #'(-0.2 . -0.2) b'^([ bis' cis'' d''!)] \shape #'((-0.1 . 0.0) (0.9 . 0.3) (-0.2 . -0.3) (0.0 . 0.3)) Slur \once \override Beam.positions = #'(-0.3 . -0.0) bis'!^([ cis'' d'' dis'')] \shape #'((-0.2 . -0.4) (0.5 . -0.1) (-0.1 . -0.2) (0.4 . 0.2)) Slur \once \override Beam.positions = #'(-0.3 . -0.0) cis''^([ d'' dis'' e'')] |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.64))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.43))
%}
  \euterpes-bars "70.58 120.17" \euterpes-places "9.74 12.79 14.83 18.06 21.34 24.34 27.4 29.49 32.89 35.94 37.87 40.08 43.3 45.34 47.6 50.6 52.92 55.98 58.98 61.36 63.68 67.33 | 73.53 76.75 79.87 82.02 85.19 88.13 90.34 93.4 96.34 99.57 102.57 104.77 108.11 111.4 113.72 117.17"
  \shape #'((0.2 . -0.0) (0.8 . 0.2) (-0.5 . 0.1) (-0.1 . 0.4)) Slur \once \override Beam.positions = #'(-0.3 . 0.1) d''32^([ dis'' e'' eis'')] \shape #'((0.0 . 0.0) (0.7 . 0.3) (-0.5 . -0.2) (-0.1 . 0.1)) Slur \once \override Beam.positions = #'(-0.2 . 0.2) dis''!^([ \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e'' eis'' fis'')] \once \override Accidental.extra-offset = #'(-0.28 . 0.06) \shape #'((-0.1 . 0.0) (0.7 . 0.2) (-0.1 . -0.2) (0.3 . 0.1)) Slur \once \override Beam.positions = #'(-0.3 . 0.2) e''^([ \once \override Accidental.extra-offset = #'(-0.23 . -0.06) eis'' fis'' g'')] \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.1 . -0.2) (0.5 . 0.0) (-0.3 . -0.1) (0.1 . 0.3)) Slur \once \override Beam.positions = #'(-0.2 . 0.2) eis''!^([ fis'' g'' gis'')] \shape #'((0.2 . 0.3) (0.9 . 0.3) (-1.1 . -0.0) (-0.1 . 0.1)) Slur \once \override Beam.positions = #'(-0.2 . 0.2) fis''^( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g'' gis'' a'') a''8\noBeam^\tweak extra-offset #'(0.09 . 0.13) -. r4 \bar "||" |
  \shape #'((0.4 . -0.1) (0.6 . -0.3) (-1.0 . 0.0) (-0.4 . 0.2)) Slur \once \override Beam.positions = #'(-0.1 . -0.2) a''32^([ gis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g'' fis'')] \shape #'((0.1 . 0.1) (0.5 . -0.1) (-0.8 . 0.0) (-0.2 . -0.1)) Slur \once \override Beam.positions = #'(-0.0 . -0.2) gis''^([ \once \override Accidental.extra-offset = #'(-0.23 . -0.06) g'' fis'' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) f'')] \once \override Accidental.extra-offset = #'(-0.34 . -0.06) \shape #'((0.2 . 0.1) (0.5 . -0.1) (-0.9 . 0.2) (-0.2 . 0.2)) Slur \once \override Beam.positions = #'(-0.0 . -0.3) g''!^([ fis'' \once \override Accidental.extra-offset = #'(-0.34 . -0.06) f'' e'')] \shape #'((0.3 . 0.1) (0.6 . -0.2) (-1.1 . 0.3) (-0.5 . 0.1)) Slur \once \override Beam.positions = #'(0.0 . -0.2) fis''^([ \once \override Accidental.extra-offset = #'(-0.28 . -0.06) f'' e'' dis'')] \bar ""
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.53))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.32))
%}
  \euterpes-bars "46.92 120.28" \euterpes-places "9.68 11.38 14.15 16.64 18.45 21.11 23.83 25.53 28.19 30.91 32.72 35.32 38.04 40.7 43.42 45.23 | 49.3 52.02 53.72 56.21 58.7 61.13 63.68 65.21 67.7 70.3 71.77 74.49 76.87 78.57 81.28 83.55 85.19 87.74 90.28 91.87 94.41 96.85 98.43 100.92 102.57 105.11 107.6 109.3 111.79 114.23 116.04 118.64"
  \shape #'((0.3 . -0.1) (0.4 . -0.4) (-0.6 . -0.0) (-0.0 . 0.0)) Slur \once \override Beam.positions = #'(-0.2 . -0.2) f''!32^([ e'' dis''! d'')] \shape #'((0.3 . 0.0) (-0.1 . -0.1) (-0.1 . 0.2) (-0.1 . 0.2)) Slur \once \override Beam.positions = #'(0.2 . 0.0) e''^([ dis'' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) d'' cis'')] \shape #'((0.1 . -0.0) (0.4 . 0.0) (-0.5 . 0.2) (-0.0 . 0.1)) Slur \once \override Beam.positions = #'(-0.1 . -0.2) dis''^([ \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d'' cis'' c'')] \once \override Accidental.extra-offset = #'(-0.23 . -0.06) \shape #'((-0.0 . -0.1) (0.2 . -0.1) (-0.8 . 0.2) (-0.2 . 0.2)) Slur \once \override Beam.positions = #'(-0.1 . -0.3) d''!^([ cis'' c'' b')] |
  \shape #'((-0.0 . 0.3) (-0.3 . 0.0) (-0.6 . 0.6) (-0.0 . 0.4)) Slur \once \override Beam.positions = #'(0.0 . -0.2) cis''!32^([ c'' b' bes')] \shape #'((0.2 . 0.3) (0.4 . -0.0) (-0.4 . 0.3) (0.1 . 0.3)) Slur \once \override Beam.positions = #'(-0.0 . -0.2) c''!^([ b' bes' a')] \shape #'((-0.0 . 0.1) (0.1 . -0.1) (-0.8 . 0.2) (-0.2 . 0.2)) Slur \once \override Beam.positions = #'(-0.4 . -1.0) b'^([ bes' a' gis')] \shape #'((0.2 . -0.1) (1.1 . 0.4) (1.6 . -1.2) (0.8 . -0.4)) Slur \once \override Beam.positions = #'(-0.9 . -1.1) bes'!^([ a' gis'! g')] \shape #'((0.3 . 0.1) (0.4 . -0.2) (-0.6 . 0.1) (-0.0 . 0.1)) Slur \once \override Beam.positions = #'(-0.9 . -1.7) a'^([ gis' g' fis')] \shape #'((0.1 . 0.3) (0.4 . -0.0) (-0.4 . 0.1) (0.1 . 0.2)) Slur gis'^([ g' fis' f')] \shape #'((0.1 . 0.0) (0.2 . -0.3) (-0.7 . 0.1) (-0.1 . 0.1)) Slur g'^([ fis' f' e')] \shape #'((-0.1 . 0.4) (0.2 . 0.1) (-0.7 . 0.3) (-0.2 . 0.3)) Slur fis'^([ f' e' es')] |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 164.51))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.29))
%}
  \euterpes-bars "72.4 119.26" \euterpes-places "9.57 10.7 13.19 15.45 16.87 19.3 21.68 23.09 25.42 27.74 28.87 31.13 32.49 34.98 37.25 38.38 40.92 43.13 44.26 46.64 48.91 49.87 52.41 54.62 55.87 58.3 60.57 62.89 65.09 66.23 68.66 71.15 | 73.64 76.13 78.4 79.53 82.08 84.34 85.47 87.68 89.89 92.15 94.53 95.6 97.98 100.25 101.43 103.92 105.91 108.28 110.6 111.85 113.77 116.75"
  \shape #'((0.5 . 0.1) (1.0 . 0.0) (-0.2 . -0.2) (0.2 . -0.1)) Slur \once \override Beam.positions = #'(-2.5 . -2.6) f'32^([ e' dis' d')] \shape #'((0.4 . -0.0) (0.4 . -0.3) (-1.5 . 0.8) (0.1 . 0.2)) Slur \once \override Beam.positions = #'(-2.6 . -3.1) e'^([ dis' d' cis')] \shape #'((0.2 . -0.0) (0.3 . -0.1) (-0.3 . 0.2) (0.2 . -0.2)) Slur \once \override Beam.positions = #'(-3.1 . -3.1) es'^([ d'! cis' c')] \shape #'((0.1 . -0.2) (0.3 . 0.2) (-0.3 . 0.1) (0.3 . -0.0)) Slur \once \override Beam.positions = #'(-2.7 . -3.5) d'^([ cis' c' b)] \shape #'((-0.0 . 0.2) (0.2 . 0.0) (-0.3 . 0.1) (0.3 . -0.0)) Slur \once \override Beam.positions = #'(-3.5 . -4.1) cis'^([ c' b ais)] \shape #'((-0.1 . 0.1) (-0.4 . -0.2) (-0.5 . 0.6) (0.1 . 0.3)) Slur \stemDown \once \override Beam.positions = #'(-4.0 . -4.0) c'!^([ b ais! a)] \shape #'((-0.1 . 0.2) (0.5 . -0.1) (-0.4 . 0.3) (-0.2 . 0.1)) Slur \stemNeutral \once \override Beam.positions = #'(3.6 . 2.8) b
  % facsimile only: begin
  _\tweak extra-offset #'(1.66 . -5.12) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  _([ bes a! gis)] \shape #'((-0.5 . 0.5) (-0.0 . -0.1) (-1.1 . -0.2) (-0.4 . -0.1)) Slur bes!_([ a gis! g)] |
  \shape #'((0.1 . 0.3) (0.4 . 0.1) (-0.7 . 0.2) (-0.1 . -0.0)) Slur \once \override Beam.positions = #'(2.8 . 2.4) a_([ gis g fis)] \shape #'((-0.1 . -0.0) (0.3 . -0.0) (-0.7 . -0.1) (0.0 . -0.0)) Slur \once \override Beam.positions = #'(2.5 . 2.0) gis_([ g fis f)] \shape #'((-0.4 . 0.5) (0.7 . -0.1) (-0.0 . 0.6) (0.5 . 0.1)) Slur \once \override Beam.positions = #'(2.7 . 2.2) g!_([ fis f e)] \shape #'((-0.4 . -0.1) (0.3 . -0.1) (-0.6 . 0.0) (0.3 . 0.0)) Slur \once \override Beam.positions = #'(2.0 . 1.7) fis_([ f e es)] \once \override Accidental.extra-offset = #'(0.23 . -0.06) \shape #'((-0.2 . 0.0) (0.5 . -0.1) (0.1 . 0.1) (0.3 . -0.0)) Slur \once \override Beam.positions = #'(2.0 . 1.4) f!_( e es d) d8\noBeam r4^\tweak extra-offset #'(-0.03 . -0.34) \fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
