\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 16 (G. Schirmer, 1905), page 20 of the scan.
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
  left-margin = 16.95\mm
  right-margin = 12.74\mm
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
  \translate #'(54.13 . -79.91) \fontsize #3.43 "16."
% facsimile only: end
%{ optimized only:
  \translate #'(54.13 . -10.48) \fontsize #3.43 "16."
%}
% facsimile only: begin
  \translate #'(14.61 . -83.25) \fontsize #1.39 \override #'(line-width . 24.10) \justify-line { "Nonen," "Dezimen" "u.a." }
% facsimile only: end
%{ optimized only:
  \translate #'(14.61 . -13.82) \fontsize #1.39 \override #'(line-width . 24.10) \justify-line { "Nonen," "Dezimen" "u.a." }
%}
% facsimile only: begin
  \translate #'(74.03 . -83.25) \fontsize #1.11 \override #'(line-width . 21.74) \justify-line { "Ninths," "Tenths," "etc." }
% facsimile only: end
%{ optimized only:
  \translate #'(74.03 . -13.82) \fontsize #1.11 \override #'(line-width . 21.74) \justify-line { "Ninths," "Tenths," "etc." }
%}
% facsimile only: begin
  \translate #'(55.63 . -81.93) \override #'(thickness . 1.9) \draw-line #'(0 . -4.83)
% facsimile only: end
%{ optimized only:
  \translate #'(55.63 . -12.49) \override #'(thickness . 1.9) \draw-line #'(0 . -4.83)
%}
% facsimile only: begin
  \translate #'(2.59 . -86.76) \fontsize #0.03 \override #'(line-width . 49.99) \justify-line { "Die" "Finger" "sind" "möglichst" "lange" "liegen" "zu" "lassen." }
% facsimile only: end
%{ optimized only:
  \translate #'(2.59 . -17.33) \fontsize #0.03 \override #'(line-width . 49.99) \justify-line { "Die" "Finger" "sind" "möglichst" "lange" "liegen" "zu" "lassen." }
%}
% facsimile only: begin
  \translate #'(60.51 . -86.76) \fontsize #0.03 \override #'(line-width . 42.57) \justify-line { "Keep" "the" "fingers" "down" "as" "long" "as" "possible." }
% facsimile only: end
%{ optimized only:
  \translate #'(60.51 . -17.33) \fontsize #0.03 \override #'(line-width . 42.57) \justify-line { "Keep" "the" "fingers" "down" "as" "long" "as" "possible." }
%}
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.59)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.16))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.73))
%}
  \euterpes-bars "33.31 58.8 85.08 110.45" \euterpes-places "9.89 12.83 15.65 18.35 21.51 24.39 27.61 30.31 | 36.3 38.89 41.93 44.35 47.4 50.39 53.44 56.32 | 62.53 65.23 68.17 71.04 73.86 76.74 79.5 82.55 | 87.49 90.37 93.19 96.29 99.06 101.93 104.87 107.86"
  \clef treble \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(4.4 . 4.4) c8_\tweak extra-offset #'(-0.09 . -1.04) -3 e'^\tweak extra-offset #'(1.51 . -0.16) -\markup \override #'(thickness . 1.6) \draw-line #'(17.43 . 0.07) ^\tweak extra-offset #'(0.1 . 1) -4 d_\tweak extra-offset #'(0.12 . -0.23) \open e'_\tweak extra-offset #'(-0.1 . 1.8) -4 e_\tweak extra-offset #'(1.28 . 1.74) -\markup \override #'(thickness . 1.6) \draw-line #'(9.20 . -0.11) _\tweak extra-offset #'(-0.1 . -0.8) -1 g'^\tweak extra-offset #'(1.97 . -1.79) -\markup \override #'(thickness . 1.6) \draw-line #'(5.35 . 0.05) ^\tweak extra-offset #'(0.4 . -0.1) -2 c e'_\tweak extra-offset #'(0.1 . 1.8) -4 |
  \once \override Beam.positions = #'(3.6 . 3.5) a,8 c' b,_\tweak extra-offset #'(-0.1 . -0.2) -3 c' \once \override Beam.positions = #'(4.5 . 4.5) c_\tweak extra-offset #'(0.1 . -0.2) -3_\tweak extra-offset #'(0.8 . -0.4) -1 e'_\tweak extra-offset #'(-0 . 1.9) -4 a, c' |
  }
  \once \override Beam.positions = #'(-4.4 . -4.0) f8 a' g e'^4 \once \override Beam.positions = #'(-4.3 . -4.3) a^\tweak extra-offset #'(0 . -0.9) \open c''^4 f^\tweak extra-offset #'(-0.1 . -2.4) -2 a' |
  \stemDown \once \override Beam.positions = #'(-5.3 . -4.7) d8^\tweak extra-offset #'(-0.2 . -3) \open f' e^\tweak extra-offset #'(-0 . -3.2) -2 f' \stemNeutral f^\tweak extra-offset #'(-0.1 . -2.3) -2 a' d f' \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.02))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.59))
