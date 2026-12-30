\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 27 of this edition (Jul. Heinr. Zimmermann, 1898), page 19 of the scan.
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

% the last line of a beam ends before the next note, or begins at it anew: of sixteenths, of thirty-seconds
cutAfter = { \set stemRightBeamCount = #1 }
cutBefore = { \set stemLeftBeamCount = #1 }
cutAfterTwo = { \set stemRightBeamCount = #2 }
cutBeforeTwo = { \set stemLeftBeamCount = #2 }

#(set-global-staff-size 20.00)

\paper {
  paper-width = 241.30\mm
  paper-height = 320.00\mm
  left-margin = 14.40\mm
  right-margin = 10.17\mm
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
  \translate #'(0.79 . -72.65) \fontsize #0.10 \concat { \bold "Verschiedene Passagen." }
% facsimile only: end
%{ optimized only:
  \translate #'(0.79 . -10.48) \fontsize #0.10 \concat { \bold "Verschiedene Passagen." }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.66)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.66)
  \override Staff.KeySignature.padding = #-0.07
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.65))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.48))
%}
  \euterpes-bars "62.76 120.87" \euterpes-places "9.59 11.8 13.73 16.8 19.86 21.73 23.66 25.71 27.64 30.53 33.48 35.3 37.28 39.33 41.2 43.07 45.17 47.1 50.11 53.12 55.1 56.92 59.02 60.83 | 65.43 68.32 70.2 72.01 74.11 76.04 78.99 81.89 83.82 85.63 87.62 89.6 91.82 93.92 96.02 99.19 102.26 104.19 106.17 108.27 110.49 113.78 116.73 118.6"
  \clef treble \key d \major \once \omit Staff.TimeSignature \time 4/4 \once \omit TupletBracket \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { \shape #'((-0.0 . 0.0) (-3.2 . 0.0) (3.4 . 0.9) (0.1 . -0.1)) Slur d16_\tweak extra-offset #'(-0.57 . -0.23) \pp^( cis \cutAfter d } \once \omit TupletBracket \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { \cutBefore dis cisis dis } \once \omit TupletBracket \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { e dis \cutAfter e } \once \omit TupletBracket \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { \cutBefore eis disis eis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.9 . 2.2) fis eis \cutAfter fis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore g fis g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 2.7) gis fisis \cutAfter gis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore a gis a } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 3.3) ais16 gisis \cutAfter ais } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore b ais b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp \once \override Beam.positions = #'(3.3 . 3.8) bis aisis \cutAfter bis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore cis' bis cis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemNeutral d' cis' \cutAfter d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "cresc." \hspace #1.05 } \once \override TextSpanner.dash-period = #6.24 \once \override TextSpanner.dash-fraction = #0.152 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-0.14 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.07 . 0.04) dis'\startTextSpan cisis' dis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' dis' \cutAfter e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore eis' disis' eis'\stopTextSpan) } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.73))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.56))
%}
  \euterpes-bars "66.96 120.82" \euterpes-places "9.7 12.77 14.87 16.97 19.12 21.17 24.51 27.52 29.45 31.55 33.71 35.75 38.87 42.11 43.98 46.08 48.29 50.16 53.23 56.35 58.28 60.55 62.76 64.69 | 68.95 70.88 72.98 76.16 79.05 81.21 83.31 85.29 87.39 90.51 93.58 95.62 97.55 99.65 101.69 103.9 106.06 107.99 111.05 114.01 115.99 118.21"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((-0.4 . -0.1) (-3.5 . -0.7) (3.1 . -2.1) (-0.2 . -0.1)) Slur \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "" \hspace #0.50 } \once \override TextSpanner.dash-period = #6.22 \once \override TextSpanner.dash-fraction = #0.153 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-1.82 \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-2.43 . 1.20) fis'16\startTextSpan^( eis' \cutAfter fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore g' fis' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { gis' fisis' \cutAfter gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore a' gis' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -0.8) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) ais' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gisis' \cutAfter ais' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore b' ais' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bis' aisis' \cutAfter bis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore cis'' bis' cis''\stopTextSpan } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''16_\tweak extra-offset #'(0.13 . -0.17) -\markup \fontsize #-0.0 \italic "sempre" cis'' \cutAfter d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore dis'' \once \override Hairpin.shorten-pair = #'(-1.74 . 2.40) \once \override Hairpin.rotation = #'(-0.10 -1 0) cisis''-\tweak extra-offset #'(0.00 . 0.17) \< dis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'' dis'' \cutAfter e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore eis'' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) disis'' eis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'' eis'' \cutAfter fis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore g'' fis'' g'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { gis''\! \once \override Accidental.extra-offset = #'(-0.11 . -0.23) fisis'' gis'' } a''8) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.21))
%}
  \euterpes-bars "66.28 120.93" \euterpes-places "9.7 12.54 14.58 17.59 19.58 21.85 24.57 27.58 29.34 31.38 33.37 35.47 38.59 41.48 43.3 45.34 47.27 49.48 52.49 54.25 56.35 59.58 62.59 64.29 | 68.1 70.03 72.13 75.25 78.14 80.13 82.06 84.1 86.03 89.21 92.04 93.86 95.85 98 99.99 102.77 104.59 106.4 109.35 112.13 113.84 115.59 117.35 119.06"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((0.9 . 0.1) (-2.5 . 0.2) (3.3 . 0.6) (0.2 . -0.3)) Slur a''16^( bes'' \cutAfter a'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore gis'' a'' gis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' as'' \cutAfter g'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore fis'' g'' fis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Accidental.extra-offset = #'(-0.28 . 0.11) f'' ges'' \cutAfter f'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore e'' f'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { dis'' e'' \cutAfter dis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore \once \override Accidental.extra-offset = #'(-0.23 . 0.06) d'' es'' d'' } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis''16 d'' \cutAfter cis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c'' des'' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b' c'' \cutAfter b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore bes' ces'' bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' bes' \cutAfter a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore gis' a' gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -1.1) g' as' \cutAfter g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore fis' g' fis') } |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.62))
%}
  \euterpes-bars "63.95 120.47" \euterpes-places "9.82 12.65 14.47 16.46 18.27 20.32 23.27 25.31 27.18 30.36 33.03 34.84 36.94 38.82 40.63 43.58 46.48 48.41 50.39 52.38 54.19 56.97 59.87 61.85 | 65.49 68.83 70.71 73.71 75.93 77.86 80.87 83.99 85.92 87.79 90 91.99 95.11 98.17 100.1 102.09 104.02 106.17 109.35 112.81 115.03 117.41"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((-0.3 . 0.1) (-3.6 . 0.1) (2.5 . -0.0) (-0.8 . 0.3)) Slur f'16^( ges' \cutAfter f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore e' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { dis' e' \cutAfter dis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore d' es' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis' d' \cutAfter cis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore c' des' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b c' \cutAfter b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore bes ces' bes } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 2.9) a16 bes \cutAfter a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore gis a gis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g as \cutAfter g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore fis g fis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 2.1) f ges \cutAfter f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBefore e f e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { es fes es } d8) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.54))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.37))
%}
  \euterpes-bars "44.72 82.96 120.93" \euterpes-places "9.53 11.97 14.47 16.12 18.27 20.88 22.42 24.74 26.05 28.54 31.1 33.65 35.64 38.19 40.4 42.9 | 46.65 48.63 51.19 53.57 55.22 57.77 60.21 61.97 64.58 67.25 69.63 72.18 73.49 76.04 78.6 81.26 | 85.97 88.24 90.74 93.29 94.88 96.47 99.02 101.52 103.9 106.12 108.67 111.17 112.81 114.57 116.67 119.17"
  \shape #'((-0.5 . 0.1) (-0.3 . 0.3) (-0.3 . 0.1) (0.2 . 0.5)) Slur d16_( f gis b) \once \override Beam.positions = #'(2.2 . 3.8) \shape #'((-0.4 . 0.1) (-0.4 . 0.2) (-0.4 . -0.1) (0.2 . 0.2)) Slur dis_( fis a c') \once \override Beam.positions = #'(2.4 . 4.1) \shape #'((0.1 . 0.1) (0.1 . 0.4) (-0.5 . 0.0) (-0.1 . 0.1)) Slur e_( g bes cis') \once \override Beam.positions = #'(2.5 . 4.1) \shape #'((0.0 . 0.0) (-0.1 . 0.4) (-0.6 . -0.1) (-0.1 . 0.1)) Slur eis_( gis b d'!) |
  \stemDown \once \override Beam.positions = #'(-4.4 . -3.0) \shape #'((-0.4 . 0.1) (0.7 . 1.5) (0.6 . 0.1) (0.1 . 0.2)) Slur fis16^( a bis dis') \stemNeutral \shape #'((-0.4 . -0.7) (0.4 . 0.5) (0.3 . -0.1) (-0.1 . 0.3)) Slur g^( bes cis'! e') \once \override Beam.positions = #'(-3.9 . -2.4) \shape #'((-1.6 . -1.8) (-2.6 . -2.3) (-0.5 . 1.5) (-0.1 . 0.4)) Slur gis^( b d' f') \shape #'((-0.4 . -0.5) (0.8 . 0.9) (-0.2 . -0.2) (0.0 . 0.2)) Slur a^( c' es' fis') |
  \shape #'((-0.4 . 0.1) (0.9 . 1.9) (0.6 . 0.2) (0.1 . 0.7)) Slur ais16^( cis'! e'! g'!) \once \override Beam.positions = #'(-3.0 . -1.9) \shape #'((-0.2 . -0.1) (1.0 . 1.1) (1.0 . -0.2) (0.5 . 0.1)) Slur b^( d' f' gis') \once \override Beam.positions = #'(-3.0 . -1.7) \shape #'((-1.6 . -1.2) (-2.2 . -2.0) (-0.5 . 1.3) (-0.1 . 0.3)) Slur bis^( dis' fis' a'!) \once \override Beam.positions = #'(-2.8 . -1.3) \shape #'((-0.5 . -0.4) (0.7 . 0.4) (0.2 . -0.3) (0.3 . 0.0)) Slur cis'^( e' g' ais') |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.30))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.13))
