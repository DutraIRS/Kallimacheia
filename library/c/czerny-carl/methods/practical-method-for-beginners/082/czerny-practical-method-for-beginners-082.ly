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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 82, page 46 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.12)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 46
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.66\mm
  paper-height = 293.19\mm
  top-margin = 7.35\mm
  bottom-margin = 3\mm
  left-margin = 15.75\mm
  right-margin = 9.15\mm
  indent = 12.54\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #2.9
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "82." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #1.3 \once \override Score.MetronomeMark.extra-offset = #'(0 . 3.3) \tempo "Allegretto all'Ungherese." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.71) (alignment-distances . (10.36))) \euterpes-bars "44.62 63.72 81.70 107.89" \euterpes-places "11.1 14.4 17 20 22.9 25.4 28.3 31.1 33.9 36.7 39.55 42.45 | 47.8 51.8 57.45 61 | 66.85 70.5 75.7 79.1 | 83.9 86.9 89.7 92.3 95.2 97.7 100.5 104.8" \once \omit TupletBracket \tuplet 3/2 { f'16-\tweak extra-offset #'(0 . 0.5) -3(-\tweak extra-offset #'(-0.3 . -0.5) \p[ g' f' } \once \omit TupletBracket \tuplet 3/2 { e'-2 f'-\tweak extra-offset #'(0 . 0.4) -1 g'] } \once \omit TupletBracket \tuplet 3/2 { a'-3[ bes' a' } \once \omit TupletBracket \tuplet 3/2 { g'-2 a'-1 bes'] } |
        \slashedGrace d''8^4)_\( c''-\tweak extra-offset #'(0.5 . 0.4) -3-.\) a'-\tweak extra-offset #'(0 . 0.5) -1-. \slashedGrace d''8^4_\( c''-.\) a'-. |
        \slashedGrace c''8^4_\( bes'-3-.\) g'-\tweak extra-offset #'(-0.4 . 0.3) -1-. \slashedGrace f'8^4_\( e'-3-.\) c'-\tweak extra-offset #'(-0.5 . 0.6) -1-. |
        \once \omit TupletBracket \tuplet 3/2 { f'16-\tweak extra-offset #'(0 . -1.0) -3([ g' f' } \once \omit TupletBracket \tuplet 3/2 { e' f' a'-\tweak extra-offset #'(0 . -0.7) -5] } c'4-\tweak extra-offset #'(-0.4 . -1.7) -1) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.08) (alignment-distances . (11.50))) \euterpes-bars "45.91 66.37 95.01 114.22" \euterpes-places "9.6 12.75 15.55 18.7 21.9 24.85 27.9 31.1 34.05 37.2 40.15 43.35 | 49.4 53.6 59.55 63.6 | 69.3 72.1 74.9 78 81.8 84.9 87.8 91.8 | 98.15 101.2 104 107.3 111.3" \once \omit TupletBracket \tuplet 3/2 { f'16-3([ g' f' } \once \omit TupletBracket \tuplet 3/2 { e'-2 f'-1 g'] } \once \omit TupletBracket \tuplet 3/2 { a'-\tweak extra-offset #'(0 . 0.5) -3[ bes' a' } \once \omit TupletBracket \tuplet 3/2 { g'-2 a'-1 bes'] } |
        \slashedGrace d''8^4)_\( c''-\tweak extra-offset #'(0 . 0.6) -3-.\) a'-. \slashedGrace d''8_\( c''-.\) a'-\tweak extra-offset #'(-0.7 . 0.3) -1-. |
        \once \omit TupletBracket \tuplet 3/2 { g'16-\tweak extra-offset #'(0 . -0.8) -1([ c''-\tweak extra-offset #'(0 . -1.2) -2 e''-4] } g''8-.) \once \omit TupletBracket \tuplet 3/2 { d'16-\tweak extra-offset #'(0 . -0.5) -1([ f'-2 g'-3] } b'!8-.) |
        \once \omit TupletBracket \tuplet 3/2 { c'16([ e' g'] } c''8-.) c'4^- |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.09) (alignment-distances . (10.57))) \euterpes-bars "37.40 65.45 93.61 115.61" \euterpes-places "10.86 13.9 16.5 19.3 22 25 27.7 33.3 | 40.6 43.5 47.65 50.6 53.35 55.9 58.9 62.7 | 68.8 71.95 74.7 77.6 80.35 82.85 86 90.2 | 96.3 102.6 106.65 112.4" \once \omit TupletBracket \tuplet 3/2 { b'!16-\tweak extra-offset #'(0 . 0.0) -2(-\tweak extra-offset #'(-0.9 . -0.1) \p[ c'' d'' } \once \omit TupletBracket \tuplet 3/2 { c'' b' c''-3] } g'4-\tweak extra-offset #'(0 . -0.7) -1) |
        \once \omit TupletBracket \tuplet 3/2 { gis'16-\tweak extra-offset #'(0 . -0.6) -2([ a' bes'! } \once \omit TupletBracket \tuplet 3/2 { a' gis' a'] } f'4-\tweak extra-offset #'(-0.4 . -0.2) -1) |
        \once \omit TupletBracket \tuplet 3/2 { fis'16-\tweak extra-offset #'(0 . -0.5) -2([ g' a' } \once \omit TupletBracket \tuplet 3/2 { g' fis' g')] } c'8-1-. c'-2-. |
        c'8-\tweak extra-offset #'(0 . -1.7) -1( \slashedGrace e'8^2_\( f'-\tweak extra-offset #'(0 . -0.6) -3-.\)) c'( \slashedGrace gis'8^3_\( a'-\tweak extra-offset #'(-0.4 . -0.3) -4-.\)) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.12) (alignment-distances . (10.42))) \euterpes-bars "38.26 61.82 91.51 114.14" \euterpes-places "9.51 12.6 15.7 18.6 21.6 24.6 27.5 33.65 | 41 47.1 51.7 57.7 | 64.75 69.4 72.6 75.5 78.5 83 85.7 89 | 94.32 99.21 101.98 105.01 108.09 112.02" \once \omit TupletBracket \tuplet 3/2 { b'!16-\tweak extra-offset #'(-0.1 . -0.3) -2([-\tweak extra-offset #'(-1 . 11.9) _\markup { \fontsize #1 \italic "cresc." } c'' d'' } \once \omit TupletBracket \tuplet 3/2 { c'' b' c''-3] } g'4-\tweak extra-offset #'(0 . -0.8) -1) |
        a'8-1( \slashedGrace e''8^4_\( f''-\tweak extra-offset #'(0 . -0.7) -5-.\)) bes'!-2( \slashedGrace e''8^4_\( f''-\tweak extra-offset #'(0 . -0.7) -5-.\)) |
        c''8-2-.-\tweak extra-offset #'(-0.3 . 0.0) \p \once \omit TupletBracket \tuplet 3/2 { d''16-4([ c'' a'-\tweak extra-offset #'(-0.4 . 0.0) -1] } bes'8-\tweak extra-offset #'(0 . 0.7) -2-.) \once \omit TupletBracket \tuplet 3/2 { c''16-4([ bes'-\tweak extra-offset #'(0 . -1.2) -3 g'-\tweak extra-offset #'(-0.4 . 0.0) -1] } |
        f'8-\tweak extra-offset #'(-0.3 . -0.4) -2-.) \once \omit TupletBracket \tuplet 3/2 { f'16-\tweak extra-offset #'(-0.4 . -1.0) -3([ c' a'] } f'8-.) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key f \major \repeat volta 2 { f,8 <c a,>-. <c a,>-. <c a,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          c, <bes, g,>-. <bes, g,>-. <bes, g,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          g, <e c>-. g, <f d>-. |
          \oneVoice <e-\tweak extra-offset #'(-0.7 . -8.1) -1 c-\tweak extra-offset #'(-0.6 . -0.6) -3>-. <e-\tweak extra-offset #'(-0.5 . -8.1) -1 c-\tweak extra-offset #'(0 . -0.4) -2>-. <e-\tweak extra-offset #'(-0.4 . -7.8) -1 c-\tweak extra-offset #'(0 . -0.4) -3>4^- |
          } \repeat volta 2 { \voiceOne e,8 <c bes,!>-. <c bes,>-. <c bes,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          c, <bes, e,>-. <bes, e,>-. <bes, e,>-. |
          f, <c a,>-. <c a,>-. <c a,>-. |
          e, <c bes,!>-. <c bes,>-. <c bes,>-. |
          f, <c a,>-. d, <bes, f,>-. |
          c, <a, f,>-. c, <bes, e,>-. |
          \oneVoice <a,-\tweak extra-offset #'(-0.7 . -7.6) -1 f,-\tweak extra-offset #'(-0.5 . -1.8) -2>-. <a,-\tweak extra-offset #'(-0.6 . -7.4) -1 f,-\tweak extra-offset #'(-0.4 . -1.6) -3>-. <a,-\tweak extra-offset #'(-0.8 . -7.4) -1 f,-\tweak extra-offset #'(-0.6 . -1.1) -2>-. r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { f,2_\tweak extra-offset #'(0.2 . 0.0) -4 |
          f, |
          c, |
          f, |
          f, |
          f, |
          g,4_5 g, |
          s2 |
          } \repeat volta 2 { e,2_\tweak extra-offset #'(0.2 . 0.0) -5 |
          f,_\tweak extra-offset #'(-0.1 . 0.0) -4 |
          c, |
          f,_\tweak extra-offset #'(0.2 . -0.3) -4 |
          e, |
          f,4_4 d,_\tweak extra-offset #'(0 . -0.4) -5 |
          c,_\tweak extra-offset #'(0 . -0.8) -5 c, |
          s2 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
