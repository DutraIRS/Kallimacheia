\version "2.26.0"

% Otakar Ševčík, School of Violin Technics, Op. 1, Book 1, No. 7 (G. Schirmer, 1905), pages 9 to 12 of the scan.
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
  left-margin = 16.17\mm
  right-margin = 5.58\mm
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
  \translate #'(55.12 . -43.74) \fontsize #2.59 "7."
% facsimile only: end
%{ optimized only:
  \translate #'(55.12 . -10.16) \fontsize #2.59 "7."
%}
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #15/19 } \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.75)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.97))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.39))
%}
  \euterpes-bars "46.66" \euterpes-places "9.13 11.33 14.66 16.85 19.83 21.88 24 26.13 29.03 30.94 33.14 35.33 38.59 40.64 42.63 44.75"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.5 . 0) \time 4/4 \once \override Beam.positions = #'(-0.2 . 0.9) \shape #'((0.0 . -0.3) (1.1 . -2.0) (-1.3 . -2.1) (0.0 . -0.4)) Slur a,16_( b, cis d_4 \once \override Beam.positions = #'(-0.4 . 0.8) ais,_\tweak extra-offset #'(-0.2 . -0.4) -1 b, cis d \once \override Beam.positions = #'(-0.2 . 1.0) a,_\tweak extra-offset #'(-0.2 . -0.5) -1 b, cis d \once \override Beam.positions = #'(-0.1 . 0.9) ais,_\tweak extra-offset #'(-0.2 . 0.1) -1 b, cis d) \bar "||" |
  }
  \layout { indent = 64.79\mm short-indent = 64.79\mm line-width = 206.85\mm \context { \Score \omit BarNumber } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Score.TimeSignature.break-visibility = #end-of-line-invisible
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.6)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
% facsimile only: begin
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.71))
% facsimile only: end
%{ optimized only:
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.13))
%}
  \euterpes-bars "32.93 59.48 85.08 111.08" \euterpes-places "9.22 12.07 15.99 18.89 22.58 25.44 28.23 31.03 | 36.73 40.36 42.71 45.45 49.03 51.88 54.39 57.13 | 62.72 65.29 67.81 71.44 74.18 76.81 79.49 82.85 | 87.6 91.18 94.7 97.49 100.18 102.64 106.21 108.79"
  \clef treble \once \override Staff.TimeSignature.extra-offset = #'(-0.3 . 0) \time 4/4 \repeat volta 2 { \shape #'((0.0 . -0.1) (-1.5 . -0.2) (-1.6 . -1.5) (0.1 . -0.2)) Slur a,8^\tweak extra-offset #'(0.5 . 0) \tenuto_( b,^\tweak extra-offset #'(0.5 . -0) \tenuto cis^\tweak extra-offset #'(0.4 . 0.1) \tenuto d^\tweak extra-offset #'(0.3 . -0.1) \tenuto_\tweak extra-offset #'(0 . -0.2) -4 ais,^\tweak extra-offset #'(0.5 . -0.1) \tenuto_\tweak extra-offset #'(-0.1 . 1.1) -1 b,^\tweak extra-offset #'(0.4 . -0.1) \tenuto cis^\tweak extra-offset #'(0.4 . 0) \tenuto d^\tweak extra-offset #'(0.4 . 0) \tenuto) |
  }
  \once \override Beam.positions = #'(0.9 . 0.9) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.1 . 0.0) (1.1 . -0.4) (1.4 . 0.6) (0.1 . -0.0)) Slur a,!8_( cis d b, \once \override Beam.positions = #'(0.9 . 0.9) ais, cis d b,) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.9) \shape #'((-0.1 . 0.2) (1.3 . -1.5) (1.8 . 0.8) (0.3 . 0.1)) Slur cis8_( b, d \once \override Accidental.extra-offset = #'(-0.34 . -0.11) a,! \once \override Beam.positions = #'(0.9 . 0.9) cis b, d ais,) \bar "||" |
  \shape #'((-0.2 . -0.1) (1.4 . -1.8) (1.8 . 0.7) (0.3 . 0.1)) Slur d8_( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) cis \once \override Accidental.extra-offset = #'(-0.22 . 0.00) a,! b, d cis ais, b,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.26))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.68))
%}
  \euterpes-bars "31.31 58.25 84.52 111.13" \euterpes-places "7.49 10.12 13.92 16.66 19.34 22.36 25.88 28.9 | 34.38 38.24 41.09 43.66 46.34 50.37 53.22 56.07 | 61.77 64.34 67.19 69.77 73.73 76.47 79.1 81.73 | 88.16 92.01 94.59 97.38 100.23 103.81 106.16 108.9"
  \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.1 . 0.1) (-0.4 . -0.5) (-0.4 . 0.3) (-0.4 . -0.1)) Slur a,!8_( b, cis d a, b, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) c d) \bar "||" |
  \once \override Beam.positions = #'(0.8 . 0.8) \shape #'((0.2 . 0.1) (-1.3 . -0.3) (0.1 . -0.5) (0.0 . 0.1)) Slur a,8_( cis d b, \once \override Beam.positions = #'(0.9 . 0.9) a, \once \override Accidental.extra-offset = #'(-0.34 . -0.11) c d b,) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.9) \shape #'((0.2 . -0.1) (0.1 . -0.2) (-0.9 . -0.1) (0.2 . 0.1)) Slur cis8_( b, d a, \once \override Beam.positions = #'(0.9 . 0.8) \once \override Accidental.extra-offset = #'(-0.28 . 0.11) c b, d a,) \bar "||" |
  \shape #'((0.5 . 0.5) (1.8 . -1.1) (0.6 . 0.8) (0.3 . 0.2)) Slur d8_( cis a, b, d \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c a, b,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.12))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.54))
%}
  \euterpes-bars "30.13 56.24 83.01 111.19" \euterpes-places "7.55 10.12 12.8 15.54 18.06 22.03 24.65 27.67 | 32.87 35.61 38.35 42.04 44.72 47.52 50.2 53.89 | 59.03 62.61 65.29 67.98 70.88 74.52 77.31 80.5 | 86.03 89.05 91.85 95.7 98.55 101.46 104.54 108.23"
  \shape #'((-0.2 . -0.2) (0.8 . -0.6) (-1.5 . -0.5) (-0.1 . 0.0)) Slur a,8_( b, c d a, \once \override Accidental.extra-offset = #'(-0.11 . -0.22) bes, c d) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.9) \shape #'((0.2 . -0.1) (1.5 . -0.7) (1.4 . 0.3) (0.1 . -0.0)) Slur a,8_( c d \once \override Accidental.extra-offset = #'(-0.22 . -0.11) b,! \once \override Beam.positions = #'(1.0 . 0.8) a, c d bes,) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 1.0) \shape #'((0.1 . -0.3) (1.6 . -1.4) (2.4 . 1.2) (0.0 . 0.1)) Slur c8_( b,! d a, \once \override Beam.positions = #'(0.8 . 0.8) c bes, d a,) \bar "||" |
  \shape #'((-0.1 . -0.2) (1.6 . -1.8) (0.3 . 0.3) (0.2 . 0.1)) Slur d8_( c a, \once \override Accidental.extra-offset = #'(-0.28 . -0.11) b,! d c a, bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.82))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.24))
%}
  \euterpes-bars "32.98 60.49 86.37 111.36" \euterpes-places "7.71 11.52 14.31 18.06 20.85 24.93 27.73 30.8 | 35.61 38.4 42.09 45.45 48.36 51.32 54.06 57.69 | 63.45 66.86 70.27 72.67 75.58 79.16 81.67 84.08 | 89.11 91.46 94.08 97.66 100.68 103.25 105.71 109.18"
  \once \override Beam.positions = #'(-0.0 . 1.1) \shape #'((-0.2 . 0.2) (1.1 . -0.6) (0.4 . 0.2) (-0.8 . -0.2)) Slur a,8_( b,! c \once \override Accidental.extra-offset = #'(-0.34 . -0.11) es_\tweak extra-offset #'(0.1 . -0.3) -4 \once \override Beam.positions = #'(-0.1 . 1.2) a, \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes, c es_4) \bar "||" |
  \shape #'((0.2 . 0.2) (1.5 . 0.3) (1.2 . 1.1) (-0.2 . -0.0)) Slur a,8_( c es \once \override Accidental.extra-offset = #'(-0.28 . -0.11) b,! a, c es \once \override Accidental.extra-offset = #'(-0.17 . -0.22) bes,) \bar "||" |
  \shape #'((-0.4 . -0.2) (1.0 . -0.8) (-0.1 . 1.2) (-0.3 . 0.1)) Slur c8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) b,! \once \override Accidental.extra-offset = #'(-0.34 . -0.11) es a, c bes, es a,) \bar "||" |
  \shape #'((-0.5 . -0.0) (0.9 . -0.9) (0.1 . 0.5) (-0.1 . 0.1)) Slur es8_( c a, \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b,! es c a, \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.70))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.12))
