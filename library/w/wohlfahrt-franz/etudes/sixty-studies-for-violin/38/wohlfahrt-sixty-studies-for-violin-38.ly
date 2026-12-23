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


% Page 8 of the scan (book II, plate 17550): the page number, Study No. 38 in twelve lines and the plate number.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 7\mm
  bottom-margin = 18\mm
  left-margin = 16.1\mm
  right-margin = 9.3\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key bes \major
  \time 2/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.76)) \euterpes-bars "30.2 48.8 67.6 86.6 105.1"
  bes'16[( d''^1 f'' bes''] d'''[)-. a''( c''' bes'')] |
  a''16[-.^1 a''( bes'' a'')] g''[-.^2 g''( a'' g'')] |
  f''16[-.^1 f''( g'' f'')] es''[-.^2 es''( f'' es'')] |
  d''16[-.^1 d''( es'' d'')] c''[-.^2 c''( d'' c'')] |
  bes'16[( d''^1 f'' bes''] d'''[)-. a''( c''' bes'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.68)) \euterpes-bars "27.2 47.5 65.3 85.5 105.0"
  a''16[-.^1 a''( bes'' a'')] g''[-.^2 g''( a'' g'')] |
  f''16[-. f''( g'' f'')] e''![ d'' c'' bes'] |
  \stemUp a'16[ bes' c'' bes'] a'[ g' f' es'!] \stemNeutral |
  d'16[ f' bes' d''] f'[ bes' d'' f''] |
  bes'16[ d'' f'' bes''] d''[^1 f'' bes'' d'''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.43)) \euterpes-bars "26.4 45.0 65.7 85.3 105.1"
  es''16[^2 g'' bes'' es'''^4] bes'[^1 es'' g'' bes''] |
  g'16[ bes' es'' g''] es'[ g' bes' es''] |
  e'!16[ g' c'' e''!_4] g'[ c'' e''^0 g''] |
  c''16[ e''!^0 g'' c'''^4] bes'[ e''^0 g'' bes''] |
  a'16[^0 c'' f'' a''] g''[ f'' e''! d''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.29)) \euterpes-bars "27.1 46.3 65.3 84.0 104.8"
  c''16[ bes' a' g'] f'[ d' c' bes] |
  a16[ c' f' a'_4] c'[ f' a'_0 c''] |
  f'16[ a'^0 c'' f''] a'[^0 c'' f'' a''] |
  d''16[^1 g'' bes'' c'''] d'''[ c''' bes'' a''] |
  g''16[^2 f'' e''! d''] c''[ bes' a' g'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.07)) \euterpes-bars "26.3 46.3 65.0 83.5 105.0"
  f'16[ c' f' a'] c''[ a' c'' f''] |
  a''16[ f'' bes'' a''] g''[ e''! a'' g''] |
  f''16[ a'' f'' d''] c''[ f'' c'' bes'] |
  a'16[ c'' a' g'] f'[ a'_4 f' es'] |
  d'16[_0 fis'!_2 a' d''] fis'[ a'^0 d'' fis''!] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.02)) \euterpes-bars "27.4 45.5 65.0 85.3 104.7"
  a'16[ d'' fis''! a''] d''[^1 fis'' a'' d'''] |
  bes''16[ d''' bes'' a''] g''[^2 bes'' g'' d''] |
  bes'16[ d'' bes' a'] g'[ f' e'! d'] |
  c'16[ e'! g' c''] e'[ g' c'' e''!_4] |
  g'16[ c'' e''!^0 g''] bes'[ e''^0 g'' bes''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.84)) \euterpes-bars "27.3 46.7 66.3 85.6 104.7"
  a''16[ c'''^4 a'' g''] f''[ a'' f'' c''] |
  a'16[ c'' a' g'] f'[ a' c'' f''^3] |
  es''16[-.^2 es''( f'' es'')] d''[-. d''( es'' d'')] |
  c''16[_2 bes' a' g'] f'[ a' c'' f''^3] |
  es''16[-.^2 es''( f'' es'')] d''[-. d''( es'' d'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.92)) \euterpes-bars "27.2 46.8 66.4 85.8 104.6"
  c''16[_2 bes' a' g'] f'[ f'( g' f')] |
  es'16[-. es'( f' es')] d'[-. d'( es' d')] |
  c'16[-. c'( d'_4 c')] bes[ d' f' bes'] |
  g'16[ c'' es'' g''] a''[ g'' f'' es''] |
  d''16[ f'' es'' d''] c''[ es'' d'' c''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.46)) \euterpes-bars "27.4 46.6 65.7 85.4 104.5"
  bes'16[( d''^1 f'' bes''] d'''[)-. a''( c''' bes'')] |
  a''16[-.^1 a''( bes'' a'')] g''[-.^2 g''( a'' g'')] |
  f''16[-.^1 f''( g'' f'')] es''[-.^2 es''( f'' es'')] |
  d''16[-.^1 d''( es'' d'')] c''[-.^2 c''( d'' c'')] |
  bes'16[( d''^1 f'' bes''] d'''[)-. a''( c''' bes'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.84)) \euterpes-bars "27.4 46.8 66.2 85.4 104.5"
  a''16[-. a''( bes'' a'')] g''[-.^2 g''( a'' g'')] |
  f''16[-. f''( g'' f'')] es''[-.^2 es''( f'' es'')] |
  d''16[-.^1 d''( es'' d'')] c''[-.^2 c''( d'' c'')] |
  bes'16[ d'' f'' bes''] d'[ f' bes' d''] |
  f'16[ bes' d'' f''] a'[ c'' es'' a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.75)) \euterpes-bars "27.3 46.8 66.1 85.3 104.3"
  bes'16[ d'' f'' bes''] d'[ f' bes' d''] |
  f'16[ bes' d'' f''] a'[ c'' es'' a''] |
  bes'16[ d'' g'' f''] e''![ f'' g'' a''] |
  bes''16[ f'' d'' bes'] a'[ f' g' a'] |
  bes'16[ d'' g'' f''] e''![ f'' g'' a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.89)) \euterpes-bars "31.2 39.8 45.3 56.5 62.2 74.8 85.1 92.4 104.2"
  bes''16[ f'' d'' bes'] a'[ f' es' c'] |
  bes4 r |
  R2^\markup { \bold \large "1" } |
  <f'_2 es''^4 f''^1>4\downbow r |
  R2^\markup { \bold \large "1" } |
  \stemUp <bes f' d'' bes''>4\downbow r8. bes16\upbow \stemNeutral |
  bes4\downbow bes\upbow |
  bes2\downbow~ |
  bes4 r \bar "|."
}

\markup \line { \hspace #-0.9 \bold \fontsize #0.2 "8" } % printed page number
\euterpes-space "-2.48"
\markup \line { \hspace #6.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -0.3) \bold \fontsize #0.6 "Nº 38. Moderato." }
\euterpes-space "1"

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

