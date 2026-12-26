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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 81, page 45 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.95)

\paper {
  oddFooterMarkup = \markup \raise #10.39 \with-dimensions #'(0 . 0) #'(-10.39 . 0) \fill-line { \line { \hspace #-1.83 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 45
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.4\mm
  paper-height = 292.84\mm
  top-margin = 6.63\mm
  bottom-margin = 3\mm
  left-margin = 9.65\mm
  right-margin = 16.32\mm
  indent = 13.28\mm
  short-indent = 0\mm
}

\header {
  title = \markup \normal-weight \fontsize #1.12 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.7 "with Appoggiaturas and other useful Embellishments."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "81." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.09 \once \override Score.MetronomeMark.extra-offset = #'(0.05 . 0.80) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.33) (alignment-distances . (9.30))) \euterpes-bars "57.23 107.93" \euterpes-places "12.14 18.01 23.35 28.91 34.61 39.89 45.9 51.42 | 61.73 67.3 73.02 78.85 84.78 91.01 96.63 102.36" g'2-\tweak extra-offset #'(-0.2 . 0.0) -3-\tweak extra-offset #'(-1.5 . -0.9) \p-\tweak extra-offset #'(1.4 . 10.1) _\markup { \fontsize #1 \italic "legato il basso." } \grace { a'32^4_\( g'^3 fis'^2 } g'8-\tweak extra-offset #'(0 . -0.8) -1\)( c''^\tweak extra-offset #'(0.1 . 0.8) -4-.) c''-\tweak extra-offset #'(0.4 . 0.0) -3-. c''-\tweak extra-offset #'(0.2 . 0.0) -2-. |
          g'2^\tweak extra-offset #'(-0.1 . 0.3) -1 \grace { a'32^4_\( g' fis' } g'8-\tweak extra-offset #'(0.2 . -1.2) -1\)( e''-\tweak extra-offset #'(0.3 . 0.5) -5-.) e''-\tweak extra-offset #'(0.1 . -0.2) -4-. e''-\tweak extra-offset #'(0.1 . 0.0) -3-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.52) (alignment-distances . (7.84))) \euterpes-bars "43.23 80.22 115.19" \euterpes-places "8.55 13.9 18.9 23 27.1 31.2 35.2 39.2 | 47.5 51.75 55.54 59.7 64 68.1 72.3 76.45 | 83.6 87.8 91.8 95.74 99.55 103.9 107.8 111.75" \slashedGrace e''8^4_\( d''8-\tweak extra-offset #'(0 . 0.6) -3-.\) cis''-\tweak extra-offset #'(0 . 0.5) -2-. \slashedGrace e''8_\( d''-.\) cis''-. d''-\tweak extra-offset #'(0 . 0.6) -1-. f''-\tweak extra-offset #'(0 . 0.5) -3-. e''-\tweak extra-offset #'(0 . 0.4) -2-. d''-\tweak extra-offset #'(-0.4 . 0.4) -1-. |
          c''!4-\tweak extra-offset #'(0 . -0.7) -3( \grace { d''32_\( c'' b' } c''8-3\) e''-\tweak extra-offset #'(0 . -1.5) -5 g'-\tweak extra-offset #'(-0.4 . -1.1) -1) r r4 |
          g'2-3 \grace { a'32_\( g' fis' } g'8-1\)( e''-\tweak extra-offset #'(0.4 . 0.0) -5-.) e''-4-. e''-3-. |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.65) (alignment-distances . (8.83))) \euterpes-bars "38.20 81.07 113.62" \euterpes-places "7.41 11.55 15.35 19.2 22.95 27.35 31.25 35.15 | 41.85 46.35 53.05 56.8 62.55 66.35 74.15 77.8 | 84.45 88.5 93.35 97.1 102.7 106.25 109.56" \ottava #1 \set Staff.ottavation = "8" d''4-2 \grace { d''32^1_\( g'' b'' } d'''2-\tweak extra-offset #'(0 . 0.4) -5_>\) \slashedGrace d'''8^4_\( c'''8-\tweak extra-offset #'(0 . 0.5) -3-.\) b''-\tweak extra-offset #'(0 . 0.5) -2-. |
          a''8^\tweak extra-offset #'(0 . 0.4) -1-. r \grace { b''32^4_\( a''^3 gis''^2 } a''4-3^^\)( d''8-.) r \grace { e''32^4_\( d''^3 cis''^2 } d''4^1^^\)( |
          g''8-4-.) r \slashedGrace fis''8^2_\( g''-3\) r \slashedGrace fis''8_\( g''\) \ottava #0 r r4 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.72) (alignment-distances . (10.07))) \euterpes-bars "39.74 73.11 114.99" \euterpes-places "10.51 15.71 19.3 22.7 26.2 29.75 33.45 37.25 | 43 46.35 50 53.25 59.1 62.85 66.56 70.1 | 76.39 79.41 81.93 84.75 87.73 90.76 93.73 96.5 100.09 103.66 107.59 111.21" \grace { g'32^3^(_\( a'^4 } g'8-\tweak extra-offset #'(0 . 0) -2\) f'!-\tweak extra-offset #'(0 . 0) -1 e'-\tweak extra-offset #'(0 . -0.1) -2 f'-\tweak extra-offset #'(0 . 0.1) -3) d'4-\tweak extra-offset #'(0 . -0.2) -1-.( g'-\tweak extra-offset #'(0 . 0.3) -4-.) |
          e'8-\tweak extra-offset #'(0 . -1.1) -2( c'-\tweak extra-offset #'(0 . -0.5) -1 c''-\tweak extra-offset #'(0.4 . 0.1) -5 b' \grace { a'32^3_\( b'^4 } a'8-\tweak extra-offset #'(0 . 0) -2\) g'-\tweak extra-offset #'(0 . -0.2) -1 f'-\tweak extra-offset #'(-0.1 . 0.0) -2 e'-\tweak extra-offset #'(0 . -0.7) -1) |
          g'16-\tweak extra-offset #'(-0.1 . -0.1) -4( f' e' f' e' f' a' f') d'4-.( g'-\tweak extra-offset #'(0.1 . 0.1) -5-.) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.88) (alignment-distances . (10.77))) \euterpes-bars "64.33 115.06" \euterpes-places "7.3 11.9 16.3 20.5 25 29.4 33.8 38.2 42.75 48.7 54.1 59.1 | 69.46 75.25 80.99 86.8 92.55 98.15 103.94 109.8" e'16-\tweak extra-offset #'(0 . 0.7) -3( c' d' e' f'-\tweak extra-offset #'(0 . 0) -1 g' a' b' c''8-.) r r4 |
          g'4-\tweak extra-offset #'(0 . -0.1) -3(-\tweak extra-offset #'(-0.94 . -0.7) _\markup { \fontsize #0.5 \italic "cresc." } \grace { a'32^4_\( g'^3 fis'^2 } g'8-\tweak extra-offset #'(0 . -0.2) -1\) c''-\tweak extra-offset #'(0 . -0.1) -2 e''4-\tweak extra-offset #'(0 . -0.2) -3 \grace { f''!32^4_\( e''^3 dis''^2 } e''8-\tweak extra-offset #'(0 . -0.3) -1\) g''-\tweak extra-offset #'(0 . -0.3) -4) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.92) (alignment-distances . (10.31))) \euterpes-bars "45.54 79.89 113.95" \euterpes-places "8.24 12.49 17.19 21.09 27.58 32.09 36.09 39.89 | 49.05 52.84 56.77 60.69 64.59 68.65 72.19 75.69 | 82.84 87.04 92.64 96.74 100.74 104.83 108.69" \grace { f''32^3_\( g''^4 } f''8-\tweak extra-offset #'(0 . 0.3) -2\)( e''-\tweak extra-offset #'(-0.3 . 0.3) -1 d''!-\tweak extra-offset #'(0 . 0.3) -3 c''-\tweak extra-offset #'(0.1 . 0.3) -2 \grace { b'32^1_\( c''^4 } b'8-\tweak extra-offset #'(0.5 . 0.0) -3\) a'-\tweak extra-offset #'(0.1 . 0.0) -2 g'-\tweak extra-offset #'(-0.2 . 0.0) -1 f'-\tweak extra-offset #'(0.1 . 0.0) -2 |
          e'4-\tweak extra-offset #'(-0.4 . 0.0) -1)-\tweak extra-offset #'(-1.0 . 0.2) \p \grace { a'32^4^(_\( g' fis' } g'4-\tweak extra-offset #'(0 . 0.0) -3\) d'-\tweak extra-offset #'(-0.2 . -1.6) -1) \grace { a'32^(_\( g' fis' } g'4-\tweak extra-offset #'(0.1 . -0.4) -3\) |
          c'8-\tweak extra-offset #'(-0.1 . -1.9) -1) r \slashedGrace b'8_\( c''\) r c' r r4 |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \repeat volta 2 { \grace s8 \clef treble e8_\tweak extra-offset #'(-1.9 . 1.0) -2 g e g e g e g |
          e g e g e g e g |
          b,^\tweak extra-offset #'(-1.7 . -6.0) -3_\tweak extra-offset #'(-1.9 . 0.6) -5 f b, f b, f b, f |
          e g e g e g e g |
          e g e g e g e g |
          d g d g d g d g |
          e a e a fis c' fis c' |
          b d' b d' b \oneVoice r r4 \voiceOne |
          } \repeat volta 2 { \grace s16 \clef bass b,,8 g, d, g, b,, g, d, g, |
          c, g, e, g, c, g, e, g, |
          b,, g, d, g, b,, g, d, g, |
          c, g, e, g, c, g, e, g, |
          e, c g, c e, c g, c |
          f, d a, d f,_\tweak extra-offset #'(0.4 . 0.0) -5 d a, d |
          g, e c e \clef treble g,^\tweak extra-offset #'(0.3 . -0.6) -5 f b, f |
          e g e g e \oneVoice r r4 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c1^\tweak extra-offset #'(-2.1 . -6.3) -4 |
          c |
          g, |
          c |
          c |
          b, |
          c2_\tweak extra-offset #'(0.4 . -1.0) -4 d_\tweak extra-offset #'(0 . -1.6) -5 |
          g4_\tweak extra-offset #'(0.6 . -1.3) -4 g g8 s4. |
          } \repeat volta 2 { \grace s16 b,,2 b,, |
          c,_\tweak extra-offset #'(-0.1 . -0.2) -4 c, |
          b,, b,, |
          c, c, |
          e, e, |
          f,_\tweak extra-offset #'(-0.2 . 0.0) -4 f, |
          g,_\tweak extra-offset #'(-0.1 . -0.2) -4 g, |
          c4_\tweak extra-offset #'(0.5 . -1.3) -4 c c8 s4. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