%}
  \euterpes-bars "30.41 57.36 83.41 111.19" \euterpes-places "7.49 11.24 13.81 16.49 19.17 21.8 25.27 27.95 | 33.49 37.17 39.69 43.44 46.23 49.92 52.49 55.23 | 60.65 64.34 66.91 69.37 73.18 75.75 78.26 80.89 | 86.54 90.39 93.3 96.99 99.51 103.53 105.82 108.62"
  \shape #'((0.2 . 0.3) (-1.4 . 1.1) (-3.0 . -0.9) (0.0 . 0.1)) Slur a,8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes, c d a, bes, cis d) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.8) \shape #'((0.5 . 0.1) (3.4 . -0.9) (2.7 . 1.7) (-0.2 . -0.1)) Slur a,8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) c! d bes, \once \override Beam.positions = #'(0.8 . 0.8) a, \once \override Accidental.extra-offset = #'(-0.22 . -0.06) cis d bes,) \bar "||" |
  \once \override Beam.positions = #'(0.8 . 0.8) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.3 . 0.0) (-1.5 . 0.6) (-2.7 . 0.1) (0.2 . 0.1)) Slur c!8_( bes, d a, \once \override Beam.positions = #'(0.8 . 0.8) cis bes, d a,) \bar "||" |
  \shape #'((0.4 . 0.0) (3.7 . -1.6) (0.3 . 0.7) (0.1 . 0.0)) Slur d8_( \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c! a, \once \override Accidental.extra-offset = #'(-0.28 . -0.06) bes, d cis a, bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.21))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.63))
%}
  \euterpes-bars "31.86 57.97 84.52 111.24" \euterpes-places "7.66 11.29 15.21 17.89 21.75 24.37 26.78 29.68 | 35.27 37.96 40.58 44.27 47.85 50.31 52.83 55.73 | 61.04 64.62 67.36 71.22 73.73 76.31 78.82 82.34 | 87.54 90.56 93.97 97.72 100.23 102.92 106.49 109.01"
  \shape #'((0.1 . 0.0) (1.4 . 0.4) (-1.7 . 0.1) (-0.1 . 0.0)) Slur a,8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.28) bes, \once \override Accidental.extra-offset = #'(-0.34 . -0.17) c! d \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as, bes, c d) \bar "||" |
  \once \override Beam.positions = #'(0.8 . 0.8) \shape #'((-0.1 . -0.1) (1.1 . -0.2) (1.3 . 1.1) (-0.0 . -0.0)) Slur a,!8_( c d bes, \once \override Beam.positions = #'(0.9 . 0.9) \once \override Accidental.extra-offset = #'(-0.34 . -0.28) as, c d bes,) \bar "||" |
  \once \override Beam.positions = #'(0.7 . 0.9) \shape #'((-0.2 . -0.3) (1.4 . -0.5) (1.5 . 1.1) (0.0 . 0.1)) Slur c8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.28) bes, d \once \override Accidental.extra-offset = #'(-0.28 . -0.17) a,! \once \override Beam.positions = #'(0.9 . 0.7) c bes, d \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as,) \bar "||" |
  \shape #'((-0.5 . 0.4) (-0.4 . 0.1) (-3.2 . -0.0) (-0.0 . 0.0)) Slur d8_( c a,! bes, d c \once \override Accidental.extra-offset = #'(-0.28 . -0.11) as, bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.22))
%}
  \euterpes-bars "31.14 58.42 84.86 111.19" \euterpes-places "7.71 11.18 13.86 17.61 21.19 23.65 26.05 28.85 | 34.44 37.29 41.14 44.67 48.52 50.93 53.33 55.96 | 61.27 64.85 68.48 71.83 74.46 77.09 79.49 82.85 | 88.44 90.95 94.64 97.94 100.29 102.97 106.55 109.06"
  \once \override Accidental.extra-offset = #'(-0.34 . -0.17) \shape #'((-0.1 . -0.1) (2.5 . -0.6) (1.0 . 0.9) (-1.1 . -0.3)) Slur a,!8_( bes, c es_\tweak extra-offset #'(-0 . -0.2) -4 \once \override Beam.positions = #'(0.2 . 1.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.17) as, bes, c es_\tweak extra-offset #'(-0.1 . 0.3) -4) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((0.0 . 0.2) (1.4 . -1.0) (2.2 . 1.1) (0.0 . 0.0)) Slur a,!8_( c \once \override Accidental.extra-offset = #'(-0.22 . -0.17) es \once \override Accidental.extra-offset = #'(-0.28 . -0.17) bes, \once \override Accidental.extra-offset = #'(-0.34 . -0.29) as, c es bes,) \bar "||" |
  \shape #'((-0.1 . -0.2) (1.4 . -0.5) (1.3 . 1.1) (-0.2 . 0.0)) Slur c8_( bes, \once \override Accidental.extra-offset = #'(-0.22 . -0.17) es \once \override Accidental.extra-offset = #'(-0.28 . -0.11) a,! c bes, es \once \override Accidental.extra-offset = #'(-0.34 . -0.23) as,) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.4 . -0.6) (1.2 . -1.2) (0.4 . 1.4) (0.1 . -0.1)) Slur es8_( c \once \override Accidental.extra-offset = #'(-0.22 . -0.06) a,! bes, es c \once \override Accidental.extra-offset = #'(-0.22 . -0.11) as, bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.75))
%}
  \euterpes-bars "30.24 55.51 83.24 111.47" \euterpes-places "7.77 11.35 14.03 16.66 19.01 22.42 25.16 27.62 | 33.65 36.06 38.46 42.21 44.83 47.24 49.7 53.22 | 58.81 62.27 65.13 69.09 71.83 75.3 78.15 80.78 | 87.1 89.89 93.86 97.55 100.34 103.14 105.65 109.12"
  \once \override Accidental.extra-offset = #'(-0.34 . -0.23) \shape #'((-0.3 . 0.3) (2.3 . -0.2) (2.0 . 1.1) (-0.0 . -0.1)) Slur as,8_( bes, c d as, b, c d) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.8) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.0 . -0.0) (2.6 . -0.2) (2.2 . 1.3) (0.0 . -0.0)) Slur as,8_( c d \once \override Accidental.extra-offset = #'(-0.22 . -0.17) bes, \once \override Beam.positions = #'(1.0 . 0.9) as, c d \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b,) \bar "||" |
  \once \override Beam.positions = #'(0.9 . 0.8) \shape #'((-0.3 . 0.0) (1.4 . -0.3) (2.3 . 1.3) (-0.0 . 0.1)) Slur c8_( bes, d \once \override Accidental.extra-offset = #'(-0.34 . -0.17) as, \once \override Beam.positions = #'(0.9 . 0.8) c \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b, d as,) \bar "||" |
  \shape #'((-0.1 . 0.1) (0.1 . -0.4) (3.2 . 1.5) (0.1 . 0.7)) Slur d8_( c \once \override Accidental.extra-offset = #'(-0.28 . -0.06) as, \once \override Accidental.extra-offset = #'(-0.34 . 0.00) bes, d c as, b,) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.56))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.43))
%}
  \euterpes-bars "30.72 58.83 86.22 111.27" \euterpes-places "8.56 11.94 15.5 17.83 20.22 22.5 24.89 28.5 | 34.05 37.78 41.44 44.94 47.61 50.5 54 56.78 | 62.11 65.66 69.11 72.83 75.5 78.16 81.5 83.94 | 89.11 92.27 95.66 99 102.33 104.88 106.94 109.33"
  \once \override Accidental.extra-offset = #'(-0.33 . -0.27) \shape #'((-0.2 . -0.3) (2.5 . -0.4) (1.2 . 1.1) (-0.0 . 0.2)) Slur as,8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes, \once \override Accidental.extra-offset = #'(-0.22 . -0.05) ces d as, bes, ces \once \override Accidental.extra-offset = #'(-0.22 . -0.11) des) \bar "||" |
  \once \override Beam.positions = #'(0.8 . 0.8) \once \override Accidental.extra-offset = #'(-0.39 . -0.27) \shape #'((-0.1 . 0.0) (1.4 . -0.4) (-0.1 . 1.0) (0.0 . -0.1)) Slur as,8_( \once \override Accidental.extra-offset = #'(-0.39 . -0.22) ces \once \override Accidental.extra-offset = #'(-0.33 . 0.00) d! \once \override Accidental.extra-offset = #'(-0.22 . -0.11) bes, \once \override Beam.positions = #'(0.9 . 0.8) as, ces \once \override Accidental.extra-offset = #'(-0.28 . -0.11) des bes,) \bar "||" |
  \once \override Beam.positions = #'(0.8 . 0.9) \once \override Accidental.extra-offset = #'(-0.39 . 0.00) \shape #'((-0.3 . -0.3) (1.4 . -0.3) (1.6 . 1.3) (0.2 . 0.0)) Slur ces8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes, \once \override Accidental.extra-offset = #'(-0.39 . 0.11) d! \once \override Accidental.extra-offset = #'(-0.39 . -0.16) as, \once \override Beam.positions = #'(0.8 . 0.8) ces bes, \once \override Accidental.extra-offset = #'(-0.28 . -0.05) des as,) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.33 . 0.00) \shape #'((-0.3 . 0.1) (1.2 . -1.0) (2.6 . 1.3) (0.2 . -0.2)) Slur d!8_( \once \override Accidental.extra-offset = #'(-0.33 . -0.05) ces \once \override Accidental.extra-offset = #'(-0.33 . -0.11) as, bes, des ces as, bes,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.24))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.11))
