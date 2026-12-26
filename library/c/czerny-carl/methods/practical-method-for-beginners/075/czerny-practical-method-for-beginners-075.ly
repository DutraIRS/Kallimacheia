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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 75, page 41 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.09)

\paper {
  oddFooterMarkup = \markup \raise #9.11 \with-dimensions #'(0 . 0) #'(-9.11 . 0) \fill-line { \line { \hspace #0.20 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 41
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.44\mm
  paper-height = 292.89\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 11.59\mm
  right-margin = 14.90\mm
  indent = 11.85\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "75." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 3/4 \clef treble \key es \major \once \override Score.MetronomeMark.font-size = #0.19 \once \override Score.MetronomeMark.extra-offset = #'(0.85 . -0.24) \tempo "Moderato." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.00) (alignment-distances . (10.74))) \euterpes-bars "20.56 34.93 48.46 58.29 72.89 83.92 94.02 107.43" \euterpes-places "13.35 17.1 19.36 | 25.3 28.9 30.5 32.6 | 37.4 41 43.2 46.7 | 50.9 54.7 56.8 | 60.5 64.95 67.62 71 | 74.9 79.3 81.7 | 86.2 89.9 92.3 | 95.8 97.9 99.9 101.7 103.5 105.4" es'2.-\tweak extra-offset #'(-0.4 . -0.7) -3(-\tweak extra-offset #'(-0.7 . -0.5) \p |
          \appoggiatura { d'32 es' f' } es'4..^^\( d'16 c'4-1\)) |
          bes2-\tweak extra-offset #'(-0.7 . -0.7) -2(~ bes8. es'16 |
          g2.) |
          g'2-3( \appoggiatura { as'16 g' } f'8. g'16 |
          as'4-4 c' d') |
          es'2.~ |
          es'8\< g'-\tweak extra-offset #'(0 . -0.6) -1( as' bes' c''-\tweak extra-offset #'(0 . -0.7) -1 d''\! |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.44) (alignment-distances . (10.77))) \euterpes-bars "19.36 33.94 48.83 63.47 77.64 93.18 103.16 113.39" \euterpes-places "11.05 15 17.4 | 21.3 23.3 25.5 27.6 29.8 31.8 | 36.5 40.7 43.25 47.2 | 51.3 55.7 58 61.2 | 65.4 69.5 71.6 73.6 75.5 | 80.5 84.9 86.7 88.9 91.1 | 95.5 98.2 101 | 105.72 108.44 111.12" es''2.-\tweak extra-offset #'(0 . -0.5) -3)-\tweak extra-offset #'(-1.3 . -0.9) \mf |
          d''8-\tweak extra-offset #'(0 . -0.9) -2( es'' f'' es'' d'' c'' |
          bes'2-\tweak extra-offset #'(-0.4 . 0.0) -2~ bes'8. es''16 |
          g'2_>~ g'8.) g'16-\tweak extra-offset #'(0 . -0.4) -2( |
          f'4-\tweak extra-offset #'(-0.5 . 0.0) -1~ f'8 d''-\tweak extra-offset #'(0 . -0.8) -5 bes'-4 d'-\tweak extra-offset #'(0 . -0.4) -1 |
          f'4-\tweak extra-offset #'(0 . 0.4) -3~ f'8 es'-2 c'-\tweak extra-offset #'(0 . -1.2) -1 d'-\tweak extra-offset #'(0 . -0.4) -4 |
          bes2.-\tweak extra-offset #'(0 . -1.3) -2~ |
          bes4) r r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.12) (alignment-distances . (10.95))) \euterpes-bars "19.33 29.41 40.17 50.12 62.90 75.94 86.10 101.29 114.57" \euterpes-places "11.6 15.2 17.5 | 21.46 25.4 27.6 | 31.7 36 38.2 | 41.96 46 48.2 | 52.05 55.9 57.3 59.35 61.2 | 64.85 69.05 72.76 74.2 | 78 81.9 84.3 | 88 89.6 93.65 95.85 97.76 99.8 | 103.09 107.25 110.1 111.9 113.37" << \afterGrace as'!2.^\tweak extra-offset #'(0.7 . -1.0) -3^\tweak extra-offset #'(-0.6 . -2.6) -2-\tweak extra-offset #'(0 . -0.9) \trill(-\tweak extra-offset #'(-0.4 . -0.6) \f { g'16_\( as'\) } s2.-\tweak extra-offset #'(-0.1 . -6.2) ^\markup \fontsize #2 "⏜" >> |
          f''2 as'4) |
          << \afterGrace g'2.^\tweak extra-offset #'(-0.6 . -1.1) -1^\tweak extra-offset #'(0.6 . -2.6) -3-\tweak extra-offset #'(0 . -0.9) \trill( { f'16^2_\( g'^1\) } s2.-\tweak extra-offset #'(-0.1 . -6.2) ^\markup \fontsize #2 "⏜" >> |
          es''2 g'4-\tweak extra-offset #'(0 . -0.9) -1) |
          bes'4.-\tweak extra-offset #'(0 . 0.1) -4( as'8 f' d'-\tweak extra-offset #'(0 . -0.7) -1 |
          es'2-\tweak extra-offset #'(0 . -0.2) -2 \appoggiatura { f'32 es' d' es' } f'8 g' |
          f'2.)_> |
          r8 bes'-\tweak extra-offset #'(0 . 0.1) -4( \appoggiatura { as'16 bes' } as'8-\tweak extra-offset #'(0 . 0.1) -2 g'-\tweak extra-offset #'(0 . 0) -1 as'-\tweak extra-offset #'(0 . 0.1) -3 f'-\tweak extra-offset #'(0 . 0.1) -1) |
          es'2-\tweak extra-offset #'(0.4 . 0.0) -2( \appoggiatura { f'32 es' d' } \tupletDown \once \omit TupletBracket \tuplet 3/2 { es'8-\tweak extra-offset #'(0 . 0.0) -2 f'-\tweak extra-offset #'(0 . 0.0) -1 g'-\tweak extra-offset #'(0 . -1.0) -2 } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.48) (alignment-distances . (11.41))) \euterpes-bars "24.05 35.17 43.41 70.49 102.38 108.25 113.05" \euterpes-places "10.41 11.95 13.5 15.05 16.65 18.25 19.9 21.55 22.85 | 26.01 29.23 31.29 33.65 | 37.09 40.14 42.01 | 45.21 48.38 50.08 53.06 54.66 56.31 58.97 60.63 63.45 65.05 68.02 68.37 | 73.02 76.07 78.87 81.93 83.61 86.52 89.21 92.27 95.02 97.52 100.01 100.36 | 104.22 105.99 107.05 | 109.45 110.08 111.85" \once \omit TupletBracket \tuplet 3/2 { as'-\tweak extra-offset #'(-0.1 . -1.6) -3 g' f' } \once \omit TupletBracket \tuplet 3/2 { es'-\tweak extra-offset #'(0 . -0.7) -3 d' f' } \once \omit TupletBracket \tuplet 3/2 { es' d' c'-\tweak extra-offset #'(0 . -1.0) -1 } |
          bes2-\tweak extra-offset #'(-0.5 . -1.7) -2~ bes8. es'16 |
          g2) r4 |
          es'16^\tweak extra-offset #'(0 . -0.8) -2(-\tweak extra-offset #'(0.5 . -1.6) \pp e'!^\tweak extra-offset #'(0 . -1.8) -1-\tweak extra-offset #'(1 . -0.5) _\markup { \fontsize #-0.3 \italic \bold "delicatamente." } f' fis'-\tweak extra-offset #'(0 . -0.4) -3 g'-\tweak extra-offset #'(0 . -1.9) -1 as' a' bes'!-\tweak extra-offset #'(0 . -1.5) -4 b'!^\tweak extra-offset #'(0 . -1.6) -1 c'' cis'' d''^\tweak extra-offset #'(-0.1 . -1.2) -1 |
          \ottava #1 \set Staff.ottavation = "8" es''!^\tweak extra-offset #'(0 . -0.4) -3 e''!^\tweak extra-offset #'(0 . -0.4) -1 f''! fis'' g''^\tweak extra-offset #'(-0.2 . -0.2) -1 as''! a''! bes''!-4 b''! c'''! cis''' d''' |
          es'''!2.-\tweak extra-offset #'(0 . -0.8) -5) \ottava #0 |
          R |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \key es \major \repeat volta 2 { g,4( bes,)-. bes,-. |
          as,( c) c-. |
          g,( bes,)-. bes,-. |
          g,( bes,-.) bes,-. |
          es,( g,)-. g,-. |
          f,( as,)-. as,-. |
          g,( bes,-.) bes,-. |
          g,( bes,)-. bes,-. |
          g,( bes,)-. bes,-. |
          as,( c) c-\tweak extra-offset #'(0 . 0.4) \staccato |
          g,( bes,)-. bes, |
          g,( bes,)-. bes,-. |
          bes,( d)-. d-. |
          a,( es)-. es |
          d_\tweak extra-offset #'(0.5 . 1.9) -2( f d |
          bes,_\tweak extra-offset #'(0 . 0.0) -4) r r |
          } \repeat volta 2 { bes,,( <f, d,>)-. <f, d,>-. |
          bes,,( <f, d,>)-. <f, d,>-. |
          bes,,( <g, es,>)-. <g, es,>-. |
          bes,,( <g, es,>)-. <g, es,>-. |
          bes,,( <f, as,>)-. <f, as,>-. |
          bes,,( <g, es,>)-. <g, es,>-. |
          bes,,( <f, d,>)-. <f, d,>-. |
          \oneVoice bes,,_._\tweak extra-offset #'(0 . -0.1) -3 r r |
          \voiceOne g,( bes,)-. bes,-. |
          as,( c) c |
          g,( bes,)-. bes,-. |
          g,( bes,)-. bes,-. |
          es,( g,)-. g,-. |
          f,( as,)-. as,-. |
          g,_\tweak extra-offset #'(0 . 0.8) -2( bes, g, |
          es,_4) r r |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { <g,_3 es,_5>2. |
          <as, es,> |
          <g, es,> |
          <g,_\tweak extra-offset #'(0 . 0.5) -2 es,_\tweak extra-offset #'(0 . 0.6) -4> |
          <es,_\tweak extra-offset #'(0.4 . -0.7) -3 bes,,_\tweak extra-offset #'(0.4 . -0.4) -5> |
          <f,_\tweak extra-offset #'(0.7 . -0.3) -2 bes,,_\tweak extra-offset #'(0.7 . 0.0) -5> |
          <g,-\tweak extra-offset #'(0.5 . 1.0) -2 es,-\tweak extra-offset #'(0.4 . 1.0) -3> |
          <g,_\tweak extra-offset #'(0.6 . 0.0) -2 es,_\tweak extra-offset #'(0.6 . 0.0) -4> |
          <g,_\tweak extra-offset #'(0.4 . 0.2) -3 es,_\tweak extra-offset #'(0.4 . 0.3) -5> |
          <es, as,> |
          <g, es,> |
          <g, es,> |
          <bes,_\tweak extra-offset #'(0.4 . 0.7) -2 f,_\tweak extra-offset #'(0 . 0.8) -4> |
          <a,-\tweak extra-offset #'(0.5 . 1.0) -3 f,-\tweak extra-offset #'(0.6 . 1.0) -5> |
          bes,_\tweak extra-offset #'(0.5 . 0.4) -3 |
          bes,4 s2 |
          } \repeat volta 2 { bes,,2._\tweak extra-offset #'(0.4 . -1.5) -4 |
          bes,, |
          bes,, |
          bes,, |
          bes,,_\tweak extra-offset #'(0.8 . -1.1) -5 |
          bes,, |
          bes,,_\tweak extra-offset #'(0.7 . -0.3) -4 |
          s |
          <g,-\tweak extra-offset #'(0.9 . 1.1) -3 es,-\tweak extra-offset #'(0.9 . 1.2) -5> |
          <as, es,> |
          <g, es,> |
          <g,_\tweak extra-offset #'(0.4 . 0.4) -2 es,_\tweak extra-offset #'(0 . 0.7) -4> |
          <es,_\tweak extra-offset #'(0.8 . -0.8) -3 bes,,_\tweak extra-offset #'(0.8 . -0.5) -5> |
          <f,_\tweak extra-offset #'(0 . -1.0) -2 bes,,_\tweak extra-offset #'(0 . -0.9) -5> |
          es,_\tweak extra-offset #'(0 . -0.6) -3 |
          s |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
