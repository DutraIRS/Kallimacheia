\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 11 (G. Schirmer, 1905), pages 15 to 16 of the scan.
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
  left-margin = 16.07\mm
  right-margin = 11.85\mm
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
  \translate #'(53.73 . -109.33) \fontsize #1.66 "11."
% facsimile only: end
%{ optimized only:
  \translate #'(53.73 . -11.43) \fontsize #1.66 "11."
%}
% facsimile only: begin
  \translate #'(56.70 . -108.38) \fontsize #-2.14 \concat { \fontsize #-2.5 "★" ")" }
% facsimile only: end
%{ optimized only:
  \translate #'(56.70 . -10.48) \fontsize #-2.14 \concat { \fontsize #-2.5 "★" ")" }
%}
% facsimile only: begin
  \translate #'(8.00 . -113.13) \fontsize #1.10 \override #'(line-width . 36.77) \justify-line { "Übung" "des" "rechten" "Handgelenks." }
% facsimile only: end
%{ optimized only:
  \translate #'(8.00 . -15.24) \fontsize #1.10 \override #'(line-width . 36.77) \justify-line { "Übung" "des" "rechten" "Handgelenks." }
%}
% facsimile only: begin
  \translate #'(68.23 . -113.13) \fontsize #1.85 \override #'(line-width . 33.92) \justify-line { "Practice" "for" "the" "Right" "Wrist." }
% facsimile only: end
%{ optimized only:
  \translate #'(68.23 . -15.24) \fontsize #1.85 \override #'(line-width . 33.92) \justify-line { "Practice" "for" "the" "Right" "Wrist." }
%}
% facsimile only: begin
  \translate #'(55.86 . -111.68) \override #'(thickness . 1.4) \draw-line #'(0 . -7.67)
% facsimile only: end
%{ optimized only:
  \translate #'(55.86 . -13.78) \override #'(thickness . 1.4) \draw-line #'(0 . -7.67)
%}
% facsimile only: begin
  \translate #'(2.18 . -116.49) \fontsize #-0.20 \override #'(line-width . 50.93) \justify-line { "Dieses" "Beispiel" "ist" "mit" "allen" "folgenden" "Strichar-" }
% facsimile only: end
%{ optimized only:
  \translate #'(2.18 . -18.60) \fontsize #-0.20 \override #'(line-width . 50.93) \justify-line { "Dieses" "Beispiel" "ist" "mit" "allen" "folgenden" "Strichar-" }
%}
% facsimile only: begin
  \translate #'(60.84 . -116.49) \fontsize #-0.20 \override #'(line-width . 50.37) \justify-line { "Practise" "this" "exercise" "with" "each" "of" "the" "bowings" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.84 . -18.60) \fontsize #-0.20 \override #'(line-width . 50.37) \justify-line { "Practise" "this" "exercise" "with" "each" "of" "the" "bowings" }
%}
% facsimile only: begin
  \translate #'(-0.11 . -119.29) \fontsize #-0.20 \override #'(line-width . 17.01) \justify-line { "ten" "auszuführen." }
% facsimile only: end
%{ optimized only:
  \translate #'(-0.11 . -21.39) \fontsize #-0.20 \override #'(line-width . 17.01) \justify-line { "ten" "auszuführen." }
%}
% facsimile only: begin
  \translate #'(58.54 . -119.23) \fontsize #-0.20 \override #'(line-width . 14.33) \justify-line { "marked" "below." }
% facsimile only: end
%{ optimized only:
  \translate #'(58.54 . -21.34) \fontsize #-0.20 \override #'(line-width . 14.33) \justify-line { "marked" "below." }
%}
% facsimile only: begin
  \translate #'(1.34 . -125.78) \fontsize #-0.20 "Beispiel:"
% facsimile only: end
%{ optimized only:
  \translate #'(1.34 . -27.89) \fontsize #-0.20 "Beispiel:"
%}
% facsimile only: begin
  \translate #'(1.62 . -128.13) \fontsize #-0.20 "Example:"
% facsimile only: end
%{ optimized only:
  \translate #'(1.62 . -30.24) \fontsize #-0.20 "Example:"
%}
  \translate #'(2.41 . -155.50) \fontsize #-0.74 \override #'(line-width . 50.76) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Man" "übe" "diese" "Übung" "langsam" "in" "der" "Mitte," "dann" "erst" }
  \translate #'(0.17 . -157.57) \fontsize #-0.74 \override #'(line-width . 27.37) \justify-line { "an" "der" "Spitze" "und" "am" "Frosch." }
  \translate #'(60.00 . -155.56) \fontsize #-0.74 \override #'(line-width . 52.05) \justify-line { \fontsize #-1.8 \concat { \fontsize #-2.5 "★" ")" } "Practise" "this" "exercise" "slowly" "in" "the" "middle" "of" "the" "bow;" }
  \translate #'(58.54 . -157.85) \fontsize #-0.74 \override #'(line-width . 33.69) \justify-line { "after" "this," "at" "the" "point" "and" "the" "nut." }
  \translate #'(56.56 . -154.05) \override #'(thickness . 1.4) \draw-line #'(0 . -3.75)
%{ optimized only:
  \translate #'(20.19 . -59.97) \fontsize #1.64 "Stricharten."
  \translate #'(80.31 . -60.02) \fontsize #1.44 "Bowings."
  \translate #'(56.32 . -58.14) \override #'(thickness . 2.4) \draw-line #'(0 . -1.83)
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.46)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.84)
  \override Staff.KeySignature.padding = #0.09
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 13.15) (Y-offset . 122.66))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 13.15) (Y-offset . 24.76))
%}
  \euterpes-bars "54.63 98.62" \euterpes-places "13.54 16.18 18.75 21.44 23.79 26.53 29.1 31.79 34.25 36.94 39.29 41.87 44.5 47.24 49.76 52.5 | 57.09 59.55 62.35 64.76 67.44 70.02 72.59 75.11 77.91 80.48 83 85.69 88.26 90.84 93.36 95.65"
  \clef treble \key d \major \once \override Staff.TimeSignature.extra-offset = #'(0.4 . 0) \time 4/4 d16_\tweak extra-offset #'(0.1 . -0.3) \tenuto^\open a_\tenuto^\tweak extra-offset #'(0.4 . 0.1) \open d_\tweak extra-offset #'(0.1 . -0.4) \tenuto^\tweak extra-offset #'(0.4 . 0.1) \open a_\tenuto^\tweak extra-offset #'(0.3 . 0.2) \open e a^\tweak extra-offset #'(0.4 . 0.2) \open e a^\tweak extra-offset #'(0.3 . 0.1) \open fis a^\tweak extra-offset #'(0.2 . 0) \open fis a^\open e a^\tweak extra-offset #'(0.6 . -0) \open e a^\tweak extra-offset #'(0.4 . 0) \open |
  d16 a d_\tweak extra-offset #'(0.4 . -2.5) \open a e a e a fis a fis a d a d a |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.72))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.82))
