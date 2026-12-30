\version "2.26.0"

% Ernesto Köhler, Schule der Geläufigkeit, Op. 77, No. 28 of this edition (Jul. Heinr. Zimmermann, 1898), pages 20 to 21 of the scan.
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
  right-margin = 11.81\mm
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
  \translate #'(47.42 . -11.83) \fontsize #-2.69 \concat { "*)" }
% facsimile only: end
%{ optimized only:
  \translate #'(47.42 . -10.48) \fontsize #-2.69 \concat { "*)" }
%}
% facsimile only: begin
  \translate #'(49.12 . -13.13) \fontsize #3.81 \concat { \bold "Finger-Ubung." }
% facsimile only: end
%{ optimized only:
  \translate #'(49.12 . -11.78) \fontsize #3.81 \concat { \bold "Finger-Übung." }
%}
% facsimile only: begin
  \translate #'(48.89 . -16.87) \fontsize #-0.22 \concat { \bold "(Flöte alten System’s.)" }
% facsimile only: end
%{ optimized only:
  \translate #'(48.89 . -15.52) \fontsize #-0.22 \concat { \bold "(Flöte alten System’s.)" }
%}
  \translate #'(0.40 . -167.45) \fontsize #-1.05 \override #'(line-width . 120.55) \justify-line { "*)" "Diese" "Finger-Übung," "speziel" "für" "Triller" "geeignet," "muss" "sehr" "langsam" "und" "regelmässig" "angefangen" "werden." "Die" "erste" "Note" "betonen," "und" }
  \translate #'(0.40 . -169.44) \fontsize #-1.05 \override #'(line-width . 120.84) \justify-line { "allmählig" "schneller" "bis" "zum" \italic "Prestissimo" "endigen," "dann" "langsam" "wie" "man" "angefangen" "hat." "Es" "ist" "nicht" "gerade" "notwendig," "dass" "man" "streng," }
  \translate #'(0.23 . -171.36) \fontsize #-1.05 \override #'(line-width . 120.67) \justify-line { "d." "h." "ebenso" "viele" "Noten" "spielt," "als" "die" "obige" "Übung" "aufweist," "im" "Gegentheil," "je" "länger" "man" "dieselben" "ausdehnen" "kann," "je" "besser" "und" }
  \translate #'(0.23 . -173.57) \fontsize #-0.78 \concat { "nützlicher ist es." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.48)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \override Beam.beam-thickness = #0.56
  \override Beam.length-fraction = #0.91
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.63))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.27))
%}
  \euterpes-bars "119.53" \euterpes-places "6.4 9.74 12.24 14.9 17.34 19.26 21.24 23.28 25.21 26.97 28.38 30.08 31.72 33.48 35.01 36.77 38.18 39.77 40.96 42.43 43.62 45.09 46.4 47.76 49 50.36 51.67 53.2 54.56 56.08 57.39 58.8 60.16 61.75 63.11 64.58 65.94 67.47 68.83 70.3 71.66 73.08 74.5 75.91 77.22 78.69 80.1 81.63 82.94 84.52 86 87.7 89.23 90.98 92.79 94.49 96.36 98.4 100.56 102.82 104.97 107.58 110.13 112.74 115.85"
  \clef treble \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.3 . 0.2) (-3.5 . 0.9) (3.3 . -0.3) (0.1 . -0.2)) Slur d'4
  % facsimile only: begin
  ^\tweak extra-offset #'(-5.81 . 8.24) -\markup \fontsize #-0.3 \bold "22"
  % facsimile only: end
  ^\tweak extra-offset #'(0.29 . 0.72) ->^( es' d'^\tweak extra-offset #'(0.48 . -1.00) -> es' d'8^\tweak extra-offset #'(0.50 . 0.29) -> es' d'^\tweak extra-offset #'(0.48 . 0.18) -> es' d'16^\tweak extra-offset #'(0.45 . 0.11) -> es' d' es' d'^\tweak extra-offset #'(0.43 . 0.18) -> es' d' es' d'32^\tweak extra-offset #'(0.43 . 0.20) -> es' d' es' d' es' d' es' \once \override Beam.positions = #'(-3.3 . -3.2) \once \override Beam.length-fraction = #0.845 d'64^\tweak extra-offset #'(0.51 . 0.25) -> es' d' es' d' es' d' es' d' es' d' es' d' es' d' es' \once \override Beam.positions = #'(-2.6 . -2.4) d'32^\tweak extra-offset #'(0.49 . 0.28) -> es' d' es' d' es' d' es' d'16^\tweak extra-offset #'(0.42 . 0.36) -> es' d' es' d'^\tweak extra-offset #'(0.31 . 0.32) -> es' d' es' d'8^\tweak extra-offset #'(0.37 . 0.17) -> es' d'^\tweak extra-offset #'(0.50 . 0.23) -> es' d'4^\tweak extra-offset #'(0.43 . 0.16) -> es' d'^\tweak extra-offset #'(0.38 . -0.92) -> es' d'1)^\tweak extra-offset #'(-0.11 . 0.20) ->^\tweak extra-offset #'(-0.28 . -0.11) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.37))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.10))
