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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 79, page 43 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.06)

\paper {
  oddFooterMarkup = \markup \raise #9.44 \with-dimensions #'(0 . 0) #'(-9.44 . 0) \fill-line { \line { \hspace #0.05 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 43
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.66\mm
  paper-height = 293.2\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 8.55\mm
  right-margin = 15.25\mm
  indent = 12.71\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "79." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \time 3/8 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #1.28 \once \override Score.MetronomeMark.extra-offset = #'(0.85 . 0.71) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.37) (alignment-distances . (10.40))) \euterpes-bars "22.59 35.02 47.59 60.26 72.79 84.98 97.28 109.20" \euterpes-places "12.5 16.3 19.5 | 25.1 28.4 32 | 37.7 41.25 44.3 | 50.5 54 57.2 | 62.9 66.7 69.7 | 75.4 79.1 82.3 | 87.6 91.1 94.3 | 99.8 103.25 106.2" f4-\tweak extra-offset #'(-0.4 . -1.0) -1(-\tweak extra-offset #'(-0.9 . 11.2) _\markup { \fontsize #1 \italic "legato il basso." } d'8-4~ |
          d'4 bes8-\tweak extra-offset #'(0 . -1.2) -2 |
          \voiceOne a4-\tweak extra-offset #'(-0.6 . 0.0) -1 g'8 |
          f'4.) |
          \oneVoice f4-1( es'8-\tweak extra-offset #'(0 . 0.5) -4~ |
          es'4 c'8-2 |
          \voiceOne bes4-\tweak extra-offset #'(-0.5 . -0.2) -1 g'8 |
          f'4.) |
          \break \oneVoice \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.32) (alignment-distances . (11.79))) \euterpes-bars "21.11 34.40 47.82 61.44 74.76 88.36 102.32 115.11" \euterpes-places "10.55 14.6 18 | 24.1 27.9 31.2 | 37.6 41.3 44.85 | 51.05 54.85 58.1 | 64.6 68.25 71.65 | 77.7 81.5 85.3 | 92 95.7 99.4 | 105.54 109.52 112.9" f'4-2(\< bes'8-\tweak extra-offset #'(-0.5 . -0.5) -4~\! |
          bes'4\> d'8-\tweak extra-offset #'(-0.4 . 0.0) -1~)\! |
          d'8 c'-\tweak extra-offset #'(0 . -0.4) -2-.( d'-\tweak extra-offset #'(0 . -0.6) -1-. |
          es'-2-. f'-\tweak extra-offset #'(0 . -1.1) -3-. g'-4-.) |
          g'-5( f' d'-2~ |
          d') es'( c'-1) |
          c'4.-3( |
          bes8) r r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.51) (alignment-distances . (10.68))) \euterpes-bars "21.04 32.84 48.98 64.84 78.57 91.00 103.60 116.68" \euterpes-places "11.6 15 18.2 | 23.7 27 30.2 | 36.4 40.7 45.3 | 52.1 56.8 61.25 | 68.6 72.4 75.8 | 81.5 85 88.3 | 93.9 97.3 100.9 | 106.8 110.3 114.1" <f c' a>8^(^.-\tweak extra-offset #'(-0.6 . -0.7) \f <f c' a>^. <f c' a>^. |
          <f c' a>^. <f c' a>^. <f c' a>^.) |
          <g c' bes>^(^. <g c' bes>^. <g c' bes>^. |
          <g c' bes>^. <g c' bes>^. <g c' bes>^.) |
          <f c' a>^(^. <f c' a>^. <f c' a>^. |
          <f c' a>^. <f c' a>^. <f c' a>^.) |
          <f d' bes>^(^. <f d' bes>^. <f d' bes>^. |
          <f d' bes>^. <f d' bes>^. <f d' bes>^.) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.07) (alignment-distances . (11.50))) \euterpes-bars "18.63 29.12 45.92 64.43 75.77 93.29 104.35 114.99" \euterpes-places "10.4 13.3 16.2 | 20.9 23.8 26.7 | 31.91 34.2 36.2 38.8 41.1 43.45 | 48.25 50.65 54.6 56.9 59.3 61.7 | 67.1 70.2 73 | 78 83.3 85.7 88.2 90.5 | 95.9 98.8 101.7 | 106.86 109.92 112.58" f'4.-2(-\tweak extra-offset #'(-0.9 . -0.6) \sf\>\startTrillSpan |
          \afterGrace f'4.)\! { e'!16_\( f'16\) \stopTrillSpan } |
          fis'16-\tweak extra-offset #'(0 . -0.5) -3( g'-\tweak extra-offset #'(-0.4 . -0.7) -1 a'-\tweak extra-offset #'(0 . -0.4) -2 g'-\tweak extra-offset #'(-0.4 . 0.0) -1 c''-5 bes' |
          a' g' f'!-\tweak extra-offset #'(0 . -1.2) -1 es'-\tweak extra-offset #'(0 . -1.3) -3 d' c') |
          g'8-\tweak extra-offset #'(0 . 0.4) -5(-\tweak extra-offset #'(-0.5 . -1.0) \p f' d'~ |
          d') \slashedGrace f'8^4_\( es'16-\tweak extra-offset #'(0 . 0.4) -3(\) d' es' c'-\tweak extra-offset #'(-0.4 . -2.0) -1 |
          bes8-\tweak extra-offset #'(0 . -2.0) -2 f \stemDown d' \stemNeutral |
          bes) r r |
          }
        }
        \new Voice {
          \repeat volta 2 { s4. |
          s |
          \voiceTwo a~( |
          a) |
          s |
          s |
          bes~ |
          bes |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          } \repeat volta 2 { s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key bes \major \repeat volta 2 { bes,,8 d, f, |
          bes,, d, f, |
          c, es, a, |
          c, es, a, |
          c, es, a, |
          c, es, a, |
          d,^\tweak extra-offset #'(0.5 . 0.5) -4 f,^2 bes,^1 |
          d, f, bes, |
          d,^\tweak extra-offset #'(0.7 . 0.2) -5 f,^\tweak extra-offset #'(0.4 . -0.3) -3 bes,^\tweak extra-offset #'(0.7 . -0.3) -1 |
          d, f, bes, |
          es, g, c |
          es, g, c |
          f, bes, d |
          f, a, es |
          f, a, es |
          d \oneVoice r r |
          } \repeat volta 2 { f,4-3( a,8-1~ |
          a,4 f,8-3 |
          e,!4-4 g,8-2 |
          c4.-\tweak extra-offset #'(0 . 0.5) -1) |
          es,!4-\tweak extra-offset #'(0 . -1.1) -3( f,8-\tweak extra-offset #'(-0.4 . -0.6) -2~ |
          f,4 es,8-\tweak extra-offset #'(-0.4 . -1.1) -3 |
          d,4-\tweak extra-offset #'(0 . -1.5) -4 f,8-\tweak extra-offset #'(-0.4 . -0.4) -2 |
          bes,4.-\tweak extra-offset #'(0 . 0.6) -1) |
          \voiceOne d,8 f, bes, |
          d, f, bes, |
          es, g, c |
          es, g, c |
          f, bes, d |
          f, a, es |
          \oneVoice <d_\tweak extra-offset #'(-0.4 . 0.9) -1 bes,_\tweak extra-offset #'(0 . 1.0) -2>^(^. <d_\tweak extra-offset #'(-0.4 . 1.0) -1 bes,_\tweak extra-offset #'(0 . 1.0) -3>^. <d bes,>^.) |
          <d bes,> r r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { bes,,4._\tweak extra-offset #'(0 . -0.8) -4 |
          bes,, |
          c,_\tweak extra-offset #'(0 . -0.6) -5 |
          c, |
          c, |
          c, |
          d, |
          d, |
          d, |
          d, |
          es,_4 |
          es, |
          f,_5 |
          f, |
          f, |
          bes,8_\tweak extra-offset #'(-0.4 . 0.4) -1_\tweak extra-offset #'(-0.2 . 0.4) -2 s4 |
          } \repeat volta 2 { s4. |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          d,4._5 |
          d, |
          es,_\tweak extra-offset #'(0.2 . 0.0) -4 |
          es, |
          f,_5 |
          f, |
          s |
          s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
