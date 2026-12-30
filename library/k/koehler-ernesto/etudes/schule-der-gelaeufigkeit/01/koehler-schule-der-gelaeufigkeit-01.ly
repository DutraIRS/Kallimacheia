\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 1 of this edition (Jul. Heinr. Zimmermann, 1898), pages 1 to 2 of the scan.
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
  right-margin = 9.43\mm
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
  \translate #'(30.43 . -16.27) \fontsize #8.76 \concat { "Schule der Geläufigkeit." }
% facsimile only: end
% facsimile only: begin
  \translate #'(34.88 . -23.11) \fontsize #6.31 \concat { "Tägliche Studien für Flöte." }
% facsimile only: end
% facsimile only: begin
  \translate #'(45.93 . -30.86) \fontsize #3.50 \concat { \bold "C-dur." }
% facsimile only: end
%{ optimized only:
  \translate #'(45.93 . -10.48) \fontsize #3.50 \concat { \bold "C-dur." }
%}
% facsimile only: begin
  \translate #'(60.23 . -30.92) \fontsize #0.60 \concat { \bold "(Do majeur.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(60.23 . -10.54) \fontsize #0.60 \concat { \bold "(Do majeur.)" }
%}
% facsimile only: begin
  \translate #'(97.73 . -37.19) \fontsize #0.45 \concat { "Ernesto Köhler, Op. 77." }
% facsimile only: end
  \translate #'(0.28 . -171.50) \fontsize #-1.13 \override #'(line-width . 121.78) \justify-line { "*)" "Diese" "Noten" "müssen" "recht" \italic "pp," "allmählig" \italic "crescendo" "bis" "zum" \italic "ff," "dann" "wieder" \italic "decrescendo" "bis" "zum" \italic "pp" "gespielt" "werden." "Auf" "recht" "genaue" "In-" }
  \translate #'(0.11 . -173.44) \fontsize #-1.13 \override #'(line-width . 121.15) \justify-line { "tonation" "achten." "Das" "Zeichen" "(’)" "bedeutet," "dass" "man" "Athem" "holen" "soll." "Die" "diatonischen" "Gammen" "müssen" "erst" "langsam," "später" "allmählig" }
  \translate #'(0.23 . -175.38) \fontsize #-1.13 \override #'(line-width . 42.17) \justify-line { "schneller" "und" "streng" "im" "Takt" "gespielt" "werden." }
% facsimile only: begin
  \translate #'(0.11 . -177.94) \fontsize #-2.20 \override #'(line-width . 41.03) \justify-line { "Copyright" "1898" "by" "Jul." "Heinr." "Zimmermann," "Leipzig." }
% facsimile only: end
% facsimile only: begin
  \translate #'(101.21 . -178.23) \fontsize #-6.25 \override #'(line-width . 19.95) \justify-line { "Stich" "und" "Druck" "von" "F.M.Geidel," "Leipzig." }
% facsimile only: end
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.57)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.94
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.24))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.86))
%}
  \euterpes-bars "120.58" \euterpes-places "7.07 13.16 18.63 24.73 31 36.98 42.85 48.61 54.25 60.01 65.59 71.18 76.7 82.4 87.59 93.46 98.87 104.85 110.21 116.25"
  \clef treble \once \omit Staff.TimeSignature \time 20/1 c1^\tweak extra-offset #'(-6.28 . 1.20) -\markup \fontsize #0.0 \concat { "*) " \bold "Ausgehaltene Noten." } _\tweak font-size #4.2 -\tweak extra-offset #'(-0.20 . -0.03) \espressivo^\tweak extra-offset #'(-0.51 . -0.23) \fermata e1_\tweak font-size #4.2 -\tweak extra-offset #'(-0.23 . -0.06) \espressivo^\tweak extra-offset #'(-0.40 . -0.28) \fermata g1_\tweak font-size #4.2 -\tweak extra-offset #'(0.14 . 0.17) \espressivo^\tweak extra-offset #'(0.06 . -0.28) \fermata c'1_\tweak extra-offset #'(0.22 . 0.35) -\markup \fontsize #0.4 \italic "simile" ^\tweak extra-offset #'(0.17 . -0.23) \fermata e'1^\tweak extra-offset #'(-0.17 . -0.06) \fermata g'1^\tweak extra-offset #'(-0.11 . -0.03) \fermata c''1^\tweak extra-offset #'(-0.06 . -0.06) \fermata e''1^\tweak extra-offset #'(-0.17 . -0.14) \fermata g''1^\tweak extra-offset #'(-0.28 . -0.06) \fermata f''1^\tweak extra-offset #'(-0.28 . 0.03) \fermata d''1^\tweak extra-offset #'(-0.23 . -0.06) \fermata b'1^\tweak extra-offset #'(-0.23 . -0.06) \fermata g'1^\tweak extra-offset #'(-0.28 . -0.03) \fermata f'1^\tweak extra-offset #'(-0.40 . 0.00) \fermata d'1^\tweak extra-offset #'(0.11 . -0.17) \fermata b1^\tweak extra-offset #'(-0.23 . -0.28) \fermata g1^\tweak extra-offset #'(0.11 . -0.28) \fermata f1^\tweak extra-offset #'(-0.23 . -0.28) \fermata d1^\tweak extra-offset #'(0.00 . -0.23) \fermata c1
  % facsimile only: begin
  ^\tweak extra-offset #'(4.95 . 26.43) -\markup \fontsize #1.0 \bold "3"
  % facsimile only: end
  ^\tweak extra-offset #'(-0.34 . -0.34) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.24))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.31))
%}
  \euterpes-bars "36.87 64.85 92.89 121.35" \euterpes-places "8.89 11.8 13.56 15.27 17.1 18.98 20.69 22.4 24.33 26.16 27.64 29.63 31.4 33.11 35.05 | 38.86 41.49 43.2 44.91 46.61 48.32 49.98 51.57 53.28 54.99 56.76 58.41 60.01 61.72 63.31 | 66.73 69.52 71.23 72.89 74.54 76.19 77.9 79.67 81.32 82.97 84.68 86.39 87.93 89.64 91.29 | 94.54 97.16 98.87 100.58 102.29 103.94 105.6 107.19 108.79 110.55 112.21 113.92 115.68 117.33 119.27"
  \time 4/4 \stemUp \once \override Beam.positions = #'(0.7 . 1.6) c8^\tweak extra-offset #'(-7.62 . 0.26) -\markup \fontsize #0.3 \bold "Diatonische Dur-Tonleiter." [  \once \override BreathingSign.extra-offset = #'(-0.74 . -0.86) \breathe \shape #'((0.4 . 0.3) (-0.9 . 0.7) (2.5 . 1.0) (0.1 . 0.3)) Slur d16_( e] \stemNeutral \once \override Beam.positions = #'(2.0 . 3.1) f g a b \once \override Beam.positions = #'(3.5 . 2.2) c' b a g \once \override Beam.positions = #'(1.7 . 0.3) f e d c |
  \stemUp \once \override Beam.positions = #'(0.8 . 1.8) d8)[  \once \override BreathingSign.extra-offset = #'(-0.57 . -0.69) \breathe \shape #'((-0.0 . 0.2) (-2.3 . 1.2) (1.5 . 0.4) (0.3 . 0.2)) Slur e16_( f] \stemNeutral \once \override Beam.positions = #'(2.3 . 3.4) g a b c' \stemUp \once \override Beam.positions = #'(4.0 . 2.7) d' c' b a \stemNeutral \once \override Beam.positions = #'(2.1 . 1.0) g f e d |
  \stemUp \once \override Beam.positions = #'(1.4 . 2.4) e8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.12) \breathe \shape #'((-0.3 . -0.0) (-1.6 . 0.5) (1.3 . 0.0) (-0.0 . 0.1)) Slur f16_( g] \once \override Beam.positions = #'(2.9 . 4.0) a b c' d' \once \override Beam.positions = #'(4.4 . 3.1) e' d' c' b \stemNeutral \once \override Beam.positions = #'(2.4 . 1.3) a g f e |
  \stemUp \once \override Beam.positions = #'(1.8 . 2.8) f8)[  \once \override BreathingSign.extra-offset = #'(-0.63 . 0.00) \breathe \shape #'(((-0.1 . -0.1) (0.0 . 0.0) (-0.3 . 0.6) (-0.3 . 0.0)) ((0.5 . 2.3) (0.8 . 3.7) (0.8 . 3.1) (0.9 . 2.4))) Slur g16_( a] \once \override Beam.positions = #'(3.4 . 4.7) b c' d' e' \once \override Beam.positions = #'(4.9 . 3.7) f' e' d' c' \stemNeutral \once \override Beam.positions = #'(3.2 . 1.9) b a g f |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.77))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.28))
