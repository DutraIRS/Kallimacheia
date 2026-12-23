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


% Page 7 of the scan (book II, plate 17550), lower part: Study No. 37 in five lines and the plate number at the foot.
% The page number and Study No. 36 above it are in their own file.

#(set-global-staff-size 20.3)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 156.0\mm
  bottom-margin = 20\mm
  left-margin = 12.1\mm
  right-margin = 16.6\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  evenFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key bes \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.54)) \euterpes-bars "31.6 49.1 69.7 85.2 104.3"
  bes8_\tweak extra-offset #'(-2.6 . 3.4) \f[\downbow c' d' es'] f'[ g'_1 a' bes'] |
  a'16[_( bes' a' g')] a'8[ bes'] c''2 |
  a'8[ bes' c'' d''] es''[ f'' g'' a''] |
  bes''16[^( c''' bes'' a'')] bes''8[ c'''] d'''2 |
  bes''8[ a'' g'' f''] es''[ d'' c'' bes'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.05)) \euterpes-bars "26.2 50.8 63.1 84.3 104.3"
  c''16[^( d'' c'' b'!)] c''8[ d''^1] es''2 |
  f''16[^( g'' f'' e''!)] f''8[ es''!] d''[^( es'') g' a'] |
  c''2^( bes'8)[ a' g' f'] |
  e'!8[_( f') g' a'] \stemUp bes'16[_( c'' bes' a')] bes'8[ g'] \stemNeutral |
  a'[^( c'') f'' a''] c'''16[^( d''' c''' b''!)] c'''8[ a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.76)) \euterpes-bars "31.0 52.3 77.4 104.2"
  bes''!8[^( a'') g'' f''] e''![^( d'') c'' bes'] |
  a'16[_( bes' a' g')] a'8[ bes'] c''[_( a') g' f'] |
  e'![_( f') g' a'] \stemUp bes'16[_( c'' bes' a')] bes'8[ g'] \stemNeutral |
  \stemUp a'8[_( c'')] \stemNeutral e''!16[^( f'' g'' f'')] e''8[ d'' c'' bes'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.26)) \euterpes-bars "31.4 47.2 67.2 85.5 104.2"
  a'16[_( bes' a' g')] \stemUp a'8[ c''] \stemNeutral a'[_( g') f'_2 e'!] |
  g'2_( f'8)[ es'! d' c'] |
  bes[ c' d' es'] f'[ g'_1 a' bes'] |
  a'16[_( bes' a' g')] a'8[ bes'] c''2 |
  a'8[ bes' c'' d''] es''[ f'' g'' a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.74)) \euterpes-bars "26.2 47.1 66.6 91.3 104.0"
  bes''16[^( c''' bes'' a'')] bes''8[ c'''] d'''2 |
  bes''8[ a'' g'' f''] es''[ d'' c''^2 bes'] |
  c''16[^( d'' c'' b'!)] c''8[ d''^1] es''2 |
  f''16[^( g'' f'' e''!)] f''8[ d''] f''[^( es''!) g' a'] |
  c''2^( bes'4) r \bar "|."
}

\markup \line { \hspace #7.4 \bold \fontsize #0.6 "Nº 37. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

