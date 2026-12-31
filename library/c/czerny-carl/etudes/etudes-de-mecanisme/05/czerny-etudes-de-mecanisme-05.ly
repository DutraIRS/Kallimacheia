\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 5, page 9 of the print.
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

#(set-global-staff-size 21.06)

\paper {
  first-page-number = 9
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-0.83 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #0.18 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.00 \fill-line { \concat { \hspace #0.00 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #1.23 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.00 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 7.48\mm
  bottom-margin = 13.13\mm
  left-margin = 16.93\mm
  right-margin = 14.66\mm
  indent = 11.51\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "5." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 2/4 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(-1.10 . 0.78) \tempo \markup \concat { \bold "Vivace giocoso." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 76.)" } } \once \override Score.TimeSignature.space-alist.first-note = #'(fixed-space . 6) \autoBreaksOff \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 2.12) (alignment-distances . (9.40))) \euterpes-bars "31.79 52.79 76.07 98.15" \euterpes-places "9.594 11.13 11.86 12.58 13.77 15.22 16.67 17.4 18.12 19.4 20.77 22.22 22.94 23.76 24.95 26.3 27.75 28.57 29.3 30.39 | 33.07 34.61 35.38 36.14 37.26 38.59 40.13 40.89 41.66 42.77 44.29 45.82 47.26 48.71 50.15 51.59 | 54.26 55.61 56.29 57.06 57.95 59.43 60.88 61.65 62.42 63.31 64.78 66.23 66.81 67.49 68.56 69.86 71.49 72.17 72.94 73.92 | 77.39 78.8 79.5 80.2 81.61 82.81 84.23 85.53 86.85 88.24 89.55 90.96 92.37 93.88 95.29" \once \override DynamicLineSpanner.Y-offset = #-3.69 \once \override Beam.positions = #'(-1.40 . -0.81) g'16-2[-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(-0.75 . 0) \p_\tweak extra-offset #'(1.47 . 2.27) _\markup { \fontsize #-0.7 \italic "leggiero" }  f'32\rest\noBeam \shape #'((-0.03 . -0.51) (0.40 . -0.30) (0.31 . -0.09) (0.03 . 0.02)) Slur g'(\noBeam c''16-5)-\tweak extra-offset #'(0 . 0.39) -.\noBeam  a'32\rest\noBeam c''(] \once \override Beam.positions = #'(-1.01 . -0.81) a'16)-\tweak extra-offset #'(0 . 0) -.[  a'32\rest\noBeam \shape #'((-0.27 . -0.51) (0.25 . -0.04) (0.26 . 0.09) (0.03 . 0.23)) Slur a'( c''16)-\tweak extra-offset #'(0 . 0) -. a'32\rest c''32(] |
          \once \override Beam.positions = #'(-1.20 . -1.01) g'16)-\tweak extra-offset #'(0 . 0) -.[ f'32\rest\noBeam \shape #'((-0.14 . -0.78) (0.16 . -0.41) (0.18 . -0.02) (0.18 . 0.16)) Slur g'(\noBeam c''16)-\tweak extra-offset #'(0 . 0) -.\noBeam a'32\rest\noBeam \shape #'((-0.16 . 0.04) (-0.28 . 0.20) (-0.29 . 0.17) (0.25 . 0.17)) Slur c''(] \shape #'((0.84 . -0.06) (2.68 . 0.68) (0.60 . -0.23) (0.36 . -0.38)) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 0.6) \once \override Hairpin.height = #0.45 e'4*1/2)(-\tweak extra-offset #'(0 . -0.22) \> s8\! |
          \once \override Beam.positions = #'(-2.11 . -1.80) f'16)[-\tweak extra-offset #'(0 . 0) -. f'32\rest \shape #'((0.26 . -0.24) (0.61 . -0.21) (0.41 . -0.21) (0.02 . -0.12)) Slur f'-3(\noBeam g'16-4)-\tweak extra-offset #'(0 . 0) -.\noBeam f'32\rest\noBeam g'-4(] \once \override Beam.positions = #'(-2.40 . -1.80) e'16-2)[-\tweak extra-offset #'(0 . 0) -. f'32\rest\noBeam \shape #'((-0.03 . -0.58) (0.29 . -0.35) (0.37 . -0.07) (0.46 . -0.40)) Slur e'(\noBeam g'16)-\tweak extra-offset #'(0 . 0) -.\noBeam f'32\rest\noBeam g'(] |
          \once \override Beam.positions = #'(-2.61 . -2.40) \once \override Hairpin.shorten-pair = #'(0.5 . 0.8) \once \override Hairpin.height = #0.40 d'16)-\tweak extra-offset #'(0 . 0) -.[-\tweak extra-offset #'(0 . -0.25) \< f'32\rest \shape #'((-0.30 . 2.34) (0.28 . 1.85) (-0.94 . 1.09) (-0.05 . 0.42)) Slur d'32( f'16.-3\! e'32] \shape #'(((1.74 . 0.01) (1.89 . -0.78) (-1.68 . -0.39) (0.07 . -0.61)) ((0.06 . 0.26) (0.24 . 0.06) (0.12 . 0.37) (0.36 . -0.26))) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 1.1) \once \override Hairpin.height = #0.45 d'4*1/2)(-\tweak extra-offset #'(0 . -0.04) \> s8\! |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 25.92) (alignment-distances . (9.16))) \euterpes-bars "32.41 57.8 85.43 102.93" \euterpes-places "6.048 7.935 8.923 9.909 11.18 12.71 14.6 15.59 16.67 17.67 19.29 21.27 22.26 23.24 24.34 25.95 28.03 29.01 30 31.19 | 33.78 35.77 36.97 37.77 39.08 40.47 42.36 43.26 44.16 45.47 46.96 48.66 50.85 52.45 54.35 56.25 | 59.54 61.55 63.45 64.58 66.06 68.07 69.87 71.19 72.59 74.59 76.5 77.72 79.4 81.3 83.11 84.34 | 87.02 88.72 90.51 91.53 93.01 94.9 96.6 97.73 98.92 101.4" \revert Fingering.avoid-slur \once \override Beam.positions = #'(-1.50 . -0.71) g'16-2)[-\tweak extra-offset #'(0 . 0) -. f'32\rest \shape #'((-0.13 . -0.57) (0.30 . -0.12) (0.27 . -0.01) (0.13 . 0.23)) Slur g'(\noBeam c''16)-\tweak extra-offset #'(0 . 0) -.\noBeam a'32\rest\noBeam \shape #'((0.09 . 0.25) (-0.11 . 0.14) (-0.28 . 0.24) (-0.02 . 0.41)) Slur c''(] \once \override Beam.positions = #'(-1.21 . -0.61) a'16-3)[-\tweak extra-offset #'(0 . 0.33) -. f'32\rest\noBeam \shape #'((-0.09 . -0.37) (0.32 . -0.16) (0.16 . 0.00) (-0.19 . 0.16)) Slur a'(\noBeam c''16)-\tweak extra-offset #'(0 . 0.44) -.\noBeam a'32\rest\noBeam \shape #'((0.43 . 0.04) (0.04 . -0.08) (-0.46 . 0.18) (-0.09 . 0.43)) Slur c''(] |
          \once \override DynamicLineSpanner.Y-offset = #-4.03 \once \override Beam.positions = #'(-1.20 . -0.81) \once \override Hairpin.shorten-pair = #'(0.3 . 0.4) \once \override Hairpin.height = #0.60 g'16)[-\tweak extra-offset #'(0 . 0) -.\< f'32\rest\noBeam \shape #'((-0.24 . -0.57) (0.11 . -0.26) (0.10 . 0.00) (0.02 . 0.09)) Slur g'-\tweak extra-offset #'(0 . 1.8) -1(\noBeam c''16-\tweak extra-offset #'(0 . 0.343) -3)-\tweak extra-offset #'(0 . 0) -.\noBeam a'32\rest\noBeam \shape #'((0.13 . 0.41) (0.36 . 0.52) (0.53 . 0.08) (0.27 . 0.17)) Slur c''-3(]\! \once \override Hairpin.shorten-pair = #'(1.2 . -4.4) \once \override Hairpin.height = #0.55 e''4*1/2-\tweak extra-offset #'(-0.069 . 0.481) -5)-\tweak extra-offset #'(0 . -0.5) \> s8\! |
          \once \override Beam.positions = #'(-1.90 . -0.81) \shape #'((0.46 . 1.77) (0.13 . 1.03) (-10.99 . 1.69) (-0.28 . -0.12)) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 1.2) \once \override Hairpin.height = #0.60 fis'16.-\tweak extra-offset #'(0 . -0.412) -2([-\tweak extra-offset #'(0 . -0.62) \< g'32-\tweak extra-offset #'(-0.069 . -1.236) -1 a'16. b'32] \once \override Beam.positions = #'(-0.71 . 0.09) c''16.-\tweak extra-offset #'(0 . -0.824) -1[ d''32 e''16. fis''32-\tweak extra-offset #'(-0.137 . -0.549) -4\!] |
          g''16.-\tweak extra-offset #'(-1.357 . -3.642) -5-\tweak extra-offset #'(0.41 . -0.72) ->[-\tweak extra-offset #'(-0.31 . -0.38) \f d''32 g''16.-\tweak extra-offset #'(0.07 . -1.2) -> d''32] g''8)-\tweak extra-offset #'(0.45 . -0.79) ->-\tweak extra-offset #'(0 . 0.39) -. r |
          } \break \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 52.82) (alignment-distances . (9.27))) \euterpes-bars "32.18 57.49 83.47 104.3" \euterpes-places "8.848 10.66 11.56 12.46 13.69 14.87 16.49 17.39 18.3 19.61 20.71 22.32 23.27 24.22 25.43 26.63 28.34 29.36 30.06 31.1 | 33.75 35.54 36.5 37.44 38.37 39.79 41.31 42.25 43.21 44.23 45.65 47.44 48.3 49.25 50.18 51.6 53.39 54.34 55.2 56.31 | 58.99 60.79 62.49 63.6 64.9 66.69 68.49 69.5 71.2 72.99 74.9 75.78 77.78 79.3 81.2 82.12 | 85.1 86.74 88.39 89.92 91.57 93.12 94.76 96.29 97.94 99.58 101.1 102.9" \once \override Beam.positions = #'(0.19 . -1.31) f''!16-5-\tweak extra-offset #'(0 . 0) -.[-\tweak extra-offset #'(-0.24 . -1.13) \p a'32\rest e''32-4( d''16-3)-\tweak extra-offset #'(0 . 0) -. a'32\rest c''32-2(] \once \override Beam.positions = #'(-0.40 . -1.90) b'16-1)-\tweak extra-offset #'(0 . 0) -.[ a'32\rest a'32-4( g'16-3)-\tweak extra-offset #'(0 . 0) -. f'32\rest \shape #'((0.51 . 0.12) (0.70 . -0.09) (0.27 . -0.07) (0.20 . 0.19)) Slur f'32-2(] |
          \voiceOne \oneVoice \once \override Beam.positions = #'(-1.91 . -3.81) e'16-\tweak extra-offset #'(0.137 . 0.343) -1)-\tweak extra-offset #'(0 . 0) -.[ d'32\rest d'32-\tweak extra-offset #'(0.069 . 0.343) -4( c'16-3)-\tweak extra-offset #'(0 . 0) -. b32\rest \shape #'((0.29 . -0.41) (-0.03 . -0.50) (-0.26 . -0.30) (-0.05 . 0.04)) Slur b32-\tweak extra-offset #'(0 . -0.343) -2(] \stemUp \once \override Beam.positions = #'(3.41 . 1.71) \once \override Hairpin.shorten-pair = #'(0.3 . 1.8) \once \override Hairpin.height = #0.55 a16-1)_\tweak extra-offset #'(0 . 0) _.[-\tweak extra-offset #'(0 . -0.47) \< g32\rest g32-4_( f16-3)_\tweak extra-offset #'(0 . 0) _. g32\rest \shape #'((0.26 . 0.17) (3.25 . -0.07) (-4.21 . 1.17) (0.06 . 0.56)) Slur e32-2_(\!] \stemNeutral |
          \oneVoice d16.[\mf g32 f16. g32] e16.[ g32 c16. g32] |
          d8)_\tweak extra-offset #'(0 . 0) _.[ d_\tweak extra-offset #'(0 . 0) _.] \once \override Hairpin.shorten-pair = #'(0.0 . 0.7) \once \override Hairpin.height = #0.50 g4*5/6^>-\tweak extra-offset #'(0 . -0.97) \> s4*1/6\! |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 77.00) (alignment-distances . (9.20))) \euterpes-bars "29.04 54.08 79.18 104.4" \euterpes-places "5.908 7.608 8.708 9.408 10.61 11.9 13.5 14.6 15.2 16.2 17.6 19.3 20.1 21 22.11 23.5 25.31 25.91 26.91 28.03 | 30.61 32.31 33.22 33.92 35.22 36.51 38.21 39.11 39.91 41.11 42.41 44.11 45.11 45.91 47.11 48.31 50.11 51.01 51.81 52.92 | 55.9 57.61 59.31 60.42 61.81 63.41 65.12 66.12 67.61 69.51 71.11 72.02 73.61 75.31 77.02 77.92 | 80.71 82.42 83.93 84.93 86.23 87.84 89.54 90.46 91.96 93.67 96.08 97.19 98.6 100.1 101.9 103" \stemUp \once \override Beam.positions = #'(3.11 . 3.80) g16-\tweak extra-offset #'(0.137 . -0.343) -1_\tweak extra-offset #'(0 . 0) _.[-\tweak extra-offset #'(-0.24 . -0.86) \p b32\rest \shape #'((-0.37 . -0.13) (-0.21 . 0.03) (-0.12 . -0.07) (0.13 . -0.06)) Slur g32_( b16-2)_\tweak extra-offset #'(0 . 0) _. b32\rest \shape #'((-0.46 . -0.27) (-0.52 . -0.25) (-0.39 . 0.38) (0.20 . -0.25)) Slur b32^2^(] \stemNeutral \once \override Beam.positions = #'(-2.60 . -2.31) d'16-4)-\tweak extra-offset #'(0 . 0) -.[ d'32\rest_\tweak extra-offset #'(1 . -1.1) _\markup { \italic "cresc." } \shape #'((-0.37 . -0.78) (-0.10 . -0.61) (-0.10 . -0.16) (-0.11 . 0.03)) Slur d'32-3( f'16-5)-\tweak extra-offset #'(0 . 0) -. f'32\rest f'32-2(] |
          \once \override Beam.positions = #'(-2.50 . -1.70) e'16-1)-\tweak extra-offset #'(0 . 0) -.[ f'32\rest \shape #'((-0.06 . -0.89) (0.11 . -0.07) (0.22 . -0.30) (0.50 . -0.48)) Slur e'32( g'16-2)-\tweak extra-offset #'(0 . 0) -. f'32\rest \shape #'((-0.15 . -0.71) (0.35 . -0.27) (0.39 . -0.12) (-0.08 . -0.11)) Slur g'32(] \once \override Beam.positions = #'(-0.61 . -0.01) c''16-4)-\tweak extra-offset #'(0 . 0) -.[ a'32\rest \shape #'((-0.37 . -0.75) (0.07 . -0.56) (0.29 . 0.22) (0.49 . -0.29)) Slur c''32-\tweak extra-offset #'(-0.137 . 1.442) -3( e''16-5)-\tweak extra-offset #'(0 . 0) -. a'32\rest \shape #'((0.87 . 0.76) (5.53 . 0.84) (-3.26 . -0.39) (-0.26 . -1.67)) Slur e''32(] |
          \once \override DynamicLineSpanner.Y-offset = #-4.4 \override Fingering.avoid-slur = #'inside \once \override Beam.positions = #'(-0.21 . -1.50) cis''16.-3[-\tweak extra-offset #'(-0.62 . 0) \f d''32\noBeam b'16.\noBeam g'32-1] \once \override Beam.positions = #'(-0.60 . -2.10) b'16.-4[ c''!32\noBeam a'16.\noBeam fis'32-2] |
          \once \override Slur.height-limit = #3.1 \once \override Beam.positions = #'(-1.01 . -1.01) \shape #'(((0.70 . 0.25) (-1.07 . -1.35) (-3.92 . 1.24) (-0.02 . 0.08)) ((-0.02 . -1.54) (0.54 . -1.25) (0.52 . -1.69) (0.33 . -1.49))) Slur g'16.-1)([ a'32-3\noBeam g'16.-2\noBeam a'32] \once \override Beam.positions = #'(-1.01 . -1.01) g'16.[ a'32\noBeam g'16.\noBeam a'32] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 103.36) (alignment-distances . (8.78))) \euterpes-bars "29.98 54.24 80.56 104.4" \euterpes-places "5.997 7.794 8.692 9.498 10.6 11.98 13.67 14.68 15.38 16.79 18.17 19.96 20.96 21.66 22.77 24.26 26.06 26.96 27.95 28.96 | 31.54 33.34 34.14 34.93 36.15 37.74 39.53 40.42 41.22 42.34 43.92 45.61 47.41 49.11 50.9 52.6 | 55.69 57.39 58.39 59.19 60.29 61.78 63.58 64.58 65.38 66.48 67.97 69.76 70.66 71.56 72.57 74.15 75.85 76.95 77.54 78.76 | 82.14 84.04 84.84 85.65 86.84 88.13 90.03 91.73 92.92 94.21 96.21 97.91 99.6 101.4 103.1" \once \override Beam.positions = #'(-1.30 . -0.81) g'16-\tweak extra-offset #'(0.137 . 0.686) -1)-\tweak extra-offset #'(0 . 0) -.[-\tweak extra-offset #'(-0.31 . -0.89) \p f'32\rest \shape #'((-0.25 . -2.21) (0.10 . -1.92) (0.05 . -1.67) (-0.12 . -1.55)) Slur g'32-\tweak extra-offset #'(-0.069 . 2.128) -2( c''16-\tweak extra-offset #'(0.137 . 0.618) -5)-\tweak extra-offset #'(0 . 0) -. a'32\rest c''32(] \once \override Beam.positions = #'(-1.01 . -0.71) a'16)-\tweak extra-offset #'(0 . 0) -.[ a'32\rest \shape #'((-0.21 . -0.71) (0.34 . -0.33) (0.42 . 0.08) (0.35 . -0.25)) Slur a'32( c''16)-\tweak extra-offset #'(0 . 0) -. a'32\rest c''32(] |
          \once \override Beam.positions = #'(-1.60 . -0.81) g'16)-\tweak extra-offset #'(0 . 0) -.[ f'32\rest \shape #'((-0.09 . -0.71) (0.32 . -0.46) (0.12 . -0.31) (-0.31 . -0.18)) Slur g'32( c''16)-\tweak extra-offset #'(0 . 0) -. a'32\rest \shape #'((-0.01 . -0.30) (-0.59 . -0.15) (-0.78 . 0.10) (-0.08 . 0.10)) Slur c''32(] \shape #'((0.22 . -0.13) (2.07 . -0.24) (-2.92 . -1.01) (0.11 . -0.58)) Slur e'4)(_\tweak extra-offset #'(0.48 . -0.1) _> |
          \once \override Beam.positions = #'(-1.71 . -1.10) f'16)-\tweak extra-offset #'(0 . 0) -.[ f'32\rest \shape #'((-0.13 . -2.31) (0.03 . -2.23) (-0.12 . -2.03) (-0.25 . -1.76)) Slur f'32-\tweak extra-offset #'(-0.069 . 1.03) -3( g'16-\tweak extra-offset #'(0 . 0.412) -4)-\tweak extra-offset #'(0 . 0) -. f'32\rest g'32(] e'16)-\tweak extra-offset #'(0 . 0) -.[ f'32\rest \shape #'((0.05 . -0.38) (0.22 . -0.54) (0.12 . -0.21) (0.12 . -0.40)) Slur e'32( g'16)-\tweak extra-offset #'(0 . 0) -. f'32\rest \shape #'((0.29 . -0.10) (0.18 . -0.38) (-0.02 . -0.27) (0.20 . -0.51)) Slur g'32(] |
          \once \override Hairpin.shorten-pair = #'(0.4 . 0.0) \once \override Hairpin.height = #0.35 d'16)-\tweak extra-offset #'(0 . 0) -.[-\tweak extra-offset #'(0 . 0.11) \< d'32\rest \shape #'((-0.41 . 0.29) (1.44 . 0.41) (-0.08 . -1.49) (-0.24 . -1.15)) Slur d'32( f'16.-3\! e'32] \shape #'(((0.93 . -0.06) (2.35 . -0.19) (-1.58 . -0.24) (-0.07 . -0.33)) ((0.75 . -1.47) (0.61 . -1.76) (0.29 . -1.23) (0.44 . -1.95))) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 1.1) \once \override Hairpin.height = #0.35 d'4*1/2)(-\tweak extra-offset #'(0 . -0.02) \> s8\! |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 126.41) (alignment-distances . (9.01))) \euterpes-bars "30.39 57 84.23 102.93" \euterpes-places "5.987 7.682 8.786 9.484 10.68 12.07 13.86 14.66 15.65 16.67 18.34 20.14 20.94 21.93 23.04 24.61 26.41 27.41 28.11 29.32 | 31.99 33.78 35.56 36.66 38.05 39.73 41.52 42.72 44.3 46.09 47.88 48.97 50.45 52.24 54.12 55.33 | 58.69 60.59 62.49 63.51 65.1 67 68.8 70.01 71.5 73.4 75.3 76.51 78 79.9 81.8 82.82 | 85.8 87.7 88.69 89.59 90.79 92.36 94.36 95.46 96.06 97.37 98.84 102" \once \override Beam.positions = #'(-0.91 . -0.21) b'16-\tweak extra-offset #'(0 . 0.6) -4)[-\tweak extra-offset #'(0 . 0) -. a'32\rest\noBeam \revert Fingering.avoid-slur \shape #'((-0.21 . -0.60) (0.19 . -0.38) (0.18 . 0.02) (0.04 . 0.07)) Slur b'-\tweak extra-offset #'(0 . 1.6) -3(\noBeam d''16)-\tweak extra-offset #'(0 . 0.32) -.\noBeam a'32\rest\noBeam \shape #'((-0.02 . 0.02) (-0.38 . 0.13) (-0.52 . 0.31) (0.09 . 0.36)) Slur d''-\tweak extra-offset #'(0.137 . 0.412) -5(] \once \override Beam.positions = #'(-1.50 . -0.91) g'16-\tweak extra-offset #'(-0.069 . 0.343) -1)[-\tweak extra-offset #'(0 . 0) -. f'32\rest\noBeam \shape #'((-0.19 . -0.56) (0.33 . -0.24) (0.31 . -0.09) (0.02 . 0.11)) Slur g'(\noBeam b'16)-\tweak extra-offset #'(0 . 0) -.\noBeam a'32\rest\noBeam \once \override Slur.height-limit = #3.5 \shape #'((0.57 . 1.41) (-0.72 . -0.14) (-5.55 . 1.93) (-0.73 . 0.71)) Slur b'-\tweak extra-offset #'(0 . -0.8) -3(] |
          \once \override Beam.positions = #'(-0.40 . -2.51) d''16.[-\tweak extra-offset #'(0 . -0.8) \accent c''32\noBeam g'16.-2\noBeam e'32] \once \override Beam.positions = #'(-0.71 . -2.91) b'16.[-\tweak extra-offset #'(0.41 . 0.14) -> a'32\noBeam f'16.\noBeam d'32] |
          \once \override Beam.positions = #'(-0.80 . -3.11) a'16.[-> g'32\noBeam e'16.\noBeam c'32] \once \override Beam.positions = #'(-1.30 . -3.60) g'16.[-\tweak extra-offset #'(0.4 . 0) \accent f'32\noBeam d'16.\noBeam b32] |
          \once \override Beam.positions = #'(-3.20 . -2.51) c'16-2)-\tweak extra-offset #'(0 . 0) -.[ d'32\rest \shape #'((0.03 . -0.38) (0.49 . -0.29) (0.44 . -0.12) (0.24 . -0.26)) Slur e'32-\tweak extra-offset #'(-0.069 . 1.373) -4( g'16-5)-\tweak extra-offset #'(0 . 0) -. f'32\rest e'32(] c'8)-\tweak extra-offset #'(0 . 0) -. r |
          }
        }
        \new Voice {
          \repeat volta 2 { \grace s16 \autoBeamOff s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          } \repeat volta 2 { \grace s16 s2 |
          \voiceTwo s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \repeat volta 2 { \grace s16 \clef treble s2 |
          s2 |
          s2 |
          \clef bass s |
          \clef treble s |
          s2 |
          s2 |
          s2 |
          } \repeat volta 2 { \voiceOne \grace s16 \clef bass s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          \clef treble s |
          s2 |
          s2 |
          \clef bass s2 |
          s2 |
          s2 |
          \clef treble s |
          s2 |
          }
        }
        \new Voice { \voiceThree
          \repeat volta 2 { \grace s16 \autoBeamOff \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'(((0.87 . -0.14) (-1.13 . -1.07) (0.59 . -0.54) (-1.52 . -0.66)) ((0.05 . 0.44) (-1.97 . -1.71) (-0.51 . -0.74) (-0.37 . 0.94))) Slur \once \override Beam.positions = #'(0.91 . 2.01) c16-\tweak extra-offset #'(0 . -0.412) ^5_([ e-\tweak extra-offset #'(0.137 . -0.412) ^3 g^1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.11) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.61 . 2.60) c16-\tweak extra-offset #'(0.069 . -0.412) ^5[ f-\tweak extra-offset #'(0.069 . -0.343) ^2 a^1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.61 . 2.50) c16[ f a] } |
          \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.61 . 2.11) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.21) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.21) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.41 . 2.21) c16[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.30) b,-\tweak extra-offset #'(0 . -0.6) -5[ d g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.81 . 2.00) b,[ d g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.71 . 2.11) c-\tweak extra-offset #'(0 . -0.5) -4[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.71 . 2.21) c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -0.71) g,16_5[ b,_3 d-\tweak extra-offset #'(-0.137 . 0.961) _1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.10 . -1.10) g,16_5[ c_2 e-\tweak extra-offset #'(0 . 0.961) _1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,16[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.01 . -1.71) g,16[ b, d] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.31 . 2.30) c16-\tweak extra-offset #'(-0.069 . -0.412) ^5[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.11 . 2.30) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 2.80) c16[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 3.00) c16[ f a] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.11 . 2.50) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 2.40) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.31 . 2.40) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 2.50) c16[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.80 . 3.80) d[ a c'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.60 . 3.80) d[ a c'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.50 . 3.80) d[ a c'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.60 . 3.80) d[ a c'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.30 . -3.31) g16-\tweak extra-offset #'(-0.069 . -2.403) ^4[ b d'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.00 . -3.11) g16[ b d'] } g8)_\tweak extra-offset #'(0 . 0) _. r |
          } \repeat volta 2 { \voiceTwo \grace s16 \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.30 . -2.91) \shape #'(((-0.08 . 0.59) (-3.68 . -1.00) (3.48 . -0.13) (0.03 . -0.35)) ((-0.18 . 0.45) (9.75 . -2.49) (-6.70 . -1.10) (0.05 . -0.08)) ((-0.02 . 0.36) (-0.10 . 0.63) (-0.52 . 0.69) (-0.58 . 0.53))) Slur b,,16_([ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.30 . -3.11) b,,16[ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.20 . -2.91) b,,16[ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.10 . -3.01) b,,16[ d, g,] } |
          \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.60 . -2.51) c,16[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.60 . -2.61) c,16[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.70 . -2.41) c,16[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.60 . -2.31) c,16[ e, g,] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.01 . 3.10) g,,16[ b,, d,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.01 . 3.10) g,,16[ b,, d,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.31 . 3.60) g,,16[ c, e,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.41 . 3.40) g,,16[ c, e,] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.31 . 3.30) g,,16[ b,, d,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.21 . 3.20) g,,16[ b,, d,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.21 . 3.40) g,,16[ b,, d,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.31 . 3.40) g,,16[ b,, d,] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b,,16-\tweak extra-offset #'(0.137 . -2.128) ^5[ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.90 . -3.01) b,,16[ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.90 . -3.01) b,,16[ d, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.90 . -3.11) b,,16[ d, g,] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.80 . -2.91) c,16-\tweak extra-offset #'(0.137 . -1.167) ^5[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.90 . -2.91) c,16[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.90 . -2.91) c,16[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.00 . -2.91) c,16[ e, g,] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.30 . -2.21) d,16-\tweak extra-offset #'(0.069 . -1.098) ^5[ g, b,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.30 . -2.21) d,16[ g, b,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.30 . -2.00) d,16[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.20 . -2.20) d,16[ a, c] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.61 . -0.81) g,-5[-\tweak extra-offset #'(0 . 11.3) _\markup { \fontsize #-1 \italic "dim." } b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.70 . -0.50) g,[ b, f!] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, \once \override Slur.height-limit = #3.7 f] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.30) \shape #'(((0.44 . 0.46) (-0.72 . -0.52) (-5.69 . -1.72) (0.00 . -0.36)) ((0.06 . 0.44) (0.54 . -2.64) (3.44 . -0.38) (0.22 . 0.46))) Slur c16-\tweak extra-offset #'(0.275 . -0.481) ^5)_([ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.41 . 2.30) c16[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 2.70) c16[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.51 . 2.80) c16[ f a] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.20) c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.31 . 2.50) c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.20) c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.21 . 2.20) c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.71 . 1.80) b,[ d g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.11 . 2.20) b,[ d g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.11 . 2.20) c-\tweak extra-offset #'(0 . -0.6) -4[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } |
          \voiceTwo \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,16^5[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.70 . -0.80) g,16[ c e] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,16[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.61 . -0.71) g,16[ b, d] } |
          \oneVoice \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \revert Fingering.avoid-slur \once \override Beam.positions = #'(-2.30 . -1.61) f,16-5[ g,-3 d-1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.40 . -1.71) f,-\tweak extra-offset #'(0.206 . -0.343) -4[ g, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.50 . -1.61) f,[ g, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.60 . -1.81) f,[ g, d] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.90 . -2.01) e,-5[ g,-3 c-1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.00 . -2.21) e,[ g, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.20 . -1.41) f,-\tweak extra-offset #'(0 . -0.5) -5[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.40 . -1.71) f,[ a, d] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.30 . 1.21) g,-\tweak extra-offset #'(0 . -0.6) -5[ c e] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . 1.31) g,[ c e] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.91 . 2.01) g,[ d f] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.81 . 2.01) g,[ d f] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.41 . 2.40) c16^4[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.41 . 2.30) c16[ e g] } c8)_\tweak extra-offset #'(0 . 0) _. r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 \autoBeamOff s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          } \repeat volta 2 { \grace s16 s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