%}
  \euterpes-bars "119.59" \euterpes-places "6.68 9.74 12.35 14.96 17.39 19.37 21.3 23.34 25.44 26.97 28.61 30.08 31.84 33.48 35.18 36.82 38.41 39.66 41.13 42.32 43.85 45.04 46.62 47.7 49.17 50.36 51.84 53.31 54.84 56.03 57.56 58.86 60.39 61.69 63.28 64.58 66.11 67.47 69.11 70.36 71.89 73.14 74.61 75.91 77.5 78.75 80.22 81.52 82.99 84.41 86.05 87.75 89.4 91.04 92.96 94.55 96.36 98.57 100.78 102.88 105.14 107.64 110.3 112.79 115.85"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . 0.2) (-3.4 . -0.0) (3.3 . 1.4) (0.1 . -0.4)) Slur es'4^\tweak extra-offset #'(0.32 . 0.22) ->^( d' es'^\tweak extra-offset #'(0.34 . 0.11) -> d' es'8^\tweak extra-offset #'(0.40 . 0.06) -> d' es'^\tweak extra-offset #'(0.40 . 0.06) -> d' es'16^\tweak extra-offset #'(0.34 . 0.11) -> d' es' d' es'^\tweak extra-offset #'(0.39 . 0.06) -> d' es' d' es'32^\tweak extra-offset #'(0.42 . 0.13) -> d' es' d' es' d' es' d' \once \override Beam.positions = #'(-3.3 . -3.3) \once \override Beam.length-fraction = #0.845 es'64^\tweak extra-offset #'(0.32 . 0.11) -> d' es' d' es' d' es' d' es' d' es' d' es' d' es' d' es'32^\tweak extra-offset #'(0.37 . 0.19) -> d' es' d' es' d' es' d' es'16^\tweak extra-offset #'(0.40 . 0.11) -> d' es' d' es'^\tweak extra-offset #'(0.31 . 0.11) -> d' es' d' es'8^\tweak extra-offset #'(0.46 . 0.06) -> d' es'^\tweak extra-offset #'(0.34 . 0.13) -> d' es'4^\tweak extra-offset #'(0.37 . 0.00) -> d' es'^\tweak extra-offset #'(0.37 . -1.19) -> d' d'1)^\tweak extra-offset #'(-0.08 . 0.05) ->^\tweak extra-offset #'(-0.28 . -0.08) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.94))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.77))
%}
  \euterpes-bars "119.82" \euterpes-places "6.46 9.91 12.35 15.07 17.45 19.37 21.3 23.45 25.32 26.97 28.61 30.31 31.78 33.54 35.07 36.88 38.35 39.88 41.19 42.6 43.73 45.21 46.45 47.81 49.12 50.53 51.89 53.37 54.73 56.2 57.61 58.97 60.33 61.81 63.17 64.7 66.11 67.58 68.94 70.47 71.83 73.25 74.67 76.14 77.5 78.92 80.22 81.69 83.05 84.75 86.34 87.92 89.45 91.21 92.91 94.66 96.48 98.69 100.78 102.94 105.14 107.75 110.24 112.85 115.97"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . 0.1) (-3.5 . 0.7) (3.3 . 0.5) (0.1 . 0.1)) Slur d'4^\tweak extra-offset #'(-2.64 . 0.46) -\markup \fontsize #0.6 "*) Das E. (Mi) ohne Dis-Klappe." ^\tweak extra-offset #'(0.45 . 0.45) ->^( e'! d'^\tweak extra-offset #'(0.43 . -1.12) -> e' d'8^\tweak extra-offset #'(0.34 . 0.14) -> e' d'^\tweak extra-offset #'(0.48 . 0.14) -> e' d'16^\tweak extra-offset #'(0.46 . 0.00) -> e' d' e' d'^\tweak extra-offset #'(0.40 . 0.05) -> e' d' e' d'32^\tweak extra-offset #'(0.48 . 0.15) -> e' d' e' d' e' d' e' \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Beam.length-fraction = #0.845 d'64^\tweak extra-offset #'(0.42 . 0.23) -> e' d' e' d' e' d' e' d' e' d' e' d' e' d' e' d'32^\tweak extra-offset #'(0.43 . 0.31) -> e' d' e' d' e' d' e' d'16^\tweak extra-offset #'(0.42 . 0.30) -> e' d' e' d'^\tweak extra-offset #'(0.31 . 0.26) -> e' d' e' d'8^\tweak extra-offset #'(0.34 . 0.33) -> e' d'^\tweak extra-offset #'(0.48 . 0.23) -> e' d'4^\tweak extra-offset #'(0.34 . 0.23) -> e' d'^\tweak extra-offset #'(0.49 . -0.91) -> e' d'1)^\tweak extra-offset #'(-0.03 . 0.44) ->^\tweak extra-offset #'(-0.40 . 0.14) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.85))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.75))