%}
  \euterpes-bars "33.34 62.29 91.29 121.24" \euterpes-places "6.33 9 10.77 12.48 14.25 15.9 17.61 19.43 21.03 22.79 24.62 26.33 28.21 29.8 31.57 | 35.1 37.67 39.43 41.14 42.85 44.62 46.39 48.1 49.92 51.8 53.51 55.22 57.04 58.64 60.35 | 63.94 66.9 68.61 70.32 72.03 73.8 75.51 77.27 79.04 80.86 82.63 84.23 85.88 87.64 89.41 | 93.12 95.91 97.62 99.5 101.32 103.09 105.08 106.91 108.67 110.67 112.49 114.2 116.02 117.68 119.44"
  \stemDown \once \override Beam.positions = #'(-4.1 . -3.1) g8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.99) \breathe \shape #'((-0.4 . -0.0) (-0.0 . 0.4) (0.0 . 0.4) (0.4 . 1.1)) Slur a16^( b] \stemNeutral c' d' e' f' \once \override Beam.positions = #'(-1.3 . -2.3) g' f' e' d' \stemDown \once \override Beam.positions = #'(-2.8 . -3.9) c' b a g |
  \once \override Beam.positions = #'(-3.2 . -2.2) a8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.82) \breathe \shape #'((-0.1 . 0.4) (2.2 . 1.2) (0.3 . -0.0) (0.7 . 0.4)) Slur b16^( c'] \stemNeutral d' e' f' g' a' g' f' e' \once \override Beam.positions = #'(-2.2 . -3.2) d' c' b a |
  \stemDown \once \override Beam.positions = #'(-3.0 . -2.0) b8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . -0.88) \breathe \shape #'((-0.5 . -0.0) (-0.1 . 1.2) (1.7 . 0.5) (0.5 . 0.0)) Slur c'16^( d'] \stemNeutral \once \override Beam.positions = #'(-1.8 . -0.5) e' f' g' a' \once \override Beam.positions = #'(-0.1 . -1.4) b' a' g' f' e' d' c' b |
  \stemDown \once \override Beam.positions = #'(-2.7 . -1.8) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.77) \breathe \shape #'(((-0.4 . -0.5) (-0.3 . 1.1) (-0.9 . -0.2) (-0.6 . 0.9)) ((0.6 . 0.0) (0.5 . 0.1) (0.7 . -0.2) (-0.0 . -0.2))) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.2 . -0.1) f' g' a' b' \once \override Beam.positions = #'(0.2 . -1.0) c'' b' a' g' \once \override Beam.positions = #'(-1.2 . -2.4) f' e' d' c' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.08))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.03))
%}
  \euterpes-bars "33.51 62.51 91.41 121.35" \euterpes-places "6.44 9.35 11.06 12.76 14.47 16.18 17.89 19.66 21.37 23.14 24.96 26.73 28.55 30.09 31.8 | 35.39 37.9 39.61 41.43 43.08 44.91 46.67 48.44 50.2 51.97 53.68 55.45 57.1 58.81 60.58 | 64.28 67.13 68.84 70.49 72.26 74.03 75.73 77.5 79.27 80.92 82.74 84.4 86.16 87.7 89.58 | 93.23 96.02 97.79 99.67 101.49 103.14 105.2 106.96 108.79 110.72 112.66 114.43 116.14 117.79 119.61"
  \stemDown \once \override Beam.positions = #'(-2.3 . -1.3) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . -0.54) \breathe \shape #'((0.0 . 0.2) (2.1 . 1.1) (-0.3 . 0.4) (-0.1 . 0.3)) Slur e'16^( f'] \stemNeutral \once \override Beam.positions = #'(-1.0 . -0.1) g' a' b' c'' \once \override Beam.positions = #'(-0.1 . -0.8) d'' c'' b' a' g' f' e' d' |
  \stemDown \once \override Beam.positions = #'(-1.9 . -1.1) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.00) \breathe \shape #'((-0.1 . 0.3) (2.1 . 1.0) (1.3 . -0.1) (0.0 . 0.2)) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.7 . 0.2) a' b' c'' d'' \once \override Beam.positions = #'(0.3 . -0.5) e'' d'' c'' b' a' g' f' e' |
  \stemDown \once \override Beam.positions = #'(-1.2 . -0.5) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.28 . 0.23) \breathe \shape #'((0.0 . 0.2) (2.1 . 1.5) (1.4 . -0.9) (0.1 . 0.1)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.4 . 0.2) b' c'' d'' e'' \once \override Beam.positions = #'(0.7 . 0.0) f'' e'' d'' c'' b' a' g' f' |
  \stemDown \once \override Beam.positions = #'(-1.1 . -0.4) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . 0.86) \breathe \shape #'(((-0.5 . 0.1) (1.3 . 1.0) (-2.9 . 0.7) (-1.0 . 1.0)) ((0.6 . 0.0) (0.5 . -0.2) (-0.1 . -0.0) (-0.0 . -0.0))) Slur a'16^( b'] \stemNeutral c'' d'' e'' f'' \once \override Beam.positions = #'(0.8 . 0.2) g'' f'' e'' d'' c'' b' a' g' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.64))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.04))
%}
  \euterpes-bars "33.45 62.51 91.35 121.3" \euterpes-places "6.44 9.23 11 12.71 14.42 16.18 17.89 19.83 21.43 23.08 25.02 26.67 28.44 30.15 31.91 | 35.39 37.95 39.66 41.37 43.08 44.85 46.73 48.44 50.15 52.03 53.68 55.39 57.16 58.87 60.58 | 64.28 67.07 68.84 70.43 72.26 74.08 75.73 77.5 79.27 81.03 82.69 84.4 86.16 87.7 89.47 | 93.06 95.96 97.79 99.61 101.49 103.26 105.14 106.96 108.67 110.72 112.66 114.37 116.02 117.73 119.56"
  \stemDown \once \override Beam.positions = #'(-0.2 . 0.1) a'8)[  \once \override BreathingSign.extra-offset = #'(-0.28 . 1.02) \breathe \shape #'((-0.5 . -0.3) (-0.3 . 0.3) (1.0 . 1.3) (-0.1 . 0.2)) Slur b'16^( c''] \stemNeutral \once \override Beam.positions = #'(0.3 . 0.9) d'' e'' f'' g'' \once \override Beam.positions = #'(0.8 . 0.5) a'' g'' f'' e'' d'' c'' b' a' |
  \stemDown \once \override Beam.positions = #'(-0.9 . -0.3) g'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . 0.85) \breathe \shape #'((-0.2 . 0.2) (1.9 . 0.7) (-0.2 . 0.4) (0.3 . 0.1)) Slur a'16^( b'] \stemNeutral c'' d'' e'' f'' \once \override Beam.positions = #'(0.8 . 0.2) g'' f'' e'' d'' c'' b' a' g' |
  \stemDown \once \override Beam.positions = #'(-1.2 . -0.8) f'8)[  \once \override BreathingSign.extra-offset = #'(-0.34 . 0.28) \breathe \shape #'((-0.5 . -0.3) (-0.2 . 0.6) (1.5 . 0.8) (0.4 . -0.1)) Slur g'16^( a'] \stemNeutral \once \override Beam.positions = #'(-0.5 . 0.1) b' c'' d'' e'' f'' e'' d'' c'' \once \override Beam.positions = #'(-0.6 . -1.1) b' a' g' f' |
  \stemDown \once \override Beam.positions = #'(-1.8 . -1.0) e'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . -0.45) \breathe \shape #'(((-0.4 . 0.1) (1.5 . 2.1) (0.8 . -1.1) (-0.4 . 0.2)) ((0.8 . 0.2) (0.6 . 0.1) (0.7 . 0.1) (0.0 . -0.1))) Slur f'16^( g'] \stemNeutral \once \override Beam.positions = #'(-0.9 . -0.0) a' b' c'' d'' \once \override Beam.positions = #'(0.2 . -0.5) e'' d'' c'' b' \once \override Beam.positions = #'(-0.8 . -1.4) a' g' f' e' |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.72))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.56))
