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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 72, page 40 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.06)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 40
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.59\mm
  paper-height = 293.1\mm
  top-margin = 6.61\mm
  bottom-margin = 3\mm
  left-margin = 13.38\mm
  right-margin = 12.53\mm
  indent = 12.45\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "72." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 3/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #1.09 \once \override Score.MetronomeMark.extra-offset = #'(0.70 . 0.96) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.30) (alignment-distances . (8.03))) \euterpes-bars "17.38 33.66 56.30 72.24 89.31 107.99" \euterpes-places "12.8 | 19.6 22 24.6 27 29.4 31.4 | 35.6 37.5 39.15 41.2 43 46.31 49.82 53.53 | 58.05 60.36 63.08 65.43 67.64 70.06 | 74.7 77.15 79.6 82.19 84.59 87.28 | 91.77 95.56 97.95 100.55 102.95 105.55" \partial 8 f'8-3\p |
          f'4.-1( d''8-5 c'' bes' |
          a'16-2 bes' c'' bes' a'4. f'8-1) |
          g'8-\tweak extra-offset #'(0 . 0.4) -3([ f'-\tweak extra-offset #'(0.7 . 0.0) -2)] a'-\tweak extra-offset #'(0 . 0.4) -4([ g'-3)] f'-3([ es'-\tweak extra-offset #'(0.4 . 0.0) -2)] |
          cis'4-\tweak extra-offset #'(0 . -0.4) -2( d'8-3) r r f'-\tweak extra-offset #'(0 . -0.8) -2( |
          e'!4.-1 g'8-\tweak extra-offset #'(0 . -0.4) -2 d''-\tweak extra-offset #'(0 . -0.5) -5 c''-\tweak extra-offset #'(0 . -0.6) -4) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.61) (alignment-distances . (11.83))) \euterpes-bars "27.56 44.09 72.66 92.16 114.83" \euterpes-places "10.34 12.64 14.6 16.85 19.54 21.82 24.51 26.1 | 29.89 32.28 34.99 37.5 40 42.4 | 46.3 50 52 54 56.2 58.52 61.19 68.8 70.6 | 75.1 77.65 80.3 83.05 87.1 89.9 | 94.95 98.05 100.8 103.4 106.3 108.6 110.5 112.95" c''8.-3( a'16-\tweak extra-offset #'(0 . 0.4) -1 f''4.-5 c''16-3 a'-2) |
          g'8-\tweak extra-offset #'(-0.2 . -1.3) -1([ d''-\tweak extra-offset #'(0 . 0.4) -5)] c''-\tweak extra-offset #'(0 . 0.6) -4([ bes'-\tweak extra-offset #'(0.5 . 0.4) -3)] a'-3([ g'-\tweak extra-offset #'(0.5 . 0.0) -2)] |
          f'16-\tweak extra-offset #'(0 . -0.8) -2( e'! a'-\tweak extra-offset #'(0 . -0.4) -4 g'-\tweak extra-offset #'(0 . -0.6) -3) g'4-2( f'8-1) } \repeat volta 2 { g'16-\tweak extra-offset #'(0 . -0.7) -5([ f'-\tweak extra-offset #'(0 . -1.5) -4] |
          c'4.-\tweak extra-offset #'(0 . -0.7) -1 d'8 es'! f'-\tweak extra-offset #'(0 . -1.3) -4 |
          cis'4-\tweak extra-offset #'(0 . -2.6) -2 d'8-1) r g'16-\tweak extra-offset #'(0.4 . -0.9) -5( f'-\tweak extra-offset #'(0 . -1.4) -4 d'-\tweak extra-offset #'(0 . -1.7) -3 bes-\tweak extra-offset #'(0 . -1.0) -2 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.09) (alignment-distances . (11.53))) \euterpes-bars "27.03 42.29 58.2 79.06 95.17 113.18" \euterpes-places "10.2 12.4 14.7 17.12 19.31 19.76 22.98 25 | 29.1 31.5 33.7 35.8 38 40.4 | 44.2 46.2 48.55 51.1 53.4 55.8 | 59.75 62.1 64.7 67.1 68.9 70.9 72.9 75.05 76.95 | 81 83.5 85.7 88.1 90.6 92.85 | 96.9 98.6 100.5 102.5 104.5 107.25 109.6" \stemUp a4^\tweak extra-offset #'(0 . -0.7) -1) a-2_\( \slashedGrace c'8^\tweak extra-offset #'(-0.2 . 0.6) -4 bes16-3 a-\tweak extra-offset #'(0.5 . 0.4) -1 bes-\tweak extra-offset #'(0.5 . 0.3) -2 d'-\tweak extra-offset #'(0.5 . 0.3) -5\) \stemNeutral |
          <d'^\tweak extra-offset #'(0 . 0.4) -4 bes^2>4( <c' a>) r8 f'-\tweak extra-offset #'(0 . 0.4) -2-. |
          f'4.-\tweak extra-offset #'(0 . -0.6) -1( d''8-5 c'' bes' |
          a'-2 g'-1 es''8.-\tweak extra-offset #'(0 . -0.4) -3 d''16-\tweak extra-offset #'(0 . -0.5) -2 c''-\tweak extra-offset #'(0 . -0.9) -1 bes'-\tweak extra-offset #'(0 . -1.0) -4 a'-\tweak extra-offset #'(0 . -1.1) -3 g'-\tweak extra-offset #'(0 . -0.9) -2) |
          f'8-\tweak extra-offset #'(0 . -1.4) -1([ bes'-4)] d'-2([ f'-4)] bes-\tweak extra-offset #'(0 . -0.4) -2([ d'-4)] |
          f'16-\tweak extra-offset #'(0 . -0.5) -5( es' c' a) c'4-\tweak extra-offset #'(0 . -0.7) -3( bes8)
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \key bes \major \repeat volta 2 { r8 \clef treble |
          \voiceOne bes,-\tweak extra-offset #'(0 . -0.2) -4 <f d> <f d> <f d> <f d> <f d> |
          c-\tweak extra-offset #'(0.5 . -0.3) -3 <f es> <f es> <f es> <f es> <f es> |
          a, <f c> <f c> <f c> <f c> <f c> |
          bes, <f d> <f d> <f d> <f d> <f d> |
          bes, <g e!> <g e> <g e> <g e> <g e> |
          a, <f c> <f c> <f c> <f c> <f c> |
          bes,^\tweak extra-offset #'(0.1 . 0.1) -4 <g d> <g d> <g d> <g d> <g d> |
          c_\tweak extra-offset #'(0 . 6.5) -5( <e! bes>-.) bes4( a8) } \repeat volta 2 { \oneVoice r \clef bass \voiceOne |
          a,8-\tweak extra-offset #'(0 . -2.4) -5 <f c> <f c> <f c> <f c> <f c> |
          bes,-\tweak extra-offset #'(0 . -2.8) -4 <f d> <f d> <f d> <f d> <f d> |
          es_\tweak extra-offset #'(0 . 2.2) -2_( f es f d f |
          \oneVoice f,8)^([ f-.) f-2 f-1( es-\tweak extra-offset #'(0 . -0.8) -2 c-\tweak extra-offset #'(0 . -0.7) -3)] |
          \voiceOne bes,-\tweak extra-offset #'(0 . -1.4) -4 <f d> bes, <f d> bes, <f d> |
          es,_\tweak extra-offset #'(0 . -0.5) -5 <g,_\tweak extra-offset #'(0 . 3.0) -3 bes,_\tweak extra-offset #'(0 . 3.0) -1> es, <g, bes,> es, <g, bes,> |
          f,_\tweak extra-offset #'(0 . 0.4) -4 <d bes,> f, <d bes,> f, <d bes,> |
          f,_( <es c>_.) es4-1( d8_\tweak extra-offset #'(0 . 0.7) -1)
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s8 |
          \voiceTwo bes,2._( |
          c |
          a, |
          bes,) |
          bes,_( |
          a, |
          bes, |
          c4 e8[ c] f) } \repeat volta 2 { s |
          a,2. |
          bes, |
          c4_\tweak extra-offset #'(0 . 0.7) -3 c bes,_\tweak extra-offset #'(0 . 3.0) -4 |
          s2. |
          bes,4 bes, bes, |
          es, es, es, |
          f, f, f, |
          f,_( a,8_\tweak extra-offset #'(0 . 0.4) -3[ f,_5] bes,_\tweak extra-offset #'(0.4 . -0.8) -2)
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
