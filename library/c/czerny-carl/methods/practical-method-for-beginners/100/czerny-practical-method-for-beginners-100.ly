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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 100, page 56 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.6)

\paper {
  oddFooterMarkup = \markup \raise #8.44 \with-dimensions #'(0 . 0) #'(-8.44 . 0) \fill-line { \line { \hspace #0.10 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 56
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.56\mm
  paper-height = 293.05\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 15.42\mm
  right-margin = 9.31\mm
  indent = 16.68\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #81.7
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "100." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key des \major \once \override Score.MetronomeMark.font-size = #0.83 \once \override Score.MetronomeMark.extra-offset = #'(1.13 . 1.62) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.31) (alignment-distances . (9.98))) \euterpes-bars "36.64 48.86 71.08 81.97 103.13" \euterpes-places "16.6 18.6 20.9 23.6 25.8 28.1 30.4 32.5 34.5 | 38.5 43 46.05 | 50.9 53 55.1 57.6 60 61.9 64.3 66.5 68.9 | 72.8 76.5 79.5 | 83.7 86 88 90 92.1 94.2 96.5 98.6 100.9" \tupletDown \once \omit TupletBracket \tuplet 3/2 { des8^\tweak extra-offset #'(-0.4 . -0.2) -1_2-\tweak extra-offset #'(-0.8 . -0.7) \p[ f^2_1 as^3_\tweak extra-offset #'(0 . 0.9) -2] } \once \omit TupletBracket \tuplet 3/2 { des'^\tweak extra-offset #'(0 . -0.5) -4^\tweak extra-offset #'(0 . -0.6) -1[ f'^1^2 as'^2^3] } \once \omit TupletBracket \tuplet 3/2 { des''^4^5[ as'^\tweak extra-offset #'(0 . -0.6) -2^\tweak extra-offset #'(0 . -0.6) -2 f'^1^1] } |
        f''2-5( des''4-3) |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des8^1_2^([ f^\tweak extra-offset #'(0 . -1.0) -2_1 as^\tweak extra-offset #'(0 . -1.2) -3_\tweak extra-offset #'(0 . 0.7) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'^\tweak extra-offset #'(0 . -0.4) -1_4[ f'^2_\tweak extra-offset #'(-0.5 . 0.0) -1 as'^3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''^\tweak extra-offset #'(0 . -0.5) -5_\tweak extra-offset #'(0 . 0.8) -4[ as'^\tweak extra-offset #'(0 . -1.0) -2_\tweak extra-offset #'(0 . 0.5) -2 f'^1_\tweak extra-offset #'(-0.5 . 0.0) -1)] } |
        f''2-\tweak extra-offset #'(0 . -0.5) -5( des''4-3) |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { ges''8-\tweak extra-offset #'(0 . -0.6) -2([ as'' bes''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as''-\tweak extra-offset #'(0 . -0.8) -3[ ges'' f''-\tweak extra-offset #'(0 . -1.4) -1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { es''-\tweak extra-offset #'(0 . -1.6) -3[ des'' c''] } |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.80) (alignment-distances . (9.99))) \euterpes-bars "29.51 48.17 59.13 82.20 92.82 112.72" \euterpes-places "13.03 14.81 16.67 18.67 20.43 22.14 24.34 26.14 28.05 | 31.45 33.4 35.2 37.4 39.1 40.9 42.8 44.5 46.5 | 50.1 54.1 56.84 | 64 65.7 67.5 71.4 73.2 75 76.9 78.7 80.7 | 84.25 87.3 90.2 | 94.7 96.6 98.55 102.1 104 105.7 107.7 109.5 111.2" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes'-\tweak extra-offset #'(-0.4 . -1.2) -4[ as' ges'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-\tweak extra-offset #'(-0.3 . -0.2) -1[ es'-\tweak extra-offset #'(-0.1 . -0.3) -3 des'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'[ as' c'] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'-\tweak extra-offset #'(0 . -0.5) -2[ f'-1 as'-2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''-\tweak extra-offset #'(0 . -0.6) -4[ as'-2 f'-1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \stemDown des'-\tweak extra-offset #'(0 . -0.5) -4[ as-\tweak extra-offset #'(0 . -2.2) -2 f-\tweak extra-offset #'(0 . -3.6) -1] \stemNeutral } |
        des4) r r |
        } \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as,8^\tweak extra-offset #'(-0.4 . -2.1) -1_\tweak extra-offset #'(0 . -0.4) -2-\tweak extra-offset #'(-1.3 . 2.1) \f^([ c^\tweak extra-offset #'(0 . -1.6) -2_1 es^\tweak extra-offset #'(0 . -1.2) -3_2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as^\tweak extra-offset #'(0 . -3.5) -4^\tweak extra-offset #'(0 . -3.5) -1[ c'^\tweak extra-offset #'(0 . -2.6) -1^\tweak extra-offset #'(0 . -2.9) -2 es'^\tweak extra-offset #'(0 . -0.4) -2^\tweak extra-offset #'(0 . -0.7) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as'^\tweak extra-offset #'(0 . -0.4) -4^\tweak extra-offset #'(0 . -0.6) -5[ es'^\tweak extra-offset #'(0 . -0.4) -2^\tweak extra-offset #'(0 . -1.1) -3 c'^\tweak extra-offset #'(0 . -1.2) -1^\tweak extra-offset #'(0 . -2.0) -2] } |
        as4^\tweak extra-offset #'(-0.4 . -0.5) -1_.) <as c' es' ges'>-. <as c' es' ges'>-. |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des8^\tweak extra-offset #'(0 . -0.5) -1_\tweak extra-offset #'(0 . -0.4) -2^([ f^\tweak extra-offset #'(0 . -1.2) -2_1 as^\tweak extra-offset #'(0 . -1.2) -3_\tweak extra-offset #'(0 . 0.8) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'^\tweak extra-offset #'(0 . -0.6) -4^\tweak extra-offset #'(0 . -1.7) -1[ f'^1^\tweak extra-offset #'(0 . -1.3) -2 as'^2^\tweak extra-offset #'(0 . -0.6) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''^\tweak extra-offset #'(0 . -0.6) -4^\tweak extra-offset #'(0 . -0.9) -5[ as'^2^\tweak extra-offset #'(0 . -0.9) -3 f'^1^\tweak extra-offset #'(0 . -0.4) -2] } |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.97) (alignment-distances . (10.24))) \euterpes-bars "23.34 45.78 67.95 90.62 111.49" \euterpes-places "13.3 16.85 20.3 | 25.75 27.85 30.2 32.3 34.65 36.9 39.05 41.35 43.7 | 47.7 50.15 52.3 54.5 56.75 58.75 61.25 63.6 65.8 | 70.25 72.5 74.65 77.1 79.1 81.4 83.85 86 88.3 | 92.37 94.58 95.58 96.87 99.28 101.52 102.32 103.62 105.78 109.12" des'4^\tweak extra-offset #'(0 . -0.6) -2^\tweak extra-offset #'(-0.4 . -0.7) -1_.) <des'-\tweak extra-offset #'(0 . 7.9) -1 f'-\tweak extra-offset #'(0 . 0.6) -2 as'-\tweak extra-offset #'(0 . 0.4) -4>_. <des' f' as'>_.^( |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes'8-\tweak extra-offset #'(0 . -1.5) -5-\tweak extra-offset #'(-0.1 . -1.4) \p[ des'-\tweak extra-offset #'(0 . -0.4) -1 ges'-\tweak extra-offset #'(0 . -0.4) -2] } \ottava #1 \set Staff.ottavation = "8" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes'-\tweak extra-offset #'(0 . -1.5) -4[ des''-\tweak extra-offset #'(0 . -0.5) -1 ges''-\tweak extra-offset #'(0 . -0.4) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes''-4[ ges''-2 des''] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'''-5[ bes''-4 ges''-2] } \ottava #0 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''-1[ bes'-4 ges'-2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'-1[ ges'-2 bes'-4] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as'-2-\tweak extra-offset #'(-0.5 . -0.3) \f[ bes'-3 c''-1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''-2[ es''-\tweak extra-offset #'(0 . -1.4) -3 f''-\tweak extra-offset #'(0 . -0.8) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { ges''-5[ es''-\tweak extra-offset #'(0 . -1.3) -3 c''-1] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des''-\tweak extra-offset #'(0 . -1.3) -4-\tweak extra-offset #'(-1.0 . 0.6) \ff[ as'-\tweak extra-offset #'(0.4 . 0.0) -2 f'-\tweak extra-offset #'(-0.2 . 0.0) -1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'_\tweak extra-offset #'(0 . 1.5) -4[ as_\tweak extra-offset #'(0 . 0.7) -2 f_\tweak extra-offset #'(0 . 0.0) -1] } des8_\tweak extra-offset #'(0.1 . -0.3) -2) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \key des \major \repeat volta 2 { \mergeDifferentlyHeadedOn \mergeDifferentlyDottedOn des,4 <f, as,>4-. <f, as,>4-. |
          des,4 <f, as,>4-. <f, as,>4-. |
          des,4 <f, as,>4-. <f, as,>4-. |
          des,4 <f, as,>4-. <f, as,>4-. |
          as,,4 <c, es, ges,>4-. <c, es, ges,>4-. |
          as,,4 <c, es, ges,>4-. <c, es, ges,>4-. |
          des,4^\tweak extra-offset #'(0 . -0.6) -4 <f, as,>4-. <f, as,>4-. |
          des,4 <f, as,>4-. <f, as,>4-. |
          } \oneVoice \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as,,8^\tweak extra-offset #'(0 . -1.2) -5_3^([ c,_\tweak extra-offset #'(0 . 0.8) -1 es,_\tweak extra-offset #'(0 . 1.7) -4] } \clef treble \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as,^\tweak extra-offset #'(0 . -2.2) -1_\tweak extra-offset #'(0 . -0.4) -2[ c_\tweak extra-offset #'(0 . -0.4) -1 es_\tweak extra-offset #'(0 . -0.4) -4] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { as^\tweak extra-offset #'(0 . -0.7) -1_\tweak extra-offset #'(0 . 0.7) -2[ es^\tweak extra-offset #'(0 . -0.7) -2_\tweak extra-offset #'(0 . -0.4) -4 c^\tweak extra-offset #'(0 . -0.8) -3_\tweak extra-offset #'(0 . -0.5) -1] } |
          as,2.^\tweak extra-offset #'(0 . -2.4) -5_\tweak extra-offset #'(0 . -0.6) -3) |
          \clef bass \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des,8^\tweak extra-offset #'(0 . -1.4) -3_5^([ f,^\tweak extra-offset #'(0 . -1.0) -1_3 as,^\tweak extra-offset #'(0 . -0.8) -4_2] } \clef treble \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des_2_1[ f_1_3 as_\tweak extra-offset #'(0 . 0.5) -4_\tweak extra-offset #'(0 . 0.5) -2] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { des'_\tweak extra-offset #'(0 . 1.8) -2_\tweak extra-offset #'(0 . 2.0) -1[ as_\tweak extra-offset #'(0 . 0.5) -4_\tweak extra-offset #'(0 . 0.5) -2 f_1_3] } |
          des2._\tweak extra-offset #'(0 . -0.5) -3_\tweak extra-offset #'(0 . -0.4) -5) |
          \clef bass \voiceOne ges,4 <bes, des>-. <bes, des>-. |
          ges,4 <bes, des>-. <bes, des>-. |
          as,4 <des f>-. <es ges>-. |
          \oneVoice <des-\tweak extra-offset #'(0 . 0.5) -3 f-\tweak extra-offset #'(0 . -7.1) -1>8 r <des, des,,>_. r r4 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { des,2._\tweak extra-offset #'(0.4 . -0.8) -4 |
          des, |
          des, |
          des, |
          as,, |
          as,, |
          des, |
          des, |
          } \repeat volta 2 { s |
          s |
          s |
          s |
          ges,2._\tweak extra-offset #'(-1.1 . 0.0) -4 |
          ges,2. |
          as,2_\tweak extra-offset #'(-1.3 . 0.0) -5 as,4 |
          s2. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
