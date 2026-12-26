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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 83, pages 46 and 47 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.95)

\paper {
  oddFooterMarkup = \markup \raise #9.44 \with-dimensions #'(0 . 0) #'(-9.44 . 0) \if \on-first-page \fill-line { \line { \hspace #0.00 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 46
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 222.38\mm
  paper-height = 293.21\mm
  top-margin = 7.71\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 10.37\mm
  outer-margin = 15.49\mm
  binding-offset = 0\mm
  indent = 12.45\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "83." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #1.43 \once \override Score.MetronomeMark.extra-offset = #'(0.81 . 0.92) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.25) (alignment-distances . (10.80))) \euterpes-bars "32.30 53.98 81.40 109.29" \euterpes-places "15.1 17.9 20.5 25.1 27.8 30.2 | 35.6 38.4 41 46.4 49.3 51.75 | 57.2 61.7 66 70.5 74.7 79 | 85.3 89.9 94.5 98.6 102.8 106.7" \slashedGrace e'!8^2_\( f'-\tweak extra-offset #'(0 . 0.4) -3-.\)-\tweak extra-offset #'(-2.2 . -0.4) \p r r \slashedGrace e'8^2_\( f'-.\) r r |
        \slashedGrace a'8^2_\( bes'-3-.\) r r \slashedGrace cis''8^2_\( d''-\tweak extra-offset #'(0 . 0.5) -3-.\) r r |
        \slashedGrace f''8^4_\( es''-3-.\) r r \slashedGrace d''8^3_\( c''-2-.\) r r |
        \slashedGrace bes'8^3_\( a'-2-.\) r r \slashedGrace g'8^3_\( f'-2-.\) r r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.03) (alignment-distances . (10.48))) \euterpes-bars "34.08 60.71 93.35 115.09" \euterpes-places "12.35 15.7 19.1 24.4 27.75 31.4 | 38.15 41.5 45.1 51.2 54.45 58.1 | 63.55 67.5 70.2 73 75.8 78.5 82.6 85.2 88.15 90.8 | 96.63 100.01 103.59 106.57 109.9 112.88" \slashedGrace f'8_\( d''-.\) r r \slashedGrace d'8^1_\( bes'-\tweak extra-offset #'(0 . 0.6) -4-.\) r r |
        \slashedGrace es'8^2_\( g'-\tweak extra-offset #'(-0.4 . 0.2) -4-.\) r r \slashedGrace c'8^1_\( es'-3-.\) r r |
        d'8-2-. g'16-5([ f' g' f'] c'8-\tweak extra-offset #'(0 . -0.4) -1-.) g'16([ f' g' f'] |
        \stemDown bes8-\tweak extra-offset #'(-0.2 . -0.7) -2-.) f-. d'-. \stemNeutral bes-. r r |
        } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.68) (alignment-distances . (9.52))) \euterpes-bars "38.61 61.76 91.37 115.63" \euterpes-places "15.53 19.03 22.43 28.33 31.93 35.38 | 41.28 44.68 47.88 51.38 54.93 58.33 | 66.93 70.43 74.13 80.53 84.13 87.83 | 94.23 97.68 101.23 105.03 108.53 112.18" <f' c' a>8-.-\tweak extra-offset #'(-2.5 . 1.1) \sf <f' c' a>-. <f' c' a>-. \stemUp <es' c' f>^. <es' c' f>^. <es' c' f>^. \stemNeutral |
        <d'^\tweak extra-offset #'(0 . -0.2) -4 bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. |
        <f' c' a>-. <f' c' a>-. <f' c' a>-. \stemUp <es' c' f>^. <es' c' f>^. <es' c' f>^. \stemNeutral |
        <d' bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. <d' bes f>^. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.09) (alignment-distances . (10.56))) \euterpes-bars "38.54 70.10 93.66 114.12" \euterpes-places "10.23 12.83 15.43 18.13 20.53 24.43 27.33 29.83 32.33 35.13 | 40.77 43.13 45.73 48.23 50.83 54.43 57.13 59.73 62.43 64.93 67.44 | 72.33 76.39 79.36 83.63 86.57 90.74 | 95.59 98.95 102 105.06 108.47 109.25" g16-\tweak extra-offset #'(0 . -2.0) -1([-\tweak extra-offset #'(-0.4 . -0.0) \p bes-\tweak extra-offset #'(0 . -1.2) -2 es'-\tweak extra-offset #'(-0.4 . -1.1) -4 bes-\tweak extra-offset #'(0.1 . -1.1) -2] g'8-.) bes16-\tweak extra-offset #'(-0.4 . -1.1) -1([-\tweak extra-offset #'(-0.31 . -1.07) _\markup { \fontsize #1.17 \italic "cresc." } es'-\tweak extra-offset #'(0 . -1.2) -2 g'-\tweak extra-offset #'(0 . -1.0) -4 es'-\tweak extra-offset #'(0.1 . 0.0) -2] bes'8-.) |
        f'16-\tweak extra-offset #'(-0.4 . -0.5) -1([ bes' d'' bes'] f''8-.) es''16-\tweak extra-offset #'(0 . 0.2) -3( d'' c'' bes'^\tweak extra-offset #'(0.1 . 0.4) -4 a' g' |
        f'8-\tweak extra-offset #'(-0.5 . -0.2) -1-.)-\tweak extra-offset #'(-0.1 . -0.7) \p \slashedGrace c''8^5_\( bes'-4-.\) d'-1-. \slashedGrace f'8^4_\( es'-\tweak extra-offset #'(0 . 0.0) -3-.\) c'^\tweak extra-offset #'(0 . -0.5) -1-. \slashedGrace g'8^5_\( f'-.\) |
        bes-\tweak extra-offset #'(0.1 . -0.4) -2-. d'-\tweak extra-offset #'(0 . -0.1) -1-. f'-\tweak extra-offset #'(0 . 0.2) -2-. bes'^\tweak extra-offset #'(0 . 0.4) -4-. r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key bes \major \repeat volta 2 { bes,8^\tweak extra-offset #'(0 . 0.4) -4-\tweak extra-offset #'(0 . 0.4) \staccato <f d>-\tweak extra-offset #'(0 . 0.6) \staccato <f d>-\tweak extra-offset #'(0 . 0.6) \staccato bes,-\tweak extra-offset #'(0 . 0.5) \staccato <f d>-\tweak extra-offset #'(0 . 0.7) \staccato <f d>-\tweak extra-offset #'(0 . 0.7) \staccato |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        a,^\tweak extra-offset #'(0 . 0.7) -5-. <f es c>-. <f es c>-. a,-. <f es c>-. <f es c>-. |
        a,-. <f es c>-. <f es c>-. a,-. <f es c>-. <f es c>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        es,-. <c g,>-. <c g,>-. es,-. <c g,>-. <c g,>-. |
        f,^5-. <d bes,>-. <d bes,>-. f,-. <es a,>-. <es a,>-. |
        <d-\tweak extra-offset #'(0 . -8.1) -1 bes,-\tweak extra-offset #'(0 . -1.1) -2>-. <d bes,>-. <d bes,>-. <d-\tweak extra-offset #'(-0.5 . -7.9) -1 bes,-\tweak extra-offset #'(0 . -0.8) -3>-. r r |
        } \repeat volta 2 { \slashedGrace e,!8^3_\( f,^\tweak extra-offset #'(0 . -0.3) -2-.\) r r \slashedGrace gis,8^2_\( a,^\tweak extra-offset #'(-0.3 . 0.3) -1-.\) r r |
        bes,^\tweak extra-offset #'(0 . 0.4) -1-. f,-\tweak extra-offset #'(0 . 0.0) -2-. d,-\tweak extra-offset #'(0 . -0.3) -3-. f,-1-. d,-\tweak extra-offset #'(0.1 . -0.2) -2-. bes,,-\tweak extra-offset #'(0 . -1.2) -4-. |
        \slashedGrace e,!8^2_\( f,-\tweak extra-offset #'(-0.2 . 0.0) -1-.\) r r \slashedGrace gis,8^2_\( a,-\tweak extra-offset #'(-0.2 . 0.3) -1-.\) r r |
        bes,-\tweak extra-offset #'(-0.1 . 0.2) -1-. f,-. d,-. f,-\tweak extra-offset #'(-0.4 . -0.3) -1-. d,-. bes,,-. |
        es,^\tweak extra-offset #'(0 . -0.2) -4-. <bes, g,>-. <bes, g,>-. es,-. <bes, g,>-. <bes, g,>-. |
        d,^\tweak extra-offset #'(-0.1 . -0.3) -5-. <bes, f,>-. <bes, f,>-. es,-. <bes, g,>-. <bes, g,>-. |
        f,^\tweak extra-offset #'(0 . -0.2) -5-. <d bes,>-. <d bes,>-. f,-. <es a,>-. <es a,>-. |
        <d_\tweak extra-offset #'(0 . 0.8) -1 bes,_\tweak extra-offset #'(-0.2 . 0.8) -2>-. <d bes,>-. <d bes,>-. <d_\tweak extra-offset #'(0 . 0.8) -1 bes,_\tweak extra-offset #'(0 . 0.8) -3>-. r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.9) } }
  \midi { }
}
