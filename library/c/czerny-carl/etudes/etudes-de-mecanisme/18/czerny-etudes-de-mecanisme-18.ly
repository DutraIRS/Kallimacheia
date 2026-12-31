\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 18, pages 32 and 33 of the print.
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

#(set-global-staff-size 21.42)

\paper {
  first-page-number = 32
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.27 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.93 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.40 \fill-line { \concat { \hspace #-1.24 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.18 \fill-line { \concat { \hspace #0.13 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-0.30 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 2.51\mm
  bottom-margin = 17.85\mm
  left-margin = 15.96\mm
  right-margin = 14.52\mm
  indent = 16.43\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "18." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \key es \major \once \override Score.MetronomeMark.extra-offset = #'(0.34 . -0.06) \tempo \markup \concat { \bold "Allegro risoluto." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 138.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 3.84) (alignment-distances . (9.74))) \euterpes-bars "51.7 94.49" \euterpes-places "11.99 15.71 18.32 21.35 23.97 26.49 28.91 31.33 33.95 36.56 39.07 41.59 44.21 46.63 49.35 | 53.69 56.2 58.81 61.42 63.85 66.57 69.08 71.6 74.22 76.73 79.25 81.77 84.49 87.1 89.51 92.13" \stemUp \once \override Beam.positions = #'(1.09 . 2.11) es8^2-\tweak extra-offset #'(-1.03 . -0.03) \f[ \shape #'(((-0.40 . -0.08) (7.69 . 2.13) (-1.22 . 3.70) (-0.11 . 0.14)) ((1.94 . 1.63) (20.94 . 2.26) (1.47 . 1.63) (0.18 . -0.36)) ((-0.02 . 0.98) (-0.75 . 2.43) (-0.50 . 3.36) (-0.03 . -0.38)) ((0.05 . 0.61) (2.14 . 1.73) (-0.29 . 5.99) (0.04 . -1.53))) Slur f16-\tweak extra-offset #'(0.412 . 0) ^1^( g] \stemDown \once \override Beam.positions = #'(-3.51 . -2.30) as16[ bes c'^1 d'] \stemDown \once \override Beam.positions = #'(-2.11 . -0.90) es'[ f'^1 g' as'] \stemDown bes'[ c''^1 d'' es''] |
          \stemDown f''16[ es'' d'' es''] \stemDown \once \override Beam.positions = #'(0.10 . 0.20) f''[ es'' d'' es''] \stemDown f''[ es'' d'' es''] \stemDown \once \override Beam.positions = #'(0.20 . 0.20) f''[ es'' d'' es''] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 29.47) (alignment-distances . (8.64))) \euterpes-bars "53.65 103.2" \euterpes-places "9.645 12.65 15.46 18.07 20.93 23.67 26.48 28.99 31.79 34.5 37.42 40.13 42.91 45.63 48.44 51.14 | 55.86 58.76 61.67 64.58 67.59 70.29 73.3 76.01 79.12 82.02 84.82 87.73 91.34 94.35 97.57 100.4" \stemDown g''16-\tweak extra-offset #'(0 . -0.5) ^5[ f'' es'' d''] \stemDown \once \override Beam.positions = #'(0.20 . -1.00) c''[ bes'^4 as' g'] \stemDown \once \override Beam.positions = #'(-1.80 . -2.81) f'[ es'^3 d' c'] \stemUp \once \override Beam.positions = #'(2.81 . 1.70) bes^4[ as g f] |
          \stemUp \once \override Beam.positions = #'(1.70 . 2.81) es16-\tweak extra-offset #'(0.412 . -0.275) ^2_\tweak extra-offset #'(0.65 . -0.69) _\markup{\italic"dim."}[ f-\tweak extra-offset #'(0.343 . -0.343) ^1 g as] \stemUp \once \override Beam.positions = #'(2.91 . 1.80) bes^4[ as g f] \stemUp es[ f g as] \stemDown bes[ c'^1 d' es'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 53.77) (alignment-distances . (7.74))) \euterpes-bars "55.73 103.2" \euterpes-places "9.826 12.83 15.44 18.47 21.27 24.07 26.98 30 32.8 35.71 38.61 41.42 44.41 47.14 49.85 52.96 | 57.96 60.87 63.58 66.17 69.18 72 74.71 77.81 80.42 83.23 86.07 89.03 91.68 94.56 97.48 100.2" \stemDown \once \override Beam.positions = #'(-1.00 . -0.80) f'16-\tweak extra-offset #'(0.069 . -0.824) ^1_\tweak extra-offset #'(-1.44 . -0.45) _\markup{\dynamic"p" \italic"dolce"}[ g'-\tweak extra-offset #'(-0.069 . -0.412) ^2 f'-\tweak extra-offset #'(0.137 . -1.03) ^1 g'-\tweak extra-offset #'(0 . -0.549) ^2] \stemDown \once \override Beam.positions = #'(-1.00 . -0.80) f'[ g' f' g'] \stemDown f'[ g' f' g'] \stemDown f'[ as'-\tweak extra-offset #'(0.069 . -0.618) ^3 g' f'] |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-1.81 . -2.01) es'16^2[ f'^3 es' f'] \stemDown es'[ f' es' f'] \stemDown es'[ f' es' f'] \stemDown es'[ g'-\tweak extra-offset #'(0 . -0.5) ^4 f' es'] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 74.26) (alignment-distances . (9.45))) \euterpes-bars "61.14 101.77" \euterpes-places "9.753 12.98 16.08 19.1 23.22 26.24 29.45 32.46 35.48 38.79 41.81 44.92 47.93 51.25 54.26 58.38 | 63.69 66.62 71.03 73.95 77.12 80.48 83.39 86.4 89.59 94.21 98.02" \oneVoice \stemDown \once \override Beam.positions = #'(-2.00 . -0.80) d'16^1_\tweak extra-offset #'(0.1 . -0.51) _\markup{\italic"cresc."}[ es'^2 f'^1 g'^2] \stemDown a'[ bes' c''-\tweak extra-offset #'(0.069 . -0.686) ^1 d''] \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.60 . -1.57) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.50) \once \alterBroken extra-offset #'((0 . -0.76)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown es''[ d'' c'' d''] \stemDown \once \override Beam.positions = #'(-2.01 . -1.01) es''[ f''^1 g'' a''] |
          \stemDown \once \override Beam.positions = #'(0.19 . -1.20) c'''16^5[ bes'' a'' g''] \stemDown f''[ es''^3 d'' c''] bes'8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . -0.618) ^2) \ottava #0 r r4 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 102.09) (alignment-distances . (8.37))) \euterpes-bars "58.97 103.23" \euterpes-places "13.45 16.16 18.67 21.37 25.09 27.6 30.41 33.22 37.83 40.44 43.05 45.66 48.47 51.08 53.49 56.2 | 60.8 63.62 66.33 68.84 71.66 74.27 76.88 79.59 82.2 85.01 87.52 90.23 92.83 95.73 98.34 101" \grace s16 <bes f' as'!>1^>-\tweak extra-offset #'(-0.48 . 0.24) \f |
          <bes es' g'>1^> |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.46) (Y-offset . 121.10) (alignment-distances . (9.76))) \euterpes-bars "56.9 103.2" \euterpes-places "9.677 12.82 15.63 18.43 21.25 24.55 27.26 30.16 33.77 36.67 39.68 42.58 45.49 48.39 51.31 54.1 | 59.21 61.92 64.82 67.53 70.53 73.04 75.94 78.55 81.34 84.15 87.06 89.87 92.48 95.28 98.08 100.9" \stemDown \shape #'((-0.41 . -0.71) (-2.22 . 1.13) (-1.70 . 1.45) (-1.53 . 0.01)) Slur <as bes f'>2^( <g bes es'> |
          \voiceOne d'4)-\tweak extra-offset #'(0.275 . 1.304) ^4 d' f'-\tweak extra-offset #'(0.275 . 1.304) ^5 bes'-\tweak extra-offset #'(0.211 . 1.32) ^5 |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 0.78) (alignment-distances . (9.86))) \euterpes-bars "55.4 103.23" \euterpes-places "9.751 12.54 15.53 18.22 21.1 23.89 26.78 29.58 32.57 35.16 37.95 40.74 43.63 46.42 49.31 52.1 | 58.07 60.97 63.77 66.57 69.47 72.07 74.97 77.77 80.56 83.36 86.06 88.96 91.86 94.56 97.46 100.4" \oneVoice \stemDown \once \override Beam.positions = #'(0.10 . 0.20) \shape #'(((1.97 . 0.61) (2.79 . 2.69) (2.28 . 0.15) (-0.05 . -1.21)) ((1.23 . -0.55) (0.82 . 1.83) (3.39 . 1.13) (-0.05 . -2.84)) ((0.02 . 2.94) (0.33 . 2.78) (-0.11 . 2.44) (0.37 . 2.60))) Slur c''16^\tweak extra-offset #'(0.51 . 0.24) ^>-\tweak extra-offset #'(0.069 . 0.343) ^5^(-\tweak extra-offset #'(-0.51 . 0.31) \p[ bes'-\tweak extra-offset #'(0.137 . 0.412) ^4 c'' bes'] \stemDown \once \override Beam.positions = #'(0.20 . 0.20) c''[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.70 . 6.60) d'-\tweak extra-offset #'(0.481 . -0.549) ^1[ bes'-\tweak extra-offset #'(0.481 . -0.549) ^4 c''-\tweak extra-offset #'(0.686 . -0.686) ^5 bes'-\tweak extra-offset #'(0.481 . -0.755) ^4] \stemUp \once \override Beam.positions = #'(6.71 . 6.61) c''[ bes' c'' bes'] |
          \stemUp \once \override Beam.positions = #'(6.60 . 6.61) es'16[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.61 . 6.61) c''[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.60 . 6.50) g'-\tweak extra-offset #'(0.206 . -1.922) ^2[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.61 . 6.61) c''[ bes' c'' bes'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 25.02) (alignment-distances . (8.89))) \euterpes-bars "55.3 103.23" \euterpes-places "9.696 12.59 15.49 18.19 21.18 23.78 26.57 29.47 32.37 35.26 38.06 40.65 43.55 46.45 49.24 52.14 | 58.23 60.93 63.72 66.52 69.41 72.11 74.91 77.8 80.7 83.29 86.29 88.89 91.88 94.68 97.47 100.3" \stemUp \once \override Beam.positions = #'(6.69 . 6.60) as'16[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.61 . 6.51) c''[ bes' c'' bes'] \stemUp \once \override Beam.positions = #'(6.70 . 6.50) g'-\tweak extra-offset #'(0.481 . -1.167) ^2[ bes'-\tweak extra-offset #'(0.343 . -1.098) ^4 c'' bes'] \stemUp \once \override Beam.positions = #'(6.51 . 6.51) c''[ bes' c'' bes'] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-1.11 . -0.00) f'16^1_\tweak extra-offset #'(-0.24 . -1.54) _\markup{\italic"cresc."}[ bes'^4 c'' bes'] \stemDown \once \override Beam.positions = #'(-0.80 . -2.01) as'[ g' f' es'^3] \stemDown \once \override Beam.positions = #'(-2.11 . -2.90) d'[ es' d' c'] \stemUp \once \override Beam.positions = #'(2.90 . 1.70) bes^4[ as g f] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 49.99) (alignment-distances . (9.70))) \euterpes-bars "55.53 103.23" \euterpes-places "10.1 12.89 15.49 18.38 22.18 24.87 27.77 30.47 33.36 36.16 38.85 41.65 44.34 47.33 50.03 52.72 | 57.72 60.52 63.22 66.01 69.81 72.5 75.2 78.19 80.89 83.69 86.28 89.18 92.07 94.87 97.56 100.4" \stemUp es16^2)\f[ \shape #'(((-0.49 . 0.86) (4.36 . 0.79) (-3.82 . 3.77) (-0.05 . -0.34)) ((0.34 . 0.93) (1.01 . 2.87) (-2.92 . 2.48) (-0.05 . -2.14)) ((1.95 . 3.22) (0.84 . -0.44) (-5.29 . 3.82) (-0.52 . -0.54)) ((0.07 . -0.36) (-1.92 . 0.16) (2.04 . 2.87) (-1.34 . 0.86))) Slur f-\tweak extra-offset #'(0.275 . -0.343) ^1^( g as] \stemDown \once \override Beam.positions = #'(-2.91 . -1.80) bes[ c'^1 d' es'^3] \stemDown \once \override Beam.positions = #'(-2.21 . -3.21) d'[ c' bes^4 as] \stemUp \once \override Beam.positions = #'(2.10 . 0.70) g[ f es-\tweak extra-offset #'(0.343 . -0.275) ^3 d-\tweak extra-offset #'(0.549 . -0.275) ^2] |
          \stemUp \once \override Beam.positions = #'(1.81 . 2.61) es16-\tweak extra-offset #'(0.343 . -0.343) ^3[ f-\tweak extra-offset #'(0.343 . -0.412) ^1 g as] \stemDown \once \override Beam.positions = #'(-2.80 . -1.70) bes^4[ c'^1 d' es'] \stemDown \once \override Beam.positions = #'(-1.21 . -2.81) f'-\tweak extra-offset #'(0.069 . -1.167) ^4[ es' d' c'] \stemUp \once \override Beam.positions = #'(3.00 . 1.80) bes-\tweak extra-offset #'(0.156 . -0.477) ^4[ as g f] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 73.65) (alignment-distances . (9.83))) \euterpes-bars "54.03 103.23" \euterpes-places "10.17 12.86 15.45 18.25 20.94 23.63 26.52 28.91 31.9 34.58 37.29 40.08 42.67 45.46 48.25 50.84 | 56.33 59.12 61.81 64.31 69.39 72.18 74.87 77.76 80.66 83.45 86.24 89.13 92.02 94.81 97.7 100.4" \stemDown \once \override Beam.positions = #'(-3.91 . -2.60) g16-\tweak extra-offset #'(0 . -1.03) ^2[ as bes c'-\tweak extra-offset #'(-0.069 . -1.442) ^1] \stemDown \once \override Beam.positions = #'(-2.11 . -0.90) d'[ es' f'-\tweak extra-offset #'(-0.137 . -0.961) ^1 g'] \stemDown as'-\tweak extra-offset #'(0 . -0.412) ^3[ g' f' es'^3] \stemDown \once \override Beam.positions = #'(-2.30 . -3.61) d'[ c' bes^3 as] |
          \stemDown bes16^3[ c'^1 d' es'] \stemDown \once \override Beam.positions = #'(-1.21 . 0.10) f'^1[ g' as' bes'] \stemDown \once \override Beam.positions = #'(0.20 . -1.10) c''^5[ bes' as' g'] \stemDown \once \override Beam.positions = #'(-1.60 . -2.71) f'[ es'^3 d' c'] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 95.39) (alignment-distances . (8.52))) \euterpes-bars "54.28 103.23" \euterpes-places "10.13 12.88 15.63 18.29 21.04 23.79 26.63 29.2 31.96 34.62 37.38 40.04 42.79 45.54 48.38 51.04 | 56.5 59.7 62.49 65.68 68.37 71.26 74.25 77.04 79.14 83.02 85.81 88.7 91.59 94.68 97.28 100.4" \oneVoice \stemDown bes16-\tweak extra-offset #'(0 . -1.579) ^2\sf[ c'-\tweak extra-offset #'(0.137 . -0.343) ^1 d' es'] \stemDown \once \override Beam.positions = #'(-1.11 . -0.00) f'^1[ g' as' bes'^4] \stemDown as'^3-\tweak extra-offset #'(-0.76 . 0.65) \sf[ bes' c''^1 d''] \stemDown es''[ f''-\tweak extra-offset #'(-0.137 . -0.892) ^1 g'' as''] |
          \oneVoice \once \override Staff.OttavaBracket.shorten-pair = #'(-1.90 . -0.60) \once \override Staff.OttavaBracket.edge-height = #'(0 . 0.00) \once \alterBroken extra-offset #'((0 . -1.44)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown g''16^2-\tweak extra-offset #'(0.07 . 0.51) \ff[ as'' bes'' c'''^1] \stemDown d'''[ es''' f''' g'''-\tweak extra-offset #'(0 . -0.85) ^5] \stemDown \once \override Beam.positions = #'(0.20 . -0.00) f'''[ es''' d''' c'''] \stemDown \once \override Beam.positions = #'(0.30 . -0.91) bes''^4[ as'' g'' f''] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.46) (Y-offset . 123.48) (alignment-distances . (9.19))) \euterpes-bars "61.84 101.77" \euterpes-places "10.47 13.7 16.93 20.18 23.5 26.64 29.87 33.11 36.53 39.76 43.35 46.5 49.64 52.69 55.85 59.08 | 64.54 67.78 70.66 73.99 76.96 80.3 83.27 86.43 89.67 92.83 96.09" \oneVoice \ottava #0 \stemDown \set fingeringOrientations = #'(left) \once \override Beam.positions = #'(0.20 . 0.10) <es''-3>16[ \unset fingeringOrientations d'' c'' bes'^4] \stemDown \once \override Beam.positions = #'(-0.70 . -1.91) as'[ g' f' es'^3] \stemDown \once \override Beam.positions = #'(-2.30 . -3.11) d'[ c' bes^4 as] \stemUp g[ f es-\tweak extra-offset #'(0.412 . -0.343) ^3 d] |
          \oneVoice \stemUp \once \override Beam.positions = #'(1.91 . 1.80) es16-\tweak extra-offset #'(0.412 . 0) ^3[ g^5 es-\tweak extra-offset #'(0.343 . 0.069) ^4 bes,-\tweak extra-offset #'(0.343 . -1.304) ^2] \stemUp g,-\tweak extra-offset #'(0.343 . -1.236) ^1[ es-\tweak extra-offset #'(0.275 . -1.03) ^4 bes,-\tweak extra-offset #'(0.481 . -0.686) ^2 g,^1] es,8_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.343 . -0.343) ^2) r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          \voiceTwo s1 |
          s1 |
          s1 |
          } \repeat volta 2 { \grace s16 s1 |
          s1 |
          s1 |
          \voiceTwo \stemDown \once \override Beam.positions = #'(-4.50 . -4.70) \shape #'((0.76 . -0.85) (10.51 . 3.64) (-4.08 . 3.26) (-0.77 . 1.27)) Slur d'16^([ f bes f] \stemDown \once \override Beam.positions = #'(-4.30 . -4.30) d'[ f bes f] \stemDown f'[ bes-\tweak extra-offset #'(0 . -0.343) ^1 d'-\tweak extra-offset #'(0.137 . -0.343) ^2 bes-\tweak extra-offset #'(0.069 . -0.343) ^1] \stemDown bes'[ d'^1 f'^2 d'^1)] |
          s2 \once \mergeDifferentlyHeadedOn \stemDown d'2 |
          \once \mergeDifferentlyHeadedOn \stemDown es'2 \once \mergeDifferentlyHeadedOn \stemDown g'2 |
          \once \mergeDifferentlyHeadedOn \stemDown as'2 \once \mergeDifferentlyHeadedOn \stemDown g'2 |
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
        \new Voice {
          \clef bass \key es \major \repeat volta 2 { <es, g, bes,>1^> |
          R1 |
          \stemDown <bes,, es, g,>4 r <bes,, d, as,> r |
          \stemDown <es, g,>4 r r2 |
          \clef treble \stemUp <bes, d as>8_\tweak extra-offset #'(0 . -0.61) _. r <bes, d as>_\tweak extra-offset #'(0 . -0.51) _. r <bes, d as>_\tweak extra-offset #'(0 . -0.54) _. r r4 |
          \stemUp <es g>8_\tweak extra-offset #'(0 . -0.7) _. r <es g>_\tweak extra-offset #'(0 . -0.51) _. r <es g>_\tweak extra-offset #'(0 . -0.48) _. r r4 |
          \clef bass \stemDown <f, bes, d>4 r <f, c es> r |
          \stemDown <bes, d>4 r r2 |
          } \repeat volta 2 { \grace s16 \clef treble \stemUp \once \override Beam.positions = #'(0.80 . 2.00) \shape #'(((1.23 . -0.46) (5.34 . -1.71) (-1.35 . 0.30) (-0.05 . 0.45)) ((0.05 . 0.99) (3.06 . -0.80) (-6.20 . -2.37) (-0.81 . -1.37))) Slur d16-\tweak extra-offset #'(0.275 . -0.412) ^4_([ es f g-\tweak extra-offset #'(0.412 . -0.137) ^1] \stemUp \once \override Beam.positions = #'(2.61 . 1.70) as!-\tweak extra-offset #'(0.481 . -0.137) ^2[ g-\tweak extra-offset #'(0.412 . -0.275) ^1 f es] \clef bass \stemDown \once \override Beam.positions = #'(0.10 . -1.01) d^1[ c bes, as,] \stemDown g,^1[ f, es, d,] |
          \stemDown es,16-\tweak extra-offset #'(0.206 . -0.343) ^3[ f,^2 g,^1 as,^3] \stemDown \once \override Beam.positions = #'(-1.00 . -2.20) bes,^2[ as, g,^1 f,] \stemUp \once \override Beam.positions = #'(3.41 . 1.91) es,[ d,-\tweak extra-offset #'(0.481 . 0) ^1 c, bes,,] \stemUp as,,[ g,,^1 f,, es,,] |
          \stemUp \once \override Beam.positions = #'(-0.20 . 0.91) d,,16-\tweak extra-offset #'(0.481 . -0.069) ^4[ es,, f,, g,,] \stemUp \once \override Beam.positions = #'(1.70 . 3.00) as,,-\tweak extra-offset #'(0.343 . 0.069) ^4[ bes,, c, d,] \stemDown es,^3[ f, g, as,^4] \stemDown \once \override Beam.positions = #'(-1.10 . 0.10) bes,[ c d^1 es^2] |
          \stemDown bes,4^4) r r2 |
          \shape #'((2.13 . -0.20) (-0.25 . -1.54) (-5.58 . 0.56) (0.26 . -0.70)) Slur <as, bes, d f>1^\tweak extra-offset #'(0.71 . -0.84) ^>^( |
          \stemDown <g, bes, es>2) \shape #'(((-0.41 . -0.86) (-1.51 . -0.51) (-0.92 . -0.47) (-0.05 . -1.62)) ((1.05 . 0.04) (0.83 . -0.20) (0.04 . 0.02) (-0.02 . 0.19))) Slur <es, bes,>_4^( |
          \stemDown <d, f, bes,>2)-\tweak extra-offset #'(0.137 . -0.824) _5 \shape #'((-0.29 . 0.35) (5.85 . -0.19) (-1.19 . 1.37) (0.40 . 0.20)) Slur <es, bes,>_1_2^( |
          \stemUp <bes,, d,>4)_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0 . 0.309) _3-\tweak extra-offset #'(0 . 0.309) _5 r r2 |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-2.61 . -1.11) \shape #'(((-0.07 . 0.54) (-2.67 . -1.30) (2.48 . -0.56) (0.02 . 0.45)) ((0.07 . 1.47) (-3.45 . -1.16) (2.25 . 0.59) (-0.05 . 0.68)) ((0.81 . 0.73) (0.67 . 1.01) (0.03 . 0.43) (0.48 . 0.75))) Slur es,16-\tweak extra-offset #'(0 . -0.343) ^3_([ f, g, as,^4] \stemDown \once \override Beam.positions = #'(-1.00 . 0.30) bes,[ c d es^2] \stemDown \once \override Beam.positions = #'(0.30 . -1.01) d^1[ c bes, as,] \stemDown \once \override Beam.positions = #'(-1.70 . -2.90) g,^1[ f, es, d,-\tweak extra-offset #'(0.069 . -0.343) ^4] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-2.61 . -2.21) es,16^3[ f, g, as,^4] \stemDown \once \override Beam.positions = #'(-0.90 . 0.20) bes,[ c d es^2] \stemDown \once \override Beam.positions = #'(0.20 . -0.81) d^1[ c bes, as,] \stemDown \once \override Beam.positions = #'(-1.80 . -2.80) g,^1[ f, es, d,] |
          \stemDown es,16-\tweak extra-offset #'(0.137 . -0.343) ^3[ f, g, as,^4] \stemDown \once \override Beam.positions = #'(-1.10 . -0.00) bes,[ c d es^3] \stemDown f^2[ es^3 d^1 c] \stemDown \once \override Beam.positions = #'(-0.80 . -2.11) bes,[ as, g,^1 f,^2] |
          \stemDown \once \override Beam.positions = #'(-2.01 . -0.80) g,16^1[ as,^4 bes, c] \clef treble \stemUp d[ es-\tweak extra-offset #'(0.686 . -0.206) ^3 f g] \stemUp \once \override Beam.positions = #'(2.51 . 1.71) as-\tweak extra-offset #'(0.412 . -0.069) ^2[ g-\tweak extra-offset #'(0.618 . 0) ^1 f es] \stemUp \once \override Beam.positions = #'(1.00 . -0.20) d-\tweak extra-offset #'(0.412 . -0.343) ^1[ c bes, as,] |
          \stemUp <g, bes, es>2) \clef bass \stemDown \shape #'((-0.40 . -0.91) (-0.15 . -0.95) (-11.66 . -0.42) (0.45 . 0.83)) Slur <f, bes, d>_4^( |
          \stemDown <es, bes,>2)-\tweak extra-offset #'(0.069 . -0.412) _5 \stemUp \shape #'(((-0.45 . -0.97) (-0.51 . -0.23) (-1.65 . 0.51) (-0.05 . -0.18)) ((1.68 . 0.03) (1.46 . -0.21) (0.19 . -0.48) (-0.20 . -0.10))) Slur <as,, c, f,>-\tweak extra-offset #'(0.824 . 0) _5^( |
          \stemDown <bes,, es, g,>2)-\tweak extra-offset #'(-0.275 . -1.236) _4 \shape #'((-0.00 . 0.16) (8.59 . -0.23) (-0.00 . -0.76) (-0.84 . -0.13)) Slur <bes,, f, as,>-\tweak extra-offset #'(0.069 . -1.098) _5^( |
          \stemDown <es, g,>8)-\tweak extra-offset #'(-0.33 . 0.439) _3 r es,^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.165 . 0.577) _1 r \stemUp es,,_\tweak extra-offset #'(0 . 0) _._5 r r4 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.1) } }
  \midi { }
}