%}
  \euterpes-bars "33.51 62.51 91.29 121.32" \euterpes-places "6.61 9.46 11.17 12.82 14.47 16.24 17.95 19.83 21.43 23.19 25.02 26.67 28.44 30.15 31.8 | 35.39 38.07 39.72 41.37 43.08 44.91 46.73 48.44 50.15 52.03 53.68 55.45 57.16 58.81 60.58 | 64.28 67.13 68.84 70.55 72.26 74.03 75.73 77.44 79.27 81.03 82.57 84.34 86.05 87.64 89.47 | 93.17 95.91 97.67 99.55 101.44 103.14 105.14 106.96 108.79 110.67 112.43 114.31 116.02 117.73 119.5"
  \stemDown \once \override Beam.positions = #'(-2.0 . -1.1) d'8)[  \once \override BreathingSign.extra-offset = #'(-0.46 . -0.63) \breathe \shape #'((-0.2 . -0.1) (-1.7 . 0.4) (-1.0 . 0.4) (-0.7 . 0.9)) Slur e'16^( f'] \stemNeutral g' a' b' c'' \once \override Beam.positions = #'(0.1 . -0.5) d'' c'' b' a' g' f' e' d' |
  \stemDown \once \override Beam.positions = #'(-2.6 . -1.8) c'8)[  \once \override BreathingSign.extra-offset = #'(-0.40 . -0.74) \breathe \shape #'((0.0 . 0.3) (6.2 . 1.0) (1.1 . -0.0) (0.0 . 0.4)) Slur d'16^( e'] \stemNeutral \once \override Beam.positions = #'(-1.3 . -0.1) f' g' a' b' \once \override Beam.positions = #'(-0.0 . -0.9) c'' b' a' g' \once \override Beam.positions = #'(-1.4 . -2.4) f' e' d' c' |
  \stemDown \once \override Beam.positions = #'(-2.9 . -2.1) b8)[  \once \override BreathingSign.extra-offset = #'(-0.51 . -0.68) \breathe \shape #'((-0.4 . 0.2) (1.7 . 0.7) (-0.2 . 0.4) (0.3 . 0.3)) Slur c'16^( d'] \stemNeutral \once \override Beam.positions = #'(-1.7 . -0.5) e' f' g' a' b' a' g' f' \once \override Beam.positions = #'(-1.7 . -2.8) e' d' c' b |
  \stemDown \once \override Beam.positions = #'(-3.3 . -2.5) a8)[  \once \override BreathingSign.extra-offset = #'(-0.68 . -0.80) \breathe \shape #'(((-0.3 . -0.3) (-1.7 . 0.2) (1.3 . 1.2) (0.2 . 0.7)) ((0.7 . -0.0) (0.5 . -0.0) (0.6 . -0.2) (-0.1 . -0.2))) Slur b16^( c'] \stemNeutral d' e' f' g' \once \override Beam.positions = #'(-0.4 . -1.8) a' g' f' e' \once \override Beam.positions = #'(-2.3 . -3.5) d' c' b a |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.34))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.64))
%}
  \euterpes-bars "31.97 59.15 86.22 113.29 120.58" \euterpes-places "6.55 9.06 10.77 12.37 13.96 15.67 17.32 19.09 20.52 22.17 23.88 25.53 27.01 28.78 30.37 | 33.62 36.24 38.01 39.55 41.09 42.68 44.34 45.99 47.64 49.35 50.89 52.43 54.08 55.85 57.5 | 60.8 63.37 64.91 66.62 68.27 69.87 71.57 73.23 74.94 76.59 78.07 79.67 81.43 83.09 84.74 | 88.04 90.27 91.98 93.86 95.57 97.22 98.81 100.47 101.89 103.71 105.37 106.85 108.44 110.15 111.81 | 115.23 118.41"
  \stemDown \once \override Beam.positions = #'(-3.8 . -2.7) g8)[  \once \override BreathingSign.extra-offset = #'(-0.74 . -0.85) \breathe \shape #'((-0.3 . -0.2) (-1.8 . -0.2) (-0.0 . 1.4) (0.4 . 1.3)) Slur a16^( b] \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.2) c' d' e' f' g' f' e' d' \stemDown \once \override Beam.positions = #'(-2.5 . -3.6) c' b a g |
  \once \override Beam.positions = #'(-4.1 . -3.2) f8)[  \once \override BreathingSign.extra-offset = #'(-0.63 . -0.91) \breathe \shape #'((-0.1 . -0.3) (-1.2 . 1.0) (-0.6 . -0.3) (-0.7 . -2.1)) Slur g16^( a] \stemNeutral b c' d' e' \once \override Beam.positions = #'(-1.4 . -2.5) f' e' d' c' \stemDown \once \override Beam.positions = #'(-3.0 . -4.2) b a g f |
  \stemUp \once \override Beam.positions = #'(1.2 . 2.3) e8)[  \once \override BreathingSign.extra-offset = #'(-0.80 . -0.11) \breathe \shape #'((0.2 . -0.0) (2.1 . -0.2) (3.1 . 1.8) (-0.0 . 0.2)) Slur f16_( g] \once \override Beam.positions = #'(2.8 . 4.3) a b c' d' \once \override Beam.positions = #'(4.4 . 3.2) e' d' c' b \stemNeutral \once \override Beam.positions = #'(2.7 . 1.4) a g f e |
  \stemUp \once \override Beam.positions = #'(0.9 . 1.8) d8)[  \once \override BreathingSign.extra-offset = #'(-0.85 . -0.79) \breathe \shape #'((0.2 . 0.1) (0.5 . 0.3) (2.4 . 0.7) (-0.0 . 0.2)) Slur e16_( f] \stemNeutral \once \override Beam.positions = #'(2.2 . 3.5) g a b c' \stemUp \once \override Beam.positions = #'(3.8 . 2.6) d' c' b a \stemNeutral g f e d |
  c2) r \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.72))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.46))
%}
  \euterpes-bars "36.02 65.19 93.23 120.92" \euterpes-places "9.29 11.85 13.68 15.39 17.1 18.86 20.57 22.22 23.76 25.7 27.47 29.01 30.72 32.48 34.08 | 38.35 41.03 42.74 44.45 46.1 47.81 49.46 51.34 52.94 54.82 56.42 58.13 59.78 61.55 63.25 | 67.47 69.75 71.52 73.11 74.88 76.59 78.24 79.95 81.43 83.14 84.97 86.45 88.1 89.75 91.52 | 95.28 97.85 99.44 101.09 102.75 104.46 106.05 107.7 109.3 111.01 112.72 114.49 116.08 117.79 119.39"
  \once \override Staff.TimeSignature.extra-offset = #'(0.4 . 0) \time 4/4 \once \override Beam.positions = #'(0.2 . 1.3) c8^\tweak extra-offset #'(-5.00 . -0.23) -\markup \fontsize #0.6 \concat { "Man versuche alle Dur-Tonleitern auch mit folgenden Bindungen, " \italic "staccato" " und mit Doppel-Zunge." } \shape #'((-0.4 . 0.1) (-0.5 . 0.1) (-0.3 . -0.4) (-0.0 . 0.2)) Slur d16_( e) \once \override Beam.positions = #'(1.8 . 3.2) \shape #'((-0.2 . 0.0) (-0.2 . 0.1) (0.4 . -0.1) (0.0 . 0.2)) Slur f_( g) \shape #'((-0.1 . 0.0) (-0.2 . 0.0) (0.4 . -0.1) (0.0 . 0.1)) Slur a_( b) \once \override Beam.positions = #'(3.5 . 2.1) \shape #'((-0.3 . 0.0) (-0.3 . 0.1) (0.3 . 0.0) (0.3 . 0.2)) Slur c'_( b) \shape #'((-0.4 . -0.0) (-0.0 . -0.4) (0.5 . 0.1) (0.1 . 0.1)) Slur a_( g) \once \override Beam.positions = #'(1.5 . 0.3) \shape #'((-0.5 . 0.2) (-0.2 . -0.1) (-0.0 . 0.2) (-0.0 . 0.2)) Slur f_( e) \shape #'((-0.2 . 0.2) (0.1 . -0.2) (0.1 . 0.1) (0.3 . 0.2)) Slur d_( c) \bar "||" |
  \once \override Beam.positions = #'(0.1 . 1.1) c8-\tweak extra-offset #'(-0.01 . -0.34) -. d16-\tweak extra-offset #'(-0.04 . -0.32) -. \shape #'((-0.2 . 0.1) (-0.2 . 0.1) (-0.1 . -0.3) (0.1 . 0.3)) Slur e_( \once \override Beam.positions = #'(1.8 . 3.1) f) \shape #'((-0.1 . 0.3) (-0.7 . -0.3) (0.3 . 0.1) (0.2 . 0.2)) Slur g_( a) \shape #'((-0.2 . -0.1) (-0.3 . 0.0) (0.1 . 0.2) (-0.1 . 0.2)) Slur b_( \once \override Beam.positions = #'(3.7 . 2.3) c') \shape #'((-0.0 . 0.1) (-0.3 . -0.1) (0.0 . 0.3) (-0.1 . 0.1)) Slur b_( a) \shape #'((-0.1 . 0.2) (-0.4 . -0.1) (0.1 . 0.1) (0.0 . 0.1)) Slur g_( \once \override Beam.positions = #'(1.8 . 0.4) f) \shape #'((-0.5 . 0.3) (-0.2 . -0.1) (-0.0 . 0.2) (0.0 . 0.2)) Slur e_( d) c-\tweak extra-offset #'(-0.09 . -0.16) -. \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.4) c8 \shape #'((-0.3 . 0.0) (-0.2 . 0.1) (-0.2 . -0.3) (0.3 . 0.1)) Slur d16_( e \once \override Beam.positions = #'(1.8 . 3.3) f ) \shape #'((-0.4 . -0.0) (-0.3 . 0.1) (-0.6 . -0.6) (0.1 . 0.0)) Slur g_( a b \once \override Beam.positions = #'(3.4 . 2.1) c') \shape #'((-0.3 . 0.1) (-0.5 . 0.1) (0.1 . -0.1) (0.2 . 0.1)) Slur b _( a g \once \override Beam.positions = #'(1.4 . 0.3) f) \shape #'((-0.3 . 0.1) (0.2 . -0.2) (0.2 . 0.2) (0.2 . 0.1)) Slur e_( d c) \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.2) c8-\tweak extra-offset #'(-0.05 . -0.15) -. d16-\tweak extra-offset #'(0.00 . -0.29) -. e-\tweak extra-offset #'(-0.01 . -0.20) -. \once \override Beam.positions = #'(1.8 . 3.2) \shape #'((-0.1 . 0.0) (-0.2 . 0.1) (0.5 . -0.1) (0.1 . 0.2)) Slur f_( g) a-\tweak extra-offset #'(-0.10 . -0.29) -. b-\tweak extra-offset #'(-0.07 . 0.06) -. \once \override Beam.positions = #'(3.4 . 2.1) \shape #'((0.2 . -0.4) (0.3 . -0.6) (0.4 . 0.1) (0.3 . -0.1)) Slur c'_( b) a-\tweak extra-offset #'(0.02 . -0.09) -. g-\tweak extra-offset #'(0.01 . 0.04) -. \once \override Beam.positions = #'(1.8 . 0.5) \shape #'((-0.3 . 0.2) (-0.0 . -0.3) (0.0 . -0.0) (0.2 . 0.0)) Slur f_( e) d-\tweak extra-offset #'(-0.07 . -0.19) -. c-\tweak extra-offset #'(0.06 . -0.26) -. \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.58))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.76))