%}
  \euterpes-bars "32.78 59.33 85.89 111.16" \euterpes-places "8.5 11.83 15.72 19.05 21.89 25.05 27.89 30.5 | 36.33 39 42.72 46 48.5 50.94 53.55 57.11 | 62.22 65.44 69.16 72.44 75.16 78.61 81.33 83.77 | 89.27 91.72 95.22 98.44 101.11 103.5 105.88 109"
  \once \override Accidental.extra-offset = #'(-0.33 . -0.34) \shape #'((0.2 . -0.9) (3.3 . -1.3) (0.1 . -0.2) (0.2 . -0.2)) Slur gis,8_\tweak extra-offset #'(-0.3 . -0.3) -1_( ais,_\tweak extra-offset #'(-0.1 . -0.5) -2 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) b,!_\tweak extra-offset #'(0 . -0.5) -3 cis_\tweak extra-offset #'(-0.1 . -0.3) -4 gis, \once \override Accidental.extra-offset = #'(-0.33 . 0.06) a,_\tweak extra-offset #'(0.1 . 0.9) -2 b, cis) \bar "||" |
  \shape #'((-0.3 . -0.1) (-0.4 . 0.0) (-2.9 . -0.1) (0.2 . -0.2)) Slur gis,8_( b,_\tweak extra-offset #'(0.1 . -0.6) -3 \once \override Accidental.extra-offset = #'(-0.28 . -0.22) cis_\tweak extra-offset #'(0 . -0.2) -4 ais,_\tweak extra-offset #'(-0.1 . -0.4) -2 gis, b, cis \once \override Accidental.extra-offset = #'(-0.28 . -0.11) a,_2) \bar "||" |
  \shape #'((-0.5 . -0.8) (-0.4 . -1.3) (-1.4 . -0.0) (0.1 . -0.2)) Slur b,8_\tweak extra-offset #'(0 . 0.3) -3_( \once \override Accidental.extra-offset = #'(-0.22 . -0.22) ais,_\tweak extra-offset #'(-0.1 . -0.4) -2 \once \override Accidental.extra-offset = #'(-0.33 . -0.11) cis_\tweak extra-offset #'(-0.1 . -0.4) -4 \once \override Accidental.extra-offset = #'(-0.39 . -0.28) gis,_\tweak extra-offset #'(-0.2 . -0.3) -1 b, \once \override Accidental.extra-offset = #'(-0.33 . -0.11) a, cis gis,) \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.33 . -0.22) \shape #'((-0.1 . -1.5) (1.2 . -1.4) (-1.0 . 0.2) (0.1 . 0.3)) Slur cis8_\tweak extra-offset #'(-0.1 . 0.5) -4_( b,_\tweak extra-offset #'(0.1 . -0.6) -3 \once \override Accidental.extra-offset = #'(-0.28 . -0.22) gis,_\tweak extra-offset #'(-0 . 1) -1 ais,_\tweak extra-offset #'(-0.1 . -0.5) -2 cis b, gis, \once \override Accidental.extra-offset = #'(-0.28 . -0.06) a,) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.52))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "26.17 47.5 69.11 91.05 111.16" \euterpes-places "8.11 11.11 13.06 16.17 18.89 20.78 22.55 24.78 | 29.33 32.28 34 37.05 39.05 41.05 43 45.94 | 50.66 53.5 55.55 58.44 60.39 63.28 65.39 67.33 | 71.89 74.72 77.66 80.61 82.33 85.39 87.22 89.5 | 93.83 96.66 98.5 101.55 103.44 105.27 107.05 109.72"
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.3 . -1.1) (2.2 . -0.7) (-0.6 . -0.5) (0.3 . -0.4)) Slur e8_1_( fis a_\tweak extra-offset #'(-0 . -0.2) -4 gis \once \override Beam.positions = #'(2.8 . 2.8) \once \override Accidental.extra-offset = #'(-0.11 . -0.28) eis_\tweak extra-offset #'(-0.1 . 1.3) -1 fis a_\tweak extra-offset #'(-0.2 . 1) -4 gis) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((-0.2 . -0.2) (0.7 . -0.8) (-0.5 . 0.4) (0.3 . -0.2)) Slur fis8_( gis a \once \override Accidental.extra-offset = #'(-0.33 . -0.11) e! \once \override Beam.positions = #'(2.9 . 2.9) fis gis a \once \override Accidental.extra-offset = #'(-0.22 . -0.11) eis) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.4 . -0.9) (0.5 . -0.8) (0.6 . 0.5) (0.3 . -0.2)) Slur gis8_( e! a fis \once \override Beam.positions = #'(2.9 . 2.9) gis eis a fis) \bar "||" |
  \shape #'((-0.6 . -0.3) (0.4 . -0.4) (0.3 . 0.6) (0.0 . -0.2)) Slur a8_( \once \override Accidental.extra-offset = #'(-0.28 . -0.06) e! gis fis a eis gis fis) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 3.0) \shape #'((-0.3 . -0.0) (0.2 . 0.2) (-1.1 . 0.5) (-0.3 . -0.5)) Slur e!8_( fis a gis \once \override Beam.positions = #'(2.9 . 2.9) e fis a \once \override Accidental.extra-offset = #'(-0.22 . -0.06) g) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.15))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.75))
%}
  \euterpes-bars "27.33 49.11 70.94 91.44 111" \euterpes-places "8.33 11.33 13.61 15.78 17.83 21 23 25.05 | 30.83 32.78 34.72 37.55 40.61 42.61 44.72 47.05 | 51.72 53.83 56.89 59.66 61.66 63.78 66.78 68.94 | 73.39 76.5 78.16 80.61 82.77 85.77 87.61 89.55 | 94.44 96.61 98.55 100.44 103.44 105.38 107.5 109.33"
  \once \override Beam.positions = #'(2.9 . 3.0) fis8 gis a e \once \override Beam.positions = #'(2.9 . 2.9) fis \once \override Accidental.extra-offset = #'(-0.22 . 0.00) g a e \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis8 e a fis \once \override Beam.positions = #'(3.0 . 3.0) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) g e a fis \bar "||" |
  a8 e gis fis a e \once \override Accidental.extra-offset = #'(-0.28 . 0.00) g fis \bar "||" |
  \once \override Beam.positions = #'(3.0 . 3.0) e8 fis a g \once \override Beam.positions = #'(2.9 . 2.9) e \once \override Accidental.extra-offset = #'(-0.22 . 0.11) f a g \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) fis8 g a e \once \override Beam.positions = #'(2.9 . 2.9) \once \override Accidental.extra-offset = #'(-0.22 . 0.11) f g a e \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.44))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.15))
