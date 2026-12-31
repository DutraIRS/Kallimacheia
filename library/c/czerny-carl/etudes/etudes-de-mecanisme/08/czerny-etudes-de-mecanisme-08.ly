\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 8, pages 14 and 15 of the print.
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
  first-page-number = 14
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.91 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-1.29 } } % printed page number
  evenHeaderMarkup = \markup \lower #-0.64 \fill-line { \concat { \hspace #-1.35 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #3.95 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #1.92 \fill-line { \concat { \hspace #-0.04 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 4.34\mm
  bottom-margin = 10.75\mm
  left-margin = 16.00\mm
  right-margin = 14.72\mm
  indent = 11.68\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "8." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(-0.73 . -0.13) \tempo \markup \concat { \bold "Vivace." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {2} #1 \fontsize #-1 " = 84.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 1.85) (alignment-distances . (10.14))) \euterpes-bars "52.3 98.47" \euterpes-places "8.95 11.66 14.48 16.99 19.9 22.61 25.33 28.03 30.64 33.36 35.98 38.79 41.5 44.21 47.02 49.84 | 54.15 56.97 59.69 62.5 65.31 68.23 71.04 73.85 76.66 79.38 82.09 84.9 87.82 90.73 93.54 96.36" \once \override DynamicLineSpanner.Y-offset = #-5.07 \once \override Slur.height-limit = #6.1 \once \override Beam.positions = #'(1.71 . 4.41) \shape #'(((0.45 . 0.68) (7.78 . 0.23) (3.75 . -1.94) (-0.06 . -0.13)) ((0.49 . 0.66) (10.05 . 1.37) (5.26 . 0.96) (0.91 . 0.06)) ((0.01 . 3.62) (-8.66 . -0.10) (-9.98 . 1.35) (-0.38 . -0.85))) Slur c32-\tweak extra-offset #'(-0.069 . -0.343) -1(-\tweak extra-offset #'(-0.57 . 0) \p d \override Fingering.avoid-slur = #'inside e-3 f-1 g a b c' \once \override Beam.positions = #'(2.51 . 5.31) e-1 f g-3 a-1 b c' d' e' |
        \once \override Beam.positions = #'(-4.81 . -1.91) g-\tweak extra-offset #'(0 . -2) -1 a b c'-\tweak extra-offset #'(0 . -0.9) -1 d' e' f' g' \once \override Beam.positions = #'(-4.10 . -1.31) b-\tweak extra-offset #'(0 . -1.1) -1 c' d'-3 e'-1 f' g' a' b' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 25.90) (alignment-distances . (9.60))) \euterpes-bars "38.29 71.7 104.76" \euterpes-places "6.422 8.53 10.45 12.45 14.26 16.47 18.37 20.38 22.39 24.49 26.4 28.51 30.31 32.42 34.43 36.44 | 39.85 41.76 43.87 45.87 47.88 49.98 51.89 54 55.9 57.91 60.02 61.93 64.03 66.04 67.95 70.05 | 73.47 75.37 77.29 79.29 81.2 83.21 85.11 87.21 89.12 91.13 93.14 94.95 96.94 99.06 101 103.1" \once \override Beam.positions = #'(-3.61 . -1.00) c' d' e' f' g' a' b' c'' \once \override Beam.positions = #'(-2.51 . -0.71) e' f' g' a' b' c'' d'' e'' |
        \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.20 . -1.20) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.05) \once \alterBroken extra-offset #'((0 . -1.71) (-0.31 . -2.23)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \override Beam.positions = #'(-4.81 . -1.81) g'32 a' b' c'' d'' e'' f'' g'' \once \override Beam.positions = #'(-3.61 . -0.70) c''-\tweak extra-offset #'(0 . -0.824) -1 d'' e''-3 f''-1 g'' a'' b'' c'''-\tweak extra-offset #'(0.137 . 0.343) -5 |
        \once \override Beam.positions = #'(-1.80 . -0.81) g''32-1-\tweak extra-offset #'(-1.68 . 0.65) \f a'' b'' c''' d'''-\tweak extra-offset #'(0.55 . 0.14) ->_5 c''' b'' a'' \once \override Beam.positions = #'(-1.70 . -0.71) g'' a'' b'' c''' d'''-\tweak extra-offset #'(0.55 . 0.27) -> c''' b'' a'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 50.50) (alignment-distances . (9.98))) \euterpes-bars "40 77.06 103.3" \euterpes-places "6.325 8.425 10.53 12.63 14.82 16.92 19.12 21.22 23.42 25.52 27.62 29.72 31.92 34.02 36.21 38.22 | 41.91 44.03 46.14 48.25 50.36 52.48 54.49 56.7 59.71 61.82 63.94 66.05 68.16 70.27 72.38 75.3 | 78.99 82.02 84.05 86.17 88.38 90.5 92.71 94.83 96.94 100.9" g''32 a'' b'' c''' d'''-\tweak extra-offset #'(0.31 . -1.2) -> c''' b'' a'' \once \override Beam.positions = #'(-1.71 . -3.21) g''-1 a''-2 g''-1 a''-2 g''-1 f''-4 e'' d'' |
        \once \override Beam.positions = #'(-3.10 . -5.00) c''32-\tweak extra-offset #'(0 . -0.343) -1 d'' e''-3 d'' c''-\tweak extra-offset #'(0 . -0.343) -1 b'-\tweak extra-offset #'(0.069 . -1.442) -3 a' g' \once \override Beam.positions = #'(-5.01 . -2.31) fis'-\tweak extra-offset #'(0 . -2.197) -2 g'-\tweak extra-offset #'(0 . -2.128) -1 a' b' c''-\tweak extra-offset #'(0 . -1.098) -1 d'' e'' fis'' |
        \once \override Beam.positions = #'(-3.41 . -3.41) g''32-5 fis'' g'' fis'' g''-5 d''-\tweak extra-offset #'(0.137 . -0.343) -3 b'-\tweak extra-offset #'(0 . -1.167) -2 d''-\tweak extra-offset #'(-0.069 . -0.412) -3 g'8)-\tweak extra-offset #'(0 . 0) -.-1 \ottava #0 r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 77.52) (alignment-distances . (9.96))) \euterpes-bars "39.95 72.29 104.7" \euterpes-places "8.038 10.2 12.04 14.15 16.15 18.06 19.97 22.18 24.08 26.18 28.18 30.19 32.19 34.2 36.2 38.11 | 41.72 43.62 45.52 47.42 49.32 51.22 53.31 55.3 57.2 59.1 61 63 65 66.91 68.8 70.7 | 74 76.01 77.92 79.94 81.95 83.86 85.87 87.78 89.69 91.61 93.62 95.53 97.43 99.45 101.4 103.3" \once \override Beam.positions = #'(-0.30 . -2.61) \shape #'(((1.17 . -1.66) (9.28 . -0.94) (-9.04 . 1.25) (-0.03 . 0.70)) ((0.75 . 0.67) (5.76 . 1.18) (-5.19 . -0.17) (-0.54 . -1.47))) Slur f''!32-5-\tweak extra-offset #'(-0.72 . 0.24) \f( e'' d'' c'' b'-1 a'-3 g' f' \once \override Beam.positions = #'(-0.41 . -3.21) d''-5 c'' b' a' g'-1 f'-3 e' d' |
        \once \override Beam.positions = #'(-0.70 . -3.51) c''-5 b' a' g' f'-1 e'-3 d' c' \once \override Beam.positions = #'(-1.31 . -4.20) b'-5 a' g' f' e'-1 d'-3 c'-\tweak extra-offset #'(0 . -0.4) -2 b-\tweak extra-offset #'(0 . -1) -1 |
        \once \override Beam.positions = #'(-4.10 . -4.20) c'32-\tweak extra-offset #'(0.137 . -0.412) -3 g a b-\tweak extra-offset #'(0.069 . -1.373) -3 c'-\tweak extra-offset #'(0.137 . -1.03) -1 d' e' d' \once \override Beam.positions = #'(-3.41 . -1.10) c' d' e'-3 f'-1 g' a' b' c''-5 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 102.06) (alignment-distances . (9.28))) \euterpes-bars "37.06 70.73 104.76" \euterpes-places "6.308 8.408 10.21 12.21 14.1 16.1 18.2 20 21.91 23.7 25.8 27.79 29.58 31.5 33.49 35.3 | 38.6 40.7 42.79 44.79 46.89 48.89 50.89 52.99 54.89 56.89 58.99 60.99 62.97 65 67.09 69.09 | 72.4 74.5 76.59 78.68 80.58 82.69 84.69 86.79 88.69 90.89 92.69 94.79 96.79 98.79 100.8 102.8" \once \override Beam.positions = #'(-1.71 . -1.71) g'32-1 a'-2 g'-1 a'-2 g' a' g' a' \once \override Beam.positions = #'(-1.71 . -1.71) g' a' g' a' g' a' g' a' |
        \once \override Beam.positions = #'(-1.60 . -0.71) \shape #'(((1.10 . -0.07) (4.35 . 1.60) (-1.29 . 1.86) (-0.05 . 0.16)) ((0.47 . 0.77) (7.02 . 3.14) (-3.00 . -0.40) (0.23 . -1.64))) Slur g'32-\tweak extra-offset #'(0.069 . 0.481) -1)(\p a' b'-3 c''-1 d'' e'' f'' g'' \once \override Beam.positions = #'(-1.91 . -0.50) f' g' a'-3 b'-1 c'' d'' e'' f'' |
        \once \override Beam.positions = #'(-2.21 . -0.61) e' f' g' a' b' c'' d'' e'' \once \override Beam.positions = #'(-2.81 . -0.51) d' e' f' g' a' b' c'' d'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -1.06) (Y-offset . 127.32) (alignment-distances . (9.26))) \euterpes-bars "39.11 69.32 104.76" \euterpes-places "6.401 8.7 10.59 12.68 14.58 16.67 18.65 20.74 22.93 24.83 26.92 29.01 31 33.09 35.09 37.18 | 40.85 44.96 46.97 49.08 51.08 53.08 55.19 57.29 59.2 61.21 63.21 65.32 67.42 | 71.02 73.23 75.33 77.43 79.64 81.84 84.04 86.05 88.25 90.36 92.56 94.67 96.77 98.87 100.8 102.9" \once \override Beam.positions = #'(-2.91 . -0.50) c' d' e' f' g' a' b' c'' \once \override Beam.positions = #'(-2.61 . -0.31) e' f' g'-3 a'-1 b' c'' d'' e'' |
        d''8-\tweak extra-offset #'(0 . 0.549) -4)-\tweak extra-offset #'(0 . 0.47) -. \once \override Beam.positions = #'(-3.21 . -2.30) \shape #'((0.82 . -1.52) (2.31 . -1.05) (-7.07 . 2.61) (-1.12 . 0.64)) Slur d'32-3([ e' f' e'] \once \override Beam.positions = #'(5.21 . 1.51) d' c' b-1 a-3 g f-1 e-3 d-2 |
        \shape #'(((1.16 . -1.63) (5.63 . 0.34) (-4.81 . 0.91) (-0.04 . -1.58)) ((0.47 . -1.21) (9.14 . 2.47) (3.70 . 0.94) (0.09 . 0.48)) ((0.53 . -2.11) (13.77 . 2.52) (-8.99 . 3.53) (-0.73 . -0.17)) ((1.67 . 2.47) (9.35 . -11.05) (-10.79 . -6.32) (-1.98 . 6.52))) Slur \once \override Beam.positions = #'(1.71 . 4.51) c32-1)( d e f-4 g-1 a b c'-4 \once \override Beam.positions = #'(5.41 . 1.71) d'-5_\tweak extra-offset #'(0.14 . -1.41) _\markup { \fontsize #-0.5 \italic "cresc." } c' b a g-1 f-4 e-3 d-2 |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.06) (Y-offset . 3.38) (alignment-distances . (10.18))) \euterpes-bars "37.96 71.56 104.76" \euterpes-places "6.204 8.112 10.11 12.11 14.01 16.11 18.2 20.29 22.18 24.19 26.29 28.19 30.2 32.09 34.09 36.19 | 39.49 41.59 43.59 45.58 47.58 49.67 51.67 53.67 55.47 57.77 59.67 61.76 63.67 65.57 67.77 69.67 | 73.06 75.25 77.25 79.35 81.15 83.25 85.15 87.15 89.14 91.24 93.14 95.15 97.15 99.15 101 103.1" \stemDown e32-\tweak extra-offset #'(-0.069 . -3.021) -1 f g a-\tweak extra-offset #'(0.069 . -2.265) -4 b-\tweak extra-offset #'(0.137 . -1.098) -1 c' d' e' \stemNeutral \once \override Beam.positions = #'(-2.21 . -5.71) f'-5 e' d' c' b-\tweak extra-offset #'(0.069 . -1.098) -1 a-\tweak extra-offset #'(-0.069 . -2.265) -4 g-\tweak extra-offset #'(0.137 . -2.128) -3 f-\tweak extra-offset #'(0.206 . -2.197) -2 |
        \once \override Beam.positions = #'(-4.91 . -2.41) g32-\tweak extra-offset #'(0.069 . -2.265) -1 a b c'-\tweak extra-offset #'(0 . -0.412) -4 d'-\tweak extra-offset #'(0.137 . -0.412) -1 e' f' g' \once \override Beam.positions = #'(-1.71 . -4.91) a'-5 g' f' e' d'-\tweak extra-offset #'(0.069 . -0.412) -1 c'-\tweak extra-offset #'(0.137 . -0.481) -4 b a |
        \once \override Beam.positions = #'(-3.70 . -1.61) b32-\tweak extra-offset #'(0.069 . -1.167) -1-\tweak extra-offset #'(-1.34 . 0.1) \f c' d' e'-4 f'-1 g' a' b' \once \override Beam.positions = #'(-1.01 . -2.61) c''-\tweak extra-offset #'(-0.58 . 0.38) \sf b'-4 c'' b' c'' b' c''-\tweak extra-offset #'(0.206 . 0.343) -5 a'-\tweak extra-offset #'(0.206 . 0.412) -3 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.06) (Y-offset . 26.63) (alignment-distances . (10.55))) \euterpes-bars "37.75 71.54 104.76" \euterpes-places "6.114 8.108 10 12.09 13.99 15.98 18.07 19.97 22.15 24.14 26.14 27.93 30.22 32.02 34.1 36.19 | 39.5 41.6 43.6 45.6 47.61 49.62 51.62 53.63 55.43 57.64 59.64 61.75 63.75 65.56 67.76 69.77 | 73.13 75.27 77.27 79.27 81.17 83.26 85.36 87.26 89.26 91.16 93.46 95.36 97.44 99.45 101.4 103.4" \once \override Beam.positions = #'(-2.00 . -0.01) g'32-1\ff a' b' c''-\tweak extra-offset #'(0.069 . 0.343) -1 d''-\tweak extra-offset #'(0.069 . 0.343) -2 e''-\tweak extra-offset #'(0.137 . 0.412) -3 f''-4 g''-1 \once \override Staff.OttavaBracket.shorten-pair = #'(-0.80 . -0.59) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.03) \once \alterBroken extra-offset #'((0 . -2.56)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" a'' b''-\tweak extra-offset #'(0 . 0.481) -3 c'''-\tweak extra-offset #'(-0.069 . 0.481) -1 d''' e''' f''' g'''-\tweak extra-offset #'(0.137 . 0.549) -5 f''' |
        e'''32 d''' c'''-\tweak extra-offset #'(0 . 0.412) -1 b''-4 a'' \ottava #0 g'' f''-1 e''-\tweak extra-offset #'(0.137 . 0.412) -3 \once \override Beam.positions = #'(-0.81 . -3.41) d'' c''-1 b'-4 a' g' f'-1 e'-3 d' |
        \once \override Beam.positions = #'(-3.71 . -1.00) c'32-\tweak extra-offset #'(0.069 . -0.892) -1 d' e'-3 f'-1 g' a' b' c''-\tweak extra-offset #'(0.069 . 0.343) -5 \once \override Beam.positions = #'(-1.31 . -3.51) g'-2 a'-3 g' a' g' f'-1 e'-3 d'-\tweak extra-offset #'(-0.206 . -0.412) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.06) (Y-offset . 55.19) (alignment-distances . (10.08))) \euterpes-bars "43.8 83.2 103.3" \euterpes-places "6.351 8.725 11.01 13.38 15.75 18.13 20.5 22.88 25.25 27.62 29.91 32.28 34.56 36.94 39.31 41.68 | 45.58 47.97 50.28 52.67 54.98 57.38 59.86 62.08 64.47 66.87 69.09 71.48 73.88 76.27 78.67 81.07 | 85.62 90.22 94.73 99.6" \once \override Beam.positions = #'(-3.61 . -1.00) c'32-\tweak extra-offset #'(0 . -1.03) -1 d' e' f'-1 g' a' b' c'' \once \override Beam.positions = #'(-1.51 . -3.61) g'-2 a' g' a' g' f'-1 e'-4 d'-3 |
        \once \override Beam.positions = #'(5.41 . 3.31) c'32-\tweak extra-offset #'(0 . 1.991) _2 e'-\tweak extra-offset #'(-0.069 . 2.952) _4 c'-\tweak extra-offset #'(0.069 . 2.128) _2 g-\tweak extra-offset #'(0.137 . 0.412) _1 e_2 c'-\tweak extra-offset #'(0.137 . 2.059) _5 g-\tweak extra-offset #'(0.069 . 0.412) _3 e_2 \once \override Beam.positions = #'(3.11 . 3.11) c_1 d e f g e g e |
        \once \override Beam.positions = #'(3.71 . 3.51) c8-\tweak extra-offset #'(0 . -0.47) -.)[ \set fingeringOrientations = #'(left) <e-2 g-3 c'-5>-\tweak extra-offset #'(0 . 0) -. \unset fingeringOrientations c-\tweak extra-offset #'(0 . 0) -.] r |
        }
      }
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \autoBeamOff <c, e, g,>8-\tweak extra-offset #'(0 . 0) -. r <c, e, g,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, e, c,>-\tweak extra-offset #'(0 . 0) -.^\tweak extra-offset #'(-0.17 . 0.34) ^\markup { \italic "cresc." } r <g,, f, d,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, e, c,>-\tweak extra-offset #'(0 . 0) -. r <g, e, c,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, e, c,>-\tweak extra-offset #'(0 . 0) -. r <g, e, c,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, f d b,>-\tweak extra-offset #'(0 . 0.44) -. r <g, f d b,>-\tweak extra-offset #'(0 . 0.42) -. r |
        <g, f d b,>-\tweak extra-offset #'(0 . 0.36) -. r <g, f d b,>-\tweak extra-offset #'(0 . 0.37) -. r |
        <e c>-\tweak extra-offset #'(0 . 0) -. r <d, c a,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, b,>-\tweak extra-offset #'(0 . 0) -. r r4 |
        } \repeat volta 2 { <g, d b,>8-\tweak extra-offset #'(0 . 0) -. r <g, d b,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, e c>-\tweak extra-offset #'(0 . 0) -. r <g, f d>-\tweak extra-offset #'(0 . 0.32) -. r |
        <e c>-\tweak extra-offset #'(0 . 0) -. r <e c>-\tweak extra-offset #'(0 . 0.33) -. r |
        <g, b, d>8-\tweak extra-offset #'(0 . 0.35) -.[ <g, c e>-\tweak extra-offset #'(0 . 0) -. <g, b, d>-\tweak extra-offset #'(0 . 0.32) -.] r |
        <g, d b,>-\tweak extra-offset #'(0 . 0) -. r <g, d b,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, e c>-\tweak extra-offset #'(0 . 0) -. r <g, f b,>-\tweak extra-offset #'(0 . 0) -. r |
        <e c>-\tweak extra-offset #'(0 . 0) -. r <g, c,>-\tweak extra-offset #'(0 . 0) -. r |
        <g, b,>-\tweak extra-offset #'(0 . 0) -. r r4 |
        \set fingeringOrientations = #'(left) \shape #'(((0.42 . -0.22) (4.73 . -1.35) (-5.86 . 1.07) (-0.94 . 1.91)) ((0.25 . 1.15) (6.62 . 0.59) (2.65 . -1.22) (15.4 . -0.32))) Slur <c,-4 e,-2>4_( <b,,-5 g,-\tweak extra-offset #'(0 . 0.343) -1> \unset fingeringOrientations |
        <g, c,> <g, d, b,> |
        <e, c>4 <f, c> |
        <f, d>4 <fis, a, es>) |
        <g, c e!>2 |
        \shape #'((0.08 . -0.74) (2.37 . -0.95) (-5.05 . -0.37) (-1.36 . -0.33)) Slur <g, e c>4( <g, f b,> |
        <e c>8)-\tweak extra-offset #'(0 . 0) -. r <g, f b,>-\tweak extra-offset #'(0 . 0) -. r |
        <e c>-\tweak extra-offset #'(0 . 0) -. r <g, f b,>-\tweak extra-offset #'(0 . 0) -. r |
        <e c>-\tweak extra-offset #'(0 . 0) -. r <e, c,>-\tweak extra-offset #'(0 . 0) -. r |
        \once \override Beam.positions = #'(-3.50 . -3.70) <e, c,>[-\tweak extra-offset #'(0 . 0) -. <g, c,>-\tweak extra-offset #'(0 . 0) -. <e, c,>]-\tweak extra-offset #'(0 . 0) -. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