%}
  \euterpes-bars "47.55 86.77 120.87" \euterpes-places "9.48 12.09 14.7 16.29 18.95 21.51 23.21 25.88 27.41 30.08 32.74 35.41 37.85 40.52 43.01 45.57 | 49.54 51.3 53.8 56.58 58.34 60.83 63.33 65.09 67.76 70.25 72.64 75.36 77.23 79.84 82.23 85.01 | 89.6 91.99 93.8 95.56 97.32 99.02 101.86 104.53 107.25 109.92 112.7 115.54 117.52"
  \shape #'((-0.1 . -0.7) (0.2 . 0.0) (0.0 . -0.1) (0.1 . 0.1)) Slur d'16^( f' gis' b') \once \override Beam.positions = #'(-2.0 . -0.5) \shape #'((-0.3 . 0.4) (0.2 . 1.1) (-0.1 . 0.5) (-0.2 . 0.5)) Slur dis'^( fis' a' c'') \once \override Beam.positions = #'(-1.7 . -0.2) \shape #'((-0.4 . -0.3) (0.0 . 0.6) (-0.3 . 0.3) (-0.0 . 0.4)) Slur e'^( g' ais' cis'') \once \override Beam.positions = #'(-1.8 . -0.2) \shape #'((-0.3 . 0.5) (1.0 . 1.7) (0.8 . 0.2) (0.2 . 0.3)) Slur eis'^( gis' b'! \once \override Accidental.extra-offset = #'(-0.23 . -0.06) d''!) |
  \shape #'((-0.1 . 0.3) (0.9 . 1.1) (0.7 . 0.0) (0.1 . 0.4)) Slur fis'16^( a' bis' dis'') \once \override Beam.positions = #'(-0.8 . 0.3) \shape #'((-0.4 . 0.3) (0.7 . 0.9) (0.1 . -0.0) (0.1 . 0.3)) Slur g'^( bes' cis''! e'') \once \override Beam.positions = #'(-0.9 . 0.1) \shape #'((-0.4 . -0.2) (0.8 . 1.2) (0.5 . 0.1) (0.0 . 0.4)) Slur gis'^( b' d'' f'') \once \override Beam.positions = #'(-0.3 . 0.2) \shape #'((-0.3 . -0.3) (0.9 . 0.7) (-0.1 . -0.3) (0.0 . -0.1)) Slur a'^( c'' es'' fis'') |
  \once \override Beam.positions = #'(-0.3 . 0.2) \shape #'((-1.6 . -1.6) (-2.3 . -2.3) (0.0 . 0.9) (0.3 . 0.2)) Slur ais'^( cis''! e'' g'') \shape #'((-0.5 . -0.0) (0.8 . 0.9) (0.1 . -0.3) (0.1 . -0.1)) Slur b'^( d'' f'' gis'') \once \override Beam.positions = #'(-0.5 . 0.2) \shape #'((-0.0 . 0.3) (1.1 . 1.1) (-0.3 . -0.2) (-0.3 . 0.1)) Slur bis'^( dis'' \once \override Accidental.extra-offset = #'(-0.06 . -0.23) fis'' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a''!) a''4^\tweak extra-offset #'(0.00 . -0.06) \fermata |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.94))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.77))