%}
  \euterpes-bars "25.89 47.33 69.16 90 110.88" \euterpes-places "8.44 10.44 12.33 15.22 17 19.05 20.89 24.05 | 28.39 30.78 32.94 36.11 38.22 40.22 42.39 45.44 | 49.83 52.83 55.78 57.66 59.72 63 65.11 67.28 | 72.28 74.27 77.16 79.27 82.27 84.27 86.16 88.16 | 93 94.83 97.89 100.72 102.89 104.66 106.61 109.27"
  \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((-0.6 . -0.1) (1.5 . -0.4) (1.4 . 1.7) (-0.0 . 0.5)) Slur g8_( e a fis \once \override Beam.positions = #'(2.9 . 3.0) g e a \once \override Accidental.extra-offset = #'(-0.22 . 0.06) f) \bar "||" |
  \shape #'((-0.5 . 0.5) (-0.8 . 0.4) (-2.1 . -0.2) (0.2 . 0.1)) Slur a8_( e g fis a e g \once \override Accidental.extra-offset = #'(-0.33 . 0.06) f) \bar "||" |
  \once \override Beam.positions = #'(3.0 . 3.2) \shape #'((0.1 . -0.2) (0.8 . 0.1) (-0.9 . 0.4) (0.0 . -0.3)) Slur e8_( fis \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes_\tweak extra-offset #'(0.1 . 0.8) -4 g_3 \once \override Beam.positions = #'(3.1 . 3.1) e \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f bes_\tweak extra-offset #'(0.1 . 1.8) -4 g) \bar "||" |
  \shape #'((-0.4 . -0.2) (-0.7 . 0.3) (-1.9 . 0.5) (0.1 . 0.2)) Slur fis8_( g bes e f g bes e) \bar "||" |
  \shape #'((-0.3 . 0.3) (-0.7 . 0.4) (0.4 . 1.4) (-0.1 . 0.7)) Slur g8_( e bes fis \once \override Beam.positions = #'(3.1 . 3.1) g e bes f) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.83))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.66))
%}
  \euterpes-bars "27.05 47.39 68.89 89.83 111" \euterpes-places "8.44 10.28 12.44 15.55 17.83 19.78 22 25.05 | 29.83 31.94 33.89 36.33 38.33 40.5 42.55 45.66 | 49.94 53.11 55.16 57.28 59.28 62.72 64.94 67.11 | 71.66 73.89 75.83 77.89 81 83.27 85.39 87.89 | 92.33 94.5 97.94 100 101.94 103.94 107.05 109.11"
  \once \override Beam.positions = #'(3.4 . 2.1) \shape #'((-0.3 . 0.5) (0.6 . 0.5) (-0.7 . 0.9) (0.1 . 0.4)) Slur bes8_( e g fis bes e g \once \override Accidental.extra-offset = #'(-0.28 . 0.06) f) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((-0.6 . 0.2) (1.4 . 0.1) (0.3 . 1.0) (0.0 . 0.1)) Slur e8_( f a g \once \override Beam.positions = #'(2.9 . 2.8) e f a gis) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((-0.1 . 0.2) (0.7 . -0.0) (0.3 . 1.1) (-0.1 . 0.1)) Slur f8_( g! a e \once \override Beam.positions = #'(2.8 . 2.8) f gis a e) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.8) \once \override Accidental.extra-offset = #'(-0.28 . -0.06) \shape #'((-0.5 . -0.2) (0.4 . 0.3) (-0.8 . 1.0) (-0.0 . 0.1)) Slur g!8_( e a f \once \override Beam.positions = #'(2.9 . 2.8) gis e a f) \bar "||" |
  \shape #'((0.1 . 0.2) (0.8 . 0.0) (-0.8 . 0.8) (-0.1 . 0.1)) Slur a8_( e g! f a e gis f) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.40))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.35))
%}
  \euterpes-bars "27.39 49 70.11 90.39 111.11" \euterpes-places "8.5 10.61 12.56 15.83 19.05 21.11 23.17 25.67 | 30.17 32.44 34.61 38 40.28 42.28 44.11 47 | 51.66 54.55 56.66 58.61 60.83 63.83 65.94 68.11 | 72.83 75.66 77.55 79.55 81.5 84.5 86.61 88.77 | 93.55 95.55 98.55 100.5 103.61 105.55 107.5 109.33"
  \once \override Beam.positions = #'(3.0 . 3.0) \shape #'((0.4 . 0.1) (2.2 . 0.0) (0.0 . 1.3) (-0.3 . 0.2)) Slur e8_( f a g! \once \override Beam.positions = #'(3.0 . 2.9) es f a g) \bar "||" |
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.0 . 0.0) (2.2 . -0.6) (0.6 . 1.2) (0.1 . 0.2)) Slur f8_( g a \once \override Accidental.extra-offset = #'(-0.22 . -0.11) e! \once \override Beam.positions = #'(2.8 . 2.8) f g a \once \override Accidental.extra-offset = #'(-0.22 . -0.11) es) \bar "||" |
  \once \override Beam.positions = #'(2.7 . 2.9) \shape #'((-0.2 . -0.5) (1.9 . -1.1) (1.3 . 1.4) (-0.1 . 0.0)) Slur g8_( e! a f \once \override Beam.positions = #'(2.7 . 2.8) g es a f) \bar "||" |
  \shape #'((-0.5 . -0.2) (-1.8 . 0.7) (-2.0 . 0.1) (0.1 . 0.2)) Slur a8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.11) e! g f a es g f) \bar "||" |
  \once \override Beam.positions = #'(3.2 . 3.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.0 . 0.2) (1.8 . -0.8) (1.5 . 0.8) (0.2 . -0.4)) Slur e!8_( f bes_\tweak extra-offset #'(-0.2 . 0.6) -4 g_\tweak extra-offset #'(0 . -0.2) -3 \once \override Beam.positions = #'(3.2 . 3.3) es f bes_\tweak extra-offset #'(0.1 . 1.8) -4 g) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.88))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.94))
%}
  \euterpes-bars "27.83 48.94 69.83 89.94 110.83" \euterpes-places "8.61 10.67 13.61 16.67 18.55 20.61 22.55 25.67 | 30.22 32.94 35.83 37.67 39.55 42.78 45 46.89 | 52.05 55.11 57.28 59.05 61.22 64.11 66.16 68.05 | 73 75 76.89 79.11 81.05 84 86.05 88.27 | 93.44 95.39 97.22 100.11 103.39 105.38 107.11 109.27"
  \once \override Beam.positions = #'(3.1 . 3.1) \shape #'((0.3 . 0.3) (1.2 . -0.1) (0.7 . 1.3) (0.2 . 0.3)) Slur f8_( g bes \once \override Accidental.extra-offset = #'(-0.33 . 0.00) e! f g bes \once \override Accidental.extra-offset = #'(-0.22 . -0.06) es) \bar "||" |
  \shape #'((-0.1 . -0.5) (0.7 . -0.1) (-2.1 . 0.2) (-0.0 . -0.1)) Slur g8_( e! bes f g \once \override Accidental.extra-offset = #'(-0.33 . -0.11) es bes f) \bar "||" |
  \once \override Beam.positions = #'(3.4 . 2.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.11) \shape #'((-0.2 . -0.5) (0.6 . -0.3) (-0.5 . 0.6) (0.2 . 0.1)) Slur bes8_( \once \override Accidental.extra-offset = #'(-0.33 . 0.00) e! g f \once \override Beam.positions = #'(3.2 . 2.3) bes es g f) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.3 . 0.2) (1.4 . -0.3) (1.1 . 1.5) (-0.2 . 0.0)) Slur es8_( f a g \once \override Beam.positions = #'(2.7 . 2.8) es fis a g) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \once \override Accidental.extra-offset = #'(-0.28 . 0.11) \shape #'((-0.3 . 0.0) (0.5 . -0.3) (1.6 . 1.4) (0.1 . 0.3)) Slur f!8_( g a \once \override Accidental.extra-offset = #'(-0.22 . -0.06) es \once \override Beam.positions = #'(2.9 . 2.9) fis g a es) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.21))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.39))
%}
  \euterpes-bars "27.39 48.28 69.33 90.44 110.83" \euterpes-places "8.5 11.5 13.39 16.39 18.39 20.5 22.61 25.5 | 29.83 32.89 34.78 37.89 39.89 41.67 43.67 46.66 | 51.11 54.05 56.11 59 60.83 62.78 65.5 67.61 | 71.66 74.61 77.5 80.27 82.5 84.33 86.94 88.72 | 93.22 96.05 98.83 100.61 102.39 104.33 107.16 109.16"
  \once \override Beam.positions = #'(2.7 . 2.8) \shape #'((0.0 . -0.1) (0.9 . -0.5) (-0.6 . 0.6) (0.1 . 0.1)) Slur g8_( es a \once \override Accidental.extra-offset = #'(-0.22 . 0.17) f! \once \override Beam.positions = #'(2.9 . 2.9) g es a fis) \bar "||" |
  \once \override Beam.positions = #'(2.3 . 2.1) \shape #'((-0.4 . 0.6) (-0.8 . -0.5) (-0.8 . 0.6) (0.1 . -0.0)) Slur a8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.17) es g \once \override Accidental.extra-offset = #'(-0.28 . 0.06) f! a es g fis) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.9) \shape #'((0.2 . -0.0) (2.0 . -0.0) (2.3 . 1.7) (-0.2 . 0.1)) Slur es8_( \once \override Accidental.extra-offset = #'(-0.22 . 0.11) f! a ges \once \override Beam.positions = #'(2.9 . 3.0) es f as ges) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.1 . 0.0) (0.9 . 0.1) (-0.8 . 0.9) (-0.2 . 0.1)) Slur f8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) ges a! es \once \override Beam.positions = #'(2.8 . 2.8) f ges as es) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((-0.2 . -0.5) (-0.6 . 0.2) (-1.9 . 0.3) (0.1 . 0.1)) Slur ges8_( es a! f \once \override Beam.positions = #'(2.8 . 2.8) ges es as f) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.25))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.54))
