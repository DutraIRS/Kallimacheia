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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 46, page 24 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 24
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.59\mm
  paper-height = 293.09\mm
  top-margin = 6.5\mm
  bottom-margin = 3\mm
  left-margin = 12.96\mm
  right-margin = 13.97\mm
  indent = 12.87\mm
  short-indent = 0\mm
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "46." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/8 \clef treble \once \override Score.MetronomeMark.font-size = #1.63 \once \override Score.MetronomeMark.extra-offset = #'(0.60 . 1.43) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.57) (alignment-distances . (9.84))) \euterpes-bars "22.56 35.24 46.51 57.56 70.17 82.67 93.41 103.86" \euterpes-places "12.1 15.3 17.8 20 | 24.9 28.1 30.45 32.85 | 37.9 40.9 44 | 49.1 51.8 54.85 | 60.05 62.9 64.9 67.1 | 72.4 75.3 77.5 79.6 | 85.2 88 91 | 95.8 98.5 101.5" \grace s8 c'8\rest-\tweak extra-offset #'(-0.6 . -1.2) \p <g'-\tweak extra-offset #'(0 . 1.2) -3 e'-\tweak extra-offset #'(0 . 8) -1>16([ <f'^2 a'^4>] <g'-\tweak extra-offset #'(0 . 1.6) -3 e'-\tweak extra-offset #'(0 . 8.3) -1>8)-\tweak extra-offset #'(0 . 0.4) \staccato |
        c'\rest <e'-\tweak extra-offset #'(0 . 9.4) -1 c''-\tweak extra-offset #'(0 . 1.4) -4>16([ <g'-\tweak extra-offset #'(0.1 . 10.4) -2 d''-\tweak extra-offset #'(0.2 . 1.9) -5>] <e' c''>8)-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g' e''-\tweak extra-offset #'(0 . 1) -5>-\tweak extra-offset #'(0 . 0.8) \staccato <f' d''-\tweak extra-offset #'(0 . 1) -4>-\tweak extra-offset #'(0 . 0.8) \staccato <e' c''-\tweak extra-offset #'(0 . 0.5) -3>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <e' c''-\tweak extra-offset #'(0 . 0.4) -4>4. |
        r8 <g'-\tweak extra-offset #'(0 . 1.6) -3 d'-\tweak extra-offset #'(0 . 8) -1>16([ <f'-\tweak extra-offset #'(0 . 8.7) -2 a'-\tweak extra-offset #'(0 . 2.0) -4>] <g'-\tweak extra-offset #'(0.4 . 1.5) -3 d'-\tweak extra-offset #'(0 . 8.1) -1>8) |
        r <g'^1 d''^4>16([ <e''-\tweak extra-offset #'(0 . 1.6) -5 b'-\tweak extra-offset #'(0 . 10.0) -2>] <g'-\tweak extra-offset #'(0.6 . 9.2) -1 d''-\tweak extra-offset #'(0.6 . 1.2) -4>8) |
        <f''-\tweak extra-offset #'(0.5 . 1.6) -5 d''-\tweak extra-offset #'(0.4 . 10.7) -3>-\tweak extra-offset #'(0 . 0.6) \staccato <e'' c''>-\tweak extra-offset #'(0 . 0.5) \staccato <d''-\tweak extra-offset #'(0.4 . 1.3) -3 b'-\tweak extra-offset #'(0 . 9.4) -1>-. |
        <d''-\tweak extra-offset #'(0.4 . 1.3) -4 b'-\tweak extra-offset #'(0.4 . 8.8) -2>4. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.98) (alignment-distances . (9.97))) \euterpes-bars "17.46 28.86 42.29 53.69 69.83 86.67 102.37 109.46" \euterpes-places "7 10.3 12.7 15 | 20.05 23.2 26.3 | 31.6 34.75 37 39.4 | 44.9 47.9 51 | 56.1 58.6 61 63.4 65.8 68.1 | 72.8 75.3 77.6 80 82.4 84.7 | 88.9 91.4 93.7 96.1 98.4 100.8 | 104.61 106.4" c'8\rest \ottava #1 \set Staff.ottavation = "8" <e''-\tweak extra-offset #'(0 . 1.6) -3 c''-\tweak extra-offset #'(-0.4 . 8.1) -1>16([ <f'' d''>] <e'' c''>8) |
        <g''-\tweak extra-offset #'(0 . 1.8) -5 e''-\tweak extra-offset #'(0 . 7.8) -3> <f'' d''> <e'' c''> |
        r <c'''-\tweak extra-offset #'(0 . 2) -3 a''-\tweak extra-offset #'(0 . 9.6) -1>16([ <d''' b''>] <c''' a''>8) |
        <e''' c'''>( <d''' b''> <c''' a''>) |
        \once \override DynamicLineSpanner.Y-offset = #-5.38 b''16-3-\tweak extra-offset #'(-0.7 . 0.3) \f d'''-5 c''' b'' a'' g''-1 |
        fis''-4 e'' d'' c''-\tweak extra-offset #'(0 . -0.5) -1 b'-\tweak extra-offset #'(0 . -1.3) -3 a'-\tweak extra-offset #'(0 . -1.9) -2 |
        g'_\tweak extra-offset #'(0 . 5.5) -1 b' d'' g'' d'' b' |
        g'4 \ottava #0 r8 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.66) (alignment-distances . (9.80))) \euterpes-bars "24.24 38.82 51.25 63.33 76.46 87.85 99.37 110.99" \euterpes-places "12 16.2 18.7 21.4 | 27.6 31.9 36.15 | 41.75 45.15 48.3 | 54.05 57.5 60.6 | 65.9 69.3 71.3 73.6 | 79 82 85.2 | 90.3 93.4 96.6 | 101.9 105 108.1" \once \override DynamicLineSpanner.Y-offset = #-4.94 <g'^\tweak extra-offset #'(0 . 0.6) -5 f'!^\tweak extra-offset #'(0 . 0.5) -4 d'^\tweak extra-offset #'(0 . 0.6) -2>-\tweak extra-offset #'(0 . 0.5) \staccato-\tweak extra-offset #'(-0.5 . 0.4) \p <g' f' d'>-. <g' f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g' f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g' f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g' f' d'>-. |
        <g'-\tweak extra-offset #'(0 . 1.9) -5 e'-\tweak extra-offset #'(0 . 1.8) -3 c'-\tweak extra-offset #'(-0.4 . 9.0) -1>-. <g' e' c'>-. <g' e' c'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <g' e' c'>-\tweak extra-offset #'(0 . 0.5) \staccato <g' e' c'> <g' e' c'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.4) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g f' d'>-\tweak extra-offset #'(0 . 0.4) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.4) \staccato <g f' d'>-. |
        <g e'-4 c'>-. <g e' c'>-. <g e' c'>-. |
        <g e' c'>-. <g e' c'>-. <g e' c'>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.80) (alignment-distances . (11.43))) \euterpes-bars "17.70 29.44 42.76 55.97 69.15 82.01 98.00 109.41" \euterpes-places "6.9 10.25 12.6 15 | 20.2 23.35 26.5 | 32 35.2 37.5 39.8 | 45.2 48.5 50.8 53.2 | 58.6 61.7 64.1 66.6 | 71.3 74.5 76.9 79.4 | 84.1 86.4 88.7 91.3 93.6 95.9 | 100.14 103.61 106.83" r <f'-\tweak extra-offset #'(0 . 8.3) -1 a'-\tweak extra-offset #'(0 . 1.1) -3>16([ <g' b'>] <f' a'>8)-\tweak extra-offset #'(0 . 0.4) \staccato |
        <c'' a'>( <g' b'> <f' a'> |
        g'-2) \ottava #1 \set Staff.ottavation = "8" <g''-\tweak extra-offset #'(0 . 1.1) -3 e''-\tweak extra-offset #'(0 . 7.9) -1>16([ <f'' a''>] <g'' e''>8)-. |
        <f''^\tweak extra-offset #'(0 . 0.4) -4 d''^\tweak extra-offset #'(0 . 0.4) -2>-\tweak extra-offset #'(0 . 0.5) \staccato <f''-\tweak extra-offset #'(0 . 1.0) -3 d''-\tweak extra-offset #'(0 . 7.7) -1>16([ <g'' e''>] <f'' d''>8)-\tweak extra-offset #'(0 . 0.5) \staccato |
        <e''-\tweak extra-offset #'(0 . 1.6) -4 c''-\tweak extra-offset #'(0 . 8) -2>-. <e''-\tweak extra-offset #'(0 . 0.9) -3 c''-\tweak extra-offset #'(0 . 7.7) -1>16([ <f'' d''>] <e'' c''>8)-. |
        <d''-\tweak extra-offset #'(0 . 1.3) -4 b'-\tweak extra-offset #'(0 . 8.0) -2>-. <d''-\tweak extra-offset #'(0 . 1.5) -3 b'-\tweak extra-offset #'(0 . 7.4) -1>16([ <e'' c''>] <d'' b'>8) |
        c''16( e'' g'' c''' g'' e'' |
        c''8) \ottava #0 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \grace s8 \clef treble c8_4-\tweak extra-offset #'(1.50 . 1.84) ^\markup { \fontsize #1.50 \italic "stacc. il basso." } <g e> <g e> |
        c <g e> <g e> |
        c <g e> <g e> |
        c <g e> <g e> |
        b, <g f d> <g f d> |
        b, <g f d> <g f d> |
        g, <f d b,> <f d b,> |
        g, <f d b,> <f d b,> |
        c <g e> <g e> |
        c <g e> <g e> |
        c_5 <e a> <e a> |
        c <e a> <e a> |
        d <g b> <g b> |
        d <fis c'> <fis c'> |
        <g_\tweak extra-offset #'(0 . -0.7) -2 b_\tweak extra-offset #'(0 . -0.5) -1> <g b> <g b> |
        <g b>4 c'8\rest |
        } \clef bass \repeat volta 2 { r g,16-3([ a,-\tweak extra-offset #'(0 . 0.7) -2] g,8-\tweak extra-offset #'(0 . 0.5) -3) |
        b,-\tweak extra-offset #'(0 . -0.4) -1( a, g, |
        c-\tweak extra-offset #'(0 . -0.4) -1 g,-2 e,^4 |
        c,4._5) |
        r8 g,,16_3([ a,,] g,,8) |
        b,,_\tweak extra-offset #'(0 . -0.1) -1( a,, g,, |
        c,_\tweak extra-offset #'(0 . -0.3) -1 g,, e,, |
        c,,4) r8 |
        f,-4 <c a,> <c a,> |
        f, <c a,> <c a,> |
        e, <g, c> <g, c> |
        f, <d a,> <d a,> |
        g,-5 <e c> <e c> |
        g, <f d> <f d> |
        <e_\tweak extra-offset #'(-0.5 . 0.6) -1 c_\tweak extra-offset #'(-0.4 . 0.6) -3> <e c> <e c> |
        <e c> e,\rest r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