%}
  \euterpes-bars "44.66 82.11 120.9" \euterpes-places "9.53 11.24 13.85 16.29 18.73 21.17 23.49 25.82 27.3 28.88 30.7 33.03 35.47 38.02 40.4 42.96 | 47.21 48.8 50.39 52.83 54.53 56.24 58.56 61.12 63.44 65.77 68.21 70.59 72.81 75.36 77.86 80.47 | 83.93 86.43 88.87 90.46 92.78 95.28 97.61 99.93 101.52 103.9 106.57 109.07 111.34 113.95 116.16 119"
  \shape #'((-0.1 . 0.1) (-0.2 . -0.3) (-1.0 . 0.7) (0.1 . 0.1)) Slur a''16^( fis'' dis'' bis') \once \override Beam.positions = #'(0.2 . -0.3) \shape #'((0.0 . 0.0) (-0.1 . -0.5) (-1.2 . 0.6) (-0.1 . 0.0)) Slur as''^( f'' d'' b') \shape #'((-0.0 . 0.0) (-0.4 . -0.2) (-0.5 . 0.3) (-0.0 . -0.0)) Slur g''^( e'' cis'' ais') \shape #'((0.1 . 0.1) (-0.5 . -0.3) (-1.1 . 0.6) (-0.2 . -0.0)) Slur fis''^( dis'' bis' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) a') |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.0 . 0.2) (-0.3 . -0.2) (-0.9 . 0.8) (0.1 . 0.1)) Slur f''16^( d'' b' gis') \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((-0.2 . 0.1) (-0.2 . -0.3) (-0.8 . 0.5) (0.3 . -0.2)) Slur e''^( cis'' ais' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g') \once \override Beam.positions = #'(0.1 . -1.1) \shape #'((0.1 . 0.1) (0.0 . -0.4) (-0.9 . 0.5) (0.0 . 0.0)) Slur dis''^( bis' a' fis'!) \once \override Beam.positions = #'(0.0 . -1.4) \shape #'((0.2 . -0.0) (0.1 . -0.4) (-0.6 . 0.0) (-0.3 . 0.0)) Slur d''^( b' gis' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f') |
  \once \override Beam.positions = #'(-0.2 . -1.4) \shape #'((-0.2 . 0.1) (-0.1 . -0.3) (-0.7 . 0.6) (0.4 . 0.0)) Slur cis''16^( ais' g'! e') \once \override Beam.positions = #'(-0.1 . -2.1) \shape #'((0.2 . 0.1) (0.1 . -0.5) (-1.0 . 0.6) (-0.1 . 0.1)) Slur c''^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) a' fis'! dis') \shape #'((0.3 . 0.1) (-0.4 . -0.5) (-1.2 . 0.4) (-0.4 . 0.0)) Slur b'^( gis' f' d') \once \override Beam.positions = #'(-1.4 . -2.8) \shape #'((0.4 . 0.0) (0.1 . -0.5) (-1.3 . 0.4) (-0.4 . 0.1)) Slur bes'^( g' e' cis'!) |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 165.28))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.11))