%}
  \euterpes-bars "42.37 77.13 111.8" \euterpes-places "9.85 11.98 13.88 16.01 18.13 20.04 22 23.96 26.14 28.1 29.83 31.96 33.92 36.21 38.23 40.41 | 44.83 46.85 48.86 50.82 53.06 55.13 57.09 59.16 61.23 63.19 65.21 67.39 69.18 71.42 73.49 75.39 | 79.31 81.27 83.12 85.41 87.31 89.33 91.23 93.25 95.26 97.33 99.23 101.31 103.26 105.34 107.41 109.76"
  e16 a e a fis a fis a g a g a fis a fis a |
  e16 a e a fis a fis a g a g a e a e a |
  \once \override Beam.positions = #'(-3.9 . -3.8) a16^\tweak extra-offset #'(-0.1 . -0.9) \open e'^\tweak extra-offset #'(-0 . 0.3) \open a e' b e' b e' cis' e' cis' e' b e' b e' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.44))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.54))
%}
  \euterpes-bars "42.2 77.01 111.16" \euterpes-places "9.63 11.75 13.77 15.73 17.91 19.87 21.72 23.9 25.97 27.87 29.66 31.79 33.86 36.16 38.17 40.19 | 44.66 46.68 48.75 50.71 53 54.85 56.98 58.77 60.95 62.91 64.87 67.05 69.18 71.31 73.26 75.17 | 79.2 81.21 83.06 85.19 87.15 89.16 91.01 93.3 95.15 97.16 99.07 101.19 103.15 105.34 107.24 109.25"
  \once \override Beam.positions = #'(-3.8 . -3.8) a16 e' a e' b e' b e' cis' e' cis' e' \once \override Beam.positions = #'(-3.9 . -3.8) a e' a e' |
  d16_\tweak extra-offset #'(0.1 . -0.6) \open d' d d' e d' e d' fis d' fis d' e d' e d' |
  d16 d' d d' e d' e d' fis d' fis d' d d' d d' \bar "||" |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 200.68\mm \context { \Score \omit BarNumber } }
}
% facsimile only: begin
\pageBreak
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(20.19 . -8.85) \fontsize #1.64 "Stricharten."
  \translate #'(80.31 . -8.91) \fontsize #1.44 "Bowings."
  \translate #'(56.32 . -7.02) \override #'(thickness . 2.4) \draw-line #'(0 . -1.83)
}
\noPageBreak
% facsimile only: end
%{ optimized only:
\noPageBreak
%}
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.76)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.86)
  \override Staff.KeySignature.padding = #0.07
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.83))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.95))
%}
  \euterpes-bars "51.73 94.79 117.62 140.6" \euterpes-places "10.62 13.29 15.61 18.13 20.81 23.55 26.08 28.76 31.07 33.67 36.27 38.87 41.04 43.78 46.38 49.2 | 55.27 57.73 60.26 63 65.31 67.84 70.44 72.68 75.14 77.6 79.84 82.65 85.11 87.42 89.74 92.34 | 97.9 100.36 102.6 105.27 107.36 110.18 112.64 115.02 | 120.66 123.12 125.43 127.96 130.7 133.23 135.76 138.14"
  \clef treble \key d \major \once \omit Staff.TimeSignature \time 4/4 \shape #'((0.0 . 0.1) (0.7 . 0.1) (-1.4 . 0.4) (-0.1 . 0.1)) PhrasingSlur \shape #'((0.2 . 0.3) (-0.3 . 0.3) (-0.5 . -1.1) (-0.0 . -0.5)) Slur d16^\(_(^\tweak extra-offset #'(-2.7 . -2.4) -\markup \bold \fontsize #0.5 "2."_\tweak extra-offset #'(-2.5 . 1.1) -\markup \bold \fontsize #0.5 "1." a) \shape #'((0.4 . 0.6) (-0.1 . 0.6) (-0.5 . -0.7) (-0.1 . -0.6)) Slur d_( a\)) \shape #'((0.2 . 0.1) (0.8 . 0.1) (-1.1 . 0.2) (-0.4 . -0.1)) PhrasingSlur \shape #'((0.4 . 0.4) (0.2 . 0.4) (-0.5 . -0.4) (-0.1 . -0.1)) Slur e^\(_( a) \shape #'((0.2 . 0.3) (-0.2 . 0.4) (-0.5 . -0.6) (-0.2 . -0.2)) Slur e_( a\)) \shape #'((0.3 . 0.0) (0.3 . -0.1) (-0.9 . 0.4) (-0.2 . -0.0)) PhrasingSlur \shape #'((0.0 . 0.3) (-0.2 . 0.0) (-0.0 . -0.3) (0.1 . -0.0)) Slur fis^\(_( a) \shape #'((0.0 . -0.0) (0.3 . -0.1) (-0.5 . -0.5) (-0.0 . -0.2)) Slur fis_( a\)) \shape #'((0.2 . -0.2) (0.2 . -0.3) (-1.2 . 0.1) (-0.6 . -0.2)) PhrasingSlur \shape #'((0.2 . 0.4) (-0.3 . 0.7) (-0.3 . -0.5) (-0.6 . -0.6)) Slur e^\(_( a) \shape #'((0.3 . 0.4) (-0.3 . 0.7) (-0.4 . -0.4) (-0.7 . -0.6)) Slur e_( a\)) \bar "||" |
  \shape #'((-0.4 . -0.1) (-2.7 . -0.5) (0.8 . 1.4) (-0.4 . -0.3)) PhrasingSlur \shape #'((0.1 . 0.1) (-0.4 . -0.3) (1.2 . 0.8) (-0.1 . 0.5)) Slur d16^\(_(^\tweak extra-offset #'(-2.4 . -2.1) -\markup \bold \fontsize #0.5 "4."_\tweak extra-offset #'(-2.2 . 1.3) -\markup \bold \fontsize #0.5 "3." a d a e a e a) \shape #'((0.0 . 0.0) (0.8 . -0.8) (2.5 . 1.3) (-0.1 . 0.4)) Slur fis_( a fis a e a e a\)) \bar "||" |
  \once \omit Staff.TimeSignature \time 2/4 \shape #'((0.5 . 0.4) (-0.1 . 0.4) (-0.1 . -0.4) (-0.1 . -0.3)) Slur d16_(^\tweak extra-offset #'(0.2 . 0.2) \tenuto^\tweak extra-offset #'(-1.8 . -1.5) -\markup \bold \fontsize #0.5 "6."_\tweak extra-offset #'(-2 . 0.8) -\markup \bold \fontsize #0.5 "5." a)^\tweak extra-offset #'(0.4 . 0.4) \tenuto \shape #'((0.0 . 0.0) (-0.1 . -0.1) (-0.2 . 0.0) (-0.1 . 0.1)) PhrasingSlur d^\(_\tweak extra-offset #'(-0 . -0.4) \tenuto a\)_\tenuto \shape #'((0.3 . 0.4) (-0.3 . 0.3) (-0.6 . -0.3) (-0.6 . -0.8)) Slur e_(^\tweak extra-offset #'(0.4 . 0.3) \tenuto a)^\tweak extra-offset #'(0.4 . 0.3) \tenuto \shape #'((-0.2 . 0.1) (-0.1 . 0.1) (0.1 . 0.0) (-0.1 . 0.2)) PhrasingSlur e^\(_\tweak extra-offset #'(-0.1 . -0.3) \tenuto a\)_\tenuto \bar "||" |
  d16^\tweak extra-offset #'(0.2 . 0.2) \tenuto_\tweak extra-offset #'(0 . -0.4) \tenuto^\tweak extra-offset #'(-2.2 . -1.2) -\markup \bold \fontsize #0.5 "8."_\tweak extra-offset #'(-2.2 . 0.2) -\markup \bold \fontsize #0.5 "7." \shape #'((0.1 . -0.3) (0.0 . -0.7) (0.2 . 0.1) (-0.4 . 0.0)) Slur a_(^\tweak extra-offset #'(0.3 . 0.1) \tenuto d)^\tweak extra-offset #'(0.3 . 0.3) \tenuto \shape #'((-0.7 . 3.9) (-0.6 . 4.7) (-0.2 . 5.2) (0.7 . 5.4)) PhrasingSlur a^\(_\tenuto e\)_\tweak extra-offset #'(-0.1 . -0.5) \tenuto^\tweak extra-offset #'(0.9 . 0.1) -> \shape #'((-0.0 . 0.1) (-0.2 . -0.4) (0.1 . 0.2) (-0.3 . 0.1)) Slur a_(^\tweak extra-offset #'(0.4 . 0.2) \tenuto e)^\tweak extra-offset #'(0.5 . 0.3) \tenuto \shape #'((-0.4 . 3.6) (0.0 . 4.1) (0.6 . 4.2) (0.8 . 3.6)) LaissezVibrerTie a^\laissezVibrer_\tweak extra-offset #'(0 . -0.1) \tenuto \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.57))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.69))