%}
  \euterpes-bars "31.58 57.98 84.27 110.56" \euterpes-places "7.31 10.7 13.81 17.72 20.71 23.53 26.06 28.88 | 34.05 36.99 39.81 42.74 46.36 50.16 52.75 55.51 | 61.44 64.02 66.78 69.43 72.19 74.84 77.77 81.22 | 86.63 90.48 94.28 96.64 99.52 102.22 104.98 107.57"
  \stemDown \once \override Beam.positions = #'(-6.3 . -5.4) \once \override Accidental.extra-offset = #'(-0.23 . -0.06) bes,8 bes c bes' \once \override Beam.positions = #'(-5.9 . -6.1) d^\tweak extra-offset #'(-0.1 . -2.9) \open bes bes, bes' |
  \once \override Beam.positions = #'(-0.2 . -0.0) \stemUp g,8 \stemDown g' \stemUp a, \stemDown a' \once \override Beam.positions = #'(-0.0 . 0.0) \stemUp \once \override Accidental.extra-offset = #'(-0.35 . -0.23) bes, \stemDown \once \override Accidental.extra-offset = #'(-0.23 . 0.23) bes' \stemUp g, \stemDown g' \stemNeutral \bar "||" |
  \once \override Beam.positions = #'(-5.1 . -5.0) \once \override Accidental.extra-offset = #'(-0.23 . -0.11) es8 g' es f'^4 \once \override Beam.positions = #'(-5.0 . -4.9) es g' es \once \override Accidental.extra-offset = #'(-0.23 . 0.00) es' |
  c8 \once \override Accidental.extra-offset = #'(-0.35 . 0.00) es' \once \override Accidental.extra-offset = #'(-0.29 . 0.00) b,! d' d_\tweak extra-offset #'(-0.1 . -0.5) \open f'_\tweak extra-offset #'(-0 . 2.8) -4 c es'_\tweak extra-offset #'(-0.1 . 1.7) -4 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.56))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.13))