%}
  \euterpes-bars "32 58.72 84.66 110.88" \euterpes-places "8.67 12.28 16 18.89 22.22 24.67 27.11 29.72 | 35.39 38.17 41.67 45.55 47.78 51.28 53.61 56.22 | 62.72 66.28 69.22 72.28 75.55 77.89 80.22 82.5 | 88.27 91.61 95 98.83 101.33 103.66 106.16 108.94"
  \shape #'((0.2 . 0.0) (0.1 . -0.3) (2.4 . 1.3) (0.1 . 0.1)) Slur a!8_( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) es \once \override Accidental.extra-offset = #'(-0.33 . -0.06) ges f \once \override Accidental.extra-offset = #'(-0.22 . -0.06) as es ges f) \bar "||" |
  \once \override Beam.positions = #'(2.7 . 2.9) \once \override Accidental.extra-offset = #'(-0.33 . -0.06) \shape #'((0.1 . 0.3) (1.3 . 0.2) (1.4 . 1.2) (0.0 . 0.1)) Slur es8_( f as \once \override Accidental.extra-offset = #'(-0.33 . -0.11) ges \once \override Beam.positions = #'(2.7 . 2.7) es fes as ges) \bar "||" |
  \once \override Beam.positions = #'(2.8 . 2.8) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.2 . 0.0) (1.1 . -0.1) (-1.1 . 0.9) (0.1 . 0.1)) Slur f!8_( ges as es \once \override Beam.positions = #'(2.8 . 2.9) fes ges as es) \bar "||" |
  \once \override Beam.positions = #'(2.0 . 2.1) \shape #'((-0.3 . -0.5) (-0.6 . -0.2) (-3.8 . 0.8) (-1.1 . 0.2)) Slur fis8_\tweak extra-offset #'(0.1 . -0.2) -3_( dis_\tweak extra-offset #'(-0.2 . -0.2) -1 \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis_\tweak extra-offset #'(-0 . -0.2) -4 eis_\tweak extra-offset #'(-0.2 . -0.3) -2 \once \override Beam.positions = #'(2.1 . 2.1) fis dis gis \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e_\tweak extra-offset #'(-0.1 . 0.8) -2) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.16))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.57))
%}
  \euterpes-bars "31.89 57.83 84.33 110.94" \euterpes-places "8.67 11.83 15.72 19.17 21.61 24 26.28 29.67 | 34.72 37.22 40.67 44.55 48.28 50.61 52.94 55.66 | 60.55 64 67.44 70.83 73.55 76.83 79.5 82.16 | 87.22 90.66 94.44 97.83 101 103.22 105.61 108.77"
  \shape #'((-0.3 . 0.1) (-3.1 . -1.3) (2.5 . 0.3) (0.3 . -0.4)) Slur gis8_\tweak extra-offset #'(0 . 1) -4_( dis_\tweak extra-offset #'(-0.1 . 1.2) -1 fis_3 \once \override Accidental.extra-offset = #'(-0.22 . -0.11) eis_2 gis dis fis e_\tweak extra-offset #'(-0.1 . 0.8) -2) \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -2.8) \shape #'((-0.2 . 0.9) (1.1 . 1.0) (1.3 . 0.7) (0.0 . 0.5)) Slur b8^\tweak extra-offset #'(-0 . -1.2) -1^( e'^\tweak extra-offset #'(-0.1 . -0.9) -4 dis' cis' bis^\tweak extra-offset #'(-0.1 . -2.5) -1 e' dis' cis') \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -3.4) \shape #'((0.1 . -0.1) (-1.4 . -1.2) (-2.3 . -0.1) (-1.1 . -0.2)) Slur e'8^( b! cis' dis' \once \override Beam.positions = #'(-3.3 . -3.3) e' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) bis cis' dis') \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.4) \shape #'((-0.1 . -0.1) (1.2 . -0.7) (2.0 . -0.4) (-0.1 . 0.1)) Slur e'8^( cis' dis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b! \once \override Beam.positions = #'(-2.9 . -3.4) e' cis' dis' bis) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.48))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.01))
%}
  \euterpes-bars "31.55 58.55 84.5 111.05" \euterpes-places "8.67 12.22 15.61 18.05 20.39 23.28 26.61 29.17 | 35.33 38 41.55 45.11 47.61 50.33 53.78 56.28 | 61.83 64.39 68.16 71.44 73.94 76.44 79.05 82.33 | 87.72 91.61 95.33 97.61 100.22 102.44 106.33 108.77"
  \once \override Beam.positions = #'(-3.2 . -3.2) \shape #'((-0.1 . -0.1) (-2.2 . -1.2) (-2.8 . -0.1) (-0.0 . -0.1)) Slur cis'8^( \once \override Accidental.extra-offset = #'(-0.22 . 0.06) dis' \once \override Accidental.extra-offset = #'(-0.22 . 0.06) b! e' \once \override Beam.positions = #'(-3.2 . -3.3) cis' dis' bis e') \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -2.8) \once \override Accidental.extra-offset = #'(-0.28 . 0.06) \shape #'((-0.5 . -0.6) (0.9 . -0.4) (2.3 . -0.6) (0.2 . 0.0)) Slur b!8^( e' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) dis' \once \override Accidental.extra-offset = #'(-0.22 . 0.06) cis' \once \override Beam.positions = #'(-3.5 . -2.9) b e' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) d' cis') \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -3.4) \shape #'((-0.3 . -0.2) (-0.6 . -0.8) (-0.5 . -0.4) (-0.7 . -0.1)) Slur e'8^( b cis' dis' \once \override Beam.positions = #'(-3.4 . -3.4) e' b cis' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) d') \bar "||" |
  \once \override Beam.positions = #'(-3.1 . -3.4) \shape #'((-0.2 . 0.1) (1.1 . -0.5) (1.3 . 0.2) (0.1 . 0.2)) Slur e'8^( cis' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) dis' b \once \override Beam.positions = #'(-3.0 . -3.3) e' cis' \once \override Accidental.extra-offset = #'(-0.33 . 0.06) d' b) \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.04))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.48))
%}
  \euterpes-bars "32.21 58.35 84.72 111.3" \euterpes-places "8.25 12.04 14.94 17.33 20.34 24.08 26.75 29.54 | 35.17 37.84 40.85 44.7 47.49 50.1 52.84 56.01 | 61.25 63.59 67.94 70.56 73.29 75.85 79.53 82.26 | 88.17 91.63 94.3 96.87 99.82 103.22 105.95 108.57"
  \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.2 . 0.1) (1.3 . 0.1) (0.1 . -0.9) (-0.1 . -0.3)) Slur cis'8^( dis' b e' \once \override Beam.positions = #'(-3.1 . -3.2) cis' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) d' b e') \bar "||" |
  \shape #'((-0.4 . -0.6) (2.5 . 0.8) (-0.2 . 0.5) (-0.3 . 0.5)) Slur b8^( e' d' cis' b e' d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) c') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -3.2) \shape #'((0.0 . -0.1) (-0.3 . -0.8) (-0.4 . -0.6) (-0.6 . -0.1)) Slur e'8^( b \once \override Accidental.extra-offset = #'(-0.22 . 0.06) cis' d' \once \override Beam.positions = #'(-3.2 . -3.2) e' b \once \override Accidental.extra-offset = #'(-0.22 . -0.06) c' d') \bar "||" |
  \once \override Beam.positions = #'(-2.8 . -3.3) \shape #'((-0.1 . -0.3) (-2.5 . -1.0) (-1.1 . 0.5) (0.4 . 0.1)) Slur e'8^( cis' d' b \once \override Beam.positions = #'(-2.9 . -3.4) e' c' d' b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.27))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.82))
%}
  \euterpes-bars "32.38 58.85 85.33 111.47" \euterpes-places "8.3 11.2 14.16 17 20.84 23.8 26.64 29.71 | 35.39 38.29 40.96 44.59 47.37 50.22 52.78 56.18 | 61.86 64.37 68.11 70.84 73.62 76.19 79.7 82.6 | 88.67 91.96 94.8 97.2 100.21 103.61 106.45 108.96"
  \shape #'((0.5 . 0.2) (0.4 . 0.2) (0.2 . 0.8) (-0.1 . -0.1)) Slur cis'8^( d' b e' \once \override Beam.positions = #'(-3.1 . -3.3) \once \override Accidental.extra-offset = #'(-0.28 . 0.00) c' d' b e') \bar "||" |
  \shape #'((-0.2 . 0.6) (-1.7 . 1.0) (1.6 . 2.3) (0.3 . 0.4)) Slur b8^( f'^\tweak extra-offset #'(-0.1 . -0.4) -4 d'^\tweak extra-offset #'(-0 . -1.5) -3 cis' b f'^\tweak extra-offset #'(-0.1 . -0.7) -4 d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) c') \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.1) \shape #'((0.2 . -0.1) (2.6 . -0.6) (-0.9 . -0.9) (-1.2 . 0.0)) Slur f'8^( b cis' d' \once \override Beam.positions = #'(-3.1 . -3.2) f' b \once \override Accidental.extra-offset = #'(-0.22 . 0.00) c' d') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -3.3) \shape #'((0.2 . -0.2) (-1.4 . -1.3) (-1.0 . 0.8) (0.6 . 0.2)) Slur f'8^( cis' d' b \once \override Beam.positions = #'(-2.9 . -3.4) f' c' d' b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.80))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.47))
