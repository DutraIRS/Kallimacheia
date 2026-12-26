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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 74, page 41 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.12)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 41
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.5\mm
  paper-height = 292.97\mm
  top-margin = 6.61\mm
  bottom-margin = 3\mm
  left-margin = 11.77\mm
  right-margin = 14.64\mm
  indent = 11.43\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "74.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.69 \once \override Score.MetronomeMark.extra-offset = #'(-0.50 . -0.69) \tempo "Andantino." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.92) (alignment-distances . (12.03))) \euterpes-bars "18.73 27.01 36.25 47.65 61.46 82.07 96.81 105.90" \euterpes-places "11.4 13.5 15.3 17 | 20.7 22.5 24.15 25.81 | 29 30.85 32.5 34.3 | 38 39.7 41.65 43.5 | 49.55 51.15 54.89 56.5 58.1 59.95 | 63.41 64.61 68.31 68.66 73.88 75.42 78.91 79.41 | 83.67 85.5 93.2 93.8 95.09 | 98.69 100.9 103.29 104.7" \grace s8 \afterGrace c'1-\tweak extra-offset #'(0 . -1.2) -2-\tweak extra-offset #'(0 . -1.4) \trill(-\tweak extra-offset #'(-0.8 . -1.0) \p { b16_\( c'\) } |
          d'4-\tweak extra-offset #'(-0.4 . -0.7) -3) r r2 |
          \afterGrace d'1-\tweak extra-offset #'(0 . -0.6) -2-\tweak extra-offset #'(0 . -1.4) \trill( { c'16_\( d'\) } |
          e'4) r r2 |
          g'2-\tweak extra-offset #'(0 . -0.4) -3(-\tweak extra-offset #'(-0.50 . -0.20) _\markup { \fontsize #0.82 \italic "cresc." } \grace { a'32 g' fis' } g'8-1 e''-\tweak extra-offset #'(0 . -1.1) -5 b'-\tweak extra-offset #'(0 . -0.5) -2 c'') |
          d''8-\tweak extra-offset #'(-0.6 . 0.5) -4( c''-3) \grace { b'16^3_\( c''^4 } b'8-\tweak extra-offset #'(0 . 0.5) -2\)( a'-\tweak extra-offset #'(0 . 0.4) -1) \grace { g'16^3_\( a'^4 } g'8-\tweak extra-offset #'(0 . 0.1) -2\)(-\tweak extra-offset #'(-0.6 . -0.2) _\markup { \fontsize #0.6 \italic "dim." } f'-\tweak extra-offset #'(0 . 0.4) -1) \grace { e'16^3_\( f'^4 } e'8-\tweak extra-offset #'(0.2 . 0.1) -2\)( d'-\tweak extra-offset #'(0 . 0.4) -1) |
          c'2-3( \grace { b32^2 c'^3 d' c' b c'^1 } e'4.-3 d'8 |
          c'4) r r2 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.60) (alignment-distances . (10.02))) \euterpes-bars "16.14 27.37 39.11 48.70 67.89 85.69 102.02 113.19" \euterpes-places "8.2 10.35 12.35 14.15 | 19.04 20.76 22.8 25 | 30.5 32.7 34.8 36.95 | 41.4 43.3 45.35 47.35 | 50.9 56.7 57.35 60.55 62.5 64.5 66.5 | 70.3 75.3 76.9 78.7 80.7 82.6 84.4 | 87.95 89.25 91.4 93.05 95.1 96.9 98.6 100.55 | 103.65 105.8 108 109.75" \afterGrace g'1-\tweak extra-offset #'(0 . -1.6) -3-\tweak extra-offset #'(0 . -1.4) \trill(-\tweak extra-offset #'(-0.3 . -0.4) \f { fis'16_\( g'\) } |
          a'4) r r2 |
          \afterGrace b'1-\tweak extra-offset #'(0 . 0.0) -2\trill( { a'16_\( b'\) } |
          c''4) r r2 |
          d''4-\tweak extra-offset #'(-0.4 . -0.2) -3( \grace { e''32_\( d'' cis'' } d''8-1\) e'' g''-\tweak extra-offset #'(0 . 0.4) -4 f'' e'' d''-1) |
          c''!4-\tweak extra-offset #'(0 . 0.4) -3( \grace { d''32_\( c'' b' } c''8-1\) d'' f''-\tweak extra-offset #'(0 . 0.4) -4 e'' d'' c'' |
          b'-\tweak extra-offset #'(-0.5 . 0.4) -2-\tweak extra-offset #'(-0.5 . 0.0) \p f''-\tweak extra-offset #'(0 . -0.9) -5 d''-\tweak extra-offset #'(0 . 0.4) -3 b'-\tweak extra-offset #'(0 . 0.4) -2 g'-\tweak extra-offset #'(0 . 0.5) -1 f'-\tweak extra-offset #'(0 . 0.4) -4 d'-2 b-\tweak extra-offset #'(0 . -1.0) -1 |
          c'4) r r2 |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \mergeDifferentlyHeadedOn \clef bass \repeat volta 2 { \grace s8 \clef treble e4-\tweak extra-offset #'(-0.4 . -0.9) -2( g e g |
          f g f g) |
          f( g f g |
          e g e g) |
          \clef bass g,( c g, c |
          a, d a, d) |
          c( e b, f |
          e_\tweak extra-offset #'(0 . 1.1) -2 g_\tweak extra-offset #'(0 . 2.2) -1 e_\tweak extra-offset #'(0 . 1.3) -2) \oneVoice r \voiceOne |
          } \repeat volta 2 { b,_\tweak extra-offset #'(0 . 1.3) -2( d b, d |
          c d c d) |
          g,!_\tweak extra-offset #'(-0.4 . 1.4) -4( d g, d |
          g, c g, c) |
          a,_\tweak extra-offset #'(0 . 1.5) -3( d a, d |
          \clef treble c-\tweak extra-offset #'(0.15 . 0.21) ^\markup { \fontsize #0.45 \italic "dim." } e c e) |
          d( f d f |
          e^\tweak extra-offset #'(0 . -2.6) -4 g-1 e-\tweak extra-offset #'(0 . -0.4) -2) \oneVoice r \clef bass |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c1-\tweak extra-offset #'(-0.5 . 5.1) -4 |
          b, |
          b, |
          c |
          e, |
          f, |
          g,2 g, |
          c4_\tweak extra-offset #'(0 . -0.5) -4 e_\tweak extra-offset #'(0.4 . 0.9) -3 c_\tweak extra-offset #'(0 . -0.1) -4 s |
          } \repeat volta 2 { g,1_\tweak extra-offset #'(0 . -0.3) -4 |
          fis, |
          f,!_\tweak extra-offset #'(0 . 1.4) -3 |
          e, |
          f,_\tweak extra-offset #'(0 . -0.1) -5 |
          g, |
          g, |
          c4^2 e^\tweak extra-offset #'(0 . -0.8) -3 c^\tweak extra-offset #'(0 . -1.2) -4 s |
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
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 152.5))
    \euterpes-bars "30.1 32.2" \euterpes-places "6.2 8.7 10.4 12.3 13.8 15.4 17 18.6 20 21.5 22.9 24.5 26 27.5 29 | 31.2"
    \time 4/4 c'8[(-\tweak extra-offset #'(-36.8 . -4.3) ^\markup \fontsize #3.5 \line { "+)" "Perform" "trill" "thus:" } d'16 c'] d'[ c' d' c'] d'[ c' d' c'] d'[ c' b c'] | d'4) \bar ""
  }
  \layout { indent = 38\mm ragged-right = ##t \context { \Score \omit BarNumber } }
}
