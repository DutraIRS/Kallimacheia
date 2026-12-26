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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 54, page 27 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.43)

\paper {
  oddFooterMarkup = \markup \raise #8.96 \with-dimensions #'(0 . 0) #'(-8.96 . 0) \fill-line { \line { \hspace #0.05 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 27
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.57\mm
  paper-height = 293.07\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 14.40\mm
  right-margin = 12.36\mm
  indent = 12.62\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "54." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #-0.11 \once \override Score.MetronomeMark.extra-offset = #'(0.65 . -0.05) \tempo "Moderato." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.67) (alignment-distances . (11.58))) \euterpes-bars "15.49 38.51 61.47 84.63 105.05" \euterpes-places "12.4 | 18.2 20.4 23.4 25.3 27.5 30.3 33.1 35.8 | 40.9 43.8 45.9 48 50.2 53 55.85 58.3 | 64.1 67.9 70.9 73.7 76.4 78.6 80.5 82.7 | 87.9 90.8 93.6 96.2 99.3 102.1" \partial 8 f'8-\tweak extra-offset #'(0 . -0.9) -3(-\tweak extra-offset #'(-2.60 . -1.70) _\markup { \fontsize #0.65 \italic "dolce" } |
        g'16-\tweak extra-offset #'(0 . -1.3) -4 f' e' f' d'4.-\tweak extra-offset #'(0 . -0.4) -1 f'8-\tweak extra-offset #'(0 . -0.7) -3) |
        f'16-\tweak extra-offset #'(0 . -0.7) -4( es'! d' es' c'4.-\tweak extra-offset #'(0 . -0.5) -1 es'8-3 |
        d'-\tweak extra-offset #'(0.4 . -0.3) -2 f'-\tweak extra-offset #'(0 . -0.8) -4 bes-\tweak extra-offset #'(0 . -1.7) -1) bes-\tweak extra-offset #'(0 . -1.2) -2( c'16 bes a bes |
        d'4 c'-3) r8 f'-3( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.68) (alignment-distances . (11.14))) \euterpes-bars "25.26 43.39 59.87 77.98 94.93 112.53" \euterpes-places "9.2 10.8 13.4 15.1 16.5 18.6 20.8 23 | 27.1 29.7 31.5 33.1 34.7 37.1 39.4 41.4 | 45.8 47.9 50.1 52.2 54.5 57.6 | 62.22 65.81 69.06 75.76 | 79.9 81.6 83.1 84.6 86.1 88.3 90.5 92.8 | 97.1 100 101.2 103.2 105.4 107.9 110.1" g'16 f' e' f' d'4. f'8-\tweak extra-offset #'(0 . -0.5) -3) |
        f'16-\tweak extra-offset #'(0 . -0.6) -4( es'! d' es' c'4. es'8-\tweak extra-offset #'(0 . -1.3) -2 |
        d'-\tweak extra-offset #'(0 . 0.4) -1) <d'-\tweak extra-offset #'(0 . 8.5) -2 bes'-\tweak extra-offset #'(0 . 1.5) -5> <c'^1 a'^5> <g'-\tweak extra-offset #'(0 . 1.7) -5 bes-\tweak extra-offset #'(0 . 8.1) -2> <f'-\tweak extra-offset #'(0 . 1.8) -5 a-\tweak extra-offset #'(0 . 8.3) -1> <g-\tweak extra-offset #'(0 . 7.9) -1 e'-\tweak extra-offset #'(0 . 1.6) -4> |
        <g'-\tweak extra-offset #'(-0.1 . 1.3) -5 bes-\tweak extra-offset #'(-0.1 . 7.3) -2>4( <f' a>) r8 } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #-5.28 c''-\tweak extra-offset #'(0.1 . 0.0) -4-\tweak extra-offset #'(0.3 . 0.1) -\tweak extra-offset #'(-0.7 . 0.1) \f |
        c''16-\tweak extra-offset #'(0 . -0.4) -3( d'' c'' a' f'8 f''-5) f''-4-. f''-3-. |
        f''8.-3( d''16 bes'4.-2) d''8-4( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.56) (alignment-distances . (11.02))) \euterpes-bars "25.63 43.41 62.83 81.23 98.94 111.13" \euterpes-places "9.4 11.1 13 14.7 16.5 18.8 21.2 23.5 | 27.8 31 32.5 34.3 36.4 38.9 41 | 45.5 47.4 50 51.7 53.6 55.9 58.4 60.6 | 65.3 68 71 73.6 76.5 79 | 84.3 86.5 89.1 91.4 93.8 96.2 | 101.43 105.12 109.01" c''16-\tweak extra-offset #'(0 . -0.5) -3 d'' c'' a' f'8 f''-\tweak extra-offset #'(0 . -0.4) -5) f''-4-. f''-3-. |
        f''8.( d''16 bes'4.) f'8-\tweak extra-offset #'(0 . -1.6) -1( |
        \once \override DynamicLineSpanner.Y-offset = #-4.38 g'16-4-\tweak extra-offset #'(-0.8 . 0.2) \p f'-3 e'-2 f'-1 bes'4.-\tweak extra-offset #'(0 . -0.5) -4 d'8-\tweak extra-offset #'(0 . -1.4) -1) |
        c'-\tweak extra-offset #'(0 . -0.6) -2-.( d'-\tweak extra-offset #'(0 . -0.9) -3-. es'!-\tweak extra-offset #'(0 . -1.1) -4-. f'-1-.) fis'-\tweak extra-offset #'(0 . -0.4) -2( g'-\tweak extra-offset #'(0 . -0.7) -3 |
        f'!-\tweak extra-offset #'(0 . -0.6) -2) <f'^1 d''^5> <es' c''^2> <d'^1 bes'^4> <es'^2 c''^5> <c'^1 a'^4> |
        <es'-\tweak extra-offset #'(0 . 8.6) -2 c''-\tweak extra-offset #'(0 . 0.9) -5>4( <d' bes'^\tweak extra-offset #'(0.2 . 0.0) -4>) r8
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \key bes \major \repeat volta 2 { r8 |
          \voiceOne bes,8_\tweak extra-offset #'(0.5 . 0.4) -4^( f d f d f) |
          a,^( f c f c f) |
          bes,^( f d f d f) |
          bes,^( d a, c a, c) |
          bes,^( f d f d f) |
          a,^( f c f c f) |
          \oneVoice bes,4-.^( c-. c,-.) |
          c,^\tweak extra-offset #'(-0.2 . -0.4) -4^( f,^1) r8 } \repeat volta 2 { r8 |
          \voiceOne es^\tweak extra-offset #'(0 . -1.3) -2^( f es f es f) |
          d^\tweak extra-offset #'(0 . -1.4) -2^( f d f d f) |
          es^( f es f es f) |
          d^( f d f d f) |
          f,^( bes, f, bes, f, bes,) |
          g,^( c g, c g, c) |
          \oneVoice f,4^\tweak extra-offset #'(0 . -0.7) -3-.^( f,^\tweak extra-offset #'(0 . -0.8) -1-. f,,-.) |
          f,,^\tweak extra-offset #'(0.1 . -0.4) -4_( bes,,) r8
          }
        }
        \new Voice {
          \repeat volta 2 { s8 |
          \voiceTwo bes,2. |
          a, |
          bes, |
          f, |
          bes, |
          a, |
          s |
          s2 s8 } \repeat volta 2 { s |
          a,2._\tweak extra-offset #'(0 . 0.8) -5 |
          bes,_\tweak extra-offset #'(0 . 0.9) -4 |
          a, |
          bes,_\tweak extra-offset #'(0 . 0.5) -4 |
          d,_5 |
          es,_4 |
          s |
          s2 s8
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
