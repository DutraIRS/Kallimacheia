\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 14 (G. Schirmer, 1905), page 19 of the scan.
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
  left-margin = 16.11\mm
  right-margin = 11.89\mm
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
  \translate #'(54.18 . -83.69) \fontsize #3.75 "14."
% facsimile only: end
%{ optimized only:
  \translate #'(54.18 . -10.48) \fontsize #3.75 "14."
%}
% facsimile only: begin
  \translate #'(16.62 . -87.00) \fontsize #1.66 \override #'(line-width . 20.38) \justify-line { "Übung" "in" "Sexten." }
% facsimile only: end
%{ optimized only:
  \translate #'(16.62 . -13.79) \fontsize #1.66 \override #'(line-width . 20.38) \justify-line { "Übung" "in" "Sexten." }
%}
% facsimile only: begin
  \translate #'(72.95 . -86.89) \fontsize #2.17 \override #'(line-width . 22.97) \justify-line { "Exercise" "in" "Sixths." }
% facsimile only: end
%{ optimized only:
  \translate #'(72.95 . -13.68) \fontsize #2.17 \override #'(line-width . 22.97) \justify-line { "Exercise" "in" "Sixths." }
%}
% facsimile only: begin
  \translate #'(55.88 . -85.04) \override #'(thickness . 1.9) \draw-line #'(0 . -2.53)
% facsimile only: end
%{ optimized only:
  \translate #'(55.88 . -11.83) \override #'(thickness . 1.9) \draw-line #'(0 . -2.53)
%}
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
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.09))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.88))
%}
  \euterpes-bars "32.01 57.45 85.58 111.75" \euterpes-places "9.72 12.3 15.11 17.97 20.78 23.64 26.62 29.31 | 34.7 37.51 40.26 44.08 47 49.75 52.62 55.48 | 61.32 64.19 68.06 71.94 74.8 77.55 80.36 83.06 | 88.22 90.92 93.67 97.38 100.13 103.1 105.97 109"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \repeat volta 2 { \once \override Beam.positions = #'(3.6 . 4.4) e8_\tweak extra-offset #'(-0.1 . -0.6) \tenuto c'_\tenuto f_\tweak extra-offset #'(-0 . -0.2) \tenuto d'_\tenuto \once \override Beam.positions = #'(4.6 . 4.6) g e'_\tweak extra-offset #'(-0 . 1.9) -4 e c' |
  \once \override Beam.positions = #'(-3.0 . -3.2) c'8 a' b gis' \once \override Beam.positions = #'(-2.9 . -2.9) d' b' c' a' |
  }
  \once \override Beam.positions = #'(-3.6 . -3.0) a8^\tweak extra-offset #'(0 . -0.9) \open f' bes \once \override Accidental.extra-offset = #'(-0.28 . 0.06) g'! \once \override Beam.positions = #'(-3.7 . -3.9) c' a' a^\tweak extra-offset #'(0.1 . -1) \open f' |
  \once \override Beam.positions = #'(4.2 . 4.2) f8 d' e cis' \stemUp \once \override Beam.positions = #'(4.6 . 4.5) g e'_\tweak extra-offset #'(0.1 . 1.8) -4 f d' \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.27))
%}
  \euterpes-bars "32.85 58.46 86.09 111.75" \euterpes-places "7.41 11.23 15.22 18.92 22.01 24.54 27.24 29.88 | 35.88 38.64 41.33 44.93 47.96 50.71 53.41 55.93 | 61.49 65.31 68.79 71.71 75.42 78.11 80.7 83.11 | 89.46 92.15 94.79 98.39 101.14 103.67 106.42 108.89"
  \stemNeutral \once \override Beam.positions = #'(3.4 . 3.9) d8_\tweak extra-offset #'(0.1 . -0.5) \open bes \once \override Accidental.extra-offset = #'(-0.22 . -0.06) es \once \override Accidental.extra-offset = #'(-0.28 . -0.06) c'! \once \override Beam.positions = #'(4.1 . 4.0) f d' d_\tweak extra-offset #'(0.1 . -0.7) \open bes |
  \once \override Beam.positions = #'(2.1 . 2.1) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) bes,8 g a, \once \override Accidental.extra-offset = #'(-0.22 . -0.06) fis \once \override Beam.positions = #'(2.9 . 2.9) c a_4 bes, g \bar "||" |
  \once \override Beam.positions = #'(-4.1 . -3.4) g8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) es' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) as f' \once \override Beam.positions = #'(-3.9 . -3.9) \once \override Accidental.extra-offset = #'(-0.34 . -0.06) bes g' g es' |
  \once \override Beam.positions = #'(3.7 . 3.6) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) es8 c' d_\tweak extra-offset #'(0 . -0.4) \open \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b! \once \override Beam.positions = #'(4.0 . 3.9) f d' es c' \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.29))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.08))
