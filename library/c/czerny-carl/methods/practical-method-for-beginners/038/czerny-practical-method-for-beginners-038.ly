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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 38, page 19 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \raise #6.94 \with-dimensions #'(0 . 0) #'(-6.94 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 19
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.68\mm
  paper-height = 293.22\mm
  top-margin = 10.01\mm
  bottom-margin = 3\mm
  left-margin = 10.84\mm
  right-margin = 16.87\mm
  indent = 12.45\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "38." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.47) (alignment-distances . (9.99))) \euterpes-bars "27.22 47.49 69.00 87.15 105.14" \euterpes-places "10.4 13.1 15.9 19.2 22.2 24.8 | 29.4 32.2 35.7 39.4 42.3 45 | 50.4 53.2 55.8 59.6 62.4 65 | 71.1 73.8 76.7 79.5 82.2 84.9 | 89.3 92 94.3 97.5 100.3 103" g'8^1-.-\tweak extra-offset #'(-0.5 . 9) _\markup { \fontsize #1 \italic "dolce." } c''^2-. d''^3-. dis''4^4( e''8^5) |
        g'-\tweak extra-offset #'(0 . 0.5) \staccato c''-\tweak extra-offset #'(0 . 0.7) \staccato d''!-\tweak extra-offset #'(0 . 0.6) \staccato dis''4( e''8) |
        cis''4^\tweak extra-offset #'(0 . 0.2) -2( d''!8-\tweak extra-offset #'(0 . 0.3) -1) fis''4-\tweak extra-offset #'(0 . 0.1) -3( g''8-\tweak extra-offset #'(0 . 0.0) -4) |
        <g''^\tweak extra-offset #'(0 . 0.2) -5 e''^\tweak extra-offset #'(0 . 0.1) -3>4.( <e''^\tweak extra-offset #'(0 . -0.2) -4 c''^\tweak extra-offset #'(0 . -0.1) -2>) |
        g'8^1-. c''^\tweak extra-offset #'(0 . 0.7) -2-. d''^\tweak extra-offset #'(0 . 0.5) -3-. dis''4^4( e''8) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.66) (alignment-distances . (7.72))) \euterpes-bars "27.50 50.25 66.85 93.20 112.33" \euterpes-places "7.1 10.3 14.5 18.4 21.8 24.8 | 31 34.3 37.3 40.4 44.6 47.7 | 53 56.2 59.2 62.4 | 73.9 77.9 81.1 84.9 87.8 90.8 | 95.9 98.8 101.6 104.2 107.2 110" g'-. c''-\tweak extra-offset #'(0 . 0.6) \staccato d''!-\tweak extra-offset #'(0 . 0.5) \staccato dis''4( e''8) |
        d''!-\tweak extra-offset #'(0 . -0.9) -2( g''-5 b'-1 d''-4 c''-\tweak extra-offset #'(0 . 0.4) -3 a'-\tweak extra-offset #'(0 . 0.7) -1 |
        g'-2 d' b' g'4.) |
        } \repeat volta 2 { as'4-2( g'8-1 a'4-\tweak extra-offset #'(0 . -0.7) -3 g'8-2) |
        g'-1( e'' c'' g'4.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.81) (alignment-distances . (9.17))) \euterpes-bars "24.21 44.19 62.81 80.06 97.31 110.93" \euterpes-places "7 10.1 12.7 16.4 19.2 21.8 | 26.2 29 31.7 34.4 37 39.7 | 46.1 49 52.6 55.2 57.8 60.5 | 65.5 68.1 70.4 73 75.5 77.9 | 82.1 85.2 87.7 90.3 92.6 95 | 100 102.6 105 107.6" as'4-2( g'8 a'4-\tweak extra-offset #'(0 . -0.7) -3 g'8-\tweak extra-offset #'(0 . -0.4) -2) |
        g'-1( e'' c'' g'4.) |
        c''8-4(-\tweak extra-offset #'(0 . 0.6) \staccato b'-\tweak extra-offset #'(0 . -0.9) -3-\tweak extra-offset #'(0 . 0.4) \staccato bes'-2)-\tweak extra-offset #'(0 . 0.5) \staccato bes'^4-\tweak extra-offset #'(0 . 0.5) \staccato bes'-\tweak extra-offset #'(0 . 0.5) -3-\tweak extra-offset #'(0 . 0.6) \staccato bes'-2-. |
        gis'4^\tweak extra-offset #'(0 . -0.4) -2( a'8^3) a'^\tweak extra-offset #'(0 . -0.7) -2( c''^4 f'^1 |
        e'-2 g'!^4 c'-\tweak extra-offset #'(0 . -0.9) -1 d'-3 f'-5 b-\tweak extra-offset #'(0 . -1.2) -1 |
        c'-\tweak extra-offset #'(0 . -1.5) -2 g e' c'4.) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c8^4-. <g e>-. <g e>-. c-. <g e>-. <g e>-. |
        c-. <g e>-. <g e>-. c-. <g e>-. <g e>-. |
        g,-\tweak extra-offset #'(0 . 0.2) -5-. <f b,>-\tweak extra-offset #'(0 . 0.5) \staccato <f b,>-\tweak extra-offset #'(0 . 0.6) \staccato g,-. <f b,>-\tweak extra-offset #'(0 . 0.6) \staccato <f b,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        \clef treble c_\tweak extra-offset #'(0 . -0.2) -4-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-. c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato |
        c-. <g e>-. <g e>-. c-. <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-\tweak extra-offset #'(0 . -0.5) \staccato c-. <g e>-. <g e>-. |
        d_\tweak extra-offset #'(0 . -0.4) -5-. <g b>-. <g b>-. d-. <fis_3 c'_1>-. <fis c'>-. |
        <g_2 b_1>-. <g b>-. <g b>-. <g b>4.-. |
        } \repeat volta 2 { b,8_\tweak extra-offset #'(-1.6 . 1.6) -5-\tweak extra-offset #'(0 . -0.5) \staccato <f! d>-. <f d>-\tweak extra-offset #'(0 . -0.5) \staccato b,-\tweak extra-offset #'(0 . -0.7) \staccato <f d>-. <f d>-\tweak extra-offset #'(0 . -0.4) \staccato |
        c_4-. <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-. <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
        b,-\tweak extra-offset #'(0 . -0.5) \staccato <f d>-. <f d>-. b,-\tweak extra-offset #'(0 . -0.6) \staccato <f d>-. <f d>-\tweak extra-offset #'(0 . -0.5) \staccato |
        c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-. c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
        \clef bass e,-5-. <g, c>-\tweak extra-offset #'(0 . 0.7) \staccato <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato e,-. <g, c>-\tweak extra-offset #'(0 . 0.8) \staccato <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato |
        f,^4-. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        g,^5-. <e c>-. <e c>-. g,-. <f d>-. <f d>-. |
        <e^\tweak extra-offset #'(-1.6 . -1.3) -1 c_\tweak extra-offset #'(-1.6 . 6.1) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-\tweak extra-offset #'(0 . 0.6) \staccato <e c>4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
