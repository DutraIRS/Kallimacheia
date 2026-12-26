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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 61, page 32 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #11.08 \with-dimensions #'(0 . 0) #'(-11.08 . 0) \fill-line { \line { \hspace #-0.45 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 32
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.4\mm
  paper-height = 292.84\mm
  top-margin = 6.06\mm
  bottom-margin = 3\mm
  left-margin = 14.13\mm
  right-margin = 11.08\mm
  indent = 13.37\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "61." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.49 \once \override Score.MetronomeMark.extra-offset = #'(-0.55 . 0.65) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.24) (alignment-distances . (10.42))) \euterpes-bars "61.61 105.25" \euterpes-places "10 13 16.3 19.5 22.8 26.1 29.2 32.4 35.6 38.7 41.9 45.1 48.25 51.6 54.85 58.2 | 65.13 68.28 71.68 75.03 78.23 81.38 84.64 87.79 91.14 95.4 100.07" \once \override DynamicLineSpanner.Y-offset = #-5.69 c'16\rest-\tweak extra-offset #'(-0.5 . 0.3) \f c-\tweak extra-offset #'(0 . -2.3) -1( d e-\tweak extra-offset #'(0.4 . -0.7) -3 f-\tweak extra-offset #'(0 . -0.8) -1 g a b-\tweak extra-offset #'(0.4 . -0.6) -4 c'-\tweak extra-offset #'(0 . -0.4) -1 d' e' f'-1 g' a' b' c''-\tweak extra-offset #'(0 . -0.9) -5 |
        b'-\tweak extra-offset #'(0.1 . 0.2) -4 a'-\tweak extra-offset #'(0.2 . 0.0) -3 g'-\tweak extra-offset #'(0.2 . 0.0) -2 a'-\tweak extra-offset #'(0 . 0.0) -3 b'-\tweak extra-offset #'(0 . 0.0) -1 c'' d'' e'' f''8-\tweak extra-offset #'(0.2 . -0.2) -5) r r4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.95) (alignment-distances . (10.70))) \euterpes-bars "42.94 74.35 112.63" \euterpes-places "6.6 8.5 11 13.2 15.5 17.7 20.1 22.4 24.7 27 29.1 31.5 33.9 36.1 38.5 40.7 | 45.13 47.33 49.78 52.07 54.37 56.66 58.96 61.11 63.5 66.7 70.05 | 77.4 79.4 81.7 84 86.1 88.4 90.6 92.9 95.1 97.2 99.6 101.9 104 106.1 108.4 110.7" \once \override DynamicLineSpanner.Y-offset = #-5.3 c'16\rest-\tweak extra-offset #'(-1.0 . 0.2) \sf \ottava #1 \set Staff.ottavation = "8" d'''-5( c''' b'' a'' g''-1 f''-3 e'' \ottava #0 d''-1 c''-\tweak extra-offset #'(0 . -0.6) -4 b' a' g'-1 f'-4 e'-3 d'-2 |
        e'-\tweak extra-offset #'(0 . 0.0) -3 d' e' f' g'-\tweak extra-offset #'(0 . -0.4) -5 f' e' d' c'8-\tweak extra-offset #'(0 . -0.4) -1) r r4 |
        fis'16-3( g' fis' e' d' e' fis' g' a'8-\tweak extra-offset #'(0 . -0.4) -5) r r4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.95) (alignment-distances . (10.59))) \euterpes-bars "42.64 81.25 110.88" \euterpes-places "6.3 8.7 10.9 13.2 15.4 17.7 19.8 22.2 24.4 26.6 29 31.3 33.5 35.8 38.2 40.5 | 44.9 47.3 49.5 51.7 53.8 56.1 58.2 60.6 62.7 64.9 67 69.3 71.7 74 77.1 79.3 | 83.74 86.03 88.18 90.38 92.73 95.03 97.23 99.48 101.78 104.91 108.1" b'16-3( c'' b' a' g' a' b' c'' d''8-5) r r4 |
        d'8-1( b'-\tweak extra-offset #'(0 . -0.4) -5 g'-4 d'-\tweak extra-offset #'(0 . -0.4) -2 b-\tweak extra-offset #'(0 . -1.4) -1 d'-\tweak extra-offset #'(0 . -0.5) -5 c'-\tweak extra-offset #'(0 . -0.5) -4 a |
        g-\tweak extra-offset #'(-0.2 . -1.9) -1) r <g' d' b>-\tweak extra-offset #'(0 . 0.5) \staccato r <g' d' b>-\tweak extra-offset #'(0 . 0.6) \staccato r r4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.69) (alignment-distances . (10.17))) \euterpes-bars "61.61 112.51" \euterpes-places "13.4 17.4 20.4 23.5 26.3 29.3 32.2 35.1 38 41.2 44 47 49.9 52.9 56 59 | 64.7 67.8 70.7 73.6 76.6 79.6 82.6 85.5 88.5 91.5 94.4 97.3 100.3 103.3 106.4 109.2" \grace s8 r16-\tweak extra-offset #'(-0.2 . -1.1) \f f'!-1( g' a'-3 b'-1 c'' d'' e'' f''-5 e'' d'' c'' b'-1 a'-3 g' f'-\tweak extra-offset #'(0 . -0.4) -1) |
        r e'-\tweak extra-offset #'(0 . -0.7) -1( f' g' a'-1 b' c'' d'' e''-\tweak extra-offset #'(0 . -0.5) -5 d'' c'' b' a'-\tweak extra-offset #'(0 . -0.4) -1 g'-\tweak extra-offset #'(0 . -0.4) -3 f' e'-\tweak extra-offset #'(0 . -0.8) -1) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.09) (alignment-distances . (10.80))) \euterpes-bars "40.12 76.20 112.48" \euterpes-places "6.55 8.4 10.5 12.8 15.1 17.3 19.4 21.5 23.7 25.8 27.9 30.1 32.3 34.3 36.4 38.5 | 42.4 44.5 46.6 48.7 50.7 52.9 55.1 57.2 59.3 61.4 63.5 65.7 67.6 69.8 72 74 | 78.5 80.5 82.8 84.8 87 89.1 91.3 93.2 95.6 97.5 99.9 101.9 104 106.3 108.4 110.4" r d'-1( e' f' g'-1 a' b' c'' d'' c'' b' a' g'^1 f'-3 e' d') |
        r c'-\tweak extra-offset #'(0 . -0.5) -1( d' e' f'-\tweak extra-offset #'(0 . -1.4) -1 g' a' b' c'' b' a' g' f'-1 e'-3 d' c') |
        <f'-\tweak extra-offset #'(0 . 7.6) -3 a'-\tweak extra-offset #'(0 . 1.4) -5>2 <f'-\tweak extra-offset #'(0 . 7.6) -2 a'-\tweak extra-offset #'(0 . 0.8) -4>4-. <f' a'>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.52) (alignment-distances . (10.66))) \euterpes-bars "42.65 81.43 110.98" \euterpes-places "6.25 10.2 12.4 14.5 16.7 18.9 21.1 23.3 25.4 27.7 29.9 32.1 34.2 36.3 38.5 40.8 | 44.9 47.1 49.1 51.5 53.6 55.9 58 60.3 62.6 64.8 67 69.2 71.3 73.6 75.7 78 | 83.62 85.92 87.98 90.18 92.33 94.48 96.64 98.79 100.69 104.47 107.7" <g'^\tweak extra-offset #'(0 . -0.4) -3 e'^1>2 r16 e'-\tweak extra-offset #'(0 . -0.6) -1( f' g'-3 a'-1 b' c'' d'') |
        e''8( c'' g' e'-1 g'-5 f' d' b |
        c') r <g' e' c''>-. r <g' e' c''>-. r r4 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { <g, e, c,_4>1 |
        <g, f, d,_\tweak extra-offset #'(-0.4 . 0.0) -3>8-. r <g, f, d,>-. r <g, f, d,>-. r r4 |
        <g, d, b,,_5>1 |
        <g, e, c,>8-. r <g, e, c,>-. r <g, e, c,>-. r r4 |
        d,16-\tweak extra-offset #'(0 . -1.1) -5 c a, c d, c a, c d, c a, c d, c a, c |
        d, b, g, b, d, b, g, b, d, b, g, b, d, b, g, b, |
        d, b, g, b, d, b, g, b, d, b, g, b, d, c fis, c |
        g,-\tweak extra-offset #'(0.2 . -0.3) -4 d b, d g, d b, d g,8 r r4 |
        } \repeat volta 2 { \grace s8 \clef treble <g d b,_5>2 <g d b,>4-. <g d b,>-. |
        <g e c_4>2 <g e c>4-. <g e c>-\tweak extra-offset #'(0 . -0.4) \staccato |
        \clef bass <g, f^\tweak extra-offset #'(-1.7 . -3.0) -1 b,^\tweak extra-offset #'(-1.6 . -3.5) -3>2 <g, f b,>4-. <g, f b,>-. |
        <e-\tweak extra-offset #'(-1.6 . -1.9) -1 c-\tweak extra-offset #'(-1.4 . 5.8) -2>8-. r <e c>-. r <e c>-. r r4 |
        r16 f,,( g,, a,, b,, c,-\tweak extra-offset #'(0.4 . -1.1) -1 d,-\tweak extra-offset #'(0.6 . -1.2) -3 e, f,-\tweak extra-offset #'(0 . -0.7) -1 g,-4 a, b, c-\tweak extra-offset #'(0 . -0.4) -1 d-\tweak extra-offset #'(0 . -0.5) -3 e f) |
        r16 \clef treble c_5( d e f g_1 a_3 b c'8) r r4 |
        \clef bass g,16 e c e g, e c e g, f d f g, f d f |
        \clef treble c_\tweak extra-offset #'(0.2 . -0.3) -4 g e g c g e g c8 r r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
