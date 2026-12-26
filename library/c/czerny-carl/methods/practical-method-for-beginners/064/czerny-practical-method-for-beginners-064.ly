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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 64, pages 34 and 35 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.58)

\paper {
  oddFooterMarkup = \markup \raise #9.43 \with-dimensions #'(0 . 0) #'(-9.43 . 0) \if \on-first-page \fill-line { \line { \hspace #0.75 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 34
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 221.22\mm
  paper-height = 293.01\mm
  top-margin = 7.17\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 13.55\mm
  outer-margin = 12.20\mm
  binding-offset = 0\mm
  indent = 12.87\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #85.8
}

\header {
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "64." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #0.50 \once \override Score.MetronomeMark.extra-offset = #'(0.30 . 1.13) \tempo "Allegretto scherzando." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.10) (alignment-distances . (10.88))) \euterpes-bars "24.94 46.77 68.41 87.09 105.93" \euterpes-places "12.4 15.6 18.7 21.95 | 27.55 29.8 32.3 34.6 37 39.6 41.85 44.3 | 49.2 51.8 54 56.3 58.7 61.3 63.55 65.9 | 72.1 76 80.1 84 | 91 94.8 98.8 102.8" <f'-\tweak extra-offset #'(0 . 1.5) -3 d'-\tweak extra-offset #'(0 . 7.4) -1>8[-.-\tweak extra-offset #'(-1.52 . 1) \pp <f'-\tweak extra-offset #'(0 . 1.6) -2 d'-\tweak extra-offset #'(0 . 7.5) -1>-. <f'-\tweak extra-offset #'(0 . 1.4) -3 d'-\tweak extra-offset #'(0 . 7.3) -1>-. <f'-\tweak extra-offset #'(0 . 1.6) -2 d'-\tweak extra-offset #'(0 . 7.4) -1>]-. |
        bes'16-\tweak extra-offset #'(0 . -0.6) -3( a' c'' bes' d''-\tweak extra-offset #'(0 . -0.4) -5 c'' bes' a' |
        g'-1 f'-4 es' d' c'-\tweak extra-offset #'(0 . -0.5) -1 bes-\tweak extra-offset #'(0 . -1.2) -2 a bes |
        c'8) r r4 |
        <f'^3 c'^1>8[-. <f'^2 c'^1>-. <f'^3 c'^1>-. <f'^2 c'^\tweak extra-offset #'(0 . 0.4) -1>]-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.87) (alignment-distances . (9.66))) \euterpes-bars "26.23 43.92 56.38 70.34 91.81 113.45" \euterpes-places "9.6 12.6 14.4 16.3 18.1 20 21.8 24.4 | 29.1 31.1 32.9 34.8 36.6 38.5 40.3 42.1 | 45.9 48.6 51.15 53.8 | 58.5 61.15 63.8 66.4 | 73.7 75.5 78.4 80.3 83.2 85.1 88 89.9 | 94.1 96.9 98.8 101.6 104.5 106.4 109.4 111.3" c''16-\tweak extra-offset #'(0 . -1.4) -3( b'!-\tweak extra-offset #'(0 . 0.1) -2 d''-\tweak extra-offset #'(0 . -1.1) -4 c''-\tweak extra-offset #'(0 . 0.3) -1 es''-\tweak extra-offset #'(0 . -0.6) -3 d''-\tweak extra-offset #'(0 . -2.4) -2 c''-\tweak extra-offset #'(0 . -1.2) -1 bes'!-\tweak extra-offset #'(0 . -0.1) -4 |
        a' g' f'-\tweak extra-offset #'(0 . -0.1) -1 es'-\tweak extra-offset #'(0 . -0.1) -3 d' c' bes-\tweak extra-offset #'(0 . -0.4) -2 c'-\tweak extra-offset #'(0 . -1.5) -3 |
        d'8-\tweak extra-offset #'(0 . -0.6) -4) r r4 |
        <f'^\tweak extra-offset #'(0 . -0.1) -3 d'^\tweak extra-offset #'(0 . 0.0) -1>8[-. <f'^\tweak extra-offset #'(0 . 0.0) -2 d'^\tweak extra-offset #'(0 . 0.1) -1>-. <f'^\tweak extra-offset #'(0 . -0.1) -3 d'^\tweak extra-offset #'(0 . -0.1) -1>-. <f'^\tweak extra-offset #'(0 . -0.2) -2 d'^\tweak extra-offset #'(0 . -0.1) -1>]-. |
        e'!16-\tweak extra-offset #'(0 . -0.1) -1( f'-\tweak extra-offset #'(0 . -0.7) -2 fis'-\tweak extra-offset #'(0 . -1.0) -3 g'-\tweak extra-offset #'(0 . -0.8) -1-\tweak extra-offset #'(1.70 . -1.40) _\markup { \fontsize #1.11 \italic "cresc." } gis'-\tweak extra-offset #'(0 . -1.0) -3 a'-\tweak extra-offset #'(0 . -0.8) -1 bes'-\tweak extra-offset #'(-0.8 . -0.5) -3 b'!-\tweak extra-offset #'(0 . -0.6) -1 |
        \ottava #1 \set Staff.ottavation = "8" c''-\tweak extra-offset #'(0 . -0.4) -2 cis''-\tweak extra-offset #'(0 . -0.5) -3 d''-\tweak extra-offset #'(0 . -0.3) -1 dis''-\tweak extra-offset #'(0 . -0.3) -3 e''!-\tweak extra-offset #'(0 . -0.1) -1 f'' fis'' g''-\tweak extra-offset #'(0 . -1.2) -1 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.56) (alignment-distances . (8.60))) \euterpes-bars "30.26 50.53 70.71 93.64 111.81" \euterpes-places "10.1 12.2 14.5 17.6 19.9 22.3 24.6 27.8 | 33 35.3 38.8 41 44.1 47.5 | 53.15 56.4 59.5 61.7 64.1 67.6 | 73.6 76.8 79.1 81.4 83.6 86 88.1 91.4 | 97.06 100.33 103.99 107.7" gis''-3 a''-1 bes'' b''-3 c'''-\tweak extra-offset #'(0 . -1.6) -4 b''-1 c'''-\tweak extra-offset #'(0 . -1.3) -2 cis'''-\tweak extra-offset #'(0 . -0.7) -3) |
        \once \override DynamicLineSpanner.Y-offset = #-3.88 e'''!16-\tweak extra-offset #'(0 . -0.5) -5(-\tweak extra-offset #'(-0.81 . 0) \p-\tweak extra-offset #'(1.75 . 12.38) _\markup { \fontsize #1.00 \italic "dolce" } d''' cis''' d'''-\tweak extra-offset #'(0 . -0.9) -4 bes''!8-\tweak extra-offset #'(0 . -0.4) -2)-\tweak extra-offset #'(0 . 0.6) \staccato g''-. |
        d'''16-\tweak extra-offset #'(0 . -0.4) -5( c'''! b''! c'''-\tweak extra-offset #'(0 . -1.0) -4 a''8-\tweak extra-offset #'(0 . -0.4) -2)-. f''-. |
        c'''16-5( bes''! a'' bes''-4 a'' g'' f''-1 e''!-2 |
        f''8^\tweak extra-offset #'(0.1 . -0.2) -3)-.[ f''-\tweak extra-offset #'(0.1 . 0.0) -2-. f''-1-.] \ottava #0 r |
        } \pageBreak \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.75) (alignment-distances . (10.17))) \euterpes-bars "30.92 50.96 72.03 91.55 113.09" \euterpes-places "12 14.3 16.8 19.2 21.4 23.8 26.2 28.4 | 32.6 36.1 38.4 40.8 43.1 46 48.5 | 53.3 55.8 58.1 60.3 62.5 64.8 67.1 69.4 | 74 76.9 79.1 81.5 83.8 86.9 89.2 | 94 96.2 98.6 101 103.3 105.5 108 110.2" <es''!^\tweak extra-offset #'(0 . -0.4) -5 c''^\tweak extra-offset #'(0 . -0.3) -3>16(-\tweak extra-offset #'(-0.9 . -0.0) \p f' <es'' c''> f' <es'' c''> f' <es'' c''> f' |
        <es'' c''>8) r16 f'-\tweak extra-offset #'(0.1 . -0.5) -3( g'-\tweak extra-offset #'(0.1 . -0.7) -4 f'-\tweak extra-offset #'(0 . -1.3) -3 e'!-2 f'-\tweak extra-offset #'(0 . -0.3) -1) |
        <d''-\tweak extra-offset #'(0 . 0.9) -5 bes'-\tweak extra-offset #'(0.1 . 9.1) -3>16( f' <d'' bes'> f' <d'' bes'> f' <d'' bes'> f' |
        <d'' bes'>8) r16 f'-\tweak extra-offset #'(0.1 . -0.2) -3( g' f' e'!-\tweak extra-offset #'(0.2 . 0.0) -2 f'-\tweak extra-offset #'(0 . -0.3) -1) |
        <c'' a'>16( f' <c'' a'> f' <c'' a'> f' <c'' a'> f' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.31) (alignment-distances . (9.28))) \euterpes-bars "27.28 49.21 69.80 91.94 113.04" \euterpes-places "8.6 11.9 14.3 16.7 19 22 24.5 | 30.2 32.6 34.9 37.2 39.6 42.1 44.5 46.8 | 51.3 54.8 57.1 59.45 62 65 67.2 | 72.1 74.24 76.77 79 81.5 83.8 86.3 89.6 | 94.2 96.4 98.8 101.1 103.6 106 108.3 109.2" <c'' a'>8) r16 f'-\tweak extra-offset #'(0.1 . -0.5) -3( g' f' e'!-\tweak extra-offset #'(0.1 . 0.0) -2 f'-\tweak extra-offset #'(-0.1 . -0.4) -1) |
        <d'' bes'>( f' <d'' bes'> f' <d'' bes'> f' <d'' bes'> f' |
        <d'' bes'>8) r16 f'-\tweak extra-offset #'(0.1 . -0.4) -3(-\tweak extra-offset #'(0.85 . -0.05) _\markup { \fontsize #0.65 \italic "cresc." } g' f'-\tweak extra-offset #'(0 . -1.1) -3 e'!-2 f'-\tweak extra-offset #'(0 . -0.3) -1) |
        bes'16-\tweak extra-offset #'(0 . -1.1) -4( f' g' a' bes' c''-1 d'' es''! |
        \ottava #1 \set Staff.ottavation = "8" f''-\tweak extra-offset #'(-0.2 . 0.0) -1 g'' a'' bes'' c'''-1 d''' es''' f'''^\tweak extra-offset #'(0.1 . -1.1) -4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.59) (alignment-distances . (9.41))) \euterpes-bars "25.82 44.35 61.26 78.53 98.50 111.70" \euterpes-places "8.6 10.45 12.8 14.85 16.9 19.1 21.1 23.3 | 27.4 29.5 31.5 33.6 35.8 37.7 39.85 42.1 | 46.4 48.5 50.7 52.8 54.9 58.2 | 63.2 65.3 67.4 69.4 71.6 75.2 | 81.3 83.7 85.6 87.6 89.7 92 94 96.2 | 100.45 103.36 105.97 109.03" es''' d''' c''' bes''-\tweak extra-offset #'(0 . 0.0) -4 a'' g'' f'' es''-\tweak extra-offset #'(0 . 0.0) -3 |
        \ottava #0 d'' c'' es''-\tweak extra-offset #'(0.1 . -0.4) -3 d'' c''-\tweak extra-offset #'(-0.3 . -1.0) -1 bes'-\tweak extra-offset #'(0 . -1.1) -4 a' g') |
        f'16-1(-\tweak extra-offset #'(-1.0 . 0.2) \f bes'-2 d''-\tweak extra-offset #'(0 . -1.1) -4 f''-5 d''8-3)-. bes'-2-. |
        f'16-1( a'-2 c''-\tweak extra-offset #'(0 . -1.1) -3 es''-\tweak extra-offset #'(0 . -0.4) -4 c''8-2)-. a'-\tweak extra-offset #'(0 . 0.4) -1-. |
        bes'16-\tweak extra-offset #'(0 . -0.8) -3( f' d''-\tweak extra-offset #'(0 . -0.6) -5 f' bes' f' d'' f' |
        bes'8-\tweak extra-offset #'(0.1 . 0.0) -3)-.[ bes'-\tweak extra-offset #'(0.1 . 0.0) -2-. bes'-1-.] r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \key bes \major \repeat volta 2 { \autoBeamOff <f d bes,_4>8[-\tweak extra-offset #'(0 . 0.5) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <f d bes,>]-. |
          <f d bes,>[-\tweak extra-offset #'(0 . 0.4) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <f d bes,>]-. |
          <f d bes,>[-. <f d bes,>-. <f d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <f d bes,>]-. |
          <f es a,_5>[-\tweak extra-offset #'(0 . 0.5) \staccato <f es a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f es a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f es a,>]-. |
          <f es a,>[-\tweak extra-offset #'(0 . 0.5) \staccato <f es a,> <f es a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f es a,>]-. |
          <f es a,>[-. <f es a,>-. <f es a,>-. <f es a,>]-. |
          <f es a,>[-\tweak extra-offset #'(0 . 0.4) \staccato <f es a,>-. <f es a,>-\tweak extra-offset #'(0 . 0.4) \staccato <f es a,>]-\tweak extra-offset #'(0 . 0.4) \staccato |
          <f d bes,_\tweak extra-offset #'(0 . 0.7) -4>[-\tweak extra-offset #'(0 . 0.4) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato <f d bes,>-. <f d bes,>]-\tweak extra-offset #'(0 . 0.5) \staccato |
          <f d bes,>[-\tweak extra-offset #'(0 . 0.4) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <f d bes,>-. <f d bes,>]-. |
          \clef treble <g-\tweak extra-offset #'(-2.3 . -5.1) -1 e c-\tweak extra-offset #'(-2.4 . -6.4) -4 bes,-\tweak extra-offset #'(-2.4 . 1.0) -5>[-. <g e c bes,>-. <g e c bes,>-. <g e c bes,>]-. |
          <g e c bes,>[-. <g e c bes,>-. <g e c bes,> <g e c bes,>]-. |
          <f c a,_\tweak extra-offset #'(0 . -0.4) -5>[-. <f c a,>-. <f c a,>-. <f c a,>]-. |
          <g d bes,_\tweak extra-offset #'(0 . -0.5) -4>[-. <g d bes,>-. <g d bes,>-. <g d bes,>]-. |
          <f c_\tweak extra-offset #'(0 . -0.6) -5 a>[-. <f c a>-. <f c a>-. <f c a>]-. |
          \oneVoice <g e c>[-. <g e c>-\tweak extra-offset #'(0 . -0.5) \staccato <g e c>-\tweak extra-offset #'(0 . -0.4) \staccato <g e c>]-\tweak extra-offset #'(0 . -0.4) \staccato |
          <f a-\tweak extra-offset #'(-1.8 . -4.4) -1>[-. <f a>-. <f a>]-. r |
          } \repeat volta 2 { \clef bass <f c a,_\tweak extra-offset #'(-0.4 . 0.0) -5>[-. <f c a,>-. <f c a,>-. <f c a,>]-. |
          <f c a,>[-\tweak extra-offset #'(0 . 0.6) \staccato <f c a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f c a,>-\tweak extra-offset #'(0 . 0.6) \staccato <f c a,>]-\tweak extra-offset #'(0 . 0.6) \staccato |
          <f d bes,_\tweak extra-offset #'(-0.2 . 0.0) -4>[-\tweak extra-offset #'(0 . 0.6) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.7) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato <f d bes,>]-\tweak extra-offset #'(0 . 0.5) \staccato |
          <f d bes,>[-\tweak extra-offset #'(0 . 0.7) \staccato <f d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato <f d bes,> <f d bes,>]-\tweak extra-offset #'(0 . 0.5) \staccato |
          <f,-\tweak extra-offset #'(-1.5 . 4.0) -5 es-\tweak extra-offset #'(-1.4 . -3.4) -1 c-\tweak extra-offset #'(-1.1 . -3.3) -2>[-. <f, es c>-. <f, es c>-. <f, es c>]-. |
          <f, es c>[-\tweak extra-offset #'(0 . 0.5) \staccato <f, es c>-. <f, es c>-\tweak extra-offset #'(0 . 0.4) \staccato <f, es c>]-. |
          <d-\tweak extra-offset #'(-1.7 . -1.5) -1 bes,-\tweak extra-offset #'(-1.6 . 5.5) -3>[-. <d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <d bes,>]-\tweak extra-offset #'(0 . 0.5) \staccato |
          <d bes,>[-\tweak extra-offset #'(0 . 0.5) \staccato <d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <d bes,>-. <d bes,>]-. |
          <f, d,_\tweak extra-offset #'(-0.4 . -0.4) -5 bes,>[-. <f, d, bes,>-. <f, d, bes,>-. <f, d, bes,>]-. |
          <f, d, bes,>[-\tweak extra-offset #'(0 . 0.4) \staccato <f, d, bes,>-. <f, d, bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <f, d, bes,>]-. |
          <g, es, c>[-\tweak extra-offset #'(0 . 0.5) \staccato <g, es, c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, es, c>-\tweak extra-offset #'(0 . 0.4) \staccato <g, es, c>]-\tweak extra-offset #'(0 . 0.6) \staccato |
          <g, es, c>[-\tweak extra-offset #'(0 . 0.5) \staccato <g, es, c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, es, c>-\tweak extra-offset #'(0 . 0.6) \staccato <g, es, c>]-\tweak extra-offset #'(0 . 0.6) \staccato |
          <f,_5 d bes,>[-. <f, d bes,>-. <f, d bes,>-. <f, d bes,>]-. |
          <f, es c>[-. <f, es c>-. <f, es c>-. <f, es c>]-. |
          <d-\tweak extra-offset #'(-1.7 . -1.8) -1 bes,-\tweak extra-offset #'(-1.6 . 5.5) -3>[-. <d bes,>-. <d bes,>-. <d bes,>]-. |
          <d bes,>[-\tweak extra-offset #'(0 . 0.6) \staccato <d bes,>-. <d bes,>]-\tweak extra-offset #'(0 . 0.6) \staccato r |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
