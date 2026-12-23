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


% Study No. 53: the lower part of page 22 of the scan (the heading, five lines and the plate number). No. 52, above it
% on the same page, is in its own file.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 14.6\mm
  right-margin = 11.3\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key bes \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.58)) \euterpes-bars "29.0 42.5 62.4 74.0 88.7 104.1"
  <bes d'>2_\tweak extra-offset #'(0 . 1.6) \p_( <c' ees'>4 <cis' e'!>) |
  <d' f'>2._( g'4) |
  <f' a'>4^( <g' bes'> <a' c''> <bes' d''>^3^1) |
  <c'' ees''>1 |
  <c'' ees''>2.^( <b'! d''>4) |
  <c'' ees''>2.^( <bes'! d''>4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.24)) \euterpes-bars "26.1 39.6 58.0 70.6 90.9 104.0"
  \stemUp <a' c''>4^4^2_( <g' bes'> <f' a'>^4^2 <ees' g'>) \stemNeutral |
  <d' f'>2.^4^2_( <c' ees'>4) |
  <bes d'>2_( <c' ees'>4 <cis' e'!>) |
  <d' f'>2._( g'4) |
  <f' a'>4^( <g' bes'> <a' c''>^3^1 <bes' d''>) |
  <a' c''>1 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.65)) \euterpes-bars "18.2 29.0 45.0 59.8 73.2 82.9 104.1"
  << {
  <a' c''>2.^( f''4^4) |
  <f'' a''>2.^3^1^( d'''4) |
  << { \voiceOne d'''4^4^( c''') bes''^2^( e''^0) } \new Voice { \voiceTwo e''!2_2 g''4_4 bes'_1 } >> \oneVoice |
  <a'_~ f''^~>2 <a' f''>8 f''^( a'' d''') |
  << { \voiceOne c'''2^( d'''4 c''') } \new Voice { \voiceTwo ees''!1_2 } >> \oneVoice |
  } \new Voice { s2.\< s4 | s1 | s2\! s4\> s4 | s2 s8\! s8\< s4 | s1\!\mf | } >>
  <d'' bes''>2.^( <d'_0 f''^3>4) |
  <c'' ees''>8^4^2^( <b'! d''> <c'' ees''> <b' d''> <c'' ees''>4\> <bes'! d''>)\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.09)) \euterpes-bars "18.5 32.9 43.6 66.1 88.9 103.9"
  << {
  <a' c''>2.^3^1^( f''4^4) |
  << { \voiceOne a''2^1^( d'''4 c''') } \new Voice { \voiceTwo ees''1_2 } >> \oneVoice |
  } \new Voice { s2.\< s4 | s1\! | } >>
  <d'' bes''>2.^( <d' f''>4) |
  <c'' ees''>8^( <b'! d''>\< <c'' ees''> <b' d''> <c'' ees''> <b' d''> <c'' ees''> <b' d''>)\! |
  <c'' ees''>8^( <bes'! d''>\> <a' c''>^4^2 <g' bes'> <f' a'>_4_2 <ees' g'> <d' f'>^2_4 <c' ees'>)\! |
  <bes d'>2_(\< <c' ees'>4 <cis' e'!>)\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.68)) \euterpes-bars "17.0 33.6 43.4 62.0 81.6 88.7 103.8"
  <d' f'>2._\markup \translate #'(0 . 2.4) \italic "cre -"_( <f' d''>4) |
  <f' b'!>8_\markup \translate #'(-0.5 . 1.6) \italic "- scen -" r <ees' c''>4\downbow^( << { \voiceOne ees''^1^2 g''4) } \new Voice { \voiceTwo g'2 } >> \oneVoice |
  <ees'' c'''>1_\markup \translate #'(-0.5 . 1.2) \italic "- do" |
  << { \voiceOne d'''4^>^( bes'') } \new Voice { \voiceTwo d''2 } >> \oneVoice \set fingeringOrientations = #'(left) <d'-0 f''-3>8 r r \stemUp <bes' d''>\upbow \stemNeutral |
  << { \voiceOne g''4^>^( f'') } \new Voice { \voiceTwo a'2 } >> \oneVoice <g' ees''>8 r r <ees'_1 a'^0>\upbow |
  <ees' c''>1^(_\( |
  <d' bes'>4)\) r r2 \bar "|."
}

\euterpes-space "31.6"
\markup \column { \vspace #26 \line { \hspace #7 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -6.7) \bold \fontsize #0.2 "Nº53. Andante." } }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

\euterpes-space "-5.4"
\markup \line { \hspace #0 \bold \fontsize #-2.8 "17550" }