%}
  \euterpes-bars "34.02 63.25 92.55 120.81" \euterpes-places "6.72 9.17 11 12.76 14.59 16.36 18.01 19.77 21.54 23.36 24.85 26.67 28.27 30.32 32.37 | 36.13 38.81 40.63 42.4 44.16 45.93 47.7 49.52 51.12 52.88 54.48 56.3 58.01 59.78 61.49 | 65.59 68.27 70.04 71.69 73.4 75.11 76.93 78.64 80.41 81.95 83.83 85.48 87.3 88.9 90.84 | 94.6 97.22 98.87 100.52 102.23 103.89 105.48 107.25 109.07 110.61 112.26 114.09 115.68 117.33 119.1"
  \once \override Beam.positions = #'(0.1 . 1.2) c8 \shape #'((-0.3 . 0.2) (-0.3 . 0.1) (-0.2 . -0.1) (0.1 . 0.2)) Slur d16_( e) \once \override Beam.positions = #'(1.8 . 3.1) f-\tweak extra-offset #'(-0.14 . -0.15) -. g-\tweak extra-offset #'(-0.13 . 0.11) -. \shape #'((-0.1 . -0.1) (-0.0 . -0.1) (-0.1 . -0.2) (0.1 . 0.2)) Slur a_( b) \once \override Beam.positions = #'(3.4 . 2.4) c'-\tweak extra-offset #'(-0.15 . -0.07) -. b-\tweak extra-offset #'(-0.22 . 0.11) -. \shape #'((-0.4 . 0.0) (-0.6 . 0.2) (0.4 . -0.2) (0.2 . 0.0)) Slur a_( g) f-\tweak extra-offset #'(-0.07 . -0.08) -. e-\tweak extra-offset #'(-0.09 . -0.16) -. \shape #'((-0.1 . 0.1) (0.2 . -0.3) (0.1 . 0.1) (-0.0 . 0.1)) Slur d_( c) \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.3) c8-. d16-\tweak extra-offset #'(-0.04 . -0.25) -. e-\tweak extra-offset #'(0.01 . -0.29) -. \shape #'((-0.4 . -0.0) (-0.3 . 0.1) (0.2 . -0.4) (0.4 . 0.5)) Slur f_( g a) b-\tweak extra-offset #'(-0.07 . 0.08) -. \once \override Beam.positions = #'(3.3 . 2.1) \shape #'((-0.6 . 0.5) (-0.0 . -0.3) (0.1 . 0.2) (0.2 . -0.0)) Slur c'_( b a) g-\tweak extra-offset #'(-0.04 . 0.07) -. \once \override Beam.positions = #'(1.5 . 0.3) \shape #'((-0.3 . -0.1) (0.2 . -0.2) (0.1 . 0.1) (0.1 . 0.1)) Slur f_( e d) c-\tweak extra-offset #'(-0.23 . 0.07) -. \bar "||" |
  \once \override Beam.positions = #'(0.2 . 1.2) c8-\tweak extra-offset #'(-0.07 . 0.00) -. \shape #'((-0.3 . 0.1) (-0.3 . 0.1) (-0.1 . -0.2) (0.2 . 0.1)) Slur d16_( e) f-\tweak extra-offset #'(0.01 . -0.03) -. \shape #'((-0.4 . -0.2) (-0.4 . 0.1) (-0.1 . -0.5) (0.0 . 0.2)) Slur g_( a b) \once \override Beam.positions = #'(3.4 . 2.4) c'-\tweak extra-offset #'(-0.03 . 0.04) -. \shape #'((-0.5 . 0.1) (0.0 . -0.5) (0.4 . 0.1) (0.1 . -0.1)) Slur b_( a g) f-\tweak extra-offset #'(-0.10 . 0.06) -. \shape #'((-0.2 . -0.1) (0.2 . -0.2) (0.2 . 0.1) (0.1 . 0.1)) Slur e_( d c) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 1.8) c8-. d16-\tweak extra-offset #'(0.06 . -0.25) -. \shape #'((-0.6 . 0.1) (-0.3 . 0.0) (-0.5 . -0.3) (-0.0 . 0.2)) LaissezVibrerTie e_( \once \override Beam.positions = #'(2.1 . 3.2) f) g-\tweak extra-offset #'(-0.07 . 0.06) -. \shape #'((-0.5 . 0.1) (-0.5 . 0.0) (0.1 . -0.1) (-0.1 . 0.1)) LaissezVibrerTie a_( b) \once \override Beam.positions = #'(3.3 . 2.1) c'-\tweak extra-offset #'(0.09 . -0.07) -. \shape #'((-0.4 . 0.2) (-0.6 . -0.0) (0.0 . -0.0) (0.1 . 0.1)) LaissezVibrerTie b_( a) g-\tweak extra-offset #'(0.02 . 0.05) -. \once \override Beam.positions = #'(1.4 . 0.5) \shape #'((-0.5 . 0.1) (-0.2 . -0.1) (-0.1 . 0.0) (0.1 . 0.2)) LaissezVibrerTie f_( e) d-\tweak extra-offset #'(-0.08 . -0.15) -. \shape #'((-1.2 . -0.5) (-0.9 . -0.8) (-0.7 . -0.6) (-0.4 . -0.5)) LaissezVibrerTie c\laissezVibrer \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.66))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.30))
