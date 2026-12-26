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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 90, page 51 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.72)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 51
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.6\mm
  paper-height = 293.11\mm
  top-margin = 9.37\mm
  bottom-margin = 3\mm
  left-margin = 11.43\mm
  right-margin = 13.89\mm
  indent = 15.07\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #3.4
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "90." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.13 \once \override Score.MetronomeMark.extra-offset = #'(-0.29 . 0.44) \tempo "Allegro al galop." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.14) (alignment-distances . (9.18))) \euterpes-bars "27.11 47.18 66.38 84.37 103.07" \euterpes-places "10 12.1 14.1 16.1 18.3 20.3 23.4 25.4 | 29.3 31.3 33.2 35.3 38.3 40.1 43.3 45.5 | 49.4 51.5 53.3 55.4 57.6 59.5 62.7 64.7 | 68.4 70.5 72.6 74.6 76.8 78.7 80.6 82.6 | 85.9 88.2 90 92 94.2 96.3 99.6 101.8" g''16-5-\tweak extra-offset #'(-0.8 . -0.5) \f e''-4 c''-2 g'-1 a'-4 g'-3 fis'-2 g'-1 |
        e''-5 c''-4 g'-\tweak extra-offset #'(0.4 . 0.0) -2 e'-1 f'!-4 e'-3 dis'-\tweak extra-offset #'(0 . -0.4) -2 e'-1 |
        d''!-5 b'-4 g'-2 d'-\tweak extra-offset #'(0 . -0.4) -1 e'-4 d'-\tweak extra-offset #'(0 . -0.5) -3 cis'-\tweak extra-offset #'(0 . -1.2) -2 d'-\tweak extra-offset #'(0 . -0.5) -1 |
        c''!-5 g'-3 e'-\tweak extra-offset #'(0.1 . -0.3) -2 c'!-\tweak extra-offset #'(0 . -1.2) -1 e'-2 g'-1 c''-2 e''-4 |
        g''-5 e''-4 c'' g' a' g' fis' g' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.85) (alignment-distances . (10.12))) \euterpes-bars "28.11 50.77 70.05 92.05 111.36" \euterpes-places "7.5 9.9 12.1 14.5 18.3 20.7 24.1 26.3 | 30.9 33.3 35.4 38 40.4 42.8 46.3 48.8 | 53.96 56.37 58.82 61.07 63.57 67.3 | 74.48 77 79.2 81.6 83.7 85.9 88.3 90.7 | 94.3 96.4 98.5 100.7 102.9 104.9 107.3 109.5" e''-\tweak extra-offset #'(-0.1 . 0.0) -5 c''-\tweak extra-offset #'(0 . 0.0) -4 g' e' f'! e' dis' e' |
        d''!-5 b'^4 g' d'! e'^\tweak extra-offset #'(0 . 0.0) -4 d' cis' d'-3 |
        c'!^\tweak extra-offset #'(0 . -0.4) -2 g e'-4 g c'8 r |
        } \repeat volta 2 { g16^\tweak extra-offset #'(0 . -2.4) -1-\tweak extra-offset #'(1.0 . -1.0) \p b-\tweak extra-offset #'(0 . -1.3) -2 d'^\tweak extra-offset #'(0 . -0.5) -3 g'-5 b^\tweak extra-offset #'(0 . -1.3) -1 d'^2 g'^\tweak extra-offset #'(0 . -0.3) -4 b'^\tweak extra-offset #'(0.1 . -0.3) -5 |
        c'-\tweak extra-offset #'(0 . -1.2) -1 e' g'-\tweak extra-offset #'(0.2 . -0.2) -3 c'' e'-\tweak extra-offset #'(-0.1 . -0.4) -1 g' c''-\tweak extra-offset #'(0.4 . -0.3) -4 e'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.32) (alignment-distances . (9.66))) \euterpes-bars "22.17 39.90 57.07 74.35 91.84 110.11" \euterpes-places "7.15 9 11 13 15 16.9 18.75 20.8 | 24.3 26.1 28.1 30.1 32.3 34.3 36.4 38.2 | 41.8 43.9 45.75 47.7 49.7 51.7 53.6 55.6 | 59.1 61.1 63 65.1 67 69 70.7 72.7 | 76.4 78.4 80.2 82.3 84.3 86.2 88.04 90.2 | 94.08 96.21 98.14 100.13 102.26 106.79" g' b' d''-3 g'' g' b' d'' f''-5 |
        e''-4 c''-2 g''-5 e''-4 c''-2 g'-1 e'-4 c'-\tweak extra-offset #'(0 . -1.2) -2 |
        g b d'-3 g' b d' g'-4 b' |
        c' e' g'-3 c'' e' g' c''^4 e'' |
        g' b' d''-3 g'' b' d'' g''-4 b'' |
        c''-\tweak extra-offset #'(-0.1 . -1.2) \f e'' g''^\tweak extra-offset #'(0.1 . -0.3) -3 c''' c''8 r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,8^\tweak extra-offset #'(0 . -1.2) -4-. <g, e,>-. <g, e,>-. <g, e,>-. |
        c,-. <g, e,>-. <g, e,>-. <g, e,>-. |
        \stemDown g,,^\tweak extra-offset #'(0 . -2.2) -5-. <f, b,,>-. \stemNeutral <f, b,,>-. <f, b,,>-. |
        c,-. <g, e,>-. <g, e,>-. <g, e,>-. |
        c,-. <g, e,>-. <g, e,>-. <g, e,>-. |
        c,-. <g, e,>-. <g, e,>-. <g, e,>-. |
        \stemDown g,,-. <f, b,,>-. \stemNeutral <f, b,,>-. <f, b,,>-. |
        <e,^\tweak extra-offset #'(0 . -0.5) -2 c,^\tweak extra-offset #'(0 . -0.4) -4>-. g,-. <e, c,>-. r |
        } \repeat volta 2 { g,^\tweak extra-offset #'(0 . -0.5) -3-. <d b,>-. f,^\tweak extra-offset #'(0 . -0.6) -4-. <d b, g,>-. |
        e,^\tweak extra-offset #'(0 . -0.6) -5-. <c^\tweak extra-offset #'(-0.2 . -0.3) -1 g,^\tweak extra-offset #'(0.1 . -0.3) -2>-. c,^\tweak extra-offset #'(0.1 . -1.5) -5-. <c g,>-. |
        b,,^\tweak extra-offset #'(0 . -1.4) -4-. <g, d,>-. \stemDown g,,^\tweak extra-offset #'(0 . -2.3) -5-. <g, d,>-. \stemNeutral |
        c,^\tweak extra-offset #'(0 . -1.2) -5-. <c g,>-. e,^\tweak extra-offset #'(0 . -0.4) -4-. <c g,>-. |
        g,^3-. <d b,>-. f,^4-. <d b, g,>-. |
        e,^\tweak extra-offset #'(0 . -0.6) -5-. <c^\tweak extra-offset #'(0 . -0.4) -1 g,^2>-. c,^\tweak extra-offset #'(0 . -1.4) -5-. <c g,>-. |
        b,,^\tweak extra-offset #'(0 . -1.6) -4-. <g, f, d,>-. \stemDown g,,^\tweak extra-offset #'(0 . -2.5) -5-. \stemNeutral <g, f, d,>-. |
        c,^\tweak extra-offset #'(0.1 . -1.7) -4-. <g, e,>-. c,-. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
