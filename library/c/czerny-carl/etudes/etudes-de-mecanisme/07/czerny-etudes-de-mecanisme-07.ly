\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 7, pages 12 and 13 of the print.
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

#(set-global-staff-size 21)

\paper {
  first-page-number = 12
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.08 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #0.65 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.49 \fill-line { \concat { \hspace #0.19 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.65 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.19 \fill-line { \concat { \hspace #1.51 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 2.83\mm
  bottom-margin = 14.97\mm
  left-margin = 16.68\mm
  right-margin = 15.58\mm
  indent = 11.18\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "7." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #1 \once \override Score.MetronomeMark.extra-offset = #'(-0.95 . -0.64) \tempo \markup \concat { \bold "Vivace." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {2} #1 \fontsize #-1 " = 76.)" } } \once \override Score.TimeSignature.space-alist.first-note = #'(fixed-space . 6) \autoBreaksOff \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.87) (Y-offset . 6.32) (alignment-distances . (10.54))) \euterpes-bars "52.58 98.29" \euterpes-places "9.372 12.18 14.99 17.7 20.3 23.11 25.91 28.53 31.34 33.94 36.64 39.46 42.07 44.98 47.48 50.28 | 54.5 57.1 59.9 62.6 65.39 68.1 70.8 73.59 76.39 79.09 81.99 84.59 87.39 90.19 92.79 95.48" \once \override DynamicLineSpanner.Y-offset = #-4.52 c''8-\tweak extra-offset #'(-1.4 . -1.8) -3-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(-1.59 . 0) \f r c''-\tweak extra-offset #'(0 . 0) -. r c''-\tweak extra-offset #'(0 . 0.4) \staccato r c''-\tweak extra-offset #'(0 . 0) -. r |
          \once \override Slur.height-limit = #3.2 \override Fingering.avoid-slur = #'inside \shape #'((-0.20 . -1.30) (4.30 . -2.04) (-2.14 . -1.87) (-0.13 . -1.91)) Slur e''4-5(-\tweak extra-offset #'(0.27 . 0.31) -> \once \override Beam.positions = #'(0.09 . -1.00) d''16 c'' b' a'-1 g'2-\tweak extra-offset #'(0.088 . 1) -3) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.87) (Y-offset . 38.78) (alignment-distances . (11.87))) \euterpes-bars "39.09 71.84 104.33" \euterpes-places "6.205 8.107 10.11 12.02 13.92 16.01 18.02 19.93 21.83 23.83 25.73 27.73 29.63 31.73 33.63 35.64 | 40.64 42.45 44.55 46.45 48.55 50.45 52.35 54.36 56.35 58.36 60.26 62.16 64.06 66.27 68.07 70.07 | 73.4 75.28 77.33 79.39 81.26 83.23 85.29 87.15 89.21 91.09 92.96 94.84 96.81 98.67 100.6 102.5" \acciaccatura { \once \override Stem.length = #3.4 g'8 } f'8-\tweak extra-offset #'(0 . 0) -. r e'-\tweak extra-offset #'(0 . 0) -. r \acciaccatura { \once \override Stem.length = #3.4 g'8 } f'8-\tweak extra-offset #'(0 . 0) -. r e'-\tweak extra-offset #'(0 . 0) -. r |
          \voiceOne \oneVoice \shape #'((0.65 . -2.29) (1.41 . -2.77) (0.16 . -2.01) (0.10 . -2.08)) Slur e'2-2(-\tweak extra-offset #'(0.25 . 0.4) -> d'4)-\tweak extra-offset #'(0 . 0) -. r |
          \oneVoice d'8-2-\tweak extra-offset #'(0 . 0) -. r d'-\tweak extra-offset #'(0 . 0) -. r d'-\tweak extra-offset #'(0 . 0) -. r d'-\tweak extra-offset #'(0 . 0) -. r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.87) (Y-offset . 64.67) (alignment-distances . (12.12))) \euterpes-bars "37.66 71.74 102.87" \euterpes-places "6.113 8.207 10.11 12.12 14.22 16.21 18.11 20.02 22.02 24.02 25.93 28.03 29.93 31.93 33.94 35.94 | 39.34 41.24 43.33 45.34 47.15 49.15 52.14 54.14 56.05 58.05 60.06 62.06 64.06 65.96 67.96 69.96 | 73.69 75.49 77.47 79.26 81.34 83.23 85.39 87.2 89.18 91.85 93.93 95.73 97.72 99.69 101.6" \shape #'((0.36 . -1.32) (1.58 . -1.26) (-2.20 . 0.12) (-0.11 . 0.26)) Slur g'4-\tweak extra-offset #'(0 . 0.481) -5( \once \override Beam.positions = #'(-1.40 . -2.61) f'16 e' d' c' c''2)-\tweak extra-offset #'(0.34 . -0.31) -> |
          <d' b'-5>8-\tweak extra-offset #'(0 . 0.35) -. r <c' a'-4>-\tweak extra-offset #'(0 . 0.37) -. r <b g'-5>-\tweak extra-offset #'(0 . 0) -. r <a fis'-4>-\tweak extra-offset #'(0 . 0) -. r |
          <b g'-5>2 r8 \once \override Beam.positions = #'(-0.80 . -0.80) \shape #'(((0.61 . 0.34) (1.30 . 0.29) (-0.73 . 0.67) (0.54 . 0.55)) ((2.55 . 0.00) (2.54 . -0.35) (0.81 . -1.31) (-0.03 . -0.95))) Slur b'16-2( g' d''-4 g' b' g' |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.87) (Y-offset . 93.28) (alignment-distances . (11.56))) \euterpes-bars "37.84 69.06 104.33" \euterpes-places "8.481 10.3 12.12 13.94 15.76 17.58 19.58 21.49 23.31 25.12 26.94 28.76 30.76 32.58 34.49 36.31 | 39.5 41.4 43.2 45 47 48.8 50.79 52.59 54.39 56.19 58.09 59.99 61.79 63.59 65.49 67.48 | 73.84 75.89 77.86 79.91 81.59 83.65 85.51 87.38 89.34 91.4 93.26 95.13 97.01 98.96 100.8 102.7" \once \override DynamicLineSpanner.Y-offset = #-5.09 f''!8-\tweak extra-offset #'(-0.069 . 1.236) -5)-\tweak extra-offset #'(0 . 0.45) -.-\tweak extra-offset #'(-1.2 . 0.21) \f r d''-\tweak extra-offset #'(0 . 0.412) -4-\tweak extra-offset #'(0 . 0.41) -. r b'-2-\tweak extra-offset #'(0 . 0.34) -. r f'-1-\tweak extra-offset #'(0 . 0) -. r |
          e'8-2-\tweak extra-offset #'(0 . 0) -. r <c' f' a'>-\tweak extra-offset #'(0 . 0) -. r <c' e' g'>2-^ |
          \appoggiatura { \once \override Beam.positions = #'(5.84 . 6.94) g'32 b' d'' } \once \override DynamicLineSpanner.Y-offset = #-4.83 f''8-\tweak extra-offset #'(0 . 0.35) -.-\tweak extra-offset #'(-1.44 . 0.17) \sf r d''-\tweak extra-offset #'(0 . 0.39) -. r b'-\tweak extra-offset #'(0 . 0) -. r f'-\tweak extra-offset #'(0 . 0) -. r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.87) (Y-offset . 120.40) (alignment-distances . (11.59))) \euterpes-bars "36.66 70.39 104.33" \euterpes-places "6.193 8.19 10.09 11.99 13.88 15.97 17.67 19.77 21.47 23.66 25.47 27.37 29.27 31.26 33.06 35.06 | 38.76 41.15 43.05 45.05 46.95 48.84 50.84 52.84 54.54 57.14 59.03 60.94 62.84 64.83 66.72 68.72 | 72.1 74.81 76.71 78.62 80.52 82.51 84.51 86.41 88.01 90.9 92.89 94.89 96.79 98.79 100.6 102.3" e'8-\tweak extra-offset #'(0 . 0) -. r <c' f' a'>-\tweak extra-offset #'(0 . 0) -. r <c' e' g'>2-^ |
          \shape #'((0.23 . -1.20) (4.21 . -0.89) (1.92 . -2.39) (0.26 . -1.69)) Slur <b e' gis'-\tweak extra-offset #'(-0.069 . 0.824) -4>4(-\tweak extra-offset #'(0 . 0) -.\p <b e' gis'>-\tweak extra-offset #'(0 . 0) -. <b e' gis'>)-\tweak extra-offset #'(0 . 0) -. \shape #'((0.51 . -1.89) (2.47 . -1.03) (1.10 . -1.62) (0.32 . -1.57)) Slur <b e' gis'>( |
          <c' e' a'-\tweak extra-offset #'(0.137 . 0.824) -5>8)-\tweak extra-offset #'(0 . 0) -. r <a' c''>-\tweak extra-offset #'(0 . 0.5) -.-\tweak extra-offset #'(0 . 0.343) ^2-\tweak extra-offset #'(0 . 0.343) ^4 r <c'' e''>2-\tweak extra-offset #'(0.76 . 0.21) ->-\tweak extra-offset #'(0.412 . 0.137) ^4-\tweak extra-offset #'(0.412 . 0.137) ^5 |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 2.51) (alignment-distances . (10.61))) \euterpes-bars "38.39 72.47 104.33" \euterpes-places "6.062 8.584 10.4 12.32 14.23 16.76 18.47 20.49 22.2 24.92 26.63 28.65 30.37 33 34.82 36.73 | 40.26 42.79 44.59 46.51 48.22 50.85 52.66 54.58 56.4 59.02 60.73 62.66 64.48 67.09 68.91 70.82 | 74.15 76.17 77.96 80 81.82 83.74 85.55 87.37 89.29 91.2 93.02 94.94 96.85 98.77 100.6 102.6" \shape #'((0.16 . -0.48) (2.74 . 0.58) (2.29 . -1.43) (0.44 . -1.33)) Slur fis'4-\tweak extra-offset #'(0.069 . 1.236) -2( \once \override Beam.positions = #'(0.50 . 0.01) d''8 c''-\tweak extra-offset #'(0.137 . 0.892) -4)-\tweak extra-offset #'(0 . 0.58) -. \once \override Beam.positions = #'(-0.11 . -2.40) \shape #'((0.41 . -1.17) (0.40 . -1.52) (-0.54 . -1.19) (-0.02 . -1.14)) Slur c''-\tweak extra-offset #'(0.206 . 0.549) -5( a') fis'-\tweak extra-offset #'(0 . 0.41) -. d'-\tweak extra-offset #'(0 . 0) -. |
          \once \override Beam.positions = #'(-2.59 . -1.11) \shape #'((0.28 . 0.16) (2.83 . 1.04) (0.28 . -0.23) (0.30 . 0.31)) Slur cis'8-\tweak extra-offset #'(0.206 . -0.343) -2( d'-1 a'-5 g'-\tweak extra-offset #'(0 . 0.056) -4)-\tweak extra-offset #'(0 . 0.42) -. \once \override Beam.positions = #'(-2.00 . -1.99) \shape #'((0.51 . -1.39) (0.82 . -1.75) (-1.23 . -1.56) (-0.16 . -1.53)) Slur g'-\tweak extra-offset #'(0.137 . 0.412) -4( fis' e' fis' |
          \voiceOne \shape #'(((0.64 . 0.12) (3.52 . 0.38) (-4.30 . 0.81) (0.18 . -1.71)) ((0.01 . -0.60) (2.01 . -0.33) (-8.97 . 1.55) (-0.31 . -0.53))) Slur g'4-\tweak extra-offset #'(0.137 . 1.785) -5)(_\markup { \fontsize #-1 \italic "dolce" } g' a' g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 27.52) (alignment-distances . (10.41))) \euterpes-bars "38.03 71.1 104.33" \euterpes-places "6.048 8.165 9.979 11.89 14.82 16.73 18.55 20.56 22.58 24.39 26.41 28.33 30.35 32.26 34.38 36.3 | 39.82 41.83 43.65 45.67 47.59 49.69 51.61 53.62 55.44 57.45 59.47 61.39 63.31 65.33 67.24 69.26 | 72.58 74.5 76.51 78.53 81.45 83.36 85.27 87.29 89.21 91.42 93.34 95.25 97.17 99.09 101.1 103" g'4-\tweak extra-offset #'(0.206 . 2.265) -5 fis'-\tweak extra-offset #'(-0.069 . 1.922) -4 e'-\tweak extra-offset #'(-0.069 . 1.648) -3 fis' |
          \shape #'(((1.12 . -0.65) (10.30 . 0.86) (-9.32 . 0.20) (-0.02 . -2.30)) ((0.42 . 0.39) (0.30 . 0.13) (-0.21 . -0.02) (-0.30 . 0.12))) Slur g'4)( g' a' g' |
          g'4 fis' e' fis' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 50.93) (alignment-distances . (9.91))) \euterpes-bars "38.11 71.68 104.33" \euterpes-places "6.051 8.06 10.07 12.08 14.08 16.08 17.99 20 21.91 23.82 26.73 28.64 30.55 32.65 34.56 36.57 | 39.77 41.71 44.37 46.41 48.33 50.37 52.29 54.33 56.26 58.19 60.23 62.15 64.09 66.11 68.05 69.98 | 73.22 75.13 77.04 78.96 81.07 83.08 85 87.01 88.93 90.94 92.85 94.87 96.78 98.9 100.8 102.8" \shape #'(((0.98 . -0.50) (1.93 . 0.94) (2.09 . 0.13) (-0.09 . -2.17)) ((0.01 . 0.23) (0.79 . -0.28) (-9.15 . 1.36) (0.32 . -1.67))) Slur g'4)( g' a' a' |
          b'4 b' c'' c'' |
          d''4 d'' e'' e'' |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 74.99) (alignment-distances . (10.00))) \euterpes-bars "37.06 69.69 104.33" \euterpes-places "5.924 8.057 9.97 11.88 13.9 15.92 17.72 19.84 21.64 23.77 25.48 27.59 29.41 31.52 33.43 35.35 | 38.77 40.8 42.71 44.72 46.74 48.55 50.46 52.48 54.28 56.41 58.21 60.23 62.13 64.15 66.06 68.09 | 71.45 73.45 75.46 77.47 79.48 81.49 83.5 85.69 87.78 89.8 91.89 94.18 96.19 98.39 100.5 102.5" \oneVoice \once \override DynamicLineSpanner.Y-offset = #-4.4 f''16-\tweak extra-offset #'(-0.45 . 0.41) \sf g' e'' g' f'' g' d'' g' c''-4 g' b' g' a' g' b' g' |
          \once \override DynamicLineSpanner.Y-offset = #-4.61 c''8-\tweak extra-offset #'(-0.069 . 0.542) -4)-\tweak extra-offset #'(0 . 0.5) -.-\tweak extra-offset #'(-0.31 . 0.07) \f r \revert Fingering.avoid-slur c''-\tweak extra-offset #'(0 . 0.4) -3-\tweak extra-offset #'(0 . 0.54) -. r c''-\tweak extra-offset #'(0 . 0.54) -. r c''-\tweak extra-offset #'(0 . 0.61) -. r |
          \once \override Slur.height-limit = #2.9 \shape #'((0.46 . 0.29) (-1.32 . -0.70) (-3.51 . 1.89) (-0.05 . 1.28)) Slur e''4-5(-> \once \override Beam.positions = #'(0.29 . -0.60) d''16 c'' b' a'-\tweak extra-offset #'(0 . -1.03) -1 g'2-\tweak extra-offset #'(-0.137 . -0.481) -2)-\tweak extra-offset #'(0.41 . -0.93) -> |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 103.84) (alignment-distances . (11.25))) \euterpes-bars "39.61 71.58 104.33" \euterpes-places "6.035 7.953 9.961 11.87 13.95 16.08 17.93 20.11 22.09 24.01 26.12 28.23 30.03 32.25 33.96 36.07 | 41.19 43.2 45.11 46.81 48.91 50.82 52.73 54.54 56.55 58.47 60.27 62.18 64.19 66 68.01 70.01 | 73.32 75.24 77.25 79.16 80.96 83.06 84.97 86.88 88.68 90.7 92.61 94.51 96.32 98.33 100.2 102.2" \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 g'8-3 \revert Fingering.font-size } f'8-2-\tweak extra-offset #'(0 . 0) -. r e'-\tweak extra-offset #'(0 . 0) -. r \acciaccatura { \once \override Stem.length = #3.4 g'8 } f'8-\tweak extra-offset #'(0 . 0) -. r e'-\tweak extra-offset #'(0 . 0) -. r |
          \shape #'((0.89 . -0.89) (0.44 . -1.73) (-1.74 . -0.67) (0.23 . -0.71)) Slur e'2-2(-\tweak extra-offset #'(0.48 . 0.31) -> d'4)-\tweak extra-offset #'(0 . 0) -. r |
          <g' d' b>8-\tweak extra-offset #'(0 . 0) -. r <g' d' b>-\tweak extra-offset #'(0 . 0) -. r <g' d' b>-\tweak extra-offset #'(0 . 0) -. r <g' d' b>-\tweak extra-offset #'(0 . 0) -. r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.88) (Y-offset . 128.02) (alignment-distances . (10.22))) \euterpes-bars "40.94 79.03 102.87" \euterpes-places "6.163 8.821 10.84 12.86 14.96 17.53 19.55 21.66 23.66 26.13 28.24 30.26 32.37 34.75 36.86 38.97 | 42.9 45.57 47.69 49.9 52.05 54.72 56.93 59.05 61.26 63.83 66.04 68.25 70.46 72.94 75.15 77.18 | 80.91 83.98 87.05 90.21 93.37 96.53 99.69" \set fingeringOrientations = #'(left) \shape #'((1.01 . 0.02) (3.32 . 0.15) (-0.59 . -0.51) (0.12 . -0.17)) Slur <c'-1 g'-5>4(-\tweak extra-offset #'(-1.3 . -0.45) \sf \once \override Beam.positions = #'(-1.51 . -2.81) f'16-4 e' d' c' <a'-4 c''-5>8)-\tweak extra-offset #'(0 . 0) -.-> r <f' a'>-\tweak extra-offset #'(0 . 0.49) -. r |
          <e'-1 g'-3>8-\tweak extra-offset #'(0 . 0.32) -. r <d'-2 f'-4>-\tweak extra-offset #'(0 . 0) -. r \unset fingeringOrientations <c' e'>-\tweak extra-offset #'(0 . 0) -.^1^3 r \stemUp <g d'>-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(-0.206 . 1.304) ^1-\tweak extra-offset #'(-0.206 . 1.304) ^5 \stemNeutral r |
          <g c'>8-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(-0.137 . 1.098) ^1-\tweak extra-offset #'(-0.137 . 1.098) ^4 r <e, g, c>-\tweak extra-offset #'(0 . -0.61) -. r <e, g, c>-\tweak extra-offset #'(0 . -0.53) -. r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { \grace s16 s1 |
          s1 |
          s1 |
          \voiceTwo s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          g'16 b d' b g' b d' b a' c' d' c' g' b d' b |
          g'16 a c' a fis' a c' a e' a c' a fis' a c' a |
          g'16 b d' b g' b d' b a' c' d' c' g' b d' b |
          g'16 a c' a fis' a c' a e' a c' a fis' a c' a |
          g'16 b d' b g' b d' b a' c' fis' c' a' c' fis' c' |
          b'16 d' f'! d' b' d' f' d' c'' e' g' e' c'' e' g' e' |
          d''16 g' b' g' d'' g' b' g' e'' g' c'' g' e'' g' c'' g' |
          s1 |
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
        \new Voice {
          \repeat volta 2 { \grace s16 \autoBeamOff s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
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
          \clef bass \repeat volta 2 { \grace s16 \mergeDifferentlyHeadedOn \clef treble \once \override Beam.positions = #'(1.80 . 1.90) \shape #'(((0.66 . 0.82) (-2.85 . 0.49) (-2.28 . 2.33) (-0.02 . -0.89)) ((0.41 . -2.91) (15.76 . 0.88) (-0.62 . 1.35) (-0.02 . -0.61)) ((0.01 . -0.68) (-2.21 . -1.26) (0.68 . 1.04) (-1.03 . 0.07))) Slur c16-\tweak extra-offset #'(0.137 . -0.343) -5( g-\tweak extra-offset #'(0.069 . -1.373) -1 e-\tweak extra-offset #'(0.069 . -1.442) -3 g-\tweak extra-offset #'(0 . -0.343) -1 c-\tweak extra-offset #'(0.137 . -1.03) -5 a-\tweak extra-offset #'(0.069 . -0.892) -1 f-\tweak extra-offset #'(0.137 . -1.098) -2 a-\tweak extra-offset #'(0.137 . -1.03) -1 c g e g c a f a |
          c16 g e g c a f a c g e g c g e g |
          b,16-\tweak extra-offset #'(0.069 . -0.343) -5 g d g c-\tweak extra-offset #'(0.069 . -0.343) -4 g e g b, g d g c g e g |
          \clef bass \once \override Beam.positions = #'(7.01 . 7.01) g,16 e c e \once \override Beam.positions = #'(7.01 . 7.01) g, e c e \once \override Beam.positions = #'(6.49 . 6.49) g, d b, d \once \override Beam.positions = #'(6.39 . 6.49) g, d b, d |
          f,16-3 b, g, b, d,-\tweak extra-offset #'(0.206 . -0.343) -5 b, g, b, f, b, g, b, d, b, g, b, |
          e,16-\tweak extra-offset #'(-0.206 . -2.128) -4 c g, c e, c g, c e, c g, c e, c g, c |
          \once \override Beam.positions = #'(5.49 . 5.39) d,16 b, g, b, \once \override Beam.positions = #'(5.21 . 5.21) d, a, fis, a, \once \override Beam.positions = #'(5.39 . 5.29) d, b, g, b, \once \override Beam.positions = #'(6.11 . 6.11) d, c a, c |
          \once \override Beam.positions = #'(6.39 . 6.39) g,16 d b, d \once \override Beam.positions = #'(6.39 . 6.39) g, d b, d g,8)-\tweak extra-offset #'(-0.53 . 0.08) -. \oneVoice r r4 \voiceOne |
          } \repeat volta 2 { \shape #'((-0.12 . -0.71) (-3.24 . -0.44) (-11.93 . 0.66) (-0.42 . 0.13)) Slur b,,16( g, d, g, d, g, d, g, b,, g, d, g, d, g, d, g, |
          \once \override Beam.positions = #'(4.49 . 4.49) c,16-\tweak extra-offset #'(-0.069 . -0.755) -5 g, e, g, c, a, f, a, \once \override Beam.positions = #'(4.29 . 4.49) c, g, e, g, \once \override Beam.positions = #'(4.49 . 4.49) e, g, e, g,) |
          \shape #'(((1.28 . 0.12) (1.30 . -0.75) (-5.62 . 0.62) (-0.02 . -0.31)) ((0.42 . -0.51) (4.05 . -0.33) (-5.72 . 0.02) (-0.39 . 0.03))) Slur b,,16( g, d, g, d, g, d, g, b,, g, d, g, d, g, d, g, |
          \once \override Beam.positions = #'(4.49 . 4.49) c,16 g, e, g, c, a, f, a, \once \override Beam.positions = #'(4.59 . 4.59) c, g, e, g, \once \override Beam.positions = #'(4.59 . 4.69) e, g, e, g,) |
          e,2-\tweak extra-offset #'(-0.069 . 0.961) -5 e, |
          a,2-\tweak extra-offset #'(0 . 1.648) -4 a, |
          \shape #'((0.08 . 1.29) (9.16 . 3.20) (0.95 . 1.73) (0.22 . 0.73)) Slur d,4( d, d, d, |
          d,4 d, d, d, |
          \oneVoice g,8)-\tweak extra-offset #'(0 . 0) -. r \shape #'(((0.69 . 0.28) (0.51 . -0.96) (-3.42 . 0.23) (-0.02 . -1.58)) ((-0.06 . -0.61) (0.24 . -0.04) (0.40 . 0.07) (0.50 . -0.35))) Slur g4( fis g |
          \shape #'((1.57 . 0.13) (5.45 . -0.11) (0.55 . 0.02) (0.33 . -0.29)) Slur d1)(-\tweak extra-offset #'(-0.041 . 5.316) _2 |
          g,8)-\tweak extra-offset #'(0 . 0) -. r \shape #'((0.54 . 0.01) (0.34 . -0.93) (-4.76 . 1.14) (0.48 . -0.38)) Slur g4( fis g |
          \shape #'(((-0.38 . -0.55) (-0.28 . 0.01) (-3.70 . -0.35) (-0.02 . -2.09)) ((-0.06 . -0.72) (-0.06 . -0.73) (-0.23 . 0.03) (0.08 . 0.07))) Slur d1)( |
          g,2.)^\tweak extra-offset #'(1.34 . 1) ^\markup { \italic "cresc." } \shape #'((0.86 . -0.12) (0.25 . -0.81) (-2.29 . 1.79) (0.46 . -0.32)) Slur g4( |
          \voiceOne \oneVoice g,2.) \shape #'((0.89 . 0.01) (2.03 . -0.44) (-0.41 . 0.38) (0.31 . -0.15)) Slur g4( |
          \oneVoice g,4)-\tweak extra-offset #'(0 . 0) -. g-\tweak extra-offset #'(0 . 0.31) -. g-\tweak extra-offset #'(0 . 0.44) -. g-\tweak extra-offset #'(0 . 0.37) -. |
          <g, b, d f>2 r |
          \clef treble \voiceOne \shape #'(((1.16 . 0.19) (5.29 . 0.63) (-1.73 . 1.21) (-0.02 . -0.06)) ((1.22 . -2.57) (11.40 . 1.27) (-5.81 . 0.63) (-2.59 . 0.20)) ((-0.00 . -0.32) (-3.41 . 0.54) (1.00 . 0.48) (-1.16 . 0.34))) Slur c16( g e g \once \override Beam.positions = #'(2.61 . 2.71) c a f a c g e g \once \override Beam.positions = #'(2.61 . 2.61) c a f a |
          c16 g e g \once \override Beam.positions = #'(2.61 . 2.61) c a f a c g e g c g e g |
          \once \override Beam.positions = #'(1.80 . 1.90) b,16 g d g \once \override Beam.positions = #'(1.80 . 2.00) c g e g \once \override Beam.positions = #'(1.80 . 2.00) b, g d g c g e g |
          \clef bass g,16 e c e g, e c e g, d b, d g, d b, d |
          f,16 b, g, b, d, b, g, b, \once \override Beam.positions = #'(5.19 . 5.39) f, b, g, b, d, b, g, b, |
          e,4-\tweak extra-offset #'(-0.069 . 1.03) -5 e, f, f, |
          g,4 g, g, g, |
          \oneVoice <c e>8)-\tweak extra-offset #'(0 . 0.59) -.-\tweak extra-offset #'(-0.069 . 1.373) _1-\tweak extra-offset #'(-0.069 . 1.373) _2 r <c,, g,,>-\tweak extra-offset #'(0 . 0) -. r <c,, g,,>-\tweak extra-offset #'(0 . 0) -. r r4 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 c4 c c c |
          c c c c |
          b, c b, c |
          g,4 g, g, g, |
          f,4 d, f, d, |
          e,4 e, e, e, |
          d,4 d, d, d, |
          g,4 g, g,8 s s4 |
          } \repeat volta 2 { b,,2 b,, |
          c,4 c, c,2 |
          b,,2 b,, |
          c,4 c, c,2 |
          \once \override Beam.positions = #'(-2.70 . -1.51) \shape #'((1.06 . 0.46) (-0.20 . 1.09) (-2.13 . 0.18) (-1.43 . 0.49)) Slur e,16^( d b, d b, d b, d \once \override Beam.positions = #'(-2.70 . -1.41) e, d b, d b, d b, d |
          \once \override Beam.positions = #'(-1.51 . -0.40) a,16 e c e \once \override Beam.positions = #'(0.10 . 0.20) c e c e \once \override Beam.positions = #'(-1.31 . -0.10) a, e c e \once \override Beam.positions = #'(0.10 . 0.20) c e c e) |
          \once \override Beam.positions = #'(-3.40 . -1.70) d,16 c a, c \once \override Beam.positions = #'(-3.50 . -1.60) d, c a, c \once \override Beam.positions = #'(-3.40 . -1.50) d, c a, c \once \override Beam.positions = #'(-3.50 . -1.70) d, c a, c |
          \once \override Beam.positions = #'(-3.50 . -1.60) d,16 c a, c \once \override Beam.positions = #'(-3.50 . -1.40) d, c a, c \once \override Beam.positions = #'(-3.40 . -1.60) d, c a, c d, c a, c |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          c4 c c c |
          c4 c c c |
          b,4 c b, c |
          g,4 g, g, g, |
          f,4_3 d, f, d, |
          \once \override Beam.positions = #'(-2.70 . -1.50) e,16 c g, c \once \override Beam.positions = #'(-2.90 . -1.60) e, c g, c \once \override Beam.positions = #'(-2.11 . -1.10) f, c a, c \once \override Beam.positions = #'(-2.11 . -1.00) f, c a, c |
          \once \override Beam.positions = #'(-1.70 . -0.60) g,16_5 e_1 c-\tweak extra-offset #'(-0.069 . 0.961) _2 e-\tweak extra-offset #'(-0.275 . 1.03) _1 \once \override Beam.positions = #'(-1.71 . -0.50) g,_5 d-\tweak extra-offset #'(-0.206 . 0.343) _1 b,-\tweak extra-offset #'(-0.069 . 1.098) _3 d-\tweak extra-offset #'(-0.206 . 1.098) _1 \once \override Beam.positions = #'(-1.70 . -0.40) g, e c e \once \override Beam.positions = #'(-1.61 . -0.50) g, f b,-\tweak extra-offset #'(-0.137 . 0.892) _3 f |
          s1 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