%}
  \euterpes-bars "31.65 56.28 101.44 120.88 140.53" \euterpes-places "10.48 13.01 15.68 18.28 21.1 23.63 26.44 28.97 | 35.48 37.71 40.24 43.13 45.95 48.62 51.08 53.61 | 59.75 62.14 64.95 67.41 70.16 73.12 75.57 78.32 80.92 83.45 86.05 88.8 91.47 94 96.45 98.84 | 104.62 107.08 109.6 113.22 115.53 118.13 | 123.69 127.23 129.76 132.29 135.69 137.93"
  \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(2.6 . 2.4) \shape #'((-0.3 . 0.0) (-0.0 . -0.0) (-0.8 . 0.1) (-0.5 . 0.4)) PhrasingSlur d16^\(_\tweak extra-offset #'(-0.1 . -0.4) \tenuto^\tweak extra-offset #'(-2.9 . -2.3) -\markup \bold \fontsize #0.5 "10."_\tweak extra-offset #'(-2.6 . 0.9) -\markup \bold \fontsize #0.5 "9." \shape #'((-0.5 . -0.1) (-0.1 . -0.5) (-0.4 . -0.3) (0.1 . -0.3)) Slur a_( d\) a)^\tweak extra-offset #'(0.4 . 0.4) \tenuto \shape #'((0.0 . -0.1) (0.2 . -0.3) (-0.8 . -0.1) (-0.6 . 0.4)) PhrasingSlur e^\(_\tweak extra-offset #'(0 . -0.3) \tenuto \shape #'((-0.1 . 0.0) (-0.6 . -0.0) (0.3 . -0.4) (0.2 . 0.0)) Slur a_( e\) a)^\tweak extra-offset #'(0.5 . 0.2) \tenuto \bar "||" |
  \shape #'((0.1 . -0.1) (-0.0 . -0.3) (-0.3 . 0.1) (-0.0 . 0.0)) PhrasingSlur d16^\(_\tweak extra-offset #'(-0 . -0.4) \tenuto^\tweak extra-offset #'(-2.9 . -2.6) -\markup \bold \fontsize #0.5 "12."_\tweak extra-offset #'(-3.4 . 0.9) -\markup \bold \fontsize #0.5 "11." \shape #'((-0.3 . -0.1) (-0.0 . -0.2) (-0.5 . -0.2) (-0.2 . -0.2)) Slur a_( d\) a)^\tweak extra-offset #'(0.3 . 0.3) \tenuto \once \override Beam.positions = #'(2.7 . 2.5) \shape #'((-0.4 . 0.2) (-0.0 . -0.2) (0.1 . 0.2) (0.0 . -0.0)) Slur e_(^\tweak extra-offset #'(0.3 . 0.3) \tenuto \shape #'((0.2 . 0.1) (0.4 . 0.0) (-0.1 . -0.1) (-0.2 . 0.2)) PhrasingSlur a^\( e) a\)_\tweak extra-offset #'(0.1 . 0) \tenuto \bar "||" |
  \once \omit Staff.TimeSignature \time 4/4 d16^\tweak extra-offset #'(0.3 . 0.1) \tenuto_\tweak extra-offset #'(-0.1 . -0.3) \tenuto^\tweak extra-offset #'(-2.7 . -1) -\markup \bold \fontsize #0.5 "14."_\tweak extra-offset #'(-3.0 . 0.9) -\markup \bold \fontsize #0.5 "13." \shape #'((0.1 . -0.1) (-0.1 . -0.4) (-0.3 . -0.3) (-0.3 . -0.1)) PhrasingSlur \shape #'((0.2 . -0.3) (-0.0 . -0.6) (-0.1 . 0.4) (-0.8 . 0.1)) Slur a^\(_( d\)) \shape #'((-0.4 . 2.8) (-0.6 . 3.2) (-0.5 . 3.8) (0.1 . 4.0)) PhrasingSlur \shape #'((-0.1 . 0.3) (-0.4 . -0.2) (-0.7 . 0.4) (-1.5 . 0.0)) Slur a^\(_( e\))_\tweak extra-offset #'(0.2 . -0.5) -> \shape #'((0.7 . 0.3) (0.6 . -0.2) (0.2 . -0.3) (0.2 . -0.1)) PhrasingSlur \shape #'((0.1 . 0.1) (-0.2 . 0.1) (-0.4 . 0.1) (-1.0 . 0.0)) Slur a^\(_( e\)) \shape #'((-0.3 . 2.8) (-0.4 . 3.2) (-0.0 . 3.6) (0.3 . 3.8)) PhrasingSlur a^\(_\tenuto fis\)_\tweak extra-offset #'(0.1 . -0.2) \tenuto_\tweak extra-offset #'(0.5 . -1) -> \shape #'((0.5 . 0.0) (0.6 . -0.1) (0.4 . 0.0) (0.5 . -0.1)) PhrasingSlur \shape #'((-0.0 . 0.2) (-0.5 . -0.0) (-0.3 . -0.2) (-0.8 . -0.4)) Slur a^\(_( fis\)) \shape #'((-0.2 . 2.9) (-0.3 . 3.5) (-0.2 . 4.2) (0.5 . 4.1)) PhrasingSlur \shape #'((0.0 . 0.2) (-0.2 . -0.2) (-0.5 . 0.2) (-1.1 . 0.0)) Slur a^\(_( e\))_\tweak extra-offset #'(0.8 . -0.6) -> \shape #'((0.1 . -0.1) (0.2 . -0.2) (0.1 . -0.0) (0.2 . -0.1)) PhrasingSlur \shape #'((0.1 . 0.1) (0.1 . -0.4) (-0.4 . 0.5) (-1.1 . -0.0)) Slur a^\(_( e\)) a^\tweak extra-offset #'(0.3 . 0.2) \tenuto_\tenuto \bar "||" |
  \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(0.8 . 2.4) d16_\tweak extra-offset #'(0.4 . -0.8) ->^\tweak extra-offset #'(-2 . -0.3) -\markup \bold \fontsize #0.5 "15." d16 a8_\tenuto \once \override Beam.positions = #'(1.4 . 2.4) e16_\tweak extra-offset #'(0.8 . -1) -> e16 a8_\tenuto \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) d8_\tweak extra-offset #'(0 . -0.4) \tenuto^\tweak extra-offset #'(-2.3 . -1) -\markup \bold \fontsize #0.5 "16." a16 a16 \once \override Beam.positions = #'(2.7 . 2.8) e8_\tweak extra-offset #'(-0 . -0.4) \tenuto a16 a16 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.85))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.97))