%}
  \euterpes-bars "119.7" \euterpes-places "6.51 9.69 12.41 14.9 17.39 19.37 21.3 23.28 25.38 26.91 28.61 30.14 31.78 33.48 35.12 36.77 38.41 39.71 41.13 42.32 43.79 45.04 46.57 47.7 49.17 50.42 51.89 53.2 54.78 55.91 57.56 58.75 60.39 61.69 63.17 64.53 66.06 67.36 68.94 70.25 71.83 73.14 74.61 75.97 77.44 78.69 80.22 81.58 82.99 84.41 86.11 87.81 89.4 91.04 92.79 94.55 96.42 98.63 100.73 102.82 105.03 107.58 110.24 112.85 115.91"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.3 . 0.1) (-3.5 . -0.2) (3.3 . 1.4) (0.1 . -0.1)) Slur e'!4^\tweak extra-offset #'(0.32 . 0.11) ->^( d' e'^\tweak extra-offset #'(0.20 . 0.11) -> d' e'8^\tweak extra-offset #'(0.31 . 0.15) -> d' e'^\tweak extra-offset #'(0.37 . 0.14) -> d' e'16^\tweak extra-offset #'(0.34 . 0.22) -> d' e' d' e'^\tweak extra-offset #'(0.31 . 0.32) -> d' e' d' \once \override Beam.positions = #'(-2.4 . -2.4) e'32^\tweak extra-offset #'(-1.19 . 0.24) -> d' e' d' e' d' e' d' \once \override Beam.positions = #'(-3.1 . -3.2) \once \override Beam.length-fraction = #0.845 e'64^\tweak extra-offset #'(0.34 . 0.27) -> d' e' d' e' d' e' d' e' d' e' d' e' d' e' d' \once \override Beam.positions = #'(-2.4 . -2.4) e'32^\tweak extra-offset #'(0.29 . 0.25) -> d' e' d' e' d' e' d' e'16^\tweak extra-offset #'(0.32 . 0.33) -> d' e' d' e'^\tweak extra-offset #'(0.25 . 0.23) -> d' e' d' e'8^\tweak extra-offset #'(0.40 . 0.24) -> d' e'^\tweak extra-offset #'(0.39 . 0.11) -> d' e'4^\tweak extra-offset #'(0.43 . 0.12) -> d' e'^\tweak extra-offset #'(0.32 . -1.18) -> d' d'1)^\tweak extra-offset #'(-0.14 . 0.60) ->^\tweak extra-offset #'(-0.40 . 0.34) \fermata \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.42))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.41))
%}
  \euterpes-bars "119.76" \euterpes-places "6.51 9.86 12.24 14.96 17.45 19.37 21.41 23.4 25.27 26.97 28.55 30.25 31.89 33.65 35.24 36.94 38.35 39.88 41.13 42.55 43.73 45.15 46.45 47.87 49.12 50.53 51.89 53.37 54.73 56.03 57.5 58.97 60.39 61.81 63.17 64.75 66.11 67.53 69 70.42 71.83 73.31 74.55 76.08 77.44 78.8 80.22 81.69 82.99 84.64 86.22 87.87 89.4 91.15 92.85 94.66 96.48 98.74 100.84 102.88 105.26 107.69 110.24 112.85 115.63"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.1 . 0.2) (-3.3 . 0.4) (3.2 . -0.0) (-0.0 . 0.1)) Slur e'4^\tweak extra-offset #'(-2.80 . 0.63) -\markup \fontsize #1.1 \concat { "*) Das fis (fa" \hspace #0.2 \fontsize #-1 \raise #0.6 \sharp \hspace #0.2 ") ohne F-Klappe." } ^\tweak extra-offset #'(0.31 . -0.06) ->^( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) fis'^\tweak extra-offset #'(-0.26 . 0.24) -\markup \fontsize #-4.1 "(*)" e'^\tweak extra-offset #'(0.45 . 0.21) -> fis' \once \override Beam.positions = #'(-1.8 . -1.0) e'8^\tweak extra-offset #'(0.36 . 0.26) -> fis' \once \override Beam.positions = #'(-1.7 . -0.9) e'^\tweak extra-offset #'(0.29 . 0.28) -> fis' e'16^\tweak extra-offset #'(0.45 . 0.23) -> fis' e' fis' e'^\tweak extra-offset #'(0.29 . 0.23) -> fis' e' fis' \once \override Beam.positions = #'(-2.5 . -2.3) e'32^\tweak extra-offset #'(0.37 . 0.34) -> fis' e' fis' e' fis' e' fis' \once \override Beam.positions = #'(-3.1 . -3.0) \once \override Beam.length-fraction = #0.845 e'64^\tweak extra-offset #'(0.48 . 0.26) -> fis' e' fis' e' fis' e' fis' e' fis' e' fis' e' fis' e' fis' \once \override Beam.positions = #'(-2.5 . -2.3) e'32^\tweak extra-offset #'(0.43 . 0.26) -> fis' e' fis' e' fis' e' fis' e'16^\tweak extra-offset #'(0.49 . 0.34) -> fis' e' fis' e'^\tweak extra-offset #'(0.36 . 0.23) -> fis' e' fis' \once \override Beam.positions = #'(-1.8 . -1.2) e'8^\tweak extra-offset #'(0.48 . 0.24) -> fis' \once \override Beam.positions = #'(-1.5 . -1.1) e'^\tweak extra-offset #'(0.31 . 0.06) -> fis' e'4^\tweak extra-offset #'(0.37 . 0.16) -> fis' e'^\tweak extra-offset #'(0.42 . 0.17) -> fis' e'1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.11))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.18))
%}
  \euterpes-bars "119.76" \euterpes-places "6.57 9.74 12.52 15.01 17.45 19.54 21.41 23.45 25.44 26.97 28.67 30.25 32.01 33.59 35.29 36.94 38.52 39.88 41.3 42.55 43.85 45.09 46.68 47.81 49.17 50.48 51.95 53.37 54.84 56.08 57.73 59.03 60.5 61.81 63.28 64.75 66.23 67.53 69.11 70.42 72 73.25 74.72 76.08 77.67 78.8 80.39 81.69 83.22 84.69 86.34 87.81 89.45 91.27 93.02 94.78 96.53 98.8 100.73 102.88 105.2 107.81 110.36 112.85 116.02"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((0.1 . 0.2) (-3.2 . 0.0) (3.3 . 1.6) (0.1 . -0.2)) Slur fis'4^\tweak extra-offset #'(-0.31 . 0.22) -\markup \fontsize #-4.1 "(*)" ^\tweak extra-offset #'(0.34 . 0.08) ->^( e' fis'^\tweak extra-offset #'(0.37 . 0.14) -> e' \once \override Beam.positions = #'(-1.2 . -1.9) fis'8^\tweak extra-offset #'(0.45 . 0.03) -> e' \once \override Beam.positions = #'(-0.9 . -1.8) fis'^\tweak extra-offset #'(0.34 . 0.20) -> e' fis'16^\tweak extra-offset #'(0.39 . 0.08) -> e' fis' e' fis'^\tweak extra-offset #'(0.39 . 0.20) -> e' fis' e' \once \override Beam.positions = #'(-2.4 . -2.4) fis'32^\tweak extra-offset #'(0.40 . 0.14) -> e' fis' e' fis' e' fis' e' \once \override Beam.positions = #'(-3.1 . -3.2) \once \override Beam.length-fraction = #0.845 fis'64^\tweak extra-offset #'(0.51 . 0.14) -> e' fis' e' fis' e' fis' e' fis' e' fis' e' fis' e' fis' e' \once \override Beam.positions = #'(-2.5 . -2.5) fis'32^\tweak extra-offset #'(0.43 . 0.14) -> e' fis' e' fis' e' fis' e' fis'16^\tweak extra-offset #'(0.40 . 0.20) -> e' fis' e' fis'^\tweak extra-offset #'(0.37 . 0.08) -> e' fis' e' \once \override Beam.positions = #'(-1.1 . -1.9) fis'8^\tweak extra-offset #'(0.40 . 0.03) -> e' \once \override Beam.positions = #'(-1.3 . -1.7) fis'^\tweak extra-offset #'(0.42 . 0.20) -> e' fis'4^\tweak extra-offset #'(0.34 . 0.03) -> e' fis'^\tweak extra-offset #'(0.31 . -1.02) -> e' e'1)^\tweak extra-offset #'(-0.11 . 0.45) -> \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.35))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.50))
