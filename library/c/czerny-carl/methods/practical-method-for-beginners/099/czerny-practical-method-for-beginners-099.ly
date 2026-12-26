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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 99, page 56 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 56
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.39\mm
  paper-height = 292.83\mm
  top-margin = 7.20\mm
  bottom-margin = 3\mm
  left-margin = 15.82\mm
  right-margin = 9.39\mm
  indent = 15.31\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1.8
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "99." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key b \major \once \override Score.MetronomeMark.font-size = #1.28 \once \override Score.MetronomeMark.extra-offset = #'(0.10 . 0.74) \tempo "Allegretto vivace." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.00) (alignment-distances . (10.53))) \euterpes-bars "60.48 103.91" \euterpes-places "16.3 20.3 22.9 25.9 28.6 31.3 34.05 39.9 44 46.8 49.4 52.3 55.3 57.9 | 62.67 66.94 69.61 72.48 76.15 79.27 82.04 86.1 88.77 91.89 97.29 100.6" b,16_\tweak extra-offset #'(0 . -0.4) -1-\tweak extra-offset #'(-2.9 . 0.9) \ff( cis32 \set stemRightBeamCount = #1 dis \set stemLeftBeamCount = #1 e_1 fis gis ais b16-\tweak extra-offset #'(0 . -1.2) -1 cis'32 \set stemRightBeamCount = #1 dis' \set stemLeftBeamCount = #1 e'-1 fis' gis' ais' |
        b'16-\tweak extra-offset #'(0.1 . 0.0) -5)[ r32 \set stemRightBeamCount = #1 b'-\tweak extra-offset #'(0 . 0.4) -5]( \set stemLeftBeamCount = #1 fis'16-\tweak extra-offset #'(0 . 0.4) -2)-.[ r32 fis'-\tweak extra-offset #'(0.1 . 0.0) -4]( dis'16-\tweak extra-offset #'(0.1 . -0.3) -2)-.[ r32 \set stemRightBeamCount = #1 dis'-\tweak extra-offset #'(0.1 . 0.0) -3]( \set stemLeftBeamCount = #1 b16-\tweak extra-offset #'(-0.1 . 0.0) -1)-.[ r32 b-\tweak extra-offset #'(0.4 . -0.4) -3](^\( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.77) (alignment-distances . (11.66))) \euterpes-bars "46.91 73.41 112.72" \euterpes-places "12.85 15.8 18.48 21.4 24.15 27.15 29.9 32.7 35.6 38.4 41.3 43.9 | 49.06 51.85 54.95 57.79 60.44 63.24 66.14 70.07 | 78.5 81.4 84.3 87 90 92.9 95.9 98.5 101.5 104.6 107.4 110" \once \omit TupletBracket \tuplet 3/2 { ais16-\tweak extra-offset #'(0 . -1.4) -2\)-\tweak extra-offset #'(-1.7 . -0.4) \p[ b-\tweak extra-offset #'(0 . -1.4) -1 cis' } \once \omit TupletBracket \tuplet 3/2 { dis' e'-\tweak extra-offset #'(0 . -1.4) -1 fis'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { gis'[ ais' b'-\tweak extra-offset #'(0 . -0.8) -1 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis'' dis'' e''-4] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { dis''-\tweak extra-offset #'(0.4 . -1.2) -3[ e'' dis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis''-\tweak extra-offset #'(0 . 0.0) -2 dis''-\tweak extra-offset #'(0.1 . -1.3) -3 fis''^\tweak extra-offset #'(0.1 . -0.1) -5] } b'8^\tweak extra-offset #'(0 . 0.0) -1) r |
        } \repeat volta 2 { \tupletUp \once \omit TupletBracket \tuplet 3/2 { \stemUp fis16_\tweak extra-offset #'(0 . -0.1) -1-\tweak extra-offset #'(-0.4 . -0.5) \f([ ais_\tweak extra-offset #'(0 . 1.6) -2 cis'_\tweak extra-offset #'(0 . 2.9) -3 } \once \omit TupletBracket \tuplet 3/2 { fis'_\tweak extra-offset #'(0 . 4.1) -5 cis'_\tweak extra-offset #'(0 . 2.9) -3 ais_\tweak extra-offset #'(0 . 1.7) -2] } \once \omit TupletBracket \tuplet 3/2 { fis_\tweak extra-offset #'(0 . 0.9) -1[ ais cis' } \once \omit TupletBracket \tuplet 3/2 { fis' cis' ais)] } \stemNeutral |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.24) (alignment-distances . (11.96))) \euterpes-bars "47.39 83.70 111.48" \euterpes-places "13 15.7 18.6 21.5 24.5 27.2 30.1 32.9 35.7 38.4 41.5 44.1 | 49.7 52.6 55.3 58.3 61 63.7 66.8 69.6 72.5 75.3 78.2 81 | 85.85 88.68 91.51 94.3 97.08 99.91 102.84 107.61" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemUp fis_\tweak extra-offset #'(0 . 0) -1-\tweak extra-offset #'(-1.6 . -0.6) \f([ b_\tweak extra-offset #'(0 . 1.7) -2 dis'_\tweak extra-offset #'(0 . 2.6) -4 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'_\tweak extra-offset #'(0 . 3.8) -5 dis'_\tweak extra-offset #'(0 . 2.9) -4 b_\tweak extra-offset #'(0 . 1.8) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis_\tweak extra-offset #'(0 . 0.8) -1[ b dis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' dis' b)] \stemNeutral } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis-\tweak extra-offset #'(0 . -3.1) -1^\tweak extra-offset #'(-1.7 . -2.3) \ff([ ais cis'-\tweak extra-offset #'(0 . -1.1) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'-1 ais'-2 cis''-\tweak extra-offset #'(0 . -1.2) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis''-5[ e''-\tweak extra-offset #'(0 . -0.5) -4 dis''-\tweak extra-offset #'(0 . -1.3) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis''-2 b'-1 ais'-4] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'-\tweak extra-offset #'(0.5 . -0.2) -5[ fis'-\tweak extra-offset #'(0.1 . 0.0) -3 dis'-\tweak extra-offset #'(0.3 . -0.4) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b-\tweak extra-offset #'(0 . -1.2) -1 fis-\tweak extra-offset #'(0 . -3.8) -3 dis-\tweak extra-offset #'(0.3 . -4.2) -2] } b,8_\tweak extra-offset #'(0.2 . 0.0) -1) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key b \major \repeat volta 2 { b,,16^\tweak extra-offset #'(0 . -2.4) -4^( cis,32 \set stemRightBeamCount = #1 dis, \set stemLeftBeamCount = #1 e,^\tweak extra-offset #'(0 . -2.4) -1 fis,^4 gis, ais, \clef treble b,16_\tweak extra-offset #'(0 . -0.4) -1 cis32 \set stemRightBeamCount = #1 dis \set stemLeftBeamCount = #1 e_1 fis gis ais |
        b16)^. r fis^\tweak extra-offset #'(0 . -0.4) -2_. r dis^\tweak extra-offset #'(0 . -1.1) -3_. r b,^\tweak extra-offset #'(-0.1 . -1.1) -5_. r |
        \clef bass <fis, ais, cis e>8-. <fis, ais, cis e>-. <fis, ais, cis e>-. <fis, ais, cis e>-. |
        <b,-3 dis-\tweak extra-offset #'(0 . -7.5) -1>-. <b, dis>-. <b, dis>-. r |
        } \repeat volta 2 { \tupletDown \once \omit TupletBracket \tuplet 3/2 { fis,16^5[ ais,^4 cis^2 } \once \omit TupletBracket \tuplet 3/2 { fis^1 cis^2 ais,^4] } \once \omit TupletBracket \tuplet 3/2 { fis,^5[ ais, cis } \once \omit TupletBracket \tuplet 3/2 { fis cis ais,] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,^5^([ b,^3 dis^\tweak extra-offset #'(0 . -1.1) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis^1 dis^\tweak extra-offset #'(0 . -1.5) -2 b,^3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis,^5[ b, dis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis dis b,)] } |
        <fis, ais, cis e>8_\ff-. <fis, ais, cis e>-. <fis, ais, cis e>-. <fis, ais, cis e>-. |
        <b,_\tweak extra-offset #'(0.1 . 0.9) -2 dis_\tweak extra-offset #'(0 . 0.8) -1>-. b,_\tweak extra-offset #'(0.1 . 0.7) -1-. b,,_. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
