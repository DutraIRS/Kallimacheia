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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 22, page 12 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 12
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.64\mm
  paper-height = 293.17\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 14.15\mm
  right-margin = 13.30\mm
  indent = 13.38\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "22." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.76) (alignment-distances . (8.49))) \euterpes-bars "21.21 32.11 45.30 55.73 69.52 84.28 94.21 103.26" \euterpes-places "8.5 11.1 12.8 14.5 16.1 17.8 19.4 | 23 25.3 27.5 29.9 | 33.8 36 38.6 40.2 41.9 43.5 | 47 49.2 51.5 53.7 | 57.4 59.7 61.4 63 64.7 66.4 68.1 | 71.1 72.7 74.4 76.1 77.8 79.4 81.1 82.7 | 85.8 88 90.1 92.3 | 96.4 98.6 100.9" g'8-5-. e'16-\tweak extra-offset #'(0 . -1) -3( f'-\tweak extra-offset #'(0 . -0.7) -4 g'-5 f' e' d' |
        c'8^1)-.[ e'^2-. g'^3-. c''^5-.] |
        b'-4-. b'-3-\tweak extra-offset #'(0 . 0.4) \staccato c''16-4( b'-\tweak extra-offset #'(0 . -1.1) -3 a'-2 b'-\tweak extra-offset #'(0 . -0.5) -3) |
        c''4^4( g'^1) |
        g'8^5-. e'16( f' g' f' e' d'^\tweak extra-offset #'(0 . 2.5) -5 |
        c'-\tweak extra-offset #'(0 . -0.5) -1 d' e'-\tweak extra-offset #'(0 . -0.5) -3 f'-1 g' a' b' c'') |
        g'8-\tweak extra-offset #'(0 . -0.6) -3( f'-2) f'-\tweak extra-offset #'(0 . -0.7) -3( e'-2) |
        d'^\tweak extra-offset #'(0 . -0.7) -1-. g'^\tweak extra-offset #'(0 . -0.6) -4-. g'4^\tweak extra-offset #'(0 . -0.5) -3 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.76) (alignment-distances . (8.52))) \euterpes-bars "18.56 35.50 47.81 60.16 72.14 89.48 101.09 111.01" \euterpes-places "8.1 10.8 13.3 15.8 | 20.3 22.2 24.1 26 27.9 29.7 31.7 33.5 | 37.4 39.9 42.4 45 | 49.9 52.3 54.8 57.5 | 62.1 64.5 67 69.5 | 73.7 75.8 77.8 79.7 81.7 83.7 85.7 87.6 | 91.2 93.7 96.1 98.5 | 102.9 105.2 107.8" b'8^4-.[ b'^3-. b'^2-. b'^1-.] |
        c''16-5( b' a' g' f'-1 e'-\tweak extra-offset #'(0 . -0.2) -3 d' c') |
        d'8-\tweak extra-offset #'(0 . -0.4) -2-. d'^\tweak extra-offset #'(-0.4 . -0.4) -1-. g'-3-. f'-2-. |
        e'4^\tweak extra-offset #'(-0.4 . -0.4) -1( g'^2) |
        b'8^4-.[ b'^3-. b'^2-. b'^1-.] |
        c''16-\tweak extra-offset #'(0 . -0.4) -5( b' a' g' f' e' d' c') |
        d'8^\tweak extra-offset #'(0 . -0.6) -2-.[ g'^\tweak extra-offset #'(0 . -0.5) -5-. f'-. d'-.] |
        c'-. e'-. c'4-. |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { \autoBeamOff c8_4[-\tweak extra-offset #'(0 . -0.5) \staccato <g_1 e_2>-. <g e>-. <g e>]-. |
        c[-. <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>]-. |
        g,_\tweak extra-offset #'(0 . -0.4) -5[-\tweak extra-offset #'(0 . -0.5) \staccato <f d>-. <f d>-\tweak extra-offset #'(0 . -0.4) \staccato <f d>]-. |
        c[-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-. <g e>-. <g e>]-. |
        c[-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>]-. |
        c[-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. <g e>]-. |
        b,_\tweak extra-offset #'(0 . -0.9) -5[-\tweak extra-offset #'(0 . -0.5) \staccato <g_\tweak extra-offset #'(0 . -0.8) -1 d_\tweak extra-offset #'(0 . -0.8) -3> c_\tweak extra-offset #'(0 . -0.9) -4-. <g e>]-. |
        <g,_\tweak extra-offset #'(-1.6 . 2.2) -5 b,_\tweak extra-offset #'(-1.6 . 2.2) -3 d^\tweak extra-offset #'(-1.5 . -5.6) -1>8-.[ <g, b, d>-.] <g, b, d>4-. |
        } \repeat volta 2 { g,8_\tweak extra-offset #'(0 . -0.6) -5[-\tweak extra-offset #'(0 . -0.6) \staccato <f_\tweak extra-offset #'(0 . -0.4) -1 d_\tweak extra-offset #'(0 . -0.4) -2>-. <f d>-\tweak extra-offset #'(0 . -0.4) \staccato <f d>]-\tweak extra-offset #'(0 . -0.5) \staccato |
        g,[-\tweak extra-offset #'(0 . -0.7) \staccato <e c>-\tweak extra-offset #'(0 . -0.4) \staccato <e c>-. <e c>]-. |
        g,8-.[ <d_\tweak extra-offset #'(0 . -0.5) -1 b,_\tweak extra-offset #'(0 . -0.4) -3>-. <d b,>-. <d b,>-.] |
        g,[-\tweak extra-offset #'(0 . -0.4) \staccato <e c>-\tweak extra-offset #'(0 . -0.4) \staccato <e c>-. <e c>]-. |
        g,[-\tweak extra-offset #'(0 . -0.6) \staccato <f d>-\tweak extra-offset #'(0 . -0.5) \staccato <f d>-\tweak extra-offset #'(0 . -0.4) \staccato <f d>]-. |
        g,[ <e c>-\tweak extra-offset #'(0 . -0.5) \staccato <e c>-\tweak extra-offset #'(0 . -0.6) \staccato <e c>]-\tweak extra-offset #'(0 . -0.5) \staccato |
        g,[-\tweak extra-offset #'(0 . -0.6) \staccato <f_\tweak extra-offset #'(0 . -0.9) -1 b,_\tweak extra-offset #'(0 . -0.9) -3>-\tweak extra-offset #'(0 . -0.5) \staccato <f b,>-\tweak extra-offset #'(0 . -0.6) \staccato <f b,>]-\tweak extra-offset #'(0 . -0.6) \staccato |
        <e_\tweak extra-offset #'(0 . -1.1) -2 c_\tweak extra-offset #'(0 . -1.0) -4>[-\tweak extra-offset #'(0 . -0.4) \staccato g]-. <e c>4-. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
