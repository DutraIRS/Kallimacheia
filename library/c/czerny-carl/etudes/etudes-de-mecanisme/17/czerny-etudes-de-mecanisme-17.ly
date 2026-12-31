\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 17, pages 30 and 31 of the print.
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
  first-page-number = 30
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-1.08 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.45 } } % printed page number
  evenHeaderMarkup = \markup \lower #1.36 \fill-line { \concat { \hspace #0.07 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #2.08 \fill-line { \concat { \hspace #-1.65 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-0.73 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 6.33\mm
  bottom-margin = 12.94\mm
  left-margin = 17.14\mm
  right-margin = 13.59\mm
  indent = 16.43\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "17." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.32 . -0.32) \tempo \markup \concat { \bold "Vivace giocoso." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 108.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 4.47) (alignment-distances . (9.92))) \euterpes-bars "30.06 51.56 73.26 94.713" \euterpes-places "12.31 16.11 22.21 26.2 | 33.74 37.75 43.77 47.67 | 55.42 59.43 65.28 69.62 | 77.05 81.11 86.93 90.96" \autoBeamOff \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(6.26 . 6.64) d''16-\tweak extra-offset #'(0.549 . 0) ^3 e''^4 \revert Fingering.font-size } \stemDown \once \override Beam.positions = #'(0.20 . -0.09) \shape #'((0.48 . 0.18) (0.39 . -0.02) (-0.40 . 0.35) (-0.06 . 0.48)) Slur d''8-\tweak extra-offset #'(0.343 . 0.137) ^3\p^([ b')^\tweak extra-offset #'(0 . 0.33) ^.-\tweak extra-offset #'(0.275 . 0.412) ^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(5.84 . 6.20) c''16-\tweak extra-offset #'(0.412 . 0) ^3 d''^4 \revert Fingering.font-size } \once \override Beam.positions = #'(0.20 . -0.19) \shape #'((0.77 . 0.00) (0.67 . -0.10) (-0.28 . 0.07) (-0.09 . 0.44)) Slur c''8-\tweak extra-offset #'(0.343 . -0.137) ^3^([ a')^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . 0.412) ^1] |
          \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(4.96 . 5.54) b'16-\tweak extra-offset #'(0.755 . 0.206) ^3 c'' \revert Fingering.font-size } \once \override Beam.positions = #'(0.20 . -0.39) \shape #'((0.66 . 0.10) (0.58 . -0.13) (-0.19 . 0.44) (0.32 . -0.15)) Slur b'8^([ g')^\tweak extra-offset #'(0 . 0) ^.^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(4.64 . 5.20) a'16-\tweak extra-offset #'(0.343 . 0) ^3 b' \revert Fingering.font-size } \shape #'((0.45 . -0.01) (0.09 . -0.23) (-0.76 . 0.38) (-0.19 . 0.23)) Slur a'8^([ d')^\tweak extra-offset #'(0 . 0) ^.^1] |
          \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(3.96 . 4.54) g'16-\tweak extra-offset #'(0.686 . 0.206) ^3 a' \revert Fingering.font-size } \once \override Beam.positions = #'(-0.79 . -2.10) \shape #'((0.60 . 0.15) (0.41 . -0.11) (-0.46 . 0.32) (-0.01 . 0.09)) Slur g'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(4.64 . 5.10) a'16-\tweak extra-offset #'(0.686 . 0.343) ^3 b' \revert Fingering.font-size } \shape #'((0.35 . 0.33) (0.50 . -0.10) (-0.40 . 0.11) (-0.05 . 0.23)) Slur a'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] |
          \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(5.06 . 5.64) b'16-\tweak extra-offset #'(0.618 . 0.069) ^3 c'' \revert Fingering.font-size } \shape #'((0.28 . 0.23) (-0.24 . -0.12) (-0.97 . 0.69) (0.16 . 0.09)) Slur b'8^([ d')^\tweak extra-offset #'(0 . 0) ^.^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(4.26 . 4.74) g'16-\tweak extra-offset #'(0.481 . -0.002) ^3 a' \revert Fingering.font-size } \once \override Beam.positions = #'(-0.79 . -1.90) \shape #'((0.48 . 0.08) (0.42 . -0.19) (-0.51 . 0.02) (-0.29 . 0.23)) Slur g'8^([ d')^\tweak extra-offset #'(0 . 0) ^.^1] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 32.68) (alignment-distances . (8.90))) \euterpes-bars "23.74 42.47 61.22 81.07 103.48" \euterpes-places "9.232 12.73 17.66 20.75 | 28 31.21 36.04 39.25 | 46.25 49.46 54.89 58.2 | 65.63 68.94 74.44 77.57 | 86.6 90.42 96.73 100.2" \appoggiatura { \override Fingering.font-size = #-5 c''16-\tweak extra-offset #'(0.618 . 0.021) ^3 d'' \revert Fingering.font-size } \once \override Beam.positions = #'(0.40 . -0.09) \shape #'((0.23 . 0.41) (0.51 . 0.57) (-0.09 . 0.31) (-0.00 . 0.64)) Slur c''8^([ a')^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \once \override Beam.positions = #'(6.04 . 6.20) c''16 d'' } \once \override Beam.positions = #'(0.30 . -0.19) \shape #'((-0.18 . 0.27) (0.26 . 0.55) (-0.10 . 0.18) (-0.01 . 0.50)) Slur c''8^([ a')^\tweak extra-offset #'(0 . 0) ^.] |
          \appoggiatura { \once \override Beam.positions = #'(5.26 . 5.84) b'16 c'' } \once \override Beam.positions = #'(0.30 . -0.19) \shape #'((0.02 . 0.37) (-0.18 . 0.14) (-0.56 . 0.74) (0.21 . 0.46)) Slur b'8^([ g')^\tweak extra-offset #'(0 . 0.36) ^.] \appoggiatura { \once \override Beam.positions = #'(5.36 . 5.74) b'16 c'' } \once \override Beam.positions = #'(0.20 . -0.19) \shape #'((0.14 . 0.44) (0.41 . 0.56) (-0.06 . 0.29) (0.05 . 0.60)) Slur b'8^([ g')^\tweak extra-offset #'(0 . 0.4) ^.] |
          \appoggiatura { \once \override Beam.positions = #'(4.84 . 5.10) a'16 b' } \once \override Beam.positions = #'(-0.71 . -1.80) \shape #'((0.15 . 0.39) (0.10 . 0.17) (-0.43 . 0.62) (-0.07 . 0.70)) Slur a'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(5.16 . 5.74) b'16-\tweak extra-offset #'(0.481 . 0.275) ^3 c'' \revert Fingering.font-size } \once \override Beam.positions = #'(0.20 . -0.19) \shape #'((0.32 . 0.57) (0.09 . 0.33) (-0.24 . 0.51) (0.01 . 0.66)) Slur b'8^([ g')^\tweak extra-offset #'(0 . 0.42) ^.] |
          \appoggiatura { \once \override Beam.positions = #'(4.74 . 5.20) a'16 b' } \once \override Beam.positions = #'(-0.61 . -2.00) \shape #'((0.29 . 0.33) (0.21 . 0.15) (-0.43 . 0.24) (-0.17 . 0.50)) Slur a'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(3.84 . 4.30) fis'16^3 g' \revert Fingering.font-size } \once \override Beam.positions = #'(-0.99 . -2.01) fis'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] |
          \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(2.36 . 2.84) cis'16-\tweak extra-offset #'(1.03 . 0.549) ^3 d' \revert Fingering.font-size } \once \override Beam.positions = #'(-2.59 . -3.11) \shape #'((0.58 . 0.03) (0.97 . 0.21) (0.50 . -0.06) (0.27 . -0.72)) Slur cis'!8^([ a)^\tweak extra-offset #'(0 . 0) ^.^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(5.84 . 6.20) cis''16^3 d'' \revert Fingering.font-size } \once \override Beam.positions = #'(0.20 . -0.09) \shape #'((0.37 . 0.27) (0.27 . 0.06) (-0.45 . 0.26) (-0.25 . 0.50)) Slur cis''!8^([ a')^\tweak extra-offset #'(0 . 0.31) ^.] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 54.96) (alignment-distances . (7.71))) \euterpes-bars "25.86 48.13 68.32 103.48" \euterpes-places "9.414 13.34 18.77 22.28 | 31.31 35.02 41.45 45.06 | 52.68 56.22 61.78 65.21 | 70.64 74.04 76.34 79.14 82.25 84.85 87.25 90.65 93.15 95.76 98.96 101.3" \appoggiatura { \override Fingering.font-size = #-5 d''16^3 e'' \revert Fingering.font-size } \once \override Beam.positions = #'(0.20 . -0.19) \shape #'((0.35 . 0.11) (0.32 . 0.16) (-0.46 . 0.49) (-0.03 . 0.44)) Slur d''8_\tweak extra-offset #'(-1.68 . -0.79) _\markup{\italic"cresc."}^([ a')^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . 0.755) ^1] \appoggiatura { \once \override Beam.positions = #'(3.64 . 4.00) fis'16 g' } \once \override Beam.positions = #'(-1.19 . -2.01) \shape #'((0.10 . -0.39) (0.02 . -0.60) (-0.58 . -0.20) (-0.14 . -0.11)) Slur fis'8^([ d')^\tweak extra-offset #'(0 . 0) ^.] |
          \appoggiatura { \once \override Beam.positions = #'(2.16 . 2.64) cis'16 d' } \once \override Beam.positions = #'(-2.59 . -3.41) \shape #'((0.48 . -0.04) (0.31 . -0.11) (-0.61 . 0.05) (-0.51 . 0.19)) Slur cis'!8^([ a)^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \once \override Beam.positions = #'(5.54 . 6.00) cis''16 d'' } \shape #'((0.27 . 0.27) (0.10 . 0.06) (-0.52 . 0.61) (0.06 . 0.50)) Slur cis''!8^([ a')^\tweak extra-offset #'(0 . 0.34) ^.] |
          \appoggiatura { \once \override Beam.positions = #'(6.16 . 6.54) d''16 e'' } \shape #'((0.14 . 0.18) (0.09 . -0.05) (-0.59 . 0.45) (-0.27 . 0.57)) Slur d''8^([ a')^\tweak extra-offset #'(0 . 0) ^.] \appoggiatura { \once \override Beam.positions = #'(7.16 . 7.44) fis''16 g'' } \shape #'((0.14 . 0.33) (-0.01 . 0.11) (-0.57 . 0.61) (-0.02 . 0.56)) Slur fis''8^([ d'')^\tweak extra-offset #'(0 . 0.33) ^.] |
          \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-2.00 . -0.79) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.17) \once \alterBroken extra-offset #'((0 . -1.34) (0.07 . -1.23)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \override TupletNumber.extra-offset = #'(0.4 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { \shape #'(((1.12 . 0.87) (1.29 . 1.79) (-3.19 . 3.61) (-0.00 . -0.64)) ((-0.00 . 2.29) (-2.34 . 1.92) (-4.97 . 2.78) (0.19 . -1.14))) Slur a''16-\tweak extra-offset #'(-0.069 . -0.343) ^4^(-\tweak extra-offset #'(-0.51 . 0.38) \f[ gis''^3 b''-\tweak extra-offset #'(0.069 . -0.618) ^5 } \once \override TupletNumber.extra-offset = #'(0 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { a''-\tweak extra-offset #'(0 . -0.961) ^4 g''!^3 fis''^2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a''[ gis''! b'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'' g''! fis''] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 76.87) (alignment-distances . (8.22))) \euterpes-bars "45.22 85.55 102.02" \euterpes-places "8.136 11.19 14.25 17.4 20.45 23.51 26.66 29.8 32.86 36.1 39.25 42.3 | 47.78 50.77 53.95 57.04 60.12 63.3 67.2 70.47 73.64 76.64 79.82 83.09 | 87.87 91.74 95.42 99.37" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g''16-\tweak extra-offset #'(0.069 . -0.755) ^4[ fis'' a'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' fis'' e''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.21 . -1.90) g''[ fis'' a'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' fis'' e''] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''16^1[ a''^5 g'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'' e'' d''] } \ottava #0 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.81 . -1.80) cis''-\tweak extra-offset #'(0.206 . -0.824) ^4[ b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' fis'^3 e'] } |
          d'8)^\tweak extra-offset #'(0 . 0) ^.[ d''^\tweak extra-offset #'(0 . 0.47) ^.] d'^\tweak extra-offset #'(0 . 0) ^. r |
          } \break \repeat volta 2 { \grace s16 \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 100.61) (alignment-distances . (8.33))) \euterpes-bars "25.03 41.01 56.67 72.3 87.81 103.48" \euterpes-places "11.57 15.72 18.59 23.01 | 27.5 31.21 34.28 38.43 | 43.12 46.84 49.92 54.01 | 58.69 62.5 65.48 69.64 | 74.51 78.19 80.96 85.09 | 90.02 93.92 96.91 101" \stemDown d'8^\tweak extra-offset #'(0 . 0) ^.^1-\tweak extra-offset #'(-0.17 . -0.51) \p[ \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 cis''8^4 \revert Fingering.font-size } d''8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . 0.343) ^5] \once \override Beam.positions = #'(-2.20 . -0.81) d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0) ^.] |
          \once \override Beam.positions = #'(-2.20 . -0.91) d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-2.20 . -0.81) d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0.37) ^.] |
          \once \override Beam.positions = #'(-2.20 . -0.91) d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0.47) ^.] d'8^\tweak extra-offset #'(0 . 0) ^._\tweak extra-offset #'(-0.31 . -0.17) _\markup{\italic"cresc."}[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0) ^.] |
          d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0.37) ^.] d'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis''8 } d''8^\tweak extra-offset #'(0 . 0.53) ^.] |
          \once \override Beam.positions = #'(-1.21 . 0.21) fis'8^\tweak extra-offset #'(0 . 0.49) ^.[ \acciaccatura { \once \override Stem.length = #3.4 eis''8 } fis''8^\tweak extra-offset #'(0 . 0.31) ^.] \once \override Beam.positions = #'(-1.21 . 0.31) fis'8^\tweak extra-offset #'(0 . 0.33) ^.[ \acciaccatura { \once \override Stem.length = #3.4 eis''8 } fis''8^\tweak extra-offset #'(0 . 0.59) ^.] |
          \once \override Beam.positions = #'(-0.19 . 0.20) g'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 fis''8 } g''8^\tweak extra-offset #'(0 . 0.31) ^.] \once \override Beam.positions = #'(-0.29 . 0.20) g'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 fis''8 } g''8^\tweak extra-offset #'(0 . 0) ^.] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.26) (Y-offset . 122.82) (alignment-distances . (8.78))) \euterpes-bars "22.78 40.21 57.59 72.76 88.67 103.48" \euterpes-places "8.091 12.36 15.64 20.19 | 25.44 29.5 32.58 36.92 | 45.13 48.18 51.34 54.59 | 60.16 63.03 66.26 69.67 | 75.6 78.75 82.08 85.4 | 91.06 94.39 97.46 100.6" \once \override Staff.OttavaBracket.shorten-pair = #'(-1.80 . -2.08) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.80) \once \alterBroken extra-offset #'((0 . -1.22)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" a'8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.72 . -0.58) \sf[ \acciaccatura { \once \override Stem.length = #3.4 gis''8 } a''8^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-3.40 . -1.89) a'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 gis''8 } a''8^\tweak extra-offset #'(0 . 0) ^.] |
          \once \override Beam.positions = #'(-2.30 . -0.91) d''8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis'''8 } d'''8^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-2.40 . -0.91) d''8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 cis'''8 } d'''8^\tweak extra-offset #'(0 . 0.37) ^.] |
          \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(5.64 . 6.20) c'''!16-\tweak extra-offset #'(0.343 . 0) ^3 d''' \revert Fingering.font-size } \shape #'((0.16 . 0.07) (0.09 . -0.08) (-0.49 . 0.14) (-0.31 . 0.50)) Slur c'''8_\tweak extra-offset #'(-2.4 . -1) _\markup{\dynamic"p" \italic"dolce"}^([ a'')^\tweak extra-offset #'(0 . 0.33) ^.^1] \shape #'((0.81 . 0.14) (0.61 . -0.10) (-0.26 . 0.05) (-0.40 . 0.37)) Slur c'''8^\tweak extra-offset #'(0.07 . -0.34) ^\prall-\tweak extra-offset #'(0.069 . -0.618) ^3^([ a'')^\tweak extra-offset #'(0 . 0) ^.^1] |
          \once \override Beam.positions = #'(-1.19 . -2.21) \shape #'((0.29 . -0.33) (0.35 . -0.54) (-0.16 . -0.42) (-0.14 . -0.11)) Slur fis''8^\tweak extra-offset #'(0.31 . -0.34) ^\prall-\tweak extra-offset #'(0.137 . -0.549) ^3^([ d'')^\tweak extra-offset #'(0 . 0) ^.^1] \once \override Beam.positions = #'(-1.19 . -2.31) fis''8^\tweak extra-offset #'(0.31 . 1.3) ^\prall^([ d'')^\tweak extra-offset #'(0 . 0) ^.] |
          \once \override Beam.positions = #'(-1.09 . -2.20) g''8^\prall^([ d'')^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-0.99 . -2.20) g''8^\prall^([ d'')^\tweak extra-offset #'(0 . 0) ^.] |
          \ottava #0 \once \override Beam.positions = #'(0.10 . -0.39) b'8^\prall^([ g')^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(0.20 . -0.39) \shape #'((0.59 . 0.03) (0.51 . -0.36) (-0.07 . -0.14) (0.17 . -0.28)) Slur b'8^\prall^([ g')^\tweak extra-offset #'(0 . 0) ^.] |
          \pageBreak \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . -0.99) (alignment-distances . (8.18))) \euterpes-bars "44.49 84.73 103.48" \euterpes-places "7.767 11.47 14.11 17.54 20.54 23.34 26.79 29.59 32.85 35.57 38.56 41.82 | 46.78 50.37 53.05 56.82 59.69 62.64 66.23 69.28 72.41 75.37 78.87 82.36 | 87.75 91.32 96.88 100.4" \oneVoice \stemDown \once \override TupletNumber.extra-offset = #'(0.1 . 0.7) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { r16 \once \override Beam.positions = #'(-1.80 . -1.71) \shape #'((0.44 . 1.23) (11.38 . 5.71) (-0.31 . 1.00) (0.08 . 0.22)) Slur dis'^3^([ e'-\tweak extra-offset #'(0 . -0.549) ^1] } \once \override TupletNumber.extra-offset = #'(0 . 0.6) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { \once \override Beam.positions = #'(-1.91 . -0.80) eis'-\tweak extra-offset #'(0.275 . -0.961) ^2[ fis'-\tweak extra-offset #'(0.137 . -0.892) ^3 g'-\tweak extra-offset #'(0 . -0.686) ^1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.90 . -0.21) gis'-\tweak extra-offset #'(0.137 . -1.098) ^3[ a'-\tweak extra-offset #'(-0.069 . -0.755) ^1 ais'-\tweak extra-offset #'(0.206 . -0.961) ^3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'-\tweak extra-offset #'(0.069 . -0.412) ^1[ c''-\tweak extra-offset #'(0 . -0.343) ^2 cis''-\tweak extra-offset #'(0.206 . -0.549) ^3] } |
          \once \override Staff.OttavaBracket.shorten-pair = #'(-2.00 . -3.55) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.58) \once \alterBroken extra-offset #'((0 . -1.77) (-1.68 . 1.01)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Hairpin.height = #0.60 \once \override Hairpin.shorten-pair = #'(0.0 . -0.5) d''16^1-\tweak extra-offset #'(-0.55 . -0.17) \<[ dis''^3 e''^1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.11 . -1.10) eis''^2[ fis''^3 g''^1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.10 . -0.41) gis''^3[ a''^1 ais''^3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b''^1[ c'''!^2 cis'''^3\!] } |
          \oneVoice \once \override Beam.positions = #'(-1.31 . -2.30) d'''8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.275 . 0.755) ^5[ d''^\tweak extra-offset #'(0 . 0) ^.^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(3.06 . 3.54) e''16^2 fis'' \revert Fingering.font-size } \once \override Beam.positions = #'(-2.01 . -2.30) \shape #'((0.18 . 0.40) (0.41 . 0.15) (-0.26 . -0.21) (-0.23 . -0.04)) Slur e''8_\tweak extra-offset #'(-0.24 . -0.45) _\markup{\italic"dim."}^([ d'')^\tweak extra-offset #'(0 . 0) ^.^1] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . 24.32) (alignment-distances . (9.64))) \euterpes-bars "28.11 71.74 103.48" \euterpes-places "9.726 14.05 20.43 24.83 | 30.86 34.28 37.6 40.93 44.35 47.77 51.19 54.51 57.84 61.26 64.59 68.01 | 74.84 78.44 81.68 85.01 88.61 91.76 95.09 99.5" \appoggiatura { \override Fingering.font-size = #-5 c''16-\tweak extra-offset #'(0.481 . -0.026) ^2 d'' \revert Fingering.font-size } \shape #'((-0.01 . 0.66) (0.54 . 0.23) (-0.35 . -0.09) (-0.42 . 0.08)) Slur c''8^([ b')^\tweak extra-offset #'(0 . 0) ^.^1] \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(2.56 . 3.04) c''16^3 d'' \revert Fingering.font-size } \once \override Beam.positions = #'(-2.79 . -3.21) \shape #'((0.73 . -0.39) (0.23 . -1.00) (-0.75 . -0.27) (0.12 . -0.36)) Slur c''8^([ a')^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -0.343) ^1] |
          \ottava #0 \once \override TupletNumber.extra-offset = #'(-0.3 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { \once \override Beam.positions = #'(-0.90 . -1.10) \shape #'((0.48 . -0.25) (1.26 . 0.01) (2.19 . -0.26) (0.28 . -0.52)) Slur d''16^4^(-\tweak extra-offset #'(-0.03 . -0.55) \p[ e'' d'' } \once \override TupletNumber.extra-offset = #'(-0.3 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { b' g' b'] } \once \override TupletNumber.extra-offset = #'(-0.3 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { \once \override Beam.positions = #'(-1.00 . -1.00) d''[ e'' d'' } \once \override TupletNumber.extra-offset = #'(-0.3 . 1.2) \once \override TupletBracket.bracket-visibility = ##f \tuplet 3/2 { b' g' b'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.10 . -0.90) d''16[ e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b' g' b'] } d''8^\tweak extra-offset #'(0 . 0) ^.^4)[ g''^\tweak extra-offset #'(0 . 0) ^.^5] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . 48.89) (alignment-distances . (9.02))) \euterpes-bars "41.79 68.43 103.4" \euterpes-places "7.904 10.67 13.53 16.39 19.15 22.1 24.88 27.65 30.5 33.27 36.04 38.99 | 44.54 47.26 49.98 52.79 55.62 58.61 61.15 65.18 | 70.54 73.33 76.02 78.82 81.69 84.57 87.26 90.14 92.83 95.62 98.5 101.3" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.00 . -0.90) \shape #'((0.27 . -0.21) (-1.94 . 0.97) (2.83 . 0.73) (0.29 . -0.21)) Slur e''16^4^([ fis'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' g' c''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.90 . -0.90) e''[ fis'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' g' c''] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.90 . -0.90) e''16[ fis'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'' g' c''] } e''8^\tweak extra-offset #'(0 . 0.36) ^.-\tweak extra-offset #'(0.069 . 0.549) ^4)[ g''^\tweak extra-offset #'(0 . 0.35) ^.-\tweak extra-offset #'(0.137 . 0.481) ^5] |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \shape #'(((1.56 . 0.79) (1.79 . 0.61) (-3.58 . 2.41) (-0.06 . -0.04)) ((0.11 . -0.06) (-3.16 . 1.32) (3.67 . 1.62) (0.14 . -0.38))) Slur d''16-\tweak extra-offset #'(0 . 0.481) ^3^(_\tweak extra-offset #'(-0.27 . -0.65) _\markup{\italic"cresc."}[ e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'^1 c'' b'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''[ e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b' c'' b'] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . 73.53) (alignment-distances . (8.76))) \euterpes-bars "38 70.67 103.4" \euterpes-places "7.904 10.36 12.89 15.35 17.89 20.53 22.97 25.42 27.88 30.33 32.79 35.41 | 40.38 42.88 45.3 47.81 50.32 52.82 55.32 57.83 60.33 62.85 65.35 67.86 | 72.97 75.48 77.99 80.51 83.01 85.62 88.13 90.65 93.16 95.67 98.19 100.7" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . 0.10) c''16-\tweak extra-offset #'(0.206 . -1.03) ^3[ d'' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'^1 b' a'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . 0.10) c''[ d'' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' b' a'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.80 . -0.80) b'16^3[ c'' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'^1 a' g'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.80 . -0.80) b'[ c'' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' a' g'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . 0.20) c''16-\tweak extra-offset #'(0.206 . -1.098) ^3[ d'' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'^1 b' a'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.20 . 0.20) c''[ d'' c'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' b' a']) } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . 95.81) (alignment-distances . (8.86))) \euterpes-bars "31.75 55.62 79.52 103.4" \euterpes-places "9.226 12.03 14.84 17.64 20.44 23.34 26.05 28.85 | 34.16 36.86 39.37 42.27 44.98 47.78 50.29 52.99 | 58.1 60.81 63.51 66.22 68.92 71.62 74.13 77.03 | 82.24 84.85 87.65 90.36 92.96 95.57 98.27 101.1" \once \override Staff.OttavaBracket.shorten-pair = #'(-3.00 . -0.69) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.59) \once \alterBroken extra-offset #'((0 . -1.33) (0.86 . -1.32)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \appoggiatura { \override Fingering.font-size = #-5 \once \override Beam.positions = #'(2.74 . 3.30) d''16-\tweak extra-offset #'(0.824 . 0.206) ^3 e'' \revert Fingering.font-size } \shape #'((0.03 . 0.08) (-0.07 . -0.37) (-1.35 . 0.33) (-0.32 . 0.14)) Slur d''8-\tweak extra-offset #'(-1.03 . 0.1) \f^([ b')^\tweak extra-offset #'(0 . 0) ^.^1] \shape #'((0.00 . 0.01) (1.06 . 0.23) (-0.12 . -0.45) (-0.07 . 0.02)) Slur g''8^\prall_\tweak extra-offset #'(0.31 . 0.17) _>^([ d'')^\tweak extra-offset #'(0 . 0) ^.] |
          \shape #'((-0.09 . 0.23) (0.89 . 0.44) (-0.06 . -0.06) (0.11 . 0.39)) Slur b''8^\prall_\tweak extra-offset #'(0.45 . 1.41) _>^([ g'')^\tweak extra-offset #'(0 . 0) ^.] \shape #'((0.04 . 0.11) (0.65 . 0.18) (-0.32 . 0.16) (0.26 . 0.34)) Slur d'''8^\prall_\tweak extra-offset #'(0.27 . 1.52) _>^([ b'')^\tweak extra-offset #'(0 . 0.32) ^.] |
          \shape #'((0.29 . 0.09) (1.06 . 0.24) (-0.08 . -0.22) (0.15 . 0.25)) Slur e'''8^\tweak extra-offset #'(0.1 . -0.41) ^\prall_\tweak extra-offset #'(0.21 . 1.54) _>^([ c''')^\tweak extra-offset #'(0 . 0) ^.] \shape #'((0.58 . 0.14) (0.26 . -0.17) (-0.38 . 0.39) (0.36 . 0.33)) Slur c'''8^\tweak extra-offset #'(0.31 . -0.07) ^\prall_\tweak extra-offset #'(0.05 . 1.58) _>^([ g'')^\tweak extra-offset #'(0 . 0) ^.] |
          \once \override Beam.positions = #'(-0.89 . -1.21) \shape #'((0.40 . 0.22) (0.81 . 0.16) (-0.28 . 0.20) (0.39 . 0.24)) Slur g''8^\tweak extra-offset #'(0.34 . 0.14) ^\prall_\tweak extra-offset #'(0.51 . 0.51) _>^([ e'')^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-1.69 . -2.21) \shape #'((0.35 . 0.20) (1.15 . 0.28) (0.04 . -0.20) (0.17 . 0.23)) Slur e''8^\tweak extra-offset #'(0.31 . 0.21) ^\prall_\tweak extra-offset #'(0.51 . -0.17) _>^([ c'')^\tweak extra-offset #'(0 . 0) ^.] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.27) (Y-offset . 120.83) (alignment-distances . (10.82))) \euterpes-bars "31.38 57.19 83.24 102.02" \euterpes-places "7.905 10.92 13.72 16.62 19.71 22.61 25.42 28.42 | 33.82 36.72 39.52 42.73 45.53 48.34 51.24 54.13 | 59.84 62.84 65.74 68.54 71.65 74.45 77.25 80.15 | 86.14 90.4 94.46 98.53" b'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 b''8^3 \revert Fingering.font-size } d'''8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.137 . 0.892) ^5] \once \override Beam.positions = #'(-3.01 . -1.89) b'8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 g''8 } b''8^\tweak extra-offset #'(0 . 0) ^.] |
          \once \override Beam.positions = #'(-2.49 . -1.21) c''8^\tweak extra-offset #'(0 . 0) ^.[ \acciaccatura { \once \override Stem.length = #3.4 a''8 } c'''8^\tweak extra-offset #'(0 . 0) ^.] \once \override Beam.positions = #'(-3.40 . -1.90) a'8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . -0.343) ^1[ \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 fis''8^3 \revert Fingering.font-size } a''8^\tweak extra-offset #'(0 . 0.34) ^.-\tweak extra-offset #'(0.069 . 0.412) ^5] |
          \once \override Beam.positions = #'(-3.39 . -1.81) b'8^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0.069 . -0.343) ^1[ \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 fis''8^3 \revert Fingering.font-size } g''8^\tweak extra-offset #'(0 . 0) ^.^4] d''8^\tweak extra-offset #'(0 . 0) ^.^1[ \acciaccatura { \once \override Stem.length = #3.4 \override Fingering.font-size = #-5 ais''8^3 \revert Fingering.font-size } b''8^\tweak extra-offset #'(0 . 0) ^.^5] |
          \once \override Beam.positions = #'(-2.21 . -3.60) g''8^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(0.37 . 0.4) ^>^4[ g'^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(-0.07 . -1.56) ^>] \ottava #0 r4 |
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
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          } \ottava #0
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \key g \major \repeat volta 2 { \autoBeamOff \stemDown <g, b, d>8^\tweak extra-offset #'(0 . 0.49) ^. r <fis, a, d>^\tweak extra-offset #'(0 . 0.49) ^. r |
          \stemDown <g, b, d>8^\tweak extra-offset #'(0 . 0.52) ^. r <d, fis, c>^\tweak extra-offset #'(0 . 0.43) ^. r |
          \stemDown <g, b,>8^\tweak extra-offset #'(0 . 0.6) ^. r <fis, c d>^\tweak extra-offset #'(0 . 0.46) ^. r |
          \stemDown <g, b, d>8^\tweak extra-offset #'(0 . 0.49) ^. r r4 |
          \stemDown <fis, a, d>8^\tweak extra-offset #'(0 . 0.51) ^. r <fis, a, d>^\tweak extra-offset #'(0 . 0.58) ^. r |
          \stemDown <g, b, d>8^\tweak extra-offset #'(0 . 0.4) ^. r <g, b, d>^\tweak extra-offset #'(0 . 0) ^. r |
          \stemDown <d, fis,>8^\tweak extra-offset #'(0 . 0) ^. r <d, g,>^\tweak extra-offset #'(0 . 0.33) ^. r |
          \stemDown <d, fis,>8^\tweak extra-offset #'(0 . 0) ^. r r4 |
          \clef treble \stemUp <a, e g>4 \shape #'(((0.63 . 0.23) (0.42 . 0.88) (-1.37 . -0.12) (-0.00 . 0.55)) ((1.35 . -0.12) (1.58 . -0.06) (0.30 . 0.55) (-0.12 . 0.01))) Slur <a, e g>_( |
          \stemUp <d fis>2) |
          \stemUp <a, e g>4 \shape #'((0.81 . -0.08) (2.90 . -0.23) (-2.07 . -0.33) (-0.35 . -0.22)) Slur <a, e g>_( |
          \stemUp <d fis>2) |
          \clef bass \stemUp <a,, d, fis,>4-\tweak extra-offset #'(-0.041 . 0.453) _1-\tweak extra-offset #'(-0.041 . 0.453) _2-\tweak extra-offset #'(-0.041 . 0.453) _5 <a,, d, fis,> |
          \stemDown <a,, cis, g,>4^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.069 . -0.481) _1-\tweak extra-offset #'(-0.069 . -0.481) _3-\tweak extra-offset #'(-0.069 . -0.481) _5 \shape #'((0.78 . -0.91) (-0.20 . -1.64) (0.72 . 0.15) (0.05 . -0.70)) Slur <a,, cis, g,>^( |
          \stemDown <d, fis,>8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.192 . 0.481) _1-\tweak extra-offset #'(-0.192 . 0.481) _2 r <a,, cis, e, g,>^\tweak extra-offset #'(0 . 0) ^. r |
          \stemDown <d, fis,>8^\tweak extra-offset #'(0 . 0) ^. r r4 |
          } \repeat volta 2 { \voiceOne \grace s16 \clef treble \oneVoice \stemUp r8 \once \override Beam.positions = #'(2.21 . 2.21) <fis a>^\tweak extra-offset #'(-0.53 . 0.15) ^.[ <fis a>^\tweak extra-offset #'(-0.53 . 0.18) ^. <fis a>^\tweak extra-offset #'(-0.53 . 0.27) ^.] |
          \oneVoice \stemUp r8 \once \override Beam.positions = #'(2.11 . 2.21) <fis ais>^\tweak extra-offset #'(-0.53 . 0.14) ^.[ <fis ais>^\tweak extra-offset #'(-0.53 . 0.15) ^. <fis ais>^\tweak extra-offset #'(-0.53 . 0.16) ^.] |
          \oneVoice \stemUp r8 \once \override Beam.positions = #'(2.70 . 2.70) <g b>^\tweak extra-offset #'(-0.53 . 0.1) ^.[ <g b>^\tweak extra-offset #'(-0.53 . 0.1) ^. <g b>^\tweak extra-offset #'(-0.53 . 0.14) ^.] |
          \stemUp \once \override Beam.positions = #'(2.50 . 2.90) d8[ <fis ais>^\tweak extra-offset #'(-0.53 . 0.14) ^. d <g b>^\tweak extra-offset #'(-0.53 . 0.14) ^.] |
          \oneVoice \stemUp r8 \once \override Beam.positions = #'(3.10 . 3.20) <a! c'>^\tweak extra-offset #'(-0.53 . 0.14) ^.[ <a c'>^\tweak extra-offset #'(-0.53 . 0.03) ^. <a c'>^\tweak extra-offset #'(-0.53 . 0.14) ^.] |
          \oneVoice \stemUp r8 <g b>^\tweak extra-offset #'(-0.53 . 0.03) ^.[ <g b>^\tweak extra-offset #'(-0.53 . 0.04) ^. <g b>^\tweak extra-offset #'(-0.53 . 0.14) ^.] |
          \oneVoice \stemUp r8 \once \override Beam.positions = #'(2.21 . 2.31) <fis a>^\tweak extra-offset #'(-0.53 . 0.18) ^.[ <fis a>^\tweak extra-offset #'(-0.53 . 0.29) ^. <fis a>^\tweak extra-offset #'(-0.53 . 0.2) ^.] |
          \oneVoice \stemUp r8 \once \override Beam.positions = #'(2.21 . 2.21) <fis a>^\tweak extra-offset #'(-0.53 . 0.13) ^.[ <fis a>^\tweak extra-offset #'(-0.53 . 0.07) ^. <fis a>^\tweak extra-offset #'(-0.53 . 0.14) ^.] |
          \oneVoice \stemUp <d fis a>8_\tweak extra-offset #'(0 . -0.83) _. r <d fis a>_\tweak extra-offset #'(0 . -0.66) _. r |
          \oneVoice \stemUp <d a c'>8_\tweak extra-offset #'(0 . -0.66) _. r <d a c'>_\tweak extra-offset #'(0 . -0.63) _. r |
          \oneVoice \stemUp <d g b>8_\tweak extra-offset #'(0 . -0.56) _. r <d g b>_\tweak extra-offset #'(0 . -0.56) _. r |
          \oneVoice \stemUp <d g b>8_\tweak extra-offset #'(0 . -0.6) _. r <d g b>_\tweak extra-offset #'(0 . -0.44) _. r |
          \stemUp \once \override Beam.positions = #'(2.41 . 2.21) <d g a>8_\tweak extra-offset #'(0 . -0.55) _.[ <d g a>_\tweak extra-offset #'(0 . -0.51) _. <d g a>_\tweak extra-offset #'(0 . -0.66) _. <d g a>_\tweak extra-offset #'(0 . -0.66) _.] |
          \stemUp \once \override Beam.positions = #'(2.21 . 2.11) <d g a>8_\tweak extra-offset #'(0 . -0.71) _.[ <d g a>_\tweak extra-offset #'(0 . -0.6) _. <d g a>_\tweak extra-offset #'(0 . -0.71) _. <d g a>_\tweak extra-offset #'(0 . -0.7) _.] |
          \stemUp <d fis a>8_\tweak extra-offset #'(0 . -0.59) _. r r4 |
          \clef bass R2 |
          \voiceOne \oneVoice \stemDown \once \override Beam.positions = #'(-1.21 . -1.09) \shape #'((0.76 . -0.51) (-0.47 . 0.91) (2.94 . 0.06) (-0.47 . -0.08)) Slur g,8^([ d b, d] |
          \stemDown \once \override Beam.positions = #'(-1.21 . -1.29) g,8[ d b, d]) |
          \stemDown \once \override Beam.positions = #'(-3.61 . -2.29) \shape #'((0.89 . 0.56) (-0.63 . 1.58) (0.26 . 1.60) (-0.02 . -0.37)) Slur c,8^([ e, g, e,] |
          \stemDown \once \override Beam.positions = #'(-3.60 . -2.69) c,8[ e, g, e,]) |
          \stemDown \once \override Beam.positions = #'(-3.00 . -1.89) \shape #'(((1.18 . -0.14) (-0.06 . -0.30) (-3.11 . 0.42) (-0.06 . -1.63)) ((0.04 . 1.83) (-1.25 . 0.78) (-3.12 . 0.75) (0.27 . -0.60))) Slur d,8^([ <g, b,>] d,[ <g, b,>] |
          \stemDown \once \override Beam.positions = #'(-3.31 . -1.89) d,8[ <fis, a,>] \once \override Beam.positions = #'(-3.31 . -2.19) d,[ <fis, a,>] |
          \oneVoice \stemDown <g, b,>8)^\tweak extra-offset #'(0 . 0) ^. r <g, b,>^\tweak extra-offset #'(0 . 0.42) ^. r |
          \stemDown <d, a,>8^\tweak extra-offset #'(0 . 0.46) ^. r <d, a,>^\tweak extra-offset #'(0 . 0.34) ^. r |
          \stemDown \once \override Beam.positions = #'(-3.81 . -2.51) \shape #'(((0.37 . -0.68) (-3.16 . 1.20) (2.44 . -0.05) (-0.06 . -0.15)) ((0.03 . -0.74) (-2.74 . 0.82) (3.96 . 2.10) (0.47 . 0.38))) Slur b,,16^([ g, d, g,] \once \override Beam.positions = #'(-3.71 . -2.61) b,,[ g, d, g,] |
          \stemDown b,,16[ g, d, g,] \once \override Beam.positions = #'(-3.81 . -2.61) b,,[ g, d, g,] |
          \stemDown \once \override Beam.positions = #'(-3.51 . -2.50) c,16[ g, e, g,] \once \override Beam.positions = #'(-3.61 . -2.40) c,[ g, e, g,] |
          \stemDown \once \override Beam.positions = #'(-3.61 . -2.50) c,16[ g, e, g,] \once \override Beam.positions = #'(-3.41 . -2.30) c,[ g, e, g,] |
          \stemDown \once \override Beam.positions = #'(-3.10 . -2.01) d,16[ b, g, b,] \once \override Beam.positions = #'(-3.10 . -2.01) d,[ b, g, b,] |
          \stemDown \once \override Beam.positions = #'(-3.01 . -2.10) d,16[ a, fis, a,] \once \override Beam.positions = #'(-3.00 . -1.90) d,[ c a, c] |
          \stemDown \once \override Beam.positions = #'(-2.01 . -0.80) g,16[ d b, d] \once \override Beam.positions = #'(-2.01 . -0.80) g,[ d b, d] |
          \stemDown <g, b,>8)^\tweak extra-offset #'(0 . 0) ^. r g^\tweak extra-offset #'(0 . 0) ^. r |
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
          } \repeat volta 2 { \voiceTwo \grace s16 d2 |
          d2 |
          d2 |
          d4 d |
          d2 |
          d2 |
          d2 |
          d2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          s2 |
          \once \mergeDifferentlyHeadedOn \stemUp g,2 |
          \once \mergeDifferentlyHeadedOn \stemUp g,2 |
          \once \mergeDifferentlyHeadedOn \stemUp c,2 |
          \once \mergeDifferentlyHeadedOn \stemUp c,2 |
          \stemUp d,4 d, |
          \stemUp d,4 d, |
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
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
