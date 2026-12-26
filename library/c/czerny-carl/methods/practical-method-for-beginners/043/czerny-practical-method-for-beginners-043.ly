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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 43, page 22 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.69)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 22
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.63\mm
  paper-height = 293.15\mm
  top-margin = 7.89\mm
  bottom-margin = 3\mm
  left-margin = 16.18\mm
  right-margin = 10.59\mm
  indent = 12.45\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1.7
}

\header {
  title = \markup \raise #1.37 \normal-weight \fontsize #1.47 "Exercises"
  subtitle = \markup \normal-weight \fontsize #2.3 "with Rests and other Signs."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "43." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.46 \once \override Score.MetronomeMark.extra-offset = #'(1.48 . 0.24) \tempo "Allegro moderato." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.87) (alignment-distances . (10.47))) \euterpes-bars "12.70 26.85 42.65 63.87 82.39 103.61" \euterpes-places "10.02 | 14.65 17.8 21.05 24 | 29 32.2 35.3 38.4 40.7 | 44.95 47.4 49.8 52.3 54.7 57 59.3 61.8 | 65.9 69.2 71.9 74.7 76.8 78.8 80.8 | 85.29 89 92.8 95.6 97.6 99.8 101.9" \partial 4 r4 |
          r-\tweak extra-offset #'(-0.6 . -1.1) \f <g e c'> r <g e' c'> |
          r <g' e' c'>-\tweak extra-offset #'(0 . 0.5) \staccato <g' e' c''>-\tweak extra-offset #'(0 . 0.7) \staccato c''8( g' |
          e'-1 g'^\tweak extra-offset #'(0 . -0.5) -3) g'-2 g'-1 a'-4( g'-3) e'-2-. c'-\tweak extra-offset #'(0 . -0.4) -1-. |
          e'2-3( d'4-2) g'16-\tweak extra-offset #'(0 . -0.6) -3( b'-5 a' g' |
          fis'2.-\tweak extra-offset #'(0.6 . -0.5) -2) fis'16-2( c''-5 a'-\tweak extra-offset #'(0 . -1.1) -3 fis'-2 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.87) (alignment-distances . (10.13))) \euterpes-bars "24.25 44.41 69.05 90.11 111.04" \euterpes-places "6.7 9.95 13.1 16 18.1 20.3 22.4 | 26.55 29.8 32 34.5 37 39.4 42.5 | 46.6 49.95 52.9 60.2 62.55 64.8 67 | 71.3 75.2 78.35 81.2 83.5 85.8 88.1 | 92.4 95.7 99.2 102.5 104.9 107.1 109.3" g'2.-\tweak extra-offset #'(0 . -0.5) -1) g'16-1( d''-\tweak extra-offset #'(0 . -0.6) -4 b'-2 g'-1 |
          e''4) c'8\rest <e' c''-\tweak extra-offset #'(0 . 0.6) -4>-\tweak extra-offset #'(0 . 0.6) \staccato <d' b'-\tweak extra-offset #'(0 . 0.7) -5>-\tweak extra-offset #'(0 . 0.7) \staccato <c' a'-\tweak extra-offset #'(0 . 0.5) -4>-\tweak extra-offset #'(0 . 0.7) \staccato <g'-\tweak extra-offset #'(0 . 0.5) -5 b>-. <fis'^\tweak extra-offset #'(0 . 0.4) -4 a>-\tweak extra-offset #'(0 . 0.6) \staccato |
          <g' b>4-. <g' d' b>-. <g' d' b>-\tweak extra-offset #'(0 . 0.4) \staccato } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #-4.79 a'16-4(-\tweak extra-offset #'(-0.5 . 0.5) \p g' a' g' |
          d'2.-1) a'16-4( g' a' g' |
          e'2.-1) a'16-5( g'-4 a' g' |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.19) (alignment-distances . (10.09))) \euterpes-bars "18.99 38.79 54.09 74.39 98.99 109.65" \euterpes-places "6.8 10 13.2 16.3 | 21.5 24.6 26.9 29.9 32.55 34.8 36.9 | 41.5 45.25 48.15 51.4 | 56.75 60.1 63.6 66.7 68.6 70.8 72.8 | 76.4 79.5 81.75 83.8 85.8 88 91 93.1 95 97.2 | 101.45 104.3 107.5" \stemUp b4-\tweak extra-offset #'(0.5 . 1) -1)_\tweak extra-offset #'(0.8 . 2.2) \staccato \stemNeutral <g^\tweak extra-offset #'(0.4 . 0.6) -2 b^\tweak extra-offset #'(0.4 . 0.5) -4>-. <g-\tweak extra-offset #'(0 . 7.8) -1 c'-\tweak extra-offset #'(0.5 . 2.6) -3>-. \stemUp <g e'-\tweak extra-offset #'(0 . 2) -5>_\tweak extra-offset #'(0.7 . 2) \staccato \stemNeutral |
          \stemUp <g d'^\tweak extra-offset #'(0 . 1.2) -4>_\tweak extra-offset #'(0.7 . 1.8) \staccato \stemNeutral r r2 |
          <g e c'>4-. <g e' c'>-. <g' e' c'>-. <g' e' c''>-\tweak extra-offset #'(0 . 0.6) \staccato |
          <f' c' a'>-. <f' c'' a'>2 b'16-5( a' g' f'-2 |
          e'4-\tweak extra-offset #'(0 . -0.4) -1) a'16-4( g' a' g' d'4) a'16-4( g' a' g' |
          c'4)-. <g e c'>-. <g e c'>^-
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { r4 |
        <g, e, c,_\tweak extra-offset #'(0 . -0.4) -4> r <g, e, c,> r |
        <g, e, c,>-. <g, e, c,>-. <g, e, c,>-. e,\rest |
        <g, e, c,> r <g, e, c> r |
        r <g,^4 c^1>-\tweak extra-offset #'(0 . 0.5) \staccato <g,^\tweak extra-offset #'(0 . 0.7) -4 b,^\tweak extra-offset #'(0 . 0.7) -2> r |
        r <d c a,_\tweak extra-offset #'(0 . 0.5) -4>-\tweak extra-offset #'(0 . 0.5) \staccato <d c a,>-\tweak extra-offset #'(0 . 0.5) \staccato r |
        r <d-\tweak extra-offset #'(-0.4 . -7.8) -1 b,-\tweak extra-offset #'(0 . -0.8) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <d b,>-\tweak extra-offset #'(0 . 0.5) \staccato r |
        <g, e, c,_\tweak extra-offset #'(0 . -0.9) -4>4-. c,_\tweak extra-offset #'(0 . 0.4) -2_( \stemUp d,_\tweak extra-offset #'(0 . 0.2) -1)_. \stemNeutral d,,-. |
        g,,-. <g,,_4 d, b,,>-. <g,, d, b,,>-. } \repeat volta 2 { r4 |
        r <g,_\tweak extra-offset #'(-0.4 . 0.0) -5 f! b,>-\tweak extra-offset #'(0 . 0.6) \staccato <g, f b,>-\tweak extra-offset #'(0 . 0.5) \staccato r |
        \clef treble r <g e c_4>-. <g e c>-. r |
        \clef bass <g, f d>-\tweak extra-offset #'(0 . 0.4) \staccato <g, f d>-\tweak extra-offset #'(0 . 0.5) \staccato <g, e c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, e c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g, d b,>-\tweak extra-offset #'(0 . 0.4) \staccato g,,8_5( b,,_4 d,-\tweak extra-offset #'(0 . -1.5) -2 g,-\tweak extra-offset #'(0 . -0.4) -1 f,-\tweak extra-offset #'(0 . -0.4) -2 d,) |
        \once \override DynamicLineSpanner.Y-offset = #4.52 <g, e, c,_\tweak extra-offset #'(0 . -0.4) -5>4-.^\tweak extra-offset #'(-0.5 . 0.4) \f <g, e, c,>-. <g, e, c,>-. <g, e, c,>-. |
        <f,_4 c a,>-\tweak extra-offset #'(0 . 0.6) \staccato <f, c a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f, c a,>-\tweak extra-offset #'(0 . 0.5) \staccato r |
        <g,, e, c,> r <g,, f, b,,> r |
        <e, c,_\tweak extra-offset #'(0 . -0.4) -4>-. <g, e, c,>-. <g, e, c,>^-
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
