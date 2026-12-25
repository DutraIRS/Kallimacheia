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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 40, page 20 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.58)

\paper {
  oddFooterMarkup = \markup \raise #9.92 \with-dimensions #'(0 . 0) #'(-9.92 . 0) \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 20
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.63\mm
  paper-height = 293.15\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 16.51\mm
  right-margin = 10.93\mm
  indent = 12.45\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "40." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key f \major \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.96) (alignment-distances . (10.65))) \euterpes-bars "28.62 47.17 67.52 85.28 104.17" \euterpes-places "13 16.6 19.3 21.8 25.4 | 31.5 35.2 37.9 40.5 43.9 | 50 53.3 57 59.7 62.5 65.2 | 70.3 74.1 78 82.1 | 88.2 91.9 94.4 97.3 100.7" \once \override DynamicLineSpanner.Y-offset = #-4.79 c'8^\tweak extra-offset #'(0 . -0.9) -4(\p f'16-2 a'^\tweak extra-offset #'(0 . -0.9) -4 c''4-5) |
        c'8( f'16 a' c''4) |
        bes'8-\tweak extra-offset #'(0 . 0.5) -3-. bes'-\tweak extra-offset #'(0 . 0.5) -2-\tweak extra-offset #'(0 . 0.4) \staccato c''16^\tweak extra-offset #'(0 . 0.5) -4 bes' a' g'^\tweak extra-offset #'(0 . 0.5) -1 |
        a'8-\tweak extra-offset #'(0 . 0.5) -2-\tweak extra-offset #'(0 . 0.5) \staccato c''^\tweak extra-offset #'(0 . 0.8) -4-\tweak extra-offset #'(0 . 0.7) \staccato f'4-\tweak extra-offset #'(-0.4 . 0.5) -1 |
        c'8( f'16 a' c''4) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.53) (alignment-distances . (10.73))) \euterpes-bars "27.04 53.22 68.06 92.56 111.48" \euterpes-places "10.3 14.2 16.8 19.7 23.6 | 29.5 32.6 35.2 38.1 41.8 44.8 47.5 50.6 | 55.9 59.7 63.6 | 73.1 77.2 81.1 83.8 86.9 89.6 | 95.6 99.5 103.5 107.7" c'8( f'16 a' c''4) |
        g'16^1 e''-5 d'' c'' b'-2 c'' d'' b' |
        c''8-\tweak extra-offset #'(0 . 0.5) -3-\tweak extra-offset #'(0 . 0.5) \staccato c''-2-\tweak extra-offset #'(0 . 0.4) \staccato c''4-\tweak extra-offset #'(0 . 0.6) -1 |
        } \repeat volta 2 { bes'!8-3-. bes'-2-. c''16-4( bes' a' g'-1 |
        a'8-2[ c'' a' f'-\tweak extra-offset #'(0 . -1.1) -1] |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.52) (alignment-distances . (9.54))) \euterpes-bars "27.31 42.31 58.87 75.66 97.91 110.03" \euterpes-places "10.4 13.8 17.2 19.7 22.4 25 | 29.7 33.2 36.2 39.5 | 44.6 47.9 50.3 52.8 56 | 61.3 64.4 66.8 69.5 72.9 | 78 80.5 83 85.6 88.1 90.6 93.3 95.6 | 100.3 103.4 106.4" e'-2)-. e'-1-. g'16-\tweak extra-offset #'(0 . -0.4) -4( f' e' f' |
        g'4 c'8-1)-. c'-2-. |
        c'( f'16 a' c''4) |
        d'8-1( f'16-2 bes'-\tweak extra-offset #'(0 . -0.9) -4 d''4-5) |
        c''16-\tweak extra-offset #'(0 . 0.5) -1( f''-\tweak extra-offset #'(0 . -0.4) -4 e'' d'' c''-1 bes'^4 a' g' |
        f'8-1)-. f'-2-. f'4-1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key f \major \repeat volta 2 { \autoBeamOff f,8-4[-\tweak extra-offset #'(0 . -0.7) _\markup { \fontsize #0.5 \italic "stacc. il basso." } <c^1 a,^2> <c a,> <c a,>] |
        f,[ <c a,> <c a,> <c a,>] |
        c,-\tweak extra-offset #'(0 . -0.9) -5[ <e,-\tweak extra-offset #'(0 . 8) -3 bes,-\tweak extra-offset #'(0 . 1.7) -1> <e, bes,> <e, bes,>] |
        f,[ <c a,> <c a,> <c a,>] |
        f,[ <c a,> <c a,> <c a,>] |
        f,[ <c a,> <c a,> <c a,>] |
        g,[ <e c> g, <f d>] |
        <e_\tweak extra-offset #'(-0.5 . 1) -1 c_\tweak extra-offset #'(-0.5 . 1) -3>[-. <e c>]-. <e c>4 |
        } \repeat volta 2 { <g,-\tweak extra-offset #'(0 . 1.6) -1 e,-\tweak extra-offset #'(0 . 7.6) -3>8([ c, <g, e,> c,] |
        <f, a,>[ c, <f, a,> c,] |
        <g, bes,>[ c, <f, a,> c,] |
        <g, e,>[ c, <g, e,> c,)] |
        f,-4[-. <c a,>-. <c a,>-. <c a,>]-. |
        bes,,[-. <f, d,>-. <f, d,>-. <f, d,>]-. |
        c,[-. <f, a,>-\tweak extra-offset #'(0 . 0.6) \staccato c,-. <e, bes,>]-\tweak extra-offset #'(0 . 0.5) \staccato |
        <f,^\tweak extra-offset #'(0 . 0.4) -2 a,^1>[-. <f, a,>]-. <f, a,>4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.6) } }
  \midi { }
}
