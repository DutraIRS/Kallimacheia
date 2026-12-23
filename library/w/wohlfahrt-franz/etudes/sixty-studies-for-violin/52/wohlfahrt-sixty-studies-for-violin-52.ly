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


% Study No. 52: the upper seven lines of page 22 of the scan, with the page number. No. 53 begins below on the same
% page and is in its own file. The two small notes that close each trill stand before the bar line: the trilled note
% is shortened by an eighth and a space of an eighth follows the small notes.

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
  \key c \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.45)) \euterpes-bars "18.3 41.0 52.8 74.2 85.9 104.0"
  c''1*15/16\downbow^\trill_( \grace { b'16 c'') } s16 |
  d''8-. r8 \grace { d''16_( e'' } d''8)^( b') g'2 |
  g''1*15/16^\trill_( \grace { fis''16 g'') } s16 |
  a''8-. r \grace { g''16_( a'' } g''8)^( e''^0) c'''2^3 |
  b''1*15/16^\trill_( \grace { a''16 b'') } s16 |
  d'''4^\( c''' \grace { b''16_( c''' } b''4) a''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.61)) \euterpes-bars "23.3 42.4 53.3 73.0 84.4 104.0"
  g''4^4^( f'') \grace { f''16 g'' } f''4^( e'') |
  d''4^( f''8. b'16^1) b'2*7/8^\trill_( \grace { a'16 b') } s16 |
  c''1*15/16^\trill_( \grace { b'16 c'') } s16 |
  d''8^( e''^4 d'' b' g'2) |
  g''1*15/16^\trill_( \grace { fis''16 g'') } s16 |
  a''8^( g'' e'' c'' g'2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.01)) \euterpes-bars "14.5 36.9 60.7 76.0 86.0 104.0"
  f'1*15/16^\trill_( \grace { e'16 f') } s16 |
  a'8_4^( g' e' g' c''4. e''8^4)\< |
  d''8^( e'' fis'' g'') b''4.->\!^( a''8) |
  g''4.\>^( b'8)\! b'2*7/8^\trill_( \grace { a'16 b') } s16 |
  c''1*15/16^\trill_( \grace { b'16 c'') } s16 |
  b'8^( d''^1 g'' b'' d'''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.52)) \euterpes-bars "13.2 29.2 39.5 62.3 83.4 104.0"
  b''1*15/16^\trill_( \grace { a''16 b'') } s16 |
  c'''8^( a'' e''^0 c'' a'2) |
  fis'1*15/16_2^\trill_( \grace { e'16 fis') } s16 |
  g'8^( b' d'' g'' b'' a'' g'' fis'') |
  a''8^( g'' f''! e'' g'' f'' e'' d'') |
  c''8_( b' a' g' fis' g' a' b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.21)) \euterpes-bars "15.0 34.9 44.2 62.1 72.0 87.8 104.0"
  c''1*15/16^\trill_( \grace { b'16 c'') } s16 |
  d''8-. r8 \grace { d''16_( e'' } d''8)^( b') g'2 |
  g''1*15/16^\trill_( \grace { fis''16 g'') } s16 |
  a''8-. r \grace { g''16_( a'' } g''8)^( e''^0) c'''2^3 |
  b''1*15/16^\trill_( \grace { a''16 b'') } s16 |
  d'''4^( c''' \grace { b''16 c''' } b''4 a'') |
  g''4^4^( f'') \grace { f''16_( g'' } f''4)^( e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.22)) \euterpes-bars "20.9 30.7 47.6 58.1 76.2 91.3 104.0"
  d''4^( f''8. b'16^1) b'2*7/8^\trill_( \grace { a'16 b') } s16 |
  c''1*15/16^\trill_( \grace { b'16 c'') } s16 |
  d''8^( e''^4 d'' b' g'2) |
  g''1*15/16^\trill_( \grace { fis''16 g'') } s16 |
  a''8^( g'' a''16^1 b'' c''' d''' e'''2^0) |
  e'''4^0^( c'''^3) \grace { b''16_( c''' } b''4)^( a'') |
  g''4^4 \grace { f''16_( g'' } f''2->)^( b'4^1) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.68)) \euterpes-bars "13.9 30.4 49.2 68.7 86.2 104.0"
  d''1*15/16^\trill_( \grace { c''16 d'') } s16 |
  c''4^( g' e' g') |
  e''4^4^( c'') \grace { g'16_( a' } g'4)_( e') |
  g'4\( \grace { f'16_( g' } f'4)\) a'4.^4_( b8) |
  b2*7/8^\trill_( \grace { a16 b) } s16 b4_( d'8._4 c'16) |
  c'4 r4 r2 \bar "|."
}

\markup \line { \bold \fontsize #0.1 "22" } % printed page number
\noPageBreak
\euterpes-space "-0.7"
\markup \line { \hspace #3.5 \bold \fontsize #0.2 "Nº52. Andante." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

