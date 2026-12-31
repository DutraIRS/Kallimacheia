\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 13, pages 22 and 23 of the print.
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

#(set-global-staff-size 21.28)

\paper {
  first-page-number = 22
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.32 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.19 } } % printed page number
  evenHeaderMarkup = \markup \lower #-0.22 \fill-line { \concat { \hspace #-1.14 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #1.51 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.45 \fill-line { \concat { \hspace #-1.00 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 3.21\mm
  bottom-margin = 17.19\mm
  left-margin = 15.96\mm
  right-margin = 15.27\mm
  indent = 14.39\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "13." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 6/8 \clef treble \key bes \major \once \override Score.MetronomeMark.extra-offset = #'(-0.23 . 1.18) \tempo \markup \concat { \bold "Molto vivace e leggiero." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4.} #1 \fontsize #-1 " = 100.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 2.86) (alignment-distances . (9.65))) \euterpes-bars "30.04 50.5 71.65 95.81" \euterpes-places "10.91 12.4 14.1 15.7 17.2 18.8 20.4 22 23.7 25.3 26.8 28.5 | 31.52 33.01 34.68 36.16 37.83 39.32 40.99 42.48 44.15 45.73 47.3 48.79 | 52 53.6 55.3 56.7 58.4 60.1 61.7 63.3 64.8 66.3 68 69.5 | 73.2 74.9 77.7 79.4 80.9 82.5 84.31 86.01 88.8 90.4 92.1 93.8"  \stemDown \shape #'(((0.83 . 0.24) (-0.48 . 1.26) (3.53 . 1.71) (0.05 . 1.10)) ((-0.06 . 0.39) (-3.67 . 0.65) (2.68 . 3.44) (-0.01 . 1.60)) ((0.70 . 1.40) (-2.06 . 0.98) (3.20 . 2.79) (-0.08 . -0.23)) ((0.22 . 1.55) (-3.73 . -12.13) (2.69 . -9.93) (-0.36 . 3.90))) Slur bes'16^3(-\tweak extra-offset #'(0.07 . -0.69) \pp f' a'-\tweak extra-offset #'(0 . -1.098) ^2 f' bes'-\tweak extra-offset #'(0.137 . -1.03) ^3 f' a'^2 f' bes' f' a' f' |
          bes' f' a' f' bes' f' a' f' bes' f' a' f' |
          bes' f' a' f' bes' f' c''^4 f' bes'^3_\tweak extra-offset #'(-0.07 . -1.61) _\markup{\italic"cresc."} f' c''^4 f' |
          d''-\tweak extra-offset #'(0.137 . -0.549) ^5 f' cis''-\tweak extra-offset #'(-0.069 . -1.167) ^4 f' d''-\tweak extra-offset #'(0.137 . -0.412) ^5 f' \once \override Beam.positions = #'(-0.90 . -0.80) bes'^2 f' c''!-\tweak extra-offset #'(0.069 . -0.755) ^3 f' d''^4 f' |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 26.45) (alignment-distances . (9.57))) \euterpes-bars "29.08 51.01 75.81 103.5" \euterpes-places "9.222 10.87 12.51 14.15 15.8 17.44 19.18 20.82 22.46 24.11 25.75 27.39 | 30.6 32.32 33.92 35.52 37.12 38.93 40.62 42.22 43.92 45.28 47.23 48.93 | 52.63 54.43 56.31 58.22 60.01 61.9 63.69 66.68 68.57 70.37 72.26 74.05 | 77.52 80.53 82.53 84.42 86.41 88.41 91.4 93.39 95.38 97.38 99.37 101.4" \oneVoice \once \override Beam.positions = #'(-0.90 . -0.80) es''^\tweak extra-offset #'(0.39 . -1.39) ^>-\tweak extra-offset #'(0 . -0.664) ^5-\tweak extra-offset #'(-1.48 . -0.82) \mf f' d''-\tweak extra-offset #'(0 . -1.167) ^4 f' c''^3 f' \once \override Beam.positions = #'(-0.90 . -0.80) d''-\tweak extra-offset #'(0 . -1.236) ^4 f' c''^3 f' bes'^2 f' |
          es''^\tweak extra-offset #'(0.48 . -0.72) ^> f' d'' f' c'' f' d'' f' c'' f' bes' f' |
          \oneVoice a'^2 f' c''-\tweak extra-offset #'(0 . -1.236) ^4 f' a'^2 f' g'^2 e'! bes'-\tweak extra-offset #'(-0.069 . -1.098) ^4 e' g'^2 e'^1 |
          f'^\tweak extra-offset #'(0.34 . 0.14) ^>-\tweak extra-offset #'(-0.137 . -1.167) ^3_\tweak extra-offset #'(-0.14 . -1.06) _\markup{\italic"dim."} e'! g' f' e' f'^3 \once \override Beam.positions = #'(-2.61 . -2.61) es'!^2 f'^5 d'^2 f'-\tweak extra-offset #'(0.137 . -1.098) ^5 c'-\tweak extra-offset #'(0.137 . -1.716) ^1 f'-\tweak extra-offset #'(0.137 . -0.686) ^5 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 51.28) (alignment-distances . (9.64))) \euterpes-bars "31.06 54.64 79.58 103.51" \euterpes-places "9.121 10.91 12.81 14.6 16.39 18.09 20.18 21.87 23.76 25.56 27.45 29.34 | 32.44 34.24 36.15 37.76 39.66 41.57 43.37 45.18 47.09 48.9 50.71 52.51 | 56.32 58.12 59.82 61.72 64.03 66.63 68.53 70.23 71.93 73.83 75.73 77.53 | 80.83 82.73 85.33 87.13 88.93 90.53 92.23 93.93 96.83 98.53 100.1 101.8" \once \override Beam.positions = #'(-3.40 . -3.40) bes-\tweak extra-offset #'(-0.069 . -1.373) ^2-\tweak extra-offset #'(-0.65 . -0.31) \p f'-\tweak extra-offset #'(0.206 . -0.549) ^5 a-\tweak extra-offset #'(0 . -1.648) ^1 f' bes-\tweak extra-offset #'(0 . -1.579) ^2 f' \once \override Beam.positions = #'(-3.50 . -3.60) a-\tweak extra-offset #'(-0.069 . -0.481) ^1 f' bes f' a f' |
          \once \override Beam.positions = #'(-3.40 . -3.60) bes f' a f' bes f' \once \override Beam.positions = #'(-3.50 . -3.60) a f' bes f' a f' |
          \once \override Beam.positions = #'(-3.50 . -3.50) bes_\tweak extra-offset #'(-0.14 . -0.72) _\markup{\italic"cresc."} f' a f' bes f' c'-\tweak extra-offset #'(-0.069 . -0.549) ^1 f' bes-\tweak extra-offset #'(-0.069 . -0.549) ^2 f' c'-\tweak extra-offset #'(-0.069 . -0.549) ^1 f' |
          d'-\tweak extra-offset #'(0 . -0.412) ^3 f'-\tweak extra-offset #'(0 . -1.442) ^5 cis'-\tweak extra-offset #'(-0.069 . -0.412) ^2 f' d' f' \once \override Beam.positions = #'(-2.91 . -2.50) bes^2 f' c'!-\tweak extra-offset #'(-0.069 . -1.785) ^1 f' d'-\tweak extra-offset #'(0 . -1.648) ^3 f' |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 75.89) (alignment-distances . (9.64))) \euterpes-bars "33.44 59.29 81.27 102.05" \euterpes-places "9.064 11.04 13.02 14.9 17.14 19.12 21.1 23.07 25.05 27.12 29.08 31.06 | 35.26 37.17 39.17 41.09 43.2 45.2 47.21 49.12 51.13 53.23 55.24 57.24 | 60.55 62.35 63.86 65.56 67.27 68.88 70.58 72.49 74.19 75.8 77.5 79.21 | 82.63 84.62 86.42 88.22 90.22 92.02 93.95 96.75 99.94" \oneVoice \once \override Beam.positions = #'(-2.51 . -2.71) es'^\tweak extra-offset #'(0.51 . 0.07) ^>^4-\tweak extra-offset #'(-1.34 . 0.21) \mf f' d'^3 f' c'-\tweak extra-offset #'(-0.069 . -0.343) ^2 f' \once \override Beam.positions = #'(-2.61 . -2.81) d'^3 f' c'-\tweak extra-offset #'(0.069 . -0.343) ^1 f' bes^2 f' |
          \oneVoice \once \override Beam.positions = #'(-2.61 . -2.71) es'^\tweak extra-offset #'(0.41 . 0.27) ^> f' d' f' c' f' d' f' c'-\tweak extra-offset #'(0.137 . -0.481) ^1 f' bes-\tweak extra-offset #'(0 . -0.412) ^2 f' |
          \once \override Beam.positions = #'(-4.10 . -4.00) g-\tweak extra-offset #'(-0.069 . -0.961) ^1\f es'^5 c' es' g es' \stemUp f-\tweak extra-offset #'(0.755 . -0.36) ^1 c'-\tweak extra-offset #'(0.412 . -0.343) ^5 a c' f c' |
          bes-\tweak extra-offset #'(0.549 . -0.206) ^4 f^2 d'-\tweak extra-offset #'(0.412 . -0.206) ^5 bes^4 f^2 d-\tweak extra-offset #'(0.204 . -1.021) ^1 bes,8-\tweak extra-offset #'(0.069 . -1.304) ^2_\tweak extra-offset #'(0 . -0.63) _.) r r |
          } \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 97.46) (alignment-distances . (9.46))) \euterpes-bars "31.9 56.13 79.2 103.5" \euterpes-places "9.032 10.82 13.51 15.19 16.88 18.67 20.36 22.15 24.93 26.52 28.21 30.09 | 34 35.79 37.47 39.27 40.96 42.65 44.35 46.24 48.93 50.73 52.42 54.11 | 58.39 60.19 61.8 63.6 65.3 67 68.7 70.41 72.11 73.92 75.52 77.32 | 80.81 82.6 84.49 86.09 87.88 89.58 91.27 93.06 95.95 97.85 99.84 101.6" \stemDown \shape #'(((0.85 . 0.01) (-2.70 . -0.11) (3.58 . 1.69) (0.05 . -0.97)) ((-0.01 . -0.07) (-3.62 . 0.28) (3.34 . 5.33) (-0.08 . 2.15)) ((0.00 . 0.94) (-2.72 . 2.42) (3.60 . 1.87) (0.05 . 0.63)) ((-0.06 . 0.29) (2.54 . 0.67) (-4.92 . 2.24) (-0.01 . 1.72)) ((0.02 . -0.66) (0.50 . -0.31) (-0.11 . -0.50) (-0.31 . -0.10))) Slur c''16-\tweak extra-offset #'(0.206 . -0.343) ^5(-\tweak extra-offset #'(-0.24 . -1.06) \p f'^1 b'!-\tweak extra-offset #'(0 . -1.4) ^4 f' c'' f' a'^4 c' gis'^3 c' a' c' |
          \voiceOne \oneVoice \once \override Beam.positions = #'(-2.91 . -3.01) bes'!^5 c' a' c' bes' c' g'^3 c' fis' c' g' c' |
          \oneVoice e'!^2 c' e' c' f'^3 c' g' c' a' c' bes' c' |
          a'^4 f'^1 a'^2 f'^1 bes' f' \once \override Hairpin.shorten-pair = #'(0.0 . 0.6) \once \override Hairpin.height = #0.50 c''-\tweak extra-offset #'(-0.08 . -0.84) \< f' b'! f' c'' f'\! |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.53) (Y-offset . 119.20) (alignment-distances . (9.84))) \euterpes-bars "31.95 56.11 80.48 103.5" \euterpes-places "9.068 10.95 12.84 14.73 16.61 18.6 20.47 22.36 24.34 26.23 28.02 30.01 | 33.49 35.29 37.19 39.09 41.09 42.9 44.9 46.7 48.5 50.4 52.3 54.11 | 57.91 59.8 61.58 63.28 65.17 66.96 68.65 71.65 73.24 75.04 76.83 78.72 | 82.12 85.01 86.8 88.6 90.49 92.18 93.88 95.47 97.37 98.96 100.7 102.4" \once \override Hairpin.shorten-pair = #'(0.2 . 1.2) d''-\tweak extra-offset #'(-0.137 . -0.961) ^4-\tweak extra-offset #'(0 . -1.38) \> f' f'' f' d'' f'\! \once \override Hairpin.shorten-pair = #'(0.0 . 0.6) \once \override Hairpin.height = #0.75 c''^4-\tweak extra-offset #'(-0.02 . -1.08) \< f' a'^2 f' c'' f'\! |
          \voiceOne \oneVoice \once \override Hairpin.shorten-pair = #'(0.2 . 1.3) d''-\tweak extra-offset #'(0 . -1.62) \> f' f'' f' d'' f'\! c'' f' a' f' c'' f' |
          \oneVoice bes'^4 d' c'' d' bes' d' \once \override Beam.positions = #'(-2.01 . -2.01) g'^4 e'!^2 a'^5 e' g' e' |
          f'^3 e'! g' f' e' f' \once \override Beam.positions = #'(-1.80 . -1.90) g'-\tweak extra-offset #'(0 . -0.824) ^4 f'-\tweak extra-offset #'(0.137 . -1.167) ^3 e'^2 f'-\tweak extra-offset #'(0.069 . -0.892) ^1 g'^2 f'-\tweak extra-offset #'(0 . -0.618) ^1 |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 2.09) (alignment-distances . (9.55))) \euterpes-bars "31.43 54.95 79.41 103.51" \euterpes-places "9.289 10.98 13.88 15.67 17.27 19.07 20.86 22.66 24.35 25.95 27.65 29.54 | 32.64 34.53 37.32 39.02 40.82 42.51 44.18 46.01 47.7 49.4 51.29 52.99 | 57.07 58.97 61.76 63.47 65.16 66.96 68.74 70.64 72.44 73.94 75.64 77.53 | 80.92 82.61 85.41 87.2 88.89 90.69 92.3 94.2 95.89 97.59 99.48 101.2" a'-\tweak extra-offset #'(0 . -0.755) ^3 f'^1 e'!^2 f'^1 a' f' \once \override Beam.positions = #'(-1.90 . -2.00) bes'-\tweak extra-offset #'(-0.206 . -0.618) ^4 f'^1 e'^2 f'^1 bes' f' |
          \once \override Beam.positions = #'(-1.91 . -2.01) c''-\tweak extra-offset #'(0.206 . -0.686) ^5 f'^1 e'!^2 f'^3 g'^4 f'^3 \once \override Beam.positions = #'(-2.01 . -1.91) e' f' g' f' e'^2 f'^1 |
          \once \override Beam.positions = #'(-2.01 . -2.01) a'^3 f' e'! f' a' f' \once \override Beam.positions = #'(-2.10 . -2.00) bes'_\tweak extra-offset #'(-0.34 . -1.27) _\markup{\italic"cresc."} f' e' f' bes' f' |
          \once \override Beam.positions = #'(-2.11 . -2.01) c'' f'^1 e'!^2 f' g' f' \once \override Beam.positions = #'(-2.01 . -2.01) e' f' g' f' e' f'^1 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 25.85) (alignment-distances . (9.19))) \euterpes-bars "29.83 54.51 77.96 103.51" \euterpes-places "9.3 11 13.7 15.39 16.88 18.59 20.09 21.79 23.29 24.98 26.48 28.18 | 31.78 33.58 36.17 37.77 39.37 41.07 43.57 45.16 47.76 49.36 51.06 52.56 | 56.44 58.05 59.95 61.25 62.95 64.54 67.24 68.84 70.44 71.84 74.61 76.43 | 79.53 81.13 83.72 85.42 88.12 89.82 92.22 93.71 96.21 97.81 100.3 101.9" c''^5-\tweak extra-offset #'(-0.45 . -0.96) \f f'^1 e'!^2 f' c'' f' \once \override Beam.positions = #'(-1.90 . -1.90) d'' f'^1 e' f' d'' f' |
          es''! f' e'! f' c''^3 f' es''!-\tweak extra-offset #'(0 . -1.03) ^5 f' e'! f' c''^3 f' |
          es''!-\tweak extra-offset #'(0.069 . -0.892) ^5 f' d''_\tweak extra-offset #'(1.41 . -0.93) _\markup{\italic"dim."} f' c'' f' b'!^4 f' c''^5 f' bes'!^4 f' |
          a'^3 f'^1 e'! f'^1 ges'^2 f' g'!^2 f' as'-\tweak extra-offset #'(0.069 . -0.892) ^3 f' a'! f' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 51.18) (alignment-distances . (9.31))) \euterpes-bars "31.23 55.25 78.73 103.5" \euterpes-places "9.216 11.11 12.99 14.78 16.47 18.37 20.26 21.95 23.74 25.73 27.52 29.22 | 32.9 34.81 36.61 38.42 40.23 41.94 43.85 45.66 47.46 49.37 51.28 53.08 | 56.88 58.78 60.68 62.38 64.38 66.18 67.88 69.78 71.48 73.47 75.28 77.07 | 80.16 82.01 84.65 86.37 88.17 89.77 91.66 93.36 96.26 97.88 99.68 101.3" \shape #'(((0.33 . 0.04) (-3.19 . 0.71) (2.76 . 0.78) (0.06 . -0.38)) ((-0.05 . -0.85) (-3.66 . -0.50) (-3.39 . 5.27) (0.03 . 1.28)) ((0.16 . 1.56) (-2.35 . 1.63) (0.82 . 1.73) (0.06 . 0.31)) ((0.94 . 1.37) (40.80 . 1.79) (3.74 . 5.31) (-0.55 . -4.32))) Slur bes'^3)(-\tweak extra-offset #'(-0.48 . -1.34) \p f'^1 a'-\tweak extra-offset #'(0 . -1.304) ^2 f' bes' f' a' f' bes' f' a' f' |
          bes'^3 f' a' f' bes' f' a' f' bes' f' a' f' |
          bes' f' a' f' bes' f' c''_\tweak extra-offset #'(-0.17 . -1.58) _\markup{\italic"cresc."} f' bes' f' c'' f' |
          d'' f' cis'' f' d'' f' bes'^2 f' c''! f' d'' f' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 72.58) (alignment-distances . (9.36))) \euterpes-bars "29.92 52.63 76.52 103.5" \euterpes-places "9.105 11 12.6 14.4 16.1 17.8 19.5 21.4 22.9 24.6 26.49 28.29 | 31.74 33.51 35.18 36.86 38.62 40.3 42.07 43.74 45.42 47.18 48.95 50.62 | 54.19 55.79 57.67 59.38 60.98 62.68 64.48 67.38 68.88 70.68 72.38 74.28 | 78.41 81.09 83.03 84.97 86.82 88.86 91.63 93.65 95.51 97.36 99.31 101.3" es''-\tweak extra-offset #'(-0.93 . -0.69) \sf \once \override Hairpin.shorten-pair = #'(1.4 . -0.6) \once \override Hairpin.height = #0.55 f'-\tweak extra-offset #'(-1.38 . -1.28) \> d'' f' c'' f'\! d'' f' c'' f' bes' f' |
          \voiceOne \oneVoice es''-\tweak extra-offset #'(-0.65 . -0.55) \sf \once \override Hairpin.height = #0.55 \once \override Hairpin.shorten-pair = #'(0.0 . -3.0) f'-\tweak extra-offset #'(-3.09 . 0) \> d'' f' c'' f'\! d'' f' c'' f' bes' f' |
          \oneVoice a'^2-\tweak extra-offset #'(-0.1 . -1.13) \p f' c''-\tweak extra-offset #'(-0.137 . -1.098) ^4 f' a' f' \once \override Beam.positions = #'(-2.01 . -2.01) g'^2 e'! bes'-\tweak extra-offset #'(-0.069 . -1.167) ^4 e' g' e' |
          \voiceOne \oneVoice \once \override Beam.positions = #'(-2.01 . -1.91) f'^3 e'!^2 g' f' e' f' \once \override Beam.positions = #'(-2.81 . -2.81) es'!^2 f' d'-\tweak extra-offset #'(0 . -0.343) ^2 f'-\tweak extra-offset #'(0.206 . -1.098) ^5 c'-\tweak extra-offset #'(0.069 . -1.854) ^1 f' |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 98.84) (alignment-distances . (9.16))) \euterpes-bars "31.38 55.56 79.05 103.51" \euterpes-places "9.103 10.9 12.8 14.8 16.6 18.5 20.3 22.2 24.18 25.98 27.88 29.78 | 32.88 34.78 36.68 38.58 40.38 42.18 44.08 45.98 47.88 49.78 51.48 53.38 | 56.87 58.57 60.37 62.07 63.96 65.76 67.56 69.26 72.16 73.95 75.65 77.46 | 80.56 82.36 85.26 86.96 88.85 90.54 92.24 94.05 95.85 97.75 99.85 101.9" \oneVoice \once \override Beam.positions = #'(-3.40 . -3.60) bes-\tweak extra-offset #'(-0.137 . -1.236) ^2 f'-\tweak extra-offset #'(0.069 . -0.618) ^5 a-\tweak extra-offset #'(0.069 . -1.579) ^1 f' bes f' \once \override Beam.positions = #'(-3.40 . -3.50) a f' bes f' a f' |
          \once \override Beam.positions = #'(-3.40 . -3.40) bes_\tweak extra-offset #'(-0.14 . -0.51) _\markup{\italic"cresc."} f' a f' bes f' \once \override Beam.positions = #'(-3.50 . -3.50) a f' bes f' a f' |
          \once \override Beam.positions = #'(-3.50 . -3.70) bes f' a f' bes f' c'-\tweak extra-offset #'(-0.069 . -0.481) ^1 f' b!-\tweak extra-offset #'(-0.069 . -0.481) ^2 f' c'-\tweak extra-offset #'(0 . -0.481) ^1 f' |
          \once \override Beam.positions = #'(-2.71 . -2.61) d'-\tweak extra-offset #'(0.137 . -0.412) ^3 f'^5 cis'-\tweak extra-offset #'(0 . -0.412) ^2 f'^5 d'^1 f'^3 \once \override Beam.positions = #'(-2.00 . -1.80) d' bes' d' bes' d' bes' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.47) (Y-offset . 120.39) (alignment-distances . (10.10))) \euterpes-bars "32.85 58.48 81.57 102.61" \euterpes-places "9.115 11.11 13.11 15.01 16.91 19.01 20.81 22.81 24.81 26.71 28.61 30.51 | 34.9 36.9 38.7 40.8 42.7 44.5 46.5 48.6 50.5 52.3 54.4 56.3 | 60.57 62.29 64.09 65.69 67.48 69.18 70.98 72.69 74.49 76.19 77.78 79.68 | 83.08 84.99 86.83 88.7 90.4 92.31 94.12 97.33 99.94" es'-\tweak extra-offset #'(-1.75 . -0.65) \f bes' es' bes' es' bes' <d' f'> bes' <d' f'> bes' <d' f'> bes' |
          <des' g'>^1^3 bes' <des' g'> bes' <des' g'> bes' <bes des'>-\tweak extra-offset #'(0.137 . -0.549) ^1-\tweak extra-offset #'(0 . -1.442) ^2-\tweak extra-offset #'(-1.06 . -0.07) \ff g' <bes des'> g' <bes des'> g' |
          \once \override Beam.positions = #'(-2.80 . -2.90) <bes d'!>-\tweak extra-offset #'(0 . -0.481) ^1-\tweak extra-offset #'(-0.137 . -1.098) ^2 f'^4 <bes d'> f' <bes d'> f'^5 \stemUp \once \override Beam.positions = #'(2.50 . 2.50) a-\tweak extra-offset #'(0.755 . -1.098) ^1 f-\tweak extra-offset #'(0.549 . -0.892) ^2 g-\tweak extra-offset #'(0.412 . -0.892) ^3 f a-\tweak extra-offset #'(-1.03 . -0.755) ^1 f |
          \oneVoice \stemUp \once \override Beam.positions = #'(2.70 . 0.51) bes-\tweak extra-offset #'(0.755 . -0.275) ^4[ f-\tweak extra-offset #'(0.412 . -0.412) ^2 d-\tweak extra-offset #'(0.343 . -0.481) ^1 \change Staff = "staff2" bes,-\tweak extra-offset #'(0.206 . -0.481) ^4 f,-\tweak extra-offset #'(0.204 . 0.79) ^2 d,-\tweak extra-offset #'(0.069 . 0.824) ^1] bes,,8^2^\tweak extra-offset #'(-0.53 . -0.08) ^.) \change Staff = "staff1" r r |
          \bar "|."
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          } s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef treble \key bes \major \repeat volta 2 { d'8^\tweak extra-offset #'(0 . 0) ^._1 es'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . 0.343) _2 d'^\tweak extra-offset #'(0 . 0) ^._1 \once \override Beam.positions = #'(-1.81 . -2.01) es'^\tweak extra-offset #'(0 . 0) ^._2 d'^\tweak extra-offset #'(0 . 0) ^._1 es'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.275 . 0.343) _2 |
          d'^\tweak extra-offset #'(0 . 0) ^. es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-2.01 . -2.11) es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. es'^\tweak extra-offset #'(0 . 0) ^. |
          d'^\tweak extra-offset #'(0 . 0) ^. c'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. a_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.206 . 0.343) _4 g_\tweak extra-offset #'(0 . 0) _. a_\tweak extra-offset #'(0 . 0) _. |
          \once \override Beam.positions = #'(2.70 . 2.80) bes_\tweak extra-offset #'(0 . 0) _._3 a_\tweak extra-offset #'(0 . 0) _. bes_\tweak extra-offset #'(0 . 0) _. \once \override Beam.positions = #'(-1.99 . -3.01) d'^\tweak extra-offset #'(0 . 0) ^. c'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.59 . -3.21) c'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . -0.343) ^2 bes^\tweak extra-offset #'(0 . 0) ^. a^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-3.01 . -1.99) bes^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.275 . -0.343) ^3 c'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.69 . -3.41) c'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. a^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-3.21 . -2.19) bes^\tweak extra-offset #'(0 . 0) ^. c'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(3.20 . 2.31) c'_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(-0.069 . 0.824) _2 a_\tweak extra-offset #'(0 . 0) _._1 f_\tweak extra-offset #'(0 . 0) _._2 c_\tweak extra-offset #'(0 . -0.43) _.-\tweak extra-offset #'(0 . -0.07) _5 g_\tweak extra-offset #'(0 . 0) _._2 bes_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.137 . 0.343) _1 |
          <f a>_\tweak extra-offset #'(0 . 0) _._1_3 r r r4 r8 |
          \once \override Beam.positions = #'(1.11 . 1.01) d_\tweak extra-offset #'(0 . -0.36) _._3 es_\tweak extra-offset #'(0 . -0.34) _. d_\tweak extra-offset #'(0 . -0.57) _. es_\tweak extra-offset #'(0 . -0.4) _. d_\tweak extra-offset #'(0 . -0.49) _. es_\tweak extra-offset #'(0 . -0.43) _. |
          \once \override Beam.positions = #'(1.01 . 0.91) d_\tweak extra-offset #'(0 . -0.62) _. es_\tweak extra-offset #'(0 . -0.41) _. d_\tweak extra-offset #'(0 . -0.58) _. es_\tweak extra-offset #'(0 . -0.47) _. d_\tweak extra-offset #'(0 . 0) _. es_\tweak extra-offset #'(0 . -0.5) _. |
          \once \override Beam.positions = #'(0.19 . -0.20) d_\tweak extra-offset #'(0 . 0) _._1 c_\tweak extra-offset #'(0 . -0.55) _. bes,_\tweak extra-offset #'(0 . -0.43) _. \clef bass \once \override Beam.positions = #'(-1.89 . -1.89) a,^\tweak extra-offset #'(0 . 0) ^._4 g,^\tweak extra-offset #'(0 . 0) ^. a,^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-1.11 . -1.11) bes,^\tweak extra-offset #'(0 . 0) ^._3 a,^\tweak extra-offset #'(0 . 0) ^. bes,^\tweak extra-offset #'(0 . 0) ^. d^\tweak extra-offset #'(0 . 0.35) ^. c^\tweak extra-offset #'(0 . 0) ^. bes,^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.11 . -0.79) <f, c>^\tweak extra-offset #'(0 . 0) ^. bes,^\tweak extra-offset #'(0 . 0.43) ^. a,^\tweak extra-offset #'(0 . 0.32) ^. \once \override Beam.positions = #'(-0.19 . 0.20) bes,^\tweak extra-offset #'(0 . 0.32) ^. c^\tweak extra-offset #'(0 . 0.33) ^. d^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.31 . -0.99) <f, c>^\tweak extra-offset #'(0 . 0.37) ^. bes,^\tweak extra-offset #'(0 . 0) ^. a,^\tweak extra-offset #'(0 . 0.39) ^.-\tweak extra-offset #'(-0.275 . 0.343) _4 \once \override Beam.positions = #'(-0.39 . 0.20) bes,^\tweak extra-offset #'(0 . 0.33) ^.-\tweak extra-offset #'(-0.069 . 0.481) _3 c^\tweak extra-offset #'(0 . 0) ^. d^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.39 . -1.01) es,^\tweak extra-offset #'(0 . 0) ^. g,^\tweak extra-offset #'(0 . 0) ^. c^\tweak extra-offset #'(0 . 0) ^. f,^\tweak extra-offset #'(0 . 0) ^. c^\tweak extra-offset #'(0 . 0.46) ^. es^\tweak extra-offset #'(0 . 0.36) ^. |
          <bes, d>^\tweak extra-offset #'(0 . 0.48) ^. r r r4 r8 |
          } \clef treble a_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.137 . 0.412) _1 gis_\tweak extra-offset #'(0 . 0) _. a_\tweak extra-offset #'(0 . 0) _. \once \override Beam.positions = #'(1.69 . 1.69) f_\tweak extra-offset #'(0 . 0) _._2 e!_\tweak extra-offset #'(0 . -0.48) _. f_\tweak extra-offset #'(0 . -0.31) _. |
          g!_\tweak extra-offset #'(0 . 0) _._1 fis_\tweak extra-offset #'(0 . 0) _. g_\tweak extra-offset #'(0 . 0) _. e!_\tweak extra-offset #'(0 . -0.49) _. dis_\tweak extra-offset #'(0 . -0.7) _. e_\tweak extra-offset #'(0 . -0.5) _. |
          c_\tweak extra-offset #'(0 . -0.6) _. bes_\tweak extra-offset #'(0 . 0) _._2 a_\tweak extra-offset #'(0 . 0) _._1 \once \override Beam.positions = #'(2.11 . 1.09) g_\tweak extra-offset #'(0 . 0) _. f!_\tweak extra-offset #'(0 . -0.31) _. e!_\tweak extra-offset #'(0 . -0.44) _. |
          f_\tweak extra-offset #'(0 . 0) _. f_\tweak extra-offset #'(0 . 0) _. g_\tweak extra-offset #'(0 . 0) _. a_\tweak extra-offset #'(0 . 0) _. gis_\tweak extra-offset #'(0 . 0) _. a_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.069 . 0.343) _1 |
          \once \override Beam.positions = #'(-2.70 . -2.80) bes^\tweak extra-offset #'(0 . 0) ^._2 d'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. a_\tweak extra-offset #'(0 . 0) _._3 f_\tweak extra-offset #'(0 . -0.4) _. a_\tweak extra-offset #'(0 . 0) _. |
          bes^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. a_\tweak extra-offset #'(0 . -0.33) _. f_\tweak extra-offset #'(0 . -0.42) _. a_\tweak extra-offset #'(0 . -0.37) _. |
          \voiceOne \shape #'((0.31 . -0.20) (0.61 . -0.47) (-0.06 . -0.70) (0.02 . -0.38)) Slur bes,^( g)^\tweak extra-offset #'(-0.53 . 0.11) ^. g^\tweak extra-offset #'(-0.53 . 0.11) ^. \once \override Beam.positions = #'(2.20 . 2.90) \shape #'((0.23 . 0.12) (0.93 . -0.17) (0.06 . -0.37) (0.11 . -0.09)) Slur c^( bes)^\tweak extra-offset #'(-0.53 . 0.11) ^. bes^\tweak extra-offset #'(-0.53 . 0.11) ^. |
          \oneVoice <f a>_\tweak extra-offset #'(0 . -0.38) _. r r r4 r8 |
          \once \override Beam.positions = #'(-2.21 . -2.31) <c' es'!>^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . 0.354) _1-\tweak extra-offset #'(-0.069 . 0.412) _2[ r <c' es'>^\tweak extra-offset #'(0 . 0) ^.] <bes d'>^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.206 . 0.36) _1-\tweak extra-offset #'(-0.206 . 0.481) _3[ r <bes d'>^\tweak extra-offset #'(0 . 0) ^.] |
          <f a c'>_\tweak extra-offset #'(0 . 0) _. r r r4 r8 |
          \once \override Beam.positions = #'(-2.31 . -2.31) <c' es'!>^\tweak extra-offset #'(0 . 0) ^.[ r <c' es'>^\tweak extra-offset #'(0 . 0) ^.] <bes d'>^\tweak extra-offset #'(0 . 0) ^.[ r <bes d'>^\tweak extra-offset #'(0 . 0) ^.] |
          <f a c'>_\tweak extra-offset #'(0 . -0.33) _. r r r4 r8 |
          <f a>4-\tweak extra-offset #'(0.069 . -0.481) _5 <f a>8_\tweak extra-offset #'(0 . 0) _. <f bes>4 <f bes>8_\tweak extra-offset #'(0 . -0.44) _. |
          \voiceOne \shape #'((0.40 . -2.77) (0.27 . -3.59) (-1.20 . -3.21) (-0.87 . -3.29)) Slur c'4^( a8)^\tweak extra-offset #'(-0.53 . 0.11) ^. \shape #'((0.49 . -2.84) (0.22 . -3.67) (-1.79 . -3.25) (-1.62 . -3.43)) Slur c'4^( a8)^\tweak extra-offset #'(-0.53 . 0.11) ^. |
          \oneVoice <f c'>_\tweak extra-offset #'(0 . -0.53) _. r r r4 r8 |
          R2. |
          d'8^\tweak extra-offset #'(0 . 0) ^._3 es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-2.11 . -2.11) es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. es'^\tweak extra-offset #'(0 . 0) ^. |
          d'^\tweak extra-offset #'(0 . 0) ^. es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-2.01 . -2.01) es'^\tweak extra-offset #'(0 . 0) ^. d'^\tweak extra-offset #'(0 . 0) ^. es'^\tweak extra-offset #'(0 . 0) ^. |
          \once \override Beam.positions = #'(-2.19 . -3.21) d'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.343 . -0.137) _1 c'^\tweak extra-offset #'(0 . 0) ^. bes^\tweak extra-offset #'(0 . 0) ^. a_\tweak extra-offset #'(0 . 0) _._4 g_\tweak extra-offset #'(0 . 0) _. a_\tweak extra-offset #'(0 . 0) _. |
          \once \override Beam.positions = #'(2.80 . 2.80) bes_\tweak extra-offset #'(0 . 0) _._3 a_\tweak extra-offset #'(0 . 0) _. bes_\tweak extra-offset #'(0 . 0) _. d_\tweak extra-offset #'(0 . -0.47) _.-\tweak extra-offset #'(0.069 . -0.481) _2 c_\tweak extra-offset #'(0 . -0.4) _. bes,_\tweak extra-offset #'(0 . -0.48) _. |
          \voiceOne \oneVoice \stemUp \once \override Beam.positions = #'(0.80 . 1.81) \shape #'((0.14 . -0.28) (0.42 . -0.47) (-0.05 . -0.84) (0.31 . -0.47)) Slur a,^( f)^\tweak extra-offset #'(-0.53 . 0.11) ^. f^\tweak extra-offset #'(-0.53 . 0.11) ^. \once \override Beam.positions = #'(-0.40 . 0.09) bes,_\tweak extra-offset #'(0 . -0.42) _. c_\tweak extra-offset #'(0 . -0.39) _. d_\tweak extra-offset #'(0 . -0.43) _. |
          \stemUp \once \override Beam.positions = #'(0.80 . 1.71) \shape #'((0.06 . -0.34) (0.60 . -0.20) (0.21 . -0.72) (0.42 . -0.35)) Slur a,^( f)^\tweak extra-offset #'(-0.53 . 0.11) ^. f^\tweak extra-offset #'(-0.53 . 0.11) ^. \once \override Beam.positions = #'(-0.30 . 0.09) bes,_\tweak extra-offset #'(0 . -0.39) _. c_\tweak extra-offset #'(0 . -0.51) _. d_\tweak extra-offset #'(0 . -0.43) _. |
          \oneVoice \stemUp \once \override Beam.positions = #'(2.01 . 2.21) c_\tweak extra-offset #'(0 . -0.55) _. a_\tweak extra-offset #'(0 . 0) _. f_\tweak extra-offset #'(0 . 0) _. c_\tweak extra-offset #'(0 . -0.55) _. g_\tweak extra-offset #'(0 . 0) _. bes_\tweak extra-offset #'(0 . 0) _. |
          <f a>_\tweak extra-offset #'(0 . -0.36) _. r r r4 r8 |
          <d f>-\tweak extra-offset #'(0.481 . -0.365) ^3-\tweak extra-offset #'(0.481 . -0.481) ^1_\tweak extra-offset #'(0 . -0.31) _. <es f>_\tweak extra-offset #'(0.53 . -0.28) _. <d f>_\tweak extra-offset #'(0 . -0.45) _. <es f>_\tweak extra-offset #'(0.53 . -0.3) _. <d f>_\tweak extra-offset #'(0 . -0.37) _. <es f>_\tweak extra-offset #'(0.53 . 0.11) _. |
          \once \override Beam.positions = #'(1.71 . 1.61) <d f>_\tweak extra-offset #'(0 . -0.5) _. <es f>_\tweak extra-offset #'(0.53 . 0.11) _. <d f>_\tweak extra-offset #'(0 . -0.53) _. \once \override Beam.positions = #'(1.71 . 1.61) <es f>_\tweak extra-offset #'(0.53 . -0.45) _. <d f>_\tweak extra-offset #'(0 . -0.52) _. <es f>_\tweak extra-offset #'(0.53 . -0.45) _. |
          \clef bass \stemDown \once \override Beam.positions = #'(-0.00 . -0.39) d^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . 0.892) _2 c^\tweak extra-offset #'(0 . 0) ^._1 bes,^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-1.99 . -1.99) a,^\tweak extra-offset #'(0 . 0) ^. gis,^\tweak extra-offset #'(0 . 0) ^. a,^\tweak extra-offset #'(0 . 0) ^. |
          \voiceOne s4. \once \override Beam.positions = #'(4.01 . 4.50) \shape #'((0.48 . 0.25) (0.87 . -0.08) (0.15 . -0.31) (-0.01 . -0.11)) Slur as,8-\tweak extra-offset #'(0.961 . 0.549) ^3^( bes,)^\tweak extra-offset #'(-0.53 . 0.11) ^.-\tweak extra-offset #'(0.618 . -0.412) ^1 bes,^\tweak extra-offset #'(-0.53 . 0.11) ^.-\tweak extra-offset #'(0.549 . -0.069) ^1 |
          \once \override Beam.positions = #'(4.20 . 4.80) \shape #'((0.82 . 0.26) (1.17 . -0.12) (0.31 . -0.44) (0.22 . -0.27)) Slur g,-\tweak extra-offset #'(0.892 . 0.206) ^2^( bes,)^\tweak extra-offset #'(-0.53 . 0.19) ^. bes,^\tweak extra-offset #'(-0.53 . 0.11) ^. \once \override Beam.positions = #'(4.20 . 4.69) \shape #'((0.60 . 0.26) (1.35 . -0.15) (0.62 . -0.48) (0.40 . -0.35)) Slur f,-\tweak extra-offset #'(0.824 . 0.481) ^3^( bes,)^\tweak extra-offset #'(-0.53 . 0.11) ^. bes,^\tweak extra-offset #'(-0.53 . 0.2) ^. |
          \shape #'((0.29 . -0.01) (1.14 . -0.07) (1.40 . -1.25) (-0.11 . -0.79)) Slur \once \override Beam.positions = #'(4.00 . 4.50) e,!-\tweak extra-offset #'(0.892 . 0.206) ^4^( bes,)^\tweak extra-offset #'(-0.53 . 0.11) ^. bes,^\tweak extra-offset #'(-0.53 . 0.29) ^. \once \override Beam.positions = #'(2.50 . 3.01) \shape #'((0.31 . 0.06) (0.60 . -0.19) (-0.07 . -0.32) (0.25 . 0.05)) Slur e,,!^( e,)^\tweak extra-offset #'(-0.53 . 0.11) ^. e,^\tweak extra-offset #'(-0.53 . 0.22) ^. |
          \once \override Beam.positions = #'(2.71 . 3.40) \shape #'((0.18 . 0.19) (0.75 . -0.03) (0.23 . -0.19) (0.19 . 0.09)) Slur f,,^( f,)^\tweak extra-offset #'(-0.53 . 0.11) ^. f,^\tweak extra-offset #'(-0.53 . 0.11) ^. \once \override Beam.positions = #'(2.61 . 3.09) f,,^( <c, es,!>)^\tweak extra-offset #'(-0.53 . 0.11) ^. <c, es,>^\tweak extra-offset #'(-0.53 . 0.26) ^. |
          \oneVoice \stemDown <bes,, d,>^\tweak extra-offset #'(0 . 0) ^. bes,,\rest \shape #'((-0.25 . -0.22) (0.89 . -0.60) (-0.03 . 0.67) (-0.64 . 0.27)) Slur \once \override Beam.positions = #'(-5.30 . -5.79) f,,16-\tweak extra-offset #'(-0.412 . 0.069) _1_([ d,,-\tweak extra-offset #'(-0.247 . 0.371) _2] bes,,,8_\tweak extra-offset #'(0.53 . 0.11) _.-\tweak extra-offset #'(-0.275 . 0.481) _4) d,\rest d,\rest |
        }
        \new Voice {
          \repeat volta 2 { s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          } s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          \voiceTwo bes,4. c |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          f4. f |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          a,4. s |
          a,4. s |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          \once \override Beam.positions = #'(-1.41 . -1.21) bes,8^\tweak extra-offset #'(0 . 0) ^._2 a,^\tweak extra-offset #'(0 . 0) ^._3 bes,^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.412 . 0.137) _2 as,4. |
          g,4. f, |
          e,!4. e,,! |
          f,,4. f,, |
          s2. |
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
