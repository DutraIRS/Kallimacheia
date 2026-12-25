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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 37, page 19 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 19
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.53\mm
  paper-height = 293.02\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 10.50\mm
  right-margin = 17.27\mm
  indent = 12.28\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "37." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.79) (alignment-distances . (8.67))) \euterpes-bars "27.11 46.41 66.97 85.91 104.36" \euterpes-places "9.9 13.4 15.7 18.7 21.7 24.4 | 29.3 32.6 35.1 38.1 41.2 43.9 | 49.5 52.8 55.5 59.1 61.9 64.7 | 70 72.9 75.7 78.3 81 83.6 | 88.1 91.1 93.8 96.6 99.4 101.9" <g'-\tweak extra-offset #'(0 . 1.0) -5 e'-\tweak extra-offset #'(0 . 6.9) -3>4( <fis' dis'>8 <g' e'>4 <f' d'>8 |
        <e'^\tweak extra-offset #'(0 . -0.6) -3 c'^1>4 <dis'^\tweak extra-offset #'(0 . -1.7) -4 b^\tweak extra-offset #'(0 . -1.7) -2>8 <e'^5 c'^3>4) <e c'^\tweak extra-offset #'(0 . 1.0) -4>8^( |
        <f d'!^\tweak extra-offset #'(0 . 0.6) -5>4 <e cis'^\tweak extra-offset #'(0 . 0.9) -3>8 \stemDown <f d'^4> <g e'^5> <f d'^4> \stemNeutral |
        <e c'!-\tweak extra-offset #'(0 . 0.8) -3>4.) g8-\tweak extra-offset #'(0 . -2.2) -1( c'-\tweak extra-offset #'(0 . -0.6) -2 e'-\tweak extra-offset #'(0 . 0) -4) |
        <g'^\tweak extra-offset #'(0 . -0.1) -5 e'^\tweak extra-offset #'(0 . -0.2) -3>4( <fis' dis'>8 <g' e'>4 <e'^\tweak extra-offset #'(0 . -0.5) -4 c'^\tweak extra-offset #'(0 . -1.2) -2>8 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.68) (alignment-distances . (8.90))) \euterpes-bars "26.80 48.85 65.40 89.30 111.49" \euterpes-places "7 10.2 13.1 17.2 21.3 24.2 | 30.2 33.6 36.2 40.1 43.3 46.4 | 51.5 54.7 57.6 60.8 | 70.4 73.7 76.7 79.8 83 86.2 | 92.8 96.1 99 102.2 105.4 108.5" <g e'-\tweak extra-offset #'(0 . -1.4) -5>4 <g e'^\tweak extra-offset #'(0 . -1.6) -4>8 <g e'^\tweak extra-offset #'(0 . -0.6) -5 bes>4) <g e' bes>8 |
        <g d' b!>4( <g'-\tweak extra-offset #'(0 . -1.0) -5 b>8 <fis'-\tweak extra-offset #'(0 . 0.1) -3 a> <g'^4 b> <c' a'-\tweak extra-offset #'(0 . -0.5) -5> |
        <g'^4 b>4)-. <g'-5 b>8 <g'-4 b>4. |
        } \repeat volta 2 { <f'!-\tweak extra-offset #'(0 . 1.6) -5 d'-\tweak extra-offset #'(0 . 7) -3>4( <e' cis'>8 <f' d'>4 g8-\tweak extra-offset #'(0.8 . -0.9) -1) |
        <e'^5 c'!^3>4( <dis' b>8 <e' c'>4 g8) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.81) (alignment-distances . (9.70))) \euterpes-bars "23.10 41.90 61.40 81.44 97.87 109.93" \euterpes-places "7 10 12.5 15.2 18.1 20.6 | 26.2 29 31.5 34.3 37.2 39.6 | 43.8 46.8 50.4 52.9 56.4 59 | 63.4 67.6 70.2 74.4 76.8 79.3 | 83.4 86 88.5 90.9 93.2 95.7 | 99.9 102.2 104.5 106.9" <f' d'!>4( <e' cis'>8 <f' d'>4 g8) |
        <e' c'!>4( <dis'^\tweak extra-offset #'(0 . -0.6) -4 b^\tweak extra-offset #'(0 . -0.4) -2>8 <e'-\tweak extra-offset #'(0 . 1.1) -3 c'-\tweak extra-offset #'(0 . 5.8) -1>4 <g'-\tweak extra-offset #'(0 . 0.8) -4 e'-\tweak extra-offset #'(0 . 7.0) -2>8) |
        <f'^\tweak extra-offset #'(0 . -0.8) -1 a'^\tweak extra-offset #'(0 . -0.7) -3>( <c'' a'> <gis' b'> <c'' a'> <g' b'> <f' a'> |
        <g'^\tweak extra-offset #'(0 . -0.2) -5 e'^\tweak extra-offset #'(0 . 0.0) -3> <fis' dis'> <g' e'> <f'^\tweak extra-offset #'(0 . -0.1) -4 d'^\tweak extra-offset #'(0 . 0.1) -2> <g' e'> <f' d'> |
        <e'-\tweak extra-offset #'(0 . 1.6) -3 c'-\tweak extra-offset #'(0 . 6.6) -1> <f'^\tweak extra-offset #'(0.4 . -1.1) -4 d'^\tweak extra-offset #'(0.5 . -1.1) -2> <e'-\tweak extra-offset #'(0 . 0.0) -3 c'-\tweak extra-offset #'(0 . 6.5) -1> <d'-\tweak extra-offset #'(0 . 0.2) -4 b-\tweak extra-offset #'(0 . 7.2) -2> <e'-\tweak extra-offset #'(0 . 0.6) -5 c'-\tweak extra-offset #'(0 . 7.4) -3> <d' b> |
        c'-\tweak extra-offset #'(0 . -0.3) -3)-. c'-\tweak extra-offset #'(0 . -0.5) -2-. c'-\tweak extra-offset #'(0 . -0.2) -1-. c'4.-\tweak extra-offset #'(0 . -0.5) -2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,8_\tweak extra-offset #'(-0.6 . -0.9) -5( c_\tweak extra-offset #'(-0.9 . -1.4) -1)-\tweak extra-offset #'(0 . 0.5) \staccato c_\tweak extra-offset #'(-0.5 . -0.8) -2-. c,( c_\tweak extra-offset #'(-0.7 . -1.3) -1)-. c_\tweak extra-offset #'(-0.6 . -0.9) -2-. |
        c,( c_\tweak extra-offset #'(-0.8 . -1.4) -1)-. c_\tweak extra-offset #'(-0.6 . -0.7) -2-\tweak extra-offset #'(0 . 0.4) \staccato c,( c)-. c-. |
        \stemDown g,,( g,_\tweak extra-offset #'(-0.7 . -0.1) -1)-. g,_\tweak extra-offset #'(-0.6 . -0.3) -2-. g,,( g,)-. g,-. |
        \stemNeutral c,( c_\tweak extra-offset #'(-0.6 . -0.8) -1)-\tweak extra-offset #'(0 . 0.5) \staccato c_\tweak extra-offset #'(-0.7 . -0.4) -2-\tweak extra-offset #'(0 . 0.4) \staccato c,( c)-. c-. |
        c,( c)-\tweak extra-offset #'(0 . 0.5) \staccato c-\tweak extra-offset #'(0 . 0.5) \staccato c,( c)-. c |
        c,( c)-\tweak extra-offset #'(0 . 0.5) \staccato c-\tweak extra-offset #'(0 . 0.5) \staccato cis,( cis_\tweak extra-offset #'(-0.9 . -1.3) -1)-\tweak extra-offset #'(0 . 0.4) \staccato cis_\tweak extra-offset #'(-0.7 . -0.6) -2-\tweak extra-offset #'(0 . 0.5) \staccato |
        d,( d_\tweak extra-offset #'(-0.9 . -0.6) -1)-\tweak extra-offset #'(0 . 0.4) \staccato d_\tweak extra-offset #'(-0.5 . 0) -2-. d,( d)-\tweak extra-offset #'(0 . 0.6) \staccato d-\tweak extra-offset #'(0 . 0.4) \staccato |
        g,_4( d)-. b,-. g,4. |
        } \repeat volta 2 { b,,8_\tweak extra-offset #'(-0.4 . 0.0) -5( g,_\tweak extra-offset #'(-0.6 . -0.4) -1)-. g,_\tweak extra-offset #'(0 . -0.5) -2-. b,,( g,_\tweak extra-offset #'(-0.7 . 0.0) -1)-. g,_2-. |
        c,_\tweak extra-offset #'(0 . -0.4) -4( g,_\tweak extra-offset #'(-0.6 . -0.4) -1)-. g,_\tweak extra-offset #'(-0.5 . -0.5) -2-. c,( g,)-. g,-. |
        b,,_\tweak extra-offset #'(-0.6 . -0.7) -5( g,_\tweak extra-offset #'(-0.7 . -1.0) -1)-. g,_\tweak extra-offset #'(-0.2 . -1.1) -2-. b,,( g,)-. g,-. |
        c,( c_\tweak extra-offset #'(-0.5 . -1.3) -1)-. c_\tweak extra-offset #'(0 . -0.8) -2-. c,( c)-. c-. |
        f,_\tweak extra-offset #'(-0.1 . -0.4) -4( c_\tweak extra-offset #'(-0.3 . -0.3) -1)-\tweak extra-offset #'(0 . 0.4) \staccato c_\tweak extra-offset #'(-0.5 . 0.5) -2-\tweak extra-offset #'(0 . 0.6) \staccato f,( c)-\tweak extra-offset #'(0 . 0.5) \staccato c-\tweak extra-offset #'(0 . 0.4) \staccato |
        c,( c_\tweak extra-offset #'(-0.4 . -1.0) -1)-\tweak extra-offset #'(0 . 0.5) \staccato c_\tweak extra-offset #'(-0.2 . -0.7) -2-\tweak extra-offset #'(0 . 0.4) \staccato f,^\tweak extra-offset #'(0 . -0.4) -5( <d a,>)-\tweak extra-offset #'(0 . 0.6) \staccato <d a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        g,-\tweak extra-offset #'(0 . -0.2) -5( <e c>)-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-. g,( <f d>)-. <f d>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <e_\tweak extra-offset #'(-0.4 . 0.8) -1 c_\tweak extra-offset #'(0 . 0.9) -3>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>-\tweak extra-offset #'(0 . 0.5) \staccato <e c>4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