%}
  \euterpes-bars "119.65" \euterpes-places "6.46 9.8 12.29 14.96 17.45 19.37 21.41 23.4 25.32 27.02 28.55 30.25 31.84 33.59 35.18 36.94 38.3 39.83 41.07 42.6 43.62 45.21 46.57 47.93 49.12 50.48 51.89 53.42 54.67 56.2 57.56 59.03 60.33 61.86 63.22 64.75 66 67.47 68.89 70.42 71.78 73.31 74.55 76.14 77.5 78.92 80.22 81.69 82.99 84.69 86.17 87.87 89.28 91.1 92.91 94.72 96.42 98.74 100.67 102.88 105.14 107.75 110.19 112.85 115.63"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . 0.1) (-3.4 . 1.4) (3.3 . 0.7) (0.1 . 0.6)) Slur fis'4^\tweak extra-offset #'(-0.54 . 0.39) -\markup \fontsize #0.8 "bei beiden Tönen die F-Klappe, auf halten" ^\tweak extra-offset #'(0.34 . 0.04) ->^( g' fis'^\tweak extra-offset #'(0.34 . 0.11) -> g' fis'8^\tweak extra-offset #'(0.40 . 0.06) -> g' fis'^\tweak extra-offset #'(0.40 . 0.11) -> g' fis'16^\tweak extra-offset #'(0.34 . 0.07) -> g' fis' g' fis'^\tweak extra-offset #'(0.40 . 0.11) -> g' fis' g' fis'32^\tweak extra-offset #'(0.39 . 0.34) -> g' fis' g' fis' g' fis' g' \once \override Beam.positions = #'(-2.5 . -2.5) \once \override Beam.length-fraction = #0.845 fis'64^\tweak extra-offset #'(0.56 . 0.51) -> g' fis' g' fis' g' fis' g' fis' g' fis' g' fis' g' fis' g' fis'32^\tweak extra-offset #'(0.42 . 0.11) -> g' fis' g' fis' g' fis' g' fis'16^\tweak extra-offset #'(0.37 . 0.17) -> g' fis' g' fis'^\tweak extra-offset #'(0.43 . 0.24) -> g' fis' g' fis'8^\tweak extra-offset #'(0.43 . 0.11) -> g' fis'^\tweak extra-offset #'(0.42 . 0.11) -> g' fis'4^\tweak extra-offset #'(0.43 . 0.11) -> g' fis'^\tweak extra-offset #'(0.25 . 0.37) -> g' fis'1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.18))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.41))
%}
  \euterpes-bars "119.76" \euterpes-places "6.4 10.03 12.41 15.01 17.56 19.49 21.36 23.45 25.44 27.02 28.78 30.37 32.01 33.59 35.29 36.88 38.52 39.77 41.19 42.38 43.9 45.09 46.62 47.81 49.29 50.48 52.12 53.42 54.9 56.2 57.73 58.97 60.5 61.75 63.39 64.75 66.23 67.53 69 70.36 72 73.31 74.67 76.03 77.61 78.92 80.39 81.69 83.16 84.75 86.28 87.81 89.51 91.27 93.08 94.78 96.48 98.74 100.73 102.94 105.2 107.75 110.3 112.85 115.97"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.1 . 0.3) (-3.3 . -0.1) (2.9 . 1.2) (-0.3 . 0.5)) Slur g'4^\tweak extra-offset #'(0.63 . -0.13) ->^( fis' g'^\tweak extra-offset #'(0.37 . 0.09) -> fis' g'8^\tweak extra-offset #'(0.29 . 0.11) -> fis' g'^\tweak extra-offset #'(0.39 . 0.11) -> fis' g'16^\tweak extra-offset #'(0.42 . 0.11) -> fis' g' fis' g'^\tweak extra-offset #'(0.39 . 0.00) -> fis' g' fis' g'32^\tweak extra-offset #'(0.29 . 0.17) -> fis' g' fis' g' fis' g' fis' \once \override Beam.positions = #'(-2.5 . -2.4) \once \override Beam.length-fraction = #0.845 g'64^\tweak extra-offset #'(0.36 . 0.17) -> fis' g' fis' g' fis' g' fis' g' fis' g' fis' g' fis' g' fis' g'32^\tweak extra-offset #'(0.34 . 0.01) -> fis' g' fis' g' fis' g' fis' g'16^\tweak extra-offset #'(0.29 . 0.17) -> fis' g' fis' g'^\tweak extra-offset #'(0.31 . 0.11) -> fis' g' fis' g'8^\tweak extra-offset #'(0.45 . 0.06) -> fis' g'^\tweak extra-offset #'(0.45 . -0.17) -> fis' g'4^\tweak extra-offset #'(0.37 . 0.06) -> fis' g'^\tweak extra-offset #'(0.31 . -1.05) -> fis' fis'1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.44))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.76))
%}
  \euterpes-bars "119.76" \euterpes-places "6.34 10.03 12.52 15.01 17.56 19.49 21.47 23.45 25.49 27.14 28.67 30.37 31.89 33.71 35.35 37.11 38.52 39.94 41.24 42.72 43.79 45.32 46.68 48.04 49.29 50.65 51.95 53.54 54.95 56.37 57.67 59.03 60.5 61.98 63.34 64.87 66.17 67.64 69.06 70.53 71.83 73.42 74.78 76.25 77.5 78.92 80.39 81.8 83.11 84.81 86.22 87.92 89.45 91.27 93.08 94.83 96.59 98.91 100.73 102.99 105.2 107.75 110.36 112.96 115.63"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . -0.2) (-3.4 . 0.5) (3.2 . 0.1) (-0.0 . -0.2)) Slur e'4^\tweak extra-offset #'(-0.08 . -0.16) -\markup \fontsize #1.1 "Bewegung des kl. Finger der linken Hand mit der grossen F-Klappe." ^\tweak extra-offset #'(0.48 . -0.28) ->^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) f'! e'^\tweak extra-offset #'(0.37 . 0.05) -> f' \once \override Beam.positions = #'(-1.5 . -1.0) e'8^\tweak extra-offset #'(0.37 . 0.00) -> f' e'^\tweak extra-offset #'(0.42 . 0.03) -> f' e'16^\tweak extra-offset #'(0.51 . 0.11) -> f' e' f' e'^\tweak extra-offset #'(0.52 . 0.23) -> f' e' f' \once \override Beam.positions = #'(-2.5 . -2.5) e'32^\tweak extra-offset #'(0.40 . 0.17) -> f' e' f' e' f' e' f' \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Beam.length-fraction = #0.845 e'64^\tweak extra-offset #'(0.51 . 0.11) -> f' e' f' e' f' e' f' e' f' e' f' e' f' e' f' \once \override Beam.positions = #'(-2.5 . -2.5) e'32^\tweak extra-offset #'(0.48 . 0.12) -> f' e' f' e' f' e' f' e'16^\tweak extra-offset #'(0.48 . 0.19) -> f' e' f' e'^\tweak extra-offset #'(0.34 . 0.23) -> f' e' f' \once \override Beam.positions = #'(-1.7 . -1.2) e'8^\tweak extra-offset #'(0.45 . 0.11) -> f' \once \override Beam.positions = #'(-1.7 . -0.8) e'^\tweak extra-offset #'(0.48 . 0.01) -> f' e'4^\tweak extra-offset #'(0.40 . 0.11) -> f' e'^\tweak extra-offset #'(0.34 . -0.07) -> f' e'1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.46))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.85))