%}
  \euterpes-bars "37.9 89.18 120.81" \euterpes-places "6.72 9.8 11.91 14.02 15.96 17.89 20.06 22 24.05 25.93 28.09 30.2 32.2 34.25 36.19 | 40.46 43.59 45.65 47.53 49.58 51.52 53.11 54.76 56.25 57.73 59.27 60.98 62.46 63.94 65.48 67.02 68.67 70.15 71.69 73.17 74.82 76.25 77.9 79.5 81.15 82.46 84.05 85.65 87.3 | 91.58 94.03 96.31 97.73 99.95 101.55 104 105.48 107.82 109.07 111.69 113.17 115.68 117.05 119.44"
  \once \override Beam.positions = #'(0.8 . 1.8) c8-\tweak extra-offset #'(-0.11 . -0.10) -. d16-\tweak extra-offset #'(-0.10 . -0.09) -. e-\tweak extra-offset #'(-0.03 . -0.18) -. \once \override Beam.positions = #'(2.0 . 3.3) f-\tweak extra-offset #'(-0.19 . -0.07) -. g-\tweak extra-offset #'(-0.18 . -0.03) -. a-. b-\tweak extra-offset #'(-0.11 . 0.05) -. \once \override Beam.positions = #'(3.6 . 2.3) c'-\tweak extra-offset #'(-0.11 . 0.11) -. b-\tweak extra-offset #'(-0.08 . 0.12) -. a-\tweak extra-offset #'(-0.08 . -0.02) -. g-\tweak extra-offset #'(-0.13 . 0.13) -. \once \override Beam.positions = #'(1.8 . 0.3) f-\tweak extra-offset #'(-0.14 . 0.04) -. e-\tweak extra-offset #'(-0.19 . -0.09) -. d-\tweak extra-offset #'(0.00 . -0.21) -. c^\tweak extra-offset #'(2.64 . -0.15) -\markup \fontsize #0.6 "Mit der Doppel-Zunge. (man spreche die Worte Tu-cu)" -\tweak extra-offset #'(-0.06 . -0.18) -. \bar "||" |
  \once \override Beam.positions = #'(1.0 . 2.1) c8 d32_\tweak extra-offset #'(0.02 . -0.34) -\markup \fontsize #-2.9 "tu-cu-tu-cu" d e-\tweak extra-offset #'(0.05 . -0.32) -. e-\tweak extra-offset #'(-0.03 . -0.19) -. \once \override Beam.positions = #'(2.2 . 3.5) f-\tweak extra-offset #'(-0.16 . -0.04) -. f-\tweak extra-offset #'(-0.03 . -0.01) -. g-\tweak extra-offset #'(-0.08 . 0.06) -. g-\tweak extra-offset #'(-0.08 . 0.10) -. a-\tweak extra-offset #'(-0.13 . -0.02) -. a-\tweak extra-offset #'(-0.05 . -0.11) -. b-\tweak extra-offset #'(-0.03 . 0.08) -. b-\tweak extra-offset #'(-0.08 . 0.03) -. \once \override Beam.positions = #'(4.2 . 2.8) c'-\tweak extra-offset #'(-0.05 . -0.02) -. c'-\tweak extra-offset #'(-0.17 . -0.01) -. b-\tweak extra-offset #'(0.02 . -0.03) -. b-\tweak extra-offset #'(-0.13 . -0.00) -. a-\tweak extra-offset #'(-0.00 . 0.09) -. a-\tweak extra-offset #'(-0.00 . -0.04) -. g-\tweak extra-offset #'(-0.13 . 0.10) -. g-\tweak extra-offset #'(-0.20 . 0.06) -. \once \override Beam.positions = #'(2.6 . 1.2) f-\tweak extra-offset #'(-0.04 . 0.03) -. f-\tweak extra-offset #'(-0.15 . 0.02) -. e-\tweak extra-offset #'(-0.09 . -0.21) -. e-\tweak extra-offset #'(-0.23 . -0.13) -. d-\tweak extra-offset #'(-0.01 . -0.18) -. d-\tweak extra-offset #'(-0.17 . -0.13) -. c-\tweak extra-offset #'(0.03 . -0.13) -. c-\tweak extra-offset #'(-0.09 . -0.10) -. \bar "||" |
  \once \override Beam.positions = #'(1.0 . 1.8) c8_\tweak extra-offset #'(-0.04 . -0.07) -\markup \fontsize #0.4 \italic "staccato oder legato" d16. e32 \once \override Beam.positions = #'(2.0 . 3.2) f16. g32 a16. b32 \once \override Beam.positions = #'(3.6 . 2.3) c'16. b32 a16. g32 \once \override Beam.positions = #'(2.2 . 0.9) f16. e32 d16. c32 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.10))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.17))
%}
  \euterpes-bars "62.51 120.87" \euterpes-places "6.78 8.83 10.09 11.57 12.76 13.96 15.27 16.58 17.78 19.09 20.29 21.48 22.91 24.22 25.42 26.67 28.04 29.23 30.49 31.8 33.28 34.59 35.84 37.27 38.47 39.66 41.03 42.23 43.42 44.73 45.93 47.13 48.72 49.92 51.17 52.54 53.74 54.93 56.36 57.61 58.81 60.29 61.55 | 64.34 66.05 67.47 68.95 70.55 71.92 73.28 74.71 75.91 77.27 78.64 79.95 81.26 82.63 83.94 85.19 86.62 87.93 89.13 90.55 91.86 93.17 94.37 95.74 97.1 98.13 99.5 100.81 102.12 103.43 104.8 105.94 107.19 108.5 109.64 110.9 112.26 113.35 114.6 115.91 117.16 118.42 119.73"
  \once \override Beam.positions = #'(1.3 . 2.2) c8 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'((0.0 . -0.1) (-3.5 . 0.4) (3.5 . 1.1) (-0.1 . 0.1)) Slur d32_( c \cutAfterTwo d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo e d e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 3.6) f e \cutAfterTwo f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo g f \cutAfterTwo g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo a g \cutAfterTwo a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo b a b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.5 . 3.3) c' d' \cutAfterTwo c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo b c' \cutAfterTwo b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo a b \cutAfterTwo a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo g a g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 1.6) f g \cutAfterTwo f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo e f \cutAfterTwo e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo d e \cutAfterTwo d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo c
  % facsimile only: begin
  _\tweak extra-offset #'(0.08 . -8.05) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  d c) } \bar "||" |
  \once \override Beam.positions = #'(1.8 . 2.4) c8^\tweak extra-offset #'(-0.04 . -0.10) -\markup \fontsize #0.8 "Mit den dreifachen Zungenstoss." \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d32_\tweak extra-offset #'(-0.21 . 0.10) -\markup \fontsize #-1.9 "dikedidikedi" d \cutAfterTwo d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo e e e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.5 . 3.6) f-\tweak extra-offset #'(-0.10 . -0.08) -. f-\tweak extra-offset #'(-0.02 . -0.03) -. \cutAfterTwo f-\tweak extra-offset #'(-0.09 . -0.02) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo g-\tweak extra-offset #'(-0.03 . 0.10) -. g-\tweak extra-offset #'(-0.05 . 0.05) -. \cutAfterTwo g-\tweak extra-offset #'(0.02 . 0.14) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo a-\tweak extra-offset #'(-0.09 . -0.01) -. a-\tweak extra-offset #'(-0.08 . -0.06) -. \cutAfterTwo a-\tweak extra-offset #'(-0.05 . 0.03) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo b-\tweak extra-offset #'(-0.14 . 0.03) -. b-\tweak extra-offset #'(-0.19 . 0.01) -. b-\tweak extra-offset #'(-0.02 . -0.00) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.0 . 2.9) c'-\tweak extra-offset #'(-0.16 . 0.02) -. c'-\tweak extra-offset #'(-0.14 . 0.02) -. \cutAfterTwo c'-\tweak extra-offset #'(-0.17 . 0.02) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo b-\tweak extra-offset #'(0.01 . 0.06) -. b-\tweak extra-offset #'(-0.09 . 0.04) -. \cutAfterTwo b-\tweak extra-offset #'(-0.17 . 0.06) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo a-\tweak extra-offset #'(0.02 . 0.02) -. a-\tweak extra-offset #'(-0.11 . -0.07) -. \cutAfterTwo a-\tweak extra-offset #'(-0.07 . -0.13) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo g-\tweak extra-offset #'(-0.05 . 0.03) -. g-\tweak extra-offset #'(-0.10 . 0.18) -. g-\tweak extra-offset #'(-0.08 . 0.11) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 1.8) f-\tweak extra-offset #'(-0.00 . -0.09) -. f-\tweak extra-offset #'(-0.07 . -0.08) -. \cutAfterTwo f-\tweak extra-offset #'(-0.03 . -0.01) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo e-\tweak extra-offset #'(-0.11 . -0.14) -. e-\tweak extra-offset #'(-0.11 . -0.12) -. \cutAfterTwo e-\tweak extra-offset #'(-0.15 . -0.19) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo d-\tweak extra-offset #'(-0.06 . -0.09) -. d-\tweak extra-offset #'(-0.06 . -0.05) -. \cutAfterTwo d-\tweak extra-offset #'(-0.08 . -0.07) -. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \cutBeforeTwo c-\tweak extra-offset #'(-0.13 . -0.16) -. c-\tweak extra-offset #'(-0.09 . -0.13) -. c-\tweak extra-offset #'(-0.04 . -0.16) -. } \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.27))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.52))
