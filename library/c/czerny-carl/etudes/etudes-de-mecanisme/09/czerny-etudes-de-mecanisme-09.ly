\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 9, pages 15 and 16 of the print.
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
  first-page-number = 15
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.74 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.88 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.32 \fill-line { \concat { \hspace #-1.22 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #3.21 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #2.20 \fill-line { \concat { \hspace #-1.13 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 4.69\mm
  bottom-margin = 10.75\mm
  left-margin = 16.68\mm
  right-margin = 13.99\mm
  indent = 11.85\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "9." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 2/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #1.3 \once \override Score.MetronomeMark.extra-offset = #'(-0.12 . 0.16) \tempo \markup \concat { \bold "Allegretto vivace." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 80.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.69) (Y-offset . 82.39) (alignment-distances . (10.45))) \euterpes-bars "53.19 98.911" \euterpes-places "10.8 13.39 16.19 18.7 21.4 24 26.8 29.4 32.09 34.79 37.39 40.09 42.56 45.28 47.98 50.69 | 55.49 58.19 60.88 63.68 66.38 69.07 71.77 74.57 77.27 79.97 82.77 85.47 88.17 90.87 93.56 96.26" \once \override DynamicLineSpanner.Y-offset = #-4.36 \set fingeringOrientations = #'(left) \shape #'((1.04 . 0.06) (0.86 . -0.97) (-2.79 . 0.70) (0.15 . -0.39)) Slur <a-1 f'-5>4(-\tweak extra-offset #'(-0.65 . 0.27) \p \unset fingeringOrientations <a c'-\tweak extra-offset #'(0 . -0.343) -2>8)-\tweak extra-offset #'(0 . 0) -. r |
          \set fingeringOrientations = #'(left) \shape #'((0.74 . 0.37) (1.86 . -0.41) (-6.91 . 0.28) (-0.07 . 0.35)) Slur <c'-2 a'-5>4( <a-1 f'-4>8)-\tweak extra-offset #'(0 . 0) -. r \unset fingeringOrientations |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.69) (Y-offset . 105.41) (alignment-distances . (9.68))) \euterpes-bars "39.76 72.55 105.34" \euterpes-places "8.903 10.67 12.53 14.29 16.24 18.01 19.87 21.73 25.31 27.26 29.03 30.89 32.65 34.51 36.37 38.13 | 41.51 43.37 45.14 47.01 48.87 50.73 52.5 54.36 56.23 58 59.86 61.72 63.58 65.45 67.31 69.17 | 74.33 76.08 77.83 79.86 81.61 83.45 85.2 86.95 88.99 90.74 92.77 94.52 96.27 99.05 101.8 103.6" \shape #'((1.47 . 0.25) (5.17 . 0.27) (-0.32 . -0.91) (-1.03 . 0.06)) Slur <c' e' g'-\tweak extra-offset #'(0.069 . -0.618) -3>4( <c' e' bes'>8)-\tweak extra-offset #'(0 . 0) -. <c' e' bes'>-\tweak extra-offset #'(0 . 0) -. |
          <c' e' g'-4>2 |
          \set fingeringOrientations = #'(left) \shape #'(((0.78 . 0.23) (1.45 . -0.18) (-7.59 . 0.04) (-1.04 . -1.68)) ((0.76 . 0.36) (1.19 . 0.41) (0.29 . -0.20) (-0.02 . 0.28))) Slur <f'-\tweak extra-offset #'(0.137 . 0.013) -1 a'-3>4( <f' d''-5> \unset fingeringOrientations |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.69) (Y-offset . 126.70) (alignment-distances . (9.81))) \euterpes-bars "42.4 78.45 103.9" \euterpes-places "8.998 11.12 14.15 16.18 18.2 20.23 22.35 24.37 26.4 28.33 30.27 32.3 34.42 36.44 38.56 40.58 | 44.35 46.35 48.45 51.24 53.34 55.34 57.53 59.42 61.53 63.53 66.39 68.51 70.41 72.61 74.7 76.6 | 80.59 82.67 84.57 86.73 88.72 90.8 93.71 95.61 97.69 101.9" <f' g' b'!-\tweak extra-offset #'(-0.137 . 0.549) -4>4) <b'! d'' f'' g''> |
          \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-2.20 . -0.63) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.27) \once \alterBroken extra-offset #'((0 . -2.16)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((1.10 . 0.85) (-0.86 . 0.02) (3.23 . 5.13) (0.12 . 0.35)) Slur e'''32-\tweak extra-offset #'(0 . 0.412) -5-\tweak extra-offset #'(-0.55 . 0.48) \f( d''' c''' b''! a''-1 g''-4 \ottava #0 f'' e'' \once \override Beam.positions = #'(-0.61 . -3.21) d''-1 c''-4 b'! a' g'-1 f'-4 e' d' |
          \once \override Beam.positions = #'(-3.31 . -0.50) c'32-\tweak extra-offset #'(0.069 . -0.961) -1 d' e' f'-1 g' a' b'! c''-5 c'8)-\tweak extra-offset #'(0 . 0) -. r |
          } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.51) (Y-offset . 3.01) (alignment-distances . (9.88))) \euterpes-bars "40.81 72.78 105.34" \euterpes-places "9.686 11.83 13.66 15.39 17.33 19.17 21.1 23.04 24.67 26.7 28.54 30.47 32.31 34.14 37.11 38.95 | 42.41 44.25 46.29 48.02 50.06 51.79 53.73 55.56 57.3 59.23 61.07 63.11 64.94 66.98 68.72 70.66 | 74.52 76.47 78.31 80.25 82.1 83.94 85.88 87.72 89.66 91.5 93.34 95.19 97.03 98.98 100.7 102.8" \shape #'((0.77 . 0.35) (1.19 . -0.34) (-4.08 . 0.26) (0.12 . -0.25)) Slur <g' bes'!>4(-\tweak extra-offset #'(-0.86 . -0.93) \mf^2^4 <e' g'>8)-\tweak extra-offset #'(0 . 0) -.^1^2 r |
          \shape #'((0.63 . 0.02) (1.33 . -0.67) (-2.96 . 0.02) (-0.34 . -0.51)) Slur <f' a'>4(-\tweak extra-offset #'(0.069 . -0.343) ^3-\tweak extra-offset #'(0.069 . -0.343) ^5 <a f'>8)-\tweak extra-offset #'(0 . 0.45) -.^1^4 r |
          \shape #'(((0.99 . 0.56) (2.02 . 0.66) (-2.83 . 1.96) (-0.08 . 0.54)) ((1.00 . -0.02) (0.78 . -0.44) (-0.24 . -0.21) (-0.15 . -0.02))) Slur <bes e'>4(^2^4_\markup { \italic "cresc." } <a f'-\tweak extra-offset #'(-0.069 . -1.098) -5> |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.51) (Y-offset . 27.45) (alignment-distances . (9.76))) \euterpes-bars "39.77 74.06 105.34" \euterpes-places "8.923 10.86 12.71 14.55 16.49 18.42 20.17 22.11 24.6 26.53 28.47 30.23 32.17 34.01 35.85 37.79 | 41.25 43.16 44.99 46.94 48.78 50.62 52.55 54.49 56.93 58.97 60.81 62.76 64.49 66.43 68.36 70.2 | 75.56 77.56 79.6 81.23 83.17 85.15 86.94 88.78 90.62 92.56 94.49 96.23 98.17 100 102 103.9" \oneVoice <c' e' g'-4>4)-\tweak extra-offset #'(-0.86 . -0.72) \sf \once \override Beam.positions = #'(-2.91 . -1.10) \shape #'((0.35 . 1.90) (2.87 . 3.17) (0.27 . 0.49) (-1.55 . 0.95)) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 1.1) \once \override Hairpin.height = #0.60 c'32-\tweak extra-offset #'(0.069 . -0.892) -1(-\tweak extra-offset #'(0 . -0.32) \> d' e'-\tweak extra-offset #'(0.069 . -1.167) -3 f'-\tweak extra-offset #'(0 . -1.098) -1 g' a' bes' c''-5\! |
          \oneVoice <g' bes'>4)-\tweak extra-offset #'(-0.24 . -1.34) \p^2^4 \once \override Staff.OttavaBracket.shorten-pair = #'(-2.10 . -0.98) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.47) \once \alterBroken extra-offset #'((0 . -0.55)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" <g' bes' c'' e''> |
          \oneVoice <a' c'' f''>4_\tweak extra-offset #'(0.07 . 0.58) _\markup { \fontsize #-0.4 \italic "cresc." } <c'' f'' a''> \ottava #0 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.51) (Y-offset . 51.98) (alignment-distances . (9.71))) \euterpes-bars "41.02 73.97 105.34" \euterpes-places "8.904 12.07 13.91 15.86 17.59 19.54 21.38 23.22 25.05 27 28.85 30.69 32.63 34.47 36.32 39.18 | 42.74 45.6 47.54 49.48 51.31 54.07 55.8 57.53 59.14 60.89 62.72 64.45 67.41 69.04 70.98 72.61 | 75.47 77.91 79.55 81.29 84.16 86.01 87.75 89.4 91.14 92.89 94.63 96.48 98.42 100.3 102.2 104.2" \oneVoice \stemDown r32-\tweak extra-offset #'(-0.03 . -0.48) \f \once \override Beam.positions = #'(-3.60 . -4.70) \shape #'((-0.05 . 1.91) (6.47 . 2.11) (-5.13 . 1.12) (-0.54 . 1.11)) Slur b!-\tweak extra-offset #'(-0.069 . -1.304) -3( d'-\tweak extra-offset #'(-0.069 . -0.343) -5 c' b a g a \once \override Beam.positions = #'(-3.30 . -1.11) b-\tweak extra-offset #'(0 . -1.167) -3 c'-\tweak extra-offset #'(0 . -0.686) -1 d' e'-3 f'-1 g' a' b'!-\tweak extra-offset #'(0 . -0.686) -4 |
          \oneVoice \once \override Beam.positions = #'(-0.71 . -1.40) c''32-\tweak extra-offset #'(0.137 . -0.412) -5 b'!-\tweak extra-offset #'(0 . -0.824) -4 c'' b' c'' bes'! a' g' \once \override Beam.positions = #'(-3.41 . -3.51) f'-1 e'-3 d' c'-1 b!-\tweak extra-offset #'(-0.069 . -0.961) -2 c'-\tweak extra-offset #'(0.069 . -0.755) -1 d'-\tweak extra-offset #'(0 . -1.51) -2 e'-\tweak extra-offset #'(0.069 . -0.549) -3) |
          \oneVoice \shape #'((0.64 . 0.06) (0.27 . -0.86) (-4.25 . 0.37) (-0.81 . 0.30)) Slur <a f'>4(-\tweak extra-offset #'(-0.27 . -0.38) \sf^1^5 <a c'>8)-\tweak extra-offset #'(0 . 0) -.^2 r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.51) (Y-offset . 77.58) (alignment-distances . (9.76))) \euterpes-bars "38.93 71.04 105.34" \euterpes-places "8.772 10.83 12.56 14.5 16.44 18.26 20.2 22.13 23.98 25.91 27.84 29.68 31.51 33.45 35.38 37.22 | 40.6 42.53 44.48 46.33 48.38 50.22 51.98 53.93 55.77 57.81 59.56 61.51 63.46 65.31 67.26 69.1 | 72.38 74.83 76.78 78.62 80.66 82.5 84.34 86.28 90.16 91.9 93.74 95.88 97.72 99.66 101.5 103.5" \oneVoice \shape #'((0.75 . 0.02) (0.05 . -1.01) (-3.80 . -0.23) (-1.34 . -0.51)) Slur <c' a'>4(-\tweak extra-offset #'(0 . -0.343) ^2-\tweak extra-offset #'(0 . -0.343) ^5 <a f'>8)-\tweak extra-offset #'(0 . 0.4) -.^1^4 r |
          \oneVoice \shape #'((0.05 . -0.37) (0.71 . -0.33) (-3.07 . -0.41) (-0.75 . -0.70)) Slur <c' e' g'-4>4( \once \override Beam.positions = #'(-2.31 . -2.41) <c' e' bes'>8)-\tweak extra-offset #'(0 . 0.37) -. <c' e' bes'>-\tweak extra-offset #'(0 . 0.39) -. |
          \oneVoice <e' g'>2 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.51) (Y-offset . 101.10) (alignment-distances . (9.73))) \euterpes-bars "30.36 58.41 86.27 103.88" \euterpes-places "8.869 10.26 11.64 13.03 14.33 15.62 17.01 18.4 19.79 21.08 22.47 23.76 25.06 26.45 27.83 29.22 | 31.81 33.18 34.65 35.93 37.21 39.66 41.03 42.4 46.44 47.81 49.18 50.55 53.09 54.37 55.75 57.03 | 60.55 63.16 65.98 67.43 68.88 70.34 71.88 73.6 75.14 76.59 78.23 79.78 81.51 82.96 84.51 | 87.74 89.44 90.95 92.37 94.07 95.58 97.19 98.61 100 102.8" \oneVoice \once \override Beam.positions = #'(-1.31 . -1.21) \shape #'((0.71 . 0.16) (4.91 . 1.52) (-0.28 . -1.13) (-0.57 . -0.34)) Slur a'32-\tweak extra-offset #'(0.137 . -0.343) -3( f' g' a' bes'-4 c''-\tweak extra-offset #'(0.163 . -1.483) -1 d'' e'' \once \override Staff.OttavaBracket.shorten-pair = #'(-0.70 . -1.24) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.84) \once \alterBroken extra-offset #'((0 . -0.77)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" f''-1 g'' a'' bes''-4 c'''-1 d''' e''' f'''-4) |
          \oneVoice \set fingeringOrientations = #'(left) <d'''-\tweak extra-offset #'(0.069 . -0.412) -4 f'''-5>4-\tweak extra-offset #'(-0.38 . -1.1) \sf \shape #'((0.74 . 0.18) (3.74 . -0.01) (1.45 . -0.70) (0.03 . -0.17)) Slur <bes''-2 d'''-4>( |
          \voiceOne \oneVoice \once \override Beam.positions = #'(-1.01 . -0.91) <a''-1 c'''-\tweak extra-offset #'(-0.343 . 0.069) -3>16)-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(-0.31 . -0.55) \ff \unset fingeringOrientations \shape #'((0.42 . -0.14) (1.47 . -0.42) (-6.00 . 2.57) (-1.36 . 1.38)) Slur f'''32-4( e'''! d''' c''' bes''-4 a'' \once \override Beam.positions = #'(-2.01 . -4.01) g'' f''-1 e''-3 d'' c'' bes'-\tweak extra-offset #'(-0.069 . -1.098) -4 a' g' |
          \oneVoice \once \override Beam.positions = #'(-4.41 . -1.91) f'32 g' a' bes'-\tweak extra-offset #'(0.069 . -1.167) -4 c''-\tweak extra-offset #'(0 . -0.961) -1 d''-\tweak extra-offset #'(0 . -0.343) -2 e''-3 f''-\tweak extra-offset #'(0.206 . -0.481) -5 f'8-\tweak extra-offset #'(0 . 0) -.-\tweak extra-offset #'(0.137 . -1.579) -1) \ottava #0 r |
          } 
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \key f \major \repeat volta 2 { r32 \once \override Beam.positions = #'(-3.11 . -0.91) \shape #'((0.60 . 0.58) (1.34 . -1.85) (-14.73 . 2.70) (0.41 . 0.48)) Slur f,-\tweak extra-offset #'(-0.014 . 0.302) _5( g, a, bes, c_1 d-\tweak extra-offset #'(-0.137 . 0.549) _3 e-\tweak extra-offset #'(-0.069 . 0.961) _2 \once \override Beam.positions = #'(-0.61 . -3.51) f-\tweak extra-offset #'(-0.275 . 1.03) _1 e d_3 c_1 bes, a, g, f,_5) |
          r32 \once \override Beam.positions = #'(-3.31 . -0.81) \shape #'((1.01 . 0.93) (6.40 . -0.10) (-11.30 . 0.99) (-1.59 . 1.30)) Slur f,( g, a, bes, c d e \once \override Beam.positions = #'(-0.41 . -3.61) f e d c bes, a, g, f,) |
          r32 \shape #'(((1.90 . 0.20) (-0.38 . 1.86) (0.80 . -0.13) (-1.28 . -0.01)) ((1.94 . 1.16) (5.28 . 0.95) (-9.62 . -0.09) (0.26 . 0.54))) Slur \once \override Beam.positions = #'(-4.01 . -2.01) c,-\tweak extra-offset #'(0 . -2.403) -5( d, e, f, g,-\tweak extra-offset #'(0.069 . -1.236) -1 a,-\tweak extra-offset #'(0.069 . -0.892) -3 bes,-\tweak extra-offset #'(0 . -0.412) -2 \clef treble \once \override Beam.positions = #'(3.01 . 3.01) c-\tweak extra-offset #'(-0.069 . -0.961) -1 d-\tweak extra-offset #'(0.069 . -0.824) -4 e f g f e d |
          \once \override Beam.positions = #'(1.61 . 4.10) c32_5 d e f g-\tweak extra-offset #'(0.137 . 0.343) _1 a-\tweak extra-offset #'(0.069 . 0.961) _3 bes-\tweak extra-offset #'(0.137 . 1.098) _2 a-\tweak extra-offset #'(0 . 1.03) _1 \once \override Beam.positions = #'(3.01 . 0.71) g-\tweak extra-offset #'(0.069 . 0.412) _2 f_3 e_1 d^\tweak extra-offset #'(1.68 . 0.03) ^\markup { \italic "cresc." } c bes,_4 a,_1 g,_2 |
          \clef bass \once \override Beam.positions = #'(-3.71 . -3.61) f,32-3 e, f, g, a,-1 g, f, e, \once \override Beam.positions = #'(-3.60 . -1.11) d,-\tweak extra-offset #'(-0.069 . -1.098) -5 e, f, g, a,-1 b,!-3 cis d |
          \once \override Beam.positions = #'(-2.51 . -2.20) g,32-5 a, b,! c d c b, a, \once \override Beam.positions = #'(-2.61 . -0.41) g, a, b, c d-1 e-3 f g) |
          \set fingeringOrientations = #'(left) \shape #'((0.96 . 0.15) (2.92 . -0.25) (-5.79 . 1.34) (-1.11 . 0.41)) Slur <c-4 e-2>4( \unset fingeringOrientations <g, b,! f> |
          <c, e, g,>8)-\tweak extra-offset #'(0 . 0) -. r r4 |
          } \repeat volta 2 { \shape #'(((1.26 . -0.24) (4.68 . -2.58) (1.78 . 0.04) (-0.01 . -1.15)) ((-0.00 . 0.58) (3.16 . -0.54) (2.29 . 1.05) (0.42 . 0.20))) Slur c,,32_( d,, e,, f,, g,, f,, e,, d,, \once \override Beam.positions = #'(0.71 . 3.30) c,, d,, e,, f,, g,,_1 a,,_3 bes,,! c, |
          \once \override Beam.positions = #'(2.61 . 2.71) f,,32_5 g,, a,, bes,, c, bes,, a,, g,, \once \override Beam.positions = #'(2.11 . 4.51) f,, g,, a,, bes,, c,-\tweak extra-offset #'(0 . 0.961) _1 d,-\tweak extra-offset #'(0 . 1.236) _3 e, f, |
          \once \override Beam.positions = #'(-4.31 . -2.01) c,32-\tweak extra-offset #'(0.069 . -1.716) -5 d, e, f, g,-1 a,-3 bes, c \once \override Beam.positions = #'(-2.71 . -0.61) f,-5 g, a, bes, c-1 d-3 e f |
          \clef treble \set fingeringOrientations = #'(left) \once \override Beam.positions = #'(2.21 . 2.11) <c-5>32 \unset fingeringOrientations d e f g f e d c8)-\tweak extra-offset #'(0 . 0) -. r |
          r32 \once \override Beam.positions = #'(1.61 . 3.50) \shape #'((0.04 . 0.05) (0.21 . 0.20) (-0.11 . 0.81) (-0.68 . 0.05)) Slur c_5_( d e f g_1 a-\tweak extra-offset #'(0.069 . 0.961) _3 bes \once \override Beam.positions = #'(3.81 . 1.51) c' bes a-\tweak extra-offset #'(-0.069 . 0.961) _3 g-\tweak extra-offset #'(0.069 . 0.343) _1 f e d c) |
          \clef bass r32 \once \override Beam.positions = #'(-2.51 . -0.61) \shape #'(((0.23 . 0.90) (2.26 . -0.45) (-6.22 . 1.59) (0.01 . 0.68)) ((0.02 . -0.33) (0.25 . -0.15) (-0.53 . -0.10) (-0.48 . 0.41))) Slur f,-\tweak extra-offset #'(-0.082 . 0.33) _5( g, a, bes, c-\tweak extra-offset #'(-0.343 . 0.069) _1 d_3 e \once \override Beam.positions = #'(-0.61 . -2.41) f e d_3 c_1 bes, a, g, f, |
          g,4) \shape #'((-0.26 . 0.07) (3.87 . 0.20) (-0.38 . -0.49) (0.19 . -0.54)) Slur <g,, d, f,>( |
          <c, e,>8)-\tweak extra-offset #'(0 . 0) -. r r4 |
          r32 \once \override Beam.positions = #'(2.31 . 4.20) \shape #'((0.50 . 0.09) (3.97 . 0.20) (-0.90 . 0.86) (-0.67 . 0.02)) Slur f,,_5_( g,, a,, bes,,! c,-\tweak extra-offset #'(-0.069 . 0.892) _1 d,-\tweak extra-offset #'(0.206 . 1.167) _3 e, \once \override Beam.positions = #'(4.41 . 2.01) f, e, d, c,-\tweak extra-offset #'(0.137 . 0.961) _1 bes,, a,, g,, f,,) |
          r32 \once \override Beam.positions = #'(2.01 . 4.11) \shape #'((0.64 . 0.00) (1.69 . 0.21) (-0.44 . 0.60) (-0.61 . -0.14)) Slur f,,_( g,, a,, bes,, c, d, e, \once \override Beam.positions = #'(4.71 . 1.71) f, e, d, c, bes,, a,, g,, f,,) |
          r32 \once \override Beam.positions = #'(0.61 . 2.61) \shape #'((0.42 . 0.26) (2.70 . 0.59) (-3.06 . 0.42) (-0.34 . -0.01)) Slur c,,_5^( d,, e,, f,, g,,_1 a,,_3 bes,, \once \override Beam.positions = #'(-4.01 . -1.11) c,-\tweak extra-offset #'(-0.069 . -1.785) -1 d,-\tweak extra-offset #'(0 . -1.304) -4 e, f, g,_1 a,_3 bes, c) |
          r32 \once \override Beam.positions = #'(-4.01 . -2.01) \shape #'(((0.65 . 1.15) (2.74 . 2.04) (-5.54 . 0.45) (0.06 . -0.69)) ((0.08 . 2.59) (0.12 . 2.23) (-0.67 . 2.55) (-0.33 . 2.33))) Slur c,-\tweak extra-offset #'(0.069 . -0.892) -5( d, e, f, g,-\tweak extra-offset #'(-0.069 . -0.686) -1 a,-\tweak extra-offset #'(0 . -0.412) -3 bes, \clef treble \once \override Beam.positions = #'(1.61 . 3.91) c_1 d_4 e f g_1 a-\tweak extra-offset #'(0 . 0.961) _3 bes c' |
          f4) <a, c f> |
          \voiceOne \oneVoice r32 \once \override Beam.positions = #'(3.30 . 1.61) \shape #'((1.15 . 0.25) (6.66 . 0.82) (-0.96 . -0.89) (-1.39 . -0.82)) Slur bes-\tweak extra-offset #'(-0.069 . 1.03) _2( a-\tweak extra-offset #'(-0.137 . 0.961) _1 g f es-4 d-1 c \clef bass \once \override Beam.positions = #'(-2.11 . -4.41) bes,-\tweak extra-offset #'(0 . -1.304) -3 a,-1 g, f, es,-\tweak extra-offset #'(-0.137 . -0.481) -4 d,-\tweak extra-offset #'(0.069 . -0.892) -1 c, bes,,-\tweak extra-offset #'(0.069 . -2.059) -3 |
          \oneVoice c,4)-\tweak extra-offset #'(-0.069 . 0.892) _2 \shape #'((0.52 . 0.12) (1.22 . -0.44) (-1.72 . 0.42) (0.06 . 0.33)) Slur <c, e,! bes,>( |
          <f, a,>8)-\tweak extra-offset #'(0 . 0.34) -. r r4 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