%}
  \euterpes-bars "119.76" \euterpes-places "6.4 9.29 12.41 14.96 17.45 19.43 21.36 23.4 25.44 27.08 28.67 30.25 31.84 33.54 35.24 36.88 38.41 39.77 41.13 42.43 43.85 45.09 46.62 47.87 49.34 50.53 52.06 53.37 54.9 56.08 57.61 58.97 60.5 61.81 63.39 64.64 66.23 67.53 69.11 70.42 71.95 73.31 74.72 75.97 77.56 78.75 80.33 81.58 83.05 84.64 86.28 87.87 89.57 91.32 93.08 94.78 96.53 98.91 100.67 102.94 105.09 107.64 110.19 112.79 115.97"
  \once \omit Staff.TimeSignature \time 23/4 \once \override Accidental.extra-offset = #'(-0.28 . 0.06) \shape #'((0.2 . 0.3) (-3.0 . 0.5) (3.2 . 0.6) (-0.1 . 0.5)) Slur f'!4^\tweak extra-offset #'(0.25 . -0.14) ->^( e' f'^\tweak extra-offset #'(0.39 . -0.00) -> e' \once \override Beam.positions = #'(-1.2 . -1.8) f'8^\tweak extra-offset #'(0.42 . -0.10) -> e' \once \override Beam.positions = #'(-0.9 . -1.6) f'^\tweak extra-offset #'(0.36 . -0.03) -> e' f'16^\tweak extra-offset #'(0.42 . -0.07) -> e' f' e' f'^\tweak extra-offset #'(0.42 . -0.20) -> e' f' e' \once \override Beam.positions = #'(-2.4 . -2.4) f'32^\tweak extra-offset #'(0.37 . 0.09) -> e' f' e' f' e' f' e' \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Beam.length-fraction = #0.845 f'64^\tweak extra-offset #'(0.37 . -0.11) -> e' f' e' f' e' f' e' f' e' f' e' f' e' f' e' \once \override Beam.positions = #'(-2.4 . -2.4) f'32^\tweak extra-offset #'(0.28 . 0.02) -> e' f' e' f' e' f' e' f'16^\tweak extra-offset #'(0.31 . -0.07) -> e' f' e' f'^\tweak extra-offset #'(0.22 . -0.15) -> e' f' e' \once \override Beam.positions = #'(-1.0 . -1.9) f'8^\tweak extra-offset #'(0.42 . -0.06) -> e' \once \override Beam.positions = #'(-1.1 . -2.0) f'^\tweak extra-offset #'(0.39 . 0.03) -> e' f'4^\tweak extra-offset #'(0.42 . 0.14) -> e' f'^\tweak extra-offset #'(0.39 . -1.12) -> e' e'1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.25))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.73))
