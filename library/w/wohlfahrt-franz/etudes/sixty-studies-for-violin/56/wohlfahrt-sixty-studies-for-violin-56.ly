\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (bars) (string?)
   "Euterpes' own: where each bar line of this line stands, in staff spaces from the staff's left end. LilyPond does nothing."
   #t)
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end


% Study No. 56: page 25 of the scan (the page number, twelve lines and the plate number).

#(set-global-staff-size 20.4)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9\mm
  bottom-margin = 4.4\mm
  left-margin = 10.4\mm
  right-margin = 17.0\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #6.3 \with-dimensions #'(0 . 0) #'(-6.3 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  evenFooterMarkup = \markup \raise #6.3 \with-dimensions #'(0 . 0) #'(-6.3 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key bes \major
  \time 3/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.49)) \euterpes-bars "29.2 49.2 72.6 104.0"
  <g_~ g'^~>4_(-\tweak extra-offset #'(-3.2 . 4.6) \mf  <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4_( <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4 <g g'>8 a16(_1\< a') bes16(_1 bes') c'(_1 c'') |
  d'16(_0 d'') es'(_1 es''\!) d'(\> d'') c'(_1 c'') bes(_1 bes') a(_1 a'\!) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.78)) \euterpes-bars "29.4 55.5 86.3 104.0"
  <g_~ g'^~>4_( <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4 <g g'>8 a16(\< a') bes16( bes') c'( c'') |
  d'16( d'') es'( es''\!) d'(\> d'') c'( c'') bes( bes') a( a'\!) |
  <g g'>4 r8 <d' d''>8\downbow <es' es''>8.( <d' d''>16-.) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.57)) \euterpes-bars "26.2 44.4 65.5 87.1 104.0"
  <d' d''>8[( <c'' fis''>)] <c'' fis''>[ <d' d''>] <es' es''>8.( <d' d''>16) |
  <d' d''>8[( <bes' g''>)] <bes' g''>[ <d' d''>] <es' es''>8.( <d' d''>16) |
  <d' d''>8[( <c'' fis''>)] <c'' fis''>[ <d' d''>] <es' es''>8.( <d' d''>16) |
  <d' d''>8[^( <bes' g''>)] <bes' g''>8[ r16 <c'' es''>16^4^2\downbow] <c'' es''>8.\upbow( <bes' d''>16) |
  <bes' d''>4. <a' c''>8^4^2( <g' bes'> <fis' a'>) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.03)) \euterpes-bars "27.2 44.3 64.4 83.3 104.0"
  <g'_~ bes'^~>4^( <g' bes'>8[ r16 <c'' es''>16-.^4^2]) <c'' es''>8.( <bes' d''>16-.) |
  <bes' d''>4. <a' c''>8-\tweak extra-offset #'(-0.3 . -0.7) ^4-\tweak extra-offset #'(-0.3 . -0.7) ^2( <g' bes'> <fis' a'>) |
  <g'_~ bes'^~>4^( <g' bes'>8[ r16 <c'' es''>16-.^4^2]) <c'' es''>8.( <bes' d''>16-.) |
  <bes'_~ d''^~>4^( <bes' d''>8. <c'' es''>16-.) <c'' es''>8.( <bes' d''>16-.) |
  <bes'_~ d''^~>4 <bes' d''>8.^( <a' c''>16-.^4^2) <a' c''>8._( <g' bes'>16-.) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.40)) \euterpes-bars "33.3 55.2 77.8 104.0"
  <fis' a'>8[( <d' d''>)] <d' d''>[ d'] \slashedGrace f'!8 es'8.( d'16) |
  <g_~ g'^~>4_( <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4_( <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4 <g g'>8 a16(\< a') bes16( bes') c'( c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.03)) \euterpes-bars "37.9 56.8 76.9 104.0"
  d'16( d'') es'( es''\!) d'(\> d'') c'( c'') bes( bes') a( a'\!) |
  <g_~ g'^~>4_( <g g'>8. d'16-.) \slashedGrace f'8 es'8.( d'16-.) |
  <g_~ g'^~>4 <g g'>8 a16(\< a') bes16( bes') c'( c'') |
  d'16( d'') es'( es''\!) d'(\> d'') c'( c'') bes( bes') a( a'\!) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.77)) \euterpes-bars "22.4 42.9 63.3 85.6 104.0"
  \set fingeringOrientations = #'(left) <g g'>4 r8 <bes' g''>8^3^4 <bes' g''> <bes' g''> |
  <a' fis''>8.-\tweak extra-offset #'(0 . -0.6) ^2-\tweak extra-offset #'(0 . -0.6) ^3( <d'-0 d''-1>16-.) <d' d''>8 <fis''_3 a''^1>8( <eis''_3 gis''^1> <fis''_3 a''^1> |
  <g''! bes''>8. <g g'>16-.^1) <g g'>8^( <bes'_3 g''_4>) <a' g''> <g' g''> |
  <a' fis''>8.( <d'-0 d''-1>16-.) <d' d''>8 <fis'' a''>8( <eis'' gis''> <fis'' a''> |
  <g''! bes''>8. <g g'>16-.) <g g'>8 <bes' d''>8( <c'' es''> <bes' d''> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.12)) \euterpes-bars "31.5 52.5 76.2 104.0"
  <a' c''>8.^3^1 <f'^1 f''^4>16-.) <f' f''>8-. <a' c''>8^3^1\( <gis' b'!>^3^1 <a' c''>^3^1 |
  <bes'! d''>8.-\tweak extra-offset #'(0.6 . 0) ^4-\tweak extra-offset #'(0.6 . 0) ^2 <bes_1 bes'^4>16-.\) <bes bes'>8-.\noBeam <bes' d''>8^3^1\( <c'' es''> <bes' d''> |
  <a' c''>8.^3^1 <f' f''>16-.\) <f' f''>8-. <a' c''>8^3^1\( <gis' b'!>^3^1 <a' c''>^3^1 |
  <bes'! d''>8.^4^2 <bes bes'>16\) <bes bes'>8\noBeam r8 g16( g'_2) bes(_1 bes') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.86)) \euterpes-bars "41.1 72.7 104.0"
  d'16(_0 d''_2) fis'(_1 fis'') g'(^1 g'') a'(^0 a''^3) bes'( bes'') a'( a'') |
  g'16(^1 g'') d'(^0 d''^3) es'( es'') d'( d'') c'( c'') bes( bes') |
  a16( a') d'( d'') es'( es'') d'( d'') es'( es'') d'( d'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.71)) \euterpes-bars "37.3 45.9 60.8 85.4 104.0"
  es'16(\< es'') d'( d'') es'( es'') d'( d'') es'( es'') d'( d''\!) |
  << { \voiceOne <bes'^~ bes''^~>2. | \stemDown <bes' bes''>4 \stemNeutral \oneVoice r r } \new Voice { \voiceTwo \stemUp <g d'>4-\tweak extra-offset #'(0 . 1.6) \ff s2 | s2. } >> |
  \tuplet 3/2 { <g g'>8-\tweak extra-offset #'(-2 . 2) \p -.( <a g'>-. <bes g'>-.) } << { \voiceOne g'4..( g'16^.) } \new Voice { \voiceTwo bes4 a8.[ g16] } >> \oneVoice |
  <g g'>4 r <c'' es''>8.^4^2-\tweak extra-offset #'(-0.5 . 0.6) \mf ( <bes' d''>16-.) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.76)) \euterpes-bars "22.4 39.9 54.0 70.2 86.1 104.0"
  <bes' d''>4. <a' c''>8^4^2( <g' bes'> <fis' a'>) |
  <g'_~ bes'^~>4^( <g' bes'>8[ r16 <c'' es''>16-.^4^2]) <c'' es''>8.( <bes' d''>16-.) |
  <bes' d''>4. <a' c''>8_4_2( <g' bes'> <d' a'>) |
  <bes_~ g'^~>4_( <bes g'>8. d'16-.) \acciaccatura f'8 es'8.( d'16-.) |
  <g_~ g'^~>4_( <g g'>8. d'16-.) \acciaccatura f'8 es'8.( d'16-.) |
  <g_~ g'^~>4 <g g'>8 a16(\< a') bes16( bes') c'( c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.93)) \euterpes-bars "41.7 56.8 81.1 104.0"
  d'16( d'') es'( es''\!) d'(\> d'') c'( c'') bes( bes') a( a') |
  <g g'>4\! r r |
  \stemDown <g d' bes' bes''>8\downbow-\tweak extra-offset #'(-2.5 . 4) \ff r <d' c'' a''>8\downbow r <d' c'' fis''>8\downbow r |
  \stemNeutral <g d' bes' g''>8\downbow r16 <g g'>16\upbow <g g'>8\downbow r r4 \bar "|."
}

\markup \fill-line { \null \line { \bold \fontsize #0.2 "25" } } % printed page number
\noPageBreak
\euterpes-space "0.12"
\markup \line { \hspace #7 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -3.1) \bold \fontsize #0.2 "Nº56. Andante." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

