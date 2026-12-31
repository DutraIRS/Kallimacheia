\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 25, pages 46 and 47 of the print.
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

#(set-global-staff-size 21.6)

\paper {
  first-page-number = 46
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #1.53 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-1.29 } } % printed page number
  evenHeaderMarkup = \markup \lower #-0.32 \fill-line { \concat { \hspace #-1.50 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #1.44 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #1.88 \fill-line { \concat { \hspace #-3.64 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 2.31\mm
  bottom-margin = 16.48\mm
  left-margin = 17.48\mm
  right-margin = 13.33\mm
  indent = 16.76\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "25." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.extra-offset = #'(-0.45 . 0.07) \tempo \markup \concat { \bold "Allegro en galop." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 138.)" } } \once \override Score.TimeSignature.space-alist.first-note = #'(fixed-space . 6) \autoBreaksOff \repeat volta 2 { \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-2.00 . -0.67) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.95) \once \alterBroken extra-offset #'((0 . -1.14)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . -0.01) (alignment-distances . (8.37))) \euterpes-bars "52.66 93.3" \euterpes-places "13.33 15.76 18.19 20.63 23.06 25.58 27.92 30.36 32.97 35.41 37.84 40.28 42.8 45.22 47.66 50 | 54.6 57.51 59.73 62.12 64.41 66.83 69.33 71.94 74.24 76.86 79.15 81.86 84.15 86.47 88.97 91.39" \oneVoice \stemDown \once \override Beam.positions = #'(-2.20 . -3.50) \shape #'(((-0.37 . 0.63) (-2.93 . 4.55) (2.23 . 0.22) (-0.91 . 0.36)) ((0.05 . -0.44) (0.47 . -0.25) (-0.07 . -0.40) (-0.17 . -0.04))) Slur a''16^\tweak extra-offset #'(0.48 . -0.65) ^>-\tweak extra-offset #'(0.069 . -0.892) ^5^(-\tweak extra-offset #'(-1.58 . 0.14) \mf[ fis''^4 d''^2 a'-\tweak extra-offset #'(0.069 . -1.098) ^1] \stemDown \once \override Beam.positions = #'(-3.20 . -4.20) fis''^\tweak extra-offset #'(0.48 . 0.03) ^>-\tweak extra-offset #'(0.069 . -1.304) ^4[ d''^2 a'-\tweak extra-offset #'(0.069 . -1.03) ^1 fis'-\tweak extra-offset #'(0.137 . -2.059) ^2] \ottava #0 \stemDown d''^\tweak extra-offset #'(0.48 . -0.65) ^>-\tweak extra-offset #'(0.481 . -0.961) ^5[ a'^3 fis' d'] \stemDown \once \override Beam.positions = #'(-2.00 . -3.40) a'^\tweak extra-offset #'(0.45 . 0.17) ^>-\tweak extra-offset #'(0.137 . -1.442) ^5[ fis'^4 d' a] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-3.70 . -3.60) fis'16^\tweak extra-offset #'(0 . 0) ^.^4[ a d'^\tweak extra-offset #'(0 . 0) ^.^2 a] \stemDown \once \override Beam.positions = #'(-3.80 . -3.70) e'^\tweak extra-offset #'(0 . 0) ^.^4[ a cis'^\tweak extra-offset #'(0 . 0) ^.^2 a] \stemDown \once \override Beam.positions = #'(-3.71 . -3.61) d'^2[ fis'^4 a-\tweak extra-offset #'(0.137 . -1.03) ^1 d'^2] \stemDown \once \override Beam.positions = #'(-1.11 . 0.20) \once \override Hairpin.height = #0.55 \once \override Hairpin.shorten-pair = #'(0.0 . -0.4) fis'^4-\tweak extra-offset #'(-0.01 . -0.93) \<[ a'^1 d'' fis''\!] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . 25.37) (alignment-distances . (8.66))) \euterpes-bars "39.75 68.78 102.2" \euterpes-places "9.685 11.65 13.52 15.3 17.27 19.14 20.92 22.8 24.67 26.54 28.41 30.29 32.25 34.12 35.99 37.96 | 41.6 43.49 45.37 47.26 49.05 51.03 53 54.8 56.59 58.48 60.36 62.25 64.13 66.92 | 73.47 75.33 77.09 78.85 80.52 82.19 84.04 85.89 87.92 89.77 91.62 93.38 95.06 96.82 98.58 100.4" \oneVoice \once \override Staff.OttavaBracket.shorten-pair = #'(-2.30 . -0.34) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.04) \once \alterBroken extra-offset #'((0 . -0.97)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown \shape #'((1.09 . 0.40) (0.23 . 3.26) (1.01 . 1.34) (-1.50 . 0.95)) Slur a''16^>_\tweak extra-offset #'(0.53 . 4.3) _.)^(-\tweak extra-offset #'(-1.1 . -1.2) \f[ fis'' d'' a'] \stemDown \once \override Beam.positions = #'(-2.80 . -4.30) fis''^\tweak extra-offset #'(0.41 . 0.1) ^>-\tweak extra-offset #'(0.137 . -1.236) ^4[ d'' a' fis'] \ottava #0 \stemDown \once \override Beam.positions = #'(-0.81 . -2.20) d''^\tweak extra-offset #'(0.55 . -0.17) ^>[ a' fis' d'] \stemDown \once \override Beam.positions = #'(-2.00 . -3.50) a'^\tweak extra-offset #'(0.48 . 0.31) ^>[ fis' d' a] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-3.80 . -3.80) fis'16^\tweak extra-offset #'(0 . 0) ^.^4[ a d'^\tweak extra-offset #'(0 . 0) ^. a] \stemDown \once \override Beam.positions = #'(-3.60 . -3.70) e'^\tweak extra-offset #'(0 . 0) ^.^4[ a cis'^\tweak extra-offset #'(0 . 0) ^. a] \stemDown \once \override Beam.positions = #'(-3.70 . -3.60) d'^3[ a fis' a] \stemDown d'8^\tweak extra-offset #'(0 . 0) ^.) r |
          } \oneVoice \repeat volta 2 { \stemUp \once \override Beam.positions = #'(2.60 . 3.90) \shape #'((0.86 . 1.38) (4.11 . 2.38) (-0.36 . 0.15) (-0.35 . 0.23)) Slur cis16-\tweak extra-offset #'(0 . -0.481) ^2^(_\tweak extra-offset #'(0.34 . -0.51) _>-\tweak extra-offset #'(-1.65 . 1.48) \f[ e-\tweak extra-offset #'(0.069 . -0.412) ^1 a-\tweak extra-offset #'(0.137 . -0.686) ^2 cis'^4] \stemUp \once \override Beam.positions = #'(3.31 . 4.40) e-\tweak extra-offset #'(0.206 . -1.167) ^1_\tweak extra-offset #'(0.69 . -0.45) _>[ a cis' e'-\tweak extra-offset #'(0.206 . -0.481) ^5] \stemDown \once \override Beam.positions = #'(-3.51 . -2.30) a^\tweak extra-offset #'(0.48 . -1.89) ^>-\tweak extra-offset #'(0.206 . -1.442) ^1[ cis'^2 e'^3 a'^5] \stemDown \once \override Beam.positions = #'(-2.81 . -1.70) cis'^\tweak extra-offset #'(0.15 . -0.81) ^>-\tweak extra-offset #'(0.144 . -1.145) ^2[ e'^1 a' cis'')] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . 48.11) (alignment-distances . (8.60))) \euterpes-bars "54.65 102.1" \euterpes-places "10.85 14.05 16.71 19.1 21.68 24.34 27 30.38 33.03 35.79 38.81 41.48 44.13 46.71 49.37 51.94 | 57.5 60.24 62.95 65.65 68.44 71.12 74.62 77.23 79.92 82.72 85.52 88.5 91.3 94.1 96.8 99.59" \oneVoice \stemDown \once \override Beam.positions = #'(-1.80 . -0.30) \shape #'((0.37 . 1.30) (5.39 . 3.58) (-2.49 . 1.67) (-0.62 . 1.11)) Slur e'16^>-\tweak extra-offset #'(-0.069 . -0.961) ^1^([ gis'^2 b'^3 e''-\tweak extra-offset #'(0.137 . -0.549) ^5] \stemDown \once \override Beam.positions = #'(-0.80 . 0.29) gis'^\tweak extra-offset #'(0.41 . 0.38) ^>^2[ b'^1 e''-\tweak extra-offset #'(0 . 0.343) ^2 gis''-\tweak extra-offset #'(0.137 . -0.481) ^4] \once \override Staff.OttavaBracket.shorten-pair = #'(-1.40 . -1.13) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.34) \once \alterBroken extra-offset #'((0 . -1.34) (-0.65 . -0.91) (-0.34 . -1.04)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown \once \override Beam.positions = #'(-2.91 . -1.80) b'^>-\tweak extra-offset #'(0 . -0.343) ^1[ e'' gis'' b''] \stemDown \once \override Beam.positions = #'(-1.80 . -0.80) e''^\tweak extra-offset #'(0.24 . 0.31) ^>^1[ gis'' b'' e''')] |
          \oneVoice \stemDown \once \override Beam.positions = #'(0.20 . -0.00) \shape #'(((0.60 . -0.23) (-2.28 . -0.34) (-5.20 . 4.44) (-0.10 . 2.55)) ((0.06 . 1.00) (0.44 . 1.03) (-0.23 . 0.93) (-0.25 . 1.26))) Slur d'''16^\tweak extra-offset #'(0.31 . -0.45) ^>-\tweak extra-offset #'(0 . -0.686) ^4^([ e''' d''' cis'''] \stemDown \once \override Beam.positions = #'(0.20 . -1.11) b''[ a'' gis''^4 fis''] \stemDown e''[ fis'' e'' fis''] \stemDown \once \override Beam.positions = #'(-1.70 . -3.10) e''[ d'' cis''-\tweak extra-offset #'(0.206 . -0.549) ^3 b'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . 72.96) (alignment-distances . (8.84))) \euterpes-bars "53.77 102.1" \euterpes-places "9.866 12.66 15.46 18.16 21.55 24.05 26.75 29.45 32.24 34.84 37.64 40.33 42.93 45.63 48.33 50.92 | 56.42 59.27 62.14 64.99 68.04 70.89 73.76 76.61 79.65 82.69 85.55 88.32 91 93.78 96.63 99.5" \oneVoice \stemUp \once \override Beam.positions = #'(3.30 . 3.30) \shape #'(((1.33 . 1.40) (-1.29 . 3.20) (-2.58 . 3.46) (-0.03 . 0.71)) ((-0.49 . 1.77) (-4.01 . 1.85) (-4.27 . 2.24) (-0.90 . 0.43)) ((-0.03 . -0.01) (0.17 . -0.07) (-0.50 . -0.02) (-0.46 . 0.36))) Slur cis''16^\tweak extra-offset #'(0.38 . -0.58) ^>-\tweak extra-offset #'(0.137 . -0.944) ^4)^([ e'-\tweak extra-offset #'(0.069 . -0.892) ^1 a'-\tweak extra-offset #'(0.069 . -1.167) ^2 cis''^4] \stemDown \once \override Beam.positions = #'(-3.41 . -3.41) e''^\tweak extra-offset #'(0.48 . 0.03) ^>^5[ a'-\tweak extra-offset #'(0.275 . -1.098) ^1 cis''-\tweak extra-offset #'(0.137 . -0.343) ^2 e''^3] \stemDown \once \override Beam.positions = #'(-2.61 . -2.61) a''^\tweak extra-offset #'(0.41 . 0.1) ^>-\tweak extra-offset #'(0.206 . -0.961) ^5[ cis''^2 e''^1 a''^2] \stemDown \once \override Beam.positions = #'(-1.91 . -1.91) cis'''^\tweak extra-offset #'(0.51 . 0.1) ^>^4[ e'' a'' cis'''] |
          \voiceOne \oneVoice \stemDown a''16^>-\tweak extra-offset #'(0.137 . -0.892) ^2[ e'''^5 cis''' a''] \stemDown \once \override Beam.positions = #'(-1.91 . -2.01) e''^\tweak extra-offset #'(0.55 . 0.17) ^>[ cis'''-\tweak extra-offset #'(0.206 . -0.961) ^4 a''^2 e''^1] \stemDown cis''^\tweak extra-offset #'(0.55 . -0.24) ^>-\tweak extra-offset #'(0.206 . -0.618) ^2[ a''-\tweak extra-offset #'(0.343 . 0.069) ^5 e''^3 cis''-\tweak extra-offset #'(0.275 . -1.03) ^2] \stemDown a'^\tweak extra-offset #'(0.76 . -1.06) ^>-\tweak extra-offset #'(0.275 . -1.167) ^1[ e''^3 cis''-\tweak extra-offset #'(0.206 . -1.098) ^2 a'-\tweak extra-offset #'(-0.069 . -1.236) ^1] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . 97.25) (alignment-distances . (8.57))) \euterpes-bars "54.12 102.19" \euterpes-places "9.67 12.67 15.45 18.05 20.84 23.84 26.43 28.77 31.82 34.82 37.41 40.11 43 46 48.59 51.19 | 56.46 59.22 61.88 64.64 67.66 70.32 73.08 75.92 78.6 81.35 84.1 86.95 90.59 93.53 96.37 99.21" \oneVoice \stemDown fis''16^\tweak extra-offset #'(0.65 . -0.03) ^>-\tweak extra-offset #'(0.137 . -0.755) ^4[ a''-\tweak extra-offset #'(0.137 . -0.824) ^5 fis'' d''] \stemDown \once \override Beam.positions = #'(-3.30 . -3.30) a'^\tweak extra-offset #'(0.24 . -0.86) ^>-\tweak extra-offset #'(0.206 . -0.892) ^1[ fis''^4 d'' a'] \ottava #0 \stemDown fis'^\tweak extra-offset #'(0.51 . -0.1) ^>^2[ d''^5 a'_\tweak extra-offset #'(-0.58 . -0.89) _\markup{\italic"dim."} fis'] \stemDown d'^\tweak extra-offset #'(0.55 . -0.03) ^>^1[ a'^3 fis'^2 d'-\tweak extra-offset #'(0.137 . -0.412) ^1] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-2.61 . -2.51) cis'16^\tweak extra-offset #'(0.38 . -0.17) ^>-\tweak extra-offset #'(0.069 . -0.412) ^2[ e'^4 cis'-\tweak extra-offset #'(0.137 . -0.343) ^2 e'^1] \stemDown a'^\tweak extra-offset #'(0 . 0) ^.[ e' cis''^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -0.549) ^4 e'] \stemDown b'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0 . -1.098) ^3[ e' d''^\tweak extra-offset #'(0 . 0) ^.^5 e'] \stemDown gis'^\tweak extra-offset #'(0 . 0) ^.^2[ e' b'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.206 . -0.618) ^4 e'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.95) (Y-offset . 118.81) (alignment-distances . (10.07))) \euterpes-bars "39.79 71.94 102.19" \euterpes-places "9.878 11.71 13.65 15.48 17.32 18.99 20.82 22.66 24.68 26.52 28.36 30.19 32.13 33.96 35.89 37.73 | 42.12 44.11 45.91 48 49.69 51.59 53.29 55.18 56.87 58.88 60.77 62.57 64.47 66.36 68.06 70.05 | 73.55 75.34 77.04 78.83 80.43 82.33 84.02 85.72 87.51 89.51 91.31 93.1 94.69 96.88 98.59 100.3" \oneVoice \stemDown \once \override Beam.positions = #'(-1.90 . -1.91) \shape #'(((0.34 . -0.17) (-3.19 . 3.85) (1.96 . 1.80) (-1.57 . 0.87)) ((1.57 . 1.10) (0.21 . 3.84) (2.01 . 0.83) (-0.03 . -1.75)) ((0.69 . 0.90) (3.27 . 4.08) (-2.91 . 0.41) (0.39 . -2.77))) Slur a'16-\tweak extra-offset #'(0 . -0.412) ^3)^(-\tweak extra-offset #'(0.17 . -1.03) \p[ e'^1 a'^2 cis''-\tweak extra-offset #'(0 . -0.549) ^4] \stemDown \once \override Beam.positions = #'(-0.80 . -2.00) e''-\tweak extra-offset #'(0.275 . -0.424) ^5[ cis'' a' e'] \stemDown \once \override Beam.positions = #'(-2.51 . -1.80) cis'^2[ e'^1 a' cis''] \stemDown \once \override Beam.positions = #'(-0.90 . -2.00) e''[ cis'' a' e'] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-3.01 . -2.81) d'16^3[ e'^4 b-\tweak extra-offset #'(0.275 . -1.167) ^1 e'] \stemDown d'[ e' b e'] \stemDown d'[ e' b e'] \stemDown d'[ e' b e'] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-2.71 . -1.20) cis'16-\tweak extra-offset #'(0 . -0.481) ^2[ e'^1 a' cis''] \stemDown \once \override Beam.positions = #'(-0.90 . -2.10) e''[ cis'' a' e'] \stemDown \once \override Beam.positions = #'(-2.71 . -1.40) cis'[ e' a' cis''] \stemDown \once \override Beam.positions = #'(-0.80 . -2.00) e''[ cis'' a' e'] |
          \oneVoice \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 3.31) (alignment-distances . (9.58))) \euterpes-bars "54.92 102.19" \euterpes-places "10.99 13.69 16.48 19.17 21.87 24.36 27.16 29.86 32.65 35.45 38.04 40.64 43.64 46.53 49.23 51.92 | 57.42 60.21 63.01 65.7 68.5 71.4 73.99 76.79 79.48 82.47 85.27 88.16 90.66 93.66 96.56 99.25" \oneVoice \stemDown d'16-\tweak extra-offset #'(0.275 . -1.236) ^3[ e' b e'] \stemDown d'[ e' b e'] \stemDown d'[ e' b e'] \stemDown d'[ e' b e'] |
          \oneVoice \stemDown cis'16^2[ e'^1 a' cis''] \stemDown \once \override Beam.positions = #'(-0.30 . -2.00) e''_\tweak extra-offset #'(-0.31 . -1.34) _\markup{\italic"cresc."}[ cis'' a' e'] \stemDown \once \override Beam.positions = #'(-2.61 . -1.10) cis'[ e' a' cis''] \stemDown \once \override Beam.positions = #'(-0.20 . -1.90) e''[ cis'' a' e'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 26.44) (alignment-distances . (8.38))) \euterpes-bars "54.88 102.19" \euterpes-places "10.19 13.18 15.88 18.67 21.77 24.36 27.06 29.85 32.55 35.14 38.04 40.82 43.52 46.41 49.11 52.01 | 57.4 60.09 62.79 65.48 68.38 71.04 73.67 76.66 79.56 82.44 85.03 87.84 90.63 93.42 96.51 99.11" \oneVoice \stemDown fis'16-\tweak extra-offset #'(0.137 . -1.167) ^3[ d' e' fis'] \stemDown \once \override Beam.positions = #'(-1.00 . 0.20) g'!^1[ a' b' cis''] \stemDown \once \override Beam.positions = #'(-0.10 . 0.20) d''-\tweak extra-offset #'(0.137 . -0.961) ^1[ e'' fis'' e''] \once \override Staff.OttavaBracket.shorten-pair = #'(-1.60 . -0.87) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.02) \once \alterBroken extra-offset #'((0 . -2.00) (-0.51 . -1.70)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown \once \override Beam.positions = #'(-1.30 . -2.20) g''^4[ fis'' e'' d''] |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-2.01 . -3.50) \shape #'(((1.68 . 0.40) (2.33 . 0.51) (2.10 . 1.49) (0.04 . 1.01)) ((0.36 . -0.57) (-0.75 . 0.46) (-5.98 . 1.94) (-0.93 . 0.10))) Slur g''16^\tweak extra-offset #'(1 . -0.65) ^>-\tweak extra-offset #'(0.069 . -0.618) ^5)^(-\tweak extra-offset #'(-0.55 . -0.51) \f[ e''^3 cis''-\tweak extra-offset #'(0.206 . -0.755) ^2 a'-\tweak extra-offset #'(0.206 . -1.167) ^1] \stemDown g''[ e'' cis'' a'] \stemDown g''[ e'' cis'' a'] \stemDown g''[ e'' cis'' a'] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 49.23) (alignment-distances . (9.40))) \euterpes-bars "55 102.2" \euterpes-places "10.15 13.15 16.05 18.55 21.66 24.36 27.16 29.86 32.66 35.27 38.08 40.78 43.58 46.57 49.37 51.97 | 57.46 60.27 62.96 65.65 68.44 71.24 73.83 76.82 79.61 82.5 85.19 88 90.79 93.58 96.57 99.16" \oneVoice \stemDown g''16[ e'' cis'' a'] \stemDown \once \override Beam.positions = #'(-3.41 . -3.51) e''_\markup{\italic"dim."}[ a' cis'' e''^3] \stemDown \once \override Beam.positions = #'(-3.51 . -3.51) fis''^\tweak extra-offset #'(0 . 0) ^.^4[ a'-\tweak extra-offset #'(0.343 . -1.098) ^1 d''^2 fis''^4] \stemDown \once \override Beam.positions = #'(-3.61 . -3.61) g''^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . -1.442) ^5[ a'-\tweak extra-offset #'(0.069 . -1.236) ^1 e''^2 g''^4] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-1.90 . -3.50) \shape #'(((0.39 . -0.90) (1.56 . 3.47) (-2.60 . 3.72) (-0.10 . 0.53)) ((0.03 . 1.30) (-0.98 . 2.49) (1.99 . 0.36) (-0.40 . 0.08))) Slur a''16^\tweak extra-offset #'(0.31 . -0.93) ^>-\tweak extra-offset #'(0.137 . -1.236) ^5)^(-\tweak extra-offset #'(-0.17 . -1.48) \p[ fis''^4 d'' a'] \stemDown \once \override Beam.positions = #'(-2.90 . -4.30) fis''^\tweak extra-offset #'(0.34 . 0.1) ^>-\tweak extra-offset #'(-0.069 . 0.343) ^4[ d'' a' fis'-\tweak extra-offset #'(-0.069 . -1.991) ^2] \ottava #0 \stemDown \once \override Beam.positions = #'(-0.91 . -2.20) d''^\tweak extra-offset #'(0.41 . -0.58) ^>-\tweak extra-offset #'(0.137 . -0.824) ^5[ a' fis' d'] \stemDown \once \override Beam.positions = #'(-2.00 . -3.40) a'^\tweak extra-offset #'(0.55 . 0.24) ^>^5[ fis' d' a] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 73.56) (alignment-distances . (8.93))) \euterpes-bars "55.02 102.19" \euterpes-places "10.39 13.29 16.19 18.78 21.98 24.58 27.18 29.97 32.78 35.67 38.07 40.86 43.76 46.66 49.36 52.05 | 57.46 60.35 63.05 65.74 68.54 71.34 74.03 76.83 79.73 82.43 85.14 87.93 90.91 93.63 96.53 99.22" \oneVoice \stemDown fis'16^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . -0.549) ^4[ a-\tweak extra-offset #'(0.069 . -1.236) ^1 d'^\tweak extra-offset #'(0 . 0) ^.^2 a] \stemDown \once \override Beam.positions = #'(-3.40 . -3.30) e'^\tweak extra-offset #'(0 . 0) ^.^4[ \once \override Hairpin.shorten-pair = #'(1.9 . -0.7) \once \override Hairpin.height = #0.65 a\< cis'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -0.343) ^2 a] \stemDown \once \override Beam.positions = #'(-3.31 . -3.41) d'^2[ fis'^4 a-\tweak extra-offset #'(0.206 . -1.03) ^1 d'] \stemDown \once \override Beam.positions = #'(-1.11 . 0.30) fis'[ a'^1 d'' fis''\!] |
          \oneVoice \stemDown \shape #'(((-0.42 . -0.24) (0.43 . 1.23) (-2.85 . 6.59) (-0.03 . 3.20)) ((0.76 . 1.12) (7.34 . 2.94) (-4.09 . 2.93) (-0.05 . 0.64)) ((0.96 . -0.50) (3.29 . 2.86) (2.48 . 5.49) (-0.10 . -0.62))) Slur a''16^\tweak extra-offset #'(0.34 . -0.14) ^>^5)^(-\tweak extra-offset #'(-0.07 . -0.31) \f[ fis'' d'' a'] \stemDown \once \override Beam.positions = #'(0.20 . -0.91) fis''^\tweak extra-offset #'(0.31 . -1.13) ^>-\tweak extra-offset #'(0.206 . -1.442) ^4[ d'' a' fis'] \stemDown \once \override Beam.positions = #'(-0.81 . -1.80) d''^\tweak extra-offset #'(0.31 . -0.86) ^>[ a' fis' d'] \stemDown \once \override Beam.positions = #'(-1.90 . -3.20) a'^\tweak extra-offset #'(0.55 . -0.51) ^>[ fis' d' a] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 99.56) (alignment-distances . (8.80))) \euterpes-bars "55.07 102.2" \euterpes-places "10.21 13.1 16.09 18.69 21.89 24.4 27.1 29.9 32.58 35.38 38.08 40.88 43.67 46.48 49.28 51.98 | 57.47 60.27 62.97 65.77 68.57 71.37 73.96 76.86 79.66 82.46 85.16 87.96 90.86 93.56 96.65 99.15" \oneVoice \stemDown fis'16^\tweak extra-offset #'(0 . 0) ^.^4[ a-\tweak extra-offset #'(0.343 . -1.167) ^1 d'^\tweak extra-offset #'(0 . 0) ^. a] \stemDown e'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -1.373) ^4[ a \once \override Hairpin.shorten-pair = #'(0.0 . -0.9) \once \override Hairpin.height = #0.65 cis'^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.84 . 0) \< a] \stemDown \once \override Beam.positions = #'(-3.40 . -3.30) d'^4[ a b cis'] \stemDown \once \override Beam.positions = #'(-2.11 . -1.00) d'^1[ e' fis' g'\!] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-1.80 . -3.40) a'16^\tweak extra-offset #'(0.51 . -1.2) ^>-\tweak extra-offset #'(0.275 . -1.373) ^5-\tweak extra-offset #'(-0.27 . -0.65) \ff[ fis' d' a] \stemDown \once \override Beam.positions = #'(-2.90 . -4.40) fis'^>[ d' a fis] \stemUp \once \override Beam.positions = #'(3.61 . 1.81) d'^\tweak extra-offset #'(0.41 . -0.65) ^>[ a fis d] \stemUp a[ fis d a,] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.86) (Y-offset . 119.91) (alignment-distances . (9.58))) \euterpes-bars "40.65 72.5 100.73" \euterpes-places "10.19 12.09 13.98 15.78 17.57 19.57 21.27 23.06 24.76 26.75 28.55 30.35 33.23 35.14 36.83 38.53 | 43.22 45.01 46.8 48.79 50.58 52.27 54.15 56.04 57.83 59.63 61.52 63.41 65.2 67.09 68.88 70.87 | 74.16 75.96 77.86 79.66 81.46 83.27 85.07 86.87 88.87 90.78 92.48 94.57 96.19 98.4" \oneVoice \stemUp \once \override Beam.positions = #'(1.91 . 0.80) fis16_\tweak extra-offset #'(0 . 0) _.[ a, d_\tweak extra-offset #'(0 . 0) _. a,] \stemUp \once \override Beam.positions = #'(1.01 . 0.20) e_\tweak extra-offset #'(0 . -0.4) _.[ a, cis_\tweak extra-offset #'(0 . 0) _. a,] \stemUp \once \override Beam.positions = #'(1.81 . 1.91) d[ fis a, d] \stemDown \once \override Beam.positions = #'(-4.40 . -3.20) fis-\tweak extra-offset #'(0.206 . -1.373) ^4[ a-\tweak extra-offset #'(0 . -1.167) ^1 d' fis'] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-2.01 . -1.91) a'16^5-\tweak extra-offset #'(-0.45 . -0.93) \sf[ d'^1 fis'^2 a'^3] \stemDown \once \override Beam.positions = #'(-1.11 . -1.01) d''^5[ fis'^2 a'^1 d''^2] \once \override Staff.OttavaBracket.shorten-pair = #'(-1.00 . 1.46) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.93) \once \alterBroken extra-offset #'((0 . -0.72)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \stemDown fis''^4[ a'-\tweak extra-offset #'(0.137 . -1.167) ^1 d''^2 fis''^4] \stemDown \once \override Beam.positions = #'(-2.01 . -2.01) a''^5[ d''^2 fis''^4 a''^5] |
          \oneVoice \stemDown cis''16-\tweak extra-offset #'(0.069 . -0.343) ^2[ d''^1 e'' fis''] \stemDown \once \override Beam.positions = #'(-0.90 . 0.10) g''^1[ a'' b'' cis'''] \stemDown \once \override Beam.positions = #'(-1.01 . -1.00) d'''-\tweak extra-offset #'(0.176 . 0.17) ^5[ a''^3 fis'' a''] \stemDown d''8^\tweak extra-offset #'(0 . 0) ^.) r \ottava #0 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \grace s16 s1 |
          s1 |
          s1 |
          \oneVoice s1 |
          } \repeat volta 2 { s1 |
          \voiceTwo s1 |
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
          } \ottava #0
        }
        \new Voice {
          \repeat volta 2 { \grace s16 s1 |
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
          } \ottava #0
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { \grace s16 \clef treble \stemUp <d fis a>4_\tweak extra-offset #'(0 . -0.58) _. r <d fis a>_\tweak extra-offset #'(0 . -0.63) _. r |
        \stemUp <a, d fis>4_\tweak extra-offset #'(0 . 0) _. <a, e g>_\tweak extra-offset #'(0 . -0.61) _. <d fis>_\tweak extra-offset #'(0 . -0.32) _. r \clef bass |
        \stemDown <d, fis, a,>4^\tweak extra-offset #'(0 . 0) ^. r <d, fis, a,>^\tweak extra-offset #'(0 . 0) ^. r |
        \stemUp <a,, d, fis,>4_\tweak extra-offset #'(0 . -0.46) _. \stemDown <a,, e, g,>^\tweak extra-offset #'(0 . 0) ^. <d, fis,>^\tweak extra-offset #'(0 . 0) ^. r |
        } \repeat volta 2 { <a,, cis, e,>1 |
        <b,, d, e, gis,>1 |
        <gis,, b,, e,>1 |
        <a,, cis, e,>1 |
        \stemDown <cis, e, a,>2 <cis, e, a,>4^\tweak extra-offset #'(0 . 0) ^. <cis, e, a,>^\tweak extra-offset #'(0 . 0) ^. |
        \stemDown <d, fis, a,>2 <d, fis, a,> |
        \stemDown <e, a, cis>2 <e, gis, b, d> |
        \stemDown \shape #'(((1.20 . 0.33) (-0.40 . -0.51) (-0.54 . 1.98) (-0.03 . -0.01)) ((1.31 . -0.23) (-1.89 . -0.44) (1.15 . -0.15) (0.38 . -0.56))) Slur <a, cis>4^( e, <a, cis> e, |
        \stemDown <gis, b,>4 e, <gis, b,> e, |
        \stemDown <a, cis>4 e, <a, cis> e, |
        \stemDown <gis, b,>4 e, <gis, b,> e, |
        \stemDown <a, cis>2) <a, cis e>4^\tweak extra-offset #'(0 . 0) ^. <a, cis e>^\tweak extra-offset #'(0 . 0.47) ^. \clef treble |
        \stemUp <a, d fis>2 <a, d fis>4_\tweak extra-offset #'(0 . -0.39) _. <a, d fis>_\tweak extra-offset #'(0 . -0.5) _. |
        <a, cis e g>1 |
        R1 |
        \stemDown \shape #'(((0.33 . -0.21) (-2.81 . -0.67) (0.33 . 0.94) (-0.03 . -0.20)) ((0.03 . 4.02) (0.26 . 3.79) (-0.20 . 3.60) (-0.06 . 3.22))) Slur fis'4-\tweak extra-offset #'(0 . 0.824) _2^( d'_1 \stemUp a_2 fis |
        \stemUp d4_5) \shape #'((0.16 . 0.18) (3.14 . 0.11) (-2.22 . -0.21) (-0.34 . -0.05)) Slur <a, g>_( <d fis>) r |
        \stemDown \shape #'(((0.37 . -0.14) (-2.79 . -0.97) (1.17 . 0.56) (-0.10 . -0.20)) ((0.03 . 3.87) (0.05 . 3.51) (-0.55 . 3.78) (-0.02 . 3.17))) Slur fis'4^( d'_1 \stemUp a fis |
        \stemUp d4_5) \shape #'((-0.02 . 0.27) (3.46 . 0.00) (-1.33 . 0.28) (-0.28 . -0.03)) Slur <a, g>_( <d fis>) r \clef bass |
        \stemDown <d, fis, a,>2 <d, fis,> |
        \stemUp <a,, d, fis,>4_\tweak extra-offset #'(0 . 0) _. \stemDown <a,, e, g,>^\tweak extra-offset #'(0 . 0) ^. <d, fis,>^\tweak extra-offset #'(0 . 0) ^. r |
        \set fingeringOrientations = #'(left) \stemUp \shape #'((0.40 . 0.49) (0.02 . 0.13) (-0.02 . 0.42) (0.26 . -0.59)) Slur <a,,-\tweak extra-offset #'(-0.137 . -0.343) -5 d,-3 fis,-2>4^( \unset fingeringOrientations \stemDown a, d, fis,) |
        \stemDown <a,, e, g,>4^\tweak extra-offset #'(0 . 0) ^. <a,, e, g,>^\tweak extra-offset #'(0 . 0.31) ^. <d, fis,>^\tweak extra-offset #'(0 . 0) ^. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