%}
  \euterpes-bars "37.9 68.62 88.51 119.4" \euterpes-places "8.78 10.6 12.37 14.08 16.07 17.78 19.55 21.49 23.25 25.25 26.9 28.67 30.55 32.37 34.08 36.02 | 39.61 41.37 43.08 45.02 46.67 48.56 50.44 52.26 54.03 55.79 57.79 59.44 61.38 63.03 65.2 66.96 | 70.67 72.38 74.26 76.14 77.79 79.73 81.38 83.2 85.09 | 92.89 94.72 96.31 97.97 99.62 101.21 102.75 104.35 106.06 107.82 109.65 111.13 112.84 114.49 116.2 118.14"
  \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 3.5) \shape #'((-0.3 . 0.1) (-0.6 . 0.3) (-0.6 . -0.5) (0.1 . 0.2)) Slur c16^\tweak extra-offset #'(-7.45 . 1.20) -\markup \fontsize #0.0 \bold "Accorde."
  % facsimile only: begin
  ^\tweak extra-offset #'(-8.36 . 2.04) -\markup \fontsize #-0.3 \bold "4"
  % facsimile only: end
  _( e g^\tweak extra-offset #'(0.24 . -0.89) -\markup \fontsize #-0.2 "4 mal." c') \once \override Beam.positions = #'(2.8 . 4.3) \shape #'((-0.3 . 0.2) (-0.6 . 0.4) (-0.6 . -0.4) (0.1 . 0.3)) Slur e_( g c' e') \once \override Beam.positions = #'(-4.1 . -2.2) \shape #'((-0.2 . -0.3) (0.1 . 0.2) (0.4 . -0.4) (0.1 . -0.2)) Slur g^( c' e' g') \once \override Beam.positions = #'(-2.9 . -1.0) \shape #'((-0.3 . -0.5) (0.4 . 0.7) (0.8 . -0.4) (-0.0 . -0.2)) Slur c'^( e' g' c'') |
  \once \override Beam.positions = #'(-1.9 . 0.2) \shape #'((-0.1 . -0.2) (1.0 . 0.8) (1.0 . -0.6) (0.2 . -0.3)) Slur e'16^( g' c'' e'') \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((0.2 . -0.3) (-0.2 . -0.6) (-0.8 . 0.7) (0.2 . 0.1)) Slur g''^( e'' c'' g') \once \override Beam.positions = #'(0.1 . -1.8) \shape #'((-0.1 . -0.1) (-0.5 . -0.2) (-0.6 . 0.5) (0.1 . 0.3)) Slur e''^( c'' g' e') \once \override Beam.positions = #'(-0.9 . -2.7) \shape #'((-0.1 . -0.2) (-0.9 . -0.4) (-0.9 . 1.1) (0.2 . 0.1)) Slur c''^( g' e' c') |
  \shape #'((0.2 . -0.1) (-0.2 . -0.2) (0.1 . 0.0) (0.3 . -0.1)) Slur g'^( e' c' g) \once \override Beam.positions = #'(4.6 . 2.4) \shape #'((-0.2 . 0.3) (0.9 . -0.9) (0.4 . 0.6) (0.0 . 0.2)) Slur e'_( c' g e) c2^\tweak extra-offset #'(0.11 . -0.23) \fermata |
  }
  \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 3.7) \shape #'((-0.1 . -0.3) (-0.1 . -0.5) (-0.3 . 0.1) (0.4 . -0.1)) Slur c16^\tweak extra-offset #'(-0.32 . -0.61) -\markup \fontsize #-0.2 "4 mal." ^( e g c' \once \override Beam.positions = #'(-2.0 . -0.3) e' g' c'' e'') \once \override Beam.positions = #'(0.2 . -0.8) \shape #'((0.1 . -0.2) (0.7 . -0.4) (-0.4 . -0.4) (-0.4 . -0.2)) Slur g''^( e'' c'' g' \once \override Beam.positions = #'(4.6 . 2.2) e' c' g e) |
  }
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.40))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.83))
%}
  \euterpes-bars "11.34 56.49 66.68 105.73 119.91" \euterpes-places "6.27 | 15.39 17.84 20.06 23.54 26.96 29.12 31.46 34.93 38.13 40.35 42.74 45.08 47.19 49.69 51.97 54.37 | 61.49 | 70.04 72.09 74.54 76.76 79.61 81.95 84.29 86.51 88.73 90.96 93.06 95 97.4 99.67 101.73 103.83 | 109.48 112.78 116.54"
  \once \omit Staff.TimeSignature \time 2/4 c2^\tweak extra-offset #'(-0.17 . -0.26) \fermata |
  \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(1.4 . 3.1) \shape #'((-0.1 . -0.6) (-2.5 . -1.9) (1.8 . -1.0) (0.0 . -0.5)) Slur cis16^\tweak extra-offset #'(-0.21 . -1.49) -\markup \fontsize #-0.2 "4 mal." ^( e g bes cis' e' g' bes') \once \override Beam.positions = #'(-0.0 . -1.5) \shape #'((-0.1 . -0.0) (-0.9 . -0.3) (-1.2 . 0.4) (-0.2 . -0.1)) Slur cis''^( bes' g' e' cis' bes g e) |
  }
  \once \omit Staff.TimeSignature \time 2/4 \once \override Accidental.extra-offset = #'(-0.23 . 0.00) cis2^\tweak extra-offset #'(0.06 . -0.17) \fermata |
  \once \omit Staff.TimeSignature \time 4/4 \repeat volta 2 { \shape #'((0.1 . -0.2) (-0.1 . -1.0) (-0.5 . -0.8) (-0.2 . -0.1)) Slur d16^\tweak extra-offset #'(-0.09 . -0.76) -\markup \fontsize #-0.2 "4 mal." ^( f g b \once \override Beam.positions = #'(-1.9 . -0.3) d' f' g' b') \shape #'((0.1 . -0.2) (0.3 . -0.4) (-1.2 . 0.3) (-0.3 . -0.2)) Slur d''^( b' g' f' \once \override Beam.positions = #'(3.9 . 2.2) d' b g f) |
  }
  e4 g c2^\tweak extra-offset #'(-0.28 . -0.09) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.38))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.77))
%}
  \euterpes-bars "49.92 91.98 120.3" \euterpes-places "6.55 8.72 10.94 13.11 15.22 17.61 19.89 22.17 24.22 26.56 28.72 30.77 32.83 34.93 37.16 39.27 42.84 46.41 | 51.8 53.91 55.96 57.73 59.84 61.72 63.71 65.65 71.18 72.43 74.26 76.31 78.19 80.18 82.12 84.17 86.11 91.13 | 94.72 97 98.93 101.16 103.15 105.37 107.43 109.59 113.2 116.81"
  \once \omit Staff.TimeSignature \time 6/4 \once \override Beam.positions = #'(1.9 . 3.6) \shape #'((-0.1 . 0.3) (-0.3 . 0.2) (-0.1 . 0.1) (-0.2 . 0.2)) Slur c16^\tweak extra-offset #'(-0.26 . -0.02) -\markup \fontsize #0.9 \concat { "Man versuche die Accorde auch mit folgenden Bindungen, " \italic "staccato" " und mit Doppel-Zunge." } _( e) g-\tweak extra-offset #'(-0.03 . 0.05) -. c'-\tweak extra-offset #'(-0.06 . -0.04) -. \shape #'((0.4 . 0.3) (0.0 . 0.5) (0.3 . 0.1) (-0.2 . 0.2)) Slur e_( g) c'-\tweak extra-offset #'(-0.02 . -0.03) -. e'-\tweak extra-offset #'(0.02 . 0.08) -. \once \override Beam.positions = #'(-3.9 . -2.4) \shape #'((0.4 . 0.4) (0.5 . 0.2) (0.3 . -0.1) (-0.1 . -0.1)) Slur g^( c') e'-\tweak extra-offset #'(0.02 . 0.19) -. g'-\tweak extra-offset #'(0.08 . 0.19) -. \once \override Beam.positions = #'(-2.7 . -1.2) \shape #'((0.2 . 0.1) (0.8 . 0.7) (0.3 . -0.2) (0.0 . 0.1)) Slur c'^( e') g'-\tweak extra-offset #'(0.03 . 0.24) -. c''_\tweak extra-offset #'(2.01 . 3.13) -\markup \fontsize #-0.1 \italic "ecc" -\tweak extra-offset #'(0.11 . 0.08) -. s4 s4_\tweak extra-offset #'(-0.28 . 3.13) -\markup \fontsize #-0.1 \italic "ecc" |
  \once \override Beam.positions = #'(1.4 . 3.1) c16-\tweak extra-offset #'(0.02 . -0.22) -. \shape #'((-0.1 . 0.2) (-0.1 . 0.1) (0.0 . 0.1) (-0.2 . 0.3)) Slur e_( g) c'-\tweak extra-offset #'(0.04 . 0.12) -. \once \override Beam.positions = #'(-3.9 . -2.5) g-\tweak extra-offset #'(-0.00 . 0.04) -. \shape #'((0.1 . 0.1) (0.7 . 0.5) (-0.0 . -0.2) (0.1 . -0.0)) Slur c'^( e') g'_\tweak extra-offset #'(2.13 . 4.11) -\markup \fontsize #-0.1 \italic "ecc" -\tweak extra-offset #'(0.03 . 0.17) -. s4 \once \override Beam.positions = #'(1.9 . 3.5) c16-\tweak extra-offset #'(-0.20 . -0.01) -. e-\tweak extra-offset #'(-0.02 . -0.11) -. \shape #'((0.1 . 0.5) (-0.3 . 0.4) (0.0 . 0.2) (0.0 . 0.1)) Slur g_( c' ) \once \override Beam.positions = #'(-3.9 . -2.7) g-\tweak extra-offset #'(-0.12 . -0.06) -. c'-\tweak extra-offset #'(0.04 . 0.01) -. \shape #'((0.1 . 0.1) (0.5 . 0.4) (0.2 . -0.1) (0.2 . -0.1)) Slur e'^( g'_\tweak extra-offset #'(2.02 . 4.27) -\markup \fontsize #-0.1 \italic "ecc" ) s4 \bar "||" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(1.9 . 3.6) c16-\tweak extra-offset #'(-0.09 . -0.01) -. \shape #'((0.1 . 0.3) (-0.1 . 0.2) (-0.3 . -0.2) (-0.3 . -0.6)) Slur e_( g c') \once \override Beam.positions = #'(-4.2 . -2.6) g-\tweak extra-offset #'(0.00 . -0.07) -. \shape #'((0.2 . 0.1) (-0.1 . -0.1) (0.3 . -0.2) (-0.1 . -0.2)) Slur c'^( e' g'_\tweak extra-offset #'(2.36 . 4.24) -\markup \fontsize #-0.1 \italic "ecc" ) s4 s4_\tweak extra-offset #'(-0.24 . 3.13) -\markup \fontsize #-0.1 \italic "ecc" \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.47))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.86))
