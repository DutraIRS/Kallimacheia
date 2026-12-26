\version "2.26.0"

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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 69, page 38 of the print, 5 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.18)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 38
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.53\mm
  paper-height = 293.02\mm
  top-margin = 8.48\mm
  bottom-margin = 3\mm
  left-margin = 10.50\mm
  right-margin = 13.29\mm
  indent = 12.36\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "69." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #1.43 \once \override Score.MetronomeMark.extra-offset = #'(0.90 . 0.20) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.74) (alignment-distances . (9.27))) \euterpes-bars "43.39 75.93 108.35" \euterpes-places "13.6 16 18.3 20.6 22.9 25.2 27.5 29.8 32.2 35.3 38.3 41.1 | 45.4 48.2 50.6 52.85 55.2 57.4 59.6 62 64 67.1 70.4 73.6 | 77.7 80.2 82.5 84.8 88.2 90.4 92.7 94.9 96.9 100.2 103.1 106" \once \override DynamicLineSpanner.Y-offset = #-5.33 <fis'^\tweak extra-offset #'(0 . -0.4) -2 a'^4>4~-\tweak extra-offset #'(-0.6 . 0.9) \f <fis' a'>16 <fis'^3 d'^1>-. <fis' d'>-. <fis' d'>-. |
        <fis'^2 a'^4>4~ <fis' a'>16 <fis'^\tweak extra-offset #'(0.4 . 0.0) -3 d'^1>-. <fis' d'>-. <fis' d'>-. |
        <g'-\tweak extra-offset #'(0 . 2.1) -4 e'-\tweak extra-offset #'(0 . 7.7) -2>4~ <g' e'>16 <e'-\tweak extra-offset #'(0.4 . 2.0) -3 cis'-\tweak extra-offset #'(0.4 . 8.2) -2>-. <e' cis'>-. <e' cis'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.47) (alignment-distances . (9.14))) \euterpes-bars "47.30 81.61 115.40" \euterpes-places "10.1 12.7 15.1 17.3 19.9 22.3 24.7 26.9 29 31.4 34 36.4 38.85 40.9 43.4 45.7 | 49.9 52.5 54.7 56.9 59.4 61.8 64.3 66.4 68.9 72.4 76.1 79.7 | 84.2 87 89.3 91.6 94 96.7 98.8 101.15 103.4 106.35 109.7 112.9" <fis'^\tweak extra-offset #'(0 . -0.7) -4 d'^\tweak extra-offset #'(0 . -0.6) -1>4 c'32\rest a( b \set stemRightBeamCount = #1 cis'-\tweak extra-offset #'(0 . -1.9) -3 \set stemLeftBeamCount = #1 d'^\tweak extra-offset #'(0 . -1.7) -1 e' fis' g') |
        <fis'-\tweak extra-offset #'(0 . 7.5) -3 a'-\tweak extra-offset #'(0 . 1.5) -5>4~ <fis' a'>16 <fis'-\tweak extra-offset #'(0 . 1.9) -3 d'-\tweak extra-offset #'(0 . 7.7) -1>-\tweak extra-offset #'(0 . 0.5) \staccato <fis' d'>-. <fis' d'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <fis' a'>4~ <fis' a'>16 <fis'-\tweak extra-offset #'(0 . 2) -3 d'-\tweak extra-offset #'(0 . 7.8) -1>-\tweak extra-offset #'(0 . 0.7) \staccato <fis' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <fis' d'>-\tweak extra-offset #'(0 . 0.6) \staccato |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.12) (alignment-distances . (10.38))) \euterpes-bars "41.71 69.79 115.40" \euterpes-places "10.15 12.85 15.21 18.87 21.17 23.41 25.71 27.96 30.36 33.52 36.87 39.82 | 44.5 46.89 50.57 52.86 55.45 57.99 60.27 62.71 64.75 68.47 | 75.52 78.06 80.56 82.91 85.41 87.81 91.77 94.01 96.46 98.96 101.51 103.56 106.01 108.51 110.91 113.19" <e'^\tweak extra-offset #'(-0.1 . 0.0) -4 cis'^\tweak extra-offset #'(-0.1 . 0.0) -2>4~ <e' cis'>16 <cis'-\tweak extra-offset #'(0 . 9.2) -1 a'-\tweak extra-offset #'(0 . 1.5) -4>-. <e'^\tweak extra-offset #'(-0.1 . 0.0) -2 cis''^\tweak extra-offset #'(-0.2 . 0.0) -5>-. <d'^1 b'^5>-. |
        <cis'^2 a'^5>4 r |
        } \repeat volta 2 { a32-\tweak extra-offset #'(0 . -1.9) -1( b cis'-\tweak extra-offset #'(0 . -1.2) -3 \set stemRightBeamCount = #1 d'-\tweak extra-offset #'(-0.1 . -1.0) -1 \set stemLeftBeamCount = #1 e' fis' g'! a' g'8-\tweak extra-offset #'(0 . -0.7) -4) r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.08) (alignment-distances . (9.37))) \euterpes-bars "43.38 79.24 115.52" \euterpes-places "9.75 12.05 14.1 16.2 18.45 20.5 22.35 24.35 26.5 28.6 30.8 32.9 35.1 37.2 39.3 41.35 | 45.12 47.49 49.64 51.59 53.75 55.84 57.93 59.95 62.39 64.62 66.77 68.66 70.95 72.90 75.20 77.29 | 81.5 83.51 85.66 87.81 89.81 91.71 93.8 96 98.1 100.45 102.65 104.8 107.1 109.25 111.15 113.15" fis'32-\tweak extra-offset #'(0.4 . -1.2) -3( d' e' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 g'-\tweak extra-offset #'(-0.2 . -0.4) -1 a' b' cis'' d''8) r |
        a32-\tweak extra-offset #'(0 . -2.4) -1( b cis'-\tweak extra-offset #'(0 . -1.7) -3 \set stemRightBeamCount = #1 d'^\tweak extra-offset #'(0 . -1.3) -1 \set stemLeftBeamCount = #1 e' fis' g' a' g'8) r |
        fis'32^\tweak extra-offset #'(0 . -0.6) -3( d' e' \set stemRightBeamCount = #1 fis' \set stemLeftBeamCount = #1 g'-1 a' b' cis'' d''-\tweak extra-offset #'(0 . -0.9) -5 a'-\tweak extra-offset #'(0 . 0.3) -1 b' \set stemRightBeamCount = #1 cis''-\tweak extra-offset #'(0.2 . 0.0) -3 \set stemLeftBeamCount = #1 d''-\tweak extra-offset #'(-0.1 . 0.0) -1 e'' fis'' g'') |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.97) (alignment-distances . (9.68))) \euterpes-bars "34.12 60.79 94.39 114.40" \euterpes-places "9.7 11.75 13.66 15.56 17.31 19.16 21.01 22.86 24.46 27.57 29.91 32.76 | 35.95 37.7 39.65 41.34 42.24 45.1 45.8 48.91 50.7 53.97 56.41 58.9 | 62.5 64.39 67.74 68.54 73.2 75 76.79 78.74 80.44 82.19 83.99 85.85 87.74 89.4 91.3 92.85 | 95.8 97.9 99.8 101.6 103.3 105.3 107 109.1 110.9 112.7" <fis''^3 a''^5>4~-\tweak extra-offset #'(-0.4 . -1.1) -\tweak extra-offset #'(-0.4 . -1.0) \sf <fis'' a''>16 <fis''^\tweak extra-offset #'(0 . -0.3) -5 d''^\tweak extra-offset #'(0 . -0.2) -2>-. <fis'' d''>-. <fis'' d''>-. |
        <fis''^5 a'^\tweak extra-offset #'(-0.4 . 0.0) -1>4~-\tweak extra-offset #'(-0.4 . -1.0) \sf <fis'' a'>16 <fis' d''-\tweak extra-offset #'(0 . 0.0) -4>-. <fis' d''>-. <fis' d''>-. |
        r32 a''-\tweak extra-offset #'(0 . -0.4) -5( gis''-\tweak extra-offset #'(0.1 . -1.3) -3 \set stemRightBeamCount = #1 a''-\tweak extra-offset #'(0 . -0.8) -5 \set stemLeftBeamCount = #1 g''!^\tweak extra-offset #'(0.2 . -1.4) -4 fis'' e'' d'' cis''-\tweak extra-offset #'(0 . 0.0) -4 b' a' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 fis'-\tweak extra-offset #'(0 . 0.0) -3 e' d' cis'-\tweak extra-offset #'(0 . -0.4) -2 |
        d'-1 e' fis' \set stemRightBeamCount = #1 g'-\tweak extra-offset #'(-0.1 . 0.0) -1 \set stemLeftBeamCount = #1 a' b' cis'' d'' d'8-\tweak extra-offset #'(0 . -0.4) -1) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \key d \major \repeat volta 2 { r32 d,^\tweak extra-offset #'(0 . -1.7) -5( e, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 g, a,-\tweak extra-offset #'(0 . -0.4) -1 b,-\tweak extra-offset #'(0 . -1.9) -3 cis d16) r r8 |
          r32 d,^\tweak extra-offset #'(0 . -1.4) -5( e, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 g, a,-1 b,-3 cis d16) r r8 |
          r32 a,,-\tweak extra-offset #'(0 . -3.0) -5( b,, \set stemRightBeamCount = #1 cis, \set stemLeftBeamCount = #1 d, e,^\tweak extra-offset #'(0 . -1.4) -1 fis,-\tweak extra-offset #'(0 . -0.9) -3 g, a,16) r r8 |
          r32 d,,_\tweak extra-offset #'(0 . -1.3) -5( e,, \set stemRightBeamCount = #1 fis,, \set stemLeftBeamCount = #1 g,, a,,_\tweak extra-offset #'(0 . -0.6) -1 b,,_\tweak extra-offset #'(0 . 0.7) -3 cis, \stemUp d,16) \stemNeutral r r8 |
          r32 d,( e, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 g, a, b, cis d16) r r8 |
          r32 d,( e, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 g, a, b, cis d16) r r8 |
          r32 e,-\tweak extra-offset #'(-0.2 . -1.2) -5( fis, \set stemRightBeamCount = #1 gis, \set stemLeftBeamCount = #1 a, b,-\tweak extra-offset #'(-0.2 . -0.2) -1 cis-\tweak extra-offset #'(0 . 0.0) -3 d e8-.)[ e,-.] |
          r32 a,( gis, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 e, d, cis, b,, a,,8) r |
          } \repeat volta 2 { <e-\tweak extra-offset #'(-1.7 . -3.4) -1 cis-\tweak extra-offset #'(-1.6 . -3.4) -3 a,-\tweak extra-offset #'(-1.6 . 4.1) -5>8-. r cis32-\tweak extra-offset #'(0 . 0.7) -3( d e \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 cis a,-\tweak extra-offset #'(0 . 0.5) -5 b, cis |
          d8-\tweak extra-offset #'(0 . -0.6) -2) r d32^\tweak extra-offset #'(0 . 0.0) -1( cis b,-\tweak extra-offset #'(0 . -0.4) -3 \set stemRightBeamCount = #1 a,^1 \set stemLeftBeamCount = #1 g, fis, e, d,^\tweak extra-offset #'(0 . -1.3) -5 |
          a,8^1) r cis32-3( d e \set stemRightBeamCount = #1 d \set stemLeftBeamCount = #1 cis a,-\tweak extra-offset #'(0.1 . 0.0) -5 b, cis |
          d8) r r4 |
          r32 d,( e, \set stemRightBeamCount = #1 fis, \set stemLeftBeamCount = #1 g, a, b, cis d16) r r8 |
          r32 d,,_( e,, \set stemRightBeamCount = #1 fis,, \set stemLeftBeamCount = #1 g,, a,, b,, cis, \stemUp d,16) \stemNeutral r r8 |
          \stemDown <fis, d, a,,>8-. r <g, e, a,,>-. r \stemNeutral |
          <fis,^\tweak extra-offset #'(0 . -0.4) -1 d,^\tweak extra-offset #'(0.4 . -0.4) -3>8-.[ <fis, d,>-.] <fis, d,>-. r |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
