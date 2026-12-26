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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 77, page 42 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.92)

\paper {
  oddFooterMarkup = \markup \raise #8.51 \with-dimensions #'(0 . 0) #'(-8.51 . 0) \override #'(baseline-skip . 3.19) \column { \fill-line { \line { \hspace #0.05 \bold \fontsize #-2.50 "11038" } "" } \fill-line { \line { \hspace #0.51 \fontsize #-0.73 \line { "+)" "Compare Remark to No 13." } } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 42
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.48\mm
  paper-height = 292.95\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 12.70\mm
  right-margin = 11.00\mm
  indent = 12.44\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "77.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \key a \major \once \override Score.MetronomeMark.font-size = #0.89 \once \override Score.MetronomeMark.extra-offset = #'(0.55 . 0.73) \tempo "Andantino." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.86) (alignment-distances . (12.05))) \euterpes-bars "28.09 43.44 63.34 86.04 109.97" \euterpes-places "14.3 16.9 19.2 21.65 23.9 26.2 | 30.2 32.5 34.9 37 39.4 41.7 | 45.4 47.3 49.2 51 53 54.7 56.5 59.1 61.4 | 65.5 68.3 72.1 75.65 78.6 82.8 | 88.1 90.3 92.3 94.4 96.2 98.2 100.35 102.8 106.9" e'4.-3(-\tweak extra-offset #'(-0.9 . 14) _\markup { \fontsize #1 \italic "dolce." } \grace { fis'32^4_\( e'^3 dis'^2 } e'8-\tweak extra-offset #'(-0.4 . 0.0) -1\) cis''-\tweak extra-offset #'(-0.4 . -0.9) -4 a'-2 |
        e'4.-1 cis'^\tweak extra-offset #'(0 . -1.2) -2) |
        a16-\tweak extra-offset #'(0 . -1.5) -2( cis'-\tweak extra-offset #'(0 . -1.3) -4 e'-1 a'-\tweak extra-offset #'(0 . -1.3) -2 cis''-\tweak extra-offset #'(0 . -0.8) -4 e''-1 \ottava #1 \set Staff.ottavation = "8" a''8-2 cis'''-4 e'''-\tweak extra-offset #'(0 . -0.6) -5 |
        b''2.-\tweak extra-offset #'(0 . -0.7) -2) |
        \ottava #0 d''16-\tweak extra-offset #'(0 . -0.4) -4( cis'' b' a'-1 gis'-3 fis' e'4 e''8-5) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.08) (alignment-distances . (11.82))) \euterpes-bars "31.13 55.48 74.07 101.26 117.25" \euterpes-places "11.5 13.2 15.2 17 18.9 20.8 22.8 25 27.3 | 33.4 35.3 37.15 39.2 41 42.8 44.6 46.4 48.2 50.2 52.1 54.1 | 57.69 59.89 62.24 64.64 68.26 70.62 | 78.4 82.55 86 90.85 94.8 98.4 | 103.4 105.8 108 111.2 113.6 115.6" e''16-2( fis'' e'' d''-1 cis''-3 b' a'4 \ottava #1 \set Staff.ottavation = "8" a''8-\tweak extra-offset #'(-0.4 . -0.6) -5) |
        gis''16-\tweak extra-offset #'(0 . -0.4) -4( e''-2 b''-\tweak extra-offset #'(0 . -0.4) -5 gis''-4 e''-2 b'-\tweak extra-offset #'(0 . -1.3) -1 \ottava #0 gis'-4 e'-2 b-\tweak extra-offset #'(0 . -1.3) -1 b'-5 a'-4 fis'-2 |
        e'8-\tweak extra-offset #'(-0.4 . 0.0) -1 gis' b' e'') r r |
        } \repeat volta 2 { e'4-\tweak extra-offset #'(0 . -0.6) -4( b8-\tweak extra-offset #'(0 . -1.3) -1 \stemUp \slashedGrace cis'8^4_\( b_\tweak extra-offset #'(0 . 0.6) -3\) ais_\tweak extra-offset #'(0 . 0.6) -2 b_\tweak extra-offset #'(0 . 0.9) -1 \stemNeutral |
        cis'4-\tweak extra-offset #'(0 . -1.3) -2 e'8-1 a'4-2 cis''8-4) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.05) (alignment-distances . (10.89))) \euterpes-bars "26.48 44.72 63.83 82.43 100.54 115.56" \euterpes-places "11.2 13.85 16.3 19.8 22.4 24.7 | 28.5 30.8 33.2 35.7 38.3 40.7 | 47 49.1 51.05 52.8 54.8 57.2 59.6 61.9 | 65.8 68.1 70.25 72.5 74.2 76.2 78.3 | 84.6 86.4 88.2 90.4 92.3 94.2 96.15 98.6 | 102.65 104.96 107.27 109.54 111.85 113.86" d''4-5( gis'8-2 \slashedGrace a'8^4_\( gis'-3\) fis'-2 gis'-3 |
        b'4-\tweak extra-offset #'(0 . -0.7) -5 a'8 e'4.-\tweak extra-offset #'(0 . -1.1) -1) |
        fis'16-\tweak extra-offset #'(0 . -1.3) -2( a'-1 d''-2 fis''-\tweak extra-offset #'(0 . -1.3) -4 a''8-5) a''4-4( fis''8-2) |
        e''4-4( cis''8-2) b'16-\tweak extra-offset #'(0 . 0.4) -2( cis'' d''8 b') |
        a'16-\tweak extra-offset #'(-0.4 . 0.5) -1( b' cis''8 a'-\tweak extra-offset #'(0 . 0.6) -1) gis'16-\tweak extra-offset #'(0 . 0.5) -2( a' b'8 gis') |
        a'-\tweak extra-offset #'(0 . 0.6) -3( e' cis'' a') r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key a \major \repeat volta 2 { a,8 <e cis> <e cis>-. a, <e cis> <e cis>-. |
          a, <e cis> <e cis>-. a, <e cis> <e cis>-. |
          a, <e cis> <e cis>-. a, <e cis> <e cis>-. |
          gis, <e d> <e d>-. gis, <e d> <e d>-. |
          gis, <e d> <e d>-. gis, <e d> <e d>-. |
          a, <e cis> <e cis>-. a, <e cis> <e cis>-. |
          \clef treble b,^5 <gis e> <gis e>-. b, <gis e>( <dis a>)-. |
          gis^\tweak extra-offset #'(-0.8 . -2.5) -4( b gis e) s4 |
          } \clef bass \repeat volta 2 { gis,8 <e d!> <e d>-. gis, <e d> <e d>-. |
          a, <e cis> <e cis>-. a, <e cis> <e cis>-. |
          e, <d b,> <d b,>-. e, <d b,> <d b,>-. |
          a, <e cis> <e cis>-. a, <e cis> <e cis>-. |
          \clef treble d^\tweak extra-offset #'(0 . -0.7) -4 <fis a> <fis a>-. d <fis a> <fis a>-. |
          cis <e a> <e a>-. d <fis b> <fis b>-. |
          \clef bass e, <cis a,> <cis a,>-. e, <d b,> <d b,>-. |
          \oneVoice <cis^\tweak extra-offset #'(0 . -0.4) -1 a,^\tweak extra-offset #'(0 . -0.4) -3>-.[ <cis a,>-. <cis a,>-.] <cis a,>-. r r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { a,4._\tweak extra-offset #'(0 . 0.9) -4 a, |
          a, a, |
          a, a, |
          gis,_\tweak extra-offset #'(-0.5 . -0.4) -5 gis, |
          gis, gis, |
          a, a, |
          b, b, |
          e^\tweak extra-offset #'(-0.6 . 0.0) -2 e8 b\rest r |
          } \repeat volta 2 { gis,4._\tweak extra-offset #'(0 . -0.6) -5 gis, |
          a,_4 a, |
          e,_5 e, |
          a, a, |
          d d |
          cis d |
          e, e, |
          s2. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