%}
  \euterpes-bars "119.82" \euterpes-places "6.63 9.91 12.52 15.07 17.62 19.54 21.53 23.57 25.49 27.25 28.72 30.42 31.95 33.71 35.35 37.11 38.47 40.05 41.24 42.72 43.85 45.38 46.62 48.15 49.29 50.76 52.18 53.65 54.9 56.42 57.67 59.2 60.5 61.98 63.39 64.98 66.23 67.75 69.11 70.7 71.95 73.53 74.78 76.37 77.67 79.09 80.44 81.97 83.11 84.81 86.34 88.04 89.4 91.44 93.36 95.06 96.76 99.08 100.95 103.05 105.37 107.86 110.41 112.91 116.14"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . 0.3) (-3.5 . 1.1) (3.1 . 0.6) (-0.1 . 0.4)) Slur g'4^\tweak extra-offset #'(0.31 . 0.05) ->^( a' g'^\tweak extra-offset #'(0.28 . 0.20) -> a' g'8^\tweak extra-offset #'(0.31 . -0.04) -> a' \once \override Beam.positions = #'(-0.8 . -0.2) g'^\tweak extra-offset #'(0.34 . 0.15) -> a' g'16^\tweak extra-offset #'(0.43 . 0.17) -> a' g' a' g'^\tweak extra-offset #'(0.42 . 0.07) -> a' g' a' \once \override Beam.positions = #'(-1.4 . -1.4) g'32^\tweak extra-offset #'(0.48 . 0.17) -> a' g' a' g' a' g' a' \once \override Beam.positions = #'(-2.2 . -2.2) \once \override Beam.length-fraction = #0.845 g'64^\tweak extra-offset #'(0.48 . 0.32) -> a' g' a' g' a' g'
  % facsimile only: begin
  _\tweak extra-offset #'(0.14 . -11.54) -\markup \fontsize #-2.2 "Z. 2761"
  % facsimile only: end
  a' g' a' g' a' g' a' g' a' \once \override Beam.positions = #'(-1.8 . -1.8) g'32^\tweak extra-offset #'(0.56 . 0.24) -> a' g' a' g' a' g' a' g'16^\tweak extra-offset #'(0.62 . 0.13) -> a' g' a' g'^\tweak extra-offset #'(0.45 . 0.08) -> a' g' a' \once \override Beam.positions = #'(-1.0 . -0.1) g'8^\tweak extra-offset #'(0.43 . 0.09) -> a' \once \override Beam.positions = #'(-0.8 . -0.2) g'^\tweak extra-offset #'(0.48 . 0.09) -> a' g'4^\tweak extra-offset #'(0.40 . -0.10) -> a' g'^\tweak extra-offset #'(0.49 . 0.09) -> a' g'1) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.67))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "119.6" \euterpes-places "5.94 9.17 11.72 14.21 16.7 18.79 20.77 22.81 24.68 26.32 28.02 29.55 31.3 32.83 34.58 36.11 37.75 39 40.53 41.77 43.3 44.55 46.02 47.26 48.79 49.92 51.4 52.7 54.23 55.47 56.94 58.19 59.77 60.96 62.43 63.85 65.15 66.45 67.81 69 70.47 71.72 73.3 74.55 75.96 77.32 78.74 80.04 81.51 83.15 84.85 86.6 88.41 90.06 91.75 93.51 95.26 97.47 99.68 101.94 104.21 106.92 109.36 112.3 115.58"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((0.1 . 0.2) (-3.2 . -0.3) (3.3 . 1.4) (0.1 . -0.6)) Slur a'4^\tweak extra-offset #'(0.60 . -0.10) ->^( g' a'^\tweak extra-offset #'(0.45 . 0.08) -> g' \once \override Beam.positions = #'(-0.1 . -0.8) a'8^\tweak extra-offset #'(0.51 . 0.08) -> g' \once \override Beam.positions = #'(-0.1 . -0.8) a'^\tweak extra-offset #'(0.46 . 0.25) -> g' a'16^\tweak extra-offset #'(0.54 . 0.08) -> g' a' g' a'^\tweak extra-offset #'(0.43 . 0.14) -> g' a' g' \once \override Beam.positions = #'(-1.4 . -1.3) a'32^\tweak extra-offset #'(0.43 . 0.08) -> g' a' g' a' g' a' g' \once \override Beam.positions = #'(-2.2 . -2.2) \once \override Beam.length-fraction = #0.845 a'64^\tweak extra-offset #'(0.34 . 0.21) -> g' a' g' a' g' a' g' a' g' a' g' a' g' a' g' \once \override Beam.positions = #'(-1.2 . -1.1) a'32^\tweak extra-offset #'(0.45 . 0.26) -> g' a' g' a' g' a' g' a'16^\tweak extra-offset #'(0.43 . 0.14) -> g' a' g' a'^\tweak extra-offset #'(0.40 . 0.08) -> g' a' g' \once \override Beam.positions = #'(0.1 . -0.7) a'8^\tweak extra-offset #'(0.46 . 0.31) -> g' \once \override Beam.positions = #'(-0.0 . -0.8) a'^\tweak extra-offset #'(0.51 . 0.08) -> g' a'4^\tweak extra-offset #'(0.51 . 0.14) -> g' a'^\tweak extra-offset #'(0.51 . -1.18) -> g' g'1
  % facsimile only: begin
  ^\tweak extra-offset #'(3.06 . 2.69) -\markup \fontsize #-0.3 \bold "23"
  % facsimile only: end
  ) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.67))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.00))
%}
  \euterpes-bars "119.55" \euterpes-places "5.94 8.83 11.6 14.26 16.75 18.74 20.77 22.87 24.74 26.43 27.96 29.72 31.25 32.89 34.58 36.28 37.64 39.28 40.47 41.89 43.25 44.66 45.85 47.38 48.62 50.09 51.4 52.87 54 55.7 56.94 58.41 59.55 60.96 62.38 63.91 65.09 66.57 67.75 69.17 70.47 71.94 73.13 74.6 75.91 77.38 78.68 80.04 81.4 83.15 84.85 86.72 88.41 90 91.75 93.51 95.21 97.47 99.62 101.89 104.21 106.98 109.47 112.41 115.19"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((0.3 . 0.1) (-2.9 . 0.1) (3.3 . 0.3) (0.1 . -0.5)) Slur a4^\tweak extra-offset #'(0.51 . 0.06) ->_( \stemUp b \stemNeutral a^\tweak extra-offset #'(0.48 . 0.00) -> \stemUp b \stemNeutral \once \override Beam.positions = #'(2.4 . 3.0) a8^\tweak extra-offset #'(0.23 . 0.37) -> b a^\tweak extra-offset #'(0.37 . 0.20) -> b a16^\tweak extra-offset #'(0.51 . 0.00) -> b a b a^\tweak extra-offset #'(0.45 . 0.11) -> b a b a32^\tweak extra-offset #'(0.51 . 0.03) -> b a b a b a b \once \override Beam.positions = #'(4.1 . 4.2) \once \override Beam.length-fraction = #0.845 a64^\tweak extra-offset #'(0.82 . -0.09) -> b a b a b a b a b a b a b a b a32^\tweak extra-offset #'(0.43 . -0.09) -> b a b a b a b a16^\tweak extra-offset #'(0.45 . -0.28) -> b a b a^\tweak extra-offset #'(0.34 . -0.11) -> b a b \once \override Beam.positions = #'(2.5 . 3.0) a8^\tweak extra-offset #'(0.51 . -0.04) -> b \once \override Beam.positions = #'(2.5 . 3.2) a^\tweak extra-offset #'(0.45 . -0.22) -> b a4^\tweak extra-offset #'(0.42 . -0.51) -> \stemUp b \stemNeutral a^\tweak extra-offset #'(0.40 . -0.64) -> \stemUp b \stemNeutral a1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.15))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.48))
