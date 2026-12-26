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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 80, page 44 of the print, 7 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.89)

\paper {
  oddFooterMarkup = \markup \raise #10.02 \with-dimensions #'(0 . 0) #'(-10.02 . 0) \fill-line { \line { \hspace #0.70 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 44
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.46\mm
  paper-height = 292.92\mm
  top-margin = 7.20\mm
  bottom-margin = 3\mm
  left-margin = 17.94\mm
  right-margin = 8.97\mm
  indent = 11.6\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "80.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \time 2/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.46 \once \override Score.MetronomeMark.extra-offset = #'(-0.55 . 2.45) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.68) (alignment-distances . (10.73))) \euterpes-bars "11.27 23.03 35.27 47.15 58.85 70.96 82.11 108.31" \euterpes-places "8.95 | 13.55 15.87 19.2 21.36 | 25.15 27.2 31.16 33.46 | 37.25 39.65 43.45 45.11 | 49.31 51.5 55.15 57.11 | 60.75 63.28 67.06 69.1 | 72.8 75.64 78 80.1 | 84.25 86.11 87.96 88.81 92.1 92.67 94.62 96.88 100.35 102.54 103.27 105.22" \partial 8 \autoBeamOff \once \override DynamicLineSpanner.Y-offset = #-3.59 c'8\rest-\tweak extra-offset #'(-0.0 . 0.0) \p |
          \oneVoice r8 g8-\tweak extra-offset #'(0 . -0.4) -1( e'4-\tweak extra-offset #'(0 . -0.4) -5 |
          << { s8-\tweak extra-offset #'(0 . -3) ^\markup \fontsize #-1 "•" } { s8-\tweak extra-offset #'(-1.2 . -4) ^\markup \fontsize #-2 "+)" } >> g8-\tweak extra-offset #'(0.1 . -1.2) -1 c'4-\tweak extra-offset #'(0 . -1.9) -3 |
          s8-\tweak extra-offset #'(0 . -4.1) ^\markup \fontsize #-1 "•" g8 b4-\tweak extra-offset #'(-0.1 . -2.3) -2 |
          s8-\tweak extra-offset #'(0 . -4.1) ^\markup \fontsize #-1 "•" g8 d'4-\tweak extra-offset #'(0.1 . -1.3) -4 |
          s8-\tweak extra-offset #'(0 . -3) ^\markup \fontsize #-1 "•" g8 f'4 |
          s8-\tweak extra-offset #'(0 . -2.1) ^\markup \fontsize #-1 "•" d'8-\tweak extra-offset #'(0.1 . -0.3) -4[ c'-\tweak extra-offset #'(0 . -1.2) -3 b-\tweak extra-offset #'(0.2 . -1.1) -2]) |
          \once \omit TupletBracket \tuplet 3/2 { c'16-\tweak extra-offset #'(0 . -1.1) -3([ d' c' } \once \omit TupletBracket \tuplet 3/2 { b-\tweak extra-offset #'(0 . -1.9) -2 c'^\tweak extra-offset #'(0 . -1.8) -1 d'] } \once \omit TupletBracket \tuplet 3/2 { e'-\tweak extra-offset #'(0.3 . -1.4) -3[ f' e' } \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -1.6) -2 e'-\tweak extra-offset #'(0 . -1.4) -1 f'] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.74) (alignment-distances . (10.89))) \euterpes-bars "18.49 47.56 64.22 96.62 115.45" \euterpes-places "6.9 10.3 13.5 16.3 | 21 23.2 25.5 27.7 29.85 33.2 35.8 37.8 39.6 41.9 44.15 46.3 | 50.4 53.6 56.9 60.3 62.3 | 66.3 68.7 70.8 73.3 76.9 79.45 81.9 84.2 86.4 89 91.25 94.9 | 99 102.2 105.5 108.4 110.7 113.05" g'8-\tweak extra-offset #'(0.2 . -0.1) -3)[ g'-\tweak extra-offset #'(0 . -0.4) -4-. g'-\tweak extra-offset #'(0 . -0.4) -3-. g'-\tweak extra-offset #'(0 . -0.3) -2-.] |
          \once \omit TupletBracket \tuplet 3/2 { fis'16-\tweak extra-offset #'(0 . -0.8) -3([ g' fis' } \once \omit TupletBracket \tuplet 3/2 { e' d'-\tweak extra-offset #'(-0.1 . -0.4) -1 cis'-\tweak extra-offset #'(0 . -1.3) -2] } \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -0.4) -1[-\tweak extra-offset #'(-0.51 . 0.41) _\markup { \fontsize #1.00 \italic "cresc." } e' fis' } \once \omit TupletBracket \tuplet 3/2 { g'-1 a' b'] } |
          c''!4.-\tweak extra-offset #'(-0.5 . 0.0) -4) d''16[( c''] |
          \once \omit TupletBracket \tuplet 3/2 { b'-3[ c'' b' } \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(-0.1 . 0.0) -1 fis'-\tweak extra-offset #'(0 . 0.2) -2 g'-\tweak extra-offset #'(-0.4 . -0.2) -1] } \once \omit TupletBracket \tuplet 3/2 { a'[ b' c''-\tweak extra-offset #'(-0.1 . 0.3) -1 } \once \omit TupletBracket \tuplet 3/2 { d'' e'' fis''] } |
          g''4.)-\tweak extra-offset #'(-0.8 . -0.9) \sf \once \omit TupletBracket \tuplet 3/2 { g''16[( d'' b'] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.18) (alignment-distances . (10.88))) \euterpes-bars "28.68 51.77 72.52 92.73 103.92 115.33" \euterpes-places "6.9 10.1 13.4 16.65 19.15 22.1 24.1 27.48 | 31.7 35.2 38.4 40.4 42.9 46.1 48.3 50.4 | 54.6 57.3 59.4 61.4 63.5 67.1 69.3 71.2 | 74.73 77.85 80.72 87.67 89.41 91.25 | 95.44 97.5 100.3 102 | 105.9 108 111.37 113.57" e''8-.)-\tweak extra-offset #'(-0.4 . -0.5) \f \once \omit TupletBracket \tuplet 3/2 { e''16-\tweak extra-offset #'(0.2 . 0.0) -3([ dis'' fis''] } e''8-3-.) \once \omit TupletBracket \tuplet 3/2 { c''16-\tweak extra-offset #'(0 . -0.5) -3([ b' d''!] } |
          c''8-.) \once \omit TupletBracket \tuplet 3/2 { a'16-\tweak extra-offset #'(0 . -0.2) -3([ gis' b'] } a'8-.) \once \omit TupletBracket \tuplet 3/2 { fis'16-2([ d'' fis'] } |
          g'!8-\tweak extra-offset #'(-0.5 . -1.2) -1-.) \once \omit TupletBracket \tuplet 3/2 { g'16-\tweak extra-offset #'(-0.2 . -0.2) -3([ d' b'] } g'8-.) \once \omit TupletBracket \tuplet 3/2 { g'16([ d' b'] } |
          g'8-.) r r } \repeat volta 2 { r-\tweak extra-offset #'(-0.5 . -0.8) \f |
          r8 <g d b,>8^. <g d b,>4 |
          << { s8-\tweak extra-offset #'(0 . -5.2) ^\markup \fontsize #-1 "•" } { s8-\tweak extra-offset #'(0 . -6.2) ^\markup \fontsize #-1 "•" } { s8-\tweak extra-offset #'(0 . -7.2) ^\markup \fontsize #-1 "•" } >> <g-\tweak extra-offset #'(-0.4 . -0.5) -4 f-\tweak extra-offset #'(0 . -0.5) -3 d-\tweak extra-offset #'(0 . 5.9) -1>8^. <g f d>4 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.11) (alignment-distances . (10.83))) \euterpes-bars "26.89 45.08 58.02 72.73 95.88 115.45" \euterpes-places "7.15 10.9 13.1 15.2 17.91 21 23 25.4 | 28.95 32.15 34.6 36.7 39.2 41.15 43.4 | 47.75 51.05 54.1 56.01 | 60.3 64.2 68.5 70.3 | 75.1 79.2 81.25 83.6 86.4 89.8 91.75 94.2 | 98.3 102 104.2 106.6 109 111.65 113.65" <g e c>8 \once \omit TupletBracket \tuplet 3/2 { c'16-\tweak extra-offset #'(-0.2 . -0.4) -3([-\tweak extra-offset #'(-0.4 . -1.1) \p g e'] } c'8-.) \once \omit TupletBracket \tuplet 3/2 { c'16([ g e'] } |
          c'8-.) r-\tweak extra-offset #'(-0.7 . -1.5) \f r4 |
          r8 <c' g e>8_. <c' g e>4 |
          << { s8-\tweak extra-offset #'(0 . -5.2) ^\markup \fontsize #-1 "•" } { s8-\tweak extra-offset #'(0 . -6.2) ^\markup \fontsize #-1 "•" } { s8-\tweak extra-offset #'(0 . -7.2) ^\markup \fontsize #-1 "•" } >> <c'^\tweak extra-offset #'(-0.4 . -0.2) -4 bes^3 g^\tweak extra-offset #'(-0.4 . 0.0) -1>8 <c' bes g>4 |
          <c' a f>8_. \once \omit TupletBracket \tuplet 3/2 { f'16-\tweak extra-offset #'(-0.1 . 0.2) -3([-\tweak extra-offset #'(-0.1 . -1.3) \p c' a'] } f'8-.) \once \omit TupletBracket \tuplet 3/2 { f'16([ c' a'] } |
          f'8-.) a'16-5([ g'] f'[ e' d'-\tweak extra-offset #'(0 . -1.4) -1 c'-\tweak extra-offset #'(0.1 . -1.8) -4] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.95) (alignment-distances . (10.87))) \euterpes-bars "32.33 60.93 87.93 115.25" \euterpes-places "7.5 11.26 14 16.65 20.65 23.2 25.8 29.4 | 35.5 39.2 41.8 45.15 48.7 51.1 53.9 58 | 63.3 67 69.25 72.1 75.9 78.3 82.1 85.6 | 90.5 94.3 96.8 99.6 102 104.6 108.1 112.4" \once \omit TupletBracket \tuplet 3/2 { b!16-\tweak extra-offset #'(-0.1 . -2.1) -3[ ais-\tweak extra-offset #'(-0.2 . -3.8) -2 b-\tweak extra-offset #'(-0.3 . -1.5) -1 } \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(-0.1 . -0.7) -3 cis'-\tweak extra-offset #'(-0.1 . -1.4) -2 d'-\tweak extra-offset #'(-0.2 . -0.5) -1] } g'8-\tweak extra-offset #'(-0.2 . 0.4) -5-.) r |
          \once \omit TupletBracket \tuplet 3/2 { d'16-\tweak extra-offset #'(0 . -0.7) -3([ cis'-\tweak extra-offset #'(0.1 . -1.4) -2 d'-\tweak extra-offset #'(0 . -0.5) -1 } \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(-0.1 . -0.2) -3 fis'-\tweak extra-offset #'(-0.1 . -0.2) -2 g'-\tweak extra-offset #'(-0.1 . 0.0) -1] } b'8-\tweak extra-offset #'(-0.1 . 0.7) -4-.)-\tweak extra-offset #'(1.38 . -0.92) _\markup { \fontsize #1.17 \italic "cresc." } r |
          \once \omit TupletBracket \tuplet 3/2 { e'16-\tweak extra-offset #'(0.1 . -0.7) -3([ dis' e' } \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(0.1 . 0.0) -3 fis' g'-\tweak extra-offset #'(-0.2 . 0.0) -1] } c''8-5) r |
          \once \omit TupletBracket \tuplet 3/2 { a'16-\tweak extra-offset #'(0.1 . -0.4) -3([ gis' a' } \once \omit TupletBracket \tuplet 3/2 { c''-\tweak extra-offset #'(0.1 . 0.3) -3 b' c''-\tweak extra-offset #'(0.1 . 0.4) -1] } f''8-\tweak extra-offset #'(0.1 . 0.5) -5) r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.95) (alignment-distances . (10.69))) \euterpes-bars "39.81 73.65 99.20 113.82" \euterpes-places "7.7 11.4 14 16.8 19.7 22.2 24.9 27.6 30.1 32.8 35.4 38.1 | 42.7 45.1 47.7 50.5 53.4 55.7 58.6 61.3 63.7 66.7 68.95 71.6 | 76.3 80 82.8 85.15 88 92 94.7 97 | 101.92 105.95 109.73" \once \omit TupletBracket \tuplet 3/2 { e''16-\tweak extra-offset #'(0 . -1.6) -3([-\tweak extra-offset #'(-0.9 . -0.4) \f g''-\tweak extra-offset #'(0.2 . -0.7) -5 f'' } \once \omit TupletBracket \tuplet 3/2 { e'' d'' c''-\tweak extra-offset #'(-0.1 . 0.0) -1] } \once \omit TupletBracket \tuplet 3/2 { e''-\tweak extra-offset #'(-0.1 . -1.3) -5[ d'' c'' } \once \omit TupletBracket \tuplet 3/2 { b' a'-\tweak extra-offset #'(-0.3 . 0.0) -1 g'-\tweak extra-offset #'(-0.1 . -0.4) -2] } |
          \once \omit TupletBracket \tuplet 3/2 { c''-\tweak extra-offset #'(-0.3 . -1.1) -5[ b' a' } \once \omit TupletBracket \tuplet 3/2 { g' f'-1 e'-3] } \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(0 . -1.5) -5[ f' e' } \once \omit TupletBracket \tuplet 3/2 { d' c'^\tweak extra-offset #'(0 . -2.3) -1 b-\tweak extra-offset #'(0 . -2.1) -2] } |
          c'8-\tweak extra-offset #'(-0.1 . -0.3) -3-.) \once \omit TupletBracket \tuplet 3/2 { c'16([ g e'] } c'8-.) \once \omit TupletBracket \tuplet 3/2 { c'16([ g e'] } |
          c'8-.) r r
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \repeat volta 2 { g,8-\tweak extra-offset #'(0 . -1.4) -5( |
          c4.-\tweak extra-offset #'(1.1 . -0.8) -\tweak extra-offset #'(-0.7 . -0.9) -\tweak extra-offset #'(0 . -0.5) -2 g,8 |
          e4._\tweak extra-offset #'(0 . 2.9) -1 g,8 |
          d4._\tweak extra-offset #'(0.9 . 1.9) -\tweak extra-offset #'(-0.7 . -0.9) -\tweak extra-offset #'(0.3 . -7.4) -2 g,8 |
          b,4._\tweak extra-offset #'(0.2 . 1.8) -3 g,8 |
          d4._\tweak extra-offset #'(0.4 . 2.8) -2 g,8 |
          f4. g,8 |
          <e c>4) r |
          R2 |
          \voiceOne a,2_\tweak extra-offset #'(-0.1 . 0) -4 |
          fis,_\tweak extra-offset #'(-0.4 . -0.6) -5 |
          g,_\tweak extra-offset #'(0 . -0.4) -4 |
          b,, |
          \oneVoice <a, e, c,>8 r <a, e, c,> r |
          <c a, fis, d,>8 r <c a, fis, d,> r |
          <b,^\tweak extra-offset #'(-1.7 . -1.2) -1 g,_\tweak extra-offset #'(-1.5 . 3.9) -2> r <b, g,> r |
          <b, g,> r r } \repeat volta 2 { \tupletDown \once \omit TupletBracket \tuplet 3/2 { g,,16([ b,, d,] } |
          f,!4.-1 d,8 |
          b,,4._3 g,,8_\tweak extra-offset #'(0.2 . 0.0) -5 |
          \stemUp c,_\tweak extra-offset #'(0 . 0.4) -2) \stemNeutral r <g, e, c,_4> r |
          <g, e, c,> \stemDown c,16-\tweak extra-offset #'(0.1 . -2.4) -5([ d,] \stemNeutral e,[ f, g,-\tweak extra-offset #'(0 . -1.5) -1 a,-\tweak extra-offset #'(0 . -1.4) -3] |
          bes,!4.-\tweak extra-offset #'(0.1 . -1.4) -2 g,8-\tweak extra-offset #'(-0.2 . 0.0) -1 |
          e,4.-\tweak extra-offset #'(0 . -0.5) -3 c,8-\tweak extra-offset #'(-0.1 . -0.4) -5 |
          f,8-\tweak extra-offset #'(0.3 . -0.3) -2) r <c a, f,_\tweak extra-offset #'(-0.1 . 0.3) -4> r |
          <c a, f,> r r4 |
          \voiceOne g,2^\tweak extra-offset #'(-0.3 . 0.3) -4 |
          f,! |
          e,^\tweak extra-offset #'(0 . -0.3) -5 |
          f,^\tweak extra-offset #'(0.1 . 0.4) -4 |
          \oneVoice <e c g,_\tweak extra-offset #'(-0.4 . -0.5) -5>8 r <e c g,> r |
          <e c g,> r <f d g,> r |
          <e c> r <e c> r |
          <e c> r r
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
          s |
          \voiceTwo a,8[ <d c>^. <d c>^. <d c>^.] |
          fis, <d a,>^. <d a,>^. <d a,>^. |
          g, <d b,>^. <d b,>^. <d b,>^. |
          b,, <g, d,>^. <g, d,>^. <g, d,>^. |
          s2 |
          s |
          s |
          s4. } \repeat volta 2 { s8 |
          s2 |
          s |
          s |
          s |
          s |
          s |
          s |
          s |
          g,8[ <d b,>^. <d b,>^. <d b,>^.] |
          f, <d b, g,>^. <d b, g,>^. <d b, g,>^. |
          e, <c g,>^. <c g,>^. <c g,>^. |
          f, <c a,>^. <c a,>^. <c a,>^. |
          s2 |
          s2 |
          s2 |
          s4.
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}

% the note at the foot of the page
\score {
  \new Staff \with { \magnifyStaff #5/7 \omit TimeSignature } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.4))
    \euterpes-bars "16.3 31.4 40.1" \euterpes-places "4.2 7 11.7 | 19.1 22.9 27.1 | 34.2 37.6"
    \time 2/4 \partial 2 r8-\tweak extra-offset #'(-91.2 . -4.4) ^\markup \fontsize #3.5 \line { "+)" "Earlier" "way" "of" "using" "the" "dot;" "we" "should" "now" "write" "thus:" } g \stemDown e'4~ | e'8[ g] c'4~ | c'8[ g]-\tweak extra-offset #'(4.8 . -6.3) ^\markup \fontsize #1.6 "etc:" \bar ""
  }
  \layout { indent = 104.5\mm ragged-right = ##t \context { \Score \omit BarNumber } }
}