%}
  \euterpes-bars "31.84 57 84.4 111.75" \euterpes-places "7.53 10.84 14.38 17.97 21.28 24.09 26.56 29.15 | 34.7 37.23 39.76 43.24 46.55 49.31 51.89 54.25 | 59.98 63.79 67.16 70.7 74.18 76.82 79.12 81.93 | 87.66 91.42 93.95 97.49 101.19 103.83 106.42 109.11"
  \once \override Beam.positions = #'(3.0 . 3.2) c8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as \once \override Accidental.extra-offset = #'(-0.22 . 0.00) des \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes \once \override Beam.positions = #'(3.7 . 3.6) \once \override Accidental.extra-offset = #'(-0.34 . -0.17) es c' c as |
  \once \override Beam.positions = #'(1.8 . 1.8) \once \override Accidental.extra-offset = #'(-0.34 . -0.06) as,8 f g, \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e! \once \override Beam.positions = #'(2.1 . 2.0) \once \override Accidental.extra-offset = #'(-0.22 . -0.28) bes, g as, f \bar "||" |
  \once \override Beam.positions = #'(-4.5 . -3.9) f8 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) des' \once \override Accidental.extra-offset = #'(-0.34 . -0.11) ges \once \override Accidental.extra-offset = #'(-0.22 . 0.11) es' \once \override Beam.positions = #'(-4.5 . -4.5) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) as f' f des' |
  \once \override Beam.positions = #'(3.1 . 3.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.17) des8 bes c \once \override Accidental.extra-offset = #'(-0.22 . -0.17) a!_4 \once \override Beam.positions = #'(3.8 . 3.8) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es c' des bes \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.82))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.61))
%}
  \euterpes-bars "31.67 56.66 85.08 111.75" \euterpes-places "7.58 10.95 14.54 17.97 21.4 24.65 27.07 29.26 | 34.54 37.85 40.43 43.86 47.06 49.7 51.89 54.42 | 60.26 63.91 67.33 70.81 74.69 78.06 80.53 82.83 | 88 91.31 94.29 97.83 101.36 104.56 107.6 109.62"
  \once \override Beam.positions = #'(-3.3 . -2.8) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes8 ges' \once \override Accidental.extra-offset = #'(-0.28 . -0.11) ces' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) as' des' \once \override Accidental.extra-offset = #'(-0.22 . 0.22) bes' bes ges' |
  \once \override Beam.positions = #'(-4.4 . -4.4) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) ges8 \once \override Accidental.extra-offset = #'(-0.22 . 0.00) es' f \once \override Accidental.extra-offset = #'(-0.22 . -0.11) d'! \once \override Beam.positions = #'(-4.0 . -4.0) as f' ges es' \bar "||" |
  \once \override Beam.positions = #'(3.0 . 3.7) dis8_\tweak extra-offset #'(-0.2 . -0.4) -1 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) b!_\tweak extra-offset #'(-0.2 . 0.7) -2 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) e!_\tweak extra-offset #'(-0.1 . -0.5) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) cis'_\tweak extra-offset #'(-0 . 0.9) -3 \once \override Beam.positions = #'(4.2 . 4.1) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) fis_\tweak extra-offset #'(0.1 . -0.3) -3 dis'_\tweak extra-offset #'(-0.1 . 1.7) -4 dis b |
  b,8_\tweak extra-offset #'(-0.2 . -0.5) -2 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis \once \override Accidental.extra-offset = #'(-0.34 . -0.11) ais, \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fisis_\tweak extra-offset #'(-0.2 . -0.4) -2 \once \override Beam.positions = #'(2.9 . 3.0) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) cis \once \override Accidental.extra-offset = #'(-0.22 . -0.06) ais_4 b, gis \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.57))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.36))