%}
  \euterpes-bars "120" \euterpes-places "6.34 9.28 11.89 14.43 16.92 19.13 21.06 23.09 25.02 26.6 28.36 29.83 31.58 33.06 34.81 36.45 38.04 39.34 40.81 42.06 43.47 44.77 46.25 47.49 49.08 50.32 51.79 53.09 54.57 55.81 57.45 58.7 60.17 61.36 62.89 64.19 65.6 66.74 68.32 69.4 70.87 72.17 73.58 74.89 76.41 77.72 79.19 80.38 81.79 83.38 85.13 86.94 88.7 90.23 92.15 93.91 95.66 97.7 100.08 102.4 104.6 107.15 109.7 112.7 115.53"
  \once \omit Staff.TimeSignature \time 23/4 \stemUp \shape #'((0.8 . -0.1) (-2.4 . -0.5) (3.4 . 0.6) (0.1 . -0.5)) Slur b4^\tweak extra-offset #'(0.28 . -0.17) ->_( \stemNeutral a \stemUp b^\tweak extra-offset #'(0.45 . -0.17) -> \stemNeutral a b8^\tweak extra-offset #'(0.37 . -0.05) -> a \once \override Beam.positions = #'(3.1 . 2.5) b^\tweak extra-offset #'(0.34 . -0.06) -> a b16^\tweak extra-offset #'(0.45 . -0.23) -> a b a b^\tweak extra-offset #'(0.40 . -0.05) -> a b a b32^> a b a b a b a \once \override Beam.length-fraction = #0.845 b64^\tweak extra-offset #'(0.45 . -0.39) -> a b a b a b a b a b a b a b a b32^\tweak extra-offset #'(0.25 . -0.22) -> a b a b a b a b16^\tweak extra-offset #'(0.29 . -0.05) -> a b a b^\tweak extra-offset #'(0.28 . 0.00) -> a b a b8^\tweak extra-offset #'(0.20 . -0.05) -> a b^\tweak extra-offset #'(0.28 . -0.11) -> a \stemUp b4^\tweak extra-offset #'(0.34 . -0.28) -> \stemNeutral a \stemUp b^\tweak extra-offset #'(0.45 . -0.22) -> \stemNeutral a a1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.44))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.77))
%}
  \euterpes-bars "119.83" \euterpes-places "6.17 9.28 11.83 14.38 16.87 19.02 20.94 22.98 24.85 26.55 28.13 29.89 31.47 33.11 34.7 36.45 37.81 39.34 40.64 42.11 43.42 44.89 46.13 47.6 48.85 50.38 51.51 53.04 54.34 55.87 57.06 58.58 59.89 61.3 62.6 64.08 65.26 66.74 68.04 69.51 70.64 72.17 73.47 74.83 76.13 77.66 78.79 80.32 81.68 83.43 85.02 86.89 88.58 90.28 91.98 93.62 95.49 97.64 99.85 102.17 104.55 107.15 109.64 112.58 115.81"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . -0.2) (-3.4 . 0.4) (3.3 . 0.2) (0.1 . -0.6)) Slur a4^\tweak extra-offset #'(0.02 . -0.46) -\markup \fontsize #1.0 \concat { "Bewegung des Daumen (" \italic "linke Hand" ") B-Klappe." } ^\tweak extra-offset #'(0.42 . -0.26) ->_( \stemUp bes \stemNeutral a^\tweak extra-offset #'(0.45 . -0.20) -> \stemUp bes \stemNeutral \once \override Beam.positions = #'(2.4 . 3.0) a8^\tweak extra-offset #'(0.34 . 0.17) -> bes a^\tweak extra-offset #'(0.40 . -0.06) -> bes a16^\tweak extra-offset #'(0.56 . -0.17) -> bes a bes a^\tweak extra-offset #'(0.45 . -0.12) -> bes a bes a32^\tweak extra-offset #'(0.51 . -0.06) -> bes a bes a bes a bes \once \override Beam.length-fraction = #0.845 a64^\tweak extra-offset #'(0.51 . -0.54) -> bes a bes a bes a bes a bes a bes a bes a bes a32^\tweak extra-offset #'(0.74 . -0.17) -> bes a bes a bes a bes a16^\tweak extra-offset #'(0.42 . -0.19) -> bes a bes a^\tweak extra-offset #'(0.63 . -0.08) -> bes a bes a8^\tweak extra-offset #'(0.42 . -0.45) -> bes a^\tweak extra-offset #'(0.40 . -0.43) -> bes a4^\tweak extra-offset #'(0.34 . -0.31) -> \stemUp bes \stemNeutral a^\tweak extra-offset #'(0.40 . -0.37) -> \stemUp bes \stemNeutral a1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.61))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.94))
%}
  \euterpes-bars "119.94" \euterpes-places "6.34 9.17 11.83 14.32 16.87 18.85 20.94 23.04 24.96 26.6 28.3 29.83 31.53 33.11 34.75 36.34 38.04 39.23 40.75 42 43.53 44.83 46.3 47.55 49.08 50.26 51.62 52.98 54.45 55.81 57.17 58.53 60 61.3 62.72 64.08 65.43 66.68 68.15 69.34 70.81 72 73.47 74.77 76.25 77.6 79.02 80.32 81.91 83.43 85.25 86.89 88.64 90.45 92.15 93.79 95.6 97.81 99.91 102.28 104.6 107.26 109.64 112.75 115.64"
  \once \omit Staff.TimeSignature \time 23/4 \stemUp \shape #'((-0.2 . 0.6) (-3.4 . -1.4) (0.0 . 1.0) (0.1 . -0.8)) Slur bes4^\tweak extra-offset #'(0.28 . 0.11) ->_( \stemNeutral a \stemUp bes^\tweak extra-offset #'(0.34 . 0.17) -> \stemNeutral a bes8^\tweak extra-offset #'(0.42 . 0.11) -> a bes^\tweak extra-offset #'(0.51 . 0.23) -> a bes16^\tweak extra-offset #'(0.43 . 0.23) -> a bes a bes^\tweak extra-offset #'(0.39 . 0.34) -> a bes a bes32^\tweak extra-offset #'(0.28 . 0.06) -> a bes a bes a bes a \once \override Beam.length-fraction = #0.845 bes64^\tweak extra-offset #'(0.45 . -0.53) -> a bes a bes a bes a bes a bes a bes a bes a bes32^\tweak extra-offset #'(0.51 . -0.06) -> a bes a bes a bes a bes16^\tweak extra-offset #'(0.28 . 0.28) -> a bes a bes^\tweak extra-offset #'(0.28 . 0.24) -> a bes a bes8^\tweak extra-offset #'(0.34 . 0.17) -> a bes^\tweak extra-offset #'(0.50 . 0.23) -> a \stemUp bes4^\tweak extra-offset #'(0.34 . 0.17) -> \stemNeutral a \stemUp bes^\tweak extra-offset #'(0.43 . 0.17) -> \stemNeutral a a1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.34))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.81))
