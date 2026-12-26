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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 62, page 33 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \raise #11.47 \with-dimensions #'(0 . 0) #'(-11.47 . 0) \override #'(baseline-skip . 2.30) \column { \fill-line { \line { \hspace #-1.12 \fontsize #-0.23 \line { "+)" "Also practice in" "G♭." } } "" } \fill-line { \line { \hspace #-1.02 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 33
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.64\mm
  paper-height = 293.17\mm
  top-margin = 6.40\mm
  bottom-margin = 3\mm
  left-margin = 12.36\mm
  right-margin = 13.22\mm
  indent = 14.82\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "62.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 3/8 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #0.46 \once \override Score.MetronomeMark.extra-offset = #'(-0.40 . -0.20) \tempo "Vivace." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.05) (alignment-distances . (10.97))) \euterpes-bars "25.85 44.56 64.25 83.52 103.54" \euterpes-places "10.4 12.1 13.9 15.6 17.4 19.2 20.8 22.6 24.4 | 27.5 29.4 31.3 33.1 35.2 37.1 39.1 40.9 42.9 | 46.6 48.5 50.4 52.4 54.4 56.4 58.3 60.2 62.3 | 65.9 67.9 69.9 71.7 73.6 75.7 77.6 79.5 81.4 | 85.8 87.7 89.6 91.4 93.4 95.3 97.3 99.4 101.4" \once \override DynamicLineSpanner.Y-offset = #-5.49 <d'^\tweak extra-offset #'(0 . -0.5) -4 b^\tweak extra-offset #'(0 . -0.4) -2>8-.-\tweak extra-offset #'(-1.0 . 0.4) \p <d' b>-. <d' b>-. |
          <d'^\tweak extra-offset #'(0 . -0.4) -4 b^2>4( <g^1 b^3>8) |
          <g'-\tweak extra-offset #'(0 . 1.9) -5 b-\tweak extra-offset #'(-0.4 . 9.3) -1>-\tweak extra-offset #'(0 . 0.5) \staccato <g' b>-\tweak extra-offset #'(0 . 0.6) \staccato <g' b>-\tweak extra-offset #'(0 . 0.8) \staccato |
          <g'-\tweak extra-offset #'(0 . 1.4) -5 b-\tweak extra-offset #'(0 . 7.4) -1>4( <d'-\tweak extra-offset #'(0 . 1.7) -3 b-\tweak extra-offset #'(0 . 8) -2>8) |
          <g'^2 b'^4>-. <g'^3 d'^1>-. <d'^4 b^2>-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.13) (alignment-distances . (10.94))) \euterpes-bars "26.87 47.93 69.12 90.20 112.12" \euterpes-places "8.4 10.6 12.6 14.8 16.8 18.9 20.8 22.8 25 | 29 31.1 33.25 35.35 37.4 39.6 41.6 43.9 46 | 50.6 52.55 54.5 56.8 58.8 60.9 63 65.2 67.25 | 71.45 73.7 75.8 77.8 79.9 81.9 83.95 86.3 88.3 | 92.75 94.9 96.9 99.05 101.15 103.3 105.4 107.6 109.7" <g-\tweak extra-offset #'(-0.4 . 6.7) -1 b-\tweak extra-offset #'(0 . 0.5) -3>-. <g b>-. <g b>-. |
          <d'^\tweak extra-offset #'(0 . -0.5) -4 b^\tweak extra-offset #'(0 . -0.4) -2>( <c'^\tweak extra-offset #'(0 . -0.5) -3 a^\tweak extra-offset #'(0 . -0.4) -1>-.) <c'^\tweak extra-offset #'(0 . -0.4) -4 a^2>-. |
          <c'-\tweak extra-offset #'(0 . 0.8) -3 a-\tweak extra-offset #'(-0.7 . 5.6) -1>4 r8 |
          <c'^4 a^2>-. <c' a>-. <c' a>-. |
          <c'-\tweak extra-offset #'(0 . 7.9) -1 a'-\tweak extra-offset #'(0 . 1.3) -5>4( <c'-\tweak extra-offset #'(0 . 1.3) -3 a-\tweak extra-offset #'(0 . 7.9) -2>8) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.72) (alignment-distances . (11.16))) \euterpes-bars "24.72 42.62 60.69 77.94 95.88 110.52" \euterpes-places "8.4 10.5 12.3 14 15.9 17.5 19.3 21.4 23 | 26.7 28.4 30.2 32.2 34 35.7 37.5 39.3 41.1 | 44.8 46.6 48.3 49.9 51.9 53.7 55.5 57.3 59.05 | 62.55 64.2 65.95 67.8 69.5 71.3 73 74.8 76.5 | 80.25 82.15 83.7 85.35 87.3 89 90.7 92.6 94.3 | 98.1 99.85 101.5 103.3 105.1 106.9 108.6" <g-\tweak extra-offset #'(0 . 7.2) -2 b-\tweak extra-offset #'(0 . 0.7) -4>-. <g b>-. <g b>-. |
          <g'^\tweak extra-offset #'(0 . -0.3) -5 b^\tweak extra-offset #'(0 . -0.2) -1>4( <g^\tweak extra-offset #'(0 . -0.2) -2 b^\tweak extra-offset #'(0 . -0.4) -3>8) |
          <fis-\tweak extra-offset #'(0 . 6.4) -2 a-\tweak extra-offset #'(-0.4 . 0.0) -4>-. <fis a>-. <fis a>-. |
          << { \voiceOne d'^\tweak extra-offset #'(0 . -0.9) -1-\tweak extra-offset #'(0 . -1.1) -5( c'-\tweak extra-offset #'(0.4 . -0.9) -4 a^\tweak extra-offset #'(0 . -0.9) -2-\tweak extra-offset #'(0.4 . -1.0) -3 } \new Voice { \voiceTwo fis4-\tweak extra-offset #'(-1.7 . -4.1) -1 fis8 } >> \oneVoice |
          g)-\tweak extra-offset #'(0 . -1.5) -1-. g-\tweak extra-offset #'(0 . -0.1) -2-. b-\tweak extra-offset #'(0 . 0.2) -4-. |
          g-\tweak extra-offset #'(-0.6 . -1.1) -1 r r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.34) (alignment-distances . (10.97))) \euterpes-bars "30.48 51.21 71.14 91.19 112.32" \euterpes-places "11.4 13.5 16.4 18.5 20.6 22.5 24.6 26.7 28.7 | 32.3 34.3 37.1 39.1 41.3 43 45.1 47.1 49.1 | 53 55.05 57.1 59.2 61.35 63.3 65.6 67.4 69.3 | 73.25 75.3 77.1 79.1 81.2 83.1 85.3 87.4 89.3 | 93.2 96.3 98.35 100.3 102.2 104.2 106.35 108.35 110.25" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override DynamicLineSpanner.Y-offset = #-5.62 e16-1[-\tweak extra-offset #'(-0.4 . 0) \f a-\tweak extra-offset #'(0.4 . 0) -2 cis'-\tweak extra-offset #'(0.4 . -0.2) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e[ a cis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e[ a cis'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e[ a cis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e[ a cis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e[ a cis'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis-1[ a-\tweak extra-offset #'(0.4 . 0) -2 d'-5] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis[ a d'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis[ a d'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis[ a d'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis[ a d'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis[ a d'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a-\tweak extra-offset #'(0 . -1.1) -1[ cis'-\tweak extra-offset #'(0 . -0.4) -3 e'-5] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ cis' e'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ cis' e'] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.35) (alignment-distances . (11.02))) \euterpes-bars "28.11 48.90 69.36 90.59 112.34" \euterpes-places "8.4 11.3 13.4 15.6 17.6 19.6 21.8 23.8 26 | 30.3 32.3 34.4 36.5 38.5 40.6 42.7 44.8 46.9 | 51 52.9 54.9 57 59.2 61.2 63.2 65.3 67.5 | 71.9 73.9 76 78.1 80.2 82.2 84.2 86.3 88.3 | 93 95 97.1 99.2 101.4 103.4 105.5 107.7 109.7" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ cis' e'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ cis' e'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ cis' e'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a-\tweak extra-offset #'(0 . -1.1) -1[ d'-\tweak extra-offset #'(0 . -0.4) -2 fis'-4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ d' fis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ d' fis'] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ d' fis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ d' fis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a[ d' fis'] } |
          \bar "||" <c'! a'>8-. <c' a'>-. <c' a'>-. |
          <c' a'>4( <c'-\tweak extra-offset #'(0 . 1.9) -3 a-\tweak extra-offset #'(0 . 8.5) -2>8) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.87) (alignment-distances . (11.17))) \euterpes-bars "24.66 42.57 61.01 79.61 97.73 110.76" \euterpes-places "8.4 10.3 12 13.9 15.7 17.5 19.3 21.1 22.9 | 26.5 28.3 30 31.9 33.8 35.5 37.2 39.1 41 | 44.6 46.5 48.1 49.9 51.9 53.7 55.5 57.2 59.1 | 62.9 64.8 66.6 68.6 70.2 72.1 73.8 75.8 77.7 | 81.7 83.4 85.2 86.9 88.8 90.4 92.4 94.2 95.9 | 99.48 101.46 103.24 105.06 108.3" <g^\tweak extra-offset #'(-0.5 . 0.0) -1 b^2>4( <g'^5 b^1>8) |
          <e'-\tweak extra-offset #'(0 . 0.8) -2 c'-\tweak extra-offset #'(0 . 6.2) -1>4( <e'-\tweak extra-offset #'(0 . 8.8) -1 c''-\tweak extra-offset #'(0 . 1.1) -5>8) |
          <g' d' b'-4>( c''-\tweak extra-offset #'(0 . 0.4) -5-.) <g' d' b'-4>-. |
          <fis' d' a'-4>( b')-\tweak extra-offset #'(0 . 0.6) \staccato <fis' d' a'>-. |
          g'-3( d'-1)-. b'-\tweak extra-offset #'(0 . 0.5) -5-\tweak extra-offset #'(0 . 0.6) \staccato |
          g'-3-. r r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { \tupletUp \once \omit TupletBracket \tuplet 3/2 { g,16_4([ b, d)] } \once \omit TupletBracket \tuplet 3/2 { g,([ b, d)] } \once \omit TupletBracket \tuplet 3/2 { g,([ b, d)] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,-\tweak extra-offset #'(0 . 0.2) -4[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } g,8 |
        } \repeat volta 2 { \stemUp a,,_5([ cis,_3 e,_\tweak extra-offset #'(0 . 0.9) -2] \stemNeutral |
        g,4_\tweak extra-offset #'(0 . 0.9) -1) g,8_\tweak extra-offset #'(-0.4 . 0.0) -2( |
        fis,_\tweak extra-offset #'(-0.4 . -0.3) -3[ a,_\tweak extra-offset #'(-0.6 . 0.0) -1 fis,_\tweak extra-offset #'(-0.4 . 0.0) -2] |
        d,4_\tweak extra-offset #'(0 . -0.6) -4) r8 |
        \stemUp a,,([ cis, e,] \stemNeutral |
        g,4) g,8-2( |
        fis,-\tweak extra-offset #'(0 . -1.2) -3[ a,-\tweak extra-offset #'(0 . -0.4) -1 fis,-\tweak extra-offset #'(0 . -0.7) -2] |
        d,4-\tweak extra-offset #'(0 . -1.3) -4) r8 |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,16-4[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,[ a, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,-4[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c,-\tweak extra-offset #'(0 . -1.2) -5[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c,[ e, g,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c,[ e, g,] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ g, b,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ g, b,] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ g, b,] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d,[ a, c] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,-4[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ b, d] } g,8 r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