%}
  \euterpes-bars "46.59 86.88 120.08" \euterpes-places "9.53 11.18 13.85 16.51 19.01 21.62 24.17 26.84 28.49 30.36 32.01 34.56 37.11 39.67 42.22 44.89 | 49.65 51.36 53.23 55.78 57.6 59.41 61.91 64.41 67.13 69.69 72.35 74.74 77.4 80.07 82.45 85.18 | 89.15 91.65 94.2 95.73 98.68 101.18 102.88 105.61 107.14 109.64 112.13 114.74 116.56"
  \once \override Beam.positions = #'(-1.4 . -3.0) \shape #'((0.3 . -0.2) (0.1 . -0.4) (-0.5 . 0.2) (-0.2 . -0.1)) Slur a'16^( fis' dis' bis) \once \override Beam.positions = #'(-1.2 . -3.1) \shape #'((0.3 . -0.0) (0.1 . -0.5) (-1.2 . 0.6) (-0.3 . 0.1)) Slur as'^( f' d' b) \shape #'((0.1 . 0.0) (-0.2 . -0.2) (-0.5 . 0.3) (0.0 . -0.0)) Slur g'^( e' cis' ais) \once \override Beam.positions = #'(-2.0 . -3.5) \shape #'((0.3 . 0.0) (0.2 . -0.4) (-1.1 . 0.3) (-0.2 . 0.2)) Slur fis'^( dis' bis a) |
  \once \override Beam.positions = #'(-2.2 . -3.8) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.2 . 0.0) (-0.4 . -0.2) (-1.2 . 0.7) (-0.2 . 0.2)) Slur f'16^( d' b gis) \shape #'((-0.2 . -0.0) (1.6 . 0.0) (-0.2 . -0.8) (1.1 . -0.6)) Slur e'
  % facsimile only: begin
  _\tweak extra-offset #'(0.30 . -2.81) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  ^( cis' ais g) \once \override Beam.positions = #'(4.0 . 2.5) \shape #'((-1.7 . 2.6) (-2.4 . 2.2) (-1.2 . -0.3) (-0.7 . -0.3)) Slur dis'_( bis a fis!) \once \override Beam.positions = #'(3.9 . 2.1) \shape #'((-1.3 . 2.5) (-0.8 . -0.4) (-2.4 . 0.3) (-0.5 . -0.5)) Slur d'_( b gis f) |
  \once \override Beam.positions = #'(3.5 . 2.0) \shape #'((-0.3 . 0.5) (0.6 . -0.4) (0.4 . 0.5) (-0.1 . 0.1)) Slur cis'_( ais g! e) \shape #'((-0.0 . -0.5) (0.5 . -0.6) (0.1 . -0.1) (-0.1 . -0.2)) Slur c'_( a fis dis) \once \override Beam.positions = #'(2.9 . 1.3) \shape #'((-0.4 . 0.7) (0.6 . -0.3) (-0.4 . 0.3) (-0.2 . -0.1)) Slur b_( gis f d) d4^\tweak extra-offset #'(0.00 . -0.28) \fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
