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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 30, page 16 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.8)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 16
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.7\mm
  paper-height = 293.24\mm
  top-margin = 5.93\mm
  bottom-margin = 3\mm
  left-margin = 16.61\mm
  right-margin = 10.68\mm
  indent = 12.71\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "30." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.58) (alignment-distances . (8.15))) \euterpes-bars "28.85 49.57 66.73 82.97 102.90" \euterpes-places "10.2 13.6 16.2 18.9 21.6 23.5 25.6 27.4 | 31.1 34.5 37 39.7 42.3 44.3 46.2 48.1 | 51.8 54.6 57.2 59.7 62.1 64.7 | 68.9 71.6 73.8 76.3 78.6 80.9 | 85.5 88.3 90.8 93.2 95.9 98 99.7 101.6" g'4-2( e'-1) e''16-5( c''-3 e''-5 c''-\tweak extra-offset #'(0 . -1) -4 |
        g'4-2 e') e''16-5( c''-3 e'' c''^4 |
        g'4-2 c''-\tweak extra-offset #'(0 . -1) -4 e'-1 |
        g'2-3 f'4-\tweak extra-offset #'(0 . -0.5) -2) |
        f'-\tweak extra-offset #'(0 . -0.7) -3( d'-\tweak extra-offset #'(0 . -0.6) -1) d''16-\tweak extra-offset #'(0.6 . -0.8) -5( b'-\tweak extra-offset #'(0 . -0.4) -3 d''-\tweak extra-offset #'(0 . -0.7) -5 b'^\tweak extra-offset #'(0 . -1.1) -4) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.80) (alignment-distances . (7.88))) \euterpes-bars "21.55 36.94 50.55 67.91 81.59 95.82 110.06" \euterpes-places "6.9 9.2 11.5 13.8 15.8 17.3 18.9 20.6 | 23.8 26.4 28.6 30.8 32.9 35.1 | 39 41.2 43.3 45.7 47.9 | 55.1 57.3 59.6 61.7 63.9 66.2 | 70 71.9 73.9 75.9 77.9 79.8 | 83.6 85.5 87.8 89.9 92.1 94.1 | 98.1 100 102.4 104.3 106.3 108.2" f'4-2( d'-\tweak extra-offset #'(0 . -0.1) -1) d''16-\tweak extra-offset #'(0 . 0.5) -3 e''-4( d''-\tweak extra-offset #'(0 . -1.3) -2 e''-\tweak extra-offset #'(0 . -0.9) -3 |
        f''4-\tweak extra-offset #'(0 . -0.5) -4 d''-2 b'^1 |
        c''2.-\tweak extra-offset #'(0 . -0.4) -3) |
        } \repeat volta 2 { <d''^4 b'^2>4( <g'^1 b'^\tweak extra-offset #'(0 . -0.4) -3>) <g' b'>-. |
        <c''^4 a'^2>2. |
        <c''^3 a'^1>4 <c''^\tweak extra-offset #'(0 . -0.7) -4 a'^\tweak extra-offset #'(0 . -0.7) -2>8( d''-\tweak extra-offset #'(0 . -0.5) -5 <c'' a'> d'' |
        <g'-\tweak extra-offset #'(0 . 8.0) -1 b'-\tweak extra-offset #'(0 . 1.0) -3>2.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.32) (alignment-distances . (7.94))) \euterpes-bars "20.79 37.10 53.44 69.55 90.43 110.19" \euterpes-places "6.6 9.1 11.6 13.9 16.4 18.7 | 22.9 25.3 27.7 29.9 32.3 34.8 | 39.2 41.8 44.2 46.6 49 51.3 | 55.4 57.6 60.3 62.7 65 67.5 | 71.5 74.4 76.8 78.5 80.1 81.8 83.6 85.2 87 88.9 | 92.1 95 97 98.6 100.4 102.2 103.7 105.5 107.1 108.8" <d''-\tweak extra-offset #'(0 . 1.4) -4 b'-\tweak extra-offset #'(0 . 9.5) -2>4( <g'-\tweak extra-offset #'(0 . 9.1) -1 b'-\tweak extra-offset #'(0 . 1.4) -3>)-\tweak extra-offset #'(0 . 0.4) \staccato <g' b'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <c'' a'>2. |
        a'4-2-. a'8-\tweak extra-offset #'(0 . -1) -1( d''-5 c''^\tweak extra-offset #'(0 . -0.6) -4 a'-2 |
        g'-\tweak extra-offset #'(0 . -0.5) -1) g'-3-. g'-2-. g'^1-. g'-\tweak extra-offset #'(0 . 0.0) -3-. g'-2-. |
        g'4-\tweak extra-offset #'(0 . -0.5) -1( e''16-5 d'' c'' b' a'-1 g'-3 f' e') |
        g'4-\tweak extra-offset #'(0 . -0.9) -2( e''16-\tweak extra-offset #'(0 . -0.5) -5 d'' c'' b' a' g'-3 f' e') |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.66) (alignment-distances . (7.75))) \euterpes-bars "24.70 40.55 60.90 80.76 95.63 108.59" \euterpes-places "6.5 9.4 11.6 13.4 14.9 16.6 18.3 19.9 21.5 23.3 | 26.3 29.3 31.6 34 36.2 38.6 | 42.4 45.3 47.5 49.3 51 52.6 54.2 55.8 57.5 59.2 | 62.6 65.3 67.4 69.1 70.9 72.5 74.1 75.8 77.6 79.4 | 82.7 85.3 87.3 89.6 91.6 93.6 | 97.1 99.5 101.6 103.8 106" g'4( c''16-\tweak extra-offset #'(0 . -0.6) -5 b' a' g' f'-1 e'-3 d'-\tweak extra-offset #'(0 . -0.5) -2 e'^\tweak extra-offset #'(-0.4 . 0.0) -1 |
        g'2^4 f'4-3) |
        f'-\tweak extra-offset #'(0 . -0.4) -1( d''16-5 c'' b' a' g'-1 f'-3 e'-2 d'-\tweak extra-offset #'(0 . -0.4) -1) |
        f'4-\tweak extra-offset #'(0 . -0.4) -3( g'16-1 a'-\tweak extra-offset #'(0 . 0.4) -2 b'-3 c''-\tweak extra-offset #'(0 . -1.5) -1 d'' e'' f'' g'' |
        f''4-\tweak extra-offset #'(0 . -0.6) -4 d''-2 b'-\tweak extra-offset #'(-0.4 . 0.0) -1 |
        c''2.) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyDottedOn \mergeDifferentlyHeadedOn \clef treble \repeat volta 2 { c8( g-\tweak extra-offset #'(0.5 . -0.5) -1 e-\tweak extra-offset #'(0 . -1.3) -2[ g e g)] |
          c( g e g e g) |
          c( g e g e g) |
          b,-\tweak extra-offset #'(0.6 . -0.6) -5( g-\tweak extra-offset #'(0 . -1.4) -1 d-\tweak extra-offset #'(0.5 . -1.6) -3 g d g) |
          b,( g d g d g) |
          b,( g d g d g) |
          g,( f d f d f) |
          \oneVoice c_4^( g e g c4) |
          } \repeat volta 2 { <g_\tweak extra-offset #'(0 . 0.9) -2 b_\tweak extra-offset #'(0 . 1.1) -1>8( d_\tweak extra-offset #'(0 . 0.4) -5 <g b> d <g b> d) |
          <c' a>( d <c' a> d <c' a> d) |
          <c' a>( d <c' a> d <c' a> d) |
          <g b>( d <g b> d <g b> d) |
          <g b>( d <g b> d <g b> d) |
          <c' a>( d <c' a> d <c' a> d) |
          <c' a>( d <c' a> d <c' a> d |
          <g-\tweak extra-offset #'(0 . 6.1) -3 b-\tweak extra-offset #'(0 . 1.5) -1>4) r r |
          \voiceOne c8^\tweak extra-offset #'(0.6 . -0.5) -4( g e g e g) |
          c( g e g e g) |
          c( g e g e g) |
          b,-\tweak extra-offset #'(0.5 . -0.4) -5( g d g d g) |
          b,( g d g d g) |
          b,( g d g d g) |
          g,-\tweak extra-offset #'(0.5 . -0.4) -5( f-\tweak extra-offset #'(0.4 . -0.7) -1 d f d f) |
          \oneVoice c-\tweak extra-offset #'(0.5 . -0.5) -4( g e g c4) |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c2._4 |
          c |
          c |
          b, |
          b, |
          b, |
          g, |
          s |
          } \repeat volta 2 { s |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          c |
          c |
          c |
          b, |
          b, |
          b, |
          g, |
          s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