%}
  \euterpes-bars "29.93 58.35 84.52 111.64" \euterpes-places "7.53 10 12.58 16 18.48 22.24 24.77 27.29 | 32.51 36.61 39.93 43.24 47.51 51.21 53.8 56.16 | 61.55 64.02 67.5 70.87 73.57 76.99 79.57 81.88 | 87.21 90.97 94.46 97.77 100.52 104.17 106.92 109.28"
  \once \override Beam.positions = #'(-4.4 . -3.4) gis8 e' a^\tweak extra-offset #'(0 . -0.8) \open fis' \once \override Beam.positions = #'(-4.0 . -4.0) b \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis' gis e'^\tweak extra-offset #'(-0.1 . -0.3) -4 |
  \once \override Beam.positions = #'(3.7 . 3.7) e8 cis' dis_\tweak extra-offset #'(-0.1 . -0.3) -4 \once \override Accidental.extra-offset = #'(-0.28 . 0.00) bis_\tweak extra-offset #'(0 . 1) -1 \once \override Beam.positions = #'(4.1 . 4.1) fis \once \override Accidental.extra-offset = #'(-0.22 . 0.00) dis' e cis' \bar "||" |
  \once \override Beam.positions = #'(2.8 . 3.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.17) cis8 a_\tweak extra-offset #'(0 . -0.2) -4 \once \override Accidental.extra-offset = #'(-0.39 . 0.00) d!_\tweak extra-offset #'(0.1 . -0.3) \open \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b! \once \override Beam.positions = #'(3.7 . 3.7) e \once \override Accidental.extra-offset = #'(-0.22 . 0.00) cis' cis a_4 |
  \once \override Beam.positions = #'(-4.1 . -4.0) a8^\tweak extra-offset #'(0.1 . -1) \open fis' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) gis eis'^\tweak extra-offset #'(-0 . -0.4) -4 \once \override Beam.positions = #'(-3.7 . -3.7) b gis' a^\tweak extra-offset #'(0.1 . -1) \open fis' \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.56))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.35))
%}
  \euterpes-bars "31.5 58.63 83.45 111.08" \euterpes-places "7.58 10.28 13.7 17.07 19.88 23.64 26 28.81 | 34.2 37.06 40.71 44.2 46.95 50.65 53.35 56.1 | 61.72 64.07 67.67 70.14 72.89 75.53 78.39 80.98 | 86.2 88.84 92.55 96.36 99.29 103.16 106.08 108.55"
  \once \override Beam.positions = #'(-4.6 . -3.7) fis8 d' g! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) e'!^4 \once \override Beam.positions = #'(-4.4 . -4.4) a^\tweak extra-offset #'(0.1 . -1) \open fis' fis d' |
  \once \override Beam.positions = #'(3.2 . 3.2) d8_\tweak extra-offset #'(0.1 . -0.2) \open b \once \override Accidental.extra-offset = #'(-0.39 . 0.00) cis ais_\tweak extra-offset #'(-0.3 . -0.1) -4 \once \override Beam.positions = #'(3.7 . 3.7) e cis' d_\tweak extra-offset #'(0.1 . -0.6) \open b \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -2.8) b8 g' \once \override Accidental.extra-offset = #'(-0.22 . -0.12) c'! a' \once \override Beam.positions = #'(-3.2 . -3.2) d' b' b g' |
  \once \override Beam.positions = #'(-4.5 . -4.4) g8 e'^\tweak extra-offset #'(-0.1 . -0.2) -4 fis \once \override Accidental.extra-offset = #'(-0.22 . -0.06) dis' \once \override Beam.positions = #'(-4.3 . -4.1) a^\tweak extra-offset #'(0.1 . -0.9) \open \once \override Accidental.extra-offset = #'(-0.22 . -0.06) fis' g e'^\tweak extra-offset #'(-0.1 . -0.2) -4 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