%}
  \euterpes-bars "28.47 50.07 73.77 117.62 140.74" \euterpes-places "10.48 13.22 15.9 20.01 22.69 25.29 | 31.57 35.55 38.22 41.26 45.3 47.76 | 53.1 55.49 58.31 61.2 63.87 66.25 68.93 71.38 | 76.87 79.4 82.15 84.61 86.85 89.37 92.19 94.58 97.03 99.56 102.23 104.69 107.65 110.04 112.42 114.95 | 120.3 122.46 125.21 127.81 130.41 132.87 135.4 138"
  \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(2.9 . 2.7) a16_\tweak extra-offset #'(0.9 . -0.6) ->^\tweak extra-offset #'(-3.6 . -1.2) -\markup \bold \fontsize #0.5 "17." a16 d8_\tweak extra-offset #'(-0.1 . -0.6) \tenuto \once \override Beam.positions = #'(2.9 . 2.8) a16_\tweak extra-offset #'(0.7 . -0.5) -> a16 e8_\tweak extra-offset #'(-0.1 . -0.5) \tenuto \bar "||" |
  \once \override Beam.positions = #'(2.3 . 1.3) a8_\tenuto^\tweak extra-offset #'(-2.2 . -0.6) -\markup \bold \fontsize #0.5 "18." d16 d16 \once \override Beam.positions = #'(2.5 . 1.7) a8_\tweak extra-offset #'(-0 . -0.1) \tenuto e16 e16 \bar "||" |
  \once \override Beam.positions = #'(2.6 . 2.8) d16_\tweak extra-offset #'(0.2 . -0.4) \tenuto^\tweak extra-offset #'(-2.3 . -1.3) -\markup \bold \fontsize #0.5 "20."_\tweak extra-offset #'(-2.6 . 0.6) -\markup \bold \fontsize #0.5 "19." \shape #'((0.1 . 0.0) (0.1 . 0.2) (-0.1 . -0.0) (-0.1 . -0.0)) Slur d^(_\tweak extra-offset #'(0 . -0.5) \tenuto a)_\tweak extra-offset #'(0.1 . -0.1) \tenuto a^\tweak extra-offset #'(0.1 . 0.4) \tenuto_\tweak extra-offset #'(0.1 . -0) \tenuto \once \override Beam.positions = #'(2.5 . 3.1) e_\tweak extra-offset #'(0 . -0.5) \tenuto \shape #'((0.3 . -0.1) (-0.1 . -0.2) (0.2 . 0.0) (0.1 . -0.3)) Slur e^(_\tweak extra-offset #'(-0.1 . -0.4) \tenuto a)_\tenuto a^\tweak extra-offset #'(0.3 . 0.2) \tenuto_\tenuto \bar "||" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(2.6 . 2.9) d16^\tweak extra-offset #'(0.3 . 0.3) \tenuto_\tweak extra-offset #'(-0.1 . -0.5) \tenuto^\tweak extra-offset #'(-2.0 . -0.5) -\markup \bold \fontsize #0.5 "22."_\tweak extra-offset #'(-2.2 . 0.2) -\markup \bold \fontsize #0.5 "21." \shape #'((0.2 . 0.0) (0.1 . -0.2) (0.0 . -0.1) (0.0 . 0.0)) PhrasingSlur \shape #'((0.6 . 0.7) (-0.2 . 1.1) (-0.9 . -0.4) (-0.7 . -0.6)) Slur d^\(_( a\)) \shape #'((-0.5 . 3.0) (-0.8 . 3.4) (-0.3 . 4.2) (0.4 . 4.3)) PhrasingSlur \shape #'((-0.1 . 0.0) (0.1 . -0.5) (-0.0 . 0.1) (-0.2 . 0.0)) Slur a^\(_( \once \override Beam.positions = #'(2.6 . 3.0) e\)) \shape #'((-0.0 . 0.0) (0.0 . -0.2) (-0.3 . -0.2) (-0.3 . -0.1)) PhrasingSlur \shape #'((0.6 . 0.6) (0.1 . 0.5) (0.2 . 0.7) (-0.1 . 0.2)) Slur e^\(_( a\)) \shape #'((-0.4 . 3.0) (-0.5 . 3.3) (-0.3 . 3.9) (0.3 . 3.9)) PhrasingSlur a^\(_\tweak extra-offset #'(-0.1 . -0.1) \tenuto \once \override Beam.positions = #'(2.6 . 3.1) fis\)_\tweak extra-offset #'(-0 . -0.3) \tenuto \shape #'((0.3 . -0.0) (-0.0 . -0.3) (0.1 . -0.1) (0.0 . -0.2)) PhrasingSlur \shape #'((0.2 . 0.0) (-0.3 . 0.4) (-0.3 . -0.5) (-0.8 . -0.5)) Slur fis^\(_( a\)) \shape #'((-0.2 . 3.0) (-0.5 . 3.3) (-0.4 . 3.7) (-0.1 . 3.9)) PhrasingSlur \shape #'((0.0 . -0.2) (0.1 . -0.5) (-0.1 . 0.4) (-0.6 . 0.3)) Slur a^\(_( \once \override Beam.positions = #'(2.6 . 2.9) e\)) \shape #'((-0.0 . -0.1) (0.1 . -0.1) (-0.1 . -0.1) (-0.0 . 0.1)) PhrasingSlur \shape #'((0.1 . 0.2) (-0.3 . 0.1) (-0.0 . -0.3) (-0.3 . -0.5)) Slur e^\(_( a\)) a^\tweak extra-offset #'(0.5 . 0.3) \tenuto_\tenuto \bar "||" |
  \once \omit Staff.TimeSignature \time 2/4 \once \override Beam.positions = #'(1.3 . 2.8) d16^\tweak extra-offset #'(0.3 . 0.2) \tenuto_\tweak extra-offset #'(-0 . -0.2) \tenuto^\tweak extra-offset #'(-1.9 . 0.2) -\markup \bold \fontsize #0.5 "24."_\tweak extra-offset #'(-2.1 . -0) -\markup \bold \fontsize #0.5 "23." d^\tweak extra-offset #'(0.5 . 0.2) \tenuto_\tweak extra-offset #'(0 . -0.4) \tenuto \shape #'((0.2 . -0.1) (0.2 . -0.0) (0.3 . -0.1) (0.2 . -0.2)) Slur d^(_\tweak extra-offset #'(0.1 . -0.3) \tenuto a)_\tweak extra-offset #'(-0 . -0.1) \tenuto \once \override Beam.positions = #'(1.8 . 2.9) e^\tweak extra-offset #'(0.3 . 0.2) \tenuto e^\tweak extra-offset #'(0.4 . 0.3) \tenuto \shape #'((0.0 . -0.4) (0.2 . 0.0) (0.1 . -0.3) (0.1 . -0.3)) Slur e^( a) \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.61))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.72))
