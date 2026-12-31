\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 29, page 53 of the print.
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

#(set-global-staff-size 21.71)

\paper {
  first-page-number = 53
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #0.07 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.26 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.00 \fill-line { \concat { \hspace #0.00 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #-0.53 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.00 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 1.96\mm
  bottom-margin = 18.19\mm
  left-margin = 14.48\mm
  right-margin = 15.87\mm
  indent = 17.36\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "29." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.5 \once \override Score.MetronomeMark.extra-offset = #'(-0.16 . 1.55) \tempo \markup \concat { \bold "Molto allegro." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {2} #1 \fontsize #-1 " = 100.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 26.96) (alignment-distances . (9.00))) \euterpes-bars "35.98 64.83 92.76" \euterpes-places "8.811 10.51 12.11 13.81 15.51 17.11 18.71 20.31 21.91 23.61 25.41 26.71 28.61 31.3 32.9 34.5 | 37.61 39.41 41.11 42.51 44.11 45.71 47.31 48.91 50.51 52.31 53.81 55.41 57.01 59.61 61.41 63.01 | 66.4 68.1 69.6 71.3 73 74.6 76.1 77.8 79.5 81.2 82.8 84.4 86 87.8 89.4 91" \stemDown \shape #'(((0.29 . -3.17) (-4.19 . 6.15) (6.36 . -0.87) (0.20 . 0.45)) ((0.12 . -1.23) (-1.44 . 3.37) (3.27 . 0.50) (0.01 . 0.02)) ((-0.05 . -0.48) (-3.45 . 0.12) (-4.25 . 7.56) (-0.02 . -2.57))) Slur \once \override Beam.positions = #'(-5.90 . -5.10) c16-\tweak extra-offset #'(0 . 0.443) _4-\tweak extra-offset #'(-1.85 . 3.3) \p^(_\tweak extra-offset #'(-1.31 . 2.78) _\markup{\italic"m.g."}[ d_3 e-\tweak extra-offset #'(0.137 . 0.343) _2 f-\tweak extra-offset #'(0 . 0.343) _1] \stemUp \once \override Beam.positions = #'(2.40 . 3.21) g-\tweak extra-offset #'(-0.069 . -0.755) ^1_\tweak extra-offset #'(-0.41 . 0.55) _\markup{\italic"m.d."}[ a-\tweak extra-offset #'(-0.069 . -0.514) ^2 b-\tweak extra-offset #'(-0.206 . -0.008) ^3 c'-\tweak extra-offset #'(-0.069 . 0.081) ^4] \once \override Beam.positions = #'(3.40 . 3.41) b^3[ c'-\tweak extra-offset #'(0.069 . -0.481) ^4 b-\tweak extra-offset #'(0 . -0.412) ^3 a-\tweak extra-offset #'(0.137 . -0.549) ^2] g^1\noBeam \stemDown f_1[ e_2 d_3] |
        \stemDown c16-\tweak extra-offset #'(-0.014 . 0.357) _4[ d e f-\tweak extra-offset #'(0.069 . 0.343) _1] \stemUp \once \override Beam.positions = #'(2.30 . 3.41) g-\tweak extra-offset #'(0 . -0.549) ^1[ a b c'-\tweak extra-offset #'(0.206 . -1.716) ^4] \once \override Beam.positions = #'(3.50 . 3.61) b[ c' b a] g^1\noBeam \stemDown \once \override Beam.positions = #'(-4.80 . -5.59) f_1[ e d] |
        \stemDown \once \override Beam.positions = #'(-6.10 . -5.00) c16_4[ d e f-\tweak extra-offset #'(0 . 0.343) _1] \stemUp \once \override Beam.positions = #'(2.60 . 3.41) g-\tweak extra-offset #'(0 . -0.481) ^1[ a b c'^4] \stemDown \once \override Beam.positions = #'(-5.80 . -4.79) d_4[ e f g-\tweak extra-offset #'(0 . 0.481) _1] \stemUp \once \override Beam.positions = #'(3.20 . 3.91) a-\tweak extra-offset #'(0.069 . -0.343) ^1_\tweak extra-offset #'(0 . -1.65) _\markup{\italic"cresc."}[ b c' d'-\tweak extra-offset #'(0.069 . -0.824) ^4] |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 51.01) (alignment-distances . (9.03))) \euterpes-bars "36.31 68.54 101.91" \euterpes-places "6.216 8.117 9.818 11.32 13.02 14.72 16.52 18.22 20.93 22.53 24.33 26.03 27.73 29.43 31.13 34.24 | 38.24 41.14 42.74 44.44 45.94 48.55 50.35 51.95 54.65 56.25 58.15 59.85 61.15 63.06 64.86 66.46 | 70.36 73.07 74.88 76.68 78.39 80.91 82.62 84.22 87.13 88.94 90.54 92.25 94.26 96.36 98.17 99.98" \stemDown \once \override Beam.positions = #'(-5.00 . -4.10) e16_4[ f g a_1] \stemUp \once \override Beam.positions = #'(3.50 . 4.31) b-\tweak extra-offset #'(0 . -1.098) ^1[ c' d' e'-\tweak extra-offset #'(0.137 . -1.167) ^4] \stemDown \once \override Beam.positions = #'(-4.51 . -3.80) fis_4[ g a b_1] \stemUp \once \override Beam.positions = #'(3.90 . 4.89) c'-\tweak extra-offset #'(0 . -0.9) ^1[ d' e' fis'-\tweak extra-offset #'(0.069 . -1.167) ^4] |
        \stemUp \once \override Beam.positions = #'(5.49 . 4.29) g'16-\tweak extra-offset #'(0.069 . -0.412) ^5-\tweak extra-offset #'(0.14 . -0.58) \f[ fis'-\tweak extra-offset #'(0.137 . -0.824) ^4 e'-\tweak extra-offset #'(0.206 . -1.236) ^3 d'^2] c'-\tweak extra-offset #'(0.137 . 1.51) ^1\noBeam \stemDown \once \override Beam.positions = #'(-3.50 . -4.30) b_1[ a_2 g_3] \once \override Beam.positions = #'(-4.61 . -3.80) fis_4[ g a b_1] \stemUp \once \override Beam.positions = #'(3.70 . 4.70) c'-\tweak extra-offset #'(0 . -0.961) ^1[ d' e' fis'^4] |
        \stemUp g'16-\tweak extra-offset #'(0.069 . -1.442) ^5[ fis' e' d'] c'-\tweak extra-offset #'(0.069 . 1.373) ^1\noBeam \stemDown \once \override Beam.positions = #'(-3.40 . -4.20) b_1[ a g] \once \override Beam.positions = #'(-4.60 . -3.70) fis_4[ g a b-\tweak extra-offset #'(0.069 . 0.412) _1] \stemUp \once \override Beam.positions = #'(3.80 . 4.70) c'^1[ d' e' fis'] |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 73.14) (alignment-distances . (10.20))) \euterpes-bars "37.29 62.21 101.9" \euterpes-places "6.168 9.108 10.72 12.61 14.76 16.64 18.26 19.97 21.76 23.38 24.99 26.79 29.12 31.88 33.58 35.38 | 39.12 41.95 43.76 45.47 47.72 49.53 51.33 53.05 54.95 57.62 60.29 | 66.69 68.34 70.16 72.07 74.07 75.9 78.83 81.86 83.86 86.57 88.39 90.22 92.22 94.13 96.98 99.91" \stemUp \once \override Beam.positions = #'(4.99 . 3.99) g'16-\tweak extra-offset #'(0.206 . -1.236) ^5[ fis' e' d'^2] \stemDown c'_1[ b a g_4] \stemUp d'-\tweak extra-offset #'(0 . -1.373) ^4[ c' b a^1] \stemDown \once \override Beam.positions = #'(-4.49 . -5.60) g_1[ fis e d_4] |
        \stemUp g16-\tweak extra-offset #'(-0.069 . -1.579) ^3[ fis-\tweak extra-offset #'(0.069 . -1.167) ^2 g-\tweak extra-offset #'(0 . -0.961) ^3 d-\tweak extra-offset #'(0.069 . -0.755) ^1] \stemDown b,_3[ d_1 b,_3 d_1] g,8^\tweak extra-offset #'(0 . 0) ^.)-\tweak extra-offset #'(-0.137 . -0.481) _5 r r4 |
        } \repeat volta 2 { \change Staff = "staff2" \stemDown \once \override Beam.positions = #'(-4.90 . -3.90) \shape #'(((0.26 . -0.51) (4.56 . 8.67) (-5.93 . 1.62) (-0.03 . -1.61)) ((0.01 . 0.53) (-0.91 . 1.12) (-0.98 . 1.70) (-0.68 . -2.04))) Slur g,,16_5^\tweak extra-offset #'(-0.72 . 1.17) \p^([ a,, b,, c,] d,_1\noBeam \stemUp e,^1[ f,!^2 fis,^3] g,-\tweak extra-offset #'(-0.206 . 2.334) ^4\noBeam \stemDown \once \override Beam.positions = #'(-1.11 . -0.20) a,-\tweak extra-offset #'(0.137 . 0.343) _4[ b, c] d^1\noBeam \change Staff = "staff1" \stemUp e-\tweak extra-offset #'(-0.069 . -0.755) ^1[ f! fis] |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 98.26) (alignment-distances . (8.88))) \euterpes-bars "36.65 70.56 101.91" \euterpes-places "6.1 8.693 10.39 11.88 13.58 15.37 17.98 20.66 22.36 23.95 25.55 27.24 29.04 31.43 33.13 34.82 | 38.4 40.61 42.32 43.92 45.55 47.15 49.85 52.47 54.07 56.87 58.47 60.19 61.69 63.4 66.01 68.61 | 72.22 74.73 76.43 77.94 79.64 81.45 84.16 86.76 88.47 89.97 91.48 92.98 94.5 97.11 98.71 100.2" \stemUp g16^4_\markup{\italic"poco"}\noBeam \stemDown a_4[ b c'] d'_1_\tweak extra-offset #'(0.93 . -0.82) _\markup{\italic"a"}\noBeam \stemUp \once \override Beam.positions = #'(4.90 . 4.89) e'-\tweak extra-offset #'(-0.137 . -1.03) ^1[ f'! fis'] g'-\tweak extra-offset #'(-0.069 . -0.686) ^4_\tweak extra-offset #'(-1.99 . -3.16) _\markup{\italic"poco"}[ fis' g' fis'] \once \override DynamicTextSpanner.extra-offset = #'(0 . 1.5) g'\cresc[ f'! e' d'-\tweak extra-offset #'(0.137 . 0.343) ^1] |
        \stemUp e'16^\tweak extra-offset #'(-0.53 . -1) ^.) e'\rest d'8\rest s2. |
        s2... s16\! |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.05) (Y-offset . 118.73) (alignment-distances . (9.29))) \euterpes-bars "30.54 56.27 83.5 100.45" \euterpes-places "6.148 7.631 9.124 10.62 12.51 14.1 15.49 16.99 18.48 19.97 21.36 22.86 24.25 25.74 27.14 28.63 | 31.92 33.32 34.92 36.42 38.32 39.92 41.42 42.82 44.32 45.92 47.34 48.74 50.14 51.44 53.14 54.64 | 57.85 59.39 60.83 62.37 63.82 65.17 67.77 69.31 70.68 72.21 73.84 75.38 76.73 78 80.43 81.96 | 84.97 86.47 87.66 88.77 90.47 91.97 93.08 94.39 95.7 98.3 99.81" s1 |
        s1 |
        s1 |
        s1 |
        }
      }
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef bass \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { s1 |
          s1 |
          \voiceTwo \oneVoice \stemDown \once \override Beam.positions = #'(-3.41 . -2.50) \shape #'(((0.42 . 0.98) (7.91 . 10.72) (4.58 . -3.65) (-0.50 . 0.02)) ((-0.33 . 1.28) (-0.13 . 1.02) (-0.35 . 1.02) (-0.15 . 1.15))) Slur c,16_5^([ d, e, f,] g,_1\noBeam \stemUp \once \override Beam.positions = #'(5.2 . 5.2) a,-\tweak extra-offset #'(0.206 . -1.442) ^1[ bes,^2 b,^3] \change Staff = "staff1" \stemUp c-\tweak extra-offset #'(0.069 . -1.373) ^4\noBeam \stemDown d_4[ e f] g_1\noBeam \stemUp \once \override Beam.positions = #'(2.80 . 2.81) a-\tweak extra-offset #'(-0.137 . -0.549) ^1[ bes b^3] |
          \stemUp c'16-\tweak extra-offset #'(-0.069 . 1.373) ^4\noBeam \stemDown \once \override Beam.positions = #'(-1.91 . -1.30) d'_4[ e' f'] g'_1\noBeam \stemUp \once \override Beam.positions = #'(6.31 . 6.30) a'-\tweak extra-offset #'(-0.137 . -1.098) ^1[ bes' b'] \once \override Beam.positions = #'(7.01 . 6.91) c''-\tweak extra-offset #'(0 . -1.236) ^4[ b' c'' b'] \once \override Beam.positions = #'(6.70 . 5.99) c''-\tweak extra-offset #'(0.137 . -0.343) ^4[ bes' a' g'] |
          \stemUp \shape #'((-0.10 . -0.23) (38.47 . 0.90) (5.90 . 8.20) (-0.33 . -9.23)) Slur \once \override Beam.positions = #'(5.70 . 4.70) a'16-\tweak extra-offset #'(-0.069 . -0.481) ^4)^(-\tweak extra-offset #'(0.03 . -0.65) \f[ g' f' e'-\tweak extra-offset #'(0 . 0.5) ^1] \stemDown \once \override Beam.positions = #'(-2.70 . -3.71) d'_1[ c' b a_4] \once \override Beam.positions = #'(-4.21 . -3.60) g_5[ a b c'-\tweak extra-offset #'(0 . 0.618) _2] \stemUp \once \override Beam.positions = #'(4.59 . 5.50) d'-\tweak extra-offset #'(-0.206 . -0.412) ^2[ e'-\tweak extra-offset #'(-0.137 . -1.579) ^3 f'-\tweak extra-offset #'(0 . -1.167) ^4 g'-\tweak extra-offset #'(0.275 . -0.892) ^5] |
          \stemUp \once \override Beam.positions = #'(4.60 . 3.70) f'16^4[ e' d' c'^1] \stemDown \once \override Beam.positions = #'(-3.40 . -4.30) b_1[ a g f] \once \override Beam.positions = #'(-5.10 . -4.50) e_5[ f g a_2] \stemUp \once \override Beam.positions = #'(3.10 . 4.20) b-\tweak extra-offset #'(0.069 . -0.481) ^2[ c' d' e'-\tweak extra-offset #'(0.137 . -1.304) ^5] |
          \oneVoice \stemDown \once \override Beam.positions = #'(-5.40 . -4.39) d16_4-\tweak extra-offset #'(-0.31 . -0.31) \sf[ e f g_1] \stemUp \once \override Beam.positions = #'(2.80 . 3.89) a-\tweak extra-offset #'(-0.137 . -0.755) ^1[ b cis' d'-\tweak extra-offset #'(0.137 . -0.961) ^4] \change Staff = "staff2" \stemDown \once \override Beam.positions = #'(-1.90 . -0.40) g,_5_\tweak extra-offset #'(-2.75 . 1.58) \sf[ b, \change Staff = "staff1" d f-\tweak extra-offset #'(-0.063 . 0.665) _1] \stemUp \once \override Beam.positions = #'(2.10 . 2.90) g^1[ a ais b-\tweak extra-offset #'(0.069 . -0.961) ^4] |
          \stemDown \once \override Beam.positions = #'(-6.01 . -5.39) c16_3\sf[ e_1] \stemUp \once \override Beam.positions = #'(2.90 . 2.51) c'-\tweak extra-offset #'(0.069 . -0.618) ^5[ g-\tweak extra-offset #'(0.172 . -1.1) ^3] \once \override Beam.positions = #'(0.70 . 0.70) e-\tweak extra-offset #'(0.275 . -2.128) ^2[ c-\tweak extra-offset #'(0.275 . -2.334) ^1] \change Staff = "staff2" \stemDown \once \override Beam.positions = #'(-2.00 . -2.51) g,-\tweak extra-offset #'(-0.069 . -0.343) _1[ e,_3] \stemUp c,8_\tweak extra-offset #'(0 . 0) _._5) r r4 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
