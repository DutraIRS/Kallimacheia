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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 94, page 53 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 53
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.64\mm
  paper-height = 293.16\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 11.27\mm
  right-margin = 13.64\mm
  indent = 14.23\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "94." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key e \major \once \override Score.MetronomeMark.font-size = #0.29 \once \override Score.MetronomeMark.extra-offset = #'(-1.15 . -0.28) \tempo "Allegro" \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.68) (alignment-distances . (9.28))) \euterpes-bars "31.73 50.58 70.02 84.56 103.89" \euterpes-places "14.9 16.8 19.1 21.1 23.4 25.3 27.5 29.5 | 33.7 35.6 37.9 40 42.3 44.2 46.4 48.6 | 53.1 55.1 57.4 59.2 61.5 63.7 66 68.2 | 72.2 75.4 78.4 81.2 | 86.3 88.3 90.59 92.59 94.82 98.17 99.04 102" b16-\tweak extra-offset #'(-0.4 . -2.1) -1-\tweak extra-offset #'(-1.9 . -0.4) \p( e'-\tweak extra-offset #'(0 . -1.0) -2 gis'-\tweak extra-offset #'(0 . -0.9) -4 b'-\tweak extra-offset #'(0 . -0.7) -1 e'' gis'' b''-\tweak extra-offset #'(0 . -0.9) -5 a'' |
        gis'' fis'' e''-\tweak extra-offset #'(-0.6 . -0.4) -1 dis''-4 cis'' b' a'-\tweak extra-offset #'(-0.5 . -0.4) -1 gis'-\tweak extra-offset #'(0 . -0.4) -3 |
        fis' e'-\tweak extra-offset #'(-0.4 . -0.3) -1 dis'-\tweak extra-offset #'(0 . -0.7) -4 cis' b a gis_3 fis_\tweak extra-offset #'(0 . -0.4) -2 |
        gis8)^. e^. \stemUp b^. \stemNeutral r |
        b16( e' gis' b'-1 e'' gis'' b'' a'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.58) (alignment-distances . (9.18))) \euterpes-bars "30.33 51.90 67.35 91.48 112.24" \euterpes-places "10.85 13.3 15.75 18.2 20.8 23.1 25.5 27.9 | 32.66 35.29 37.77 40 42.4 44.7 47.6 49.6 | 54 57.4 61.2 64.9 | 71.87 74.05 76.5 79.02 81.74 84.19 86.71 89.23 | 93.6 95.6 98.37 100.55 103.29 105.69 107.99 110.26" gis'' fis'' e''-\tweak extra-offset #'(-0.3 . -1.0) -1 dis''-\tweak extra-offset #'(-0.1 . -0.9) -4 cis'' b' a'-\tweak extra-offset #'(-0.3 . -0.8) -1 gis'-\tweak extra-offset #'(-0.1 . -0.9) -3 |
        fis' e'-\tweak extra-offset #'(-0.4 . -0.5) -1 dis'-\tweak extra-offset #'(0 . -1.0) -4 cis' b a_\tweak extra-offset #'(-0.1 . 0.6) -1 gis_\tweak extra-offset #'(-0.4 . -0.4) -3 fis_\tweak extra-offset #'(0 . -0.4) -2 |
        e8)_. gis_. e_. r |
        } \repeat volta 2 { b,16^\tweak extra-offset #'(-0.2 . 0.0) -1-\tweak extra-offset #'(-0.3 . 0.0) \p( dis^2 fis^3 b^\tweak extra-offset #'(-0.4 . 0.0) -1 dis'-\tweak extra-offset #'(0 . -0.4) -2 fis' dis' b |
        gis'-\tweak extra-offset #'(-0.4 . -1.0) -4 e'-2 b'-\tweak extra-offset #'(-0.4 . 0.0) -5 gis'-\tweak extra-offset #'(0 . -0.9) -4 e'-\tweak extra-offset #'(-0.4 . 0) -2 \stemDown b-\tweak extra-offset #'(-0.2 . -1.0) -1 gis-\tweak extra-offset #'(0 . -3.2) -4 e-\tweak extra-offset #'(0 . -3.5) -2) \stemNeutral |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.78) (alignment-distances . (9.36))) \euterpes-bars "26.06 42.98 60.01 77.08 94.53 110.84" \euterpes-places "11.15 12.9 14.99 16.74 19.3 21.03 22.86 24.66 | 28.1 29.8 31.8 33.4 35.3 37.2 39.2 41 | 44.9 46.9 48.8 50.5 52.4 54.3 56.5 58.2 | 61.9 63.8 65.7 67.4 69.5 70.1 73.4 74.9 | 79.2 81 83 83.4 86.7 88.6 90.6 92.55 | 96.82 98.43 100.96 102.78 105.19 108.38" b,( dis fis b dis' fis' dis' b |
        gis' e' b' gis' e' b gis_\tweak extra-offset #'(0 . 0.0) -4 e_\tweak extra-offset #'(0 . -0.8) -2) |
        b,_\tweak extra-offset #'(0 . -0.2) -1( cis dis e_\tweak extra-offset #'(0 . 0.0) -1 fis gis a_\tweak extra-offset #'(0 . 1.1) -\tweak extra-offset #'(0 . -0.4) -1 b |
        cis' dis' e'-\tweak extra-offset #'(-0.5 . -0.4) -1 fis' gis' a'^\tweak extra-offset #'(-0.3 . -0.8) -1 b' cis'' |
        \ottava #1 \set Staff.ottavation = "8" dis''-\tweak extra-offset #'(-0.4 . -0.0) \f e''-\tweak extra-offset #'(-0.3 . 0.0) -1 fis'' gis'' a''-\tweak extra-offset #'(-0.5 . -0.1) -1 b'' cis''' dis''' |
        e'''-\tweak extra-offset #'(-0.2 . 0.2) -5 b''^3 gis''-\tweak extra-offset #'(0 . 0.0) -2 b''-\tweak extra-offset #'(0 . 0.1) -4 e''8-\tweak extra-offset #'(-0.4 . 0.3) -1) \ottava #0 r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key e \major \repeat volta 2 { <e,-\tweak extra-offset #'(-1.4 . 3.2) -4 gis,-\tweak extra-offset #'(-1.4 . -4.2) -2 b,-\tweak extra-offset #'(-1.6 . -4.1) -1>8-. <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. |
        <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. |
        <b,, dis, a,>-. <b,, dis, a,>-. <b,, dis, a,>-. <b,, dis, a,>-. |
        <e,-\tweak extra-offset #'(-1.4 . 4.0) -4 gis,-\tweak extra-offset #'(-1.4 . -1.9) -2>-. <e,-\tweak extra-offset #'(-1.4 . 3.9) -4 gis,-\tweak extra-offset #'(-1.4 . -3.3) -2 b,-\tweak extra-offset #'(-1.6 . -3.1) -1>-. <e, gis, b,>-. <e, gis, b,>-. |
        <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. |
        <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. <e, gis, b,>-. |
        <b,, dis, a,>-. <b,, dis, a,>-. <b,, dis, a,>-. <b,, dis, a,>-. |
        <e,-\tweak extra-offset #'(-1.1 . 3.6) -2 gis,-\tweak extra-offset #'(-1.3 . -2.2) -1>-. <e, gis,>-. <e, gis,>-. <e, gis,>-. |
        } \repeat volta 2 { <dis, fis, a,>^( b,, <dis, fis, a,> b,, |
        <e,-\tweak extra-offset #'(-1.3 . 4.4) -2 gis,-\tweak extra-offset #'(-1.5 . -2.4) -\tweak extra-offset #'(0 . -0.5) -1> b,, <e, gis,> b,,) |
        <dis, fis, a,^\tweak extra-offset #'(0 . -0.2) -1>^( b,, <dis, fis, a,> b,, |
        <e, gis,> b,, <e, gis,> b,,) |
        <e, gis,-\tweak extra-offset #'(-1.3 . -2.1) -1>-. <e, gis,>-. <e, gis,>-. <e, gis,>-. |
        <e, gis,>-. <e, gis,>-. <e, gis,>-. <e, gis,>-. |
        <b,, fis, a,>-. <b,, fis, a,>-. <b,, fis, a,>-. <b,, fis, a,>-. |
        <e, gis,>-. <e, gis,>-. <e, gis,>-. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
