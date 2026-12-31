\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 1, pages 2 and 3 of the print.
% The \euterpes-… commands put the bar lines and the notes where the print has them.

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

#(set-global-staff-size 21.08)

\paper {
  first-page-number = 2
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-1.02 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-1.88 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.68 \fill-line { \concat { \hspace #0.01 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #1.82 \fill-line { \concat { \hspace #7.87 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-0.13 \bold \fontsize #-5.5 "Druck von Breitkopf & Härtel in Leipzig." } \concat { \hspace #1.79 \bold \fontsize #-3.2 "U. E. 143." } "" }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 5.78\mm
  bottom-margin = 11.84\mm
  left-margin = 14.44\mm
  right-margin = 16.92\mm
  indent = 10.50\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #7.6
}

\header {
  title = \markup \raise #-7.2 \normal-weight \fontsize #3.6 "ETUDES DE MÉCANISME."
  composer = \markup \raise #-17.76 \override #'(baseline-skip . 2.51) \center-column { \bold \fontsize #-1.3 "C. Czerny, Op. 849." \bold \fontsize #-1.7 "(1791–1857.)" }
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "1." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(-0.74 . 0.81) \tempo \markup \concat { \bold "Allegro." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {2} #1 \fontsize #-1 " = 100.)" } } \once \override Score.TimeSignature.space-alist.first-note = #'(fixed-space . 6) \autoBreaksOff \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.50) (Y-offset . 25.31) (alignment-distances . (9.55))) \euterpes-bars "36.98 67.61 98.75" \euterpes-places "10 12.2 14.5 16.6 19.01 21.41 23.5 26 28.21 30.51 32.71 35.01 | 38.9 41.41 43.81 45.91 48.71 51.01 53.3 55.81 58.21 60.61 63.01 65.51 | 69.21 71.51 74.01 76.41 78.81 81.41 83.9 86.5 88.8 91.4 94 96.5" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override DynamicLineSpanner.Y-offset = #-4.57 \once \override Slur.height-limit = #5.1 \override Fingering.avoid-slur = #'inside \once \override Beam.positions = #'(-2.60 . -2.70) \shape #'(((0.89 . -1.47) (5.66 . -2.65) (-8.67 . 0.80) (0.31 . -0.61)) ((0.04 . -0.00) (1.15 . -1.51) (-6.39 . 1.14) (0.02 . -0.40)) ((-0.03 . 0.91) (1.48 . -0.90) (3.98 . -2.98) (-0.20 . -2.52))) Slur g'8-5(-\tweak extra-offset #'(-1.1 . 0) \p c'-\tweak extra-offset #'(0 . -1.1) -1 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.71) e'-3 d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.50 . -2.70) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.91) e' d' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.70) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.91) e' d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.70) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -3.11) e' d' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -2.11) g'-5 d'-2 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.09 . -2.31) f'-4 e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.21) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.51) f' e' d' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.50) (Y-offset . 50.20) (alignment-distances . (9.76))) \euterpes-bars "37.31 70.4 104.43" \euterpes-places "6.195 8.789 11.38 14.08 16.67 19.26 21.95 24.54 27.24 29.83 32.42 34.93 | 39.12 41.81 44.41 47 49.69 52.19 54.88 57.38 60.17 62.76 65.55 67.94 | 72.24 74.94 77.63 80.22 82.91 85.6 88.3 90.99 93.48 96.08 98.57 101.4" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.21 . -2.21) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.31) f' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.21 . -2.21) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.19 . -2.41) f' e' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.80 . -1.90) g'-5 e'-3 f'-4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.69 . -2.01) g' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.90 . -1.90) g' e' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.69 . -2.11) g' f' e' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -2.01) f'-4 d'-\tweak extra-offset #'(0 . -0.343) -2 e'-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.41) f' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.11) f' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.31) f' e' d' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.50) (Y-offset . 76.10) (alignment-distances . (9.47))) \euterpes-bars "37.1 69.75 104.43" \euterpes-places "6.19 8.803 11.3 13.89 16.68 19.08 21.68 24.17 26.97 29.56 32.16 34.75 | 38.75 41.44 44.14 46.64 49.23 51.83 54.42 57.02 59.72 62.41 64.91 67.5 | 71.21 74.8 77.39 80.09 82.78 85.48 88.07 91.66 94.45 96.95 99.46 102.2" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.70) e'-3 c'-1 d'-2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.81) e' d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.70) e' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -3.11) e' d' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override DynamicLineSpanner.Y-offset = #-4.43 \once \override Hairpin.shorten-pair = #'(0.6 . -1.4) \once \override Hairpin.height = #0.75 d'-2\< e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.21) e' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.10 . -2.01) d' f'-4 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -1.69) d' e'\! f' } |
          \voiceOne \once \override DynamicLineSpanner.Y-offset = #-4.74 \shape #'(((0.11 . -1.19) (3.63 . -0.54) (-4.87 . -0.14) (-0.04 . -2.20)) ((0.03 . -0.70) (-2.42 . -0.08) (0.12 . 1.30) (-0.02 . -2.24)) ((-0.03 . 0.73) (2.65 . 2.13) (-3.63 . 3.22) (-0.20 . -0.50))) Slur g'2-\tweak extra-offset #'(0 . 1.9) -5)(\f g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.50) (Y-offset . 99.06) (alignment-distances . (9.28))) \euterpes-bars "37.7 71.18 104.43" \euterpes-places "6.083 9.867 12.26 14.75 17.33 19.82 22.31 25.89 28.28 30.77 33.26 35.85 | 39.54 43.13 45.62 48.1 50.69 52.98 55.56 59.05 61.64 63.93 66.42 68.91 | 73.09 76.48 78.77 81.45 83.94 86.33 88.82 92.5 94.79 97.38 99.87 102.3" g' g' |
          \revert Fingering.avoid-slur g'-\tweak extra-offset #'(0 . 0.824) -5 g' |
          g' g' |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.50) (Y-offset . 124.30) (alignment-distances . (10.43))) \euterpes-bars "31.1 57.45 83.25 102.97" \euterpes-places "6.281 8.284 10.38 12.56 14.47 16.66 18.84 20.85 22.85 25.13 27.31 29.22 | 32.74 34.83 36.92 39.01 41.2 43.29 45.38 47.47 49.47 51.56 53.65 55.83 | 59.17 61.23 63.29 65.35 67.32 69.38 71.44 73.5 75.56 77.62 79.5 81.56 | 85.23 87.22 89.2 91.19 93.36 95.35 97.34 100.8" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.39 . -1.30) e'8-\tweak extra-offset #'(-0.069 . -1.373) -3 g'-\tweak extra-offset #'(0.069 . -0.618) -5 f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -1.19) e' f' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' g' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' f' g' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.30 . -1.81) d'-2 f'-4 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.21 . -1.79) d' e' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.20 . -2.01) d' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.31 . -1.69) d' e' f' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.69 . -2.30) c'8-\tweak extra-offset #'(0.069 . -1.098) -1 e'-3 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-2 e'-3 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.51) f'-4 e' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.91 . -1.99) c'-\tweak extra-offset #'(-0.206 . -1.03) -1 g'-\tweak extra-offset #'(0 . -0.618) -5 e'-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.81 . -1.99) c' g' e' } c'4)-\tweak extra-offset #'(0 . 0) -. r |
          } \pageBreak \repeat volta 2 { \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.49) (Y-offset . 3.03) (alignment-distances . (11.46))) \euterpes-bars "39.73 71.63 104.4" \euterpes-places "8.21 11.79 14.38 16.87 19.56 22.24 24.62 27.21 29.8 32.19 34.87 37.36 | 41.75 45.15 47.74 49.93 52.36 54.76 57.16 59.76 62.16 64.47 66.87 69.37 | 73.48 77.08 79.37 81.76 84.36 87.05 89.54 92.14 94.63 97.13 99.72 102.3" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override DynamicLineSpanner.Y-offset = #-5.06 \once \override Slur.height-limit = #4.4 \override Fingering.avoid-slur = #'inside \once \override Beam.positions = #'(3.90 . 3.70) \shape #'(((0.40 . -1.20) (-3.23 . -2.19) (1.54 . 0.04) (-0.01 . -0.54)) ((0.01 . -0.77) (-2.94 . -1.39) (-5.35 . 1.66) (0.40 . -0.83)) ((-0.06 . 0.10) (0.41 . 0.33) (-1.12 . -0.09) (-0.66 . -2.33))) Slur g8-\tweak extra-offset #'(0.069 . -0.481) -1(-\tweak extra-offset #'(-0.88 . 0) \f_\tweak extra-offset #'(0.78 . 4.71) _\markup { \italic "ten." } d'-4 \once \override PhrasingSlur.height-limit = #0.5 c'-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.01 . 4.00) b-\tweak extra-offset #'(0.069 . -0.343) -2 c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.41 . 4.10) b c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.31 . 4.10) b c' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.10 . 4.10) g d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.41 . 4.10) b c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.51 . 4.20) b c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.41 . 4.10) b c' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.11 . 4.11) g-1 e'-4 d'-\tweak extra-offset #'(0.343 . -0.069) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.89 . 4.31) c'-\tweak extra-offset #'(0.137 . -0.343) -2 d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.99 . 4.41) c' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.99 . 4.51) c' d' e' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.49) (Y-offset . 31.18) (alignment-distances . (10.78))) \euterpes-bars "36.83 70.54 104.4" \euterpes-places "6.045 9.734 12.44 14.63 17.34 19.84 22.25 24.76 27.36 29.76 32.27 34.88 | 38.58 42.37 44.87 47.16 49.86 52.36 54.76 58.35 60.95 63.24 65.85 68.34 | 72.53 76.35 78.76 81.07 83.59 86.21 88.62 92.23 94.65 97.26 99.77 102.3" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.31 . 4.31) g e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.19 . 4.91) c' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.09 . 4.71) c' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.89 . 4.51) c' d' e' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.70 . 4.70) g-\tweak extra-offset #'(-0.069 . -0.343) -1 f'-5 e'-4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.51 . 5.40) d'-\tweak extra-offset #'(0.069 . -0.412) -3 e' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.80 . 4.80) g f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.51 . 5.20) d' e' f' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.51 . 4.51) g-\tweak extra-offset #'(-0.137 . -0.412) -1 e'-\tweak extra-offset #'(0 . -0.049) -4 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.09 . 4.71) c' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.31 . 4.31) g e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.99 . 4.51) c' d' e' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.49) (Y-offset . 61.57) (alignment-distances . (10.68))) \euterpes-bars "38.36 72.25 104.3" \euterpes-places "6.014 9.917 12.42 14.8 17.42 19.83 22.43 26.13 28.73 31.34 33.74 36.34 | 40.29 43.81 46.42 48.93 51.54 54.07 56.67 60 62.62 65.13 67.46 70.17 | 74.47 76.98 79.58 81.87 84.48 87.08 89.49 92.1 94.6 97.19 99.7 102.2" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.59 . 3.60) g-\tweak extra-offset #'(0.069 . -0.343) -1 b-2 c'-\tweak extra-offset #'(0.069 . -0.049) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.90 . 2.91) d'-4 c' b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.49 . 3.30) g_\tweak extra-offset #'(0 . 1) _\markup { \italic "dim." } b c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.00 . 2.81) d' c' b } |
          \voiceTwo \voiceOne \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.99 . 4.00) g8-\tweak extra-offset #'(-0.206 . -0.412) -1 c'-2 d'-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.51 . 3.49) e' d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.01 . 4.29) g-\tweak extra-offset #'(-0.275 . -0.412) -1 d'-3 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(4.80 . 3.91) f' e' d' } |
          \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override DynamicLineSpanner.Y-offset = #-4.33 \once \override Slur.height-limit = #3.5 \once \override Beam.positions = #'(-0.89 . -1.91) \shape #'(((0.58 . -2.54) (3.50 . -2.52) (-4.29 . 0.91) (-0.03 . 1.28)) ((0.06 . -2.71) (-4.27 . -3.70) (-5.53 . 2.98) (0.05 . -0.50)) ((0.07 . -1.28) (-4.43 . -2.33) (-1.96 . 3.44) (0.23 . -0.82))) Slur g'8-\tweak extra-offset #'(0 . 0.5) -5)(-\tweak extra-offset #'(0 . 0.34) ->\p f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.90 . -2.89) d'-\tweak extra-offset #'(0.069 . -0.412) -2 e'-3 c'-\tweak extra-offset #'(0 . -1) -1 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.99 . -2.01) g' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.10 . -2.59) d' e' c' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.49) (Y-offset . 90.16) (alignment-distances . (10.63))) \euterpes-bars "37.36 70.23 104.4" \euterpes-places "6.025 8.825 11.42 14.02 16.62 19.32 21.82 24.52 27.12 29.72 32.42 35.12 | 39.21 41.92 44.52 47.2 49.82 52.52 55 57.62 60.22 62.82 65.52 68.11 | 72.52 75.12 77.91 80.5 83.31 86.02 88.61 91.51 94.21 96.9 99.61 102.4" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.79 . -1.91) g' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.70 . -2.79) d' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.59 . -1.91) g' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.80 . -2.69) d'_\tweak extra-offset #'(0.03 . -1.12) _\markup { \italic "cresc." } e' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.30 . -0.19) c''-\tweak extra-offset #'(-1.5 . -2.6) -5-\tweak extra-offset #'(0.41 . 0.03) -> b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.71 . -1.20) g'-2 a' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . -0.69) c'' b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.61 . -1.10) g' a' f' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.30 . -0.19) c'' b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.51 . -1.10) g' a' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.30 . -0.19) c'' b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.61 . -1.10) g' a' f' } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.49) (Y-offset . 119.24) (alignment-distances . (11.03))) \euterpes-bars "30.14 56.12 82.96 102.97" \euterpes-places "6.317 8.307 10.39 12.28 14.47 16.46 18.55 20.54 22.62 24.51 26.8 28.59 | 31.99 33.94 35.97 38.1 40.05 42.08 44.02 46.06 48.18 50.31 52.26 54.29 | 57.74 59.76 61.87 64.07 66.26 68.46 70.48 72.58 74.78 76.8 79.08 81.1 | 84.6 86.8 88.9 91.08 93.18 95.38 97.55 101.4" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.99 . -1.91) g'-\tweak extra-offset #'(-1.2 . -2.7) -5-> f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.20 . -2.99) d' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.99 . -2.11) g' f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.10 . -2.89) d' e' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.31) f'-\tweak extra-offset #'(-1.2 . -2.7) -5-\tweak extra-offset #'(0.31 . 0.03) -> e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.71 . -3.20) c'-\tweak extra-offset #'(0 . -1) -2 d' b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.79 . -2.31) f' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.61 . -3.10) c' d' b-\tweak extra-offset #'(0 . -1) -1 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.79 . -2.89) c'-\tweak extra-offset #'(-0.137 . -0.343) -2 e'-4 c'-\tweak extra-offset #'(0 . -1.1) -1 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.79 . -2.11) g'-5 f' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.10 . -2.20) d'-2 e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.79 . -2.21) f' e' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.59 . -1.80) c'-\tweak extra-offset #'(0 . -1) -1 e' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.99 . -2.09) e' g' e' } c'4) r |
          }
        }
        \new Voice {
          \repeat volta 2 { \grace s16 s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          \voiceTwo \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.80 . -2.90) g'8 c'-\tweak extra-offset #'(0.137 . 6.192) -1 d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.69 . -2.81) e' d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.90) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.79 . -2.91) e' d' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.70) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.91) e' d' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.70 . -2.60) g' c' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.49 . -2.81) e' d' c' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.11) g' d'-\tweak extra-offset #'(0 . 5.9) -2 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.49 . -2.21) f' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.11) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.49 . -2.21) f' e' d' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -2.11) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.59 . -2.31) f' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.91 . -2.01) g' d' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.89 . -2.11) f' e' d' } |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { g~ |
          g |
          g |
          g |
          g2 g |
          g g |
          g g |
          \voiceOne \voiceTwo g2 g |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \repeat volta 2 { \grace s16 \clef treble \set fingeringOrientations = #'(left) \shape #'((0.93 . 0.10) (6.53 . -0.07) (0.43 . -1.01) (0.10 . -0.40)) Slur <e-\tweak extra-offset #'(0.343 . 0.206) -2>4( g e g) |
          \shape #'((1.30 . 0.10) (5.80 . -0.12) (-0.44 . -0.65) (-0.18 . -0.27)) Slur e4( g e g) |
          \shape #'((0.40 . 0.06) (5.98 . 0.27) (0.19 . -1.32) (-0.60 . -1.09)) Slur <d-3>4( g d g) |
          \shape #'((0.47 . -0.36) (-0.56 . -1.00) (-3.63 . -0.19) (0.46 . -0.60)) Slur d4( g d g) |
          \shape #'((0.03 . 2.96) (1.30 . 2.97) (0.06 . 2.40) (0.40 . 2.79)) Slur e( g) \shape #'((-0.39 . 2.28) (1.29 . 2.78) (0.56 . 1.90) (0.25 . 2.51)) Slur e( g) |
          \shape #'((-0.23 . 2.79) (0.79 . 2.73) (0.10 . 2.00) (-0.37 . 2.51)) Slur d( g) \shape #'((-0.41 . 2.79) (1.16 . 3.05) (1.02 . 1.88) (0.47 . 2.31)) Slur d( g) |
          \shape #'((-0.37 . 2.40) (1.19 . 2.62) (0.03 . 2.01) (0.31 . 2.43)) Slur e( g) \shape #'((-0.26 . 2.47) (1.16 . 2.65) (0.18 . 2.08) (0.39 . 2.50)) Slur e( g) |
          \oneVoice <g, b,>-\tweak extra-offset #'(0 . -0.57) -. r r2 |
          \voiceOne b4\rest <g e>_\tweak extra-offset #'(0 . -0.4) \staccato <g e>_\tweak extra-offset #'(0 . 0) _. <g e>_\tweak extra-offset #'(0 . -0.35) _. |
          b\rest <g e>_\tweak extra-offset #'(0 . -0.6) \staccato <g e>_\tweak extra-offset #'(0 . -0.59) _. <g e>_\tweak extra-offset #'(0 . -0.4) \staccato |
          b\rest <g d>_\tweak extra-offset #'(0 . -0.56) _. <g d>_\tweak extra-offset #'(0 . -0.5) \staccato <g d>_\tweak extra-offset #'(0 . -0.54) _. |
          b4\rest <g d>_\tweak extra-offset #'(0 . -0.57) _. <g d>_\tweak extra-offset #'(0 . -0.5) _. <g d>_\tweak extra-offset #'(0 . -0.44) _. |
          b4\rest <g e>_\tweak extra-offset #'(0 . -0.52) _. <g e>_\tweak extra-offset #'(0 . -0.42) _. <g e>_\tweak extra-offset #'(0 . -0.46) _. |
          \clef bass r <d a,>_\tweak extra-offset #'(0 . 0) _. <d a,>_\tweak extra-offset #'(0 . 0) _. <d a,>_\tweak extra-offset #'(0 . 0) _. |
          r4 <e c>-\tweak extra-offset #'(-0.53 . -0.27) -. r \shape #'((0.31 . -0.32) (1.71 . 0.04) (0.10 . -0.84) (0.15 . -0.32)) Slur <f b,>^( |
          \oneVoice <e c>4)-\tweak extra-offset #'(0 . 0) -. r r2 |
          } \repeat volta 2 { \voiceOne d4\rest \override Fingering.avoid-slur = #'inside \shape #'((-0.03 . -0.10) (0.23 . -0.04) (1.70 . 0.64) (-0.51 . -0.31)) Slur d-\tweak extra-offset #'(0 . 1.3) -2_( \once \override DynamicLineSpanner.Y-offset = #-2.78 f-\tweak extra-offset #'(0 . 0.8) -1d) |
          r \shape #'((0.08 . 0.12) (-0.06 . 0.55) (-3.15 . 0.23) (-0.29 . -0.55)) Slur d_( f d) |
          r \shape #'((-0.11 . 0.17) (3.52 . 1.06) (-4.94 . 1.02) (-1.75 . -0.07)) Slur c-\tweak extra-offset #'(0 . 1.1) -2_( e-\tweak extra-offset #'(0 . 1.2) -1 c) |
          r \shape #'((0.17 . 0.41) (0.96 . 0.75) (-2.28 . 1.03) (-1.32 . -0.07)) Slur c_( e c) |
          d\rest \revert Fingering.avoid-slur \shape #'((0.33 . 0.11) (0.95 . 0.07) (1.50 . 0.46) (-0.17 . -0.26)) Slur b,-\tweak extra-offset #'(0 . 1.3) -3_( d-\tweak extra-offset #'(-0.069 . 0.618) -1 b,) |
          r \once \override Slur.height-limit = #1.3 \shape #'((0.65 . 0.50) (0.39 . 1.05) (-3.90 . 0.85) (-1.14 . -0.06)) Slur c_( e c) |
          \oneVoice s1 |
          s1 |
          \clef treble \voiceOne b4\rest \shape #'((0.66 . -0.07) (1.01 . 0.36) (-3.10 . -0.75) (-0.49 . -0.48)) Slur g_( e g) |
          b4\rest \shape #'((0.09 . 0.49) (5.16 . -0.73) (0.68 . 0.75) (-0.06 . -0.33)) Slur g_( e g) |
          \clef bass d\rest \shape #'((0.07 . -0.08) (1.64 . -0.42) (1.37 . 0.26) (-0.27 . -0.70)) Slur c_( a, c) |
          d\rest \shape #'((0.19 . 0.10) (0.46 . -0.34) (1.78 . 0.06) (-0.29 . -0.49)) Slur c_( a, c) |
          r <e c>_\tweak extra-offset #'(0 . 0) _. <e c>_\tweak extra-offset #'(0 . 0) _. <e c>_\tweak extra-offset #'(0 . 0) _. |
          r <f d>_\tweak extra-offset #'(0 . 0) _. <f d>_\tweak extra-offset #'(0 . -0.32) _. \once \override Slur.height-limit = #5.4 <f d>( |
          \oneVoice <e c>)-\tweak extra-offset #'(0 . 0.4) \staccato \revert Fingering.avoid-slur \shape #'((0.21 . -0.26) (1.34 . 0.12) (-0.18 . -0.41) (-0.01 . 0.20)) Slur <e_\tweak extra-offset #'(0 . 2.2) -1 c_\tweak extra-offset #'(0 . 2.5) -2>( <g, f b,>)-\tweak extra-offset #'(0 . 0.33) -. \shape #'((0.10 . 0.08) (1.52 . 0.12) (0.52 . -0.40) (0.13 . -0.13)) Slur <g, f b,>( |
          <e c>)-\tweak extra-offset #'(0 . 0) -. r r2 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 c1_\tweak extra-offset #'(-1.4 . 1.2) -4 |
          c1 |
          b,1_\tweak extra-offset #'(-1.3 . 1.1) -5 |
          b,1 |
          \stemDown c2 c |
          b,2 b, |
          \stemDown c2 c |
          s1 |
          c |
          c |
          b, |
          b, |
          c |
          f, |
          g,2 \shape #'((-0.31 . 1.12) (-2.08 . 0.90) (0.46 . 0.49) (-1.05 . -0.43)) Slur g,_( |
          \oneVoice \once \override NoteHead.transparent = ##t \once \override Stem.transparent = ##t c4) s2. |
          } \repeat volta 2 { \voiceTwo g,1_\tweak extra-offset #'(0.355 . 2.963) -5 |
          g, |
          g, |
          g, |
          g, |
          g, |
          \oneVoice <g, d b,>4-\tweak extra-offset #'(0 . 0) -. r \once \override Slur.height-limit = #3.4 \shape #'((-0.36 . -0.71) (-4.66 . -1.64) (-3.69 . 2.61) (0.42 . -3.21)) Slur <g,-\tweak extra-offset #'(-1.4 . 4.7) -5 d-\tweak extra-offset #'(-1.6 . -2) -2>2^(_\tweak extra-offset #'(0 . 1.4) _\markup { \italic "poco marc." } |
          \set fingeringOrientations = #'(left) <c-3 e-1> <d-\tweak extra-offset #'(-0.343 . 0.137) -2 f-\tweak extra-offset #'(0 . 0.077) -1> |
          \voiceTwo \unset fingeringOrientations c1_4) |
          c |
          f, |
          f, |
          g, |
          g, |
          s1 |
          s1 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
