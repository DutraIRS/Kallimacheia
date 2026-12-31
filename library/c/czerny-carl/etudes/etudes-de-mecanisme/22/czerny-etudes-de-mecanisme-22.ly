\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 22, pages 40 and 41 of the print.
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

#(set-global-staff-size 21.57)

\paper {
  first-page-number = 40
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-1.12 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.58 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.67 \fill-line { \concat { \hspace #-1.37 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #2.14 \fill-line { \concat { \hspace #0.70 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-2.09 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 4.01\mm
  bottom-margin = 14.47\mm
  left-margin = 16.68\mm
  right-margin = 14.05\mm
  indent = 17.10\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "22." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \key e \major \once \override Score.MetronomeMark.font-size = #1 \once \override Score.MetronomeMark.extra-offset = #'(-0.51 . -0.34) \tempo \markup \concat { \bold "Allegro." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 144.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 2.12) (alignment-distances . (8.41))) \euterpes-bars "52.09 93.35" \euterpes-places "14.09 16.59 18.88 21.46 23.95 26.14 28.33 30.82 33.3 35.69 38.09 40.48 42.77 45.26 47.72 50.21 | 53.98 57.3 59.65 62.07 64.68 67.2 69.63 71.8 74.31 76.74 79.09 81.51 84.03 86.46 88.89 91.24" \grace s16 \stemDown \once \override Beam.positions = #'(-1.80 . -1.80) \shape #'(((0.46 . 0.26) (-2.66 . 2.29) (1.54 . 1.33) (0.04 . -0.37)) ((-0.02 . 1.07) (7.89 . 3.15) (-1.41 . 1.56) (0.03 . -0.30)) ((0.05 . 0.59) (1.37 . 1.76) (-3.55 . 5.20) (-0.21 . 0.18))) Slur e'16^1^(-\tweak extra-offset #'(0.07 . -0.45) \p[ dis'-\tweak extra-offset #'(0 . -0.755) ^2 e'-\tweak extra-offset #'(0 . -0.961) ^1 dis'-\tweak extra-offset #'(-0.069 . -1.304) ^2] \stemDown e'-\tweak extra-offset #'(0 . -1.167) ^1[ dis'-\tweak extra-offset #'(0 . -1.579) ^2 e'^1 dis'^2] \stemDown e'[ dis' e' dis'] \stemDown e'[ dis' e'^1 fis'^2] |
          \stemDown gis'16-\tweak extra-offset #'(0 . -1.236) ^3[ fisis'^2 gis'-\tweak extra-offset #'(0 . -1.304) ^3 fisis'^2] \stemDown gis'[ fisis' gis' fisis'] \stemDown gis'[ fisis' gis' fisis'] \stemDown gis'[ fisis' a'-\tweak extra-offset #'(0.069 . 0.481) ^4 gis'^3] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 26.74) (alignment-distances . (8.39))) \euterpes-bars "41.77 71.92 102.38" \euterpes-places "11.61 14.21 16.11 17.92 19.72 21.52 23.72 25.42 27.12 28.92 30.81 32.71 34.61 36.41 38.11 40.01 | 43.01 44.81 46.91 48.81 50.52 52.31 54.11 56.01 57.81 59.71 61.61 63.42 65.22 67.22 68.93 70.72 | 73.63 75.38 78.03 79.78 81.53 83.36 85.11 86.86 88.61 90.36 92.29 94.04 95.78 97.53 99.28 101" \stemDown fis'!16-\tweak extra-offset #'(0.069 . -0.892) ^2[ eis'^1 fis'-\tweak extra-offset #'(0.069 . -1.167) ^2 eis'^1] \stemDown fis'[ eis' fis' eis'] \stemDown fis'[ eis' fis' eis'] \stemDown \once \override Beam.positions = #'(-1.80 . -1.81) fis'[ eis' fis' gis'^3] |
          \stemDown a'16-\tweak extra-offset #'(0.069 . -1.167) ^4[ gis'^3 a'-\tweak extra-offset #'(0 . -1.304) ^4 gis'^3] \stemDown a'[ gis' a' gis'] \stemDown a'[ gis' a' gis'] \stemDown \once \override Beam.positions = #'(-1.00 . -0.80) a'[ gis' b'-\tweak extra-offset #'(0.137 . -1.03) ^5 a'^4] |
          \stemDown \once \override Beam.positions = #'(-1.10 . -0.21) gis'16^3_\tweak extra-offset #'(-0.38 . -1.13) _\markup{\italic"cresc."}[ b'-\tweak extra-offset #'(0.206 . -1.03) ^5 ais'^4 b'-\tweak extra-offset #'(0.206 . -1.098) ^5] \stemDown ais'^4[ b' ais' b'] \stemDown ais'[ b' ais' b'] \stemDown ais'[ b' ais' b'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 48.13) (alignment-distances . (9.61))) \euterpes-bars "42.73 76.15 100.92" \euterpes-places "10.91 12.91 15.92 17.62 19.62 21.52 23.42 25.33 27.23 29.14 31.04 32.94 34.95 36.75 38.85 40.75 | 45.14 47.15 49.05 50.95 52.85 54.77 56.57 58.57 60.47 62.37 64.38 66.27 68.07 70.17 72.07 74.58 | 77.49 80.09 81.9 83.7 85.59 87.59 89.69 91.39 93.5 96.4 98.4" \stemDown \once \override Beam.positions = #'(-1.01 . -0.10) fis'16^2[ b'-\tweak extra-offset #'(0 . -1.2) ^5 ais'^4 b'] \stemDown ais'[ b' ais' b'] \stemDown ais'[ b' ais' b'] \stemDown ais'[ b' ais' b'] |
          \stemDown \once \override Beam.positions = #'(-1.01 . -1.00) ais'16^4-\tweak extra-offset #'(-0.14 . 0.34) \f[ gis' fis' gis'] \stemDown ais'^4[ b'-\tweak extra-offset #'(0 . -1.167) ^1 cis'' dis''] \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.40 . -0.83) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.64) \once \alterBroken extra-offset #'((0 . -1.66)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown e''^4[ dis'' cis'' dis''] \stemDown \once \override Beam.positions = #'(-2.01 . -0.91) e''^1[ fis'' gis'' ais''-\tweak extra-offset #'(0 . -1.236) ^4] |
          \stemDown b''16-\tweak extra-offset #'(0 . -1.1) ^5[ ais'' b'' ais''] \stemDown \once \override Beam.positions = #'(-1.90 . -1.91) b''-\tweak extra-offset #'(0.128 . -0.438) ^5[ fis''^3 dis''^2 fis''-\tweak extra-offset #'(0.069 . -1.51) ^3] \stemDown b'8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -0.412) ^1) \ottava #0 r r4 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 73.77) (alignment-distances . (9.67))) \euterpes-bars "56.74 102.38" \euterpes-places "14.12 16.52 19.3 22 24.62 27.42 30.12 32.83 35.43 38.02 40.93 43.33 46.12 48.64 51.44 53.94 | 59.14 61.85 64.45 67.24 70.04 72.75 75.25 77.96 80.46 83.35 86.11 88.76 91.24 93.96 96.76 99.57" \grace s16 \stemDown \shape #'(((0.82 . 1.10) (1.76 . 2.63) (2.88 . 3.91) (0.03 . -0.32)) ((0.80 . -2.04) (0.49 . -2.32) (-0.39 . -2.52) (-0.69 . -2.28))) Slur fis'16^2^(-\tweak extra-offset #'(0.17 . 0.41) \fp[ gis'-\tweak extra-offset #'(0 . -0.6) ^3 fis'-\tweak extra-offset #'(0.069 . -1.098) ^2 gis'-\tweak extra-offset #'(0.137 . -0.618) ^3] \stemDown fis'[ gis' fis' gis'] \stemDown fis'[ gis' fis' gis'] \stemDown fis'[ gis' fis' gis'] |
          \stemDown a'16-\tweak extra-offset #'(0.069 . -0.892) ^4[ b' a' b'] \stemDown a'-\tweak extra-offset #'(0 . -0.961) ^4[ gis' a' gis'] \stemDown fis'^2[ gis' fis' gis'] \stemDown fis'[ gis' a'-\tweak extra-offset #'(0 . -0.412) ^4 fis'-\tweak extra-offset #'(0.069 . -1.373) ^2] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 97.78) (alignment-distances . (9.49))) \euterpes-bars "55.32 102.3" \euterpes-places "11 14 16.6 19.4 22.2 24.9 27.6 30.4 33.3 36 38.6 41.5 44.3 47.1 49.8 52.5 | 57.89 60.69 64.09 67 69.6 72.5 75.29 77.89 80.71 83.5 86.3 89.2 91.7 94.6 97.41 100.1" \voiceOne \stemUp \once \override Beam.positions = #'(6.41 . 6.31) \shape #'(((1.53 . 0.07) (7.65 . 0.29) (2.35 . 0.09) (0.04 . -0.10)) ((0.47 . 0.06) (0.31 . -0.14) (-0.45 . -0.25) (-0.73 . 0.06))) Slur b'16-\tweak extra-offset #'(-0.137 . -0.892) ^4)^([ cis''-\tweak extra-offset #'(0.343 . -0.618) ^5 b' cis''] \stemUp \once \override Beam.positions = #'(6.41 . 6.41) b'[ cis'' b' cis''] \stemUp \once \override Beam.positions = #'(6.41 . 6.51) b'[ cis'' b' cis''] \stemUp \once \override Beam.positions = #'(6.41 . 6.41) b'[ cis'' b' cis''] |
          \oneVoice \stemDown b'16^\tweak extra-offset #'(0 . 0) ^.^4[ e' d''!^\tweak extra-offset #'(0 . 0) ^.^5 \set stemRightBeamCount = #1 e' \set stemLeftBeamCount = #1 cis''^\tweak extra-offset #'(0 . 0) ^.^4 e' a'^\tweak extra-offset #'(0 . 0) ^.^3 e'] \stemDown \once \override Beam.positions = #'(-0.90 . 0.20) gis'^2[ a'^1 b' cis''] \stemDown \once \override Beam.positions = #'(0.20 . 0.20) b'-\tweak extra-offset #'(0.343 . 0.069) ^2[ cis'' d'' b'-\tweak extra-offset #'(0.149 . -1.24) ^1] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.76) (Y-offset . 121.62) (alignment-distances . (8.97))) \euterpes-bars "54.89 102.38" \euterpes-places "11.09 14.69 17.3 19.8 22.49 25.18 27.88 30.58 33.17 36.87 39.57 42.07 44.67 47.37 50.06 52.66 | 56.75 60.46 63.15 66.05 68.85 71.74 74.34 77.24 80.04 82.74 85.6 88.43 91.42 94.22 97.12 99.82" \stemDown \shape #'(((0.57 . 0.31) (-0.79 . 1.90) (0.49 . 2.71) (-0.03 . -0.88)) ((-0.42 . 1.71) (-1.01 . 1.98) (-6.39 . 3.76) (-0.14 . 0.16))) Slur cis''16^2)^(-\tweak extra-offset #'(-0.38 . -0.07) \f[ bis'-\tweak extra-offset #'(0.069 . -1.373) ^1 cis''-\tweak extra-offset #'(0.206 . -1.236) ^2 bis'^1] \stemDown \once \override Beam.positions = #'(0.20 . 0.10) cis''[ bis' cis'' bis'] \stemDown \once \override Hairpin.shorten-pair = #'(0.2 . 1.4) cis''^2-\tweak extra-offset #'(0 . -0.75) \<[ dis''! e'' dis''-\tweak extra-offset #'(0.206 . -1.167) ^3\!] \stemDown \once \override Hairpin.shorten-pair = #'(0.4 . 1.3) \once \override Hairpin.height = #0.55 fis''^5-\tweak extra-offset #'(0 . -0.75) \>[ e''-\tweak extra-offset #'(0.137 . -0.755) ^4 dis''-\tweak extra-offset #'(0.137 . -1.304) ^3 cis''^2\!] |
          \stemDown b'16^1[ ais'^2 b'^1 ais'^2] \stemDown b'[ ais' b' ais'] \stemDown \once \override Hairpin.shorten-pair = #'(0.2 . 1.8) \once \override Hairpin.height = #0.55 b'^1-\tweak extra-offset #'(0 . -0.8) \<[ dis''-\tweak extra-offset #'(0 . -1.236) ^4 e''-\tweak extra-offset #'(0.108 . -0.862) ^5 dis''-\tweak extra-offset #'(0 . -1.098) ^4\!] \stemDown \once \override Hairpin.shorten-pair = #'(0.4 . 1.2) \once \override Hairpin.height = #0.55 e''-\tweak extra-offset #'(0 . -0.57) \>[ dis'' cis'' b'^2\!] |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 0.72) (alignment-distances . (9.36))) \euterpes-bars "40.56 71.69 102.38" \euterpes-places "10.56 12.36 14.36 16.16 18.14 20.03 21.83 23.63 25.62 27.52 29.3 31.3 33.29 35.19 36.89 38.68 | 42.36 44.35 46.15 47.95 49.82 51.73 53.52 55.41 57.61 59.5 61.29 62.99 64.88 66.58 68.37 70.16 | 73.95 75.75 77.54 79.23 81.03 82.92 84.81 86.51 88.3 90.2 91.99 93.88 95.68 97.47 99.17 101" \stemDown a'16-\tweak extra-offset #'(0 . -0.618) ^1[ b'-\tweak extra-offset #'(0.137 . -0.412) ^2 a'-\tweak extra-offset #'(0 . -0.892) ^1 b'-\tweak extra-offset #'(0.069 . -0.481) ^2] \stemDown a'[ b' a' b'] \stemDown a'-\tweak extra-offset #'(0.069 . -1.167) ^1[ gis'^3 a'-\tweak extra-offset #'(0.069 . -1.167) ^4 gis'^3] \stemDown a'-\tweak extra-offset #'(-0.069 . -1.098) ^4[ gis' a' gis'] |
          \voiceOne \stemDown fis'16^2[ gis'-\tweak extra-offset #'(0 . -1.304) ^4 fis'^3 gis'-\tweak extra-offset #'(0.069 . -1.03) ^4] \stemDown fis'^3[ gis' fis' gis'] \stemUp \shape #'(((-0.16 . 0.15) (0.07 . 1.39) (0.59 . 0.60) (0.24 . -0.87)) ((-0.34 . -1.24) (-3.50 . -0.47) (4.15 . 0.57) (0.77 . -1.38)) ((0.18 . 0.57) (-1.48 . 0.92) (2.52 . 2.58) (-0.19 . -1.43))) Slur fis'-\tweak extra-offset #'(0 . -2) ^3^\tweak extra-offset #'(0.4 . 0.85) ^>)^([ gis'-\tweak extra-offset #'(0.343 . -0.755) ^4 fis' gis'] \stemUp \once \override Beam.positions = #'(5.19 . 5.39) fis'[ gis' fis' gis'] |
          \voiceOne \stemUp fis'16^3[ gis' fis' gis'] \stemUp \once \override Beam.positions = #'(5.39 . 5.39) fis'[ gis' fis' gis'] \stemUp \once \override Beam.positions = #'(5.39 . 5.39) fis'^\tweak extra-offset #'(0.31 . -0.1) ^>[ gis' fis' gis'] \stemUp \once \override Beam.positions = #'(5.39 . 5.29) fis'[ gis' fis' gis'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 24.46) (alignment-distances . (9.14))) \euterpes-bars "56.06 102.38" \euterpes-places "10.59 13.58 16.47 19.37 22.36 25.05 28.05 31.04 33.93 36.63 39.72 42.51 45.2 47.89 50.68 53.28 | 58.56 61.27 64.15 66.85 69.74 72.44 75.24 78.12 80.72 83.71 86.3 89 91.89 94.48 97.38 100.2" \voiceOne \stemUp fis'16[ gis' fis' gis'] \stemUp fis'[ gis' fis' gis'] \stemUp fis'-\tweak extra-offset #'(-0.206 . -4.05) ^2-\tweak extra-offset #'(-0.206 . -4.05) ^3^\tweak extra-offset #'(1.1 . -0.1) ^>[ gis' fis' gis'] \stemUp \once \override Beam.positions = #'(5.19 . 4.99) fis'[ gis' fis' gis'] |
          \voiceTwo \voiceOne \stemUp fis'16[ gis' fis' gis'] \stemUp fis'[ gis' fis' gis'] \stemUp fis'^>[ gis' fis' gis'] \stemUp fis'[ gis' fis'-\tweak extra-offset #'(0.549 . -0.755) ^2 gis'] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 48.97) (alignment-distances . (9.42))) \euterpes-bars "39.94 70.79 102.38" \euterpes-places "10.47 12.56 14.36 16.13 17.8 19.51 22.19 23.98 25.76 27.65 29.43 31.22 33.01 34.7 36.59 38.18 | 41.66 43.56 45.36 47.06 48.84 50.55 53.35 55.05 56.85 58.55 60.35 62.35 64.04 65.85 67.65 69.55 | 72.64 74.45 77.07 78.87 80.77 82.5 84.31 86.03 87.85 89.65 91.46 93.19 95 96.82 98.62 100.4" \voiceOne \stemUp fis'16-\tweak extra-offset #'(0.137 . -1.304) ^2[ gis'-\tweak extra-offset #'(0.275 . -1.167) ^3 fis' gis'] \stemUp \once \override Beam.positions = #'(6.10 . 6.20) fis'-\tweak extra-offset #'(0.069 . -1.098) ^2[ b'-\tweak extra-offset #'(0.206 . -0.961) ^5 ais'-\tweak extra-offset #'(0.206 . -0.961) ^4 gis'-\tweak extra-offset #'(0.206 . -0.961) ^3] \stemUp fis'-\tweak extra-offset #'(0.412 . 0) ^2[ gis' fis' gis'] \stemUp fis'-\tweak extra-offset #'(0 . -2.4) ^1-\tweak extra-offset #'(0 . -2.76) ^2^\tweak extra-offset #'(-0.2 . 1.7) ^>[ gis' fis' gis'] |
          \voiceTwo \voiceOne \stemUp fis'16-\tweak extra-offset #'(-0.343 . -1.922) ^1-\tweak extra-offset #'(-0.343 . -1.922) ^2[ gis' fis' gis'] \stemUp \once \override Beam.positions = #'(6.20 . 6.20) fis'[ b' ais' gis'] \stemUp fis'[ gis' fis' gis'] \stemUp fis'^\tweak extra-offset #'(0.86 . -0.24) ^>[ gis' fis' gis'] |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-2.90 . -1.20) <b fis'>16^1^2)[ \shape #'(((0.82 . 0.60) (1.67 . 1.36) (-1.03 . 1.51) (-0.03 . 0.27)) ((-0.08 . 2.21) (0.86 . 2.63) (-2.83 . 2.33) (-0.09 . -1.24))) Slur b'^5^( ais'^4 b'-\tweak extra-offset #'(0.137 . -1.167) ^5] \stemDown ais'_\tweak extra-offset #'(1.78 . -0.65) _\markup{\italic"dim."}[ b' ais' b'] \stemDown \once \override Beam.positions = #'(0.10 . 0.20) ais'[ b' ais' b'] \stemDown \once \override Beam.positions = #'(0.30 . 0.10) ais'[ b' ais' b'] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 74.22) (alignment-distances . (8.54))) \euterpes-bars "40.79 71.18 102.38" \euterpes-places "10.98 12.97 14.86 16.56 18.45 20.35 22.14 24.03 25.93 27.62 29.62 31.31 33.3 35.1 36.99 38.6 | 42.27 44.27 46.06 47.76 49.65 51.45 53.34 55.24 57.13 58.92 60.72 62.61 64.41 66.39 68.18 69.98 | 72.78 75.66 77.45 79.25 80.94 82.94 84.73 86.53 88.27 90.02 91.81 93.5 95.3 97.19 98.99 100.9" \oneVoice \stemDown \once \override Beam.positions = #'(0.20 . 0.20) a'!16^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.31 . -0.82) ^>-\tweak extra-offset #'(0 . -1.167) ^4[ b' a' b'] \stemDown \once \override Beam.positions = #'(0.20 . 0.10) a'[ b' a' b'] \stemDown fis'^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.27 . 1) ^>-\tweak extra-offset #'(0 . -0.618) ^2[ b' fis' b'] \stemDown fis'[ b' fis' b'] |
          \stemDown \shape #'(((1.13 . 1.00) (0.77 . 1.87) (1.86 . 2.63) (0.44 . 0.93)) ((-0.22 . 0.93) (-3.15 . 1.62) (2.96 . 3.71) (0.24 . -0.60)) ((-0.10 . 0.90) (2.68 . 3.80) (0.13 . 4.78) (-0.06 . -0.46))) Slur e'16-\tweak extra-offset #'(0.206 . 0.686) ^1)^(-\tweak extra-offset #'(0.27 . -0.31) \p[ dis'-\tweak extra-offset #'(0.069 . -1.098) ^2 e'-\tweak extra-offset #'(0.069 . -1.03) ^1 dis'-\tweak extra-offset #'(0 . -1.51) ^2] \stemDown e'[ dis' e' dis'] \stemDown e'[ dis' e' dis'] \stemDown \once \override Beam.positions = #'(-2.00 . -2.01) e'[ dis' e'^1 fis'^2] |
          \voiceOne \oneVoice \stemDown gis'16-\tweak extra-offset #'(0 . -1.167) ^3[ fisis'^2 gis'-\tweak extra-offset #'(-0.069 . -1.304) ^3 fisis'^2] \stemDown gis'[ fisis' gis' fisis'] \stemDown gis'[ fisis' gis' fisis'] \stemDown gis'[ fisis' a'-\tweak extra-offset #'(-0.069 . -0.343) ^4 gis'-\tweak extra-offset #'(-0.069 . -0.686) ^3] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 96.05) (alignment-distances . (8.21))) \euterpes-bars "40.73 71.06 102.38" \euterpes-places "10.7 13.36 15.25 16.95 18.74 20.63 22.63 24.22 25.91 27.81 29.6 31.39 33.29 34.98 36.87 38.66 | 42.25 43.95 45.94 47.73 49.42 51.22 53.1 54.7 56.59 58.48 60.18 61.98 63.77 65.66 67.26 69.24 | 72.81 74.61 77.12 78.93 80.73 82.62 84.5 86.3 88.1 89.91 91.71 93.51 95.31 97.1 99 100.8" \stemDown fis'!16-\tweak extra-offset #'(0.069 . -1.304) ^2[ eis'^1 fis'^2 eis'^1] \stemDown fis'[ eis' fis' eis'] \stemDown fis'[ eis' fis' eis'] \stemDown \once \override Beam.positions = #'(-1.80 . -1.81) fis'[ eis' fis' gis'^3] |
          \stemDown a'16^4[ gis'^3 a'^4 gis'^3] \stemDown a'[ gis' a' gis'] \stemDown a'[ gis' a' gis'] \stemDown \once \override Beam.positions = #'(-0.90 . -0.90) a'[ gis' b'-\tweak extra-offset #'(0 . -1.167) ^5 a'^4] |
          \stemDown \once \override Beam.positions = #'(-1.00 . -0.01) gis'16^3_\tweak extra-offset #'(-0.1 . -0.72) _\markup{\italic"cresc."}[ b'-\tweak extra-offset #'(-0.069 . -1.304) ^5 ais'^4 b'-\tweak extra-offset #'(0 . -1.167) ^5] \stemDown ais'^4[ b' ais' b'] \stemDown ais'[ b' ais' b'] \stemDown ais'[ b' ais' b'] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.75) (Y-offset . 117.78) (alignment-distances . (9.22))) \euterpes-bars "43.49 76.39 100.9" \euterpes-places "10.64 13.44 15.53 17.42 19.41 21.6 23.49 25.48 27.17 29.46 31.35 33.34 35.23 37.23 39.22 41.51 | 45.17 47.17 49.16 51.05 53.04 55.13 57.22 59.01 60.7 62.89 64.88 66.77 68.66 70.55 72.45 74.34 | 78.24 79.98 81.9 83.81 85.9 87.73 89.83 91.57 93.65 96.33 99.1" \oneVoice \stemDown \once \override Beam.positions = #'(-0.80 . -0.81) fis'16^2[ a'!-\tweak extra-offset #'(0 . -0.961) ^4 gis'^3 a'-\tweak extra-offset #'(0.069 . -1.236) ^4] \stemDown gis'[ a' gis' a'] \stemDown gis'[ a' gis' a'] \stemDown gis'[ a' gis' a'] |
          \oneVoice \once \override Staff.OttavaBracket.shorten-pair = #'(-1.60 . -1.11) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.85) \once \alterBroken extra-offset #'((0 . -1.47)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown gis'16-\tweak extra-offset #'(0.275 . -0.412) ^3-\tweak extra-offset #'(-0.31 . 0.51) \f[ a'-\tweak extra-offset #'(0.069 . -0.343) ^1 b' cis''] \stemDown \once \override Beam.positions = #'(-2.11 . -1.20) dis''[ e''^1 fis'' gis''] \stemDown \once \override Beam.positions = #'(-1.01 . -1.00) a''^4[ gis'' fis'' gis''] \stemDown a''^1[ b'' cis''' dis'''] |
          \stemDown e'''16-\tweak extra-offset #'(-0.069 . -0.686) ^5-\tweak extra-offset #'(-0.27 . 0.41) \sf[ dis''' e''' dis'''] \stemDown \once \override Beam.positions = #'(-0.90 . -0.90) e'''-\tweak extra-offset #'(0 . -0.804) ^5[ b''^3 gis''^2 b''^3] \stemDown e''8^\tweak extra-offset #'(0 . 0) ^.^1) \ottava #0 r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { \grace s16 s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { \grace s16 s1 |
          s1 |
          \voiceTwo e'1-\tweak extra-offset #'(0.137 . 2.265) _1-\tweak extra-offset #'(0.51 . 1.75) \fp |
          s1 |
          s1 |
          s1 |
          s1 |
          \voiceTwo s2 \shape #'((-0.40 . 0.79) (1.61 . -0.01) (-0.76 . 1.13) (-0.47 . 0.27)) Slur dis'2-\tweak extra-offset #'(-0.069 . 1.098) _1_( |
          \voiceTwo cis'2_1) \shape #'(((-0.33 . 1.14) (-1.61 . 0.88) (0.22 . 1.36) (-0.64 . 0.41)) ((-0.34 . -0.29) (-0.35 . -0.10) (-0.72 . -0.15) (-0.72 . -0.29))) Slur cis'2_( |
          \voiceTwo b2) \shape #'((1.54 . 0.86) (-0.75 . 1.99) (-4.87 . -0.21) (-0.49 . 0.27)) Slur dis'2_( |
          \voiceOne \voiceTwo cis'2) \shape #'(((-0.42 . 0.94) (0.30 . 0.92) (0.87 . 1.34) (0.03 . 0.43)) ((-0.22 . -0.09) (-0.26 . 0.12) (-0.57 . -0.02) (-0.48 . -0.09))) Slur cis'2_( |
          \voiceTwo b4-\tweak extra-offset #'(0.137 . 0.343) _1) g\rest g\rest cis'_( |
          \voiceOne \voiceTwo b4) g\rest g\rest \shape #'((0.41 . 0.02) (0.84 . -0.31) (0.35 . 0.55) (-0.69 . 0.41)) Slur cis'_( |
          \voiceTwo \once \override NoteHead.transparent = ##t \once \override Stem.transparent = ##t  b4) s2. |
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
          \clef bass \key e \major \repeat volta 2 { \grace s16 \clef treble \voiceOne d'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.61) ^. <gis b>2 |
          \voiceOne d'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.74) ^. <gis b>2 |
          \voiceOne d'4\rest \stemUp <a b>4^\tweak extra-offset #'(0 . -0.58) ^. <a b>2 |
          \voiceOne d'4\rest \stemUp <fis b>4^\tweak extra-offset #'(-0.53 . -0.7) ^. <fis b>2 |
          \voiceOne d'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.79) ^. <gis b>2 |
          \voiceOne d'4\rest \stemUp <fis b>4^\tweak extra-offset #'(-0.53 . -0.7) ^. <fis b>2 \clef bass |
          \voiceOne c4\rest \stemUp <cis e>4^\tweak extra-offset #'(-0.53 . -0.92) ^. <cis e>^\tweak extra-offset #'(-0.53 . -1.01) ^. <cis e>^\tweak extra-offset #'(-0.53 . -1.01) ^. |
          \oneVoice \stemDown <b, dis>4^\tweak extra-offset #'(0 . 0) ^. r r2 |
          } \repeat volta 2 { \voiceOne \grace s16 \clef treble \voiceOne \stemUp \shape #'((1.22 . 0.03) (-0.11 . -0.70) (0.43 . 1.14) (0.27 . -1.25)) Slur dis'16-\tweak extra-offset #'(-0.211 . -2.684) ^2^([ e'-\tweak extra-offset #'(0 . 3.021) _1 dis' e'] \stemUp dis'[ e' dis' e'] \stemUp dis'[ e' dis' e'] \stemUp dis'[ e' dis' e'] |
          \oneVoice \stemDown <b fis'>8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.062 . 0.68) _2-\tweak extra-offset #'(-0.062 . 0.68) _5) r <b e'>8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.082 . 0.535) _1-\tweak extra-offset #'(-0.082 . 0.535) _4 r <b dis'>8^\tweak extra-offset #'(0 . 0) ^. r r4 |
          \voiceOne \stemUp \once \override Beam.positions = #'(2.61 . 2.61) \shape #'((-0.47 . 0.29) (18.72 . 0.68) (-3.06 . 0.25) (-1.59 . -1.69)) Slur gis16-\tweak extra-offset #'(-0.157 . -4.657) ^2^\tweak extra-offset #'(0.22 . -0.6) ^>^([ a-\tweak extra-offset #'(0.137 . 1.098) _1 gis a] \stemUp \once \override Beam.positions = #'(2.51 . 2.51) gis[ a gis a] \stemUp \once \override Beam.positions = #'(2.61 . 2.51) gis[ a gis a] \stemUp \once \override Beam.positions = #'(2.61 . 2.61) gis[ a gis a] |
          \oneVoice \stemUp <e gis>8_\tweak extra-offset #'(0 . -0.47) _.) r <e a>8_\tweak extra-offset #'(0 . -0.54) _. r <e b>8_\tweak extra-offset #'(0 . -0.33) _. r r4 |
          \stemUp \once \override Beam.positions = #'(2.61 . 2.61) \shape #'((0.56 . -0.25) (2.34 . -1.39) (-1.73 . -0.87) (-0.62 . -0.72)) Slur a16_1_([ gis-\tweak extra-offset #'(0.069 . 0.549) _2 a-\tweak extra-offset #'(0.275 . 1.098) _1 gis-\tweak extra-offset #'(0.206 . 1.236) _2] \stemUp a[ gis a gis] \stemUp a8_\tweak extra-offset #'(0 . -0.39) _.) r r4 |
          \stemUp \shape #'((0.25 . 0.76) (1.63 . -0.64) (0.34 . 0.36) (-0.40 . -0.04)) Slur gis16-\tweak extra-offset #'(-0.069 . 1.03) _2_([ fisis_1 gis_2 fisis_1] \stemUp \once \override Beam.positions = #'(1.80 . 1.90) gis[ fisis gis fisis] \stemUp gis8_\tweak extra-offset #'(0 . 0) _.) r r4 |
          \voiceOne \stemUp b2. \shape #'((0.00 . -0.82) (-0.68 . -1.19) (-2.80 . 0.74) (-1.11 . 0.69)) Slur b4^( |
          \oneVoice \stemUp <b, dis>4_3_5) b\rest \clef bass \voiceOne dis2 |
          \voiceOne e2 e |
          \voiceOne dis2 dis |
          \voiceOne e2 e |
          \oneVoice \stemDown <b, dis>4^\tweak extra-offset #'(0 . 0.5) ^. r r \shape #'((0.50 . 0.01) (1.16 . 0.07) (-0.91 . 0.25) (0.30 . -0.39)) Slur <fis, ais, e>^( |
          \oneVoice \stemDown <b, dis>4^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.206 . 1.098) _1-\tweak extra-offset #'(-0.206 . 1.098) _2) r r \shape #'((0.44 . 0.21) (1.94 . 0.70) (0.47 . -0.34) (0.02 . -0.26)) Slur <fis, ais, e>^( |
          \oneVoice \stemDown <b, dis>4^\tweak extra-offset #'(0 . 0) ^.) r r2 \clef treble |
          \oneVoice R1 |
          \voiceOne f'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.74) ^. <gis b>2 |
          \voiceOne f'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.69) ^. <gis b>2 |
          \voiceOne f'4\rest \stemUp <a b>4^\tweak extra-offset #'(0 . -0.66) ^. <a b>2 |
          \voiceOne f'4\rest \stemUp <fis b>4^\tweak extra-offset #'(-0.53 . -0.42) ^. <fis b>2 |
          \voiceOne f'4\rest \stemUp <gis b>4^\tweak extra-offset #'(-0.53 . -0.19) ^. <gis b>2 |
          \voiceOne c'4\rest \stemUp <cis fis>4^\tweak extra-offset #'(-0.53 . 0.06) ^. <cis fis>2 \clef bass |
          \voiceOne \stemUp a,4\rest <e, gis,> a,\rest \shape #'((0.38 . -2.57) (1.21 . -2.07) (-1.78 . -1.82) (-0.37 . -1.96)) Slur <fis, a,>^( |
          \voiceOne \stemUp gis,4^\tweak extra-offset #'(-0.53 . -0.7) ^.) \oneVoice r r2 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 \voiceTwo e1 |
          \voiceTwo e1 |
          \voiceTwo dis1 |
          \voiceTwo dis1 |
          \voiceTwo e1 |
          \voiceTwo dis1 |
          \voiceTwo fis,1 |
          s1 |
          } \repeat volta 2 { \grace s16 \voiceTwo b1-\tweak extra-offset #'(0.069 . 0.961) _4 |
          \oneVoice s1 |
          \voiceTwo e1_4 |
          s1 |
          s1 |
          s1 |
          \voiceTwo \stemDown \shape #'((0.40 . 1.30) (0.22 . 1.38) (-3.77 . -0.19) (-0.75 . 0.93)) Slur fis4-\tweak extra-offset #'(-0.069 . -1.304) _1_3_( dis e) \shape #'((-0.21 . -0.14) (0.60 . 0.53) (-2.94 . -0.41) (-0.67 . -0.04)) Slur e-\tweak extra-offset #'(0 . -0.618) _1-\tweak extra-offset #'(0 . -0.618) _2_( |
          \voiceTwo \once \override NoteHead.transparent = ##t \once \override Stem.transparent = ##t  b,4) s4 \stemDown \shape #'(((-0.12 . 1.61) (6.66 . -2.04) (1.59 . 1.03) (-0.34 . 0.76)) ((-0.1 . 0.1) (4.87 . -0.65) (-2.02 . -1.61) (0.40 . -2.11))) Slur b,4-\tweak extra-offset #'(-0.275 . 0.961) _1-\tweak extra-offset #'(-0.275 . 0.961) _2_( fis, |
          \voiceTwo \stemDown ais,4_3 fis, ais, fis, |
          \voiceTwo \stemDown b,4 fis,) \shape #'(((0.63 . 2.03) (-1.71 . -0.78) (2.50 . 0.07) (-0.17 . 0.87)) ((0.80 . 0.13) (0.52 . 0.41) (-0.08 . 0.50) (-0.32 . 0.41))) Slur b,_( fis, |
          \voiceTwo \stemDown ais,4 fis, ais, fis, |
          \voiceTwo \once \override NoteHead.transparent = ##t \once \override Stem.transparent = ##t  b,4) s2. |
          s1 |
          s1 |
          s1 |
          \voiceTwo e1 |
          \voiceTwo e1 |
          \voiceTwo dis1 |
          \voiceTwo dis1 |
          \voiceTwo e1 |
          \voiceTwo a,1 |
          \voiceTwo \stemDown b,,2 b,, |
          \voiceTwo \stemDown e,4 s2. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
