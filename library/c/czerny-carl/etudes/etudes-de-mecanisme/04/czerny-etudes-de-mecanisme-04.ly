\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 4, pages 7 and 8 of the print.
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

#(set-global-staff-size 20.97)

\paper {
  first-page-number = 7
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-0.23 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.32 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.46 \fill-line { \concat { \hspace #-0.78 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.92 \fill-line { \concat { \hspace #0.41 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-0.63 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 5.88\mm
  bottom-margin = 12.10\mm
  left-margin = 16.55\mm
  right-margin = 14.26\mm
  indent = 11.85\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "4." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \time 4/4 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(-0.20 . 0.96) \tempo \markup \concat { \bold "Allegro." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 144.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.56) (Y-offset . 77.48) (alignment-distances . (10.26))) \euterpes-bars "52.57 98.81" \euterpes-places "8.816 11.81 14.62 17.31 20.01 22.81 25.51 28.21 31.01 33.71 36.6 39.4 42.01 44.81 47.51 50.31 | 54.7 57.3 60.2 63 65.6 68.3 71.19 73.99 76.79 79.49 82.29 84.99 87.8 90.69 93.29 96.19" c'4-\tweak extra-offset #'(0 . 0.961) -5-\tweak extra-offset #'(-1.7 . 0) \p c' c' c' |
          b-\tweak extra-offset #'(-0.069 . 0.481) -4 b b b |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.56) (Y-offset . 101.37) (alignment-distances . (10.05))) \euterpes-bars "38.61 71.63 105.27" \euterpes-places "6.111 8.323 10.33 12.33 14.43 16.54 18.64 20.64 22.65 24.65 26.75 28.76 30.76 32.97 34.87 36.97 | 40.38 42.28 44.29 46.29 48.19 50.3 52.2 54.2 56.11 58.21 60.11 62.12 64.12 66.12 68.22 70.12 | 73.43 75.33 77.34 79.15 81.15 83.35 85.35 87.15 89.26 91.36 93.36 95.37 97.47 99.57 101.7 103.6" \once \override Slur.height-limit = #5.8 d'-\tweak extra-offset #'(0.137 . 1.442) -5 d' d' d' |
          c'4 c' c' c' |
          e'4-\tweak extra-offset #'(0 . 2) -5 e'-\tweak extra-offset #'(0 . 1.8) -4 e' e' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.56) (Y-offset . 123.61) (alignment-distances . (10.72))) \euterpes-bars "41.27 78.16 103.8" \euterpes-places "6.373 8.575 10.76 12.85 15.04 17.32 19.41 21.6 23.79 26.08 28.26 30.35 32.64 34.92 37.1 39.29 | 42.77 44.87 47.07 49.37 51.47 53.67 55.87 58.17 61.17 63.37 65.56 67.56 69.86 72.06 74.26 76.46 | 79.75 82.05 84.14 86.43 88.53 90.82 93.11 95.31 97.4 101.1" fis'-\tweak extra-offset #'(0 . 1.2) -4 fis' fis' fis' |
          g'-\tweak extra-offset #'(0 . 1.3) -5-\tweak extra-offset #'(-0.45 . 0.45) \f g' fis'-\tweak extra-offset #'(0 . 1.3) -4 fis' |
          g' g' g' b\rest |
          } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 3.19) (alignment-distances . (11.20))) \euterpes-bars "56.02 105.27" \euterpes-places "8.272 11.3 15.04 17.97 20.88 24.02 26.94 29.96 32.79 35.91 38.75 41.77 44.59 47.62 50.65 53.58 | 58.01 60.83 63.87 66.99 69.82 72.74 75.77 78.8 81.82 84.75 87.67 90.7 93.62 96.65 99.68 102.7" \once \override DynamicLineSpanner.Y-offset = #-5.66 g-1-\tweak extra-offset #'(-0.32 . 0) \p g g g |
          g^1 g g g |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 29.74) (alignment-distances . (11.17))) \euterpes-bars "37.53 70.63 105.27" \euterpes-places "6.264 8.786 10.7 12.42 14.03 16.86 18.57 20.39 22 24.52 26.34 28.26 29.97 32.39 34.2 36.11 | 39.25 41.57 43.48 45.19 47 49.44 51.26 53.07 54.89 57.31 59.02 60.84 62.76 65.18 66.99 68.81 | 72.53 74.95 77.79 79.6 81.42 83.94 85.86 87.77 89.49 92.01 93.93 95.74 97.56 100.2 102.1 103.9" a-\tweak extra-offset #'(-0.069 . 0.412) -1 a a a |
          a-\tweak extra-offset #'(-0.069 . 0.412) -1 a a a |
          c'-\tweak extra-offset #'(0 . 1.4) -1 c' c' c' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 53.74) (alignment-distances . (10.60))) \euterpes-bars "39.37 71.42 105.27" \euterpes-places "6.37 8.894 10.71 12.72 14.44 16.87 18.89 20.61 23.43 26.06 27.88 29.79 31.7 34.13 35.85 37.77 | 41.09 43.42 45.13 47.05 48.77 51.1 52.82 54.63 56.44 58.66 60.48 62.41 63.92 66.55 68.16 69.98 | 73.1 75.42 77.24 79.06 80.67 83.2 85.03 86.74 88.55 90.88 92.7 94.52 96.23 98.76 101.6 103.4" c'-\tweak extra-offset #'(0 . 1.2) -1 c' bes-\tweak extra-offset #'(0 . 1) -1 bes |
          a a a a-\tweak extra-offset #'(0 . 0.5) -1 |
          b-\tweak extra-offset #'(0 . 0.9) -1 b c' d' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 77.27) (alignment-distances . (9.47))) \euterpes-bars "37.8 70.8 105.2" \euterpes-places "6.359 8.879 10.69 12.51 14.32 16.84 18.66 20.47 22.18 24.9 26.52 28.53 30.33 32.86 34.57 36.49 | 39.41 41.84 43.66 45.48 47.4 49.73 51.55 53.47 55.19 57.61 59.54 61.35 63.07 65.7 67.42 69.14 | 72.47 74.98 76.79 78.7 80.51 83.12 85.03 86.84 88.74 91.26 93.07 95.08 96.88 99.5 101.5 103.4" \once \override DynamicLineSpanner.Y-offset = #-4.42 e'-\tweak extra-offset #'(-1.21 . 0) \f e' e' e' |
          c'-\tweak extra-offset #'(0.183 . 1.613) -1 c' c' c' |
          \once \override Slur.height-limit = #3.1 \override Fingering.avoid-slur = #'inside f'-\tweak extra-offset #'(0.069 . 2.334) -1 f' f' f' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 101.63) (alignment-distances . (9.58))) \euterpes-bars "55.54 105.27" \euterpes-places "6.445 9.567 12.89 15.91 18.93 21.96 24.98 28 31.04 34.15 37.37 40.29 43.4 46.43 49.45 52.78 | 57.5 60.52 63.54 66.46 69.28 72.31 75.13 78.25 81.17 83.88 87.22 90.32 93.33 96.47 99.59 102.6" d' d' d' d' |
          g'-\tweak extra-offset #'(0 . 2.2) -1 g' g' g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.47) (Y-offset . 125.86) (alignment-distances . (9.38))) \euterpes-bars "40.84 76.51 103.81" \euterpes-places "6.449 9.074 11.09 13.2 15.11 17.73 19.74 21.75 23.66 26.38 28.49 30.41 32.4 35.13 37.15 39.06 | 42.57 45.1 47.11 49.22 51.03 53.75 55.76 57.77 59.79 62.3 64.32 66.32 68.33 70.95 73.06 75.07 | 78.29 80.41 82.33 84.34 86.25 88.35 90.37 92.38 94.45 97.67 100.6" g'-\tweak extra-offset #'(0 . 2.128) -1 g' f' f' |
          e' e' d' d' |
          \oneVoice \once \override Slur.height-limit = #8 \once \override Beam.positions = #'(-1.81 . -0.80) \shape #'((0.15 . 0.94) (-1.27 . -0.48) (-0.55 . -0.90) (-0.33 . -1.82)) Slur e'16-1( c''-5 b' a' \once \override Beam.positions = #'(-1.00 . -2.71) g' f'-1 e'-3 d' c'8) r r4 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \once \override Slur.height-limit = #5.7 \once \override Beam.positions = #'(-4.59 . -4.61) \shape #'((0.17 . 0.18) (-8.03 . 0.26) (1.55 . 2.30) (-0.36 . 1.53)) Slur c'16^(_\tweak extra-offset #'(0.3 . 2.5) _\markup { \italic "legato" } \override Fingering.avoid-slur = #'inside g-\tweak extra-offset #'(0 . 6.6) -2 e-\tweak extra-offset #'(0 . 5.8) -1 g-\tweak extra-offset #'(0 . 7) -2 \once \override Beam.positions = #'(-4.59 . -4.51) c' g e g \once \override Beam.positions = #'(-4.49 . -4.61) c' g e g \once \override Beam.positions = #'(-4.49 . -4.51) c' g e g |
          \once \override Beam.positions = #'(-4.21 . -4.29) b g f g \once \override Beam.positions = #'(-4.21 . -4.39) b g f g \once \override Beam.positions = #'(-4.30 . -4.30) b g f g \once \override Beam.positions = #'(-4.30 . -4.30) b g f g) |
          \once \override Beam.positions = #'(-4.30 . -4.30) \shape #'((1.14 . 0.84) (9.67 . 2.45) (-4.92 . 5.38) (-0.54 . 1.86)) Slur d'16^( g f g \once \override Beam.positions = #'(-4.20 . -4.30) d' g f g \once \override Beam.positions = #'(-4.30 . -4.31) d' g f g \once \override Beam.positions = #'(-4.30 . -4.30) d' g f g |
          \once \override Beam.positions = #'(-4.59 . -4.61) c'16 g e g \once \override Beam.positions = #'(-4.59 . -4.61) c' g e g \once \override Beam.positions = #'(-4.39 . -4.51) c' g e g \once \override Beam.positions = #'(-4.49 . -4.61) c' g e g) |
          \once \override Beam.positions = #'(-3.70 . -3.70) \shape #'(((0.50 . 1.94) (4.64 . 2.78) (-3.56 . 3.08) (0.04 . 1.71)) ((0.07 . 2.19) (5.04 . 2.70) (-6.13 . 4.15) (-0.62 . 1.28))) Slur e'16^(_\tweak extra-offset #'(-0.21 . 1.06) _\markup { \italic "cresc." } \revert Fingering.avoid-slur c'-\tweak extra-offset #'(0.069 . 7.581) -2 g-\tweak extra-offset #'(0.069 . -1.304) ^1 c'-\tweak extra-offset #'(0.069 . -1.373) ^2 \once \override Beam.positions = #'(-3.70 . -3.70) e' c' g c' \once \override Beam.positions = #'(-3.60 . -3.80) e' c' g c' \once \override Beam.positions = #'(-3.70 . -3.70) e' c' g c' |
          \once \override Beam.positions = #'(-3.60 . -3.60) fis' d' a d' \once \override Beam.positions = #'(-3.60 . -3.60) fis' d' a d' \once \override Beam.positions = #'(-3.50 . -3.60) fis' d' a d' \once \override Beam.positions = #'(-3.50 . -3.50) fis' d' a d' |
          \once \override Beam.positions = #'(-2.91 . -3.00) g' d' b d' \once \override Beam.positions = #'(-3.01 . -3.00) g' d' b d' \once \override Beam.positions = #'(-2.90 . -2.90) fis' d' c' d' \once \override Beam.positions = #'(-2.90 . -2.90) fis' d' c' d' |
          \once \override Beam.positions = #'(-2.91 . -2.90) g' d' b d' \once \override Beam.positions = #'(-2.80 . -2.81) g' d' b d' g'4) s |
          } \repeat volta 2 { \once \override Slur.height-limit = #5.3 \once \override Beam.positions = #'(-4.50 . -3.11) \shape #'(((0.75 . 0.84) (-2.16 . -0.41) (-3.53 . 2.56) (0.33 . 0.04)) ((0.36 . 1.44) (5.84 . 0.74) (-1.40 . 0.40) (-0.92 . 1.26))) Slur g16^( d'-\tweak extra-offset #'(0.069 . -1.373) ^3 f'!-\tweak extra-offset #'(0.137 . -1.167) ^5 d'-\tweak extra-offset #'(0.069 . -0.481) ^3 \once \override Beam.positions = #'(-4.40 . -2.61) g d' f' d' \once \override Beam.positions = #'(-4.30 . -2.71) g d' f' d' \once \override Beam.positions = #'(-4.20 . -2.71) g d' f' d' |
          \once \override Beam.positions = #'(-4.51 . -3.41) g c'-\tweak extra-offset #'(0.069 . 8.186) -2 e'-\tweak extra-offset #'(0.069 . 7.986) -4 c'-\tweak extra-offset #'(0 . 7.518) -2 \once \override Beam.positions = #'(-4.31 . -3.11) g c' e' c' \once \override Beam.positions = #'(-4.61 . -3.01) g c' e' c' \once \override Beam.positions = #'(-4.51 . -3.31) g c' e' c' |
          \once \override Beam.positions = #'(-4.00 . -2.31) a e'-\tweak extra-offset #'(0.069 . 7.592) -3 g' e' \once \override Beam.positions = #'(-4.00 . -2.31) a e' g' e' \once \override Beam.positions = #'(-3.80 . -2.31) a e' g' e' \once \override Beam.positions = #'(-3.90 . -2.61) a e' g' e' |
          \once \override Beam.positions = #'(-3.80 . -2.40) a d'-\tweak extra-offset #'(0 . 7.386) -2 f'-\tweak extra-offset #'(-0.069 . 7.686) -4 d'-\tweak extra-offset #'(0 . 6.649) -2 \once \override Beam.positions = #'(-3.90 . -2.30) a d' f' d' \once \override Beam.positions = #'(-4.00 . -2.40) a d' f' d' \once \override Beam.positions = #'(-3.80 . -2.40) a d' f' d' |
          \once \override Slur.height-limit = #3.6 \once \override Beam.positions = #'(-2.80 . -1.51) \shape #'(((1.16 . 3.25) (1.76 . -0.30) (-3.21 . -1.20) (0.11 . 0.52)) ((-0.05 . 1.55) (-2.15 . 1.18) (1.06 . 0.84) (0.04 . -0.04)) ((0.03 . 0.04) (0.16 . 0.86) (-0.16 . 0.60) (-0.38 . 0.96))) Slur c')^( g'-\tweak extra-offset #'(0 . 7.755) -3 bes'-\tweak extra-offset #'(0.069 . 8.343) -5 g' \once \override Beam.positions = #'(-2.90 . -1.71) c' g' bes' g' \once \override Beam.positions = #'(-2.80 . -1.61) c' g' bes' g' \once \override Beam.positions = #'(-2.70 . -1.61) c' g' bes' g' |
          \once \override Beam.positions = #'(-3.00 . -1.80) c' f'-\tweak extra-offset #'(0 . -1.442) ^3 a'-\tweak extra-offset #'(0.137 . -0.549) ^5 f'-\tweak extra-offset #'(0 . 6.5) -3 \once \override Beam.positions = #'(-2.70 . -1.60) c' f' a' f' \once \override Beam.positions = #'(-3.41 . -2.11) bes e'-\tweak extra-offset #'(0.069 . 7.149) -3 g'-\tweak extra-offset #'(0.137 . 7.849) -5 e'^3 \once \override Beam.positions = #'(-3.41 . -2.31) bes e' g' e' |
          \once \override Beam.positions = #'(-3.80 . -2.50) a d'-\tweak extra-offset #'(0.069 . 7.455) -3 f' d' \once \override Beam.positions = #'(-3.70 . -2.50) a d' f' d' \once \override Beam.positions = #'(-3.50 . -2.20) a d' f' d' \once \override Beam.positions = #'(-3.80 . -2.81) a c'-\tweak extra-offset #'(0 . 7.3) -2 e'-\tweak extra-offset #'(0 . 7.3) -4 c'-\tweak extra-offset #'(0 . 6.9) -2 |
          \once \override Beam.positions = #'(-3.40 . -3.30) b d'-\tweak extra-offset #'(-0.069 . 7.412) -2 b-\tweak extra-offset #'(0 . 7.412) -1 d'-\tweak extra-offset #'(0 . 7.1) -2 \once \override DynamicLineSpanner.Y-offset = #-4.46 \once \override Beam.positions = #'(-3.60 . -2.10) \once \override Hairpin.shorten-pair = #'(0.5 . -0.9) \once \override Hairpin.height = #0.80 b\< g' d' g' \once \override Beam.positions = #'(-2.90 . -1.40) c' a' e' a' \once \override Beam.positions = #'(-2.11 . -0.80) d' b' f'!\! b' |
          \once \override Beam.positions = #'(-1.71 . -0.50) e') \once \override Slur.height-limit = #4.2 \shape #'((-0.48 . 1.64) (-2.64 . -0.23) (-4.04 . 2.59) (-0.81 . 0.75)) Slur c''^( g'-\tweak extra-offset #'(0 . 7.4) -2 c''-\tweak extra-offset #'(0.069 . -1.03) ^5 \once \override Beam.positions = #'(-1.51 . -0.80) e' c'' g' c'' \once \override Beam.positions = #'(-1.61 . -0.60) e' c'' g' c'' \once \override Beam.positions = #'(-1.61 . -0.60) e' c'' g' c'' |
          \once \override Beam.positions = #'(-2.70 . -1.41) c' a'-\tweak extra-offset #'(0 . 8.218) -4 f'-\tweak extra-offset #'(0 . 6.7) -2 a'-\tweak extra-offset #'(0 . 7.6) -4 \once \override Beam.positions = #'(-2.70 . -1.61) c' a' f' a' \once \override Beam.positions = #'(-2.70 . -1.61) c' a' f' a' \once \override Beam.positions = #'(-2.60 . -1.41) c' a' f' a' |
          \once \override Beam.positions = #'(-1.21 . -0.20) \shape #'(((1.14 . 2.19) (2.12 . 1.66) (-5.69 . 2.66) (-0.03 . 0.04)) ((0.28 . 1.11) (4.81 . 2.17) (-1.79 . 1.56) (-0.27 . -0.18))) Slur f')^( d''-\tweak extra-offset #'(0 . 9.1) -5 a'-\tweak extra-offset #'(0 . 7.7) -2 d'' \once \override Beam.positions = #'(-1.11 . -0.10) f' d'' a' d'' \once \override Beam.positions = #'(-1.11 . -0.50) f' d'' a' d'' \once \override Beam.positions = #'(-1.21 . -0.10) f' d'' a' d'' |
          \once \override Beam.positions = #'(-2.11 . -0.71) d' b'-\tweak extra-offset #'(0 . 8.1) -4 g' b' \once \override Beam.positions = #'(-2.01 . -0.61) d' b' g' b' \once \override Beam.positions = #'(-2.11 . -0.51) d' b' g' b' \once \override Beam.positions = #'(-2.01 . -0.61) d' b' g' b' |
          \once \override Slur.height-limit = #3.4 \once \override Beam.positions = #'(-0.70 . 0.19) \shape #'(((1.04 . 1.33) (-2.30 . 0.04) (0.97 . 0.64) (0.04 . 0.10)) ((0.01 . 1.97) (4.96 . 1.85) (-3.78 . 0.95) (0.45 . 0.49))) Slur g')^( f''-\tweak extra-offset #'(0 . 10.2) -5 d''-\tweak extra-offset #'(0 . 9.2) -3 f'' \once \override Beam.positions = #'(-1.00 . 0.09) g' f'' d'' f'' \once \override Beam.positions = #'(-0.80 . 0.29) g' f'' d'' f'' \once \override Beam.positions = #'(-0.70 . 0.09) g' f'' d'' f'' |
          \once \override Beam.positions = #'(-0.80 . 0.09) g' e''-\tweak extra-offset #'(0 . 9.5) -5 c''-\tweak extra-offset #'(0 . 8.8) -3 e''-\tweak extra-offset #'(0 . -0.549) ^5 \once \override Beam.positions = #'(-0.90 . 0.19) g' e'' c'' e'' \once \override Beam.positions = #'(-1.21 . -0.10) f'-\tweak extra-offset #'(0 . 8.8) -1 \once \override DynamicLineSpanner.Y-offset = #3.94 d''^5 a'-\tweak extra-offset #'(0 . 7.6) -2 d''-\tweak extra-offset #'(0 . 9.1) -5 \once \override Beam.positions = #'(-1.21 . -0.30) f' d'' a' d'' |
          \once \override Beam.positions = #'(-1.71 . -0.70) e' c'' g' c'' \once \override Beam.positions = #'(-1.81 . -0.70) e' c'' g' c'' \once \override Beam.positions = #'(-2.20 . -0.90) d' b'-\tweak extra-offset #'(0 . 8.2) -4 f' b' \once \override Beam.positions = #'(-2.20 . -0.80) d' b' f' b') |
          s1 |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \once \override Slur.height-limit = #3.6 \shape #'((1.43 . 0.65) (4.76 . -0.96) (-4.47 . -0.67) (-1.04 . -0.91)) Slur c,4_\tweak extra-offset #'(0 . 0.314) -4( g, e, c, |
        d,1_\tweak extra-offset #'(0.343 . 1.131) -3) |
        \once \override Slur.height-limit = #3.2 \shape #'((0.05 . 2.14) (-3.07 . -0.56) (-1.51 . 0.63) (0.26 . 0.06)) Slur b,,4( g, b,, g, |
        c,1-\tweak extra-offset #'(0 . -1.6) -4) |
        \once \override Slur.height-limit = #4.4 \override Fingering.avoid-slur = #'inside \shape #'(((1.28 . 1.65) (1.98 . -1.04) (-1.53 . -0.92) (0.04 . -0.92)) ((0.01 . -0.72) (1.59 . -0.32) (1.91 . -1.03) (-1.20 . -0.53))) Slur c,4_\tweak extra-offset #'(0 . 1) -5( e, g, c |
        d,_\tweak extra-offset #'(0 . -1) -5 c_\tweak extra-offset #'(0 . 2.1) -1 d_\tweak extra-offset #'(0 . 2.1) -2 c_\tweak extra-offset #'(0 . 2) -1 |
        b,-\tweak extra-offset #'(0.069 . 1.03) _2 g,_4 d_\tweak extra-offset #'(0 . 2.1) -1 d, |
        g,)-\tweak extra-offset #'(0 . 0) -. r r2 |
        } \repeat volta 2 { \shape #'((0.07 . -0.27) (-0.87 . -0.86) (3.70 . -0.00) (0.48 . -1.25)) Slur b,4-\tweak extra-offset #'(-0.137 . 1.098) _2( \revert Fingering.avoid-slur g,_4 a, b, |
        c1_\tweak extra-offset #'(0 . 4.2) -1) |
        \once \override Slur.height-limit = #1.4 \shape #'((0.70 . 0.16) (5.56 . 0.32) (2.09 . 0.01) (0.39 . -0.20)) Slur cis4-2( a, b, cis |
        d1) |
        \once \override Slur.height-limit = #3.6 \shape #'(((0.32 . 0.20) (-1.03 . -1.83) (-4.33 . -0.55) (-0.03 . -0.56)) ((-0.05 . -0.52) (-4.36 . -2.90) (-18.99 . 2.02) (0.20 . -0.58))) Slur e4(_\tweak extra-offset #'(-0.41 . 10.04) _\markup { \italic "cresc." } c d e |
        f2 \override Fingering.avoid-slur = #'inside cis_\tweak extra-offset #'(0 . 2.1) -2 |
        d4 d,-\tweak extra-offset #'(0 . -1.1) -5 f,-\tweak extra-offset #'(0.069 . -0.343) -3 fis, |
        g,)-\tweak extra-offset #'(0 . 0) -. r r2 |
        \once \override Slur.height-limit = #3.6 \revert Fingering.avoid-slur \shape #'((1.33 . 0.15) (1.57 . -0.99) (-0.52 . -1.02) (-0.02 . -1.28)) Slur c,,4-\tweak extra-offset #'(0 . -1.1) -5^( e,, g,, c, |
        f,,2.-\tweak extra-offset #'(0 . -0.9) -4) \shape #'(((0.06 . 3.07) (-1.54 . 2.21) (-3.73 . -0.04) (0.04 . -1.72)) ((1.61 . -1.39) (1.42 . -1.49) (0.70 . -1.19) (0.50 . -0.78))) Slur f,,4-\tweak extra-offset #'(0.343 . -0.206) -3^( |
        d,, f,, a,, \stemUp d, |
        \stemNeutral g,,2.) \once \override Slur.height-limit = #2.6 \shape #'(((0.05 . -0.04) (14.92 . 0.06) (0.53 . -1.01) (0.04 . -0.81)) ((0.01 . -1.02) (2.00 . -1.52) (-2.78 . -0.31) (-0.07 . 0.01))) Slur g,,4( |
        b,, d, \override Fingering.avoid-slur = #'inside g,,_5 b,,_3 |
        c,_2 e,-\tweak extra-offset #'(-0.069 . -0.755) _1 f,_2 d,_\tweak extra-offset #'(0 . -1) -4 |
        g,_1) \shape #'((0.49 . -0.13) (0.31 . -0.68) (-2.51 . 1.83) (-0.46 . 1.16)) Slur g,( g,,)-\tweak extra-offset #'(0 . -0.56) -. \shape #'((0.90 . 0.16) (1.33 . 0.38) (-1.26 . -0.08) (0.02 . 0.19)) Slur g,,( |
        c,)-\tweak extra-offset #'(0 . -0.39) -. r r2 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
