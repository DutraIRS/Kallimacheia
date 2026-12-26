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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 57, page 29 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.6)

\paper {
  oddFooterMarkup = \markup \raise #9.87 \with-dimensions #'(0 . 0) #'(-9.87 . 0) \fill-line { \line { \hspace #0.20 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 29
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.67\mm
  paper-height = 293.21\mm
  top-margin = 10.01\mm
  bottom-margin = 3\mm
  left-margin = 12.96\mm
  right-margin = 14.57\mm
  indent = 12.79\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "57." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \once \override Score.MetronomeMark.font-size = #0.83 \once \override Score.MetronomeMark.extra-offset = #'(-0.59 . -1.18) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.06) (alignment-distances . (10.06))) \euterpes-bars "29.57 51.19 72.48 103.96" \euterpes-places "11.3 15.1 18.1 21.1 24.1 26.9 | 32.5 36.1 39.1 42.2 45.2 48.4 | 54.1 57.1 60.3 63.3 66.3 69.4 | 75.5 80 82.3 84.8 87.1 89.4 91.7 94 96.6 98.9 101.3" \grace s8 \once \override DynamicLineSpanner.Y-offset = #-5.1 <e'^\tweak extra-offset #'(0 . -0.5) -2 c'^1>8-.-\tweak extra-offset #'(-0.86 . 0) \p-\tweak extra-offset #'(1.50 . 11.60) _\markup { \fontsize #0.11 \italic "stacc." } <g'^3 e'^1>-\tweak extra-offset #'(0 . 0.5) \staccato <g'-\tweak extra-offset #'(0 . 9.3) -2 c''-\tweak extra-offset #'(0 . 1.5) -4>-\tweak extra-offset #'(0 . 0.5) \staccato <e''-\tweak extra-offset #'(0 . 1.7) -5 c''-\tweak extra-offset #'(0 . 10.5) -3>-\tweak extra-offset #'(0 . 0.4) \staccato r r |
        <g'-\tweak extra-offset #'(0 . 1.6) -2 e'-\tweak extra-offset #'(0 . 7.9) -1>-\tweak extra-offset #'(0 . 0.5) \staccato <g'^1 c''^3>-\tweak extra-offset #'(0 . 0.5) \staccato <e''^4 c''^2>-\tweak extra-offset #'(0 . 0.4) \staccato <g''-\tweak extra-offset #'(0 . 1.6) -5 e''-\tweak extra-offset #'(0 . 11.4) -3>-. r r |
        <f''-\tweak extra-offset #'(0 . 1.6) -4 d''-\tweak extra-offset #'(0 . 10.8) -2>-\tweak extra-offset #'(0 . 0.5) \staccato <g'-\tweak extra-offset #'(0 . 9.8) -1 d''-\tweak extra-offset #'(0 . 1.6) -3>-. <f''-\tweak extra-offset #'(0 . 1.7) -5 d''-\tweak extra-offset #'(0 . 10.9) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <e''-\tweak extra-offset #'(0 . 1.7) -4 c''-\tweak extra-offset #'(0 . 10.4) -2>-\tweak extra-offset #'(0 . 0.4) \staccato <g'-\tweak extra-offset #'(0 . 9.6) -1 c''-\tweak extra-offset #'(0 . 1.8) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <e''-\tweak extra-offset #'(0 . 2.1) -4 c''-\tweak extra-offset #'(0 . 10) -2> |
        <d''-\tweak extra-offset #'(0 . 1.7) -3 b'-\tweak extra-offset #'(-0.4 . 9.9) -1>-\tweak extra-offset #'(0 . 0.5) \staccato f''16-5([ e'' d'' c''] b'-1 a'-4 g' f' e'-\tweak extra-offset #'(0 . 0.5) -1 d'-\tweak extra-offset #'(0 . -1.4) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.44) (alignment-distances . (10.15))) \euterpes-bars "25.99 49.53 82.68 109.80" \euterpes-places "5.9 9.8 13 16.4 19.6 22.8 | 29.3 33.4 36.6 39.7 43 46.2 | 52.5 54.8 57.2 59.8 62.2 64.7 68 70.4 72.9 75.4 77.9 80.4 | 85.76 87.94 90.47 92.85 95.28 97.52 99.95 103.99 107.34" <e'-\tweak extra-offset #'(0 . 2.2) -3 c'-\tweak extra-offset #'(0 . 8) -1>8)-. <g'-\tweak extra-offset #'(0 . 1.8) -3 e'-\tweak extra-offset #'(0 . 8) -1>-. <g'^2 c''^4>-. <e''-\tweak extra-offset #'(0 . 1.8) -5 c''-\tweak extra-offset #'(0 . 10.5) -3>-\tweak extra-offset #'(0 . 0.5) \staccato r r |
        <g'-\tweak extra-offset #'(0 . 1.6) -2 d'-\tweak extra-offset #'(0 . 8.1) -1>-\tweak extra-offset #'(0 . 0.4) \staccato <g'-\tweak extra-offset #'(0 . 8.8) -1 b'-\tweak extra-offset #'(0 . 1.5) -3>-. <d''-\tweak extra-offset #'(0 . 1.5) -4 b'-\tweak extra-offset #'(0 . 9.7) -2>-. <g''-\tweak extra-offset #'(0 . 1.6) -5 d''-\tweak extra-offset #'(0 . 11.3) -3>-. r r |
        \ottava #1 \set Staff.ottavation = "8" c'''16-\tweak extra-offset #'(0 . -0.8) -3( d'''-\tweak extra-offset #'(0 . -0.6) -5 c'''-\tweak extra-offset #'(0 . -1.2) -4 b'' a'' g''-1 fis''-4 e'' d'' c'' b'-\tweak extra-offset #'(0 . -1.1) -3 a' |
        g'_\tweak extra-offset #'(-1.8 . -2.0) -1 b' d'' g'' d'' b' g'8) \ottava #0 c'\rest r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.02) (alignment-distances . (10.19))) \euterpes-bars "31.20 55.58 83.68 111.37" \euterpes-places "9.2 11.4 13.3 15.3 17.4 19.5 21.7 25.5 28.5 | 33.7 35.7 37.7 39.9 42 44 46.1 49.7 52.8 | 58 61.1 63 65 67.1 69.3 71.4 73.4 75.4 77.6 79.7 81.7 | 86.1 90.3 92.4 94.5 96.8 98.6 100.8 103 105.1 107.1 109.3" \once \override DynamicLineSpanner.Y-offset = #-4.36 <f'!-\tweak extra-offset #'(0 . 1.6) -4 d'-\tweak extra-offset #'(0 . 7.4) -2>-\tweak extra-offset #'(-0.53 . 0.9) \p r r r <g' e'>-\tweak extra-offset #'(0 . 0.5) \staccato <f' d'>-. |
        <e' c'>-. r r r <g'-\tweak extra-offset #'(0 . 1.7) -5 e'-\tweak extra-offset #'(0 . 8.4) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <e'^4 c'^2>-. |
        <d'^\tweak extra-offset #'(0 . -0.4) -3 b^1>8-.[ r <d' b>-.] <e' c'>-.[ r <e' c'>-.] |
        <d' b>-. c'\rest r r4 c'8\rest |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.17) (alignment-distances . (10.13))) \euterpes-bars "28.06 51.18 82.69 109.88" \euterpes-places "5.9 10 13.5 16.9 21.3 24.7 | 30.9 34.3 37.7 41.1 44.4 47.8 | 53.8 56.2 58.7 61.1 63.55 65.8 68.15 70.6 72.9 75.1 77.7 80.2 | 86.01 88.4 90.74 93.08 95.32 97.86 100.24 103.85 107.36" \stemDown <g^\tweak extra-offset #'(0 . -1.2) -2 e^\tweak extra-offset #'(0 . -1.1) -1>8^.[ <g^1 c'^3>^. <e'^4 c'^2>^.] \stemNeutral <g'^5 e'^3>-. r r |
        <c'-\tweak extra-offset #'(0 . 1.2) -2 a-\tweak extra-offset #'(0 . 7.3) -1>-. <f'-\tweak extra-offset #'(0 . 1.8) -3 c'-\tweak extra-offset #'(0 . 8.3) -1>-\tweak extra-offset #'(0 . 0.7) \staccato <f'^2 a'^4>-\tweak extra-offset #'(0 . 0.5) \staccato <c''-\tweak extra-offset #'(0 . 1.7) -5 a'-\tweak extra-offset #'(0 . 9.5) -3>-\tweak extra-offset #'(0 . 0.5) \staccato r r |
        \once \override DynamicLineSpanner.Y-offset = #-4.73 c'16-\tweak extra-offset #'(0 . -0.5) -1(-\tweak extra-offset #'(-2.1 . 0.2) \f d' e' f'-1 g' a' \ottava #1 \set Staff.ottavation = "8" b'^\tweak extra-offset #'(0 . -1.3) -4 c''-1 d'' e'' f''-4 d''-2 |
        c'' e'' g'' c''' g'' e'' c''8) \ottava #0 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \grace s8 \clef treble <g^\tweak extra-offset #'(-1.4 . -5.2) -1 e^\tweak extra-offset #'(-1.3 . -5.1) -2 c_\tweak extra-offset #'(-1.5 . 1.9) -4>8-\tweak extra-offset #'(0 . -0.5) \staccato c'\rest r r <g e c>-\tweak extra-offset #'(0 . -0.5) \staccato <g e c>-. |
        <g e c>-\tweak extra-offset #'(0 . -0.4) \staccato r r r <g e c>-. <g e c>-. |
        <g d b,>8_.[ r <g d b,>_.] <g e c>_.[ r <e_1 c_3>_.] |
        <g,-\tweak extra-offset #'(-1.7 . 1.5) -5 d-\tweak extra-offset #'(-1.8 . -5.6) -2> r r c'4\rest r8 |
        <g e c_4>-. r c'\rest r <g e c>-. <g e c>-. |
        <g d b,>-\tweak extra-offset #'(0 . -0.5) \staccato r r c'\rest <g d b,>-. <g d b,>-. |
        <e c a,>-. r r \clef bass <fis, d, c>-\tweak extra-offset #'(0 . 0.4) \staccato r r |
        <g,^\tweak extra-offset #'(-1.6 . -3.1) -2 b,>-. <g, b,>-. <g, b,>-. <g,-\tweak extra-offset #'(-1.7 . 4.5) -3 b,-\tweak extra-offset #'(-1.8 . -1.7) -1>-. r r |
        } \repeat volta 2 { g,,16_( b,, d, g, d, b,, g,,8) r r |
        c,16( e, g, c g, e, c,8) r r |
        g,16-\tweak extra-offset #'(0 . -0.7) -1( fis,-\tweak extra-offset #'(0 . -0.5) -2 g, fis, g, fis, g, fis, g, fis, g, fis, |
        g,8)-. f,!16-2([ e,-\tweak extra-offset #'(0 . -0.9) -3 d,^\tweak extra-offset #'(0 . -1.7) -1 c,-\tweak extra-offset #'(0 . -2.0) -2] b,,-\tweak extra-offset #'(0 . -0.8) -3 a,,-\tweak extra-offset #'(0.5 . -0.9) -4 g,,-\tweak extra-offset #'(0 . -1.1) -1 f,,-\tweak extra-offset #'(0.4 . -1.2) -2 e,,-\tweak extra-offset #'(0.4 . -0.9) -3 d,,-\tweak extra-offset #'(0 . -0.7) -4 |
        c,,8)-\tweak extra-offset #'(-0.60 . 1.00) ^\markup { \fontsize #0.94 \italic "cresc." } r r r <g,^\tweak extra-offset #'(-1.7 . -3.2) -1 e,^\tweak extra-offset #'(-1.6 . -3.1) -3 c,_\tweak extra-offset #'(-1.7 . 3.9) -5>-. <g, e, c,>-. |
        <f, a,>-\tweak extra-offset #'(0 . 0.4) \staccato r r r <f, c a,>-\tweak extra-offset #'(0 . 0.4) \staccato <f, c a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g, e c>-\tweak extra-offset #'(0 . 0.5) \staccato e,\rest r <g, f d>-\tweak extra-offset #'(0 . 0.5) \staccato r r |
        <e-\tweak extra-offset #'(-2.1 . -1.9) -1 c-\tweak extra-offset #'(-1.9 . 5.8) -3>-. <e c>-. <e c>-\tweak extra-offset #'(0 . 0.4) \staccato <e-\tweak extra-offset #'(-2.0 . -1.5) -1 c-\tweak extra-offset #'(-1.7 . 5.7) -2> r e,\rest |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
