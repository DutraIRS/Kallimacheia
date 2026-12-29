\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 28 (G. Schirmer, 1905), page 38 of the scan.
% Places are the scan's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-key-at-end =
#(define-void-function (places) (string?)
   "Euterpes' own: where the signs of the key that begins here stand at the end of the line before, in staff spaces from where it begins there. LilyPond does nothing."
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
  left-margin = 14.45\mm
  right-margin = 0.00\mm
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
  \translate #'(54.84 . -8.50) \fontsize #4.00 "27."
% facsimile only: end
%{ optimized only:
  \translate #'(54.84 . -8.50) \fontsize #4.00 "28."
%}
  \translate #'(2.85 . -11.88) \fontsize #1.33 \override #'(line-width . 51.70) \justify-line { "Dieselbe" "Übung" "mit" "schwierigeren" "Akkorden." }
  \translate #'(65.14 . -12.00) \fontsize #1.55 \override #'(line-width . 43.95) \justify-line { "The" "Same," "with" "more" "difficult" "chords." }
  \translate #'(57.14 . -10.02) \override #'(thickness . 1.5) \draw-line #'(0 . -1.92)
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.72)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.71)
  \override Staff.KeySignature.padding = #0.01
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.86)) \euterpes-bars "31.73 57.34 86.22 113.46" \euterpes-places "9.72 11.76 13.45 15.08 16.88 18.75 20.49 22.18 24.08 25.85 27.77 29.86 | 33.94 35.63 37.43 39.18 41.16 42.96 45 46.86 50.3 52.1 53.85 55.6 | 60.1 61.88 63.75 65.49 67.47 70.5 73.53 75.51 78.96 80.86 82.73 84.53 | 90.24 92.04 93.9 95.94 99.03 100.66 102.58 104.32 106.32 108.22 110.15 111.83"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(0.5 . 0) \time 3/4 \shape #'((-0.7 . -0.1) (1.3 . 0.2) (0.7 . 0.9) (0.0 . -0.3)) Slur <c e c' e'>16_\tweak extra-offset #'(-0.1 . -0.4) -.^\tweak extra-offset #'(-0.1 . 0.3) \downbow_( d_\tweak extra-offset #'(-0.24 . -1.48) -\markup \fontsize #-2 "W.B."_\tweak extra-offset #'(0.06 . 1.88) -\markup \fontsize #-2 "G.B." _\tweak extra-offset #'(-0.2 . -0.4) -. e_\tweak extra-offset #'(-0.1 . -0.4) -. f_\tweak extra-offset #'(-0.1 . -0.2) -. g_. a_\tweak extra-offset #'(-0.1 . -0.2) -. b_. c'_.) \stemDown \once \override Beam.positions = #'(-6.6 . -5.6) \shape #'((-0.2 . 0.0) (0.4 . 0.1) (-0.0 . -0.0) (0.2 . 0.3)) Slur <b, g d'>^\tweak extra-offset #'(-0.6 . -0.3) -\markup \fontsize #-2 "W.B."^\tweak extra-offset #'(-0.12 . -0.22) -\markup \fontsize #-2 "G.B." ^. ^( e'^\tweak extra-offset #'(0.1 . 0.2) -. f'^. g'^\tweak extra-offset #'(0.1 . 0.3) -.) |
  \stemNeutral \once \override Beam.positions = #'(5.3 . 4.1) \shape #'((-0.4 . -0.2) (-0.4 . -0.7) (0.2 . -0.5) (0.2 . -0.1)) Slur <d f a f'>16_\tweak extra-offset #'(0 . -0.4) -.^( e'_. d'_. c'_. \once \override Beam.positions = #'(3.2 . 2.3) b_. a_\tweak extra-offset #'(0 . -0.1) -. g_\tweak extra-offset #'(-0.2 . -0) -. f_\tweak extra-offset #'(-0.1 . -0.2) -.) \once \override Beam.positions = #'(4.7 . 3.0) \shape #'((-0.4 . -0.3) (-0.1 . -0.6) (0.0 . -0.8) (0.1 . -0.6)) Slur <e gis b e'>_\tweak extra-offset #'(-0.6 . -0.4) -4_\tweak extra-offset #'(-0 . -0.3) -._( d_\tweak extra-offset #'(-0.1 . -0.3) -. c_\tweak extra-offset #'(-0.1 . -0.6) -. b,_\tweak extra-offset #'(-0.1 . -0.5) -.) \bar "||" |
  \once \override Beam.positions = #'(3.9 . 2.7) \shape #'((-0.4 . -0.0) (-1.3 . 0.4) (-0.1 . 0.2) (-0.0 . -0.1)) Slur <a, a c'>16_\tweak extra-offset #'(-0 . -0.6) -._( b,_\tweak extra-offset #'(0 . -0.5) -. c_\tweak extra-offset #'(-0.1 . -0.5) -. d_\tweak extra-offset #'(-0.1 . -0.3) -. \once \override Beam.positions = #'(1.7 . 2.9) e_\tweak extra-offset #'(0 . -0.3) -. fis_\tweak extra-offset #'(0 . -0.1) -. gis_. a_.) \stemDown \once \override Beam.positions = #'(-7.4 . -5.7) \once \override Accidental.extra-offset = #'(-0.23 . -0.35) \shape #'((-0.7 . 0.3) (-0.5 . 0.4) (0.4 . 0.9) (0.3 . 0.3)) Slur <gis, e b b'>^\tweak extra-offset #'(-1.6 . -5.2) -2^\tweak extra-offset #'(-1.6 . -3) -4_._( c'_. d'_\tweak extra-offset #'(-0.1 . -0.2) -. e'_\tweak extra-offset #'(-0.2 . -0.3) -.) |
  \once \override Beam.positions = #'(-5.9 . -5.0) <b, f! d' a'>16_\tweak extra-offset #'(-0.19 . 3.89) -\markup \bold \italic \fontsize #-1 "segue" _\tweak extra-offset #'(-2.6 . 7.4) -1_\tweak extra-offset #'(-2.5 . 3.9) -2_\tweak extra-offset #'(0.6 . -0) -. c' b a \stemNeutral \once \override Beam.positions = #'(2.2 . 1.7) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g! f e d \once \override Beam.positions = #'(4.5 . 2.6) <c a e'> b, a, g, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.56)) \euterpes-bars "31.2 58.1 86.04 113.35" \euterpes-places "8.36 10.3 12.17 13.97 16.07 17.76 19.62 21.37 23.53 25.44 27.48 29.34 | 33.88 35.86 37.78 39.7 41.45 43.43 45.12 47.1 50.24 52.39 54.2 56.18 | 61.07 63.16 64.85 66.66 68.64 71.55 74.63 76.32 78.24 80.28 82.32 84.3 | 89.73 91.92 93.73 95.47 98.21 99.9 101.7 103.33 106.24 108.11 109.85 111.66"
  \key f \major \once \override Beam.positions = #'(-4.7 . -3.7) <f a f'>16 g a bes c' d' e' f' \once \override Beam.positions = #'(-5.9 . -4.4) <c g e' g'> a' g' a' |
  \stemDown \once \override Beam.positions = #'(-7.3 . -5.6) <g, e d' bes'>16 a' g' f' \stemNeutral \once \override Beam.positions = #'(-2.2 . -3.4) e' d' c' bes^\tweak extra-offset #'(0.6 . 0.8) -4 \stemDown \once \override Beam.positions = #'(-7.1 . -6.1) <a, e a cis''> g f e \bar "||" |
  \once \override Beam.positions = #'(-5.6 . -4.4) <d f d' f'>16 e f g \stemNeutral a b cis' d' \once \override Beam.positions = #'(-4.0 . -2.9) <a cis' e'> f' g' a' |
  \once \override Beam.positions = #'(-3.2 . -2.5) <bes! d' g'>16_\tweak extra-offset #'(-2.7 . 4.1) -4^\tweak extra-offset #'(-2.6 . -3) -3^\tweak extra-offset #'(-2.5 . -3) -2 f' e' d' \stemDown \once \override Beam.positions = #'(-3.7 . -4.3) c'! bes a g^\tweak extra-offset #'(1.3 . 0.1) -3 \once \override Beam.positions = #'(-5.1 . -6.2) <f f' a'>^\tweak extra-offset #'(-1.6 . -2.8) -4 e d c \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.38)) \euterpes-bars "32.54 58.27 86.8 113.29" \euterpes-places "9.61 11.35 13.1 14.79 16.71 18.51 20.26 22.06 24.97 26.95 28.88 30.85 | 35.1 36.97 38.83 40.58 42.56 44.24 45.99 47.68 50.94 52.86 54.61 56.35 | 61.11 63.11 64.85 66.6 68.46 71.37 74.52 76.21 79.44 81.39 83.31 85.05 | 89.55 91.63 93.2 95.07 97.98 99.72 101.53 103.33 106.13 108.17 109.8 111.6"
  \key bes \major \once \override Beam.positions = #'(-6.8 . -5.7) <bes, f d' bes'>16 c d es \stemNeutral \once \override Beam.positions = #'(2.2 . 3.3) f g a bes \once \override Beam.positions = #'(-5.0 . -3.3) <es f c'>_\tweak extra-offset #'(-1.7 . 2.5) -4 d' es' f' |
  \once \override Beam.positions = #'(-4.3 . -3.4) <g es' bes'>16 d' c' bes a g f es \stemDown \once \override Beam.positions = #'(-6.0 . -7.1) <d fis d' a'> c bes, a, \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(5.0 . 2.8) <g, g bes g'>16_\tweak extra-offset #'(0.9 . -2.6) -4 a, bes, c \once \override Beam.positions = #'(1.0 . 2.1) d \once \override Accidental.extra-offset = #'(-0.29 . 0.00) e fis g \once \override Beam.positions = #'(-6.3 . -5.0) <c fis a a'>^\tweak extra-offset #'(-1.6 . -3.1) -4^\tweak extra-offset #'(-1.5 . -4.7) \open_\tweak extra-offset #'(-1.5 . 4.3) -3 bes c' d' |
  \stemUp \once \override Beam.positions = #'(5.5 . 3.7) <es! g c' g'>16_\tweak extra-offset #'(0 . -0.3) -4 bes a g \stemNeutral \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f! es d c \stemDown \once \override Beam.positions = #'(-7.2 . -7.4) <bes, d d' bes'> a, g, bes, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.61)) \euterpes-bars "33.59 61.24 88.26 113.41" \euterpes-places "10.81 13.33 15.37 17.06 18.86 20.78 22.59 24.28 26.27 28.06 29.92 31.9 | 37.67 39.35 41.16 42.96 45 46.63 48.32 50.01 54.32 56.18 57.98 59.73 | 63.53 65.49 67.12 68.81 70.62 73.29 76.15 77.89 81.52 83.25 85 86.74 | 91.57 93.55 95.18 96.76 99.61 101.18 102.98 104.44 106.57 108.4 110.15 111.78"
  \key es \major \stemNeutral \once \override Beam.positions = #'(-5.1 . -4.4) <es g bes g'>16_\tweak extra-offset #'(-1.5 . 4) -4 f g as \once \override Beam.positions = #'(-3.2 . -2.3) bes c' d' es' \once \override Beam.positions = #'(-5.5 . -4.2) <d f bes f'> g' as' bes' |
  \once \override Beam.positions = #'(-4.8 . -3.7) <es! f c' as'>16 g' f' es' d' c' bes as \once \override Beam.positions = #'(4.4 . 2.8) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <g, g b f'>^\tweak extra-offset #'(-2.6 . -5.6) -2^\tweak extra-offset #'(-2.5 . -5.3) -1_\tweak extra-offset #'(-2.5 . 4.7) -3 f es d \bar "||" |
  \once \override Beam.positions = #'(-6.3 . -5.0) <c es c' c''>16 d es f \stemDown \once \override Beam.positions = #'(-4.2 . -3.3) g a \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b c'_\tweak extra-offset #'(1.1 . 0.7) -2 \once \override Beam.positions = #'(-6.6 . -5.2) \once \override Accidental.extra-offset = #'(-0.29 . -0.23) <b, f d'>_\tweak extra-offset #'(-1.7 . 6.4) -1^\tweak extra-offset #'(-1.5 . -2.4) -3 es' f' g' |
  \stemNeutral \once \override Beam.positions = #'(5.1 . 4.1) <c as! d' f'>16_\tweak extra-offset #'(-2.5 . 5.5) -4^\tweak extra-offset #'(-2.4 . -5.5) -3_\tweak extra-offset #'(-2.4 . 1.2) -2 es' d' c' \once \override Beam.positions = #'(3.2 . 2.3) bes! as g f \once \override Beam.positions = #'(4.2 . 2.6) <c es es'> d c bes, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.30)) \euterpes-bars "34.35 59.79 87.27 113.46" \euterpes-places "11.96 13.68 15.31 16.94 18.86 20.61 22.41 24.33 26.85 28.88 30.74 32.54 | 36.56 38.19 39.82 41.62 43.66 45.18 46.86 48.61 52.69 54.43 56.18 58.1 | 62.67 64.39 66.08 67.82 69.74 72.48 75.22 77.08 80.15 81.85 83.6 85.46 | 90.99 92.68 94.19 95.88 98.62 101.59 103.22 104.91 106.58 108.4 110.09 111.78"
  \key as \major \once \override Beam.positions = #'(5.3 . 3.4) <as, as c' as'>16 bes, c des es f g as \once \override Beam.positions = #'(-5.5 . -3.9) <des es bes g'> c' des' es' |
  \once \override Beam.positions = #'(-4.7 . -3.8) <f des' as'>16 c' bes as g f es des \stemDown \once \override Beam.positions = #'(-6.4 . -7.5) <c bes! c' g'> bes, as, g, \bar "||" |
  \once \override Beam.positions = #'(-7.0 . -5.5) <as, f f' as'>16^\tweak extra-offset #'(-1.5 . -1.4) -3^\tweak extra-offset #'(-1.6 . -4.2) -4 g as bes \stemNeutral c' d' e' f' \once \override Beam.positions = #'(-5.9 . -4.1) <c e c' g'> as' g' as' |
  \once \override Beam.positions = #'(-5.5 . -4.1) <des! f bes bes'>16^\tweak extra-offset #'(-2.7 . -5.1) -1_\tweak extra-offset #'(-2.6 . 6.6) -2_\tweak extra-offset #'(-2.5 . 3.7) -3^\tweak extra-offset #'(-2.5 . -3) -4 as' g' f' \once \override Beam.positions = #'(-2.3 . -3.2) es'! des'! c' bes \once \override Beam.positions = #'(4.8 . 2.8) <c as c' f'> g f es \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.49)) \euterpes-bars "34.93 60.72 88.26 113.11" \euterpes-places "13 14.79 16.59 18.34 20.26 22.01 23.81 25.56 27.56 29.28 31.09 33.13 | 37.9 39.94 41.51 43.37 45.18 46.98 48.79 50.71 53.38 55.31 56.94 58.8 | 63.24 65.09 66.95 68.52 70.38 73.24 76.15 78.07 80.91 82.78 84.65 86.33 | 91.83 93.67 95.42 96.93 98.68 100.54 102.4 104.03 105.97 107.82 109.5 111.31"
  \once \override Staff.KeySignature.extra-offset = #'(-0.29 . 0) \key des \major \stemDown \once \override Beam.positions = #'(-6.1 . -4.8) <des as des' f'>16 es f ges \stemNeutral \once \override Beam.positions = #'(-4.2 . -3.1) as bes c' des' \once \override Beam.positions = #'(-6.4 . -4.9) <c as es'> f' ges' as' |
  \once \override Beam.positions = #'(5.6 . 4.6) <bes, ges des' ges'>16^\tweak extra-offset #'(-1.7 . -4.2) -1^\tweak extra-offset #'(-1.6 . -7.5) -3 f'^\tweak extra-offset #'(-0.4 . -3.2) -1 es' des' \once \override Beam.positions = #'(3.8 . 2.6) c' bes as ges \stemDown \once \override Beam.positions = #'(-5.1 . -6.3) <f es' a'> es des c \bar "||" |
  \once \override Beam.positions = #'(-7.2 . -5.7) <bes, f des' bes'>16 c des es \stemNeutral \once \override Beam.positions = #'(2.1 . 3.2) f g a bes^\tweak extra-offset #'(1.3 . -0.6) -4 \once \override Beam.positions = #'(-6.8 . -5.4) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) <a, f c' c''> des' es' f' |
  \once \override Beam.positions = #'(4.8 . 3.7) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) <c ges! es'>16_\tweak extra-offset #'(-2.7 . 2.7) -3_\tweak extra-offset #'(-2.5 . 3.4) -2 des' c' bes as ges f es <des f bes f'> c bes, as, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.09)) \euterpes-bars "35.28 57.69 83.13 107.18" \euterpes-places "14.63 16.3 17.81 19.39 20.96 22.59 24.16 25.85 28.92 30.56 32.02 33.71 | 37.37 39.24 40.87 42.44 43.95 45.41 47.16 48.84 51.06 52.74 54.43 56.12 | 60.56 62.18 63.86 65.55 67.59 70.21 72.89 74.52 77.11 78.53 80.11 81.79 | 86.51 88.14 89.77 91.23 93.96 96.41 97.92 99.26 100.95 102.46 104.09 105.6"
  \key ges \major \once \override Beam.positions = #'(-4.3 . -3.3) <ges bes ges'>16 as bes ces' \once \override Beam.positions = #'(-2.2 . -1.2) des' es' f' ges' \once \override Beam.positions = #'(-5.6 . -4.0) <des f ces' as'>^\tweak extra-offset #'(-1.5 . -4) -1_\tweak extra-offset #'(-1.5 . 5.3) -2^\tweak extra-offset #'(-1.4 . -3.3) -3 bes' as' bes' |
  \once \override Beam.positions = #'(-4.9 . -4.0) <es ces' ces''>16^\tweak extra-offset #'(-0.8 . 3) -2^\tweak extra-offset #'(-0.3 . -1.7) -4 bes'^4 as' ges' f' es' des' ces' \once \override Accidental.extra-offset = #'(-0.29 . 0.06) <d f bes> as ges f \bar "||" |
  <es ges bes>16^\tweak extra-offset #'(-1.5 . -3.7) -1^\tweak extra-offset #'(-1.5 . -6.9) -2_\tweak extra-offset #'(-1.6 . 1) -4 f_\tweak extra-offset #'(-0 . -0.3) -2 ges as \once \override Beam.positions = #'(-3.2 . -2.3) bes c' d' es' \once \override Beam.positions = #'(-6.5 . -5.0) <bes, d bes f'> ges' as' bes' |
  \once \override Beam.positions = #'(-5.8 . -4.5) \once \override Accidental.extra-offset = #'(-0.23 . -0.23) <ces! es es' as'>16_\tweak extra-offset #'(-2.7 . 6.3) -1_\tweak extra-offset #'(-2.6 . 3.4) -2^\tweak extra-offset #'(-1.4 . -1.4) -3^\tweak extra-offset #'(-1.4 . -4.4) -4 ges' f' es' des'! ces'! bes as \once \override Beam.positions = #'(4.9 . 3.2) <bes, ges es'> f es des \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.18)) \euterpes-bars "35.51 62.12 88.02 113.52" \euterpes-places "13.54 15.19 16.88 18.57 20.32 22.18 23.87 25.67 28.45 30.33 32.08 33.82 | 38.6 41.1 42.91 44.65 46.51 48.32 50.01 51.58 55.36 57.11 58.91 60.55 | 65.28 66.89 68.52 70.21 72.13 74.81 77.6 79.29 81.23 82.84 84.59 86.22 | 91.01 92.68 94.31 95.94 99.03 100.54 102.23 103.8 106.59 108.46 110.2 111.89"
  \once \set Staff.printKeyCancellation = ##t \euterpes-key-at-end "-0.6 0.39 1.45 2.33 3.33 4.38 5.15" \key b \major <b, fis dis' fis'>16 cis dis e \once \override Beam.positions = #'(2.2 . 3.2) fis gis ais b_\tweak extra-offset #'(1.2 . -1.2) -2 \once \override Beam.positions = #'(4.9 . 5.2) <ais, fis cis' fis'>^\tweak extra-offset #'(-1.5 . -4.3) -1 dis'_\tweak extra-offset #'(-0 . 1.9) -3 e' fis' |
  \once \override Beam.positions = #'(5.0 . 4.0) <cis gis ais e'>16^\tweak extra-offset #'(-1.8 . -8) -1^\tweak extra-offset #'(-1.7 . -4.3) \open dis' cis' b ais gis fis e^\tweak extra-offset #'(1.3 . -2.6) -1 \once \override Beam.positions = #'(3.7 . 1.6) <dis fisis cis'>^\tweak extra-offset #'(-2.4 . -6.1) -2_\tweak extra-offset #'(-2.4 . 1.1) -4 cis b, ais, \bar "||" |
  \once \override Beam.positions = #'(5.3 . 3.0) \stemUp <gis, dis b gis'>16_\tweak extra-offset #'(-1.7 . 3) -1^\tweak extra-offset #'(-1.6 . -3.9) -3^\tweak extra-offset #'(-1.6 . -8.1) -2 \stemUp ais,_\tweak extra-offset #'(-0.2 . -0.2) -2 b,_\tweak extra-offset #'(-0.1 . -0.4) -2 \stemNeutral cis \once \override Beam.positions = #'(1.2 . 2.0) dis eis fisis gis \once \override Beam.positions = #'(3.3 . 4.4) <dis fisis ais>^\tweak extra-offset #'(-0.2 . -2.7) -1 b_\tweak extra-offset #'(0 . 0.9) -1 cis' dis' |
  \once \override Beam.positions = #'(3.8 . 2.9) \once \override Accidental.extra-offset = #'(-0.29 . 0.00) <e! gis cis'>16_\tweak extra-offset #'(-0.1 . -0.3) -4 b ais gis fis! e dis cis \once \override Beam.positions = #'(4.3 . 2.7) <b, dis dis'>_\tweak extra-offset #'(-1.4 . 2.4) -1 ais,_\tweak extra-offset #'(-0.2 . -0.3) -2 gis, b,_\tweak extra-offset #'(0.1 . -0.4) -3 \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.46)) \euterpes-bars "35.57 61.77 87.73 113.52" \euterpes-places "12.09 13.86 15.54 17.29 19.27 21.13 23.05 25.03 28.04 29.86 31.84 33.94 | 37.9 39.76 41.68 43.31 45.18 47.16 49.19 50.88 54.78 56.47 58.27 60.31 | 64.14 65.9 67.47 68.99 70.85 73.64 76.85 78.59 81.25 82.96 84.7 86.39 | 91.15 93.32 95.36 97.05 99.78 101.24 102.98 104.56 106.74 108.52 110.32 112.01"
  \key e \major \once \override Beam.positions = #'(-5.2 . -4.1) <e e' gis'>16 fis gis a \once \override Beam.positions = #'(-3.2 . -2.3) b cis' dis' e' \once \override Beam.positions = #'(-6.6 . -4.5) <b, dis fis'>_\tweak extra-offset #'(-1.5 . 5.5) -1^\tweak extra-offset #'(-1.5 . -1.8) -4 gis' a' b' |
  \once \override Beam.positions = #'(-5.4 . -4.3) <dis fis cis' a'>16^\tweak extra-offset #'(-1.1 . 4.3) -3 gis' fis' e' dis' cis' b a \stemDown \once \override Beam.positions = #'(-4.7 . -5.8) <gis bis fis'>^\tweak extra-offset #'(-2.5 . -1.6) -1_\tweak extra-offset #'(-2.4 . 7.3) -2_\tweak extra-offset #'(-2.3 . 4.3) -3 fis e dis \bar "||" |
  \stemNeutral <cis gis e'>16 dis_\tweak extra-offset #'(-0.2 . -0.3) -1 e_\tweak extra-offset #'(-0.3 . -0.4) -1 fis gis ais bis cis' \once \override Beam.positions = #'(4.4 . 5.7) \once \override Accidental.extra-offset = #'(-0.12 . -0.23) <bis, gis dis'> e' fis' gis' |
  \once \override Beam.positions = #'(5.3 . 3.9) <cis dis a! fis'>16_\tweak extra-offset #'(-2.6 . 4) -1^\tweak extra-offset #'(-2.5 . -5.2) -2_\tweak extra-offset #'(-2.5 . 0.9) -4^\tweak extra-offset #'(-0.2 . 2.5) \tenuto e'_\tweak extra-offset #'(-0 . 2.4) \open dis'_\tweak extra-offset #'(0 . 1.8) -3 cis' \once \override Beam.positions = #'(3.3 . 2.4) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) b! a gis fis <cis e e' gis'> dis cis b, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.02)) \euterpes-bars "33.71 59.73 87.85 113.64" \euterpes-places "11.22 12.98 14.73 16.42 18.22 20.08 21.95 23.75 26.35 28.29 30.04 31.96 | 36.73 38.48 40.29 41.92 43.95 45.76 47.68 49.43 52.51 54.2 56.06 57.93 | 62.6 64.5 66.25 67.94 69.86 72.6 75.56 77.25 80.49 82.84 84.59 86.33 | 91.3 93.15 94.83 96.64 99.26 101.94 103.68 105.08 106.9 108.75 110.26 112.01"
  \key a \major \once \override Beam.positions = #'(4.6 . 2.9) <a, a cis' e'>16 b, cis d e fis gis a \once \override Beam.positions = #'(-5.0 . -3.4) <e b gis'>^\tweak extra-offset #'(0.2 . 4.2) -2 cis' d' e' |
  \stemDown \once \override Beam.positions = #'(-7.7 . -5.7) <gis, fis d' b'>16_\tweak extra-offset #'(-1.6 . 7.4) -2 cis' b a \stemNeutral \once \override Beam.positions = #'(2.2 . 1.0) gis fis e d_\tweak extra-offset #'(0.5 . -4.5) -4 <cis eis cis' b'> b, a, gis, \bar "||" |
  \once \override Beam.positions = #'(5.0 . 3.9) <a, fis fis'>16^\tweak extra-offset #'(-1.6 . -4.5) -4 gis a b \once \override Beam.positions = #'(-3.0 . -1.7) cis' dis' eis' fis'_\tweak extra-offset #'(1.1 . 4) -2 \once \override Beam.positions = #'(-3.2 . -1.9) <b cis' gis'>_\tweak extra-offset #'(-2.3 . 3.8) -4 a' gis' a' |
  \once \override Beam.positions = #'(-5.8 . -4.0) \once \override Accidental.extra-offset = #'(-0.23 . 0.00) <d! fis' b'>16_\tweak extra-offset #'(-2.6 . 4) \open^\tweak extra-offset #'(-1.6 . -1.3) -3^\tweak extra-offset #'(-1.7 . -4.8) -4 a'^3 gis' fis' \once \override Beam.positions = #'(-2.2 . -3.3) e'! d'! cis' b \once \override Beam.positions = #'(5.1 . 3.4) <cis fis a fis'> gis fis e \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.75)) \euterpes-bars "33.53 58.45 87.56 113.46" \euterpes-places "9.84 11.76 13.45 15.19 17.06 18.86 20.67 22.53 26.31 28.12 29.86 31.79 | 35.69 37.55 39.3 41.1 43.14 45 46.63 48.49 51.58 53.5 55.19 56.99 | 61.94 63.75 65.73 67.41 69.22 72.07 74.98 76.9 80.34 82.14 83.83 85.64 | 90.79 92.56 94.14 96 99.03 100.89 102.69 104.38 106.19 108.17 109.91 111.78"
  \key d \major \stemDown \once \override Beam.positions = #'(-5.7 . -4.4) <d fis a fis'>16 e fis g \stemNeutral \once \override Beam.positions = #'(-3.8 . -2.6) a b cis' d'_\tweak extra-offset #'(1.2 . 0.5) -4 \once \override Beam.positions = #'(-6.3 . -4.2) <cis g a e'>^\tweak extra-offset #'(-2.5 . -3.1) \open^\tweak extra-offset #'(-1.8 . -2.7) \open fis' g' a' |
  \stemDown \once \override Beam.positions = #'(-5.8 . -4.5) <cis e b g'>16^\tweak extra-offset #'(-0.6 . 3.6) -1 fis' e' d' \once \override Beam.positions = #'(-3.5 . -4.3) cis' b a g \once \override Beam.positions = #'(-7.0 . -6.4) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) <ais, fis e' cis''>^\tweak extra-offset #'(-1.5 . -4) -3 e d cis \bar "||" |
  \stemNeutral \once \override Beam.positions = #'(5.4 . 3.8) <b, b d' fis'>16^\tweak extra-offset #'(-1.9 . -4.2) -1^\tweak extra-offset #'(-1.7 . -7.2) -3_\tweak extra-offset #'(-1.8 . 6.1) -4_\tweak extra-offset #'(-1.7 . 1.1) -2 cis d e fis gis ais b \once \override Beam.positions = #'(4.4 . 5.2) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) <ais, e cis'>^\tweak extra-offset #'(-1.7 . -5.2) -3 d'_\tweak extra-offset #'(0.1 . 1.8) -3 e' fis' |
  \once \override Beam.positions = #'(4.7 . 3.8) \once \override Accidental.extra-offset = #'(-0.35 . 0.00) <cis g! b e'>16_\tweak extra-offset #'(-0.1 . -0.2) -4 d' cis' b \once \override Accidental.extra-offset = #'(-0.23 . -0.12) a! g fis e \once \override Beam.positions = #'(4.2 . 2.1) <d fis d'> cis b, a, \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.45)) \euterpes-bars "29.92 54.26 79.06 106.24 113.11" \euterpes-places "8.79 10.48 12.17 13.74 15.43 17.12 19.04 20.9 23.21 24.97 26.55 28.23 | 32.54 34.29 35.86 37.55 39.41 40.98 42.85 44.59 47.5 49.43 51 52.69 | 57.05 58.74 60.37 62.06 63.86 66.48 69.39 70.91 72.58 74.4 76.03 77.6 | 82.84 84.36 85.93 87.62 90.24 92.8 94.54 96.12 98.91 100.6 101.94 104.61 | 110"
  \key g \major \stemDown \once \override Beam.positions = #'(-7.8 . -6.8) <g, g b b'>16 a, b, c \stemNeutral \once \override Beam.positions = #'(1.2 . 2.2) d e fis g \once \override Beam.positions = #'(-5.6 . -3.8) <d fis a a'> b c' d' |
  \once \override Beam.positions = #'(4.3 . 3.2) <a, fis c' e'>16^\tweak extra-offset #'(-1.6 . -6.8) -2_\tweak extra-offset #'(-1.5 . 3.6) -3^\tweak extra-offset #'(-1.5 . -3.6) \open b a g fis e d c \once \override Beam.positions = #'(-6.8 . -5.1) <b, dis a b'> a^\tweak extra-offset #'(-0.1 . -1.4) -4 g fis \bar "||" |
  \stemDown \once \override Beam.positions = #'(-5.1 . -3.9) <e g b e'>16_\tweak extra-offset #'(-1.5 . 5.1) -4^\tweak extra-offset #'(-1.4 . -1.2) \open^\tweak extra-offset #'(-1.5 . -4.5) -1_\tweak extra-offset #'(-1.5 . 5) -2 fis g a \stemNeutral \once \override Beam.positions = #'(-3.3 . -2.1) b cis' dis' e' \once \override Beam.positions = #'(-6.7 . -5.0) <b, a dis' fis'> g' a' b'^\tweak extra-offset #'(-0.1 . 2.2) -2 |
  \once \override Beam.positions = #'(-6.1 . -4.8) \once \override Accidental.extra-offset = #'(-0.29 . -0.18) <c! fis e' a'>16_\tweak extra-offset #'(-2.8 . 7.7) -1_\tweak extra-offset #'(-2.7 . 4) -2^\tweak extra-offset #'(-2.6 . -3) -4^\tweak extra-offset #'(-2.5 . -2.8) -3 g' fis' e' d'!^\tweak extra-offset #'(0.6 . 4.2) \tenuto c'! b a \stemDown \once \override Beam.positions = #'(-6.8 . -5.7) <b, g a b'> fis e dis^\tweak extra-offset #'(-0 . -3.3) -4 |
  \stemNeutral <e g b g'>1*3/4_\tweak extra-offset #'(-0.1 . -0.2) -4 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
