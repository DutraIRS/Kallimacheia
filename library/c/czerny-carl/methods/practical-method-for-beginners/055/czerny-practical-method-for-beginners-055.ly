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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 55, page 28 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.49)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 28
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.4\mm
  paper-height = 292.84\mm
  top-margin = 7.02\mm
  bottom-margin = 3\mm
  left-margin = 13.19\mm
  right-margin = 13.12\mm
  indent = 13.2\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "55." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #0.29 \once \override Score.MetronomeMark.extra-offset = #'(0.65 . 2.55) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.06) (alignment-distances . (10.30))) \euterpes-bars "13.28 26.29 40.94 53.86 69.36 87.41 104.83" \euterpes-places "11 | 15.2 17.6 18.9 20.9 23.5 24.9 | 28.3 30.8 33.5 35.5 37.4 39.3 | 42.7 45.1 46.4 48.5 51.1 52.4 | 55.8 58.4 61 62.8 65.6 67.7 | 71.3 73 75 76.9 80 81.8 83.7 85.4 | 89.5 91.4 93.3 95.1 97 99 100.7 102.6" \partial 8 \once \override DynamicLineSpanner.Y-offset = #-4.62 d'8-1(-\tweak extra-offset #'(-0.51 . 0) \p |
        g'8.-\tweak extra-offset #'(0 . -0.4) -3[ d'16 b'8.^5 a'16] |
        g'4-3) a'16( g' fis' g' |
        a'8.-4[ d'16 c''8.-\tweak extra-offset #'(0 . -0.5) -5 b'16] |
        a'4-3) b'16( a' gis' a' |
        b' d' e' fis' g'!-1 a' b' c''-1 |
        \ottava #1 \set Staff.ottavation = "8" d'' e'' fis''-4 g''^1 a'' b'' c''' d'''-\tweak extra-offset #'(0 . -0.6) -5 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.65) (alignment-distances . (10.22))) \euterpes-bars "21.86 40.61 56.62 76.44 93.56 112.27" \euterpes-places "8.6 11.6 13.1 15.4 18.4 20 | 24.3 27.1 30.4 37.9 | 43.4 46.5 47.9 50.1 53.3 54.8 | 59.2 63.3 66.5 70 72.3 74.4 | 79.7 83.1 84.8 87.3 90.5 92 | 96.3 99.2 102.5 105.7 107.9 109.9" c'''8.-\tweak extra-offset #'(0 . -0.9) -4[ a''16-2 g''8.-1 fis''16-2] |
        g''4-\tweak extra-offset #'(0 . -0.4) -3) \ottava #0 r8 } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #-3.67 b'-2(-\tweak extra-offset #'(-0.31 . 0) \p |
        a'8.-1[ d''16-2 fis''8.-\tweak extra-offset #'(0 . -1.0) -4 a''16-5] |
        g''4-\tweak extra-offset #'(0 . -0.4) -4) a'16-\tweak extra-offset #'(0 . -0.5) -1( gis'-2 a'-3 gis'-2 |
        a'8.-1[ cis''16-2 e''8.-3 g''!16-\tweak extra-offset #'(0 . -0.8) -5] |
        fis''4-\tweak extra-offset #'(0 . -0.8) -4) d'16-1( cis'-\tweak extra-offset #'(0 . -0.8) -2 d'-\tweak extra-offset #'(0 . -0.7) -3 cis'-\tweak extra-offset #'(0 . -0.6) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.29) (alignment-distances . (10.92))) \euterpes-bars "26.91 41.76 57.87 77.62 93.87 112.39" \euterpes-places "8.55 10.5 12.9 15.3 17.5 19.7 22.8 25 | 29.3 32.7 36 39.1 | 44.1 47.7 50.9 55 | 60.3 63.3 65.7 68.9 71.1 73.3 75.8 | 80.1 83.1 84.3 86.5 89.9 91.6 | 96.4 99.7 103.3 105.7 107.9 110.3" d'-\tweak extra-offset #'(0 . -1.3) -1 e' fis' g'-1 a' b' cis'' d''-\tweak extra-offset #'(0 . -0.5) -5 |
        <d''^4 b'^2>4) <g'^1 b'^3>8-. <g'^4 e'^2>-. |
        <fis'-\tweak extra-offset #'(0 . 1.8) -3 d'-\tweak extra-offset #'(0 . 7.4) -1>[-\tweak extra-offset #'(0 . 0.5) \staccato <fis'-\tweak extra-offset #'(0 . 8.8) -2 a'-\tweak extra-offset #'(0 . 2) -4>-\tweak extra-offset #'(0 . 0.6) \staccato <g'-\tweak extra-offset #'(0 . 1.9) -3 e'-\tweak extra-offset #'(0 . 8.3) -1>-\tweak extra-offset #'(0 . 0.5) \staccato <e'^4 cis'^2>]-. |
        d'-3-. e'16-\tweak extra-offset #'(0 . -0.5) -4( d' cis'-\tweak extra-offset #'(0 . -0.4) -2 d'-1 e' fis' |
        g'8.^\tweak extra-offset #'(0 . -1.4) -4[ d'16 b'8. a'16] |
        g'4-\tweak extra-offset #'(0 . -0.8) -3)-\tweak extra-offset #'(-0.75 . -1.25) _\markup { \fontsize #0.94 \italic "cresc." } a'16( g' fis' g' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.48) (alignment-distances . (10.35))) \euterpes-bars "22.12 40.17 60.19 79.81 99.59 111.02" \euterpes-places "8.4 11.3 12.8 15.6 18.7 20.3 | 24 27.2 30.5 32.8 35.8 38.1 | 42.2 45.2 47.3 49.4 51.7 54 56 58.2 | 62.4 64.6 66.7 68.7 70.8 73 75.2 77.5 | 82.1 84.3 86.5 88.8 91 93.2 95.3 97.5 | 101.8 104.9 108.2" a'8.[ d'16 c''!8. b'16] |
        a'4) b'16-4( a' gis' a' |
        \once \override DynamicLineSpanner.Y-offset = #-4.74 b'-4-\tweak extra-offset #'(-0.5 . 0.2) \f g'!-1 a' b' c''-1 d'' e'' fis'' |
        g'' d''-3 c'' b' e''-\tweak extra-offset #'(0 . -1.1) -5 c''-3 b' a' |
        d''-\tweak extra-offset #'(0 . -1.2) -5 b'-3 a' g' fis'-2 c'' a' fis' |
        g'4-1) r8
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \key g \major \repeat volta 2 { \autoBeamOff r8 |
          <g,-\tweak extra-offset #'(0 . 7.2) -4 b,-\tweak extra-offset #'(0 . 0.6) -2>([ d <g, b,> d] |
          <g, b,>[ d <g, b,> d)] |
          <fis, a,>([ d <fis, a,> d] |
          <fis, a,>[ d <fis, a,> d)] |
          <g,_4 b,>([ d <g, b,> d] |
          <g, b,>[ d <g, b,> d)] |
          <d, a,>([ c <d, a,> c] |
          <g,_4 b,>)[-. d]-\tweak extra-offset #'(0 . 0.6) \staccato <g, b,>-\tweak extra-offset #'(0 . 0.4) \staccato } \repeat volta 2 { r8 |
          <fis,_4 a,>8^([ d <fis, a,> d] |
          <e,-\tweak extra-offset #'(0 . 7) -5 a,-\tweak extra-offset #'(0 . 1.4) -2>[ cis-1 <e, a,> cis)] |
          <e, cis,_\tweak extra-offset #'(0 . -0.5) -4>([ a, <e, cis,> a,] |
          <fis, d,>[ a, <fis, d,> a,)] |
          \voiceOne fis,2_\tweak extra-offset #'(-0.5 . -0.3) -4 |
          g,-\tweak extra-offset #'(0 . 0.6) -5 |
          a,4_4 a,_\tweak extra-offset #'(-0.5 . 0) -5 |
          \oneVoice <fis d> r |
          <g,_4 b,>8([ d <g, b,> d] |
          <g, b,>[ d <g, b,> d)] |
          <fis, a,>([ d <fis, a,> d] |
          <fis, a,>[ d <fis, a,> d)] |
          <g, b,>([ d <g, b,> d] |
          <g, b,>4) <e, c, a,>-- |
          <g, d, b,>-\tweak extra-offset #'(0 . 0.5) \tenuto <d, c a,>-- |
          <g,^3 b,^1>8[-. d,-\tweak extra-offset #'(0 . -0.5) -2]-. g,,-\tweak extra-offset #'(0 . -0.5) -5-.
          }
        }
        \new Voice {
          \repeat volta 2 { \autoBeamOff s8 |
          s2 |
          s |
          s |
          s |
          s |
          s |
          s |
          s4. } \repeat volta 2 { s8 |
          s2 |
          s |
          s |
          s |
          \voiceTwo fis,8[ <d a,>^\tweak extra-offset #'(0 . 0.6) \staccato <d a,>^\tweak extra-offset #'(0 . 0.4) \staccato <d a,>]^\tweak extra-offset #'(0 . 0.5) \staccato |
          g,[ <e b,>^\tweak extra-offset #'(0 . 0.5) \staccato <e b,>^\tweak extra-offset #'(0 . 0.5) \staccato <e b,>]^\tweak extra-offset #'(0 . 0.6) \staccato |
          a,[ <fis d>^\tweak extra-offset #'(0 . 0.5) \staccato a, <g e>]^\tweak extra-offset #'(0 . 0.5) \staccato |
          s2 |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          s4.
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
