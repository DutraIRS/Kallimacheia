\version "2.26.0"

% Carl Czerny, 30 Études de mécanisme, Op. 849: No. 10, pages 16 and 17 of the print.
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

#(set-global-staff-size 21.51)

\paper {
  first-page-number = 16
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \lower #1.62 \fill-line { "" "" \concat { \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #-0.46 } } % printed page number
  evenHeaderMarkup = \markup \lower #0.90 \fill-line { \concat { \hspace #-2.92 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" "" } % printed page number
  % facsimile only: begin
  oddFooterMarkup = \markup \raise #0.00 \fill-line { \concat { \hspace #0.15 \bold \fontsize #-3.2 "U. E. 143." } }
  evenFooterMarkup = \markup \raise #0.63 \fill-line { \concat { \hspace #-4.34 \bold \fontsize #-3.2 "U. E. 143." } }
  % facsimile only: end
  paper-width = 225.06\mm
  paper-height = 300.98\mm
  top-margin = 3.51\mm
  bottom-margin = 13.61\mm
  left-margin = 19.90\mm
  right-margin = 11.09\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 \bold "10." \hspace #0.6 } } <<
      \new Staff = "staff1" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \time 4/4 \clef treble \key f \major \once \override Score.MetronomeMark.extra-offset = #'(-0.03 . -5.4) \tempo \markup \concat { \bold "Allegro moderato." " " \normal-weight \fontsize #-2.5 \concat { "(" \fontsize #-0.5 \general-align #Y #DOWN \note {4} #1 \fontsize #-1 " = 116.)" } } \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -2.20) (Y-offset . 118.74) (alignment-distances . (9.68))) \euterpes-bars "37.13 65.83 95.312" \euterpes-places "10.34 12.04 13.74 15.43 17.13 18.83 20.43 22.12 23.82 25.42 27.21 29 30.59 32.49 34.08 35.79 | 38.78 40.39 42.11 43.82 45.63 47.24 48.95 50.66 52.26 53.98 55.6 57.31 59 60.81 62.53 64.15 | 67.35 69.15 70.85 72.56 74.25 75.95 77.76 79.66 81.16 82.87 84.58 86.38 88.08 89.89 91.69 93.5" \stemDown \shape #'(((0.00 . 3.53) (-0.43 . -6.34) (4.36 . -13.04) (-0.05 . -0.76)) ((0.09 . 0.89) (-1.70 . 2.26) (2.74 . 0.50) (-0.09 . -0.19)) ((0.04 . 6.72) (-0.63 . -0.86) (-0.51 . -4.66) (-0.55 . 0.37))) Slur f16-\tweak extra-offset #'(-0.041 . 0.33) _4(_\tweak extra-offset #'(-0.24 . 0.51) _\markup{\italic"dolce"}[ a-\tweak extra-offset #'(-0.343 . 0.137) _1] \stemUp \once \override Beam.positions = #'(3.80 . 4.41) c'-\tweak extra-offset #'(0.481 . -0.039) ^1[ f'-\tweak extra-offset #'(0.275 . -0.618) ^4] \stemDown \once \override Beam.positions = #'(-4.20 . -3.50) f[ a] \stemUp c'[ f'] \stemDown \once \override Beam.positions = #'(-3.90 . -3.41) f_5[ bes_2] \stemUp \once \override Beam.positions = #'(3.89 . 4.31) d'-\tweak extra-offset #'(0.549 . -0.206) ^1[ f'-\tweak extra-offset #'(0.331 . -0.178) ^3] \stemDown \once \override Beam.positions = #'(-4.10 . -3.51) f[ bes] \stemUp d'[ f'] |
          \stemDown \once \override Beam.positions = #'(-4.20 . -3.50) f16-\tweak extra-offset #'(-0.343 . 0.137) _4[ a-\tweak extra-offset #'(-0.481 . -0.069) _1] \stemUp \once \override Beam.positions = #'(3.90 . 4.31) c'-\tweak extra-offset #'(0.481 . 0) ^1[ f'^3] \stemDown f[ a] \stemUp \once \override Beam.positions = #'(5.41 . 6.11) c'[ a'] \stemDown \once \override Beam.positions = #'(-4.10 . -3.60) e-\tweak extra-offset #'(-0.055 . 0.302) _5[ bes-\tweak extra-offset #'(-0.343 . 0.069) _2] \stemUp \once \override Beam.positions = #'(4.49 . 5.29) c'[ g'] \stemDown \once \override Beam.positions = #'(-4.00 . -3.30) f-\tweak extra-offset #'(-0.041 . 0.33) _3[ a-\tweak extra-offset #'(-0.481 . 0.069) _1] \stemUp \once \override Beam.positions = #'(4.40 . 5.01) c'[ f'] |
          \stemDown \once \override Beam.positions = #'(-5.41 . -4.71) c16[ g] \stemUp \once \override Beam.positions = #'(3.61 . 4.20) bes-\tweak extra-offset #'(0.343 . -0.481) ^2[ e'-\tweak extra-offset #'(0.192 . -0.469) ^5] \stemDown \once \override Beam.positions = #'(-5.21 . -4.71) c[ g] \stemUp bes[ e'] \stemDown \once \override Beam.positions = #'(-5.31 . -4.70) c[ f] \stemUp a[ f'] \stemDown \once \override Beam.positions = #'(-5.21 . -4.70) c[ f] \stemUp \once \override Beam.positions = #'(4.30 . 4.80) a[ f'] |
          \oneVoice \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 2.95) (alignment-distances . (10.05))) \euterpes-bars "38.18 68.99 102.5" \euterpes-places "8.463 10.34 12.12 13.91 15.79 17.48 19.36 21.24 23.13 24.71 26.6 28.57 30.26 32.24 34.12 35.91 | 39.46 41.38 43.18 44.98 46.77 48.47 50.47 52.26 53.96 55.95 57.75 59.54 61.24 63.13 65.13 67.02 | 70.61 72.69 74.58 76.57 78.36 80.35 82.24 84.32 86.21 88.3 90.99 92.88 94.87 96.86 98.74 100.7" \stemDown \once \override Beam.positions = #'(-5.31 . -4.79) c16-\tweak extra-offset #'(-0.041 . 0.343) _5[ e-\tweak extra-offset #'(0.206 . 0.343) _3] \stemUp \once \override Beam.positions = #'(2.71 . 3.10) g-\tweak extra-offset #'(0.343 . -1.03) ^1[ c'-\tweak extra-offset #'(0.069 . -0.755) ^4] \stemDown \once \override Beam.positions = #'(-5.21 . -4.70) c[ f] \stemUp a[ c'] \stemDown \once \override Beam.positions = #'(-5.41 . -5.00) c[ g] \stemUp \once \override Beam.positions = #'(3.20 . 3.71) bes[ c'] \stemDown \once \override Beam.positions = #'(-5.61 . -4.99) c[ e] \stemUp \once \override Beam.positions = #'(3.31 . 3.70) g[ c'] |
          \stemDown \once \override Beam.positions = #'(-4.29 . -3.80) f16_4[ a-\tweak extra-offset #'(-0.343 . -0.137) _1] \stemUp \once \override Beam.positions = #'(4.00 . 4.61) c'[ f'] \stemDown \once \override Beam.positions = #'(-4.30 . -3.60) f[ a] \stemUp \once \override Beam.positions = #'(4.00 . 4.51) c'[ f'] \stemDown \once \override Beam.positions = #'(-4.31 . -3.50) f[ bes] \stemUp \once \override Beam.positions = #'(3.99 . 4.71) d'[ f'] \stemDown \once \override Beam.positions = #'(-4.30 . -3.61) f[ bes] \stemUp \once \override Beam.positions = #'(4.09 . 4.51) d'[ f'] |
          \stemDown f16_3[ a-\tweak extra-offset #'(-0.343 . -0.137) _1] \stemUp c'[ f'] \stemDown \once \override Beam.positions = #'(-4.29 . -3.70) f[ a] \stemUp \once \override Beam.positions = #'(4.81 . 5.41) c'[ a'] \stemDown d-\tweak extra-offset #'(-0.137 . 0.412) _4[ g-\tweak extra-offset #'(-0.481 . -0.137) _1] \stemUp \once \override Beam.positions = #'(4.50 . 5.00) b!-\tweak extra-offset #'(0.343 . -0.275) ^1[ g'-\tweak extra-offset #'(0 . -1.448) ^5] \stemDown \once \override Beam.positions = #'(-5.20 . -4.49) d[ g] \stemUp \once \override Beam.positions = #'(3.90 . 4.40) b-\tweak extra-offset #'(0.412 . 0) ^1[ f'-\tweak extra-offset #'(0.081 . -1.26) ^4] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 28.19) (alignment-distances . (10.65))) \euterpes-bars "31.56 50.3 77.57 102.5" \euterpes-places "8.318 9.749 11.18 12.52 13.95 15.38 16.82 18.25 19.59 21.02 23.23 24.58 26.01 27.44 28.87 30.21 | 32.81 34.37 35.74 37.12 38.5 39.88 41.26 42.64 44.2 46.18 48.09 | 54.49 55.88 57.27 58.66 60.05 61.44 62.83 64.22 65.6 66.99 68.38 69.77 71.16 72.55 73.94 76.43 | 78.94 80.43 81.82 83.12 84.52 86 87.31 88.79 90.27 91.85 93.33 94.81 96.3 97.78 99.27 100.7" \stemDown \once \override Beam.positions = #'(-5.51 . -4.90) c16[ g] \stemUp c'[ e'] \stemDown \once \override Beam.positions = #'(-5.31 . -5.00) c[ g] \stemUp \once \override Beam.positions = #'(4.60 . 5.20) e'[ g'] \stemDown \once \override Beam.positions = #'(-6.99 . -6.39) g,[ f] \stemUp \once \override Beam.positions = #'(3.00 . 3.50) b!^1[ d'-\tweak extra-offset #'(0.275 . -0.447) ^2] \stemDown \once \override Beam.positions = #'(-7.09 . -6.49) g,[ f] \stemUp \once \override Beam.positions = #'(4.00 . 4.59) d'-\tweak extra-offset #'(0.206 . -0.481) ^2[ g'-\tweak extra-offset #'(0.412 . -0.408) ^5] |
          \stemDown \once \override Beam.positions = #'(-5.31 . -5.09) c16-\tweak extra-offset #'(-0.027 . 0.316) _3[ e-\tweak extra-offset #'(-0.206 . 0.412) _1] \stemUp g-\tweak extra-offset #'(0.343 . -0.137) ^1[ c'-\tweak extra-offset #'(0.206 . -0.412) ^3] \stemDown c[ e] \stemUp \once \override Beam.positions = #'(3.40 . 3.70) g[ e'] <g c'>8-\tweak extra-offset #'(-0.53 . -0.54) -.) f'8\rest f'4\rest |
          } \oneVoice \repeat volta 2 { \change Staff = "staff2" \stemUp c16\rest \once \override Beam.positions = #'(4.19 . 5.20) \shape #'((-0.44 . -1.48) (2.46 . 4.70) (0.49 . 0.38) (-0.95 . 0.97)) Slur e,^1^([ g,^2 c^5] e\rest \once \override Beam.positions = #'(11.31 . 11.40) g,-\tweak extra-offset #'(0.206 . -0.481) ^1[ \change Staff = "staff1" c-\tweak extra-offset #'(0.206 . -0.892) ^3 e-\tweak extra-offset #'(0.137 . -0.481) ^5] b\rest c-\tweak extra-offset #'(0.343 . -1.373) ^1[ e-\tweak extra-offset #'(0.137 . -1.236) ^2 g-\tweak extra-offset #'(0.206 . -1.098) ^4] b\rest \once \override Beam.positions = #'(2.11 . 2.91) e-\tweak extra-offset #'(0.343 . -1.304) ^1[_\tweak extra-offset #'(-1.48 . -1.68) _\markup { \fontsize #-0.6 \italic "cresc." } g-\tweak extra-offset #'(0.481 . -1.167) ^2 bes!-\tweak extra-offset #'(0 . -0.481) ^4]) |
          \voiceOne \oneVoice \stemUp \change Staff = "staff2" e16\rest \once \override Beam.positions = #'(11.61 . 12.60) \shape #'((-0.12 . 1.28) (4.43 . 2.01) (-1.39 . 0.07) (-0.21 . -0.11)) Slur a,^1^([ \change Staff = "staff1" c-\tweak extra-offset #'(0.069 . -0.618) ^2 f-\tweak extra-offset #'(0.275 . -0.961) ^5] b\rest \once \override Beam.positions = #'(2.21 . 3.00) c[ f a] b\rest \once \override Beam.positions = #'(2.40 . 3.60) f[ a c'] b\rest \once \override Beam.positions = #'(3.50 . 4.61) a[ c' f']) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 50.94) (alignment-distances . (10.03))) \euterpes-bars "38.67 70.47 102.52" \euterpes-places "8.385 10.38 12.17 14.05 15.84 17.83 19.73 21.62 23.41 25.1 27 28.98 30.97 32.86 34.76 36.65 | 40.24 42.23 44.02 45.82 47.8 49.69 51.48 53.27 55.27 57.06 58.85 60.64 62.63 64.53 66.23 68.22 | 71.91 73.78 75.64 77.49 79.44 81.3 84.15 86.01 87.78 89.64 91.32 93 94.69 96.55 99.21 101.1" \voiceOne \stemUp e'16\rest \once \override Beam.positions = #'(2.41 . 3.40) \shape #'((0.11 . 0.17) (3.06 . 1.59) (-1.48 . 0.25) (-0.07 . -0.40)) Slur e([ g c'] e'\rest \once \override Beam.positions = #'(3.41 . 4.29) g[ c' e'] g'\rest \once \override Beam.positions = #'(4.31 . 5.50) c'[ e' g'] g'\rest \once \override Beam.positions = #'(5.11 . 6.30) e'[ g' bes']) |
          \voiceOne f'16\rest \once \override Beam.positions = #'(3.60 . 5.01) \shape #'((0.34 . -0.25) (7.45 . 1.70) (1.39 . -0.58) (0.04 . -0.44)) Slur a([ c' f'] g'\rest \once \override Beam.positions = #'(4.39 . 5.60) c'[ f' a'] b'\rest f'[ a' c''] d''\rest \once \override Beam.positions = #'(7.11 . 8.09) a'[ c'' f'']) |
          \oneVoice \stemDown \shape #'(((-0.37 . -1.47) (2.41 . 1.87) (1.23 . -1.53) (0.24 . -0.89)) ((0.78 . 6.27) (-0.80 . -4.91) (4.35 . -12.14) (0.35 . -0.45))) Slur \once \override Beam.positions = #'(-3.10 . -2.40) bes16(_\tweak extra-offset #'(-0.31 . -0.48) _\markup{\italic"dim."}[ d'] \stemUp f'[ d''] \stemDown \once \override Beam.positions = #'(-3.00 . -2.40) bes[ d'] \stemUp \once \override Beam.positions = #'(6.19 . 6.89) fis'[ d''] \stemDown \once \override Beam.positions = #'(-2.90 . -2.50) bes[ d'] \stemUp \once \override Beam.positions = #'(6.79 . 7.29) g'[ d''] \stemDown \once \override Beam.positions = #'(-2.80 . -2.40) bes[ d'] \stemUp \once \override Beam.positions = #'(6.59 . 6.99) gis'-\tweak extra-offset #'(-0.275 . -2.059) ^2[ d''] |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 77.03) (alignment-distances . (9.03))) \euterpes-bars "39.36 71.01 102.5" \euterpes-places "8.556 10.46 12.15 14.84 16.73 18.52 21.31 23.2 24.98 26.77 28.56 30.45 32.15 33.94 35.73 37.62 | 41 42.79 44.57 47.36 49.25 51.04 52.93 54.62 56.41 58.2 59.89 61.68 63.77 65.46 67.25 69.05 | 72.53 74.52 77.2 79.99 81.78 83.47 85.26 87.05 88.94 90.64 92.43 94.21 96 97.6 99.29 101.1" \stemDown \once \override Beam.positions = #'(-3.20 . -2.60) a16[ e'] \stemUp \once \override Beam.positions = #'(6.21 . 6.70) a'-\tweak extra-offset #'(0.618 . -0.343) ^1[ cis''-\tweak extra-offset #'(0.293 . -0.714) ^4] \stemDown \once \override Beam.positions = #'(-3.00 . -2.60) bes[ d'] \stemUp gis'-\tweak extra-offset #'(0.412 . -0.137) ^2[ d''-\tweak extra-offset #'(0.124 . -0.597) ^5] \stemDown \once \override Beam.positions = #'(-3.50 . -2.80) a[ e'] \stemUp \once \override Beam.positions = #'(6.09 . 6.61) a'[ cis''] \stemDown \once \override Beam.positions = #'(-3.10 . -2.50) bes[ d'] \stemUp \once \override Beam.positions = #'(6.49 . 7.19) gis'[ d''] |
          \stemDown \once \override Beam.positions = #'(-3.30 . -2.80) \once \override Hairpin.height = #0.80 \once \override Hairpin.shorten-pair = #'(0.0 . -1.5) a16-\tweak extra-offset #'(-0.38 . -0.76) \pp-\tweak extra-offset #'(-1.14 . -1.08) \<[ e'] \stemUp \once \override Beam.positions = #'(6.51 . 7.30) a'[ cis''] \stemDown \once \override Beam.positions = #'(-3.30 . -2.70) a[ e'] \stemUp \once \override Beam.positions = #'(6.09 . 6.61) a'[ cis''] \stemDown \once \override Beam.positions = #'(-3.30 . -2.70) a[ e'] \stemUp a'[ cis''] \stemDown \once \override Beam.positions = #'(-3.30 . -2.60) a[ e'] \stemUp a'[ cis''\!] |
          \stemDown \once \override Beam.positions = #'(-3.70 . -2.90) \once \override Hairpin.shorten-pair = #'(0.0 . -0.3) g16-\tweak extra-offset #'(0 . -0.38) \>[ e'] \stemUp \once \override Beam.positions = #'(6.11 . 7.09) bes'!-\tweak extra-offset #'(0.549 . -0.069) ^3[ c''!-\tweak extra-offset #'(0.069 . -0.481) ^4] \stemDown \once \override Beam.positions = #'(-3.60 . -3.10) g[ e'] \stemUp \once \override Beam.positions = #'(6.50 . 7.01) bes'[ c''] \stemDown \once \override Beam.positions = #'(-3.50 . -3.20) g[ e'] \stemUp bes'[ c''] \stemDown \once \override Beam.positions = #'(-3.50 . -2.80) g[ e'] \stemUp \once \override Beam.positions = #'(6.40 . 7.11) bes'[ c''\!)] |
          \break \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 99.68) (alignment-distances . (9.34))) \euterpes-bars "29.81 52.34 76.4 102.5" \euterpes-places "8.458 9.853 11.15 12.44 13.84 15.23 16.63 17.92 19.22 20.61 21.91 23.3 24.7 25.99 27.29 28.78 | 30.78 32.18 33.47 34.96 36.25 37.75 39.04 40.34 41.73 43.03 44.32 45.72 47.11 48.41 49.8 51.2 | 53.35 54.71 56.06 57.4 58.76 60.11 61.47 62.82 64.17 65.52 66.88 68.23 69.59 71.03 73.09 75.43 | 77.8 79.19 80.6 81.99 83.29 84.78 87.06 88.46 89.95 91.45 93.94 95.43 96.92 98.42 100 101.4" \stemDown \once \override Beam.positions = #'(-3.60 . -3.20) \shape #'(((-0.38 . 3.87) (-3.09 . -7.76) (4.36 . -13.82) (0.04 . 0.15)) ((0.09 . 7.82) (-0.77 . -1.14) (-3.17 . -4.70) (0.11 . 0.40))) Slur f16-\tweak extra-offset #'(-0.165 . 0.357) _4(_\tweak extra-offset #'(-0.69 . 0.21) _\markup{\italic"dolce"}[ a-\tweak extra-offset #'(-0.412 . 0.275) _1] \stemUp \once \override Beam.positions = #'(3.81 . 4.10) c'^1[ f'^4] \stemDown \once \override Beam.positions = #'(-3.80 . -3.51) f-\tweak extra-offset #'(-0.343 . 0.206) _4[ bes_2] \stemUp \once \override Beam.positions = #'(4.19 . 4.51) d'[ f'] \stemDown f[ a] \stemUp c'[ f'] \stemDown \once \override Beam.positions = #'(-4.10 . -3.61) f[ bes] \stemUp d'[ f'] |
          \stemDown f16[ a] \stemUp \once \override Beam.positions = #'(3.90 . 4.51) c'[ f'] \stemDown f[ a] \stemUp \once \override Beam.positions = #'(4.90 . 5.31) c'[ a'] \stemDown \once \override Beam.positions = #'(-4.40 . -3.99) e-\tweak extra-offset #'(-0.343 . 0.137) _5[ bes-\tweak extra-offset #'(-0.343 . 0.206) _2] \stemUp \once \override Beam.positions = #'(4.39 . 5.00) c'[ g'] \stemDown \once \override Beam.positions = #'(-4.20 . -3.70) f[ a] \stemUp \once \override Beam.positions = #'(4.51 . 5.00) c'[ f'] |
          \stemDown \once \override Beam.positions = #'(-5.21 . -4.70) c16[ g] \stemUp \once \override Beam.positions = #'(3.41 . 3.80) bes-\tweak extra-offset #'(0.069 . -0.618) ^2[ e'-\tweak extra-offset #'(0.206 . -0.343) ^5] \stemDown \once \override Beam.positions = #'(-5.21 . -4.80) c[ g] \stemUp \once \override Beam.positions = #'(3.51 . 4.00) bes[ e'] \stemDown c[ f] \stemUp \once \override Beam.positions = #'(3.69 . 4.10) a[ f'] \stemDown \once \override Beam.positions = #'(-5.50 . -5.01) c[ f] \stemUp \once \override Beam.positions = #'(2.20 . 2.61) as-\tweak extra-offset #'(0.481 . -0.275) ^2[ b!-\tweak extra-offset #'(0.275 . -0.343) ^3] |
          \stemDown \once \override Beam.positions = #'(-5.31 . -4.99) c16_5[ e-\tweak extra-offset #'(-0.275 . 0.412) _3] \stemUp \once \override Beam.positions = #'(2.71 . 2.90) g^1[ c'^4] \stemDown \once \override Beam.positions = #'(-5.31 . -4.80) c[ f] \stemUp \once \override Beam.positions = #'(2.80 . 3.10) a![ c'] \stemDown \once \override Beam.positions = #'(-5.11 . -4.80) c[ g] \stemUp \once \override Beam.positions = #'(3.30 . 3.31) bes![ c'] \stemDown \once \override Beam.positions = #'(-5.51 . -5.09) c[ e] \stemUp \once \override Beam.positions = #'(2.71 . 2.80) g[ c'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.01) (Y-offset . 123.09) (alignment-distances . (9.80))) \euterpes-bars "32.33 58.88 82.85 101.06" \euterpes-places "7.939 9.619 12.1 13.33 13.94 15.35 17.92 19.24 19.76 21.17 23.65 24.98 25.49 26.82 29.38 30.88 | 33.62 35.12 37.7 38.92 39.53 40.86 43.52 44.76 45.28 46.77 49.35 52.0 52.08 53.59 56.06 57.57 | 60.04 61.36 64.03 65.18 65.7 66.85 69.43 70.84 72.25 73.58 74.9 76.22 77.55 78.97 80.29 81.62 | 84.26 85.62 88.06 89.24 89.88 91.24 93.68 94.95 96.31 98.31 100.3" \oneVoice \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.56 . 6.76) f,16-\tweak extra-offset #'(0.069 . 2.265) _5[ c-\tweak extra-offset #'(0 . 4.325) _1 \change Staff = "staff1" \stemDown a-\tweak extra-offset #'(-0.069 . -2.128) ^1 f'^5^\markup{\italic"cresc."}] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.76 . 6.96) f,-\tweak extra-offset #'(-0.069 . 2.197) _5[ d-\tweak extra-offset #'(0.069 . 4.943) _1 \change Staff = "staff1" \stemDown bes-\tweak extra-offset #'(-0.137 . -1.167) ^2 f'^5] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.56 . 6.76) f,[ c \change Staff = "staff1" \stemDown a f'] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.76 . 7.06) f,[ d \change Staff = "staff1" \stemDown bes f'] |
          \oneVoice \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.56 . 6.66) f,16-\tweak extra-offset #'(0 . 1.854) _4[ c-\tweak extra-offset #'(0 . 4.325) _1 \change Staff = "staff1" \stemDown a f'] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.56 . 6.56) f,[ c \change Staff = "staff1" \stemDown a f'] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.46 . 6.46) d,-\tweak extra-offset #'(-0.206 . 1.167) _5[ c-\tweak extra-offset #'(-0.069 . 4.325) _1 \change Staff = "staff1" \stemDown a-\tweak extra-offset #'(-0.1 . -1.96) ^1 fis'-\tweak extra-offset #'(-0.266 . -0.072) ^4] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.26 . 6.56) d,[ c \change Staff = "staff1" \stemDown a fis'] |
          \oneVoice \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.86 . 6.96) g,16-\tweak extra-offset #'(0 . 3.089) _5[ d-\tweak extra-offset #'(0.137 . 4.943) _1 \change Staff = "staff1" \stemDown bes-\tweak extra-offset #'(-0.137 . -0.481) ^1 g'^5] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.96 . 7.16) g,[ d \change Staff = "staff1" \stemDown bes g'] \stemDown \once \override Beam.positions = #'(-5.21 . -4.89) c-\tweak extra-offset #'(-0.082 . 0.33) _3[ e_1] \stemUp \once \override Beam.positions = #'(5.09 . 5.60) c'^1[ bes'-\tweak extra-offset #'(0.275 . -0.412) ^5] \stemDown \once \override Beam.positions = #'(-5.01 . -4.50) c_4[ g-\tweak extra-offset #'(-0.481 . 0.206) _1] \stemUp \once \override Beam.positions = #'(3.51 . 3.90) bes-\tweak extra-offset #'(0.069 . -0.343) ^2[ e'^5] |
          \oneVoice \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.86 . 6.96) f,16-\tweak extra-offset #'(0 . 2.265) _5[ c-\tweak extra-offset #'(0.137 . 4.394) _1 \change Staff = "staff1" \stemDown a-\tweak extra-offset #'(-0.069 . -1.922) ^1 f'^5] \change Staff = "staff2" \stemUp \once \override Beam.positions = #'(5.46 . 6.76) f,[ c \change Staff = "staff1" \stemDown a-\tweak extra-offset #'(-0.206 . -1.922) ^1 c'-\tweak extra-offset #'(-0.206 . -0.824) ^2] <a f'>8-\tweak extra-offset #'(0 . 0.35) -.) b\rest b4\rest |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 {  \voiceTwo e'8\rest e\rest e'\rest e\rest e'\rest e\rest e'\rest e\rest |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s2 \once \set fingeringOrientations = #'(left) <c-3 e-1>8_\tweak extra-offset #'(0.53 . -0.12) _. e\rest f4\rest |
          } \repeat volta 2 { s1 |
          s2 c16_\tweak extra-offset #'(0.53 . -0.12) _.-\tweak extra-offset #'(-0.103 . 0.24) _2 s s8 f16_\tweak extra-offset #'(0.53 . 0.35) _.-\tweak extra-offset #'(-0.206 . 0.412) _1 s s8 |
          c16_\tweak extra-offset #'(0.53 . -0.12) _. s s8 e16_\tweak extra-offset #'(0.53 . -0.12) _. s s8 g16_\tweak extra-offset #'(0.53 . -0.12) _. s s8 c'16_\tweak extra-offset #'(0.53 . -0.33) _. s s8 |
          f16_\tweak extra-offset #'(0.53 . 0.32) _.\f s s8 a16_\tweak extra-offset #'(0.53 . -0.13) _. s s8 c'16_\tweak extra-offset #'(0.53 . 0.03) _. s s8 f'16_\tweak extra-offset #'(0.53 . -0.12) _. s s8 |
          g'8\rest a\rest g'\rest a\rest g'\rest a\rest g'\rest a\rest |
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
          }
        }
      >>
      \new Staff = "staff2" \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
           \clef bass \key f \major \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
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
          \voiceOne s1 |
          s1 |
          s2 \oneVoice <f, c>8-\tweak extra-offset #'(0 . 0.31) -. r r4 |
          }
        }
        \new Voice {
          \repeat volta 2 { s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          } \repeat volta 2 { \voiceTwo c,16^\tweak extra-offset #'(0 . 0) ^.^\tweak extra-offset #'(-0.31 . 0.86) \p-\tweak extra-offset #'(-0.137 . 0.412) _5 c,\rest c,8\rest e,16^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.165 . 0.439) _4 c,\rest c,8\rest g,16^\tweak extra-offset #'(0 . 0) ^._2 d,\rest d,8\rest c16^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(0 . 1.2) _1 d,\rest d,8\rest |
          f,16_\tweak extra-offset #'(0.53 . -0.12) _._5 s s8 a,16^\tweak extra-offset #'(0 . 0) ^.-\tweak extra-offset #'(-0.137 . 0.343) _4 s s8 s2 |
          s1 |
          s1 |
          \oneVoice s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          s1 |
          \voiceTwo s1 |
          \oneVoice s1 |
          s1 |
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s1 |
          s1 |
          s1 |
          s1 |
          s1 |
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
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.1) } }
  \midi { }
}