%}
  \euterpes-bars "119.77" \euterpes-places "6.06 9.28 11.83 14.49 16.92 18.96 21 23.21 24.96 26.6 28.13 29.77 31.42 33.06 34.7 36.51 37.98 39.45 40.75 42.34 43.53 45.11 46.13 47.66 49.02 50.55 51.68 53.09 54.4 55.98 57.23 58.7 60 61.41 62.6 63.96 65.32 66.74 68.15 69.62 70.87 72.28 73.47 74.89 76.19 77.72 78.91 80.43 81.79 83.49 85.02 86.83 88.7 90.34 91.98 93.74 95.55 97.7 99.91 102.34 104.55 107.09 109.58 112.58 115.47"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((-0.2 . 1.6) (-3.4 . 0.9) (3.3 . 2.5) (0.1 . 0.6)) Slur b4^\tweak extra-offset #'(-2.02 . 0.30) -\markup \fontsize #0.8 "*) Das Cis wird leer gegriffen, d. h. dass die Bewegung nur durch den ersten Finger der linken Hand geschieht." ^\tweak extra-offset #'(0.37 . 1.04) ->^( cis'^\tweak extra-offset #'(-0.43 . -0.71) -\markup \fontsize #-4.1 "(*)" b^\tweak extra-offset #'(0.43 . -0.25) -> cis' b8^\tweak extra-offset #'(0.46 . -0.68) -> cis' \once \override Beam.positions = #'(-3.1 . -2.5) b^\tweak extra-offset #'(0.28 . -0.84) -> cis' b16^\tweak extra-offset #'(0.40 . -0.95) -> cis' b cis' b^\tweak extra-offset #'(0.45 . -1.24) -> cis' b cis' b32^\tweak extra-offset #'(0.57 . -1.24) -> cis' b cis' b cis' b cis' \once \override Beam.length-fraction = #0.845 b64^\tweak extra-offset #'(0.45 . -1.35) -> cis' b cis' b cis' b cis' b cis' b cis' b cis' b cis' b32^\tweak extra-offset #'(0.40 . -0.28) -> cis' b cis' b cis' b cis' b16^\tweak extra-offset #'(0.34 . -1.41) -> cis' b cis' b^\tweak extra-offset #'(0.48 . -1.07) -> cis' b cis' b8^\tweak extra-offset #'(0.56 . -0.96) -> cis' b^\tweak extra-offset #'(0.45 . -0.85) -> cis' b4^\tweak extra-offset #'(0.48 . -0.54) -> cis' b^\tweak extra-offset #'(0.40 . -0.23) -> cis' b1) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.26))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.59))
%}
  \euterpes-bars "119.83" \euterpes-places "6.28 9.17 11.89 14.43 16.98 18.96 21 23.21 25.13 26.6 28.36 29.89 31.58 33.11 34.81 36.51 38.21 39.45 40.98 42.28 43.7 45 46.3 47.6 49.13 50.38 51.79 53.04 54.4 55.81 57.34 58.58 60.17 61.36 62.89 63.96 65.43 66.79 68.38 69.51 70.87 72.11 73.53 74.77 76.3 77.66 79.13 80.38 81.74 83.38 85.08 86.89 88.58 90.17 91.81 93.57 95.43 97.53 99.96 102.28 104.77 107.21 109.87 112.64 115.92"
  \once \omit Staff.TimeSignature \time 23/4 \shape #'((0.4 . 1.1) (-2.9 . 0.3) (3.3 . 3.0) (0.1 . 0.3)) Slur cis'4^\tweak extra-offset #'(-0.37 . -0.90) -\markup \fontsize #-4.1 "(*)" ^\tweak extra-offset #'(0.31 . -0.81) ->^( b cis'^\tweak extra-offset #'(0.42 . -0.50) -> b cis'8^\tweak extra-offset #'(0.42 . -0.84) -> b cis'^\tweak extra-offset #'(0.43 . -0.90) -> b cis'16^\tweak extra-offset #'(0.42 . -1.26) -> b cis' b cis'^\tweak extra-offset #'(0.34 . -1.51) -> b cis' b cis'32^\tweak extra-offset #'(0.34 . -0.06) -> b cis' b cis' b cis' b \once \override Beam.positions = #'(-4.2 . -4.2) \once \override Beam.length-fraction = #0.845 cis'64^\tweak extra-offset #'(0.40 . 0.05) -> b cis' b cis' b cis' b cis' b cis' b cis' b cis' b cis'32^\tweak extra-offset #'(0.54 . -0.10) -> b cis' b cis' b cis' b cis'16^\tweak extra-offset #'(0.39 . -1.45) -> b cis' b cis'^\tweak extra-offset #'(0.52 . -1.20) -> b cis' b \once \override Beam.positions = #'(-2.5 . -3.0) cis'8^\tweak extra-offset #'(0.43 . -1.12) -> b \once \override Beam.positions = #'(-2.5 . -2.9) cis'^\tweak extra-offset #'(0.43 . -0.89) -> b cis'4^\tweak extra-offset #'(0.29 . -0.67) -> b cis'^\tweak extra-offset #'(0.26 . -0.31) -> b b1) \bar "||" |
  }
  \layout { \context { \Score \omit BarNumber } }
}
