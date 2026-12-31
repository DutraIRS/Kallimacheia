\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 16, pages 28 and 29 of the print.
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
  first-page-number = 28
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #2.29 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.12 } } % printed page number
  evenHeaderMarkup = \markup \lower #-1.99 \fill-line { \concat { \hspace #-0.38 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.43 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #3.87 \fill-line { \concat { \hspace #-1.42 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 6.07\mm
  bottom-margin = 11.76\mm
  left-margin = 17.61\mm
  right-margin = 13.35\mm
  indent = 16.59\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "16." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 2/4 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.8 . 0.7) \tempo \markup \concat { \bold "Molto vivace energico." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 100.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.11) (Y-offset . 6.86) (alignment-distances . (12.62))) \euterpes-bars "37.7 61.92 94.157" \euterpes-places "8.338 13.8 16.22 18.64 20.76 23.18 28.22 30.65 33.07 35.2 | 40.34 45.03 47.53 49.54 51.84 54.24 58.05 | 64.77 70.1 72.42 74.73 77.04 79.46 85.28 87.8 90.11 92.42" \autoBeamOff \stemUp <e g c'>8_\tweak extra-offset #'(0 . -0.38) _._\tweak extra-offset #'(-4.39 . -1.61) _\markup{\italic"sempre" \dynamic "ff"} \clef bass \stemDown \shape #'((0.28 . 0.31) (1.94 . 1.70) (1.16 . -0.16) (0.12 . -0.24)) Slur c,32^1^([ d, e, f,] g,8)^\tweak extra-offset #'(0 . 0) ^.^5 \clef treble \stemUp \once \override Beam.positions = #'(1.01 . 2.51) \shape #'((0.72 . -0.43) (0.69 . 0.10) (-2.91 . -0.87) (-0.14 . -0.00)) Slur c32-\tweak extra-offset #'(0 . -0.961) ^1_([ d e f] |
          \stemUp g8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-2.81 . -2.11) \shape #'((0.12 . 0.19) (1.84 . 1.72) (1.46 . 0.00) (0.27 . -0.29)) Slur c'32^([ d' e' f'] g'8)^\tweak extra-offset #'(0 . 0.36) ^. <g c' e'>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.14 . 0.35) ^>-\tweak extra-offset #'(0.069 . 0.412) ^4 |
          \stemDown <g d' f'>8^\tweak extra-offset #'(0 . 0.31) ^.^\tweak extra-offset #'(0.34 . 0.46) ^>-\tweak extra-offset #'(0.206 . 0.481) ^5 \once \override Beam.positions = #'(-1.01 . -1.11) \shape #'((0.32 . 0.30) (1.75 . 0.68) (0.22 . -0.13) (0.05 . -0.16)) Slur d''32^5^([ c'' b' a'] g'8)^\tweak extra-offset #'(0 . 0) ^.^1 \once \override Beam.positions = #'(-3.11 . -3.81) \shape #'(((0.12 . 0.07) (0.79 . 0.09) (-2.55 . 1.29) (0.13 . 1.05)) ((0.02 . 2.21) (-0.09 . 1.89) (-0.35 . 1.74) (0.24 . 1.80))) Slur d'32^5^([ c' b a] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.11) (Y-offset . 35.32) (alignment-distances . (11.18))) \euterpes-bars "33.05 70.09 102.97" \euterpes-places "6.428 11.53 14.63 17.64 20.54 23.54 28.94 | 36.16 41.4 44.11 47.24 50.16 53.29 58.22 61.35 63.96 67.09 | 73.03 79.95 83.16 86.18 89 92.21 97.44" \stemUp g8)_\tweak extra-offset #'(0 . 0) _.^1 \once \override Beam.positions = #'(1.40 . 0.71) \shape #'((0.54 . 0.01) (2.54 . -0.91) (1.17 . 0.02) (0.05 . 0.22)) Slur d32_([ c b, a,] g,8)_\tweak extra-offset #'(0 . -0.48) _. <b, d g>_\tweak extra-offset #'(0 . -0.79) _.^\tweak extra-offset #'(0.31 . -0.4) ^> |
          \oneVoice \stemUp <d f>8_\tweak extra-offset #'(0 . -0.57) _.^\tweak extra-offset #'(0.38 . 0.03) ^> \once \override Beam.positions = #'(0.51 . 1.11) \shape #'((0.69 . -0.01) (0.96 . 0.22) (-0.87 . -0.48) (-0.09 . -0.03)) Slur g,32_([ a, b, c] d8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-4.30 . -3.20) \shape #'((0.59 . 0.59) (2.37 . 1.74) (0.45 . -0.19) (0.01 . -0.12)) Slur g32^([ a b c'] |
          \oneVoice \stemDown d'8)^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-1.90 . -1.01) \shape #'((0.27 . 0.28) (3.46 . 1.64) (-0.20 . -0.30) (-1.02 . 0.41)) Slur g'32^([ a' b' c''] d''8)^\tweak extra-offset #'(0 . 0.39) ^. <g' d'' f''>^\tweak extra-offset #'(0 . 0.34) ^.^5_\tweak extra-offset #'(0.21 . 0.45) _> |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.11) (Y-offset . 62.14) (alignment-distances . (11.37))) \euterpes-bars "33.1 55.99 79.73 102.97" \euterpes-places "6.311 10.62 12.83 15.04 16.94 19.23 24.64 26.55 28.76 30.96 | 35.67 39.18 41.28 43.39 45.49 47.79 52.1 | 58.6 62.71 64.81 67.02 69.02 71.32 75.63 | 81.84 86.55 88.77 90.77 93.07 95.38 99.77" \oneVoice \stemDown <g' c'' e''>8^\tweak extra-offset #'(0 . 0.33) ^.^4_\tweak extra-offset #'(0.38 . 0.62) _> \once \override Beam.positions = #'(-0.71 . -1.11) \shape #'((0.94 . 0.49) (1.37 . -0.02) (-1.01 . 0.62) (0.04 . 0.44)) Slur g''32^([ f'' e'' d''] c''8)^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-2.01 . -2.71) \shape #'((-0.08 . 0.07) (0.57 . -0.07) (-2.26 . 0.63) (-0.57 . 0.70)) Slur g'32^([ f' e' d'] |
          \oneVoice \stemDown c'8)^\tweak extra-offset #'(0 . 0) ^. \stemUp \once \override Beam.positions = #'(2.51 . 1.91) \shape #'((-0.07 . -0.19) (1.48 . -0.95) (-0.58 . -0.11) (-0.16 . -0.27)) Slur g32_([ f e d] c8)_\tweak extra-offset #'(0 . -0.34) _. <d e gis>_\tweak extra-offset #'(0 . -0.32) _.^\tweak extra-offset #'(0.51 . -0.31) ^>-\tweak extra-offset #'(0 . -0.343) ^4 |
          \oneVoice \stemUp <c e a>8_\tweak extra-offset #'(0 . 0) _.^\tweak extra-offset #'(0.45 . -0.38) ^>-\tweak extra-offset #'(0.069 . -0.618) ^5 \once \override Beam.positions = #'(0.61 . 1.80) \shape #'((0.71 . -0.58) (0.31 . 0.13) (-1.50 . -1.08) (-0.06 . -0.39)) Slur a,32_([ b, c d] e8)_\tweak extra-offset #'(0 . -0.37) _. <e gis b>_\tweak extra-offset #'(0 . 0) _._\tweak extra-offset #'(0.55 . -0.38) _>-\tweak extra-offset #'(0.069 . 1.03) ^4 |
          \oneVoice \stemUp <e a c'>8_\tweak extra-offset #'(0 . 0) _._\tweak extra-offset #'(0.62 . -0.31) _>-\tweak extra-offset #'(0.069 . 1.236) ^5 \stemDown \once \override Beam.positions = #'(-3.71 . -3.01) \shape #'((0.71 . 0.78) (2.06 . 1.39) (1.76 . -0.15) (0.26 . -0.30)) Slur a32^([ b c' d'] e'8)^\tweak extra-offset #'(0 . 0) ^. <a d' fis'>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.58 . 0.36) ^>-\tweak extra-offset #'(0.069 . 0.343) ^4 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.11) (Y-offset . 89.54) (alignment-distances . (10.28))) \euterpes-bars "33.3 59.81 102.97" \euterpes-places "6.191 11.98 14.82 17.77 20.61 23.65 29.55 | 35.91 40.21 43.21 46 48.7 51.6 56.2 | 62.92 67.42 71.15 73.96 76.77 79.57 82.38 85.29 88.29 91.86 94.62 97.53 100.3" \oneVoice \stemDown <b d' g'!>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.76 . 0.31) ^>^5 \once \override Beam.positions = #'(-2.00 . -1.01) \shape #'((1.35 . 0.95) (3.40 . 0.78) (-0.89 . -0.42) (-0.05 . 0.14)) Slur g'32^([ a' b' c''] d''8)^\tweak extra-offset #'(0 . 0) ^. <d' a' c''>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.41 . -0.14) ^> |
          \oneVoice \stemDown <d' g' b'>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.31 . 0.17) ^> \once \override Beam.positions = #'(-3.21 . -3.81) \shape #'((1.61 . 0.41) (0.82 . -0.30) (-0.81 . 1.20) (-0.01 . 0.46)) Slur d'32^([ c' b a] \stemUp g8)_\tweak extra-offset #'(0 . 0) _. \stemDown <d' g'>^\tweak extra-offset #'(0 . 0) ^.^2^5_\tweak extra-offset #'(0.38 . 0.51) _> |
          \voiceOne \oneVoice \stemDown <c' e'>8^\tweak extra-offset #'(0 . 0) ^.^1^3_\tweak extra-offset #'(0.45 . 0.79) _> \once \override Beam.positions = #'(-1.21 . -1.21) \shape #'(((0.30 . 0.65) (4.35 . -0.46) (-7.85 . 3.31) (-0.54 . 0.18)) ((-0.06 . 0.63) (0.19 . 0.28) (-0.03 . 0.17) (-0.03 . 0.14))) Slur g''32^5^([ fis'' e'' d''] \once \override Beam.positions = #'(-0.81 . -2.20) c''[ b'^3 a' g'] \once \override Beam.positions = #'(-1.91 . -3.11) fis'^4[ e' d' c'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.11) (Y-offset . 116.98) (alignment-distances . (9.95))) \euterpes-bars "48.11 85.09 101.5" \euterpes-places "6.186 11.13 14.36 17.47 20.08 23.22 26.15 30.29 33.1 36.09 39.14 42.06 44.98 | 51.21 56.52 59.52 62.54 65.54 68.55 73.66 76.86 79.66 82.76 | 87.48 91.97 96.66" \oneVoice \stemDown b8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.114 . 0.158) ^2 \once \override Beam.positions = #'(-1.11 . -1.11) \shape #'((0.62 . 0.12) (9.13 . 0.18) (-0.81 . 1.87) (-0.27 . 0.32)) Slur e''32^5^([ d'' c'' b'] \once \override Beam.positions = #'(-1.01 . -2.50) a'[ g'^4 fis' e'] \once \override Beam.positions = #'(-3.11 . -3.71) d'[ c'-\tweak extra-offset #'(0 . -1.51) ^4 b a] |
          \oneVoice \stemUp g8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-4.30 . -3.20) \shape #'((0.63 . 0.46) (3.75 . 1.51) (0.58 . -0.69) (-0.19 . -0.12)) Slur g32^([ a b c'] d'8)^\tweak extra-offset #'(0 . 0) ^. \stemUp <c d fis>_\tweak extra-offset #'(0 . -0.41) _.^\tweak extra-offset #'(0.34 . -0.03) ^> |
          \oneVoice \stemUp <b, d g>8_\tweak extra-offset #'(0 . -0.36) _.^\tweak extra-offset #'(0.45 . -0.38) ^> r r4 |
          } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.09) (Y-offset . 3.16) (alignment-distances . (10.97))) \euterpes-bars "38.79 70.57 102.97" \euterpes-places "7.533 9.436 11.34 13.34 15.05 16.85 18.85 20.76 23.76 25.56 27.37 29.37 31.27 33.28 34.98 36.88 | 40.68 42.38 44.39 46.19 48.29 50.1 51.9 53.7 55.81 57.51 59.61 61.42 63.32 65.12 67.13 69.13 | 72.34 74.25 76.15 77.96 79.88 81.79 83.8 85.71 87.62 89.63 91.44 93.35 95.25 97.26 99.47 101.4"  \stemUp r8 \once \override Beam.positions = #'(1.01 . 1.89) \shape #'((1.19 . -0.14) (0.75 . 0.56) (-2.13 . -0.78) (-0.22 . -0.35)) Slur b,32^1_([ c d e] f!8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-3.40 . -2.51) \shape #'((0.42 . 0.33) (1.96 . 1.34) (0.38 . 0.16) (0.08 . -0.13)) Slur b32^1^([ c' d' e'] |
          \oneVoice \stemDown f'8)^\tweak extra-offset #'(0 . 0.42) ^. \once \override Beam.positions = #'(-0.91 . -0.21) \shape #'(((1.10 . 0.03) (3.92 . 3.45) (-4.98 . 2.04) (0.00 . -0.74)) ((-0.02 . 0.79) (-0.01 . 0.48) (-0.39 . 0.30) (-0.45 . 0.42))) Slur b'32-\tweak extra-offset #'(-0.137 . -0.343) ^1^([ c'' d'' e''] \once \override Beam.positions = #'(-0.21 . -0.91) f''^\tweak extra-offset #'(0.34 . -0.48) ^>[ e'' d'' c''] \once \override Beam.positions = #'(-0.91 . -0.41) b'[ c'' d'' e''] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-0.41 . -1.21) f''32^\tweak extra-offset #'(0.41 . -1) ^>[ e'' d'' c''] \once \override Beam.positions = #'(-1.01 . -1.01) b'[ c'' d'' e''] \once \override Beam.positions = #'(-1.01 . -1.01) f''^>[ e'' d'' c''] \once \override Beam.positions = #'(-1.11 . -0.41) b'[ c'' d'' e''] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.09) (Y-offset . 34.49) (alignment-distances . (10.47))) \euterpes-bars "35.36 68.29 102.9" \euterpes-places "6.07 8.894 10.68 12.47 14.53 16.4 18.28 20.34 22.13 24.01 25.79 27.85 29.73 31.61 33.39 | 37.3 39.29 40.95 42.89 44.74 46.67 48.79 50.45 53.61 55.51 57.27 59.29 60.96 63.04 64.71 66.55 | 70.88 72.75 74.53 76.49 78.37 80.33 82.2 84.16 87.01 89.06 91.11 93.17 95.13 97.09 99.05 101" \oneVoice \stemDown f''16)^\tweak extra-offset #'(0 . 0.38) ^.^\tweak extra-offset #'(0.38 . 0.27) ^>[ \shape #'((1.18 . 0.34) (3.89 . 0.58) (-3.78 . 2.05) (-0.97 . -0.67)) Slur e''32^4^( d''] \once \override Beam.positions = #'(-0.11 . -1.10) c''[ b' a'^3 g'] \once \override Beam.positions = #'(-2.11 . -2.71) f'[ e'^4 d' c'] \stemUp \once \override Beam.positions = #'(3.30 . 2.61) b[ a-\tweak extra-offset #'(0.6 . -1.4) ^3 g f] |
          \oneVoice \stemUp e8)_\tweak extra-offset #'(0 . -0.39) _.-\tweak extra-offset #'(0.412 . -0.755) ^2 \once \override Beam.positions = #'(2.31 . 2.81) \shape #'((1.04 . -0.69) (1.16 . -0.04) (-1.46 . -0.67) (-0.14 . -0.19)) Slur e32^2_([ f-\tweak extra-offset #'(0.343 . -0.069) ^1 g^2 a-\tweak extra-offset #'(0.549 . -0.275) ^3] bes8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-2.21 . -1.31) \shape #'((0.19 . -0.10) (2.12 . 2.04) (1.48 . -0.07) (0.25 . -0.21)) Slur e'32-\tweak extra-offset #'(-0.069 . -0.412) ^2^([ f'^1 g' a'] |
          \voiceOne \oneVoice \stemDown bes'8)^\tweak extra-offset #'(0 . 0.36) ^.-\tweak extra-offset #'(0 . 0.343) ^4 \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.80 . -1.11) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.83) \once \alterBroken extra-offset #'((0 . -0.57) (-0.95 . -2.54)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \override Beam.positions = #'(-2.21 . -1.21) \shape #'(((0.06 . 2.01) (4.64 . 0.30) (1.20 . -1.77) (0.01 . -0.98)) ((-1.70 . 1.91) (-1.75 . 2.72) (-1.92 . 3.23) (-0.84 . -0.14))) Slur e''32-\tweak extra-offset #'(0 . -0.412) ^2^([ f''-\tweak extra-offset #'(0.069 . -1.236) ^1 g'' a''] \once \override Beam.positions = #'(-1.01 . -1.59) bes''^\tweak extra-offset #'(0.45 . 0.03) ^>^4[ a'' g'' f''] \once \override Beam.positions = #'(-2.01 . -1.51) e''^2[ f''^1 g'' a''] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.09) (Y-offset . 61.33) (alignment-distances . (11.20))) \euterpes-bars "40.44 77.66 102.97" \euterpes-places "6.107 8.093 10.19 12.49 14.48 16.68 18.87 20.77 23.16 25.26 27.35 29.65 31.65 33.94 36.04 38.23 | 43.02 46.02 48.21 50.29 52.39 54.59 56.78 59.48 61.79 63.78 66.18 68.17 70.17 72.36 75.56 | 79.74 85.13 88.42 90.42 92.61 94.91 98.8" \oneVoice \stemDown bes''32^\tweak extra-offset #'(0.39 . -1.16) ^>[ a'' g'' f''] \once \override Beam.positions = #'(-2.01 . -1.01) e''[ f'' g'' a''] \once \override Beam.positions = #'(-0.81 . -1.69) bes''^>[ a'' g'' f''] \once \override Beam.positions = #'(-2.21 . -1.21) e''[ f'' g'' a''] |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-0.61 . -1.10) bes''16)^\tweak extra-offset #'(0 . 0.34) ^.^\tweak extra-offset #'(0.45 . -0.45) ^>-\tweak extra-offset #'(-0.069 . -0.343) ^4[ \shape #'((-0.01 . 0.50) (5.58 . -0.20) (-5.12 . 2.02) (-0.82 . 1.59)) Slur a''32^( g''] \once \override Beam.positions = #'(-2.11 . -3.01) f''[ e''^3 d'' c''] \ottava #0 \once \override Beam.positions = #'(-1.01 . -1.69) bes'-\tweak extra-offset #'(0.137 . -0.824) ^4[ a' g' f'] \once \override Beam.positions = #'(-2.41 . -3.40) e'^3[ d' c' bes-\tweak extra-offset #'(-0.137 . -1.03) ^3] |
          \oneVoice \stemUp a8)_\tweak extra-offset #'(0 . 0) _.-\tweak extra-offset #'(0.137 . 0.481) ^2 \stemDown \once \override Beam.positions = #'(-1.20 . -2.01) \shape #'((0.49 . 0.30) (2.71 . 1.02) (0.53 . -0.09) (0.16 . -0.51)) Slur a'32-\tweak extra-offset #'(0.069 . -0.412) ^3^([ gis' a' f'] c''8)^\tweak extra-offset #'(0 . 0) ^.^5 <c' f' a'>^\tweak extra-offset #'(0 . 0) ^.^>-\tweak extra-offset #'(0.069 . -0.36) ^1-\tweak extra-offset #'(0.069 . -0.481) ^3-\tweak extra-offset #'(0.069 . -0.481) ^5 |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.09) (Y-offset . 90.66) (alignment-distances . (10.92))) \euterpes-bars "26.24 49.13 71.41 102.97" \euterpes-places "5.897 9.589 11.78 13.88 15.97 18.27 22.56 | 28.05 32.42 35.4 37.48 39.67 41.56 45.72 | 51.39 55.31 57.41 59.61 61.72 64.03 67.93 | 73.35 77.34 79.43 81.73 83.82 85.92 88.11 90.21 92.41 94.7 96.8 98.79 101.2" \oneVoice \stemDown <c' e' g'>8^\tweak extra-offset #'(0 . 0) ^.^>-\tweak extra-offset #'(0 . -0.36) ^1-\tweak extra-offset #'(0 . -0.72) ^2-\tweak extra-offset #'(0 . -0.824) ^4 \stemUp \once \override Beam.positions = #'(2.51 . 1.91) \shape #'((0.49 . -0.93) (2.38 . -1.33) (0.15 . 0.09) (-0.24 . -0.14)) Slur g32^5_([ f e d] c8)_\tweak extra-offset #'(0 . 0) _. <c e g>_\tweak extra-offset #'(0 . -0.49) _.^\tweak extra-offset #'(0.51 . -0.24) ^> |
          \oneVoice \stemUp <c f a>8_\tweak extra-offset #'(0 . -0.37) _.^\tweak extra-offset #'(0.35 . -0.35) ^> \stemDown \once \override Beam.positions = #'(-1.80 . -1.71) \shape #'((0.53 . 0.45) (2.52 . 1.11) (0.58 . -0.21) (0.42 . -0.44)) Slur a'32^3^([ gis' a' f'] c''8)^\tweak extra-offset #'(0 . 0) ^. <c' f' a'>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.58 . 0.38) ^> |
          \oneVoice \stemDown <c' e' g'>8^\tweak extra-offset #'(0 . 0.32) ^.^\tweak extra-offset #'(0.51 . 0.51) ^> \stemUp \once \override Beam.positions = #'(2.61 . 1.91) \shape #'((1.06 . -1.20) (1.72 . -0.47) (-1.33 . -0.10) (-0.78 . -0.20)) Slur g32_([ f e d] c8)_\tweak extra-offset #'(0 . 0) _. \stemDown <c' e' g'>^\tweak extra-offset #'(0 . 0) ^.^>-\tweak extra-offset #'(0.137 . -0.36) ^2-\tweak extra-offset #'(0.137 . -0.412) ^4-\tweak extra-offset #'(0.137 . -0.412) ^5 |
          \oneVoice \stemDown <a d' f'>8^\tweak extra-offset #'(0 . 0) ^.^>^1^3^5 \shape #'(((0.75 . 0.19) (-1.60 . -0.02) (-4.06 . 3.38) (0.00 . 0.40)) ((0.06 . 0.78) (0.19 . 0.47) (-0.07 . 0.45) (-0.05 . 0.34))) Slur a''32-\tweak extra-offset #'(0.069 . 0.343) ^5^([ g'' f'' e''] \once \override Beam.positions = #'(-0.61 . -1.11) d''[ c''^3 b' a'] \once \override Beam.positions = #'(-1.91 . -2.51) g'^4[ f' e' d'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.09) (Y-offset . 119.48) (alignment-distances . (10.21))) \euterpes-bars "46.98 83.43 101.5" \euterpes-places "6.066 11.28 14.24 17.11 20.08 23.05 26.01 28.7 31.85 34.72 37.68 40.56 43.44 | 49.37 54.73 57.83 60.63 63.72 66.71 71.78 74.68 77.57 80.65 | 86.74 91.73 95.32" \oneVoice \stemDown f'8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . 0.343) ^3 \once \override Beam.positions = #'(-0.31 . -1.11) \shape #'((-0.01 . 0.11) (6.30 . 0.43) (-6.10 . 1.90) (0.02 . -0.00)) Slur f''32^5^([ e'' d'' c''] \once \override Beam.positions = #'(-0.91 . -1.79) b'[ a'^3 g' f'] \once \override Beam.positions = #'(-2.51 . -3.60) e'^4[ d' c' b] |
          \oneVoice \stemDown c'8)^\tweak extra-offset #'(0 . 0) ^.^2 \once \override Beam.positions = #'(-0.91 . -0.21) \shape #'((0.64 . 0.40) (2.85 . 1.17) (0.12 . -0.50) (-0.97 . 0.19)) Slur c''32^1^([ d'' e'' f''] g''8)^\tweak extra-offset #'(0 . 0) ^. \stemUp <f g b>_\tweak extra-offset #'(0 . -0.4) _.^\tweak extra-offset #'(0.4 . -0.4) ^> |
          \oneVoice \stemUp <e g c'>8_\tweak extra-offset #'(0 . -0.54) _.^\tweak extra-offset #'(0.27 . -0.38) ^> r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s2 |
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
          \voiceTwo s2 |
          s2 |
          s2 |
          s2 |
          } \repeat volta 2 { s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          \oneVoice s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          }
        }
        \new Voice {
          \repeat volta 2 { s2 |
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
          } \repeat volta 2 { s2 |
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
          } \ottava #0
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \autoBeamOff  \autoBeamOff \stemUp <c,, e,, g,,>8_\tweak extra-offset #'(0 . -0.55) _. \once \override Beam.positions = #'(1.01 . 1.80) \shape #'((0.79 . -0.17) (0.12 . 0.45) (-3.02 . -1.20) (-0.86 . -0.86)) Slur c,,32_5_([ d,, e,, f,,] g,,8)_\tweak extra-offset #'(0 . -0.31) _.-\tweak extra-offset #'(0 . -0.343) _1 \stemDown \once \override Beam.positions = #'(-3.81 . -3.11) \shape #'((0.89 . 0.78) (4.34 . 1.85) (0.47 . -0.33) (-0.51 . 0.37)) Slur c,32-\tweak extra-offset #'(-0.343 . -0.069) _5^([ d, e, f,] |
        \stemDown g,8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.412 . 0.206) _1 \once \override Beam.positions = #'(-1.11 . -0.71) \shape #'((0.25 . 0.39) (2.17 . 1.60) (1.05 . -0.03) (0.27 . -0.36)) Slur c32^([ d e f] g8)^\tweak extra-offset #'(0 . 0) ^. <c e>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.38 . 0.86) ^>_3 |
        \stemDown <b, d>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.48 . 0.79) ^>_4 \clef treble \once \override Beam.positions = #'(-3.11 . -3.81) \shape #'((0.30 . 0.35) (-0.20 . -0.08) (-3.61 . 1.73) (-1.69 . 1.67)) Slur d'32-\tweak extra-offset #'(-0.137 . 0.412) ^1^([ c' b a] \stemUp g8)_\tweak extra-offset #'(0 . 0) _.^5 \clef bass \stemDown \once \override Beam.positions = #'(-0.91 . -1.89) \shape #'(((0.53 . 0.29) (2.01 . 0.26) (-0.79 . -0.09) (-0.54 . 0.69)) ((0.08 . 0.24) (0.15 . -0.17) (-0.11 . -0.13) (0.15 . -0.46))) Slur d32^1^([ c b, a,] |
        \stemDown g,8)^\tweak extra-offset #'(0 . 0) ^. \stemUp \once \override Beam.positions = #'(3.30 . 2.41) \shape #'((0.67 . -0.20) (2.38 . -0.69) (1.01 . 0.18) (0.04 . 0.46)) Slur d,32_([ c, b,, a,,] g,,8)_\tweak extra-offset #'(0 . -0.35) _. <g,, b,, d,>_\tweak extra-offset #'(0 . -0.43) _.^\tweak extra-offset #'(0.38 . -0.36) ^> |
        \stemDown <b,, d, g,>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.31 . 0.45) ^> \stemUp \once \override Beam.positions = #'(1.91 . 3.31) \shape #'((0.44 . 0.03) (-0.04 . 0.58) (-1.52 . -0.45) (-0.07 . 0.46)) Slur g,,32_([ a,, b,, c,] d,8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-2.71 . -1.01) \shape #'((0.85 . 0.51) (2.67 . 0.77) (-1.07 . -0.17) (0.27 . 0.09)) Slur g,32^([ a, b, c] |
        \stemDown d8)^\tweak extra-offset #'(0 . 0) ^. \clef treble \once \override Beam.positions = #'(-4.50 . -3.20) \shape #'((0.28 . 0.03) (2.49 . 1.30) (0.27 . -0.57) (-0.32 . -0.07)) Slur g32^([ a b c'] d'8)^\tweak extra-offset #'(0 . 0) ^. \stemUp <b, d g>_\tweak extra-offset #'(0 . -0.57) _.-\tweak extra-offset #'(0.069 . -0.549) _5^\tweak extra-offset #'(0.34 . -0.36) ^> |
        \stemUp <c e g>8_\tweak extra-offset #'(0 . -0.58) _.-\tweak extra-offset #'(0 . -0.618) _4^\tweak extra-offset #'(0.46 . -0.41) ^> \stemDown \once \override Beam.positions = #'(-2.11 . -2.71) \shape #'((-0.07 . 0.11) (1.28 . 0.42) (-1.18 . 0.50) (0.11 . 0.39)) Slur g'32^([ f' e' d'] c'8)^\tweak extra-offset #'(0 . 0) ^. \clef bass \once \override Beam.positions = #'(-0.71 . -1.11) \shape #'((0.26 . 0.24) (0.67 . -0.20) (-2.18 . 0.65) (-0.23 . 0.46)) Slur g32^([ f e d] |
        \stemDown c8)^\tweak extra-offset #'(0 . 0) ^. \once \override Beam.positions = #'(-2.51 . -3.40) \shape #'((0.62 . 0.43) (0.27 . -0.12) (-2.75 . 1.18) (-1.17 . 1.51)) Slur g,32^([ f, e, d,] \stemUp c,8)_\tweak extra-offset #'(0 . 0) _. <b,, e,>_\tweak extra-offset #'(0 . 0) _._4^\tweak extra-offset #'(0.45 . -0.24) ^> |
        \stemUp <a,, e,>8_\tweak extra-offset #'(0 . -0.33) _._5^\tweak extra-offset #'(0.31 . -0.31) ^> \once \override Beam.positions = #'(2.51 . 3.50) \shape #'((-0.42 . -0.02) (2.15 . 0.71) (0.02 . -0.86) (-0.52 . 0.04)) Slur a,,32^([ b,, c, d,] \stemDown e,8)^\tweak extra-offset #'(0 . 0) ^. <e, b,>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.48 . 0.17) ^>-\tweak extra-offset #'(-0.206 . 0.481) _2-\tweak extra-offset #'(-0.206 . 0.481) _5 |
        \stemDown <a, c>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.55 . 0.24) ^>-\tweak extra-offset #'(-0.069 . 0.343) _1-\tweak extra-offset #'(-0.069 . 0.343) _3 \once \override Beam.positions = #'(-1.90 . -0.81) \shape #'((0.23 . 0.41) (2.10 . 1.66) (0.30 . -0.18) (0.06 . 0.27)) Slur a,32^([ b, c d] e8)^\tweak extra-offset #'(0 . 0) ^. <d, a, c>^\tweak extra-offset #'(0 . 0.47) ^.^\tweak extra-offset #'(0.45 . 0.58) ^> |
        \stemDown <g, b,>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.41 . 0.1) ^> \clef treble \shape #'((0.96 . 1.15) (3.34 . 1.86) (0.92 . -0.60) (0.10 . -0.63)) Slur g32^([ a b c'] d'8)^\tweak extra-offset #'(0 . 0) ^. \clef bass <fis, a, d>^\tweak extra-offset #'(0 . 0) ^.^> |
        \stemDown <g, b, d>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.31 . 0.1) ^> \once \override Beam.positions = #'(-0.91 . -2.19) \shape #'((1.49 . 0.04) (0.47 . -0.73) (-0.89 . 0.26) (0.10 . -0.41)) Slur d32^([ c b, a,] g,8)^\tweak extra-offset #'(0 . 0) ^. <b,, d, g,>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.58 . 0.17) ^> |
        \stemDown <c, e, g,>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.38 . 0.1) ^> r <e, g, c> r |
        \stemDown <d, g, b,>8^\tweak extra-offset #'(0 . 0.35) ^. r <d, fis, c>^\tweak extra-offset #'(0 . 0) ^. r |
        \stemDown <g, b,>8 r r \stemUp \once \override Beam.positions = #'(1.11 . 0.31) \shape #'((-0.06 . -0.04) (0.82 . -0.73) (-2.67 . -0.22) (-0.64 . -0.64)) Slur d,,32_1_([ c,, b,,, a,,,] |
        \stemUp \once \override Beam.positions = #'(-0.11 . 1.11) g,,,8)_\tweak extra-offset #'(0 . -0.53) _.[ g,,_\tweak extra-offset #'(0 . -0.4) _.] r4 |
        } \repeat volta 2 {  \stemUp \once \override Beam.positions = #'(2.31 . 2.91) g,,32^\tweak extra-offset #'(-0.86 . -0.1) ^\markup{\italic"sempre" \dynamic "ff"}-\tweak extra-offset #'(0.069 . -0.412) _5_([ a,, b,, c,] d,8)_\tweak extra-offset #'(0 . 0) _. \stemDown \once \override Beam.positions = #'(-2.01 . -1.11) \shape #'((0.58 . 1.11) (2.11 . 1.58) (0.50 . 0.00) (-0.16 . 0.43)) Slur g,32-\tweak extra-offset #'(-0.069 . 0.343) ^5^([ a, b, c] d8)^\tweak extra-offset #'(0 . 0.45) ^. |
        \clef treble \stemDown \shape #'(((1.20 . 0.10) (0.50 . 1.44) (0.52 . 1.44) (-0.07 . 0.52)) ((0.05 . 1.95) (0.29 . 2.03) (-0.04 . 1.96) (-0.10 . 2.15))) Slur g32^([ a b c'] \once \override Beam.positions = #'(-3.11 . -3.91) d'[ c' b a] g[ a b c'] \once \override Beam.positions = #'(-3.31 . -4.21) d'[ c' b a] |
        \stemDown g32[ a b c'] \once \override Beam.positions = #'(-3.31 . -4.01) d'[ c' b a] \once \override Beam.positions = #'(-4.70 . -3.80) g[ a b c'] \once \override Beam.positions = #'(-3.31 . -4.01) d'[ c' b a] |
        \stemUp g8)_\tweak extra-offset #'(0 . -0.32) _. r r4 |
        \clef bass \stemDown \once \override Beam.positions = #'(-3.71 . -3.01) \shape #'((-0.13 . 0.32) (1.26 . 1.22) (0.00 . -0.10) (-0.82 . 0.38)) Slur c,32^([ d, e, f,] g,8)^\tweak extra-offset #'(0 . 0) ^. \clef treble \stemUp \once \override Beam.positions = #'(1.11 . 2.31) \shape #'((0.06 . -0.42) (0.39 . -0.01) (-1.28 . -0.67) (-0.00 . -0.13)) Slur c32_([ d e f] g8)_\tweak extra-offset #'(0 . 0) _. |
        \stemDown \once \override Beam.positions = #'(-3.01 . -2.21) \shape #'(((0.78 . -0.40) (0.45 . 0.46) (-0.52 . 0.70) (-0.06 . -1.03)) ((0.05 . 0.15) (5.84 . 1.48) (-1.18 . 1.11) (-0.04 . -0.01))) Slur c'32^([ d' e' f'] \once \override Beam.positions = #'(-2.01 . -2.71) g'[ f' e' d'] \once \override Beam.positions = #'(-3.01 . -2.41) c'[ d' e' f'] \once \override Beam.positions = #'(-2.01 . -2.71) g'[ f' e' d'] |
        \stemDown \once \override Beam.positions = #'(-2.91 . -2.21) c'32[ d' e' f'] \once \override Beam.positions = #'(-1.71 . -2.51) g'[ f' e' d'] \once \override Beam.positions = #'(-2.81 . -2.31) c'[ d' e' f'] \once \override Beam.positions = #'(-1.91 . -2.61) g'[ f' e' d'] |
        \stemDown c'8)^\tweak extra-offset #'(0 . 0) ^. r r4 |
        \clef bass \stemDown <f, a, c>8^\tweak extra-offset #'(0 . 0) ^. r r <f a>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.62 . 0.1) ^>-\tweak extra-offset #'(-0.206 . 1.098) _1-\tweak extra-offset #'(-0.206 . 1.098) _3 |
        \stemDown <c g>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.58 . -0.03) ^>-\tweak extra-offset #'(0.137 . 0.755) _2-\tweak extra-offset #'(0.137 . 0.755) _5 \once \override Beam.positions = #'(-2.61 . -3.60) \shape #'((0.37 . 0.19) (0.14 . -0.27) (-2.78 . 1.12) (-1.12 . 1.17)) Slur g,32_1^([ f, e, d,] \stemUp c,8)_\tweak extra-offset #'(0 . 0) _. \stemDown <c, g,>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.38 . 0.14) ^> |
        \stemDown <f, a,>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.45 . 0) ^> r r <f a>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.45 . -0.07) ^> |
        \stemDown <c g>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.51 . -0.03) ^> \once \override Beam.positions = #'(-2.51 . -3.50) \shape #'((0.33 . 0.32) (0.25 . -0.10) (-2.18 . 1.45) (-0.25 . 0.90)) Slur g,32^([ f, e, d,] \stemUp c,8)_\tweak extra-offset #'(0 . 0) _. \stemDown <e, g, c>^\tweak extra-offset #'(0 . 0) ^.^> |
        \stemDown <f, a, d>8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.41 . 0.17) ^> r r4 |
        \stemDown <g, b, d f>8^\tweak extra-offset #'(0 . 0) ^. r r4 |
        \stemDown <c e>8^\tweak extra-offset #'(0 . 0) ^. r r \stemUp \once \override Beam.positions = #'(1.90 . 0.91) \shape #'((-0.13 . -0.27) (2.98 . -1.14) (-1.75 . 0.29) (-0.14 . -0.06)) Slur g,,32_1_([ f,, e,, d,,] |
        \stemUp c,,8)_\tweak extra-offset #'(0 . 0) _.[ c,_\tweak extra-offset #'(0 . 0) _.] r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
