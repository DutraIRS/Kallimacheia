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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 78, page 43 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.18)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 43
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.44\mm
  paper-height = 292.9\mm
  top-margin = 7.29\mm
  bottom-margin = 3\mm
  left-margin = 8.89\mm
  right-margin = 15.32\mm
  indent = 12.19\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "78." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \time 4/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #0.69 \once \override Score.MetronomeMark.extra-offset = #'(0.15 . 1.50) \tempo "Moderato." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.40) (alignment-distances . (11.22))) \euterpes-bars "17.63 26.98 41.24 54.31 67.29 82.97 96.00 106.76" \euterpes-places "10.8 13.9 16 | 19.4 21.4 23.5 25.2 | 28.9 30.8 32.3 34 35.7 37.3 39.4 | 42.99 46.62 48.59 50.71 | 56.2 60.2 63.29 65.59 | 70.09 73.64 76.94 79.02 | 85.5 88.45 90.9 94.2 | 98.9 103.22 105.27" <f' a>2(-\tweak extra-offset #'(-1.3 . 0.3) \p-\tweak extra-offset #'(1.4 . -0.8) _\markup { \fontsize #1.34 \italic "legato." } <g' bes>4 <f' a> |
          \voiceOne f'4^2^\tweak extra-offset #'(0 . -0.7) -5 e' d' e'-\tweak extra-offset #'(0 . 0.5) -4) |
          f'4^\tweak extra-offset #'(-0.5 . 0.0) -1^3( g'16 f' e' f' <g'-\tweak extra-offset #'(0 . 0.4) -4 e'-\tweak extra-offset #'(0 . 0.4) -2>4 <a'-5 f'-\tweak extra-offset #'(0 . 0.6) -3>) |
          \oneVoice <a' f' c'>2( <g' e' c'>4) r |
          \voiceOne bes'4.-\tweak extra-offset #'(0 . 0.5) -5( g'8-3) a'4-\tweak extra-offset #'(0.3 . 0.0) -4-.( f'-\tweak extra-offset #'(0.4 . -0.5) -3-.) |
          g'4.-\tweak extra-offset #'(0 . 1.1) -5( e'8) f'4-. d'-\tweak extra-offset #'(0 . -0.5) -3-. |
          g'2.^\tweak extra-offset #'(0 . 0.5) -2^\tweak extra-offset #'(0 . 0.6) -5( b!4^\tweak extra-offset #'(-0.4 . -0.3) -1^2) |
          \oneVoice <d'-\tweak extra-offset #'(0 . 0.5) -4 b! g>2^(_\( <c' g>4)\) r |
          } \break \repeat volta 2 { \voiceOne \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.63) (alignment-distances . (11.02))) \euterpes-bars "20.46 32.53 45.58 57.06 68.63 88.02 103.09 113.94" \euterpes-places "10.2 13.8 16.1 18.4 | 22.7 26.1 28.5 30.9 | 35.1 37.9 39.7 41.3 43.6 | 47.9 51.3 53.6 | 59.6 63.35 66.7 | 70.9 74.6 76.4 78.2 80 81.9 86.05 | 90.1 92.9 95.7 97.5 99.2 101.3 | 106 109.63 111.94" c'4.-4( d'8) c'4-.( c'-5-.) |
          c'4.-4( d'8) c'4-.( c'-.) |
          c'4-3( e'8 d') c'4-.( c'-.) |
          \oneVoice <c'^\tweak extra-offset #'(-0.4 . -0.8) -2 a^\tweak extra-offset #'(-0.6 . -0.7) -1>4( a' f'2) |
          \voiceOne <a'-\tweak extra-offset #'(-0.5 . 0.3) -4 f' c'>2(-\tweak extra-offset #'(-0.7 . -0.9) \f \oneVoice <g' c'>4 <a' f' c'> |
          \voiceOne bes'4-\tweak extra-offset #'(-1.6 . -1.5) -3 a'16 bes' c'' bes') d'4-\tweak extra-offset #'(-0.4 . 0.8) -1 g'-\tweak extra-offset #'(0 . 1.1) -5(~-\tweak extra-offset #'(-0.6 . -0.8) \p |
          g' f'-\tweak extra-offset #'(0 . 0.5) -4~ f'8 e' d' e') |
          \oneVoice <g'-\tweak extra-offset #'(-0.3 . 0.4) -5 c'>2^(_\( <f' c'>4)\) r |
          }
        }
        \new Voice {
          \repeat volta 2 { s1 |
          \voiceTwo bes1 |
          c'1 |
          s |
          c'2_> c'4 c' |
          a2_> a4 a |
          c'!4 e'^3 f'^4 g |
          s1 |
          } \repeat volta 2 { e2. e4 |
          f2. f4 |
          g2. g4 |
          s1 |
          s1 |
          f'2_\tweak extra-offset #'(-1.6 . 4.9) -1\> d'\! |
          c'_\tweak extra-offset #'(0 . 0.9) -2 c'_\tweak extra-offset #'(0 . 1.1) -1 |
          s1 |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \key f \major \repeat volta 2 { <c^\tweak extra-offset #'(-1.8 . -1.6) -1 f,_\tweak extra-offset #'(-1.8 . 5.1) -4>2_( <c e,>4 <c f,> |
          <c g,_\tweak extra-offset #'(0 . 1.5) -3>1) |
          \voiceOne c1 |
          s1 |
          \oneVoice \clef treble <g-2 e-\tweak extra-offset #'(0 . 5.7) -4>2_( <a f>4)_._( <a f>_.) |
          <e-2 cis-\tweak extra-offset #'(0 . 6.7) -4>2_( <f d>4)_._( <f d>_.) |
          \clef bass \voiceOne e4( c d <f d>) |
          \oneVoice <f^\tweak extra-offset #'(-1.5 . -1.5) -1 c_\tweak extra-offset #'(-1.5 . 6.1) -4>2^(_\( <e c>4)\) r |
          } \repeat volta 2 { <c_\tweak extra-offset #'(0 . 1.0) -1 bes,!_\tweak extra-offset #'(0 . 1.0) -2>2. <c bes,>4^. |
          <c a,>2. <c a,>4^. |
          <c bes, e,>2. <c bes, e,>4^. |
          <c a, f,>1 |
          <c f,_3>2^( <c e,_4>4 <c es,_3> |
          <bes, f, d,_4>2) <g, d, bes,,_\tweak extra-offset #'(0.4 . -0.6) -5>^( |
          <a, f, c,_4> <bes, g, c,_\tweak extra-offset #'(0 . -0.4) -5>) |
          <bes,-\tweak extra-offset #'(-1.9 . -3.1) -1 e,-\tweak extra-offset #'(-1.8 . -3.3) -3 c,-\tweak extra-offset #'(-1.7 . 2.2) -5>2^(_\( <a, f,>4)\) r |
          }
        }
        \new Voice {
          \repeat volta 2 { s1 |
          s |
          \voiceTwo a,2_2_( g,4 f, |
          \oneVoice c,4 c c,) r |
          s1 |
          s |
          \voiceTwo g,2. g,4 |
          s1 |
          } \repeat volta 2 { s |
          s |
          s |
          s |
          s1 |
          s1 |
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
