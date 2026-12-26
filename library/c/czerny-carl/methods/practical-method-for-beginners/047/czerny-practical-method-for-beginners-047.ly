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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 47, page 24 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #10.79 \with-dimensions #'(0 . 0) #'(-10.79 . 0) \fill-line { \line { \hspace #0.30 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 24
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.51\mm
  paper-height = 292.99\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 12.45\mm
  right-margin = 14.73\mm
  indent = 12.61\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "47." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #1.45 \once \override Score.MetronomeMark.extra-offset = #'(0.34 . 0.65) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.01) (alignment-distances . (11.13))) \euterpes-bars "23.71 36.17 48.67 58.29 70.41 81.79 94.10 102.91" \euterpes-places "13.3 16.2 18.3 20.4 22.1 | 25.9 28.7 30.9 32.7 34.7 | 38.4 41.3 43.2 45.05 47 | 50.7 53.4 56.1 | 60.3 63 65.1 67 68.9 | 72.6 75.2 76.9 78.6 80.5 | 84.3 86 87.9 89.5 91.4 92.9 | 96.1 98.8 101.3" c'4.^\tweak extra-offset #'(0 . -1.1) -1(-\tweak extra-offset #'(-0.95 . -0.20) _\markup { \fontsize #1.44 \italic "dolce." } f'8^\tweak extra-offset #'(0 . -0.5) -3 a'^\tweak extra-offset #'(0 . -1.4) -5 f'-\tweak extra-offset #'(0 . -0.5) -3 |
        c'4.-\tweak extra-offset #'(-0.4 . -0.3) -1 a8-\tweak extra-offset #'(0 . -0.4) -2 f-\tweak extra-offset #'(0 . -0.1) -1 d'-\tweak extra-offset #'(0.5 . -1.4) -5 |
        c'4.-\tweak extra-offset #'(0 . -0.6) -4 \stemUp bes8-\tweak extra-offset #'(0.4 . -0.2) -3 g-\tweak extra-offset #'(0 . -1.5) -1 d'^\tweak extra-offset #'(0.6 . -1.1) -5 \stemNeutral |
        c'2^\tweak extra-offset #'(0 . -0.6) -4 a4-\tweak extra-offset #'(0.6 . 0.3) -2) |
        c'4.-\tweak extra-offset #'(0 . -2.1) -1( f'8-2 a'-\tweak extra-offset #'(0 . -1.3) -4 f'-\tweak extra-offset #'(0 . -0.5) -2 |
        e'4.^\tweak extra-offset #'(0 . -0.5) -1 g'8-2 e''-\tweak extra-offset #'(0 . -0.4) -5 c''-3 |
        b'!-\tweak extra-offset #'(0 . -0.1) -1 f''-\tweak extra-offset #'(0 . -0.5) -5 d''-4 b'-\tweak extra-offset #'(0 . -0.1) -2 g'-1 b'-\tweak extra-offset #'(0.5 . 0) -2 |
        c''4-3) r r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.53) (alignment-distances . (10.53))) \euterpes-bars "23.26 36.13 49.89 59.76 72.39 85.74 100.41 110.28" \euterpes-places "12.4 15.1 17 20 21.7 | 25.5 27.5 29.5 32.45 34.6 | 38.3 40.3 42.45 44.3 46.6 48.5 | 52.05 55.1 57.7 | 61.8 63.7 65.9 68.8 70.8 | 74.5 76.3 78.8 82 84.2 | 88 90.1 92.2 94.3 96.6 98.7 | 102.5 105.3 108.3" c'8( bes'-\tweak extra-offset #'(0 . -0.6) -5 g'4.^\tweak extra-offset #'(0 . -1.4) -3 c'8-\tweak extra-offset #'(0 . -2.0) -1) |
        c'-\tweak extra-offset #'(0 . -1.0) -2( as'-\tweak extra-offset #'(0 . -0.6) -5 f'4.-4 c'8-\tweak extra-offset #'(0 . -2.1) -1) |
        c'-\tweak extra-offset #'(0 . -0.9) -2( e'-\tweak extra-offset #'(0 . -1.5) -1 g'-\tweak extra-offset #'(0 . -1.6) -2 bes'-\tweak extra-offset #'(0 . -1.1) -3 d''-\tweak extra-offset #'(0 . -0.5) -5 c''^\tweak extra-offset #'(0 . -0.7) -4) |
        c''2^\tweak extra-offset #'(0 . -0.7) -3( a'4-2) |
        c'8^\tweak extra-offset #'(0 . -1.5) -1( bes'-\tweak extra-offset #'(0 . -1.0) -5 g'4.-\tweak extra-offset #'(0 . -0.6) -3 c'8^\tweak extra-offset #'(0 . -1.5) -1) |
        c'-\tweak extra-offset #'(0 . -1.8) -2( a'-\tweak extra-offset #'(0 . -0.9) -5 f'4.-\tweak extra-offset #'(-0.7 . 0.0) -3-\tweak extra-offset #'(0 . -2.0) -1-\tweak extra-offset #'(0 . -3.5) ^\markup \fontsize #2 "⏜" c''8-\tweak extra-offset #'(0 . -0.7) -5) |
        c''^\tweak extra-offset #'(0 . -0.4) -4( bes'-\tweak extra-offset #'(0 . -1.5) -3 g'-\tweak extra-offset #'(0 . -0.4) -2 e'-\tweak extra-offset #'(0 . -0.6) -1 c'-\tweak extra-offset #'(0 . -0.8) -2 e'-\tweak extra-offset #'(0 . -0.4) -3 |
        f'4^\tweak extra-offset #'(0 . -0.9) -4) r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key f \major \repeat volta 2 { f,4^\tweak extra-offset #'(0 . 0.5) -4 <c a,> <c a,>-. |
        f,( <c a,>) <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        e,( <g, c>) <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato |
        f,( <c a,>) <c a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        f,( <c a,>) <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        g,-\tweak extra-offset #'(0 . -0.4) -5( <e c>) <e c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        g,( <f d>) <f d>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <e-\tweak extra-offset #'(0 . -0.1) -1 c>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-\tweak extra-offset #'(0 . 0.4) \staccato <e c> |
        } \repeat volta 2 { e,-\tweak extra-offset #'(0 . -1.5) -5( <g, c>) <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato |
        f,^\tweak extra-offset #'(0 . -1.0) -4( <c a,>) <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        c,( <g, e, bes,>) <g, e, bes,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        f,^\tweak extra-offset #'(0 . -1.3) -4( <c a,>) <c a,>-. |
        e,( <g, c>) <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        f,( <c a,>) <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        c,( <g, bes,>) <g, bes,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <f,-\tweak extra-offset #'(0 . 7.0) -3 a,-\tweak extra-offset #'(0 . 1.2) -5>-\tweak extra-offset #'(0 . 0.4) \staccato <f, a,>-\tweak extra-offset #'(0 . 0.4) \staccato <f, a,> |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.6) } }
  \midi { }
}
