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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 76, page 42 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.09)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 42
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.69\mm
  paper-height = 293.23\mm
  top-margin = 7.35\mm
  bottom-margin = 3\mm
  left-margin = 13.47\mm
  right-margin = 10.68\mm
  indent = 12.54\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "76." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #1.28 \once \override Score.MetronomeMark.extra-offset = #'(0.15 . 2.24) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.13) (alignment-distances . (10.04))) \euterpes-bars "28.86 49.21 69.31 88.85 108.83" \euterpes-places "10.9 12.8 15 16.8 19.3 21.4 23.9 25.9 27.3 | 30.9 32.8 35.1 37.1 39.8 41.8 44.12 45.95 47.8 | 51.1 53.3 55.2 57.6 59.5 61.7 63.9 66.1 67.4 | 71.3 73.5 75.6 78.1 80.2 82.5 84.7 87 | 90.8 93 95.5 97.45 99.6 101.7 103.7 105.8 107.2" b'2.-\tweak extra-offset #'(0 . -0.7) -3(-\tweak extra-offset #'(-0.1 . 7.8) _\markup { \fontsize #1 \italic "legato." } \grace { c''32^4_\( b'^3 a'^2 b'^1 } d''8.-4\) b'16-\tweak extra-offset #'(0 . -0.8) -2) |
          g'2.^\tweak extra-offset #'(-0.7 . -0.6) -1^\tweak extra-offset #'(0.6 . -2.1) -3-\tweak extra-offset #'(0 . -3.8) ^\markup \fontsize #2 "⏜"( \grace { a'32^4_\( g'^3 fis'^2 g'^1 } b'8.-\tweak extra-offset #'(-0.4 . 0.0) -4\) g'16-2 |
          d'4-\tweak extra-offset #'(-0.4 . -0.8) -1)-. d'-2-. d'-\tweak extra-offset #'(0 . -1.5) -1-.( \slashedGrace fis'8^4_\( e'8.-3\) d'16-\tweak extra-offset #'(0 . -0.4) -2 |
          d'2-\tweak extra-offset #'(0 . -0.4) -3 b4) r |
          d'4-1-. g'2-\tweak extra-offset #'(-0.4 . -0.5) -2( a'8.-3 b'16-\tweak extra-offset #'(0 . -0.7) -4 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.44) (alignment-distances . (11.08))) \euterpes-bars "25.07 44.55 60.60 80.98 98.21 116.12" \euterpes-places "9.05 11 12.8 14.9 16.85 18.6 20.5 22.4 23.87 | 27.25 28.9 30.7 32.8 34.75 36.6 40.1 41.8 43.2 | 46.4 48.56 50.51 52.56 54.11 57 | 65.5 67.5 69.5 71.5 73.5 75.8 77.7 79.5 | 83 84.9 86.8 88.8 90.9 93.1 95.1 97.01 | 101.1 102.9 104.9 106.8 108.6 110.6 112.7 114.7" a'4-\tweak extra-offset #'(0 . 0.9) -2)-. d''2-\tweak extra-offset #'(0 . 0.4) -5( b'8.-\tweak extra-offset #'(0 . 0.4) -3 g'16-1 |
          fis'4-\tweak extra-offset #'(0 . -0.1) -2)-. a'2-5^>( g'8. e'16 |
          d'4) r r2 |
          } \repeat volta 2 { d'4-\tweak extra-offset #'(-0.5 . -0.1) -1(-\tweak extra-offset #'(-0.8 . 0.4) \f d''-5)-. d''-\tweak extra-offset #'(0 . 0.1) -4-. d''-3-. |
          d''2-\tweak extra-offset #'(0 . -0.1) -5^>( ais'8-\tweak extra-offset #'(0 . 0) -3 b'-\tweak extra-offset #'(-0.4 . 0.0) -4 fis'-\tweak extra-offset #'(-0.4 . 0.0) -2 g'-\tweak extra-offset #'(-0.4 . -0.1) -1 |
          gis'4-\tweak extra-offset #'(0 . 0) -3-\tweak extra-offset #'(-0.4 . 0.1) \p a'!-\tweak extra-offset #'(-0.4 . 0.3) -4) d'-\tweak extra-offset #'(-0.4 . -0.3) -1-. d'-\tweak extra-offset #'(0 . -0.2) -2-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.36) (alignment-distances . (10.61))) \euterpes-bars "29.27 50.11 74.97 96.49 114.85" \euterpes-places "8.85 11.5 14 16.1 20.55 22.8 24.8 27.2 | 31 33.9 36 38.6 41.66 43.5 45.9 48 | 52.25 54.7 58 60.4 62.65 66.5 70.5 72.9 | 77.9 80.3 82.6 85 87.6 89.7 92.2 94.7 | 98.84 101.23 103.67 106.21 108.6 112.13" d'4.-\tweak extra-offset #'(-0.4 . -0.4) -1( b'8-\tweak extra-offset #'(0 . 0.1) -4 g'2-\tweak extra-offset #'(0 . -0.6) -2) |
          d''2.-\tweak extra-offset #'(0 . -0.4) -3_>( \grace { e''32^4_\( d''^3 cis''^2 d''^1 } g''8-\tweak extra-offset #'(-0.4 . -0.4) -5\) b'-\tweak extra-offset #'(-0.4 . -0.7) -1) |
          b'-\tweak extra-offset #'(-0.4 . -0.2) -4( a'-3 gis'-\tweak extra-offset #'(0 . 0.0) -2 a'-\tweak extra-offset #'(-0.4 . 0.3) -1 b'-\tweak extra-offset #'(-0.1 . 0.2) -2 c''! dis'' e''-\tweak extra-offset #'(0 . 0.4) -5) |
          g'!2-\tweak extra-offset #'(-0.6 . -0.4) -1( \grace { a'32^4_\( g' fis'^2 g'^1 } b'4.-\tweak extra-offset #'(-0.5 . 0.1) -3\) a'8 |
          g'4) r r2 |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key g \major \repeat volta 2 { b,8_\tweak extra-offset #'(0 . 1.2) -2 d b, d b, d b, d |
          b, d b, d b, d b, d |
          c d c d c d c d |
          b, d b, d b, d b, d |
          b, d b, d b, d b, d |
          fis,8 d a, d g, d b, d |
          \clef treble a,8^\tweak extra-offset #'(0 . 0.1) -5 fis d fis a, g cis g |
          d^\tweak extra-offset #'(0 . -0.2) -4 a fis a \oneVoice d4 r |
          } \clef bass \repeat volta 2 { \stemUp c!8_\tweak extra-offset #'(0 . 0.9) -2 d c d c d c d \stemNeutral |
          \stemUp b, d b, d b, d b, d \stemNeutral |
          \stemUp c d c d c d c d \stemNeutral |
          \stemUp b, d b, d b, d b, d \stemNeutral |
          \stemUp b,, g, d, g, b,, g, d, g, \stemNeutral |
          \stemUp c, a, e, a, \stemNeutral c, \stemUp a, e, a, \stemNeutral |
          \stemUp d, b, g, b, d, c fis, c \stemNeutral |
          \stemUp g, d b, d \stemNeutral g,4 \oneVoice r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { g,1_4 |
          g, |
          <fis, a,> |
          g, |
          g, |
          fis,2_\tweak extra-offset #'(-0.4 . 0.1) -5 g,_\tweak extra-offset #'(-0.3 . 0.5) -4 |
          a, a, |
          d s |
          } \repeat volta 2 { fis,1_\tweak extra-offset #'(0 . -0.5) -5 |
          g,_\tweak extra-offset #'(0 . 1.8) -4 |
          fis, |
          g, |
          b,,2_\tweak extra-offset #'(0.5 . -0.6) -5 b,, |
          c,_\tweak extra-offset #'(-0.1 . 0.0) -4 c,_\tweak extra-offset #'(0.1 . -0.2) -5 |
          d,_\tweak extra-offset #'(-0.1 . 0.4) -4 d,_\tweak extra-offset #'(-0.2 . -0.2) -5 |
          g,_\tweak extra-offset #'(-0.2 . 0.3) -4 g,4 s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