%}
  \euterpes-bars "58.47 88.5 120.48" \euterpes-places "6.38 9.18 11.91 14.48 17.04 19.89 22.34 24.85 28.84 32.83 35.56 38.13 40.75 43.2 45.93 48.73 51.29 54.91 | 60.98 63.94 66.56 69.47 72.32 74.94 77.85 80.7 87.65 | 91.41 94.26 97.05 99.85 102.64 105.72 108.34 110.96 114.15 117.34"
  \once \omit Staff.TimeSignature \time 6/4 \once \override Beam.positions = #'(1.4 . 3.5) \shape #'((-0.0 . 0.2) (-0.2 . 0.3) (-0.5 . -0.0) (-0.3 . 0.0)) Slur c16_( e g) c'-\tweak extra-offset #'(-0.02 . 0.03) -. \once \override Beam.positions = #'(2.3 . 4.5) \shape #'((0.0 . 0.3) (-0.2 . 0.5) (-0.7 . -0.8) (0.1 . 0.3)) Slur e_( g c') e'-\tweak extra-offset #'(-0.01 . 0.05) -. s4_\tweak extra-offset #'(-1.28 . 3.10) -\markup \fontsize #-0.1 \italic "ecc" \once \override Beam.positions = #'(1.4 . 3.6) \shape #'((-0.2 . 0.0) (-0.3 . 0.3) (-0.3 . -0.3) (0.1 . 0.3)) Slur c16_( e) \shape #'((-0.4 . -0.1) (-0.9 . 0.1) (-0.4 . -0.6) (-0.0 . -0.4)) Slur g_( c') \once \override Beam.positions = #'(2.5 . 4.7) \shape #'((-0.1 . 0.1) (-0.2 . 0.3) (-0.2 . -0.2) (0.1 . 0.2)) Slur e_( g) \shape #'((-0.3 . 0.1) (-0.1 . 0.0) (-0.4 . -0.3) (0.3 . 0.2)) Slur c'_( e') s4_\tweak extra-offset #'(-1.20 . 3.10) -\markup \fontsize #-0.1 \italic "ecc" |
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(1.3 . 3.5) c16-\tweak extra-offset #'(-0.05 . -0.12) -. \shape #'((-0.2 . 0.1) (-0.3 . 0.3) (-0.3 . -0.0) (0.0 . 0.2)) Slur e_( g) \shape #'((0.1 . -0.9) (0.5 . -0.7) (0.5 . -0.1) (-0.3 . 0.1)) Slur c'_( \once \override Beam.positions = #'(2.4 . 4.6) e) \shape #'((0.1 . 0.0) (0.2 . 0.5) (-0.7 . -0.7) (-0.0 . -0.1)) Slur g_( c') \shape #'((-0.8 . -0.6) (-0.8 . -1.2) (-0.4 . -1.2) (-0.2 . -1.4)) LaissezVibrerTie e'_\tweak extra-offset #'(2.87 . 3.10) -\markup \fontsize #-0.1 \italic "ecc" \laissezVibrer s4 \bar "||" |
  \once \omit Staff.TimeSignature \time 4/4 \once \override Beam.positions = #'(1.4 . 3.7) c16-\tweak extra-offset #'(0.00 . -0.12) -. e-\tweak extra-offset #'(0.02 . -0.14) -. g-\tweak extra-offset #'(-0.07 . 0.07) -. c'-\tweak extra-offset #'(0.10 . -0.05) -. \once \override Beam.positions = #'(2.4 . 4.5) e-\tweak extra-offset #'(0.04 . -0.17) -. g-\tweak extra-offset #'(0.09 . 0.22) -. c'-\tweak extra-offset #'(-0.05 . -0.02) -. e'-\tweak extra-offset #'(0.09 . 0.03) -. s4_\tweak extra-offset #'(-0.88 . 3.10) -\markup \fontsize #-0.1 \italic "ecc" s4_\tweak extra-offset #'(-0.08 . 4.61) -\markup \fontsize #-0.1 \italic "ecc" \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.37))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.76))
%}
  \euterpes-bars "41.15 83.6 120.42" \euterpes-places "6.5 8.61 11 12.88 15.22 17.44 19.32 21.6 23.65 25.99 27.98 29.63 31.17 32.6 34.14 35.73 40.29 | 46.79 49.07 51.18 53.68 56.02 58.3 60.58 62.92 65.03 67.48 69.64 72.03 74.37 76.59 79.04 81.32 | 85.43 87.48 89.99 92.15 94.32 96.54 98.82 101.04 103.21 105.6 107.94 109.99 112.21 114.55 116.77 118.99"
  \once \omit Staff.TimeSignature \time 3/4 \once \override Beam.positions = #'(3.0 . 4.6) c32_\tweak extra-offset #'(0.07 . 0.16) -\markup \fontsize #-2.4 "tu-cu"^\tweak extra-offset #'(-0.44 . 0.08) -\markup \fontsize #0.3 "Doppel-Zunge."  c e_\tweak extra-offset #'(0.13 . -0.33) -\markup \fontsize #-2.4 "tu-cu" e g_\tweak extra-offset #'(0.07 . 0.07) -\markup \fontsize #-2.4 "tu-cu" g c'_\tweak extra-offset #'(0.13 . 0.47) -\markup \fontsize #-2.4 "tu-cu" c' \once \override Beam.positions = #'(3.3 . 5.2) e_\tweak extra-offset #'(0.13 . 0.18) -\markup \fontsize #-2.4 "tu-cu" e g g c' c' e' e'_\tweak extra-offset #'(1.62 . 2.94) -\markup \fontsize #-0.1 \italic "ecc" s4^\tweak extra-offset #'(3.05 . 1.42) -\markup \fontsize #-0.4 \bold "Terzen." \bar "||" |
  \time 4/4 \shape #'((-0.0 . -0.1) (-0.9 . 0.2) (-1.3 . 0.3) (-0.5 . -0.5)) Slur c16^( e d f e g f a g b a c' \once \override Beam.positions = #'(-2.9 . -2.4) b d' c' e') |
  \once \override Beam.positions = #'(-2.0 . -1.5) \shape #'((0.0 . -0.1) (-0.6 . 0.7) (-0.4 . 0.2) (0.3 . -0.1)) Slur d'16^( f' e' g' \once \override Beam.positions = #'(-1.4 . -0.9) f' a' g' b' \once \override Beam.positions = #'(-0.9 . -0.5) a' c'' b' d'' c'' e'' d'' f'') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.45))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.83))
