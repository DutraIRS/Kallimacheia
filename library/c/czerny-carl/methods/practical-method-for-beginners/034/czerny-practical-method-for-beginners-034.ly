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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 34, page 18 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 18
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.49\mm
  paper-height = 292.96\mm
  top-margin = 8.72\mm
  bottom-margin = 3\mm
  left-margin = 14.82\mm
  right-margin = 13.54\mm
  indent = 12.02\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "34." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.10) (alignment-distances . (7.95))) \euterpes-bars "26.77 45.91 65.28 84.71 104.00" \euterpes-places "10 12.9 15.9 18.8 21.7 24.6 | 29.2 32.2 35.1 38 40.8 43.7 | 48.5 51.5 54.3 57.2 60 62.8 | 67.6 70.5 73.3 76.6 79.5 82.4 | 87.2 90.1 92.8 95.9 98.7 101.6" \once \override DynamicLineSpanner.Y-offset = #-3.57 <g'^\tweak extra-offset #'(0 . -0.7) -2 e'^\tweak extra-offset #'(0 . -0.6) -1>4(-\tweak extra-offset #'(-0.71 . 0) \p <e' c''>8) <e' c''>4( <g'-\tweak extra-offset #'(0 . 0.9) -4 e'-\tweak extra-offset #'(0.4 . 7.3) -2>8) |
        <e'-\tweak extra-offset #'(0 . 1.3) -3 c'-\tweak extra-offset #'(0 . 6.6) -1>4( <g'-\tweak extra-offset #'(0 . 1.4) -4 e'-\tweak extra-offset #'(0 . 7.5) -2>8) <g'-\tweak extra-offset #'(0 . 1.3) -5 e'-\tweak extra-offset #'(0 . 7.3) -3>4( <e'-\tweak extra-offset #'(0 . 1.3) -3 c'-\tweak extra-offset #'(0 . 7.5) -1>8) |
        <f'^\tweak extra-offset #'(0 . 0.4) -4 d'^\tweak extra-offset #'(0 . 0.2) -2>4 <f'-\tweak extra-offset #'(0 . 1.9) -3 d'-\tweak extra-offset #'(0 . 8.1) -1>8-\tweak extra-offset #'(0 . 0.4) \staccato <f'-\tweak extra-offset #'(0 . 1.7) -4 d'-\tweak extra-offset #'(0 . 7.3) -2>( <g' e'> <f' d'> |
        <e' c'>4) <e c'>8_. <e c'>4. |
        <g' e'>4( <e' c''>8) <e' c''>4( <g'^\tweak extra-offset #'(0 . -0.3) -4 e'^\tweak extra-offset #'(0.4 . -0.3) -2>8) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.29) (alignment-distances . (8.33))) \euterpes-bars "25.33 46.36 67.14 90.40 111.08" \euterpes-places "6.9 10.1 13.3 16.4 19.7 22.8 | 28 31.2 34.3 37.4 40.6 43.8 | 48.7 52.1 55.2 58.3 61.7 64.7 | 72.1 75.1 78.4 81.5 84.7 87.9 | 93.3 96.5 99.4 102.7 105.6 108.5" <e'-\tweak extra-offset #'(0 . 1.2) -3 c'-\tweak extra-offset #'(0 . 6.2) -1>4( <g'^\tweak extra-offset #'(0 . 0.0) -4 e'^\tweak extra-offset #'(0 . 0) -2>8) <g'^\tweak extra-offset #'(0 . -0.2) -5 e'^\tweak extra-offset #'(0 . -0.2) -3>4( <e'-\tweak extra-offset #'(0 . 1.4) -3 c'-\tweak extra-offset #'(0 . 7.8) -1>8) |
        <d'^\tweak extra-offset #'(0 . -1.1) -2 b^\tweak extra-offset #'(0 . -1.0) -1>4( <d'^\tweak extra-offset #'(-1.4 . -5.0) -1 b'^\tweak extra-offset #'(-1.2 . -3.7) -5>8)-. <c' a'^\tweak extra-offset #'(0 . -0.1) -4>( <d' b'^\tweak extra-offset #'(0 . -0.5) -5> <c' a'^\tweak extra-offset #'(0 . -1.0) -4> |
        <g'^\tweak extra-offset #'(0 . -0.6) -5 b>4) <g'^\tweak extra-offset #'(0 . 0.0) -4 b>8-. <g'^\tweak extra-offset #'(0 . -0.1) -5 b>4. |
        } \repeat volta 2 { <f' d''^\tweak extra-offset #'(0 . -0.2) -5>8( <e' c''^\tweak extra-offset #'(0 . -1.0) -4> <d' b'^\tweak extra-offset #'(0 . -0.7) -3>) <d' b'^\tweak extra-offset #'(0 . 0.0) -4>-. <d' b'>-. <d' b'>-. |
        <e' c''>4( <g'^\tweak extra-offset #'(0 . 0) -4 e'^\tweak extra-offset #'(0 . 0.1) -2>8)-. <g'^\tweak extra-offset #'(0 . -0.2) -3 e'^\tweak extra-offset #'(0 . -0.2) -1>4. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.89) (alignment-distances . (9.64))) \euterpes-bars "22.76 40.81 59.09 77.35 95.53 109.32" \euterpes-places "7 9.7 12.2 15.2 17.8 20.5 | 24.9 27.7 30.4 33.2 35.9 38.7 | 43.3 45.8 48.8 51.4 54.2 56.8 | 61.4 64.2 67 69.6 72.5 75.3 | 79.5 82.3 85 87.9 90.6 93.4 | 98 100.7 103.4 106.1" <f' d''-\tweak extra-offset #'(0 . -0.4) -5>8( <e' c''^\tweak extra-offset #'(0 . -0.8) -4> <d' b'-\tweak extra-offset #'(0 . -0.6) -3>) <d' b'-\tweak extra-offset #'(0 . 0.4) -4>-\tweak extra-offset #'(0 . 0.7) \staccato <d' b'>-\tweak extra-offset #'(0 . 0.6) \staccato <d' b'>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <e' c''>4( <g'^\tweak extra-offset #'(0 . 0) -4 e'^\tweak extra-offset #'(0 . 0.1) -2>8)-. <g'-\tweak extra-offset #'(0 . 1.5) -3 e'-\tweak extra-offset #'(0 . 7.1) -1>4. |
        <f'-\tweak extra-offset #'(0 . 7.5) -1 a'-\tweak extra-offset #'(0 . 0.8) -3>8( <g'^\tweak extra-offset #'(0 . -1.1) -2 b'^\tweak extra-offset #'(0 . -1.1) -4> <c''-\tweak extra-offset #'(0 . 1.0) -5 a'-\tweak extra-offset #'(0 . 8.6) -3>) <c'' a'>( <g' b'> <f' a'>) |
        <g'-\tweak extra-offset #'(0 . 1.1) -5 e'-\tweak extra-offset #'(0 . 7.1) -3>4( <e'-\tweak extra-offset #'(0 . 1.5) -3 c'-\tweak extra-offset #'(0 . 8.2) -1>8)-. <g'-\tweak extra-offset #'(0 . 1.8) -4 e'-\tweak extra-offset #'(0 . 7.3) -2>4. |
        <g'-\tweak extra-offset #'(0 . 1.2) -5 e'-\tweak extra-offset #'(0 . 7.6) -3>8( <f' d'> <e' c'>) <f'-\tweak extra-offset #'(0 . 1.7) -5 d'-\tweak extra-offset #'(0 . 7.4) -3>( <e' c'> <d' b> |
        c'^\tweak extra-offset #'(0 . -0.4) -2) c'^1-. c'^3-. c'4.^\tweak extra-offset #'(0.5 . -0.5) -2-. |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,8^\tweak extra-offset #'(0 . -1.4) -4( e, g,) c,( e, g,) |
        c,( e, g,) c,( e, g,) |
        b,,^\tweak extra-offset #'(0 . -2.1) -5( d, g,) b,,( d, g,) |
        c,( e, g,) c,( e, g,) |
        c,( e, g,) c,( e, g,) |
        c,( e, g,) c,( e, g,) |
        d,-\tweak extra-offset #'(0 . -1.0) -5( g, b,) d,( a, c) |
        g,^\tweak extra-offset #'(0 . -0.6) -4( b, d) g,( b, d) |
        } \repeat volta 2 { g,-\tweak extra-offset #'(0 . -0.6) -5( d f) g,( d f) |
        g,( c e) g,( c e) |
        g,( d f) g,( d f) |
        c^4( e g) c( e g) |
        c^5( f a) c( f a) |
        c^4( e g) c( e g) |
        g,^\tweak extra-offset #'(0 . -0.6) -5( c e) g,( d f |
        <e_\tweak extra-offset #'(0 . 0.8) -2 c_\tweak extra-offset #'(-0.4 . 1.0) -4>) <e c>-. <e c>-. <e_\tweak extra-offset #'(-0.4 . 0.8) -1 c_\tweak extra-offset #'(0 . 0.7) -3>4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