%}
  \euterpes-bars "32.05 58.41 84.94 111.13" \euterpes-places "8.19 11.04 13.88 16.94 20.57 23.52 26.36 29.43 | 34.72 37.73 40.8 43.58 46.48 49.32 53.39 56.07 | 61.31 63.98 66.99 70.67 73.46 76.24 79.09 82.6 | 87.45 90.46 94.25 96.92 99.76 102.38 106.01 108.57"
  \once \override Beam.positions = #'(-3.3 . -3.2) \shape #'((0.1 . 0.2) (-1.1 . -0.6) (-1.4 . -0.5) (-0.3 . -0.5)) Slur cis'8^( d' b f' \once \override Beam.positions = #'(-3.2 . -3.2) c' d' b f') \bar "||" |
  \shape #'((0.1 . -0.1) (-2.8 . -1.1) (-1.1 . 0.5) (0.3 . -0.4)) Slur b8^( e' d' c' \once \override Beam.positions = #'(-3.3 . -3.0) b e' dis' c') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -3.3) \shape #'((0.0 . -0.1) (-0.2 . -1.1) (-0.5 . -0.8) (-0.7 . -0.0)) Slur e'8^( b c' \once \override Accidental.extra-offset = #'(-0.33 . -0.11) d'! \once \override Beam.positions = #'(-3.1 . -3.2) e' b c' \once \override Accidental.extra-offset = #'(-0.22 . -0.11) dis') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -3.4) \shape #'((0.1 . -0.0) (-1.4 . -0.9) (0.2 . 0.5) (0.3 . -0.1)) Slur e'8^( c' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'! b \once \override Beam.positions = #'(-3.0 . -3.4) e' c' dis' b) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.67))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "32.33 59.08 85.05 111.13" \euterpes-places "8.08 11.87 14.66 17.67 20.01 23.97 26.64 29.59 | 35.22 38.23 41.86 44.53 48.27 51.16 53.78 56.57 | 61.75 65.21 67.77 70.61 73.4 77.02 79.48 82.43 | 88.06 90.57 93.41 96.87 99.82 102.55 105.17 108.74"
  \once \override Beam.positions = #'(-3.3 . -3.2) \shape #'((0.0 . 0.0) (0.0 . -0.6) (-1.4 . -0.7) (-0.1 . -0.3)) Slur c'8^( d'! b e' \once \override Beam.positions = #'(-3.2 . -3.3) c' dis' b e') \bar "||" |
  \shape #'((-0.0 . -0.7) (-0.2 . -0.8) (-1.4 . 0.1) (0.0 . -0.1)) Slur b8^( e' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) d'! c' bes e' d' c') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -3.3) \shape #'((-0.2 . -0.3) (1.0 . -0.5) (-0.0 . -0.6) (-0.1 . -0.6)) Slur e'8^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) b! c' d' \once \override Beam.positions = #'(-3.3 . -3.2) e' bes c' d') \bar "||" |
  \once \override Beam.positions = #'(-2.8 . -3.4) \shape #'((0.1 . -0.2) (-1.5 . -1.2) (-1.3 . 0.3) (0.2 . 0.2)) Slur e'8^( c' d' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b! \once \override Beam.positions = #'(-3.1 . -3.3) e' c' d' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.32))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.44))
%}
  \euterpes-bars "31.99 58.19 84.49 111.02" \euterpes-places "8.08 10.92 14.88 17.44 19.9 22.91 26.53 29.48 | 35.45 38.18 41.02 43.64 47.37 50.1 52.84 55.73 | 60.86 64.65 67.44 70.17 72.9 76.75 79.53 82.26 | 87.95 90.79 93.63 96.87 99.76 102.38 105.06 108.51"
  \once \override Beam.positions = #'(-3.3 . -3.2) \shape #'((0.0 . -0.1) (0.1 . -0.5) (-1.1 . -0.4) (0.2 . -0.1)) Slur c'8^( d' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) b! e' \once \override Beam.positions = #'(-3.1 . -3.3) c' d' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes e') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.5 . 0.8) (-0.7 . 1.3) (0.4 . 2.0) (0.5 . 1.1)) Slur b!8^( f'^\tweak extra-offset #'(-0.1 . -0.6) -4 d'^\tweak extra-offset #'(-0.1 . -1.3) -3 c' bes f'^\tweak extra-offset #'(-0 . -0.5) -4 d' c') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -3.3) \shape #'((-0.2 . -0.3) (1.0 . -0.5) (-0.7 . -0.8) (-0.8 . 0.0)) Slur f'8^( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b! c' d' \once \override Beam.positions = #'(-3.2 . -3.2) f' bes c' d') \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.3) \shape #'((-0.4 . -0.4) (-0.7 . -1.0) (-1.6 . 0.5) (-0.1 . -0.1)) Slur f'8^( c' d' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) b! \once \override Beam.positions = #'(-2.9 . -3.4) f' c' d' bes) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.76))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.68))
%}
  \euterpes-bars "32.05 58.07 84.44 111.13" \euterpes-places "8.14 10.98 14.66 17.17 19.95 22.8 26.53 29.32 | 36 38.68 41.35 43.97 46.59 49.44 52.06 55.73 | 61.03 64.71 68.22 70.61 73.12 75.85 79.48 82.1 | 87.5 90.96 93.8 97.2 100.04 103.66 106.17 108.74"
  \once \override Beam.positions = #'(-3.2 . -3.1) \shape #'((0.0 . -0.0) (-2.7 . -1.4) (-3.0 . -0.2) (-0.1 . -0.3)) Slur c'8^( d' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) b! f' \once \override Beam.positions = #'(-3.1 . -3.2) c' d' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) bes f') \bar "||" |
  \shape #'((0.5 . -0.1) (1.5 . -0.5) (0.4 . 0.2) (0.2 . 0.5)) Slur bes8^( e' d' c' bes e' d' cis') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -3.3) \shape #'((0.1 . -0.1) (1.3 . -0.6) (-0.3 . -0.1) (-0.5 . -0.1)) Slur e'8^( bes \once \override Accidental.extra-offset = #'(-0.33 . 0.00) c'! d' \once \override Beam.positions = #'(-3.3 . -3.1) e' bes \once \override Accidental.extra-offset = #'(-0.22 . 0.06) cis' d') \bar "||" |
  \once \override Beam.positions = #'(-3.0 . -3.5) \shape #'((-0.2 . -0.1) (-0.4 . -0.9) (-1.6 . 0.7) (-0.1 . -0.1)) Slur e'8^( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) c'! d' bes \once \override Beam.positions = #'(-3.0 . -3.4) e' cis' d' bes) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.84))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.55))
%}
  \euterpes-bars "30.88 58.02 84.94 111.19" \euterpes-places "8.19 10.59 14.1 16.61 20.12 22.91 25.3 28.15 | 34.11 36.84 40.52 43.97 46.65 50.27 52.95 55.62 | 61.47 65.04 67.88 71.51 75.02 77.41 80.03 82.71 | 88.39 90.9 94.13 97.59 101.27 103.83 106.45 109.07"
  \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Accidental.extra-offset = #'(-0.22 . 0.00) \shape #'((-0.2 . -0.0) (-0.2 . -0.2) (1.7 . -0.5) (0.2 . -0.4)) Slur c'!8^( d' bes e' \once \override Beam.positions = #'(-3.2 . -3.3) cis' d' bes e') \bar "||" |
  \once \override Beam.positions = #'(-3.4 . -2.9) \shape #'((-0.5 . -0.5) (-0.6 . -1.0) (-1.9 . 1.3) (-0.4 . 0.5)) Slur bes8^( e' des' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) c'! bes \once \override Accidental.extra-offset = #'(-0.22 . 0.00) es' des' c') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Accidental.extra-offset = #'(-0.22 . -0.06) \shape #'((-0.1 . -0.2) (3.0 . -0.2) (0.0 . -0.7) (-0.1 . -0.3)) Slur e'!8^( bes c' des' \once \override Beam.positions = #'(-3.3 . -3.2) es' bes c' des') \bar "||" |
  \once \override Beam.positions = #'(-2.9 . -3.4) \once \override Accidental.extra-offset = #'(-0.28 . -0.11) \shape #'((-0.2 . -0.1) (-1.8 . -1.3) (-3.2 . 1.1) (-0.0 . 0.1)) Slur e'!8^( c' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) des' bes \once \override Beam.positions = #'(-3.0 . -3.5) es' c' des' bes) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.49))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.99))
