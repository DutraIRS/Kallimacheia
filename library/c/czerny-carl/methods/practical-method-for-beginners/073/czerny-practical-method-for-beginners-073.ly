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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 73, page 40 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.95)

\paper {
  oddFooterMarkup = \markup \raise #10.15 \with-dimensions #'(0 . 0) #'(-10.15 . 0) \fill-line { \line { \hspace #-0.45 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 40
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.51\mm
  paper-height = 292.99\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 12.61\mm
  right-margin = 13.80\mm
  indent = 12.44\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "73." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.69 \once \override Score.MetronomeMark.extra-offset = #'(0.20 . 1.10) \tempo "Andantino." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.72) (alignment-distances . (11.00))) \euterpes-bars "16.01 35.90 52.00 70.47 87.08 108.13" \euterpes-places "13.3 | 18.5 21 23.6 29 31.6 34 | 38 40.7 43 45.4 48.1 50.4 | 55.8 58.4 60.9 63.7 66.1 68.6 | 72.7 75.3 77.6 80 82.35 84.6 | 90 92.85 95 96.9 99.35 102.05 103.9 105.8" \partial 8 a8-\tweak extra-offset #'(0 . -0.6) -2-.-\tweak extra-offset #'(-0.2 . -0.6) \p |
        a4.^\tweak extra-offset #'(0 . -0.9) -1(-\tweak extra-offset #'(-0.26 . 0.00) _\markup { \fontsize #1.50 \italic "legato." } \grace { b32^4_\( a^3 gis^2 a^1 } d'4-2\) fis'8) |
        a'4( g'8 e'4) g'8-. |
        \grace { fis'16^3_\( g'^4 } fis'8-\tweak extra-offset #'(0 . -0.6) -2\)( e'-1 fis'-\tweak extra-offset #'(0 . -1.3) -3 g'-\tweak extra-offset #'(0 . -0.8) -5 b^\tweak extra-offset #'(0 . -2.4) -1 e'-\tweak extra-offset #'(0 . -0.8) -4) |
        d'4.( cis'8[) r e'-2-.] |
        e'8.-\tweak extra-offset #'(-0.4 . -0.8) -1( fis'16-\tweak extra-offset #'(0 . -0.9) -3 e'8-\tweak extra-offset #'(0 . -0.9) -2) e'8.-\tweak extra-offset #'(0 . -0.9) -1( fis'16-\tweak extra-offset #'(0 . -1.0) -3 e'8-\tweak extra-offset #'(0 . -0.8) -2) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.76) (alignment-distances . (11.06))) \euterpes-bars "28.79 49.98 74.76 97.79 115.26" \euterpes-places "11.15 13.85 16.51 22 24.7 27.3 | 32.2 36.5 39.1 41.7 45.6 47.8 | 52.54 56.14 58.66 61.39 63.58 71.37 | 77.3 81.25 83.8 89 91.6 93.4 95.6 | 100.1 102.8 105 107.8 110.2 112.9" cis''4.-\tweak extra-offset #'(0 . -0.4) -3(-\tweak extra-offset #'(-0.5 . 10.8) _\markup { \fontsize #1 \italic "cresc." } \grace { d''32^4_\( cis''^3 b'^1 cis''^2 } e''8-\tweak extra-offset #'(0 . 0.5) -4\) d''-3 b'-\tweak extra-offset #'(0 . -0.4) -1) |
        \slashedGrace b'8^4_\( a'-\tweak extra-offset #'(0 . -0.4) -3\)( gis'-2 a'-1 cis''4-\tweak extra-offset #'(0 . -0.5) -3 b'8 |
        a'4.) r4 } \repeat volta 2 { a'8-3-.-\tweak extra-offset #'(-0.2 . -0.7) \p |
        a'4-4( e'8-1 \slashedGrace fis'8^3_\( g'8.-\tweak extra-offset #'(0 . -0.4) -4\) fis'16 e'8) |
        fis'4-\tweak extra-offset #'(0 . -1.4) -3( a'8 d'4) d'8-\tweak extra-offset #'(0 . -0.5) -4-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.44) (alignment-distances . (11.72))) \euterpes-bars "30.52 45.63 64.10 80.07 99.86 113.75" \euterpes-places "12.1 14.3 15.8 17.7 22.7 25.1 26.7 28.7 | 32.4 34.9 37.1 39.4 41.75 43.95 | 47.6 50.4 52.6 57.78 60 62.1 | 65.9 68.5 70.7 73 75.7 78 | 82.6 84.85 86.84 92.9 95.8 98 | 101.81 104.44 106.97 109.3 111.53" \grace { cis'32^3^(_\( d'^4 } cis'8.-\tweak extra-offset #'(0 . -1.0) -2\) b16-\tweak extra-offset #'(0 . -1.0) -1 cis'8) \grace { d'32^1^(_\( e'^4 } d'8.-3\) cis'16-\tweak extra-offset #'(0 . -0.4) -2 d'8-\tweak extra-offset #'(0 . -0.4) -3) |
        <fis'^\tweak extra-offset #'(-0.4 . 0.0) -4 d'^\tweak extra-offset #'(-0.4 . 0.0) -1>4.( <e'^3 cis'^2>8) r r |
        fis'4.-2(-\tweak extra-offset #'(-0.20 . -0.61) _\markup { \fontsize #1.00 \italic "cresc." } \grace { g'32_\( fis' e' fis' } a'4-\tweak extra-offset #'(-0.2 . -0.1) -3\) d''8) |
        cis''-4-. b'-. a'-. g'-1-. fis'-3-. e'-. |
        d'4.-\tweak extra-offset #'(0 . -0.8) -1(-\tweak extra-offset #'(-0.6 . 0.2) \p \grace { e'32^4_\( d'^3 cis'^2 d'^1 } fis'4-\tweak extra-offset #'(0 . -0.4) -3\) e'8 |
        d'4.) r4
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \mergeDifferentlyHeadedOn \clef bass \key d \major \repeat volta 2 { r8 |
          \voiceOne d,-\tweak extra-offset #'(-0.4 . -1.6) -4 fis, a, d, fis, a, |
          cis, e, a, cis, e, a, |
          d, fis, a, g, b, e |
          a,_\tweak extra-offset #'(0 . 1.5) -4 d fis a, cis e |
          b,_3 d e b, d e |
          a,-\tweak extra-offset #'(0 . -2.2) -4 cis e d,-\tweak extra-offset #'(0 . -1.8) -5 fis, b, |
          e,-\tweak extra-offset #'(-0.4 . -2.3) -5 a, cis e, gis, d |
          a,-\tweak extra-offset #'(-0.4 . -2.0) -4 cis e a,^\tweak extra-offset #'(0.3 . 2.6) -3 \oneVoice r } \repeat volta 2 { r \voiceOne |
          cis,-\tweak extra-offset #'(0 . -2.1) -5 g,! a, cis, g, a, |
          d,-\tweak extra-offset #'(0 . -1.5) -4 fis, a, d, fis, a, |
          e, g, a, d, fis, a, |
          \oneVoice a,,( a,-1 a,-\tweak extra-offset #'(0 . -0.9) -2 a,-\tweak extra-offset #'(0 . -1.1) -1 g,-\tweak extra-offset #'(0 . -1.4) -2 e,-\tweak extra-offset #'(0 . -1.0) -4) |
          \voiceOne d,-\tweak extra-offset #'(-0.4 . -2.0) -5 fis, a, d, fis, a, |
          g,-\tweak extra-offset #'(0 . -3.1) -4 b, e g,-\tweak extra-offset #'(-0.4 . -3.2) -5 b, e |
          a,-\tweak extra-offset #'(-0.4 . -3.2) -4 d fis a,-\tweak extra-offset #'(0 . -3.6) -5 cis g |
          fis_\tweak extra-offset #'(0 . 0.5) -2 \oneVoice a,-\tweak extra-offset #'(0 . -0.4) -1([ fis,] d,) r
          }
        }
        \new Voice {
          \repeat volta 2 { s8 |
          \voiceTwo d,4. d, |
          cis, cis, |
          d, g,_\tweak extra-offset #'(0 . -0.6) -5 |
          a, a, |
          gis,_\tweak extra-offset #'(0.4 . -1.2) -5 gis, |
          a, d, |
          e, e, |
          a, a,8 s } \repeat volta 2 { s |
          cis,4. cis, |
          d, d, |
          e,_3 d,_4 |
          s2. |
          d,4. d, |
          g, g, |
          a, a, |
          d8_\tweak extra-offset #'(0 . -1.0) -3 s2
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.9) } }
  \midi { }
}
