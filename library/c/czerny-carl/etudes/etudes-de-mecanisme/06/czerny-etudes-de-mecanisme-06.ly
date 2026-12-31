\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 6, pages 10 and 11 of the print.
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

#(set-global-staff-size 20.86)

\paper {
  first-page-number = 10
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-0.20 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #0.77 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.66 \fill-line { \concat { \hspace #0.18 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #1.48 \fill-line { \concat { \hspace #-1.87 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #3.19 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 5.04\mm
  bottom-margin = 14.46\mm
  left-margin = 17.70\mm
  right-margin = 14.45\mm
  indent = 10.84\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "6." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #1 \once \override Score.MetronomeMark.extra-offset = #'(-0.43 . 0.13) \tempo \markup \concat { \bold "Allegro leggiero." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {2} #1 \fontsize #-1 " = 76.)" } } \once \override Score.TimeSignature.space-alist.first-note = #'(fixed-space . 6) \autoBreaksOff \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.99) (Y-offset . 4.24) (alignment-distances . (10.32))) \euterpes-bars "37.33 66.62 99.177" \euterpes-places "9.786 11.78 13.78 15.67 17.57 20.56 23.55 25.65 27.64 29.54 31.64 34.83 | 39.02 41.01 43 45 46.99 50.09 52.88 54.98 56.87 58.77 60.87 63.76 | 68.55 71.85 73.85 75.85 77.95 79.95 81.95 83.96 85.96 87.86 89.96 91.96 93.86 95.77 97.78" \once \override DynamicLineSpanner.Y-offset = #-4.56 \once \override Beam.positions = #'(-1.20 . -2.51) \shape #'((0.31 . 0.05) (0.47 . -0.62) (-1.63 . 0.36) (0.00 . 0.23)) Slur g'16-5(-\tweak extra-offset #'(-0.6 . 0) \p f' e' d' c'8-1)-\tweak extra-offset #'(0 . 0) -. r \once \override Beam.positions = #'(-1.51 . -0.40) \shape #'((0.44 . 0.20) (2.24 . 1.16) (1.93 . -0.27) (0.38 . -0.08)) Slur f'16-1( g' a' b' c''8-5)-\tweak extra-offset #'(0 . 0.37) -. r |
          \once \override Beam.positions = #'(-1.10 . -2.41) \shape #'((0.07 . -0.02) (0.55 . -0.33) (-1.55 . 0.34) (-0.01 . 0.37)) Slur g'16( f' e' d' c'8)-\tweak extra-offset #'(0 . 0) -. r \once \override Beam.positions = #'(-1.31 . -0.50) \shape #'((0.38 . 0.34) (1.93 . 1.18) (1.64 . 0.35) (0.42 . 0.34)) Slur f'16( g' a' b' c''8)-\tweak extra-offset #'(0 . 0.6) \staccato r |
          \once \override Beam.positions = #'(-1.09 . -0.61) g'-1-\tweak extra-offset #'(0 . 0) -. \once \override Slur.height-limit = #4.8 \override Fingering.avoid-slur = #'inside \shape #'(((-0.45 . -0.83) (3.67 . -0.39) (-1.03 . 0.60) (0.40 . 1.63)) ((0.01 . 0.94) (0.96 . -0.48) (-2.55 . -0.02) (-0.21 . 0.29))) Slur e''16-\tweak extra-offset #'(0 . 0.6) -3( f'' \once \override Beam.positions = #'(0.10 . -0.70) g'' f'' e'' d'' \once \override Beam.positions = #'(0.20 . -1.20) c''-1 b'-4 a' g' \once \override Beam.positions = #'(-1.80 . -3.21) f'-1 e'-3 d' c' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.99) (Y-offset . 35.50) (alignment-distances . (10.43))) \euterpes-bars "35.93 70.5 105.09" \euterpes-places "6.38 8.872 11.36 13.86 16.25 18.84 21.13 23.63 26.12 31 | 37.58 39.87 42.27 44.66 47.05 50.64 54.14 56.53 58.82 61.22 63.7 67.69 | 72.08 74.47 76.77 79.16 81.65 84.74 88.94 91.12 93.61 95.91 98.39 101.5" \once \override Beam.positions = #'(-2.30 . -2.01) d'-\tweak extra-offset #'(0 . -0.343) -2 e' f' e' \once \override Beam.positions = #'(-2.40 . -1.91) d' e' f' e' d'2) |
          \revert Fingering.avoid-slur \once \override Beam.positions = #'(-2.20 . -4.11) \shape #'((0.15 . 0.01) (-0.43 . -0.58) (-2.63 . 1.40) (-0.56 . 0.49)) Slur d'16-5( c' b a g8)-\tweak extra-offset #'(0 . 0) -. r \once \override Beam.positions = #'(-1.51 . -3.21) \shape #'((0.51 . -0.14) (2.06 . -0.15) (-0.08 . -0.41) (0.21 . -0.75)) Slur f'16-\tweak extra-offset #'(0 . -0.5) -5(-\tweak extra-offset #'(0 . -1.1) _\markup { \italic "cresc." } e' d' c' b8)-\tweak extra-offset #'(0 . 0) -. r |
          \once \override Beam.positions = #'(-1.10 . -0.00) \shape #'((-0.09 . 0.05) (3.01 . 2.05) (1.46 . -0.14) (0.44 . 0.46)) Slur g'16-\tweak extra-offset #'(0 . 0.412) -1( a' b' c'' d''8)-\tweak extra-offset #'(0 . 0.5) \staccato r \once \override Slur.height-limit = #3.7 \once \override Beam.positions = #'(-0.60 . 0.20) \shape #'((0.27 . -0.02) (2.54 . 1.30) (2.70 . -0.78) (0.36 . -0.06)) Slur b'16-1( c'' d'' e'' f''8)-\tweak extra-offset #'(0 . 0.5) \staccato r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.99) (Y-offset . 62.48) (alignment-distances . (10.14))) \euterpes-bars "39.79 67.58 105.09" \euterpes-places "6.396 8.392 10.49 12.68 14.78 16.88 18.87 21.07 23.26 25.26 27.46 29.55 31.65 33.64 35.74 37.84 | 41.44 43.63 45.82 48.02 50.31 52.51 54.6 56.9 59.09 63.46 | 71.37 73.77 76.86 79.16 81.64 85.24 88.33 90.54 93.62 96.02 98.31 101.7" \once \override DynamicLineSpanner.Y-offset = #-4.87 \once \override Slur.height-limit = #4.1 \override Fingering.avoid-slur = #'inside \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-2.00 . 0.11) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.26) \once \alterBroken extra-offset #'((0 . -2.92)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((0.16 . -1.11) (3.61 . -0.95) (-2.24 . 0.10) (-0.23 . 0.47)) Slur d'''16-\tweak extra-offset #'(0 . 0.8) -3(-\tweak extra-offset #'(-1.07 . 0) \f e''' f''' e''' \once \override Beam.positions = #'(0.39 . -1.00) d''' c''' b''-1 a''-4 \once \override Beam.positions = #'(-1.20 . -2.61) g'' f'' e''-1 d''-3 \ottava #0 c''-2 b'-1 a'-\tweak extra-offset #'(0.206 . 0.343) -2 b'-\tweak extra-offset #'(0.206 . 0.343) -1 |
          c''-2 d'' e'' d'' \once \override Beam.positions = #'(-0.10 . 0.20) c'' d'' e'' d'' c''4)-\tweak extra-offset #'(0 . 0.5) \staccato r |
          } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #-4.76 \once \override Slur.height-limit = #4 \revert Fingering.avoid-slur \once \override Beam.positions = #'(-0.40 . -2.11) \shape #'((1.02 . 0.17) (1.37 . -0.66) (-0.43 . -0.46) (0.16 . -0.64)) Slur a'16-5(\p g' fis' e' d'8)-\tweak extra-offset #'(0 . 0) -. r \once \override Staff.OttavaBracket.shorten-pair = #'(-1.50 . -0.90) \once \override Staff.OttavaBracket.edge-height = #'(0 . 0.00) \once \alterBroken extra-offset #'((-0.35 . 0.50) (-0.49 . 0.06)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \override Beam.positions = #'(-0.30 . -2.01) \shape #'((1.29 . 0.10) (0.42 . -0.70) (-1.33 . 0.62) (0.02 . -0.50)) Slur a''16-5( g'' fis'' e'' d''8)-\tweak extra-offset #'(0 . 0) -. r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.99) (Y-offset . 93.12) (alignment-distances . (9.89))) \euterpes-bars "39.79 70.62 105.09" \euterpes-places "6.309 8.356 10.4 12.45 14.5 17.19 19.24 21.19 23.24 25.19 27.15 29.2 32.17 34.12 36.08 38.12 | 41.36 43.35 46.15 48.15 50.15 53.34 56.14 58.24 61.03 63.03 65.03 68.62 | 72.31 74.22 76.21 78.2 80.3 83.3 85.19 87.09 89.19 91.1 92.99 94.79 97.56 99.58 101.4 103.4" \shape #'((0.87 . 0.13) (4.25 . 0.47) (-9.33 . 4.38) (-0.47 . 0.19)) Slur d'''16-5( c''' b'' a'' \once \override Beam.positions = #'(-0.80 . -2.40) g'' fis''-4 e'' d'' \ottava #0 \once \override Beam.positions = #'(0.40 . -1.10) c''-\tweak extra-offset #'(0.069 . -1.098) -1 b'-3 a' g' fis'-2 g'-3 b'-\tweak extra-offset #'(0.137 . -0.961) -5 g'-3 |
          \once \override Beam.positions = #'(-0.40 . -2.01) a'-\tweak extra-offset #'(0.137 . -0.892) -5 g' fis' e' d'8)-\tweak extra-offset #'(0 . 0) -. r \once \override Staff.OttavaBracket.shorten-pair = #'(-1.50 . -0.34) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.86) \once \alterBroken extra-offset #'((0 . -0.23)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((-0.11 . -0.17) (-0.45 . -0.87) (-3.04 . 0.71) (-0.14 . -0.09)) Slur a''16( g'' fis'' e'' d''8)-\tweak extra-offset #'(0 . 0) -. r |
          \once \override Slur.height-limit = #4.6 \once \override Beam.positions = #'(0.39 . -0.90) \shape #'(((0.48 . 0.34) (1.87 . -0.30) (-2.73 . 1.53) (-0.01 . 0.72)) ((0.31 . 0.89) (3.16 . 2.00) (1.19 . -0.87) (-0.46 . 0.25))) Slur d'''16( c''' b'' a'' \once \override Beam.positions = #'(-0.60 . -2.30) g'' fis''-4 e'' d'' \ottava #0 \once \override Beam.positions = #'(0.30 . -1.30) c''-1 b'-3 a' g' fis'-3 d' e' fis' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.99) (Y-offset . 122.66) (alignment-distances . (10.73))) \euterpes-bars "35.85 68.66 105.09" \euterpes-places "6.496 8.595 10.69 12.89 15.09 18.59 21.59 23.69 25.89 27.98 30.18 33.68 | 37.79 39.88 42.28 44.48 46.77 50.27 53.47 55.67 57.97 60.17 62.57 66.06 | 70.46 72.66 74.76 76.86 79.06 81.15 83.25 85.55 88.75 90.85 93.15 95.25 97.34 99.54 101.6 103.8" \once \override DynamicLineSpanner.Y-offset = #-5.32 \once \override Beam.positions = #'(-1.00 . -0.20) g'-1-\tweak extra-offset #'(-0.68 . 0) \f a' b' c'' d''8)-\tweak extra-offset #'(0 . 0) -. r \stemDown \revert Fingering.avoid-slur \once \override Beam.positions = #'(-4.11 . -3.20) \shape #'((0.22 . 0.14) (2.69 . 1.64) (0.13 . -0.76) (-0.05 . -0.02)) Slur g16-\tweak extra-offset #'(0 . -1.1) -1( a b c' \stemNeutral d'8)-\tweak extra-offset #'(0 . 0) -. r |
          \once \override Beam.positions = #'(-0.50 . 0.19) \shape #'((0.35 . 0.24) (2.54 . 1.65) (0.89 . -0.20) (-0.04 . 0.37)) Slur a'16-1( b' c'' d'' e''8)-\tweak extra-offset #'(0 . 0.47) -. r \once \override Beam.positions = #'(-3.81 . -2.60) \shape #'((0.26 . 0.14) (2.11 . 1.34) (0.18 . -0.44) (-0.12 . 0.13)) Slur a16-\tweak extra-offset #'(0.069 . -0.343) -1( b c' d' e'8)-\tweak extra-offset #'(0 . 0) -. r |
          \stemDown \once \override DynamicLineSpanner.Y-offset = #-4.35 \once \override Slur.height-limit = #4.5 \override Fingering.avoid-slur = #'inside \once \override Beam.positions = #'(-3.80 . -3.91) \shape #'(((0.69 . -2.61) (-2.09 . -4.73) (-6.38 . 1.13) (0.14 . 0.71)) ((0.05 . -0.13) (-6.90 . -1.67) (5.69 . -0.84) (0.21 . -0.64)) ((0.44 . -0.04) (4.72 . -1.05) (-0.49 . -2.47) (-0.83 . -1.63))) Slur \once \override Hairpin.shorten-pair = #'(0.0 . -0.5) b16-\tweak extra-offset #'(0 . -1) -3(\< a g a \stemNeutral \once \override Beam.positions = #'(-3.20 . -2.10) b c'-\tweak extra-offset #'(0 . -1.1) -1 d' e' \once \override Beam.positions = #'(-1.21 . -0.60) fis'-4 g'-1 a' b' \once \override Beam.positions = #'(-0.30 . -1.31) c''-4 a'-2 g'-1 fis'-2\! |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.93) (Y-offset . 5.24) (alignment-distances . (10.32))) \euterpes-bars "37.68 71.24 105" \euterpes-places "6.121 8.068 10.95 12.81 14.77 16.73 18.68 20.64 22.6 24.55 26.4 28.47 30.42 32.38 34.34 36.4 | 39.5 41.37 44.27 46.23 48.2 50.17 52.03 54.11 55.98 57.95 59.92 61.89 63.76 65.73 67.7 69.67 | 73.18 75.04 77.83 79.69 81.65 83.72 85.58 87.55 89.52 91.38 93.45 95.4 97.37 99.33 101.2 103.3" \once \override Hairpin.shorten-pair = #'(0.4 . -0.2) \once \override Hairpin.height = #0.55 a'-4-\tweak extra-offset #'(0 . -1.2) \> g' fis' g' a' g' fis'\! g' \once \override DynamicLineSpanner.Y-offset = #-4.45 a'-\tweak extra-offset #'(-0.34 . 0) \p g' fis' g' \once \override Beam.positions = #'(-1.01 . -1.10) a' g' fis' g' |
          a' g' fis' g' \once \override Beam.positions = #'(-1.11 . -1.10) a' g' fis' g' \once \override Beam.positions = #'(-1.11 . -1.20) a' g' fis' g' \once \override Beam.positions = #'(-1.11 . -1.10) a' g' fis' g' |
          \once \override Beam.positions = #'(-1.11 . -1.20) a' g' fis' g' \once \override Beam.positions = #'(-1.11 . -1.20) a' g' fis' g' \once \override Beam.positions = #'(-1.11 . -1.20) a' g' fis' g' \once \override Beam.positions = #'(-1.21 . -1.30) a' g' fis' g' |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.93) (Y-offset . 32.04) (alignment-distances . (10.30))) \euterpes-bars "38.1 71.36 105.1" \euterpes-places "6.219 8.184 11.07 12.93 14.9 16.76 18.83 20.8 22.76 24.62 26.69 28.66 30.52 32.49 34.56 36.62 | 39.73 41.7 44.59 46.56 48.42 50.28 52.35 54.32 56.18 58.15 60.11 62.08 63.94 66.01 67.87 69.94 | 73.26 75.21 77.14 79.27 81.21 83.34 85.29 87.31 89.26 91.3 93.23 95.36 97.4 99.33 101.3 103.4" \oneVoice a'16 g' fis' g' a' g' fis' g' a' g' fis' g' a' g' fis' g' |
          \oneVoice \once \override DynamicLineSpanner.Y-offset = #-3.36 \once \override Hairpin.shorten-pair = #'(0.7 . 1.2) \once \override Hairpin.height = #0.60 a'_\tweak extra-offset #'(-0.03 . -0.14) _\markup { \italic "cresc." }\< g' fis' g' fis' g' a' \revert Fingering.avoid-slur g'-1 b'-3 a' g' a' \once \override Beam.positions = #'(-0.20 . 0.30) b'-3 c''-1 d'' e''\! |
          \once \override DynamicLineSpanner.Y-offset = #-3.44 \once \override Slur.height-limit = #6.2 \override Fingering.avoid-slur = #'inside \once \override Beam.positions = #'(0.30 . -0.10) \shape #'(((0.08 . -0.87) (-0.76 . -2.50) (-2.02 . -0.50) (0.07 . 0.40)) ((-0.02 . 0.71) (-4.98 . -2.63) (-5.69 . 4.14) (0.08 . 0.34))) Slur g''-\tweak extra-offset #'(0 . 0.824) -5)(-\tweak extra-offset #'(0.14 . 0.31) \f f''-4 e''-3 d''-2 \once \override Beam.positions = #'(0.40 . -0.10) g'' f'' e'' d'' \once \override Beam.positions = #'(0.20 . -0.20) g'' f'' e'' d'' \once \override Beam.positions = #'(0.30 . -0.40) g'' f'' e'' d'' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.93) (Y-offset . 58.56) (alignment-distances . (10.27))) \euterpes-bars "39.08 73.44 105.1" \euterpes-places "6.044 8.388 10.56 12.53 14.71 16.67 18.74 20.82 22.89 24.85 26.93 29.1 31.17 33.35 35.42 37.49 | 40.91 42.87 44.94 47.02 49.19 51.16 53.14 55.4 57.27 59.34 61.41 63.59 65.66 67.73 69.7 71.87 | 75.61 77.46 79.74 81.92 84.09 87.72 90.51 92.69 94.86 96.93 99.21 102.3" \once \override Beam.positions = #'(0.60 . -0.30) g''16-\tweak extra-offset #'(0.343 . 0) -5-\tweak extra-offset #'(-1 . 0.1) \f f'' e'' d'' \once \override Beam.positions = #'(0.30 . -1.10) c''-1 b'-3 a' g' \once \override Beam.positions = #'(0.30 . -0.20) f''-5 e'' d'' c'' \once \override Beam.positions = #'(0.20 . -1.41) b'-1 a'-3 g' f' |
          \once \override Beam.positions = #'(0.40 . -0.60) e''-5 d'' c'' b' \once \override Beam.positions = #'(-0.50 . -1.91) a'-1 g'-3 f' e' \once \override DynamicLineSpanner.Y-offset = #-3.81 \once \override Beam.positions = #'(0.59 . -0.80) \once \override Hairpin.shorten-pair = #'(0.4 . 1.2) \once \override Hairpin.height = #0.50 d''-5\> c'' b' a' \once \override Beam.positions = #'(-1.10 . -2.40) g'-1 f'-3 e' d')\! |
          \revert Fingering.avoid-slur \once \override Beam.positions = #'(-0.90 . -2.21) \shape #'((0.20 . 0.05) (2.75 . 0.07) (-0.72 . -0.34) (0.06 . 0.30)) Slur g'-5(-\tweak extra-offset #'(-0.64 . -1.18) \p f'_\tweak extra-offset #'(-0.31 . -0.96) _\markup { \fontsize #-1.8 \italic "leggiero" } e' d' c'8)-\tweak extra-offset #'(0 . 0) -. r \once \override Beam.positions = #'(-1.21 . -0.20) \shape #'((0.29 . 0.34) (2.79 . 1.77) (0.65 . -0.09) (0.21 . 0.61)) Slur f'16-1( g' a' b' c''8)-\tweak extra-offset #'(0 . 0.7) \staccato r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.93) (Y-offset . 88.06) (alignment-distances . (10.11))) \euterpes-bars "38.43 77.27 105.1" \euterpes-places "6.305 8.579 10.96 13.23 15.61 19.33 22.53 25.01 27.39 29.67 32.04 35.56 | 40.21 42.48 44.86 47.24 49.62 51.89 54.06 56.54 58.82 61.09 63.57 65.94 68.21 70.59 72.87 75.25 | 79.05 81.35 83.42 85.79 88.17 90.45 92.72 95.1 97.27 101.1" \once \override Beam.positions = #'(-0.70 . -2.51) \shape #'((0.29 . -0.02) (0.31 . -0.50) (-2.70 . 1.00) (0.14 . -0.00)) Slur g'16( f' e' d' c'8)-\tweak extra-offset #'(0 . 0) -. r \once \override Slur.height-limit = #3.6 \once \override Beam.positions = #'(-1.21 . -0.20) \shape #'((-0.37 . -0.14) (2.00 . 0.93) (-0.09 . -0.43) (0.24 . 0.61)) Slur f'16( g' a' b' c''8)-\tweak extra-offset #'(0 . 0.6) \staccato r |
          \once \override DynamicLineSpanner.Y-offset = #-4.8 r16\sf \once \override Slur.height-limit = #7.1 \override Fingering.avoid-slur = #'inside \once \override Staff.OttavaBracket.shorten-pair = #'(-1.80 . -0.59) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.25) \once \alterBroken extra-offset #'((0 . -4.62)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((0.21 . -0.56) (2.18 . -0.19) (2.18 . -1.68) (0.50 . -1.11)) Slur e'''-\tweak extra-offset #'(0 . 1.1) -5(_\tweak extra-offset #'(-0.07 . -1.57) _\markup { \fontsize #0.2 \italic "cresc." } d''' c''' b'' a''-1 \ottava #0 g''-3 f'' \once \override Beam.positions = #'(0.50 . -0.70) e''-1 d''-4 c'' b' \once \override Beam.positions = #'(-0.51 . -2.11) a'-1 g'-3 f' e' |
          d'-2 e' f' e' d' e' f' e' d'2) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.93) (Y-offset . 117.48) (alignment-distances . (11.12))) \euterpes-bars "31.27 59.35 89.65 103.63" \euterpes-places "6.388 8.253 10.03 11.68 13.55 16.24 18.83 20.7 22.56 24.32 26.08 29.09 | 33.17 34.76 36.63 38.4 39.98 42.7 45.51 47.09 48.95 50.81 52.68 54.45 56.04 57.91 | 61 62.86 64.61 66.47 68.33 70.08 71.84 73.69 75.76 77.2 79.06 80.82 82.67 84.44 86.19 87.95 | 91.46 94.66 97.86 101.2" \stemDown \once \override Beam.positions = #'(-3.81 . -2.80) \shape #'((-0.02 . -3.72) (1.25 . -2.60) (-0.44 . -2.26) (-0.39 . -1.09)) Slur g16-\tweak extra-offset #'(0 . -0.961) -1(-\tweak extra-offset #'(-1.61 . 0.1) \f a b c' \stemNeutral \revert Fingering.avoid-slur d'8-5)-\tweak extra-offset #'(0 . 0) -. r \once \override Beam.positions = #'(-0.90 . -0.00) \shape #'((-0.14 . 0.12) (1.40 . 0.59) (0.11 . -0.27) (-0.32 . 0.32)) Slur g'16( a' b' c'' d''8)-\tweak extra-offset #'(0 . 0.4) \staccato r |
          \once \override DynamicLineSpanner.Y-offset = #-4.98 \once \override Beam.positions = #'(-0.10 . 0.20) \shape #'((-0.41 . 0.21) (1.70 . 1.09) (0.57 . -0.21) (0.26 . 0.35)) Slur c''16(-\tweak extra-offset #'(-0.33 . 0) \f d'' e'' f'' g''8)-\tweak extra-offset #'(0 . 0.33) -. \once \override DynamicLineSpanner.Y-offset = #-5 r \once \override Slur.height-limit = #7.6 \override Fingering.avoid-slur = #'inside \once \override Staff.OttavaBracket.shorten-pair = #'(-1.90 . -0.13) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.28) \once \alterBroken extra-offset #'((0 . -3.03)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((-0.07 . 0.47) (-6.32 . -2.36) (-7.08 . 4.43) (-0.27 . 1.32)) Slur f'''16-5(-\tweak extra-offset #'(-1.1 . -1.2) \ff e''' d''' c''' b''-1 a''-4 \ottava #0 g'' f'' |
          \once \override Beam.positions = #'(0.50 . -0.50) e''-1 d''-4 c'' b' \once \override Beam.positions = #'(-0.30 . -1.91) a'-1 g'-4 f' e' \once \override Beam.positions = #'(-2.20 . -3.91) d'-\tweak extra-offset #'(-0.343 . -0.275) -1 c'-\tweak extra-offset #'(0 . -0.5) -4 b a \once \override Beam.positions = #'(2.51 . 1.00) g-1 f-4 e d |
          c4)-\tweak extra-offset #'(0 . -0.4) -. <g e c'>-\tweak extra-offset #'(0 . -0.31) -. <g e c'>-\tweak extra-offset #'(0 . 0) -. r |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \repeat volta 2 { \grace s16 \clef treble \shape #'((-0.00 . -1.79) (1.88 . 0.66) (-10.19 . 1.62) (-0.96 . -1.45)) Slur c2*1/2( <e g>4 c2*1/2 <f a>4 |
          c2*1/2 <e g>4 c2*1/2 <f a>4 |
          c2*1/2 <e g>4 c2*1/2 <e g>4) |
          \shape #'((-0.08 . 2.83) (1.37 . 2.61) (0.05 . 0.57) (-0.38 . 0.25)) Slur b,4( <f g>)_\tweak extra-offset #'(0.53 . -0.2) _. <f g>_\tweak extra-offset #'(0.53 . -0.24) _. <f g>_\tweak extra-offset #'(0.53 . -0.26) _. |
          \shape #'((-0.24 . 3.62) (0.76 . 3.48) (-0.41 . 1.35) (-1.11 . 1.66)) Slur g,2*1/2( <b, f>4)_\tweak extra-offset #'(0 . -0.56) _. \shape #'((0.34 . 3.83) (1.00 . 3.38) (-1.06 . 1.37) (-1.31 . 1.73)) Slur g,2*1/2( <b, f>4)_\tweak extra-offset #'(0 . -0.43) _. |
          \shape #'((0.58 . 3.83) (1.45 . 3.21) (-1.52 . 1.31) (-1.49 . 1.73)) Slur g,2*1/2( <b, f>4)_\tweak extra-offset #'(0 . -0.59) _. \shape #'((0.66 . 3.83) (1.34 . 3.33) (-0.63 . 1.27) (-0.88 . 1.59)) Slur g,2*1/2( <b, f>4)_\tweak extra-offset #'(0 . -0.49) _. |
          \shape #'((0.32 . 3.95) (1.21 . 3.71) (0.18 . 1.28) (-0.98 . 1.23)) Slur g,2*1/2( <b, f>4)_\tweak extra-offset #'(0 . -0.71) _. \shape #'((-0.01 . 4.09) (1.99 . 4.46) (0.49 . 2.46) (0.07 . 2.82)) Slur g,2*1/2( <d f>4)_\tweak extra-offset #'(0 . -0.47) _. |
          \shape #'((0.21 . 3.07) (1.86 . 3.23) (0.85 . 1.62) (0.36 . 1.94)) Slur c4-\tweak extra-offset #'(0.343 . -0.412) ^5( <e g>)_\tweak extra-offset #'(0 . -0.46) _. <e g>_\tweak extra-offset #'(0 . -0.37) _. <e g>_\tweak extra-offset #'(0 . 0) _. |
          } \repeat volta 2 { \shape #'((0.24 . 3.13) (2.67 . 3.12) (-0.31 . 0.53) (-0.88 . 0.69)) Slur d4( <fis a c'>)_\tweak extra-offset #'(0 . -0.31) _. <fis a c'>_\tweak extra-offset #'(0 . 0) _. <fis a c'>_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((0.62 . 3.64) (2.08 . 3.12) (-0.32 . 0.93) (-0.76 . 0.99)) Slur d4( <g b>)_\tweak extra-offset #'(0 . 0) _. <g b>_\tweak extra-offset #'(0 . 0) _. <g b>_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((-0.30 . 3.09) (1.14 . 2.57) (-0.47 . 0.44) (-0.90 . 0.57)) Slur d4( <fis a c'>)_\tweak extra-offset #'(0 . 0) _. <fis a c'>_\tweak extra-offset #'(0 . -0.33) _.^\markup { \italic "cresc." } <fis a c'>_\tweak extra-offset #'(0 . -0.41) _. |
          \oneVoice <g b>4_\tweak extra-offset #'(0 . 0) _. r <d a>_\tweak extra-offset #'(0 . -0.35) _. r |
          \clef bass \voiceOne \shape #'((-0.46 . 2.35) (1.88 . 2.17) (-0.09 . -0.06) (-0.30 . 0.07)) Slur b,,4( <d, g,>)_\tweak extra-offset #'(0 . 0) _. <d, g,>_\tweak extra-offset #'(0 . 0) _. <d, g,>_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((0.19 . 0.83) (1.97 . 1.01) (-0.53 . -0.58) (-0.59 . -0.01)) Slur c,4( <e, a,>)_\tweak extra-offset #'(0 . 0) _. <e, a,>_\tweak extra-offset #'(0 . 0) _. <e, a,>_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((0.70 . 1.28) (1.99 . 1.34) (-0.60 . -0.56) (-0.95 . -0.37)) Slur d,2*1/2( <g, b,>4)_\tweak extra-offset #'(0 . 0) _. \shape #'((0.28 . 1.56) (1.80 . 1.72) (-0.69 . -0.45) (-1.07 . -0.32)) Slur d,2*1/2( <a, c>4)_\tweak extra-offset #'(0 . 0) _. |
          \oneVoice <g, b,>4-\tweak extra-offset #'(0 . 0) -. r \clef treble \set fingeringOrientations = #'(left) \shape #'((-0.01 . -1.37) (-0.61 . -0.72) (-8.53 . -0.39) (0.41 . -2.82)) Slur <g-4 d'-1>(-\tweak extra-offset #'(0 . 0) -._\tweak extra-offset #'(-1.06 . -0.1) _\markup { \italic "poco marc." } \unset fingeringOrientations <g d'>-\tweak extra-offset #'(0 . 0) -. |
          <c' e'>4-\tweak extra-offset #'(0.069 . -0.343) ^2-\tweak extra-offset #'(0.069 . -0.343) ^1 \once \override Hairpin.shorten-pair = #'(0.2 . 1.6) <g d'>-\tweak extra-offset #'(0 . -0.79) \< <e c'> <c' e'>\! |
          \set fingeringOrientations = #'(left) <g-\tweak extra-offset #'(-0.069 . -0.343) -4 d'-1>2)-^ \unset fingeringOrientations \shape #'(((0.31 . -0.16) (0.28 . -0.66) (-2.75 . 0.77) (0.01 . 0.37)) ((-0.05 . 0.15) (1.66 . 0.09) (-5.95 . -0.46) (-0.27 . -1.94))) Slur <g d'>4(-\tweak extra-offset #'(0 . 0) -. <g d'>-\tweak extra-offset #'(0 . 0) -. |
          <c' e'>4 \once \override Hairpin.shorten-pair = #'(0.0 . -1.6) \once \override Hairpin.height = #0.55 <g d'>-\tweak extra-offset #'(-1.01 . 0.45) \< <e c'> <c' e'>\! |
          <g d'>1)-^ |
          \clef bass <g, b, d f!>2 <g, b, d f> |
          <g, b, d f>1 |
          <g, c e>2 <g, b, f> |
          \clef treble \voiceOne \shape #'((-0.07 . 3.06) (1.80 . 3.33) (0.67 . 1.80) (0.10 . 2.17)) Slur c2*1/2( <e g>4)_\tweak extra-offset #'(0 . -0.44) _. \shape #'((0.05 . 3.13) (2.43 . 3.74) (0.71 . 1.92) (0.14 . 2.37)) Slur c2*1/2( <f a>4)_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((0.23 . 2.97) (1.62 . 3.15) (-0.10 . 0.99) (-0.06 . 1.42)) Slur c2*1/2( <e g>4)_\tweak extra-offset #'(0 . -0.41) _. \shape #'((0.16 . 3.12) (0.61 . 2.12) (-2.06 . 1.19) (-0.58 . 1.19)) Slur c2*1/2( <f a>4)_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((-0.11 . 3.10) (0.52 . 3.00) (0.81 . 1.28) (-0.84 . 1.38)) Slur c2*1/2( <e g>4)_\tweak extra-offset #'(0 . 0) _. <e g>_\tweak extra-offset #'(0 . 0) _. <e g>_\tweak extra-offset #'(0 . -0.32) _. |
          \shape #'((-0.24 . 4.82) (0.29 . 4.45) (0.95 . 2.22) (-0.60 . 2.17)) Slur g,4( <b, f>)_\tweak extra-offset #'(0 . 0) _. <b, f>_\tweak extra-offset #'(0 . -0.31) _. <b, f>_\tweak extra-offset #'(0 . 0) _. |
          \clef bass \shape #'((0.06 . 1.99) (1.09 . 1.47) (-0.45 . 0.24) (-0.01 . -0.08)) Slur f,2*1/2( <g, b, d>4)_\tweak extra-offset #'(0 . 0) _. \shape #'((0.02 . 2.05) (1.28 . 1.57) (-0.61 . 0.02) (-0.97 . 0.12)) Slur f,2*1/2( <g, b, d>4)_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((-0.12 . 2.36) (1.50 . 1.95) (0.01 . 0.18) (-0.39 . 0.20)) Slur e,2*1/2( <g, c>4)_\tweak extra-offset #'(0 . 0) _. \shape #'((0.08 . 2.12) (1.62 . 1.77) (-0.11 . -0.03) (-0.55 . 0.05)) Slur f,2*1/2( <a, d>4)_\tweak extra-offset #'(0 . 0) _. |
          \shape #'((-0.10 . 2.05) (1.31 . 1.89) (-0.11 . 0.12) (-0.76 . 0.24)) Slur g,2*1/2( <c e>4)_\tweak extra-offset #'(0 . 0) _. \shape #'((-0.37 . 0.43) (-2.20 . 1.19) (-5.78 . -0.88) (-0.46 . -0.65)) PhrasingSlur \shape #'((-0.09 . -0.61) (2.82 . 0.47) (0.05 . -1.13) (0.40 . -1.93)) Slur g,,2*1/2(_\( <b,, f,>4 |
          \oneVoice <c, e,>4)\)-\tweak extra-offset #'(0 . 0) -. <c, e, g,>-\tweak extra-offset #'(0 . 0) -. <c, e, g,>-\tweak extra-offset #'(0 . 0) -. r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 c2 c |
          c2 c |
          c2 c |
          b,1 |
          g,2 g, |
          g,2 g, |
          g,2 g, |
          c1 |
          } \repeat volta 2 { d1 |
          d1 |
          d1 |
          s1 |
          b,,1 |
          c,1 |
          d,2 d, |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          c2 c |
          c2 c |
          c2 s |
          g,1 |
          f,2 f, |
          e,2 f, |
          g,2 g,, |
          s1 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