%}
  \euterpes-bars "31.99 57.24 84.72 111.13" \euterpes-places "8.14 11.48 15.05 18.78 21.57 24.08 26.19 29.76 | 35.22 38.51 42.02 44.48 46.82 49.27 51.78 55.06 | 60.92 64.21 67.77 71.28 73.79 76.36 79.81 82.37 | 87.56 90.73 94.25 97.59 100.27 103.44 106.01 108.51"
  \once \override Beam.positions = #'(-3.4 . -3.2) \shape #'((-0.1 . 0.3) (-0.0 . -0.6) (-1.2 . -0.3) (0.2 . -0.4)) Slur c'8^( \once \override Accidental.extra-offset = #'(-0.22 . -0.06) des' \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes \once \override Accidental.extra-offset = #'(-0.22 . 0.00) e'! \once \override Beam.positions = #'(-3.3 . -3.3) c' des' bes es') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.33 . -0.11) \shape #'((-0.2 . 0.7) (-0.4 . -0.1) (-0.0 . -0.4) (-0.3 . 0.0)) Slur bes8^( es' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) des' c' \once \override Beam.positions = #'(-3.4 . -2.7) bes es' des' ces') \bar "||" |
  \once \override Beam.positions = #'(-3.2 . -3.2) \once \override Accidental.extra-offset = #'(-0.33 . 0.00) \shape #'((0.2 . -0.0) (1.3 . -1.1) (-2.4 . -1.1) (-1.3 . -0.0)) Slur es'8^( \once \override Accidental.extra-offset = #'(-0.28 . -0.11) bes c'! \once \override Accidental.extra-offset = #'(-0.28 . -0.06) des' \once \override Beam.positions = #'(-3.4 . -3.3) es' bes ces' des') \bar "||" |
  \once \override Beam.positions = #'(-3.3 . -4.1) \shape #'((0.7 . 0.7) (3.4 . 0.7) (2.5 . -0.5) (0.4 . -0.4)) Slur dis'8^\tweak extra-offset #'(-0.1 . -0.4) -4^( bis^\tweak extra-offset #'(0 . -2.2) -2 \once \override Accidental.extra-offset = #'(-0.28 . -0.11) cis'^\tweak extra-offset #'(0.1 . -1.5) -3 ais^\tweak extra-offset #'(-0.2 . -2.5) -1 \once \override Beam.positions = #'(-3.3 . -3.8) dis' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) b^\tweak extra-offset #'(0 . -1.9) -2 cis' ais) \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.81))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.10))
%}
  \euterpes-bars "32.49 58.85 84.94 111.36" \euterpes-places "8.42 11.7 15.66 19.06 22.74 25.36 27.92 30.37 | 35.73 39.13 43.25 46.04 49.49 52.11 54.56 56.85 | 62.25 64.82 68.39 71.79 74.4 76.75 79.31 82.71 | 87.89 91.51 95.14 98.65 101.1 103.61 106.06 109.35"
  \once \override Beam.positions = #'(-3.7 . -3.7) \shape #'((-0.2 . 1.8) (1.4 . 1.3) (1.1 . -0.4) (-0.4 . -0.0)) Slur bis8^\tweak extra-offset #'(-0.2 . -1.4) -2^( cis'^\tweak extra-offset #'(-0 . -0.6) -3 \once \override Accidental.extra-offset = #'(-0.28 . -0.06) ais^\tweak extra-offset #'(-0.2 . -2.2) -1 dis'^\tweak extra-offset #'(-0.1 . -1.5) -4 \once \override Beam.positions = #'(-3.6 . -3.7) b^\tweak extra-offset #'(-0 . -2.3) -2 cis' ais dis') \bar "||" |
  \shape #'((-0.3 . 0.7) (-2.4 . -0.5) (0.4 . 0.5) (0.2 . 0.0)) Slur fis'8^\tweak extra-offset #'(0.1 . -1) -1^( ais' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) gis' b' f'^\tweak extra-offset #'(-0 . 0.2) -1 ais' gis' b') \bar "||" |
  \shape #'((-0.4 . -0.2) (0.8 . -0.3) (0.0 . 0.6) (0.0 . 0.0)) Slur gis'8^( b' \once \override Accidental.extra-offset = #'(-0.28 . 0.22) ais' fis' gis' b' ais' fisis') \bar "||" |
  \shape #'((0.1 . 0.0) (-1.5 . -0.9) (-1.7 . 0.3) (-0.2 . -0.1)) Slur b'8^( ais' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) gis' fis' \once \override Beam.positions = #'(-0.2 . -1.2) b' ais' gis' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) fisis') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.76))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.85))
%}
  \euterpes-bars "32.88 59.47 85.16 111.24" \euterpes-places "8.25 11.87 15.61 19.17 22.07 24.47 28.26 30.71 | 36.28 39.74 43.31 46.15 48.6 52.17 54.67 57.29 | 62.59 64.93 68.27 71.45 74.18 76.86 80.26 82.93 | 87.89 91.24 95.08 98.43 100.77 103.89 106.28 108.74"
  \once \override Beam.positions = #'(-1.1 . -1.0) \shape #'((-0.1 . -0.1) (0.0 . -0.9) (2.3 . -0.3) (1.1 . -1.1)) Slur b'8^( gis' fis' ais' b' gis' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fisis' ais') \bar "||" |
  \shape #'((-0.1 . -0.0) (-0.1 . -0.2) (0.4 . -0.2) (0.2 . 0.1)) Slur fis'8^( \once \override Accidental.extra-offset = #'(-0.22 . 0.00) ais' gis' b' fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) a' gis' b') \bar "||" |
  \shape #'((-0.3 . -0.2) (-0.6 . -0.4) (0.0 . 0.7) (0.0 . 0.1)) Slur gis'8^( b' ais' fis' gis' b' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) a' fis') \bar "||" |
  \shape #'((0.1 . 0.0) (-2.4 . -0.9) (-1.5 . 0.8) (-0.1 . -0.2)) Slur b'8^( ais' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fis' \once \override Beam.positions = #'(-0.2 . -1.1) b' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) a' gis' fis') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.79))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.67))
%}
  \euterpes-bars "32.27 58.63 84.88 111.41" \euterpes-places "8.36 11.76 15.44 18.73 21.57 24.08 26.36 29.76 | 35.95 38.9 42.8 45.37 47.93 50.49 54.17 56.79 | 62.48 65.04 67.72 71.12 74.85 77.25 79.76 82.43 | 88.12 90.57 94.47 97.87 100.54 103.05 106.84 109.29"
  \once \override Beam.positions = #'(-1.1 . -1.1) \shape #'((0.1 . -0.1) (-0.0 . -0.6) (0.2 . -0.4) (0.1 . -0.2)) Slur b'8^( gis' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) fis' ais' \once \override Beam.positions = #'(-1.1 . -1.1) b' gis' fis' \once \override Accidental.extra-offset = #'(-0.33 . 0.06) a') \bar "||" |
  \shape #'((-0.2 . 0.1) (1.3 . 0.2) (1.3 . -0.6) (-0.3 . -0.2)) Slur fis'8^( a' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) gis' b' fis' a' g' b') \bar "||" |
  \shape #'((-0.3 . -0.2) (-1.8 . -0.9) (-1.3 . 1.6) (0.1 . 0.3)) Slur gis'8^( b' a' fis' \once \override Accidental.extra-offset = #'(-0.33 . -0.06) g' b' a' fis') \bar "||" |
  \shape #'((-0.2 . -0.1) (1.0 . -0.6) (-0.3 . -0.3) (-0.2 . -0.1)) Slur b'8^( a' gis' \once \override Accidental.extra-offset = #'(-0.22 . 0.00) fis' \once \override Beam.positions = #'(-0.4 . -1.2) b' a' \once \override Accidental.extra-offset = #'(-0.33 . 0.00) g' fis') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.69))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.36))
%}
  \euterpes-bars "32.16 58.58 84.83 111.47" \euterpes-places "8.19 11.54 15.33 18.17 20.79 24.3 26.98 29.59 | 35.95 38.73 42.86 45.37 47.88 50.38 54.23 56.57 | 62.37 65.04 67.49 71 74.57 77.08 79.7 82.43 | 87.95 90.68 94.47 97.87 100.49 103.11 106.79 109.29"
  \once \override Beam.positions = #'(-1.1 . -1.1) \shape #'((-0.2 . -0.3) (-0.4 . -0.5) (-0.4 . -0.6) (-0.5 . -0.3)) Slur b'8^( gis' fis' a' \once \override Beam.positions = #'(-1.1 . -1.2) b' g' fis' a') \bar "||" |
  \shape #'((-0.2 . 0.4) (1.3 . 1.6) (0.3 . 0.8) (-0.1 . 0.1)) Slur fis'8^( a' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) gis' c''^\tweak extra-offset #'(0 . -1.1) -4 fis' a' g' c''^\tweak extra-offset #'(-0 . -0.5) -4) \bar "||" |
  \shape #'((-0.4 . -0.7) (-1.9 . -1.2) (-1.4 . 1.2) (0.0 . -0.4)) Slur gis'8^( c'' a' \once \override Accidental.extra-offset = #'(-0.22 . -0.06) fis' g' c'' a' fis') \bar "||" |
  \shape #'((-0.2 . -0.3) (-0.5 . -1.1) (-1.7 . 0.4) (-0.1 . -0.0)) Slur c''8^( a' \once \override Accidental.extra-offset = #'(-0.28 . 0.17) gis' fis' c'' a' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g' fis') \bar "||" |