%}
  \euterpes-bars "34.54 62.93 89.37 115.02 140.74" \euterpes-places "10.55 13.44 16.69 19.58 22.47 25.5 28.25 31.79 | 38.22 41.18 44.51 47.47 50.43 54.19 57.29 60.18 | 66.11 68.93 72.03 74.92 77.81 80.92 83.96 86.63 | 92.41 95.08 97.97 100.65 104.11 106.79 109.39 112.42 | 118.13 120.88 123.77 126.37 129.47 132.58 135.04 138.14"
  \once \override Beam.positions = #'(1.3 . 2.9) d16^\tweak extra-offset #'(-2.6 . -0.4) -\markup \bold \fontsize #0.5 "25." d d \shape #'((0.3 . -0.5) (0.1 . -0.1) (0.2 . 0.1) (-0.3 . 0.4)) Slur a_( \once \override Beam.positions = #'(1.8 . 2.9) e) e e \shape #'((-0.6 . -1.1) (-0.2 . -1.9) (0.4 . -1.7) (0.6 . -1.5)) LaissezVibrerTie a_\laissezVibrer \bar "||" |
  \once \override Beam.positions = #'(3.0 . 1.7) \shape #'((-0.3 . 0.1) (-0.3 . 0.1) (-0.4 . 0.2) (-0.3 . 0.3)) Slur a16^(_\tweak extra-offset #'(0 . -0.1) \tenuto_\tweak extra-offset #'(0.9 . -0.9) ->^\tweak extra-offset #'(-2.4 . -2.2) -\markup \bold \fontsize #0.5 "27."_\tweak extra-offset #'(-2.9 . 0.7) -\markup \bold \fontsize #0.5 "26." d)_\tweak extra-offset #'(-0 . -0.4) \tenuto d^\tweak extra-offset #'(0.5 . 0.2) \tenuto_\tweak extra-offset #'(-0.1 . -0.5) \tenuto d^\tweak extra-offset #'(0.3 . 0.1) \tenuto_\tweak extra-offset #'(0.1 . -0.6) \tenuto \once \override Beam.positions = #'(2.9 . 1.7) \shape #'((0.2 . 0.1) (-0.1 . -0.2) (-0.6 . 0.2) (-0.7 . 0.6)) Slur a^(_\tweak extra-offset #'(1 . -0.9) -> e) e^\tweak extra-offset #'(0.4 . 0.3) \tenuto e^\tweak extra-offset #'(0.2 . 0.1) \tenuto \bar "||" |
  \once \override Beam.positions = #'(2.8 . 1.2) a16^\tweak extra-offset #'(-2 . -1) -\markup \bold \fontsize #0.5 "28." d d \shape #'((0.4 . 0.3) (-0.1 . 0.3) (0.2 . -0.3) (-0.1 . -0.5)) Slur d_( \once \override Beam.positions = #'(2.9 . 1.9) a) e e \shape #'((-0.5 . -0.5) (-0.0 . -0.9) (0.1 . -0.4) (0.4 . -0.5)) LaissezVibrerTie e_\laissezVibrer \bar "||" |
  a16^\tweak extra-offset #'(0.1 . 0.3) \tenuto_\tweak extra-offset #'(0.1 . -0.1) \tenuto^\tweak extra-offset #'(-2.2 . -1.4) -\markup \bold \fontsize #0.5 "30."_\tweak extra-offset #'(-2.4 . -0.1) -\markup \bold \fontsize #0.5 "29." a^\tweak extra-offset #'(0.4 . 0.3) \tenuto_\tenuto \shape #'((0.2 . -0.1) (0.2 . -0.1) (0.1 . 0.2) (0.1 . 0.0)) Slur a^(_\tenuto^\tweak extra-offset #'(0.9 . 0.2) -> d)_\tweak extra-offset #'(-0.1 . -0.4) \tenuto a^\tweak extra-offset #'(0.3 . 0.3) \tenuto a^\tweak extra-offset #'(0.5 . 0.4) \tenuto \shape #'((0.5 . -0.1) (0.5 . -0.1) (-0.0 . 0.1) (0.2 . -0.2)) Slur a^(^\tweak extra-offset #'(1.3 . 0.4) -> e) \bar "||" |
  a16^\tweak extra-offset #'(-2.2 . -1) -\markup \bold \fontsize #0.5 "31." a a \shape #'((0.4 . 0.5) (-0.2 . 0.3) (0.1 . -0.2) (-0.3 . -0.4)) Slur d_( a)_\tweak extra-offset #'(0.6 . -0.2) -> a a \shape #'((-0.8 . -0.7) (-0.4 . -0.9) (-0.5 . -1.4) (0.3 . -0.8)) LaissezVibrerTie e_\laissezVibrer \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.18))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.30))
