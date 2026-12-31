\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 11, pages 18 and 19 of the print.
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

#(set-global-staff-size 21.48)

\paper {
  first-page-number = 18
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #-0.67 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.08 } } % printed page number
  evenHeaderMarkup = \markup \lower #1.16 \fill-line { \concat { \hspace #-0.47 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #1.88 \fill-line { \concat { \hspace #0.83 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #1.24 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 4.79\mm
  bottom-margin = 12.95\mm
  left-margin = 16.76\mm
  right-margin = 13.58\mm
  indent = 14.05\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "11." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 6/8 \clef treble \key g \major \once \override Score.MetronomeMark.extra-offset = #'(-0.35 . 0.26) \tempo \markup \concat { \bold "Molto vivace." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4.} #1 \fontsize #-1 " = 66.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.23) (Y-offset . 4.46) (alignment-distances . (11.08))) \euterpes-bars "51.68 95.46" \euterpes-places "10.21 12.11 14.01 15.91 17.97 20.01 21.91 23.91 25.71 31.19 33.11 35.11 37.11 38.88 40.91 42.91 44.81 46.9 | 53.88 55.69 57.67 59.48 61.64 63.54 65.43 67.42 69.5 75.19 76.91 78.8 80.79 82.95 84.67 86.74 88.73 90.72" \autoBeamOff  \stemDown r32-\tweak extra-offset #'(-0.55 . -1.27) \f \once \override Beam.positions = #'(-4.50 . -3.31) \shape #'((-0.00 . 1.67) (4.08 . 2.88) (1.94 . -0.21) (0.28 . -0.23)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . 1.4) g-\tweak extra-offset #'(0.137 . -1.991) -1^([-\tweak extra-offset #'(-0.01 . 0.25) \< a b-\tweak extra-offset #'(0.069 . -1.167) -3] \once \override Beam.positions = #'(-2.91 . -2.01) c'-\tweak extra-offset #'(0 . -1.304) -1[ d' e' fis'\!] g'8^5)^\tweak extra-offset #'(0 . 0.46) ^.-\tweak extra-offset #'(-0.65 . -0.58) \sf r32 \once \override Beam.positions = #'(-3.40 . -2.61) \shape #'((-0.25 . 1.40) (3.96 . 3.33) (1.47 . -0.19) (-0.01 . 0.32)) Slur \once \override Hairpin.shorten-pair = #'(0.1 . 1.0) b-\tweak extra-offset #'(0.069 . -1.098) -1^([-\tweak extra-offset #'(0 . -0.75) \< c' d'-\tweak extra-offset #'(0 . -1.579) -3] \once \override Beam.positions = #'(-2.51 . -1.01) e'-1[ fis' g' a'\!] b'8)^\tweak extra-offset #'(0 . 0.41) ^.-\tweak extra-offset #'(-0.82 . -0.72) \sf |
          r32 \once \override Beam.positions = #'(-2.30 . -2.01) \shape #'((0.09 . 1.29) (2.84 . 2.37) (0.07 . 0.45) (0.03 . 0.40)) Slur \once \override Hairpin.shorten-pair = #'(0.1 . 1.2) \once \override Hairpin.height = #0.60 d'-\tweak extra-offset #'(0.069 . -0.618) -1^([-\tweak extra-offset #'(0 . -0.95) \< e' fis'-3] \once \override Beam.positions = #'(-1.30 . -0.21) g'-1[ a' b' c''\!] d''8)^\tweak extra-offset #'(0 . 0.47) ^.-\tweak extra-offset #'(-0.69 . -0.65) \sf r32 \once \override Beam.positions = #'(-1.40 . -0.41) \shape #'((0.11 . 0.61) (2.89 . 2.19) (1.89 . 0.17) (0.32 . -0.16)) Slur \once \override Hairpin.shorten-pair = #'(0.3 . 1.4) \once \override Hairpin.height = #0.60 g'^([-\tweak extra-offset #'(0 . -1.17) \< a' b'-3] \once \override Beam.positions = #'(-1.11 . -0.01) c''-1[ d'' e'' fis''\!] g''8)^\tweak extra-offset #'(0 . 0.44) ^.-\tweak extra-offset #'(-0.82 . -1) \sf |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.23) (Y-offset . 31.64) (alignment-distances . (11.13))) \euterpes-bars "53.56 102.9" \euterpes-places "8.804 10.66 12.61 14.75 16.96 19 21.31 23.26 25.29 31.3 33.16 35.56 37.68 39.72 41.76 43.98 45.93 48.06 | 55.58 57.53 59.48 61.43 63.46 65.4 67.35 69.3 71.25 73.2 75.14 77.27 79.21 81.16 83.11 85.06 87.09 89.04 91.08 93.03 94.97 96.91 98.86 100.9" \oneVoice r32 \once \override Beam.positions = #'(-0.11 . -0.91) \shape #'((0.71 . -0.09) (0.41 . -0.59) (-2.88 . 1.76) (0.35 . -0.12)) Slur \once \override Hairpin.shorten-pair = #'(0.2 . 0.7) \once \override Hairpin.height = #0.60 a''-\tweak extra-offset #'(0.206 . -0.412) -5^([-\tweak extra-offset #'(0 . -1.38) \< g'' fis''] \once \override Beam.positions = #'(-0.11 . -1.11) e''[ d''-1 c''-3 b'\!] a'8)^\tweak extra-offset #'(0 . 0.47) ^.-\tweak extra-offset #'(-0.79 . -1.06) \sf r32 \once \override Beam.positions = #'(-0.11 . -0.81) \shape #'((0.72 . 0.09) (-0.24 . -0.75) (-3.56 . 1.58) (-0.45 . 0.29)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . -0.5) d''-5^([-\tweak extra-offset #'(-1.94 . -1.05) \< c'' b'] \once \override Beam.positions = #'(-1.11 . -2.41) a'[ g'-1 fis'-3 e'\!] d'8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.76 . -0.72) \sf |
          \oneVoice \stemDown r32-\tweak extra-offset #'(-0.45 . -1.13) \sf \override Staff.OttavaBracket.font-size = #-1 \override Staff.OttavaBracket.dash-fraction = #0.1 \override Staff.OttavaBracket.dash-period = #0.62 \override Staff.OttavaBracket.thickness = #1.3 \override Staff.OttavaBracket.dashed-edge = ##t \once \override Staff.OttavaBracket.shorten-pair = #'(-1.70 . -0.59) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.63) \once \alterBroken extra-offset #'((0 . -1.78)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'((0.07 . -0.63) (2.26 . 1.02) (-3.21 . 2.22) (-0.61 . 0.67)) Slur d'''-5^([ c''' b''] \ottava #0 \once \override Beam.positions = #'(-0.11 . -0.81) a''[ g''-\tweak extra-offset #'(0.137 . -0.824) -1 fis''-\tweak extra-offset #'(0.137 . -1.373) -4 e''] \once \override Beam.positions = #'(-0.11 . -1.11) d''[ c''-1 b'-3 a'] \once \override Beam.positions = #'(-1.61 . -2.21) g'[ fis'-4 e' d'] \once \override Beam.positions = #'(-3.20 . -4.20) c'-\tweak extra-offset #'(0.069 . -0.549) -1[ b-\tweak extra-offset #'(0.069 . -0.824) -3 a-\tweak extra-offset #'(-0.069 . -1.03) -2 g-\tweak extra-offset #'(-0.069 . -1.785) -1] \once \override Beam.positions = #'(-4.61 . -3.40) fis-\tweak extra-offset #'(0.137 . -2.197) -2[ a-\tweak extra-offset #'(0.137 . -1.854) -1 d'-\tweak extra-offset #'(0.069 . -1.442) -4 c'-\tweak extra-offset #'(0.275 . -1.236) -3]) |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.23) (Y-offset . 61.30) (alignment-distances . (11.02))) \euterpes-bars "56.94 102.9" \euterpes-places "8.407 10.82 13.02 15.22 17.46 19.73 22.03 24.22 26.3 32.54 34.84 37.04 40.55 42.55 44.85 47.14 49.44 51.65 | 58.78 60.76 62.93 65.1 68.26 70.24 72.23 74.3 76.46 82.07 83.87 86.13 88.2 90.28 92.18 94.25 96.42 98.76" \oneVoice r32 \once \override Beam.positions = #'(-3.30 . -2.41) \shape #'((-0.33 . 1.44) (3.23 . 1.63) (-0.78 . 0.35) (0.40 . 0.05)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . 1.2) \once \override Hairpin.height = #0.60 b-\tweak extra-offset #'(0 . -1.098) -1^([-\tweak extra-offset #'(-0.14 . -0.5) \< c' d'-\tweak extra-offset #'(0 . -1.785) -3] \once \override Beam.positions = #'(-2.41 . -1.01) e'-1[ fis' g' a'\!] b'8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.58 . -0.58) \sf r32 \once \override Beam.positions = #'(-4.01 . -3.20) \shape #'((0.29 . 1.66) (4.02 . 2.71) (2.25 . 0.11) (0.36 . 0.08)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . 1.2) a-\tweak extra-offset #'(0 . -1.648) -1^([-\tweak extra-offset #'(-0.07 . -0.17) \< b cis'-\tweak extra-offset #'(0 . -1.785) -3] \once \override Beam.positions = #'(-2.71 . -2.01) d'-\tweak extra-offset #'(0.137 . -1.854) -1[ e' fis' g'\!] a'8)^\tweak extra-offset #'(0 . 0.53) ^.-\tweak extra-offset #'(-0.79 . -0.86) \sf |
          r32 \once \override Beam.positions = #'(-1.30 . -1.01) \shape #'((0.91 . 0.20) (3.03 . 0.90) (-2.07 . -0.70) (-0.07 . -0.57)) Slur \once \override Hairpin.shorten-pair = #'(0.1 . 1.1) \once \override Hairpin.height = #0.60 g'-\tweak extra-offset #'(0.069 . -0.686) -1^([-\tweak extra-offset #'(0 . -1.17) \< a' b'] \once \override Beam.positions = #'(-0.41 . -0.21) cis''-4[ d''-1 e'' fis''\!] g''8^4)^\tweak extra-offset #'(0 . 0.42) ^.-\tweak extra-offset #'(-0.69 . -1.06) \sf r32 \once \override Beam.positions = #'(-1.90 . -1.11) \shape #'((-0.05 . 1.18) (3.12 . 1.89) (-1.58 . 0.13) (0.45 . -0.13)) Slur \once \override Hairpin.shorten-pair = #'(0.1 . 0.9) \once \override Hairpin.height = #0.60 fis'-\tweak extra-offset #'(0.137 . -0.824) -2^([-\tweak extra-offset #'(0 . -1.75) \< g'-\tweak extra-offset #'(0.069 . -1.51) -1 a'] \once \override Beam.positions = #'(-0.81 . -0.01) b'[ cis''-4 d''-1 e''\!] fis''8)^\tweak extra-offset #'(0 . 0.47) ^.-\tweak extra-offset #'(-0.62 . -1.34) \sf |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.23) (Y-offset . 89.13) (alignment-distances . (10.76))) \euterpes-bars "62.28 101.5" \euterpes-places "8.523 10.67 12.69 14.71 16.93 18.95 22.39 24.31 26.43 28.56 30.58 32.61 34.83 38.17 40.19 42.31 44.33 46.47 48.59 50.71 53.84 55.97 58.19 60.31 | 64.35 66.56 68.57 70.69 72.8 74.9 78.22 80.33 82.42 84.53 86.55 88.75 90.7 94.98 98.89" r32-\tweak extra-offset #'(-0.86 . -1.51) \sf \once \override Beam.positions = #'(-0.11 . -0.81) \shape #'((1.16 . -0.03) (10.53 . 0.21) (-10.22 . 2.75) (0.19 . -0.48)) Slur a''-5^([ g'' fis''] \once \override Beam.positions = #'(-0.11 . -0.91) e''[ d''-1 cis''-4 b'] \once \override Beam.positions = #'(-1.01 . -1.91) a'[ g'-1 fis'-3 e'] \once \override Beam.positions = #'(-2.30 . -3.31) d'-\tweak extra-offset #'(0.069 . -0.343) -1[ cis'-\tweak extra-offset #'(-0.069 . -0.481) -4 b a] \stemUp \once \override Beam.positions = #'(2.21 . 1.61) g-\tweak extra-offset #'(0.961 . -0.137) ^1[ fis-\tweak extra-offset #'(0.618 . -0.069) ^3 e d] \once \override Beam.positions = #'(1.21 . 1.31) cis-\tweak extra-offset #'(0.755 . -0.549) ^2[ d e cis] |
          \once \override Beam.positions = #'(1.51 . 2.11) d-\tweak extra-offset #'(0.755 . -0.343) ^1[ e fis^3 g^1] \stemDown \once \override Beam.positions = #'(-3.60 . -2.50) a[ b cis'-\tweak extra-offset #'(0 . -0.481) -4 d'-1] e'[ fis' g' a'-5] d'8)^\tweak extra-offset #'(0 . 0) ^. r r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.23) (Y-offset . 118.65) (alignment-distances . (11.13))) \euterpes-bars "52.04 102.9" \euterpes-places "10.01 12.21 14.11 16.21 17.97 20.22 22.22 24.22 25.92 31.23 33.33 35.33 37.33 39.33 41.24 43.34 45.33 47.19 | 54.24 56.25 58.26 60.27 62.28 64.3 66.31 68.32 72.22 74.05 76.15 77.98 79.91 81.74 83.75 85.67 87.59 89.61 91.62 93.54 95.37 97.38 99.22 101.2" <a' c''!>8^2^4[^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.41 . -1.1) \f-\tweak extra-offset #'(-0.14 . -0.93) \< <a' c''>^\tweak extra-offset #'(0 . 0.31) ^. <a' c''>]^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.48 . -1.24) \sf \once \override Hairpin.shorten-pair = #'(2.1 . 0.5) \once \override Hairpin.height = #0.50 <g' b'>^1^3[^\tweak extra-offset #'(0 . 0.32) ^.-\tweak extra-offset #'(0 . -0.82) \< <g' b'>^\tweak extra-offset #'(0 . 0.41) ^. <g' b'>]^\tweak extra-offset #'(0 . 0.46) ^.-\tweak extra-offset #'(-0.14 . -0.89) \sf |
          <fis' a'>8^2^4^\tweak extra-offset #'(0 . 0.32) ^. r r \once \override Staff.OttavaBracket.shorten-pair = #'(-1.90 . -1.83) \once \override Staff.OttavaBracket.edge-height = #'(0 . 2.05) \once \alterBroken extra-offset #'((0 . -1.61)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" \shape #'(((0.55 . -0.08) (-0.82 . -0.88) (-3.30 . 2.74) (-0.01 . 1.46)) ((-0.11 . 1.10) (0.18 . 0.75) (0.03 . 0.53) (0.11 . 0.60))) Slur c'''32-\tweak extra-offset #'(0 . 0.549) -4^([-\tweak extra-offset #'(-0.24 . -0.82) \f b'' a'' g''] \once \override Beam.positions = #'(-2.01 . -2.71) fis''-4[ e'' d'' c''-\tweak extra-offset #'(0.069 . -0.755) -1] \once \override Beam.positions = #'(-4.01 . -4.10) b'-\tweak extra-offset #'(-0.069 . -1.03) -2[ a' b' c''-\tweak extra-offset #'(0.069 . -1.098) -3] |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.26) (Y-offset . 2.49) (alignment-distances . (11.15))) \euterpes-bars "48.94 103.01" \euterpes-places "7.554 9.525 11.41 13.31 14.99 17.09 18.88 21.07 22.89 28.09 30.22 32.01 33.99 35.98 37.87 39.66 41.66 43.55 | 50.35 52.5 54.47 56.35 61 62.97 65.03 66.73 68.88 70.84 72.73 74.69 77.29 79.25 81.14 82.84 84.98 86.95 88.92 91.79 93.84 95.9 98.04 100.2" \ottava #0 \once \override Beam.positions = #'(0.30 . 0.10) \once \override Hairpin.shorten-pair = #'(1.7 . 0.6) \once \override Hairpin.height = #0.75 <b' d''>8)[^\tweak extra-offset #'(0 . 0.66) ^.-\tweak extra-offset #'(0 . -0.7) \< <b' d''>^\tweak extra-offset #'(0 . 0.79) ^. <b' d''>]^\tweak extra-offset #'(0 . 0.58) ^.-\tweak extra-offset #'(-0.31 . -0.58) \sf \once \override Beam.positions = #'(-0.20 . -0.20) \once \override Hairpin.shorten-pair = #'(2.3 . 0.4) <a' c''>[^\tweak extra-offset #'(0 . 0.43) ^.-\tweak extra-offset #'(0 . -0.3) \< <a' c''>^\tweak extra-offset #'(0 . 0.39) ^. <a' c''>]^\tweak extra-offset #'(0 . 0) ^.\sf |
          <g' b'>8^\tweak extra-offset #'(0 . 0.42) ^. r r \once \override Beam.positions = #'(-0.21 . -0.61) \shape #'((0.51 . -0.17) (2.53 . -0.01) (-2.86 . 2.45) (0.28 . 1.05)) Slur f''!32-5^([-\tweak extra-offset #'(-0.58 . -1.13) \sf e'' d'' c''] \once \override Beam.positions = #'(-1.00 . -2.21) b'-1[ a'-4 g'-3 f'!-2] \once \override Beam.positions = #'(-2.41 . -2.10) e'-1[ f'-2 g'-\tweak extra-offset #'(0.137 . -0.892) -3 f'-\tweak extra-offset #'(0 . -0.618) -2]) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.26) (Y-offset . 30.96) (alignment-distances . (10.93))) \euterpes-bars "55.58 103.01" \euterpes-places "7.583 9.963 12.65 14.85 17.14 19.23 21.42 23.61 25.81 31.79 34.87 37.06 39.26 41.45 43.64 45.83 47.92 50.13 | 57.29 59.58 61.67 63.97 66.16 68.25 70.34 72.73 74.83 80.71 82.7 85 87.19 89.28 91.38 93.67 95.76 98.05" r32 \once \override Beam.positions = #'(-2.10 . -1.11) \shape #'((0.12 . 0.70) (3.37 . 1.79) (0.08 . 0.14) (0.25 . -0.31)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . 0.8) e'-\tweak extra-offset #'(0 . -0.892) -1^([-\tweak extra-offset #'(-0.28 . -1.75) \< f'! g'-3] \once \override Beam.positions = #'(-1.31 . -0.01) a'-1[ b' c'' d''\!] e''8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.65 . -1.61) \sf r32 \once \override Beam.positions = #'(-1.90 . -1.11) \shape #'((0.47 . 1.44) (4.75 . 1.97) (-0.44 . -1.11) (-0.16 . -0.87)) Slur \once \override Hairpin.shorten-pair = #'(0.3 . 0.8) \once \override Hairpin.height = #0.60 fis'!-\tweak extra-offset #'(0.069 . -0.343) -2^([-\tweak extra-offset #'(0 . -1.75) \< g'-\tweak extra-offset #'(0.069 . -1.304) -1 a'] \once \override Beam.positions = #'(-0.91 . -0.01) b'-3[ c''-1 d'' e''\!] fis''8^4)^\tweak extra-offset #'(0 . 0.3) ^.-\tweak extra-offset #'(-0.41 . -1.54) \sf |
          r32 \once \override Beam.positions = #'(-1.40 . -0.51) \shape #'((0.12 . 1.08) (4.21 . 2.52) (0.68 . -0.18) (0.17 . 0.17)) Slur \once \override Hairpin.shorten-pair = #'(0.0 . 1.1) \once \override Hairpin.height = #0.60 g'-\tweak extra-offset #'(0 . -0.549) -1^([-\tweak extra-offset #'(-0.09 . -1.75) \< a' b'-3] \once \override Beam.positions = #'(-1.41 . -0.31) c''-1[ d'' e'' fis''\!] g''8)^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.62 . -1.68) \sf r32 \once \override Beam.positions = #'(-2.41 . -1.21) \shape #'((0.09 . 1.27) (4.54 . 3.09) (2.14 . -0.27) (0.31 . -0.10)) Slur \once \override Hairpin.shorten-pair = #'(0.1 . 0.6) \once \override Hairpin.height = #0.75 e'-\tweak extra-offset #'(0.137 . -0.618) -1^([-\tweak extra-offset #'(0 . -2.05) \< fis'-\tweak extra-offset #'(0.137 . -1.373) -2 g'-3] \once \override Beam.positions = #'(-1.21 . -0.01) a'-1[ b' c'' d''\!] e''8)^\tweak extra-offset #'(0 . 0.46) ^.-\tweak extra-offset #'(-0.41 . -1.41) \sf |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.26) (Y-offset . 56.73) (alignment-distances . (10.89))) \euterpes-bars "53.85 102.9" \euterpes-places "7.768 9.472 11.48 13.38 15.38 17.39 19.19 21.19 23.1 25 26.82 28.72 30.72 32.63 34.53 36.53 38.34 40.25 42.26 44.16 45.86 47.97 49.87 51.77 | 55.89 57.88 59.86 61.76 63.65 65.54 67.53 69.43 71.32 73.21 75.21 77.2 78.99 80.98 82.88 84.67 86.67 88.65 90.55 92.74 94.73 96.72 98.82 100.9" r32-\tweak extra-offset #'(-0.82 . -0.86) \ff \once \override Beam.positions = #'(-2.40 . -2.01) \shape #'(((0.37 . -0.64) (-0.02 . 1.90) (-5.93 . 8.13) (0.06 . 2.99)) ((0.03 . -0.08) (2.39 . 1.48) (-5.19 . 5.38) (-0.32 . -0.13)) ((0.11 . 5.57) (-1.94 . 1.93) (-9.51 . 2.86) (0.27 . -1.16))) Slur d'-\tweak extra-offset #'(0.206 . -0.343) -1^([ e' fis'] \once \override Beam.positions = #'(-1.30 . -0.81) g'-1[ a' b'-\tweak extra-offset #'(0.137 . -1.304) -3 c''-\tweak extra-offset #'(0.069 . -0.755) -1] \once \override Staff.OttavaBracket.shorten-pair = #'(-1.10 . -0.92) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.39) \once \alterBroken extra-offset #'((0 . -0.75)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" d''[ e'' fis''-4 g''-1] \once \override Beam.positions = #'(-1.11 . -0.21) a''[-\tweak extra-offset #'(-0.62 . -1.34) \sf b'' c''' d'''-5] \once \override Beam.positions = #'(-0.31 . -1.50) c'''[ b'' a'' g''] \once \override Beam.positions = #'(-2.01 . -2.91) fis''-4[ e'' d'' c''] |
          \ottava #0 \once \override Beam.positions = #'(-1.11 . -1.59) b'-\tweak extra-offset #'(0.206 . -0.343) -3[ a' g' fis'-4] \once \override Beam.positions = #'(-2.11 . -3.30) e'[ d' c' b-\tweak extra-offset #'(0 . -0.892) -3] \stemUp \once \override Beam.positions = #'(2.61 . 2.01) a_\tweak extra-offset #'(-0.17 . -1.68) _\markup{\italic"dim."}[ g fis-\tweak extra-offset #'(0.185 . -1.219) ^3 e] \once \override Beam.positions = #'(1.21 . 2.21) d-\tweak extra-offset #'(0.549 . -1.991) ^1[ e fis g-\tweak extra-offset #'(0 . -0.758) ^1] \stemDown \once \override Beam.positions = #'(-3.71 . -3.30) a[ b c' b] d'-5[ c' b a] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.26) (Y-offset . 84.74) (alignment-distances . (10.97))) \euterpes-bars "54.06 103.01" \euterpes-places "7.491 9.549 11.44 13.31 15.38 17.25 19.14 21.02 23.08 24.96 26.84 28.72 30.78 32.66 34.63 36.52 38.4 40.28 42.16 44.22 46.1 48.07 49.95 51.83 | 55.95 57.89 59.82 61.67 63.61 65.55 67.48 69.42 71.36 73.29 75.23 77.16 79.02 80.95 82.89 84.73 86.76 88.7 90.72 92.75 94.87 96.81 98.92 101" \oneVoice \stemDown \once \override Beam.positions = #'(-3.70 . -3.00) g-\tweak extra-offset #'(-0.069 . -1.854) -1[-\tweak extra-offset #'(-0.86 . 0.1) \p_\tweak extra-offset #'(2.13 . 2.68) _\markup{\italic"leggiero"} a b-\tweak extra-offset #'(0 . -0.961) -3 c'-\tweak extra-offset #'(0.137 . -0.549) -1] \once \override Beam.positions = #'(-2.41 . -2.11) d'[ e' fis'-4 g'-1] \once \override Beam.positions = #'(-0.91 . -0.11) a'[ b' c'' d''-5] \once \override Beam.positions = #'(-0.31 . -1.50) c''[ b' a' g'] \once \override Beam.positions = #'(-2.21 . -2.91) fis'-4[ e' d' c'] \stemUp \once \override Beam.positions = #'(2.50 . 1.81) b-\tweak extra-offset #'(0.618 . 0) ^3[ a g^1 fis^2] |
          \stemDown \once \override Beam.positions = #'(-4.30 . -3.30) g-\tweak extra-offset #'(-0.069 . -1.03) -1[ a b c'-\tweak extra-offset #'(0 . -0.549) -1] \once \override Beam.positions = #'(-2.81 . -2.11) d'[ e' fis' g'-1] \once \override Beam.positions = #'(-1.11 . -0.21) a'[ b' c'' d''] \once \override Beam.positions = #'(-0.81 . -1.40) c''[ b' a' g'] \once \override Beam.positions = #'(-2.01 . -3.31) fis'[ e' d' c'] \stemUp \once \override Beam.positions = #'(3.40 . 2.11) b[ a g fis] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.26) (Y-offset . 111.96) (alignment-distances . (11.03))) \euterpes-bars "60.62 101.55" \euterpes-places "7.501 9.696 11.89 14.08 16.28 18.57 20.67 22.95 25.15 27.44 29.63 31.83 34.02 36.22 38.41 40.71 43 45.1 47.29 49.37 51.67 53.96 56.17 58.26 | 62.93 65.07 67.22 69.53 71.67 74.09 76.14 78.28 80.51 82.65 84.98 87.12 89.25 93.88 98.68" \oneVoice \stemDown \once \override Beam.positions = #'(-4.10 . -3.00) g-\tweak extra-offset #'(0 . -1.854) -1[_\tweak extra-offset #'(-0.38 . -0.31) _\markup{\italic"cresc."} a b-\tweak extra-offset #'(0 . -1.373) -3 c'-\tweak extra-offset #'(0 . -1.51) -1] \once \override Beam.positions = #'(-2.41 . -1.61) d'[ e' fis' g'-\tweak extra-offset #'(0.137 . -1.51) -5] \once \override Beam.positions = #'(-2.31 . -2.31) fis'-3[ d'-\tweak extra-offset #'(0 . -0.481) -1 e'-2 fis'-3] \once \override Beam.positions = #'(-1.40 . -0.11) g'-1[ a' b'-3 c''-1] \once \override Beam.positions = #'(-1.21 . -0.11) d''[ e'' fis'' g''-5] \once \override Beam.positions = #'(-0.31 . -0.31) fis''-\tweak extra-offset #'(0.069 . -0.824) -3[ d'' e'' fis''] |
          \once \override Staff.OttavaBracket.shorten-pair = #'(-1.90 . -0.71) \once \override Staff.OttavaBracket.edge-height = #'(0 . 3.23) \once \alterBroken extra-offset #'((0 . -1.63)) Staff.OttavaBracket \ottava #1 \set Staff.ottavation = \markup \with-dimensions #'(0 . 1) #'(0 . 0) \lower #1.1 "8" g''-1[-\tweak extra-offset #'(-0.62 . -1.37) \ff d'''-5 c''' b''] \ottava #0 \once \override Beam.positions = #'(-0.11 . -0.51) a''[ g'' fis''-\tweak extra-offset #'(0.069 . -0.961) -4 e''] \once \override Beam.positions = #'(-0.01 . -1.11) d''[ c''-1 b'-3 a'] g'8)^\tweak extra-offset #'(0 . 0) ^. <b' d'' g''>^\tweak extra-offset #'(0 . 0.39) ^.-\tweak extra-offset #'(-0.72 . -1.24) \sf r |
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s2. |
          s2. |
          \voiceTwo s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          } \repeat volta 2 { s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          } \repeat volta 2 { s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \key g \major \repeat volta 2 { \autoBeamOff  g,4. g, |
          g, g, |
          d, d, |
          g, d, |
          g, fis, |
          e, d, |
          a,, a,, |
          s2. |
          } \oneVoice \repeat volta 2 { \stemUp r32 \once \override Beam.positions = #'(0.91 . 1.30) \shape #'((0.32 . 0.11) (1.31 . 0.62) (-2.49 . -0.51) (-0.18 . -0.15)) Slur d,,-\tweak extra-offset #'(0.549 . -0.755) ^5_([ e,, fis,,] g,,[ a,,^1 b,,^3 c,] d,8)_\tweak extra-offset #'(0 . 0) _. r32 \once \override Beam.positions = #'(2.11 . 2.70) \shape #'((-0.03 . -0.11) (2.16 . -0.18) (-1.53 . -0.44) (0.39 . -0.41)) Slur g,,^([ a,, b,,] \stemDown \once \override Beam.positions = #'(-3.81 . -2.61) c,[ d,-\tweak extra-offset #'(0 . -0.892) ^1 e,-\tweak extra-offset #'(0.137 . -0.824) ^3 fis,] g,8)^\tweak extra-offset #'(0 . 0) ^. |
          r32 \once \override Beam.positions = #'(-3.40 . -2.41) \shape #'((0.10 . 0.77) (4.23 . 1.58) (-2.90 . 0.49) (-0.84 . -0.78)) Slur d,-\tweak extra-offset #'(0.206 . -1.167) ^5^([ e, fis,] \once \override Beam.positions = #'(-2.01 . -1.01) g,[ a,-\tweak extra-offset #'(0 . -1.098) ^1 b,-\tweak extra-offset #'(0.206 . -0.755) ^3 c] \clef treble \stemUp \once \override Beam.positions = #'(1.71 . 2.51) d-\tweak extra-offset #'(0.892 . -0.137) ^1[ e-\tweak extra-offset #'(0.549 . -0.069) ^4 fis g] a8)_\tweak extra-offset #'(0 . 0) _. r r |
          \clef bass r32 \once \override Beam.positions = #'(2.11 . 2.30) \shape #'((0.35 . -0.08) (2.72 . 0.15) (-0.77 . -0.23) (-0.13 . 0.55)) Slur g,,^([ a,, b,,] \stemDown \once \override Beam.positions = #'(-3.81 . -3.01) c,[ d,-\tweak extra-offset #'(-0.137 . -0.961) ^1 e,-\tweak extra-offset #'(0.137 . -0.549) ^3 fis,] g,8)^\tweak extra-offset #'(0 . 0.33) ^. r32 \once \override Beam.positions = #'(-3.10 . -2.41) \shape #'((0.56 . 1.12) (4.48 . 2.66) (1.33 . -0.25) (0.25 . 0.37)) Slur d,^([ e, fis,] \once \override Beam.positions = #'(-2.41 . -1.31) g,[ a,^1 b,^3 c] d8)^\tweak extra-offset #'(0 . 0.42) ^. |
          r32 \once \override Beam.positions = #'(-2.31 . -2.11) \shape #'((0.62 . 0.11) (2.70 . 0.43) (-1.60 . -0.02) (0.12 . -0.87)) Slur g,^([ a, b,] \clef treble \stemUp c[ d_1 e_3 fis] \once \override Beam.positions = #'(2.91 . 3.41) g_1[ a-\tweak extra-offset #'(0 . 0.892) _4 b c'] \stemNeutral d'8)^\tweak extra-offset #'(0 . 0) ^. r r |
          \voiceOne \once \override Beam.positions = #'(1.90 . 2.20) c8[ <e g>_\tweak extra-offset #'(0 . -0.3) _. <e g>_\tweak extra-offset #'(0 . -0.4) _.] \once \override Beam.positions = #'(1.81 . 2.20) c[ <d a>_\tweak extra-offset #'(0 . -0.51) _. <d a>_\tweak extra-offset #'(0 . -0.48) _.] |
          \once \override Beam.positions = #'(1.80 . 2.20) b,[ <d g>_\tweak extra-offset #'(0 . -0.55) _. <d g>_\tweak extra-offset #'(0 . -0.48) _.] \once \override Beam.positions = #'(1.80 . 2.20) c[ <e g>_\tweak extra-offset #'(0 . -0.4) _. <e g>_\tweak extra-offset #'(0 . -0.37) _.] |
          \oneVoice <d g b>4. \clef bass <d, g, b,>4.~ |
          <d, g, b,>4 <d, g, b,>8^\tweak extra-offset #'(0 . 0) ^. <d, fis, c>4 \shape #'(((0.11 . 0.10) (2.54 . 0.22) (-0.11 . -0.70) (-0.01 . -0.15)) ((-0.31 . 0.48) (-0.25 . 0.20) (0.18 . 0.16) (0.25 . -0.36))) Slur <d, fis, c>8^( |
          <g, b,>8)^\tweak extra-offset #'(0 . 0) ^. r r <d, a, c>4 \shape #'((0.24 . -0.16) (0.61 . -0.57) (-1.70 . -0.27) (-0.21 . 0.04)) Slur <d, a, c>8^( |
          <g, b,>8)^\tweak extra-offset #'(0 . 0) ^. r r <d, a, c>4 \shape #'(((0.30 . -0.02) (0.89 . -0.71) (-1.21 . -0.44) (-0.05 . -0.14)) ((-0.30 . 0.13) (-0.44 . -0.16) (-0.41 . -0.25) (0.39 . 0.04))) Slur <d, a, c>8^( |
          <g, b,>8)^\tweak extra-offset #'(0 . 0.68) ^. r \shape #'((0.62 . 0.10) (0.61 . -0.64) (0.70 . -0.36) (0.10 . -0.30)) Slur <d, a, c>^( <g, b,>)^\tweak extra-offset #'(0 . 0) ^. r \clef treble \shape #'((-0.00 . 0.16) (-0.07 . 0.63) (-1.64 . 0.65) (-0.49 . 0.14)) Slur <d a c'>_( |
          <g b>)_\tweak extra-offset #'(0 . 0) _. r \clef bass \shape #'((0.58 . 0.10) (1.81 . -0.21) (0.92 . -0.15) (0.45 . -0.17)) Slur <d, fis, c>^( <g, b,>)^\tweak extra-offset #'(0 . 0.43) ^. <g,, b,, d,>_\tweak extra-offset #'(0 . -0.38) _. r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { \once \override Beam.positions = #'(-2.01 . -0.79) g,8[ <b, d>^\tweak extra-offset #'(0 . 0.54) ^. <b, d>^\tweak extra-offset #'(0 . 0.46) ^.] \once \override Beam.positions = #'(-2.01 . -0.89) g,[ <b, d>^\tweak extra-offset #'(0 . 0.63) ^. <b, d>^\tweak extra-offset #'(0 . 0.49) ^.] |
          \once \override Beam.positions = #'(-1.91 . -0.69) g,[ <b, d>^\tweak extra-offset #'(0 . 0.56) ^. <b, d>^\tweak extra-offset #'(0 . 0.6) ^.] \once \override Beam.positions = #'(-1.81 . -0.59) g,[ <b, d>^\tweak extra-offset #'(0 . 0.61) ^. <b, d>^\tweak extra-offset #'(0 . 0.63) ^.] |
          \once \override Beam.positions = #'(-3.01 . -1.99) d,[ <fis, c>^\tweak extra-offset #'(0 . 0.44) ^. <fis, c>^\tweak extra-offset #'(0 . 0.54) ^.] \once \override Beam.positions = #'(-3.21 . -1.99) d,[ <fis, c>^\tweak extra-offset #'(0 . 0.45) ^. <fis, c>^\tweak extra-offset #'(0 . 0.42) ^.] |
          \once \override Beam.positions = #'(-2.01 . -0.69) g,[ <b, d>^\tweak extra-offset #'(0 . 0.62) ^. <b, d>^\tweak extra-offset #'(0 . 0.53) ^.] \once \override Beam.positions = #'(-3.10 . -1.41) d,[ <a, c>^\tweak extra-offset #'(0 . 0.4) ^. <a, c>^\tweak extra-offset #'(0 . 0.31) ^.] |
          \once \override Beam.positions = #'(-1.91 . -0.69) g,[ <b, d>^\tweak extra-offset #'(0 . 0.53) ^. <b, d>^\tweak extra-offset #'(0 . 0.6) ^.] \once \override Beam.positions = #'(-2.21 . -1.09) fis,[ <a, d>^\tweak extra-offset #'(0 . 0) ^. <a, d>^\tweak extra-offset #'(0 . 0.31) ^.] |
          \once \override Beam.positions = #'(-2.20 . -1.10) e,[ <a, cis>^\tweak extra-offset #'(0 . 0.34) ^. <a, cis>^\tweak extra-offset #'(0 . 0.33) ^.] \once \override Beam.positions = #'(-3.21 . -1.89) d,[ <fis, a,>^\tweak extra-offset #'(0 . 0.4) ^. <fis, a,>^\tweak extra-offset #'(0 . 0.33) ^.] |
          \once \override Beam.positions = #'(-3.91 . -2.80) a,,[ <d,-\tweak extra-offset #'(-0.206 . 0.412) _2 fis,-\tweak extra-offset #'(-0.206 . 0.412) _1>^\tweak extra-offset #'(0 . 0) ^. <d, fis,>^\tweak extra-offset #'(0 . 0) ^.] a,,[ \shape #'((0.55 . -0.86) (2.18 . -0.95) (-1.57 . -0.36) (-0.11 . -0.06)) Slur <d,_3 fis,_1>^( <e,-\tweak extra-offset #'(-0.412 . 0.206) _2 g,-\tweak extra-offset #'(-0.412 . 0.206) _1>] |
          \oneVoice <d, fis,>)^\tweak extra-offset #'(0 . 0) ^. r \shape #'((0.37 . -0.08) (1.51 . -0.23) (-0.47 . -0.26) (0.21 . 0.39)) Slur <a, cis g>^( <d fis>)^\tweak extra-offset #'(0 . 0.44) ^.\noBeam d,^\tweak extra-offset #'(0 . 0) ^. r |
          } \repeat volta 2 { s2. |
          s2. |
          s2. |
          s2. |
          \voiceTwo c4. c |
          b, c |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          s2. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