% facsimile only: begin
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.89))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.41))
%}
  \euterpes-bars "32.35 58.96 85.57 111.56" \euterpes-places "7.54 11.08 15.02 17.55 20.08 24.08 27 29.99 | 35.44 37.98 40.62 44.28 47.43 50.35 54.01 56.54 | 61.77 65.43 68.19 71.79 74.38 78.15 80.62 83.21 | 88.38 91.14 94.57 97.72 100.48 103.29 105.77 109.31"
  \shape #'((0.2 . -0.1) (-1.3 . -1.2) (-1.9 . 0.4) (-0.4 . -0.3)) Slur c''8^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) gis' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) fis' a' \once \override Beam.positions = #'(-1.1 . -1.1) c'' \once \override Accidental.extra-offset = #'(-0.28 . -0.06) g' fis' a') \bar "||" |
  \shape #'((0.1 . -0.2) (-2.8 . -1.2) (-1.4 . 2.1) (0.0 . -0.3)) Slur g'8^( b' a' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis' g' b' ais' fis') \bar "||" |
  \shape #'((0.1 . 0.2) (-0.2 . -0.7) (-1.9 . 0.9) (-0.4 . 0.0)) Slur b'8^( \once \override Accidental.extra-offset = #'(-0.39 . 0.11) a'! g' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) fis' b' \once \override Accidental.extra-offset = #'(-0.34 . 0.06) ais' g' fis') \bar "||" |
  \once \override Beam.positions = #'(-1.1 . -1.0) \shape #'((0.2 . 0.1) (-1.3 . -0.8) (0.2 . 0.1) (0.1 . 0.3)) Slur b'8^( g' fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) a'! b' g' fis' \once \override Accidental.extra-offset = #'(-0.28 . 0.06) ais') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.45))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.77))
%}
  \euterpes-bars "31.39 58.12 85.46 111.68" \euterpes-places "7.65 10.13 13.39 17.44 20.31 22.73 25.37 28.97 | 34.6 37.36 39.94 43.71 46.41 49.28 52.1 55.98 | 61.49 64.19 68.07 70.49 73.19 76.18 80.11 82.93 | 88.61 91.2 94.01 97.61 100.42 103.18 105.94 109.26"
  \shape #'((0.2 . -0.1) (-0.1 . -0.2) (-1.6 . 1.9) (-0.2 . 0.1)) Slur g'8^( b' \once \override Accidental.extra-offset = #'(-0.28 . 0.17) a'! \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis' g' b' a' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f') \bar "||" |
  \shape #'((0.1 . 0.1) (1.3 . -0.4) (-0.2 . 0.1) (-0.2 . 0.4)) Slur b'8^( a' g' fis' \once \override Beam.positions = #'(-0.1 . -1.2) b' a' g' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f') \bar "||" |
  \once \override Beam.positions = #'(-1.0 . -1.2) \shape #'((0.1 . -0.1) (-2.3 . -1.4) (-1.8 . 1.1) (-0.4 . -0.1)) Slur b'8^( g' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) fis' a' \once \override Beam.positions = #'(-1.1 . -1.1) b' g' \once \override Accidental.extra-offset = #'(-0.28 . 0.11) f' a') \bar "||" |
  \shape #'((-0.3 . 0.5) (-3.2 . 0.5) (0.2 . 3.0) (0.2 . -0.1)) Slur g'8^( c''^\tweak extra-offset #'(-0 . -0.8) -4 a'^\tweak extra-offset #'(0.1 . 0.2) -3 fis' g' c''^\tweak extra-offset #'(0 . -0.9) -4 a' \once \override Accidental.extra-offset = #'(-0.34 . 0.00) f') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.37))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.48))
%}
  \euterpes-bars "32.01 58.79 84.5 111.56" \euterpes-places "7.65 10.41 13.11 17.27 20.31 23.29 26.1 29.54 | 34.66 37.36 41.24 43.88 46.92 49.62 53.33 56.03 | 61.66 64.42 67.34 69.93 73.93 76.79 79.38 82.03 | 87.43 90.3 94.07 96.88 99.41 102.34 106.27 108.98"
  \shape #'((0.2 . -0.3) (-1.4 . -1.0) (-1.3 . 0.9) (0.5 . 0.7)) Slur c''8^( a' g' fis' c'' a' g' \once \override Accidental.extra-offset = #'(-0.28 . 0.00) f') \bar "||" |
  \shape #'((0.1 . -0.0) (1.3 . -0.4) (-0.1 . -0.6) (-0.1 . -0.1)) Slur c''8^( g' fis' a' c'' g' f' a') \bar "||" |
  \shape #'((-0.1 . 0.2) (-1.5 . -0.4) (-1.1 . 1.8) (0.2 . 0.1)) Slur g'8^( b' a' f' gis' b' a' f') \bar "||" |
  \shape #'((0.2 . -0.2) (3.0 . 0.2) (1.1 . -0.6) (-0.1 . 0.1)) Slur b'8^( a' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g'! f' \once \override Beam.positions = #'(-0.2 . -1.2) b' a' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) gis' f') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.93))
% facsimile only: end
%{ optimized only:
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.00))
%}
  \euterpes-bars "32.35 59.41 85.46 111.28" \euterpes-places "7.37 11.08 14.01 16.77 19.69 23.69 26.67 29.65 | 35.61 38.14 42.14 44.67 47.6 51.14 53.95 56.94 | 62.67 66.05 68.52 71.34 75.22 77.92 80.4 83.26 | 88.55 91.2 93.9 97.27 100.93 103.52 106.27 109.09"
  \shape #'((0.0 . -0.1) (-0.1 . -0.2) (-1.6 . 0.2) (0.0 . -0.3)) Slur b'8^( \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! f' a' b' \once \override Accidental.extra-offset = #'(-0.23 . 0.00) gis' f' a') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.23 . 0.00) \shape #'((-0.1 . -0.3) (-1.5 . -0.7) (-1.1 . 2.1) (0.5 . -0.1)) Slur g'!8^( b' \once \override Accidental.extra-offset = #'(-0.23 . -0.11) as' f' g' \once \override Accidental.extra-offset = #'(-0.11 . 0.23) bes' as' f') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.28 . 0.23) \shape #'((-0.1 . 0.0) (-2.5 . -1.0) (-1.5 . 2.1) (-0.1 . 0.2)) Slur b'!8^( as' g' f' \once \override Accidental.extra-offset = #'(-0.17 . 0.28) bes' as' g' f') \bar "||" |
  \once \override Beam.positions = #'(-1.1 . -1.1) \once \override Accidental.extra-offset = #'(-0.28 . 0.28) \shape #'((-0.0 . -0.1) (-0.2 . 0.2) (2.2 . -0.6) (0.0 . -0.2)) Slur b'!8^( g' f' \once \override Accidental.extra-offset = #'(-0.23 . -0.06) as' bes' g' f' as') \bar "||" |
% facsimile only: begin
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.65))
% facsimile only: end
%{ optimized only:
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.72))
%}
  \euterpes-bars "30.04 55.7 80.11 104.31 111.06" \euterpes-places "7.6 10.91 14.46 16.71 20.14 22.79 25.26 27.96 | 33.25 36.74 40.17 42.48 44.78 47.15 50.69 53.22 | 58.62 62.05 64.59 67.96 70.44 73.87 75.89 78.48 | 82.98 85.91 88.16 91.31 93.62 97.27 99.36 102.51 | 108.3"
  \shape #'((0.0 . 1.0) (-1.4 . 1.0) (0.5 . 1.2) (0.4 . 0.3)) Slur g'8^( \once \override Accidental.extra-offset = #'(-0.06 . 0.34) bes' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) as' f' ges' bes' as' f') \bar "||" |
  \once \override Beam.positions = #'(-0.1 . -1.1) \once \override Accidental.extra-offset = #'(-0.34 . 0.17) \shape #'((0.1 . 0.2) (-0.3 . -0.5) (0.1 . 0.3) (0.1 . -0.1)) Slur bes'8^( \once \override Accidental.extra-offset = #'(-0.23 . 0.17) as' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) g'! f' \once \override Beam.positions = #'(-0.0 . -1.2) bes' as' \once \override Accidental.extra-offset = #'(-0.23 . 0.06) ges' f') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.17 . 0.23) \shape #'((-0.1 . 0.1) (2.6 . -0.1) (-0.1 . -0.4) (-0.3 . -0.2)) Slur bes'8^( g'! f' as' bes' ges' f' as') \bar "||" |
  \shape #'((0.1 . 0.0) (-0.2 . -0.7) (0.4 . -0.3) (0.2 . 0.2)) Slur bes'8^( \once \override Accidental.extra-offset = #'(-0.23 . 0.00) g'! f' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) as' bes' ges' f' \once \override Accidental.extra-offset = #'(-0.23 . 0.11) a') \bar "||" |
  \once \override Accidental.extra-offset = #'(-0.34 . 0.17) bes'1 \bar "|." |
  }
  \layout { indent = 0.00\mm short-indent = 0.00\mm line-width = 200.48\mm \context { \Score \omit BarNumber } }
}