%}
  \euterpes-bars "23.31 61.15 100.81 119.91" \euterpes-places "6.27 8.43 10.77 12.94 15.16 19.75 | 25.25 27.41 29.98 32.2 34.19 36.59 38.75 41.2 43.26 45.65 47.81 49.98 52.2 54.71 56.65 58.81 | 63.49 65.54 67.87 70.1 72.32 74.49 76.82 79.16 81.5 84.17 86.51 88.9 91.18 93.46 96.14 98.31 | 103.09 105.37 107.77 110.05 112.27 116.91"
  \once \override Beam.positions = #'(0.1 . 0.4) \shape #'((-0.2 . 0.0) (0.6 . 0.3) (-0.2 . -0.3) (-0.1 . -0.0)) Slur e''16^( g'' f'' a'') g''2^\tweak extra-offset #'(0.21 . 0.13) -. r4 |
  \once \override Beam.positions = #'(0.8 . 0.4) \shape #'((-0.2 . -0.2) (-2.9 . -0.4) (3.3 . 0.1) (0.3 . -0.3)) Slur a''16^( f'' g'' e'' f'' d'' e'' c'' \once \override Beam.positions = #'(-0.3 . -0.4) d'' b' c'' a' \once \override Beam.positions = #'(-0.8 . -1.2) b' g' a' f') |
  \once \override Beam.positions = #'(-1.8 . -2.1) \shape #'((-0.7 . -0.3) (-1.6 . 1.2) (0.8 . 0.4) (-0.0 . -0.2)) Slur g'16^( e' f' d' \once \override Beam.positions = #'(-2.2 . -2.9) e' c' d' b c' a b g a f g e) |
  \once \override Beam.positions = #'(1.9 . 1.8) \shape #'((0.2 . -0.0) (0.8 . -0.1) (-0.3 . 0.4) (-0.3 . 0.1)) Slur f_( d e c) c2_\tweak extra-offset #'(0.12 . -0.19) -. r4^\tweak extra-offset #'(-0.09 . -0.20) \fermata \bar "|." |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.28))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.67))
%}
  \euterpes-bars "28.49 52.66 75.8 98.59 120.53" \euterpes-places "6.78 9.57 12.31 15.1 17.55 20.35 23.02 25.47 | 31.17 33.74 36.3 39.09 41.83 44.39 47.19 49.87 | 55.17 57.73 60.41 63.09 65.37 67.93 70.44 73.17 | 78.42 80.93 83.55 86.34 88.56 91.13 93.75 96.37 | 100.93 103.32 105.72 108.17 110.67 113.01 115.52 117.91"
  \once \omit Staff.TimeSignature \time 2/4 \shape #'((-0.5 . 0.2) (-0.2 . 0.2) (-0.1 . -0.1) (0.1 . 0.5)) Slur c16^\tweak extra-offset #'(-0.04 . 1.39) -\markup \fontsize #0.9 \concat { "Man versuche die Terzen auch mit folgenden Bindungen, " \italic "staccato" " und mit Doppel-Zunge." } _( e) d-\tweak extra-offset #'(-0.09 . -0.21) -. f-\tweak extra-offset #'(-0.11 . 0.00) -. \shape #'((-0.3 . 0.1) (-0.4 . 0.2) (-0.4 . -0.1) (-0.1 . 0.2)) Slur e_( g) f-\tweak extra-offset #'(-0.05 . -0.10) -. a-. \bar "||" |
  c16-\tweak extra-offset #'(-0.03 . -0.09) -. e-\tweak extra-offset #'(-0.11 . -0.24) -. \shape #'((-0.1 . 0.0) (-0.2 . 0.1) (-0.2 . -0.3) (0.2 . 0.2)) Slur d_( f) e-\tweak extra-offset #'(-0.02 . -0.19) -. g-\tweak extra-offset #'(-0.05 . 0.08) -. \shape #'((-0.5 . -0.3) (-0.5 . 0.1) (-0.3 . -0.8) (0.1 . 0.2)) Slur f_( a) \bar "||" |
  c16-\tweak extra-offset #'(-0.02 . -0.32) -. \shape #'((-0.2 . 0.2) (0.0 . -0.0) (0.0 . 0.2) (0.0 . 0.2)) Slur e_( d) f-\tweak extra-offset #'(-0.09 . 0.02) -. e-\tweak extra-offset #'(0.03 . -0.24) -. \shape #'((-0.1 . -0.1) (0.0 . -0.3) (0.1 . -0.2) (0.1 . -0.2)) Slur g _( f) a-\tweak extra-offset #'(-0.09 . 0.00) -. \bar "||" |
  c16 -\tweak extra-offset #'(-0.13 . -0.05) -. \shape #'((0.1 . -0.1) (0.2 . 0.1) (-0.8 . -0.4) (-0.0 . -0.1)) Slur e_( d f) e-\tweak extra-offset #'(-0.02 . -0.27) -. \shape #'((0.3 . -0.1) (0.4 . 0.2) (-0.8 . -0.1) (-0.8 . -0.6)) Slur g_( f a) \bar "||" |
  \shape #'((-0.2 . 0.1) (0.0 . 0.3) (-0.6 . -0.3) (0.2 . 0.0)) Slur c16_( e d) f-\tweak extra-offset #'(-0.03 . -0.16) -. \shape #'((-0.1 . -0.0) (0.1 . 0.0) (-0.2 . -0.2) (0.2 . -0.1)) Slur e_( g f) a-\tweak extra-offset #'(0.02 . 0.02) -. \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.54))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.93))
%}
  \euterpes-bars "32.26 58.36 84 120.13" \euterpes-places "6.72 9.75 12.88 16.01 19.49 22.62 25.76 28.89 | 35.45 38.3 41.32 44.17 46.73 49.75 52.54 55.51 | 61.21 64.11 66.96 69.93 72.72 75.57 78.53 81.38 | 86.23 88.33 90.61 92.78 94.94 97 98.99 101.27 103.32 105.66 107.77 109.93 111.81 113.81 115.92 117.97"
  \shape #'((-0.1 . -0.0) (-0.3 . 0.2) (-0.4 . -0.3) (-0.0 . 0.1)) Slur c16_( e) \shape #'((-0.1 . 0.0) (-0.4 . 0.2) (-0.6 . -0.3) (-0.4 . -0.3)) Slur d_( f) \shape #'((-0.2 . -0.1) (-0.4 . 0.1) (-0.6 . -0.3) (-0.4 . -0.2)) Slur e_( g) \shape #'((0.3 . 0.0) (0.2 . 0.0) (-0.3 . -0.2) (-0.0 . -0.4)) Slur f_( a) \bar "||" |
  c16-\tweak extra-offset #'(-0.09 . -0.14) -. \shape #'((-0.2 . 0.1) (-0.0 . 0.0) (-0.2 . 0.2) (-0.3 . 0.2)) Slur e_( d) \shape #'((-0.1 . -0.1) (0.1 . -0.2) (0.2 . 0.0) (0.2 . 0.1)) LaissezVibrerTie f_( e) \shape #'((-0.0 . -0.1) (0.0 . -0.0) (-0.2 . 0.1) (-0.3 . -0.1)) Slur g_( f) \shape #'((-0.9 . -0.9) (-0.3 . -1.6) (0.2 . -1.5) (0.7 . -1.3)) LaissezVibrerTie a\laissezVibrer \bar "||" |
  c16-\tweak extra-offset #'(-0.03 . -0.09) -. e-\tweak extra-offset #'(-0.08 . -0.29) -. d-\tweak extra-offset #'(0.03 . -0.18) -. f-\tweak extra-offset #'(-0.03 . 0.03) -. e-\tweak extra-offset #'(0.01 . -0.18) -. g-\tweak extra-offset #'(-0.06 . 0.10) -. f-\tweak extra-offset #'(-0.08 . -0.01) -. a-\tweak extra-offset #'(-0.00 . -0.01) -. \bar "||" |
  \once \override Beam.positions = #'(1.1 . 2.4) c32_\tweak extra-offset #'(0.30 . 0.26) -\markup \fontsize #-2.4 "tu-cu"^\tweak extra-offset #'(-0.95 . 0.45) -\markup \fontsize #0.0 \bold "Doppel-Zunge."  c e_\tweak extra-offset #'(0.37 . -0.11) -\markup \fontsize #-2.4 "tu-cu" e d_\tweak extra-offset #'(0.31 . -0.01) -\markup \fontsize #-2.4 "tu-cu" d f_\tweak extra-offset #'(0.36 . -0.05) -\markup \fontsize #-2.4 "tu-cu" f \once \override Beam.positions = #'(2.4 . 3.7) e_\tweak extra-offset #'(0.48 . 0.47) -\markup \fontsize #0.4 \italic "simile" e g g f f a a \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