%}
  \euterpes-bars "32.39 58.39 85.13 110.56" \euterpes-places "7.25 10.76 14.09 16.97 20.77 23.47 25.94 29.8 | 34.97 38.89 42.22 44.93 47.74 50.51 53.15 55.8 | 61.61 64.48 67.13 70.58 73.34 76.74 79.96 82.6 | 87.78 91.52 94.05 96.64 100.21 102.97 105.38 108.03"
  \once \override Beam.positions = #'(-0.0 . 1.1) \stemUp \once \override Accidental.extra-offset = #'(-0.35 . -0.06) as,8 \stemDown c''^\tweak extra-offset #'(-1.7 . -1.6) -4 \stemUp bes, g \stemNeutral \once \override Beam.positions = #'(0.1 . 0.3) \stemUp des \stemDown g' \stemUp c \stemDown \once \override Accidental.extra-offset = #'(-0.23 . 0.12) as' \stemNeutral |
  \once \override Beam.positions = #'(0.8 . 0.8) \stemUp f8 \stemDown \once \override Accidental.extra-offset = #'(-0.23 . 0.17) as' \stemUp \once \override Accidental.extra-offset = #'(-0.35 . 0.00) e! \stemDown as' \stemNeutral \stemNeutral \once \override Beam.positions = #'(-4.3 . -4.3) g^\tweak extra-offset #'(-0.1 . -2.3) -4 as' f^\tweak extra-offset #'(0 . -3.2) -2 as' \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . -0.06) des8 f' f des' \once \override Beam.positions = #'(4.5 . 4.5) c es' es c' |
  \once \override Beam.positions = #'(4.2 . 4.2) bes,8 des' c_\tweak extra-offset #'(-0 . -0.3) -4 des' \once \override Beam.positions = #'(4.2 . 4.3) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) des_\tweak extra-offset #'(0.03 . -0.49) -4 des' f des' \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.13))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.89))
%}
  \euterpes-bars "31.81 57.41 85.42 110.73" \euterpes-places "7.25 10.81 13.69 16.97 20.08 22.89 26.06 29.57 | 34.57 38.25 42.11 44.29 47.28 49.87 52.4 55.17 | 60.86 64.54 68.4 71.67 74.55 78.06 80.36 82.95 | 88.36 90.6 93.19 96.7 100.21 103.6 105.79 108.26"
  \once \override Beam.positions = #'(-4.4 . -4.3) ges8 \once \override Accidental.extra-offset = #'(-0.06 . 0.23) bes' f \once \override Accidental.extra-offset = #'(-0.29 . 0.06) a'! \once \override Beam.positions = #'(-5.2 . -5.2) ges bes' des ges' |
  \once \override Beam.positions = #'(-5.2 . -5.2) es8 ges' \once \override Accidental.extra-offset = #'(-0.29 . 0.00) d!^\tweak extra-offset #'(0 . -3.8) \open ges' f^\tweak extra-offset #'(0 . -3.3) -3 ges' es^\tweak extra-offset #'(-0.1 . -3.3) -1 ges' \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.06) b,!8 dis' dis_\tweak extra-offset #'(-0.2 . -0.4) -1 \once \override Accidental.extra-offset = #'(-0.23 . 0.17) b'!_\tweak extra-offset #'(0.1 . 4) -4 \once \override Beam.positions = #'(-5.2 . -5.3) dis fis'^\tweak extra-offset #'(-0.2 . -0.3) -2 dis b' |
  \once \override Beam.positions = #'(3.2 . 4.1) \once \override Accidental.extra-offset = #'(-0.29 . -0.23) gis,8_\tweak extra-offset #'(-0.2 . -0.2) -1 b_\tweak extra-offset #'(-0.1 . 0.8) -2 b,_\tweak extra-offset #'(0 . -0.2) -3 dis'_\tweak extra-offset #'(-0.1 . 1.8) -4 \once \override Beam.positions = #'(3.7 . 3.8) \once \override Accidental.extra-offset = #'(-0.29 . -0.17) ais,_\tweak extra-offset #'(-0.2 . -0.3) -2 cis'_\tweak extra-offset #'(-0 . 0.8) -3 gis, b \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.43))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.00))
