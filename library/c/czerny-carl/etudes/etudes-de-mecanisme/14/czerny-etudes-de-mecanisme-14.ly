\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 14, pages 24 and 25 of the print.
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

#(set-global-staff-size 21.34)

\paper {
  first-page-number = 24
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-0.14 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #0.21 } } % printed page number
  evenHeaderMarkup = \markup \lower #1.48 \fill-line { \concat { \hspace #0.14 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #1.35 \fill-line { \concat { \hspace #-1.07 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.39 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 2.87\mm
  bottom-margin = 14.64\mm
  left-margin = 16.26\mm
  right-margin = 14.36\mm
  indent = 15.24\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "14." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 2/4 \clef treble \key a \major \once \override Score.MetronomeMark.font-size = #1.4 \once \override Score.MetronomeMark.extra-offset = #'(-0.95 . 0.62) \tempo \markup \concat { \bold "Molto vivace." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 80.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 3.67) (alignment-distances . (9.82))) \euterpes-bars "52.52 95.411" \euterpes-places "11.7 14.4 16.79 19.49 22.09 24.59 27.08 29.68 32.18 34.68 37.17 39.87 42.36 44.87 47.37 49.87 | 55.36 57.85 60.45 62.95 65.45 67.95 70.34 73.04 75.62 78.04 80.53 82.93 85.43 87.73 90.22 92.71" \stemDown \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.90 . -1.56) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.41) \once \alterBroken extra-offset #'((0 . -0.87)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'(((0.54 . 0.19) (5.26 . 1.09) (-10.92 . 7.03) (-0.02 . 3.47)) ((0.04 . 1.21) (-1.63 . 1.13) (-1.04 . 2.61) (-0.02 . -0.17)) ((-0.96 . 5.40) (-3.73 . 0.57) (0.53 . 0.62) (0.37 . 0.04))) Slur a''32^5^(-\tweak extra-offset #'(-1.54 . -1.2) \f gis'' fis'' e'' fis''^3 e'' fis'' gis'' a'' gis'' fis'' e'' d'' cis''^3 b' a' |
          \stemDown e''-\tweak extra-offset #'(0.206 . -1.373) ^5 d'' cis'' b' cis''-\tweak extra-offset #'(0.137 . -1.167) ^3 b' cis'' d'' \once \override Beam.positions = #'(-3.20 . -5.40) e'' d'' cis'' b' a' gis'-\tweak extra-offset #'(0.069 . -0.892) ^3 fis' e' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 28.75) (alignment-distances . (9.20))) \euterpes-bars "38.63 68.95 103.54" \euterpes-places "9.909 11.81 13.41 15.29 17.09 18.89 20.6 22.4 24 26.08 27.58 29.48 31.24 33.07 34.88 36.67 | 40.27 42.06 43.76 45.55 47.34 49.03 50.83 52.42 54.21 56.1 57.9 59.69 61.57 63.27 64.96 66.85 | 70.93 73.03 75.04 77.04 78.85 80.76 82.66 84.67 86.66 88.67 90.68 92.88 94.78 96.89 98.9 101" \ottava #0 \stemDown a'-\tweak extra-offset #'(0.206 . -0.755) ^5 gis' fis' e' a'-\tweak extra-offset #'(0.137 . -1.098) ^5 gis' fis' e' \once \override Beam.positions = #'(-2.11 . -3.31) a' gis' fis' e'^2 fis'^3 e' d' cis'-\tweak extra-offset #'(0.069 . -0.343) ^3 |
          \stemUp \once \override Beam.positions = #'(4.60 . 4.70) b-\tweak extra-offset #'(-0.206 . -2.265) ^2 cis' d' cis' b a gis-\tweak extra-offset #'(0.206 . -0.824) ^4 fis \once \override Beam.positions = #'(2.11 . 2.11) e-\tweak extra-offset #'(0.549 . -0.137) ^2 fis-\tweak extra-offset #'(0.481 . -0.137) ^3 e fis e d cis-\tweak extra-offset #'(0.412 . -0.206) ^3 b,-\tweak extra-offset #'(0.275 . -0.36) ^2 |
          \stemUp \once \override Beam.positions = #'(1.10 . 3.41) a,-\tweak extra-offset #'(0.343 . -0.961) ^1 b, cis d-\tweak extra-offset #'(0.275 . -0.412) ^1 e fis gis a-\tweak extra-offset #'(0.412 . -0.137) ^1 \stemDown \once \override Beam.positions = #'(-3.50 . -1.41) b cis' d'^1 e' fis' gis' a'-\tweak extra-offset #'(0.137 . -1.373) ^1 b' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 52.34) (alignment-distances . (9.12))) \euterpes-bars "43.64 80.67 102.08" \euterpes-places "10.02 11.92 14.12 16.12 18.13 20.23 22.23 24.33 27.33 29.34 31.44 33.63 35.43 37.54 39.64 41.75 | 45.21 48.44 50.51 52.65 54.72 56.6 58.67 60.63 63.86 65.84 67.81 69.87 72.02 74.09 76.06 79.12 | 82.42 84.06 85.87 87.78 89.59 91.4 93.12 95.11 96.84 101" \once \override Staff.OttavaBracket.shorten-pair = #'(-1.70 . -0.77) \once \override Staff.OttavaBracket.edge-height = #'(0 . 1.96) \once \alterBroken extra-offset #'((0 . -1.98)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown \once \override Hairpin.shorten-pair = #'(0.0 . 0.3) cis''-\tweak extra-offset #'(-0.07 . -0.62) \< d''-\tweak extra-offset #'(0.069 . -0.412) ^1 e'' fis'' gis'' a''^1 b'' cis'''\! \once \override Beam.positions = #'(-0.31 . -0.31) dis'''-\tweak extra-offset #'(-0.79 . -0.34) \sf cis''' b'' cis''' dis''' b'' cis''' dis''' |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-0.81 . -2.61) e'''32-\tweak extra-offset #'(0.206 . -1.236) ^5-\tweak extra-offset #'(-0.45 . -0.96) \sf dis''' cis''' b'' a'' gis''^3 fis'' e'' \ottava #0 \once \override Beam.positions = #'(-0.91 . -2.81) dis''^4-\tweak extra-offset #'(-0.93 . -0.82) \sf cis'' b' a' gis'^3 fis' e' dis'^2 |
          \oneVoice \stemDown \once \override Beam.positions = #'(-2.61 . -1.00) e'^1-\tweak extra-offset #'(-0.72 . -0.38) \sf fis' gis' a' b' gis' b' gis' e'8)^\tweak extra-offset #'(0 . 0) ^. r |
          } \break \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 77.27) (alignment-distances . (9.26))) \euterpes-bars "55.76 103.54" \euterpes-places "13.46 16.16 18.56 21.26 23.87 26.47 28.97 31.66 34.36 36.96 39.56 42.16 44.86 47.45 50.15 52.65 | 58.15 61.06 63.86 66.57 69.38 72.19 74.89 77.6 80.51 83.43 86.13 88.94 91.75 94.46 97.27 100.1"  \stemDown \once \override Beam.positions = #'(-0.81 . -2.21) \shape #'(((0.77 . 0.45) (-0.23 . 0.23) (-2.88 . 3.18) (0.04 . -0.82)) ((-0.44 . 0.98) (-1.19 . 1.59) (1.62 . 2.61) (-0.02 . 0.90)) ((0.79 . 0.76) (0.65 . 0.33) (0.05 . 0.02) (-0.01 . 0.07))) Slur d''!32^5^(-\tweak extra-offset #'(-0.51 . -0.38) \fp[ cis''-\tweak extra-offset #'(-0.069 . -1.167) ^4 b'^3 e'^1] \once \override Beam.positions = #'(-0.81 . -2.21) d''[ cis'' b' e'] \once \override Beam.positions = #'(-0.91 . -2.11) d''[ cis'' b' e'] \once \override Beam.positions = #'(-0.91 . -2.21) d''[ cis'' b' e'] |
          \once \override Beam.positions = #'(-0.71 . -2.31) cis''^4-\tweak extra-offset #'(-0.34 . -0.45) \fp[ b'^3 a'^2 e'^1] \once \override Beam.positions = #'(-0.81 . -2.31) cis''[ b' a' e'] \once \override Beam.positions = #'(-0.71 . -2.21) cis''[ b' a' e'] \once \override Beam.positions = #'(-0.71 . -2.21) cis''[ b' a' e'] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 101.22) (alignment-distances . (9.24))) \euterpes-bars "56.04 103.54" \euterpes-places "10.15 13.06 15.97 18.98 21.8 24.71 27.53 30.44 33.26 36.26 39.17 41.99 44.9 47.72 50.54 53.45 | 58.26 61.27 64.18 66.78 69.79 72.8 75.71 78.52 81.43 84.13 87.05 89.96 92.77 95.77 98.68 101.5" \oneVoice \stemDown \once \override Beam.positions = #'(-0.81 . -2.31) b'32-\tweak extra-offset #'(-0.137 . -0.755) ^4[ a' gis' e'] b'[ a' gis' e'] \once \override Beam.positions = #'(-0.81 . -2.01) cis''-\tweak extra-offset #'(-0.069 . -0.961) ^4_\tweak extra-offset #'(-0.31 . -1.61) _\markup{\italic"cresc."}[ b' a' e'] cis''[ b' a' e'] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-0.81 . -2.01) d''-\tweak extra-offset #'(0.206 . -0.481) ^5[ cis'' b' e'] \once \override Beam.positions = #'(-0.81 . -2.01) d''[ cis'' b' e'] \once \override Beam.positions = #'(-0.91 . -1.79) b'-\tweak extra-offset #'(0.137 . -1.236) ^5[ a' gis' fis'] \once \override Beam.positions = #'(-1.91 . -3.20) e'^1[ d'-\tweak extra-offset #'(0.069 . -0.412) ^3 cis'-\tweak extra-offset #'(0 . -0.892) ^2 b-\tweak extra-offset #'(0.069 . -0.892) ^1] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.41) (Y-offset . 125.54) (alignment-distances . (9.48))) \euterpes-bars "56.04 103.54" \euterpes-places "10.12 13.03 15.94 18.94 21.75 24.65 27.56 30.36 33.37 36.17 39.08 41.98 44.79 47.69 50.6 53.4 | 58.2 61.22 64.02 66.83 69.83 72.74 75.54 78.45 81.25 84.16 87.16 89.87 92.65 95.78 98.58 101.3" \stemDown \once \override Beam.positions = #'(-4.21 . -4.20) \shape #'(((0.88 . 0.73) (1.17 . 2.18) (-2.59 . 2.65) (0.04 . 0.34)) ((0.27 . 1.06) (0.65 . 1.32) (-7.47 . 3.41) (-0.87 . 1.08))) Slur cis'-\tweak extra-offset #'(0 . -0.412) ^2)^(-\tweak extra-offset #'(-0.45 . 0.38) \fp[ a-\tweak extra-offset #'(0 . -0.686) ^1 cis'-\tweak extra-offset #'(0 . -0.412) ^2 e'^4] \once \override Beam.positions = #'(-4.21 . -4.20) cis'[ a cis' e'] \once \override Beam.positions = #'(-4.21 . -4.20) cis'[ a cis' e'] \once \override Beam.positions = #'(-4.21 . -4.20) cis'[ a cis' e'] |
          \once \override Beam.positions = #'(-4.21 . -4.20) d'-\tweak extra-offset #'(0.069 . -1.854) ^2-\tweak extra-offset #'(-0.14 . 0.45) \fp[ a-\tweak extra-offset #'(0 . -0.892) ^1 d'-\tweak extra-offset #'(0 . -0.412) ^2 fis'-\tweak extra-offset #'(0 . -0.961) ^4] \once \override Beam.positions = #'(-4.21 . -4.20) d'[ a d' fis'] \once \override Beam.positions = #'(-4.11 . -4.20) d'[ a d' fis'] \once \override Beam.positions = #'(-4.01 . -4.00) d'[ a d' fis'] |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 2.52) (alignment-distances . (9.81))) \euterpes-bars "39.69 70.87 103.54" \euterpes-places "10.91 12.62 14.31 17.2 18.8 20.59 22.48 24.17 25.84 27.66 29.26 31.06 32.84 34.54 36.33 38.03 | 41.82 43.73 45.43 47.14 48.75 50.65 52.36 54.06 55.87 58.78 60.48 62.19 63.99 65.7 67.61 69.21 | 72.12 73.83 75.54 77.33 80.12 82.01 83.9 85.79 87.68 89.56 91.45 93.34 95.23 97.21 99.09 100.9" \stemDown \once \override Beam.positions = #'(-4.21 . -4.10) \once \override Hairpin.shorten-pair = #'(0.2 . 0.9) \once \override Hairpin.height = #0.75 e'-\tweak extra-offset #'(0 . -0.961) ^3-\tweak extra-offset #'(0 . -0.27) \<[ a-\tweak extra-offset #'(0.137 . -1.922) ^1 e'-\tweak extra-offset #'(0.206 . -1.304) ^3 g'-\tweak extra-offset #'(0.069 . -0.412) ^5] \once \override Beam.positions = #'(-4.11 . -4.10) e'[ a e' g'] \once \override Beam.positions = #'(-4.11 . -4.10) d'^2[ a d' fis'] \once \override Beam.positions = #'(-4.21 . -4.10) d'[ a d' fis'\!] |
          \stemDown \once \override Beam.positions = #'(-4.31 . -4.20) \once \override Hairpin.shorten-pair = #'(0.1 . 0.9) \once \override Hairpin.height = #0.75 cis'^2\>[ a-\tweak extra-offset #'(-0.069 . -0.755) ^1 cis'^2 e'^3] \once \override Beam.positions = #'(-4.31 . -4.30) cis'[ a cis' e'] \once \override Beam.positions = #'(-1.10 . -2.51) a'^5[ g' fis' e'] \once \override Beam.positions = #'(-3.50 . -3.51) d'-\tweak extra-offset #'(-0.069 . -1.579) ^1[ cis'-\tweak extra-offset #'(0.137 . -1.785) ^3 b-\tweak extra-offset #'(-0.206 . -1.785) ^2 cis'-\tweak extra-offset #'(0.069 . -1.098) ^3)\!] |
          \stemUp \once \override Beam.positions = #'(3.81 . 2.41) \shape #'(((1.03 . 0.22) (8.97 . 1.38) (-2.09 . -0.47) (-0.70 . -0.66)) ((0.99 . 1.17) (-0.57 . 1.56) (3.54 . 1.22) (0.01 . 0.13)) ((0.05 . 0.89) (-0.72 . 0.55) (-1.36 . 1.00) (-0.28 . 0.02))) Slur d'-\tweak extra-offset #'(0.618 . 0.206) ^5^(-\tweak extra-offset #'(-0.03 . -1.17) \p cis' b a g fis-\tweak extra-offset #'(0.041 . -0.31) ^3 e d \once \override Beam.positions = #'(2.21 . 4.71) e fis g^1 a b cis' d'^1 e' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 27.49) (alignment-distances . (9.71))) \euterpes-bars "56.73 103.5" \euterpes-places "10.87 13.89 16.6 19.51 22.43 25.33 28.24 31.06 33.83 36.78 39.69 42.6 45.49 48.32 51.23 54.04 | 58.76 61.57 64.27 67.07 69.96 72.66 75.36 78.07 80.84 83.76 86.56 89.26 91.86 94.77 97.58 100.3" \stemDown \once \override Beam.positions = #'(-2.01 . -4.31) fis'-\tweak extra-offset #'(0.206 . -1.167) ^3_\tweak extra-offset #'(-0.21 . -1.13) _\markup{\italic"cresc."} g' fis' e' d' cis'-\tweak extra-offset #'(0.069 . -0.412) ^3 b a \once \override Beam.positions = #'(-4.51 . -2.31) gis!-\tweak extra-offset #'(0 . -1.167) ^2 a-\tweak extra-offset #'(-0.137 . -0.755) ^1 b cis' d'-\tweak extra-offset #'(0 . -0.481) ^1 e' fis' gis'! |
          \stemDown \once \override Beam.positions = #'(-2.21 . -4.01) a'^5 gis' fis' e' d' cis'-\tweak extra-offset #'(0.206 . -0.892) ^3 b a \once \override Beam.positions = #'(-3.60 . -1.11) b-\tweak extra-offset #'(0.069 . -1.098) ^2 cis' d'-\tweak extra-offset #'(0 . -0.481) ^1 e' fis' gis' a'-\tweak extra-offset #'(0.069 . -1.304) ^1 b' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 50.31) (alignment-distances . (9.73))) \euterpes-bars "56.69 103.5" \euterpes-places "10.8 13.83 16.76 19.59 22.63 25.37 28.2 31.03 33.86 36.89 39.73 42.66 45.49 48.32 51.27 54.2 | 58.93 61.84 64.54 67.25 70.05 72.76 75.56 78.27 81.07 83.78 86.68 89.29 92.09 94.9 97.6 100.5" \stemDown \once \override Beam.positions = #'(-1.00 . -3.11) cis''-\tweak extra-offset #'(0.275 . -0.892) ^3 b' a' gis'^4 fis' e' d'-\tweak extra-offset #'(0.069 . -0.481) ^1 cis'-\tweak extra-offset #'(0.069 . -0.618) ^2 \once \override Beam.positions = #'(-2.71 . -0.91) dis'!-\tweak extra-offset #'(0.206 . -0.412) ^3-\tweak extra-offset #'(-0.58 . -0.31) \sf e'^1 fis' gis' a'^1 b' cis'' dis''! |
          \stemDown \once \override Beam.positions = #'(-0.11 . -1.31) \shape #'(((-0.37 . -0.05) (-2.28 . -0.76) (-8.39 . 2.37) (-1.88 . 0.66)) ((0.04 . 0.35) (-3.56 . 0.66) (3.38 . 4.48) (-0.09 . 2.04)) ((-0.37 . 4.90) (-3.84 . 4.87) (2.97 . 3.04) (-0.05 . 2.28)) ((0.09 . 0.98) (-0.85 . 0.91) (-9.12 . 7.18) (-0.19 . 1.52))) Slur e''^5)^(\ff[ cis''^3 b'^2 a'^1] \once \override Beam.positions = #'(-0.11 . -1.31) e''[ cis'' b' a'] \once \override Beam.positions = #'(-0.11 . -1.31) e''[ cis'' b' a'] \once \override Beam.positions = #'(-0.11 . -1.11) e''[ cis'' b' a'] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 74.41) (alignment-distances . (9.83))) \euterpes-bars "56.82 103.54" \euterpes-places "10.91 13.95 16.8 19.76 22.62 25.49 28.34 31.11 33.98 36.93 39.7 42.56 45.42 48.29 51.23 54.1 | 58.86 61.77 64.58 67.19 70.09 72.8 75.51 78.21 81.02 83.73 86.54 89.24 92.05 94.76 97.67 100.5" \oneVoice \stemDown \once \override Beam.positions = #'(-0.21 . -1.40) d''32-\tweak extra-offset #'(0.137 . -0.412) ^5[ b'^4 a'^3 gis'^2] \once \override Beam.positions = #'(-0.31 . -1.40) d''[ b' a' gis'] \once \override Beam.positions = #'(-0.21 . -1.40) d''[ b' a' gis'] \once \override Beam.positions = #'(-0.31 . -1.40) d''[ b' a' gis'] |
          \oneVoice \stemDown \once \override Staff.OttavaBracket.shorten-pair = #'(-1.70 . -1.34) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.94) \once \alterBroken extra-offset #'((0 . -1.66) (0.17 . -1.22)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \override Beam.positions = #'(-4.21 . -1.31) a'-\tweak extra-offset #'(0.069 . -0.961) ^1 b' cis'' d''-\tweak extra-offset #'(0 . -0.549) ^1 e'' fis'' gis'' a'' \once \override Beam.positions = #'(-2.31 . -3.71) e''^2 fis'' e'' fis'' e'' d'' cis''-\tweak extra-offset #'(0.206 . -1.098) ^3 b' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 96.77) (alignment-distances . (9.52))) \euterpes-bars "56.75 103.5" \euterpes-places "10.92 14.03 16.83 19.74 22.73 25.53 28.43 31.14 34.04 36.94 39.84 42.65 45.45 48.34 51.24 54.15 | 58.85 61.75 64.47 67.17 70.06 72.76 75.47 78.37 81.07 83.87 86.58 89.38 92.18 94.98 97.69 100.6" \stemDown a'-\tweak extra-offset #'(0.069 . -1.442) ^1 b' cis'' d''-\tweak extra-offset #'(0.069 . -1.579) ^1 e'' fis'' gis'' a'' \once \override Beam.positions = #'(-2.21 . -3.71) e'' fis'' e'' fis'' e'' d'' cis''-\tweak extra-offset #'(0.069 . -0.481) ^3 b' |
          \stemDown \once \override Beam.positions = #'(-4.01 . -2.11) a'-\tweak extra-offset #'(0.137 . -1.167) ^1-\tweak extra-offset #'(-2.27 . 1.89) \ff b' cis'' d''-\tweak extra-offset #'(0.069 . -0.549) ^1 e'' fis'' gis'' a''^1 b'' cis''' d''' e'''^5 d''' cis''' b'' a'' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.44) (Y-offset . 121.06) (alignment-distances . (10.49))) \euterpes-bars "50.01 79.5 102.08" \euterpes-places "11.07 13.5 15.84 18.27 20.62 23.06 25.49 27.92 30.44 32.89 35.32 37.75 40.09 42.52 44.97 47.4 | 52.05 55.95 59.36 62.86 66.36 69.56 73.26 76.76 | 81.87 85.28 88.58 92.98 95.98" \ottava #0 \stemDown \once \override Beam.positions = #'(-0.21 . -1.50) gis''^4 fis'' e'' d'' cis''-\tweak extra-offset #'(0.069 . -1.167) ^3 b' a' gis'^4 \once \override Beam.positions = #'(-2.41 . -5.11) fis' e' d' cis'-\tweak extra-offset #'(0 . -1.442) ^3 b a gis-\tweak extra-offset #'(-0.069 . -1.03) ^3 fis |
          \oneVoice \stemUp e16)^\tweak extra-offset #'(0.34 . 0.1) ^>_\tweak extra-offset #'(0 . -0.5) _. r \stemDown <e' a' cis''>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.48 . 0.17) ^>^4 r <e' b' d''>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.48 . -0.07) ^>-\tweak extra-offset #'(0.069 . -0.43) ^3-\tweak extra-offset #'(0.069 . -0.79) ^5 r <b e' gis'>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.38 . 0.34) ^> r |
          \stemDown <cis' e' a'>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.51 . 0.34) ^> r \stemUp <cis e a>_\tweak extra-offset #'(0 . -0.46) _.^\tweak extra-offset #'(0.48 . -0.07) ^> r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          \voiceTwo s2 |
          s2 |
          } \repeat volta 2 { \grace s16  s2 |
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
          s2 |
          s2 |
          s2 |
          s2 |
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
          } \repeat volta 2 { \grace s16  s2 |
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
          s2 |
          s2 |
          s2 |
          s2 |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \key a \major \repeat volta 2 {  <a, cis>8^\tweak extra-offset #'(0 . 0) ^. r <a, cis>^\tweak extra-offset #'(0 . 0) ^. r |
          <gis, d e>^\tweak extra-offset #'(0 . 0.35) ^. r <gis, d e>^\tweak extra-offset #'(0 . 0) ^. r |
          <a, cis>^\tweak extra-offset #'(0 . 0) ^. r <a, cis>^\tweak extra-offset #'(0 . 0) ^. r |
          <e, gis,>^\tweak extra-offset #'(0 . 0) ^. r r4 |
          \stemUp <a,, cis,>8_\tweak extra-offset #'(0 . -0.41) _. r <gis,, d, e,>_\tweak extra-offset #'(0 . -0.5) _. r |
          \stemUp <a,, cis, e,>_\tweak extra-offset #'(0 . 0) _. r \stemDown <b,, fis, a,>^\tweak extra-offset #'(0 . 0) ^. r |
          \stemDown <e, gis,>^\tweak extra-offset #'(0 . 0) ^. r <b,, fis, a,>^\tweak extra-offset #'(0 . 0) ^. r |
          <e, gis,>^\tweak extra-offset #'(0 . 0) ^. r r4 |
          } \repeat volta 2 { \grace s16  \clef treble \stemUp <e gis b>4. <e gis b>8_\tweak extra-offset #'(0 . -0.45) _. |
          \stemUp <e a cis'>4. <e a cis'>8_\tweak extra-offset #'(0 . -0.62) _. |
          \voiceOne \oneVoice \stemUp <e b d'>4 <e a cis'> |
          \oneVoice \stemUp <e gis b> r |
          \stemUp <a, e g>4. <a, e g>8_\tweak extra-offset #'(0 . -0.67) _. |
          \stemUp <a, d fis>4. <a, d fis>8_\tweak extra-offset #'(0 . -0.57) _. |
          \stemUp <a, cis e>4 <a, d fis> |
          \stemUp <a, e g> r |
          \clef bass \stemDown <d, fis, a,>8^\tweak extra-offset #'(0 . 0) ^. r <cis, g, a,>^\tweak extra-offset #'(0 . 0) ^. r |
          <d, fis, a,>^\tweak extra-offset #'(0 . 0) ^. r <d, e, b,>^\tweak extra-offset #'(0 . 0) ^. r |
          <cis, e, a,>^\tweak extra-offset #'(0 . 0) ^. r <gis, d e>^\tweak extra-offset #'(0 . 0) ^. r |
          <a, cis e>^\tweak extra-offset #'(0 . 0) ^. r \shape #'((0.66 . 0.02) (3.34 . -0.16) (-4.35 . -0.32) (-0.68 . 0.10)) Slur <fis, a,>4^(-\tweak extra-offset #'(0.275 . 0.412) _2-\tweak extra-offset #'(0.275 . 0.412) _4 |
          <e, a, cis>4.) <e, a, cis>8^\tweak extra-offset #'(0 . 0) ^. |
          <e, b, d>4. \shape #'((0.65 . 0.11) (0.47 . -0.79) (-2.94 . -0.06) (0.21 . -0.64)) Slur <e, b, d>8^( |
          <a, cis>)^\tweak extra-offset #'(0 . 0) ^. r \shape #'(((1.02 . 0.04) (4.56 . -0.64) (-2.52 . -0.93) (0.04 . -0.75)) ((0.17 . -0.03) (0.38 . -0.24) (-0.11 . -0.09) (0.16 . -0.41))) Slur <e, gis, d>4^( |
          <a, cis>8)^\tweak extra-offset #'(0 . 0) ^. r \shape #'((1.75 . -0.61) (3.76 . -1.52) (-2.62 . -1.50) (-0.87 . -1.36)) Slur <e, gis, d>4^( |
          <a, cis>8)^\tweak extra-offset #'(0 . 0) ^. r r4 |
          R2 |
          r8 <e, a, cis>16^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.69 . 0.21) ^> r <e, gis, b,>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.69 . 0.38) ^> r <e, b, d>^\tweak extra-offset #'(0 . 0) ^.^> r |
          <a, cis>^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.65 . 0.14) ^> r \stemUp <a,, cis, e,>_\tweak extra-offset #'(0 . 0) _._\tweak extra-offset #'(0.62 . -0.31) _> r r4 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
