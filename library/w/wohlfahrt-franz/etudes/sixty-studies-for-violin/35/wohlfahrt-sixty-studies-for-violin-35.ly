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


% Page 6 of the scan (book II, plate 17550): the page number, Study No. 35 in twelve lines and the plate number. Only
% the pickup and the first bar number their triplets.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 8\mm
  bottom-margin = 18.5\mm
  left-margin = 19.4\mm
  right-margin = 7.7\mm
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
  \time 3/4
  \partial 4
  \omit TupletBracket
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.66)) \euterpes-bars "14.9 29.5 37.6 52.4 61.6 76.3 86.2 104.1"
  \once \override TupletBracket.direction = #UP \tuplet 3/2 { g8_\tweak extra-offset #'(-2.4 . 3.6) \f\downbow_( a b } |
  c'4)-. \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { c'8_( d'^4 c' } \once \override TupletBracket.direction = #DOWN \tuplet 3/2 { b c' d'^4 } \override TupletNumber.stencil = ##f |
  c'4)-. g4-. c'4-._1 |
  e'4-._3 \tuplet 3/2 { e'8_( f' e' } \tuplet 3/2 { d' e' f' } |
  e'4)-. g'4-. c''4-. |
  a'4-. \tuplet 3/2 { c'8_( d' e' } \tuplet 3/2 { f' e' d' } |
  c'4)-. f'4-. a'4-. |
  g'4-. \tuplet 3/2 { e''8^( f'' e'' } \tuplet 3/2 { d'' e'' f'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.60)) \euterpes-bars "13.7 28.1 36.8 51.7 60.9 76.4 87.0 104.2"
  e''4)-. g''4-. c'''4-. |
  b''4-. \tuplet 3/2 { g'8_( a' b' } \stemUp \tuplet 3/2 { c'' b' a' } \stemNeutral |
  g'4)-. g''4-. f''4-. |
  e''4-. \tuplet 3/2 { c'8_( d' e' } \tuplet 3/2 { f' e' d' } |
  c'4)-. b'4-. c''4-. |
  a'4-. \tuplet 3/2 { d'8_0_( e' fis' } \tuplet 3/2 { g' fis' e' } |
  d'4)-. d''4-. c''4-. |
  b'4-. \tuplet 3/2 { b'8^( g'' f'' } \tuplet 3/2 { d'' b' g' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.50)) \euterpes-bars "19.4 33.4 42.4 56.7 65.9 80.1 88.9 104.2"
  f'4)-. \tuplet 3/2 { f'8_( d' b } \tuplet 3/2 { g a b } |
  c'4)-. \tuplet 3/2 { c'8_( d'_4 c' } \tuplet 3/2 { b c' d' } |
  c'4)-. g4-. c'4-._1 |
  e'4-._3 \tuplet 3/2 { e'8_( f' e' } \tuplet 3/2 { d' e' f' } |
  e'4)-. g'4-. c''4-. |
  a'4-. \tuplet 3/2 { c'8_( d' e' } \tuplet 3/2 { f' e' d' } |
  c'4)-. f'4-. a'4-. |
  g'4-. \tuplet 3/2 { e''8^( f'' e'' } \tuplet 3/2 { d'' e'' f'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.75)) \euterpes-bars "13.3 28.6 37.6 52.9 62.0 76.5 86.4 104.3"
  e''4) g''4-. c'''4-. |
  a''4-. \tuplet 3/2 { d'8_2_( cis' d' } \tuplet 3/2 { e' d' cis' } |
  d'4)-. fis'4-. a'4-. |
  b'4-. \tuplet 3/2 { d'8_0_( e' fis' } \tuplet 3/2 { g' fis' e' } |
  d'4)-. d''4-. b''4-. |
  a''4-. \tuplet 3/2 { c''8^( d'' c'' } \tuplet 3/2 { b' c'' b' } |
  c''4)-. b''4-. a''4-. |
  g''4-. \tuplet 3/2 { g'8_( fis' g' } \tuplet 3/2 { a'_4 g' fis' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.25)) \euterpes-bars "13.6 30.1 39.7 55.9 64.6 80.1 88.3 104.1"
  g'4)-. b4-. e'4-. |
  d'4-._0 \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. fis''4-. a''4-. |
  b''4-. \tuplet 3/2 { g'8_( fis' a'_4 } \tuplet 3/2 { g' fis' a' } |
  g'4)-. b4-. e'4-. |
  d'4-. \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. a4-. e'4-. |
  d'4-. \tuplet 3/2 { b'8^( a' c'' } \tuplet 3/2 { b' a' c'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.92)) \euterpes-bars "12.8 27.2 35.5 50.2 58.8 75.5 85.7 104.2"
  b'4)-. d''4-. g''4-. |
  b''4-. \tuplet 3/2 { f''8^( e'' g'' } \tuplet 3/2 { f'' e'' g'' } |
  f''4)-. a''4-. g''4-. |
  e''4-. \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. e'4-. a'4-._4 |
  fis'4-. \tuplet 3/2 { d''8^( cis'' e''^4 } \tuplet 3/2 { d'' cis'' e'' } |
  d''4)-. e'4-. fis'4-. |
  g'4-. \tuplet 3/2 { g'8_( fis' a'_4 } \tuplet 3/2 { g' fis' a' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.77)) \euterpes-bars "13.7 31.6 40.4 56.1 64.2 80.7 89.3 104.4"
  g'4)-. b4-. e'4-. |
  d'4-. \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. fis''4-. a''4-. |
  b''4-. \tuplet 3/2 { g'8_( fis' a'_4 } \tuplet 3/2 { g' fis' a' } |
  g'4)-. b4-. e'4-. |
  d'4-. \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. a4-. e'4-. |
  d'4-. \stemUp \tuplet 3/2 { b'8_( a' c'' } \tuplet 3/2 { b' a' c'' } \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.29)) \euterpes-bars "11.7 25.3 33.0 46.4 54.1 69.7 77.9 92.0 104.4"
  b'4)-. d''4-. g''4-. |
  b''4-. \tuplet 3/2 { f''8^( e'' g'' } \tuplet 3/2 { f'' e'' g'' } |
  f''4)-. a''4-. g''4-. |
  e''4-. \tuplet 3/2 { c''8^( b' d'' } \tuplet 3/2 { c'' b' d'' } |
  c''4)-. e'4-. a'4-._4 |
  fis'4-. \tuplet 3/2 { d''8^( cis'' e''^4 } \tuplet 3/2 { d'' cis'' e'' } |
  d''4)-. e'4-. fis'4-. |
  g'4-. \tuplet 3/2 { g''8^( fis'' a'' } \tuplet 3/2 { g'' fis'' a'' } |
  g''4)-. \tuplet 3/2 { f''!8^( d'' b' } \tuplet 3/2 { g' f' d' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.88)) \euterpes-bars "20.2 29.2 44.5 53.5 68.4 77.6 94.2 104.4"
  c'4) \tuplet 3/2 { c'8_( d'_4 c' } \tuplet 3/2 { b c' d' } |
  c'4)-. g4-. c'4-._1 |
  e'4-. \tuplet 3/2 { e'8_( f' e' } \tuplet 3/2 { d' e' f' } |
  e'4)-. g'4-. c''4-. |
  a'4-. \tuplet 3/2 { c'8_( d' e' } \tuplet 3/2 { f' e' d' } |
  c'4)-. f'4-. a'4-. |
  g'4-. \tuplet 3/2 { e''8^( f'' e'' } \tuplet 3/2 { d'' e'' f'' } |
  e''4)-. g''4-. c'''4-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.89)) \euterpes-bars "18.6 27.2 41.7 49.9 65.5 73.4 87.9 104.4"
  a''4 \tuplet 3/2 { f''8^( g'' f'' } \tuplet 3/2 { e'' f'' g'' } |
  f''4)-. a'4-._0 d''4-.^3 |
  c''4-. \tuplet 3/2 { g'8_( a'^4 g' } \tuplet 3/2 { fis' g' a' } |
  g'4)-. e'4-. c'4-. |
  g4-. \tuplet 3/2 { f'!8_( g' f' } \tuplet 3/2 { e' f' g' } |
  f'4)-. a4-. b4-. |
  c'4-. \tuplet 3/2 { c'8_( b c' } \tuplet 3/2 { d'_4 c' b } |
  c'4)-. \tuplet 3/2 { c'8_( b a } \tuplet 3/2 { g a b } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.17)) \euterpes-bars "19.5 27.3 42.2 50.5 65.1 73.1 89.6 104.4"
  c'4)-. \tuplet 3/2 { c'8_( d'_4 c' } \tuplet 3/2 { b c' d' } |
  c'4)-. g4-. c'4-._1 |
  e'4-._3 \tuplet 3/2 { e'8_( f' e' } \tuplet 3/2 { d' e' f' } |
  e'4)-. c'4-. e'4-. |
  g'4-. \tuplet 3/2 { g'8_( a' b' } \stemUp \tuplet 3/2 { c'' b' a' } \stemNeutral |
  g'4)-. a'4-. \stemUp b'4-. \stemNeutral |
  c''4-. \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { f'' b'' d'''! } |
  c'''4)-. \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { f'' b'' d'''! } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.60)) \euterpes-bars "18.6 27.1 41.8 50.0 64.3 79.4 94.6 104.3"
  c'''4)-. \tuplet 3/2 { c'''8^( b'' c''' } \tuplet 3/2 { d''' c''' b'' } |
  c'''4)-. g4-._0 e'4-._3 |
  c'4-._1 \tuplet 3/2 { c'''8^( b'' c''' } \tuplet 3/2 { d''' c''' b'' } |
  c'''4)-. g4-. e'4-._3 |
  c'4-._1 \tuplet 3/2 { c'8_( d' e' } \tuplet 3/2 { f' e' d' } |
  c'4)-. \tuplet 3/2 { c'8_3_( b a } \tuplet 3/2 { g a b } |
  c'4)-. \tuplet 3/2 { c'8_( b c' } \tuplet 3/2 { d'_4 c' b } |
  c'4)-. r r \bar "|."
}

\markup \line { \hspace #1 \bold \fontsize #0.2 "6" } % printed page number
\euterpes-space "-1.58"
\markup \line { \hspace #4.3 \bold \fontsize #0.6 "Nº 35. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