%}
  \euterpes-bars "30.95 58.39 85.02 110.79" \euterpes-places "7.31 10.93 13.52 17.03 19.39 22.78 25.25 28.13 | 33.88 36.58 39.92 43.32 47.34 51.2 53.73 56.03 | 61.55 64.89 67.3 70.87 73.57 76.97 79.5 82.78 | 88.24 91.63 93.99 96.52 99.06 102.56 105.1 108.6"
  \once \override Beam.positions = #'(-4.9 . -4.9) e8^\tweak extra-offset #'(-0.1 . -3.3) -1 gis' e fisis'^2 \once \override Beam.positions = #'(-5.0 . -5.0) e \once \override Accidental.extra-offset = #'(-0.35 . 0.12) a'!^\tweak extra-offset #'(0.1 . 0.2) -3 e gis'^2 |
  \once \override Beam.positions = #'(4.6 . 4.6) \once \override Accidental.extra-offset = #'(-0.23 . -0.12) cis8 e'_\tweak extra-offset #'(-0 . 1.8) -4 bis,_\tweak extra-offset #'(-0.1 . -0.4) -3 dis'_\tweak extra-offset #'(0 . 1.8) -4 dis_\tweak extra-offset #'(-0.2 . -0.3) -1 fis'_\tweak extra-offset #'(-0.2 . 2.9) -2 cis_\tweak extra-offset #'(-0 . -0.2) -3 e'_\tweak extra-offset #'(-0 . 1.8) -4 \bar "||" |
  \once \override Beam.positions = #'(0.3 . 0.4) \stemUp a,8 \stemUp \stemDown cis''^4 \stemNeutral \stemUp a, \stemUp \stemDown \once \override Accidental.extra-offset = #'(-0.29 . 0.17) b'!^4 \stemNeutral \once \override Beam.positions = #'(0.1 . -0.8) \stemUp a, \stemDown a' \stemUp \once \override Accidental.extra-offset = #'(-0.29 . 0.00) cis \stemDown eis'^\tweak extra-offset #'(-0 . 0.3) -4 \stemNeutral |
  \once \override Beam.positions = #'(-0.3 . -0.2) \stemUp \once \override Accidental.extra-offset = #'(-0.29 . -0.23) cis8 \stemDown fis'^\tweak extra-offset #'(-0.3 . -0) -4 \stemUp a, \stemDown fis'^\tweak extra-offset #'(0.1 . 0.2) -4 \stemNeutral \once \override Beam.positions = #'(3.1 . 3.9) a, bis_\tweak extra-offset #'(-0.1 . 0.8) -2 a, cis'_\tweak extra-offset #'(0 . 0.9) -2 \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.29))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.86))
%}
  \euterpes-bars "33.54 59.42 85.65 110.5" \euterpes-places "7.25 10.93 14.55 18.52 21.92 24.85 28.47 30.95 | 36.53 40.21 42.8 45.9 49.13 51.71 54.19 56.72 | 62.76 65.58 67.99 70.98 73.75 77.66 80.25 83.12 | 88.3 90.83 93.42 96.24 98.83 102.62 105.21 108.32"
  \once \override Beam.positions = #'(-5.5 . -4.5) d8 fis' eis gis' \once \override Beam.positions = #'(-4.4 . -4.4) g! b' fis a' |
  d8 fis' b, d' \once \override Beam.positions = #'(3.9 . 4.8) cis_\tweak extra-offset #'(-0.1 . -0.5) -4 d' d_\tweak extra-offset #'(0 . -0.7) \open fis' \bar "||" |
  \once \override Beam.positions = #'(-0.1 . 0.1) \stemUp g,8 \stemDown b' \stemUp b, \stemDown a' \once \override Beam.positions = #'(-0.1 . -0.1) \stemUp d_\tweak extra-offset #'(0.1 . -0.6) \open \stemDown fis' \stemUp b, \stemDown g' \stemNeutral |
  \once \override Beam.positions = #'(-5.0 . -3.9) e8 g' g e'^\tweak extra-offset #'(-0 . -0.3) -4 \once \override Beam.positions = #'(-1.1 . -1.1) \stemUp b, \stemDown dis' \stemUp g, \stemDown e'^\tweak extra-offset #'(-0.1 . -0.3) -4 \stemNeutral \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
