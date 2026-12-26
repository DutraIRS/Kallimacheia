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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 71, page 39 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.21)

\paper {
  oddFooterMarkup = \markup \raise #8.39 \with-dimensions #'(0 . 0) #'(-8.39 . 0) \override #'(baseline-skip . 2.53) \column { \fill-line { \line { \hspace #0.35 \bold \fontsize #-2.50 "11038" } "" } \fill-line { \line { \hspace #1.76 \fontsize #-0.23 \line { "+)" "Also practice in" "F♯" } } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 39
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.55\mm
  paper-height = 293.04\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 13.98\mm
  right-margin = 10.49\mm
  indent = 12.19\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #74.9
}

\header {
  title = \markup \normal-weight \fontsize #1.1 "Melodic Exercises"
  subtitle = \markup \normal-weight \fontsize #1.5 "with and without Embellishments."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "71.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #0.65 \once \override Score.MetronomeMark.extra-offset = #'(0.00 . 1.35) \tempo "Andante." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.37) (alignment-distances . (11.10))) \euterpes-bars "29.94 49.10 68.19 88.97 107.72" \euterpes-places "11.7 14.4 16.7 19 21 23.1 25.3 27.9 | 31.94 34.3 36.4 38.5 40.7 42.9 45.1 47.5 | 50.9 53.2 55.6 57.8 59.9 62.1 64.1 66.4 | 69.8 72.2 74.7 76.8 79.9 82.45 84.5 86.9 | 90.86 93.1 95.2 97.15 99.4 101.6 103.73 105.55" \once \override DynamicLineSpanner.Y-offset = #-4.08 f'2-\tweak extra-offset #'(0 . -0.1) -2(-\tweak extra-offset #'(-0.8 . 1.0) \p-\tweak extra-offset #'(1.6 . 11.4) _\markup { \fontsize #-0.3 \italic \bold "cantabile." } c'4-\tweak extra-offset #'(0 . -0.6) -1 a'-\tweak extra-offset #'(0 . -1.1) -4 |
        g'2 c'4^\tweak extra-offset #'(0 . -0.4) -1 bes'-\tweak extra-offset #'(0 . -0.4) -4 |
        a'4.-\tweak extra-offset #'(0 . 0.5) -3) a'8-\tweak extra-offset #'(0 . -0.7) -2( c''-\tweak extra-offset #'(0 . 0) -5 bes'-\tweak extra-offset #'(0 . -2.1) -4 d'-\tweak extra-offset #'(0 . 0.2) -1 g'-\tweak extra-offset #'(0 . 0.6) -4 |
        f'2 e'4) r |
        f'2-\tweak extra-offset #'(0 . 0.8) -2( c'4 a' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.19) (alignment-distances . (11.52))) \euterpes-bars "27.55 52.17 70.21 94.72 115.05" \euterpes-places "9.35 11.65 13.85 16.1 18.4 20.95 23.25 25.55 | 30.2 32.5 34.7 36.85 39.2 41.65 44 47.4 | 55.12 57.4 59.72 61.9 64.22 66.99 | 76.8 79.1 81.4 83.5 85.8 88.15 90.5 92.7 | 96.71 99.01 101.51 103.86 106.21 108.5 110.85 113.05" g'2-\tweak extra-offset #'(-0.4 . -0.2) -3 c'4 c''-\tweak extra-offset #'(0.1 . -0.7) -5 |
        b'!8-\tweak extra-offset #'(0 . -0.6) -4 a'-\tweak extra-offset #'(0 . -1.0) -3 f'-\tweak extra-offset #'(0 . 0.4) -2 d'-\tweak extra-offset #'(0 . 0.4) -1 e'-\tweak extra-offset #'(0 . -0.3) -3 f'-\tweak extra-offset #'(0 . -0.6) -4 a-\tweak extra-offset #'(-0.4 . -2.5) -1 b!-\tweak extra-offset #'(-0.1 . -1.4) -2) |
        <d' b!>2( c'4-\tweak extra-offset #'(0 . 0.0) -3) r |
        } \repeat volta 2 { \grace s8 g'4.-\tweak extra-offset #'(0 . 0.0) -2 g'8-\tweak extra-offset #'(0 . -1.0) -1( c''-5 bes'! a' g' |
        f'4.-\tweak extra-offset #'(0 . 0.4) -1 g'8 a'4) r8 f'-\tweak extra-offset #'(0 . 1.0) -3( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.25) (alignment-distances . (9.88))) \euterpes-bars "24.35 44.21 62.10 79.38 96.98 113.66" \euterpes-places "9.25 11.24 13.1 15 17 18.95 21 22.9 | 25.89 27.6 29.6 31.65 33.9 38.85 40.75 42.46 | 45.81 47.98 50.25 52.16 54.43 56.6 58.62 60.63 | 63.75 65.8 68 69.8 71.8 73.85 75.85 77.7 | 80.9 83.15 85.2 87 88.9 91.25 93.5 95.4 | 98.73 101.23 103.12 105.07 107.31 110.49" e'4.-\tweak extra-offset #'(-0.1 . 0.0) -2) e'8-\tweak extra-offset #'(0.1 . -0.9) -3( f'-\tweak extra-offset #'(0.1 . -1.3) -4 c'-\tweak extra-offset #'(0 . -0.6) -1 f'-\tweak extra-offset #'(0 . 0.0) -2 a'-\tweak extra-offset #'(-0.1 . -0.4) -4) |
        a'2-3( g'4-\tweak extra-offset #'(0 . 0.0) -2) r |
        a'2-3( \once \override DynamicLineSpanner.Y-offset = #-2.03 f'4\< c''-\tweak extra-offset #'(-0.1 . 0.0) -4) |
        c''8-\tweak extra-offset #'(-0.1 . 0.4) -5(\! bes' a' bes' d'-1 a'4-\tweak extra-offset #'(0 . -1.0) -3 g'8-\tweak extra-offset #'(0.1 . -1.1) -2 |
        f'4.-\tweak extra-offset #'(0 . -0.4) -1) f'8-\tweak extra-offset #'(0 . -1.1) -2( e' d'' c'' e'-\tweak extra-offset #'(0 . -0.8) -1) |
        <g'-\tweak extra-offset #'(0 . 1.8) -4 e'-\tweak extra-offset #'(0.1 . 7.7) -2>2( f'4) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key f \major \repeat volta 2 { f,8-\tweak extra-offset #'(0 . -3.0) -4( a, c a, f, a, c a,) |
          e,( g, c g, e, g, c g,_\tweak extra-offset #'(0 . -2.8) -4_\tweak extra-offset #'(0.4 . -2.8) -1) |
          f,( a, c a,) bes,,( d, g, d,) |
          c,8[( f, a,-\tweak extra-offset #'(0.6 . -0.2) -1 f,-\tweak extra-offset #'(0.6 . -0.3) -3] \oneVoice g,-\tweak extra-offset #'(0 . 0.7) -2[ c-\tweak extra-offset #'(0 . 0.1) -1 bes,-\tweak extra-offset #'(0.4 . -0.1) -2 g,-\tweak extra-offset #'(0 . 0.1) -3]) \voiceOne |
          f,8( a, c a, f, a, c a,) |
          e,( g, c g, e, g, c g,) |
          f,-\tweak extra-offset #'(0 . -3.1) -5( a, d a,) g,^\tweak extra-offset #'(0 . -3.8) -5( d f d) |
          \clef treble c8-\tweak extra-offset #'(0.6 . -0.2) -5( f g f e4-\tweak extra-offset #'(0 . -0.6) -3) \oneVoice r \clef bass |
          } \oneVoice \repeat volta 2 { \grace s8 \clef treble <e^\tweak extra-offset #'(-0.2 . -1.3) -3 bes!^\tweak extra-offset #'(-0.3 . -1.3) -1>8^( c^5 <e bes> c <e bes> c <e bes> c) |
          <f^2 a^\tweak extra-offset #'(-0.4 . -0.4) -1>8^( c <f a> c <f a> c <f a> c) |
          <g bes>8^( c <g bes> c <f a> c <f a> c) |
          <f a>8^( c <f a> c <g e>8-.) \clef bass c-\tweak extra-offset #'(0 . -0.5) -1([ bes,-\tweak extra-offset #'(0 . -1.0) -2 g,-\tweak extra-offset #'(0 . -1.2) -3]) |
          \voiceOne f,-\tweak extra-offset #'(0 . -3.0) -4( a, c a, f, a, c a,) |
          bes,,-\tweak extra-offset #'(-0.4 . -1.8) -5( d, g, d, bes,, d, g, d,) |
          c,( f, a, f,) c,( g, bes, g,) |
          f,-\tweak extra-offset #'(0.1 . -2.2) -5( bes, c bes, a,4-\tweak extra-offset #'(0 . 1.5) -3) r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { f,2 f, |
          e, e, |
          f, bes,, |
          c,2 s |
          f,2 f, |
          e, e, |
          f, g, |
          c2~ c4 s |
          } \repeat volta 2 { s1 |
          s |
          s |
          s |
          f,2 f, |
          bes,, bes,, |
          c, c, |
          f,2~ f,4 s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.8) } }
  \midi { }
}