%}
  \euterpes-bars "30.13 52.82 74.78 97.18 119.14 140.82" \euterpes-places "10.62 13.01 15.61 17.85 20.45 22.9 25.29 27.96 | 33.16 35.55 38 40.24 42.84 45.23 47.76 50.21 | 55.71 58.23 60.91 63.15 65.6 67.99 70.44 72.76 | 77.89 79.91 82.44 84.89 87.42 89.66 92.19 94.94 | 100.28 103.32 106.64 109.82 112.86 115.82 | 122.18 125.28 128.39 131.5 134.82 137.93"
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.8 . -0.9) (-0.5 . -0.2) (-0.2 . 0.3) (0.1 . 0.0)) Slur d16^(_\tweak extra-offset #'(0 . -0.5) \tenuto^\tweak extra-offset #'(-2.5 . -1.9) -\markup \bold \fontsize #0.5 "33."_\tweak extra-offset #'(-2.7 . 0.8) -\markup \bold \fontsize #0.5 "32." a)_\tenuto d^\tweak extra-offset #'(0.2 . 0.2) \tenuto_\tweak extra-offset #'(-0.1 . -0.4) \tenuto d^\tweak extra-offset #'(0.4 . 0.2) \tenuto_\tweak extra-offset #'(0 . -0.5) \tenuto \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.1 . 0.1) (-0.1 . 0.2) (0.0 . 0.1) (-0.1 . 0.1)) Slur e^( a) e^\tweak extra-offset #'(0.3 . 0.3) \tenuto e^\tweak extra-offset #'(0.2 . 0.2) \tenuto \bar "||" |
  \once \override Beam.positions = #'(2.7 . 2.8) d16^\tweak extra-offset #'(0.1 . 0.5) \tenuto_\tweak extra-offset #'(-0.1 . -0.4) \tenuto^\tweak extra-offset #'(-2.4 . -1.4) -\markup \bold \fontsize #0.5 "35."_\tweak extra-offset #'(-2.4 . 0.3) -\markup \bold \fontsize #0.5 "34." \shape #'((-0.1 . -0.2) (-0.1 . -0.6) (0.1 . 0.1) (-0.5 . 0.2)) Slur a_(^\tweak extra-offset #'(0.3 . 0.2) \tenuto d)^\tweak extra-offset #'(0.5 . 0.2) \tenuto \shape #'((-0.1 . 4.9) (0.2 . 4.7) (0.3 . 4.5) (0.3 . 4.2)) PhrasingSlur d^\(_\tweak extra-offset #'(-0 . -0.5) \tenuto \once \override Beam.positions = #'(2.8 . 2.8) e\)_\tweak extra-offset #'(0 . -0.4) \tenuto \shape #'((-0.1 . -0.0) (-0.0 . -0.2) (-0.6 . 0.1) (-1.1 . 0.1)) Slur a_(^\tweak extra-offset #'(0.3 . 0.2) \tenuto e)^\tweak extra-offset #'(0.3 . 0.2) \tenuto \shape #'((-0.2 . 4.9) (0.4 . 5.3) (0.1 . 5.0) (0.3 . 4.9)) LaissezVibrerTie e^\laissezVibrer_\tweak extra-offset #'(0 . -0.4) \tenuto \bar "||" |
  \shape #'((0.4 . 0.0) (0.4 . 0.0) (0.2 . -0.0) (0.2 . -0.0)) Slur a16^(_\tweak extra-offset #'(0.1 . -0.1) \tenuto^\tweak extra-offset #'(0.9 . 0.2) ->^\tweak extra-offset #'(-2.4 . -2.8) -\markup \bold \fontsize #0.5 "37."_\tweak extra-offset #'(-2.5 . 0.6) -\markup \bold \fontsize #0.5 "36." d)_\tweak extra-offset #'(-0.1 . -0.4) \tenuto a_\tenuto a_\tweak extra-offset #'(0.1 . -0.1) \tenuto \shape #'((-0.0 . -0.0) (-0.0 . 0.1) (-0.1 . 0.0) (-0.1 . 0.2)) Slur a^(^\tweak extra-offset #'(0.9 . 0.4) -> e) a a \bar "||" |
  a16_\tenuto^\tweak extra-offset #'(-2.5 . -0.9) -\markup \bold \fontsize #0.5 "38." \shape #'((0.5 . 0.4) (-0.1 . 0.4) (-0.1 . -0.4) (-0.2 . -0.2)) Slur d_( a) a_\tweak extra-offset #'(-0.2 . -0.2) \tenuto a_\tenuto \shape #'((0.1 . 0.3) (-0.3 . 0.3) (-0.2 . 0.1) (-0.2 . 0.2)) Slur e_( a) a_\tenuto \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.2 . -0.1) (0.2 . 0.0) (-0.2 . -0.0) (-0.3 . 0.0)) Slur d8^(_\tweak extra-offset #'(0 . -0.3) \tenuto^\tweak extra-offset #'(-2.4 . -2.3) -\markup \bold \fontsize #0.5 "40."_\tweak extra-offset #'(-2.8 . 0.3) -\markup \bold \fontsize #0.5 "39." a8)_\tweak extra-offset #'(-0 . -0.1) \tenuto a8^\tweak extra-offset #'(0.3 . 0.4) \tenuto_\tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.2 . -0.2) (0.1 . -0.2) (-0.3 . -0.1) (-0.4 . -0.0)) Slur e8^( a8) a8^\tweak extra-offset #'(0.3 . 0.4) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.1 . 1.7) \shape #'((0.4 . -0.0) (0.1 . 0.0) (-0.0 . 0.2) (-0.0 . -0.0)) Slur a8^(_\tweak extra-offset #'(0 . -0.1) \tenuto^\tweak extra-offset #'(-2.3 . -1.5) -\markup \bold \fontsize #0.5 "42."_\tweak extra-offset #'(-2.7 . 0.3) -\markup \bold \fontsize #0.5 "41." d8)_\tweak extra-offset #'(-0 . -0.4) \tenuto d8^\tweak extra-offset #'(0.6 . 0.1) \tenuto_\tweak extra-offset #'(0 . -0.5) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 1.8) \shape #'((0.0 . -0.1) (-0.0 . -0.1) (0.0 . -0.0) (-0.0 . 0.1)) Slur a8^( e8) e8^\tweak extra-offset #'(0.4 . 0.2) \tenuto } \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.16))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.28))
%}
  \euterpes-bars "26.73 46.46 65.53 84.1 102.74 121.81 140.53" \euterpes-places "10.4 13.22 15.9 18.79 21.46 24.35 | 29.77 32.44 35.55 38.29 41.04 44 | 49.27 51.8 54.69 57.73 60.47 63.22 | 68.35 71.02 73.84 76.37 79.26 82 | 86.7 89.3 92.12 94.94 97.39 99.92 | 105.7 108.3 110.9 113.79 116.18 119.14 | 124.56 126.87 129.62 132.44 135.11 137.71"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((-0.0 . -0.1) (0.2 . -0.2) (-0.3 . 0.0) (-0.1 . -0.2)) Slur d8^(_\tweak extra-offset #'(-0 . -0.2) \tenuto_\tweak extra-offset #'(0.6 . -1) ->^\tweak extra-offset #'(-3.1 . -2.7) -\markup \bold \fontsize #0.5 "44."_\tweak extra-offset #'(-3.4 . 2.1) -\markup \bold \fontsize #0.5 "43." a8_\tenuto d8)_\tweak extra-offset #'(0 . -0.5) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.2 . 0.2) (0.4 . 0.1) (-0.1 . 0.0) (0.1 . 0.1)) Slur e8^(_\tweak extra-offset #'(0.3 . -0.3) \tenuto_\tweak extra-offset #'(0.9 . -0.9) -> a8_\tenuto e8)_\tweak extra-offset #'(0.2 . -0.4) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((0.2 . -0.2) (0.3 . -0.1) (0.1 . -0.1) (0.2 . -0.0)) PhrasingSlur d8^\(_\tweak extra-offset #'(0.2 . -0.4) \tenuto^\tweak extra-offset #'(-2.4 . -2.4) -\markup \bold \fontsize #0.5 "46."_\tweak extra-offset #'(-2.5 . 0.3) -\markup \bold \fontsize #0.5 "45." \shape #'((0.7 . 0.0) (0.4 . -0.3) (-0.1 . 0.7) (-1.0 . 0.2)) Slur a8\)_( d8)^\tweak extra-offset #'(0.5 . 0.3) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((0.3 . -0.0) (0.3 . -0.1) (0.1 . -0.0) (0.1 . 0.1)) PhrasingSlur e8^\(_\tweak extra-offset #'(0.1 . -0.4) \tenuto \shape #'((0.1 . -0.0) (-0.3 . -0.2) (-0.1 . 0.0) (-0.5 . 0.1)) Slur a8\)_( e8)^\tweak extra-offset #'(0.2 . 0.3) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 1.7) a8_\tweak extra-offset #'(0.1 . -0.1) \tenuto^\tweak extra-offset #'(-1.8 . 0.3) -\markup \bold \fontsize #0.5 "47." d8_\tweak extra-offset #'(0.1 . -0.4) \tenuto \shape #'((0.5 . 0.5) (-0.1 . 0.5) (-0.7 . -0.6) (-0.4 . -0.8)) Slur d8_( } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 1.4) a8)_\tweak extra-offset #'(0.9 . -0.7) -> e8_\tweak extra-offset #'(-0.1 . -0.5) \tenuto \shape #'((-0.5 . -0.6) (-0.2 . -0.7) (-0.0 . -0.7) (0.2 . -0.6)) LaissezVibrerTie e8_\laissezVibrer } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.8) d8_\tweak extra-offset #'(0 . -0.4) \tenuto^\tweak extra-offset #'(-2.0 . -1.2) -\markup \bold \fontsize #0.5 "48." a8_\tenuto \shape #'((0.2 . -0.1) (-0.1 . -0.3) (0.1 . -0.0) (-0.3 . -0.1)) Slur a8_( } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 2.9) e8)_\tweak extra-offset #'(0.4 . -0.6) -> a8_\tweak extra-offset #'(0.1 . -0) \tenuto \shape #'((-0.8 . -1.1) (-0.5 . -2.0) (-0.1 . -1.7) (0.2 . -1.7)) LaissezVibrerTie a8_\laissezVibrer } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.3 . 0.1) (0.4 . 0.1) (0.1 . -0.0) (0.1 . -0.0)) PhrasingSlur d8^\(_\tweak extra-offset #'(0.2 . -0.5) \tenuto^\tweak extra-offset #'(-2.1 . -2.4) -\markup \bold \fontsize #0.5 "50."_\tweak extra-offset #'(-2.7 . 0.6) -\markup \bold \fontsize #0.5 "49." a8\)_\tenuto \shape #'((0.3 . 0.1) (0.1 . 0.0) (0.4 . 0.2) (0.1 . 0.3)) Slur d8_(^\tweak extra-offset #'(0.1 . 0.3) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 3.0) e8)^\tweak extra-offset #'(0.3 . 0.3) \tenuto \shape #'((0.1 . 0.0) (0.2 . -0.0) (0.3 . -0.1) (0.1 . -0.0)) PhrasingSlur a8^\(_\tenuto \shape #'((-0.7 . -0.8) (-0.5 . -1.0) (-0.0 . -1.3) (0.3 . -0.9)) LaissezVibrerTie e8\)_\laissezVibrer } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 3.0) \shape #'((-0.2 . -0.2) (0.3 . 0.1) (-0.2 . -0.1) (0.3 . -0.2)) PhrasingSlur d8^\(_\tweak extra-offset #'(0.1 . -0.5) \tenuto^\tweak extra-offset #'(-2.3 . -2.7) -\markup \bold \fontsize #0.5 "52."_\tweak extra-offset #'(-2.5 . 0.6) -\markup \bold \fontsize #0.5 "51." \shape #'((0.1 . -0.0) (-0.1 . -0.4) (0.1 . 0.2) (-0.5 . 0.2)) Slur a8_( d8\)) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 3.0) \shape #'((-0.1 . 0.2) (-0.4 . -0.1) (-0.3 . -0.5) (-0.0 . -0.3)) Slur e8_(^\tweak extra-offset #'(0.2 . 0.3) \tenuto a8)^\tweak extra-offset #'(0.5 . 0.2) \tenuto e8^\tweak extra-offset #'(0.4 . 0.1) \tenuto_\tweak extra-offset #'(-0 . -0.5) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) a8^\tweak extra-offset #'(0.4 . 0.2) \tenuto_\tenuto^\tweak extra-offset #'(-2.2 . -2.0) -\markup \bold \fontsize #0.5 "54."_\tweak extra-offset #'(-2.4 . 0.7) -\markup \bold \fontsize #0.5 "53." \shape #'((0.3 . 0.1) (0.3 . 0.1) (0.1 . 0.2) (0.1 . 0.0)) Slur d8^(_\tweak extra-offset #'(0.1 . -0.4) \tenuto a8)_\tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) a8^\tweak extra-offset #'(0.5 . 0.4) \tenuto_\tenuto \shape #'((0.1 . 0.1) (0.1 . 0.2) (0.1 . 0.1) (-0.1 . 0.0)) Slur e8^(_\tweak extra-offset #'(0.1 . -0.4) \tenuto a8)_\tweak extra-offset #'(0.1 . -0) \tenuto } \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.44))
%}
  \euterpes-bars "27.6 46.89 66.54 103.1 140.09" \euterpes-places "10.55 13.22 16.55 19.36 21.89 24.71 | 30.2 32.87 35.98 38.73 41.26 43.93 | 50.29 52.74 55.63 58.52 61.27 63.94 | 70.01 72.83 75.86 78.68 81.28 83.96 86.63 89.59 92.34 95.3 97.97 100.5 | 106.5 108.95 111.77 114.66 117.62 120.23 123.19 126.08 128.97 131.71 134.46 137.28"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.2 . 0.0) (0.2 . -0.1) (-0.1 . -0.1) (-0.1 . 0.1)) PhrasingSlur \shape #'((0.1 . -0.6) (0.0 . -0.6) (0.1 . 0.2) (-0.5 . 0.2)) Slur a8^\(_(^\tweak extra-offset #'(-3.3 . -2.3) -\markup \bold \fontsize #0.5 "56."_\tweak extra-offset #'(-3.4 . 1.4) -\markup \bold \fontsize #0.5 "55." d8\)) a8^\tweak extra-offset #'(0.2 . 0.4) \tenuto_\tweak extra-offset #'(-0 . -0.2) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.0 . -0.1) (-0.3 . -0.3) (0.2 . 0.0) (-0.1 . 0.2)) Slur a8_(^\tweak extra-offset #'(0.1 . 0.1) \tenuto \shape #'((0.4 . -0.0) (0.4 . -0.2) (0.1 . -0.1) (0.1 . -0.0)) PhrasingSlur e8)^\( a8\)_\tweak extra-offset #'(0.2 . -0) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.2 . -0.1) (1.0 . 0.2) (-0.5 . -0.3) (-0.1 . -0.1)) PhrasingSlur a8^\(_\tweak extra-offset #'(0.1 . -0.1) \tenuto^\tweak extra-offset #'(-2.3 . -2.7) -\markup \bold \fontsize #0.5 "58."_\tweak extra-offset #'(-2.2 . 0.9) -\markup \bold \fontsize #0.5 "57." \shape #'((0.7 . 0.6) (0.1 . 0.6) (-0.4 . -0.2) (-0.1 . -0.1)) Slur d8_( a8\)) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.2 . 0.0) (0.8 . 0.1) (-0.3 . 0.2) (0.2 . -0.1)) PhrasingSlur \shape #'((-0.2 . -0.1) (-0.5 . -0.2) (0.0 . -0.0) (-0.3 . 0.1)) Slur a8^\(_( e8) a8\)_\tweak extra-offset #'(0 . 0.1) \tenuto } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.0 . -0.4) (0.3 . -0.2) (-0.7 . -0.2) (-0.0 . -0.2)) Slur a8_(^\tweak extra-offset #'(0.4 . 0.2) \tenuto^\tweak extra-offset #'(-2.8 . -1.6) -\markup \bold \fontsize #0.5 "60."_\tweak extra-offset #'(-2.9 . 1.2) -\markup \bold \fontsize #0.5 "59." d8^\tweak extra-offset #'(0.4 . 0.2) \tenuto a8)^\tweak extra-offset #'(0.4 . 0.2) \tenuto } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.3 . -0.2) (0.5 . -0.3) (-0.2 . -0.5) (-0.4 . -0.4)) PhrasingSlur a8^\(_\tweak extra-offset #'(0.1 . -0.1) \tenuto e8_\tweak extra-offset #'(-0.1 . -0.3) \tenuto a8\)_\tenuto } \bar "||" |
  \once \omit Staff.TimeSignature \time 4/4 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.7) \shape #'((-0.1 . -0.2) (-0.2 . -0.0) (-0.0 . 1.0) (-0.1 . -0.1)) PhrasingSlur \shape #'((-0.3 . -0.0) (1.3 . -0.4) (0.4 . 0.8) (-0.1 . 0.0)) Slur d8^\(_(^\tweak extra-offset #'(-2.7 . -2.4) -\markup \bold \fontsize #0.5 "62."_\tweak extra-offset #'(-2.7 . 2.0) -\markup \bold \fontsize #0.5 "61." a8 d8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) e8 a8 e8) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.3 . -0.1) (-0.2 . -0.2) (1.7 . 0.7) (0.2 . 0.3)) Slur fis8_( a8 fis8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) e8 a8 e8\)) } \bar "||" |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.2 . -0.0) (-0.3 . 0.2) (-0.1 . 1.3) (-0.2 . 0.1)) PhrasingSlur \shape #'((-0.0 . 0.1) (1.1 . -0.5) (-1.0 . 0.1) (-0.5 . -0.3)) Slur d8^\(_(^\tweak extra-offset #'(-2.9 . -2.4) -\markup \bold \fontsize #0.5 "64."_\tweak extra-offset #'(-3.0 . 1.7) -\markup \bold \fontsize #0.5 "63." a8 d8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) a8 e8 a8) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((0.2 . -0.3) (0.4 . -0.3) (0.0 . 0.6) (-0.6 . -0.3)) Slur fis8_( a8 fis8 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 2.8) a8 e8 a8\)) } \bar "|." |
  }
  \layout { indent = 0.59\mm short-indent = 0.59\mm line-width = 199.29\mm \context { \Score \omit BarNumber } }
}
