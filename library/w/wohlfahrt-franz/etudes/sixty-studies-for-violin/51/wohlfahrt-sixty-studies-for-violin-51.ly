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


% Study No. 51: page 21 of the scan (the page number, thirteen lines and the plate number).

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 9.6\mm
  right-margin = 19.1\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #8.3 \with-dimensions #'(0 . 0) #'(-8.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #8.3 \with-dimensions #'(0 . 0) #'(-8.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key f \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.70)) \euterpes-bars "40.1 72.6 104.0"
  a16^(_\( c' bes c' a c' bes c') a^( c' bes c' a c' bes c')\) |
  a16^(_\( c' bes c' a c' bes c') a^( c' bes c' a bes c' a)\) |
  bes16_1_( d'_3 c' d' bes d' c' d' bes d' c' d' bes d' c' d') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.18)) \euterpes-bars "30.2 54.9 79.5 104.0"
  bes16_( d' c' d' bes d' c' d' bes d' c' d' bes c' d' bes) |
  c'16_2_( e'_4 d' e' c' e' d' e' c' e' d' e' c' e' d' e') |
  c'16_( e' d' e' c' e' d' e' c' e' d' e' c' d' e' c') |
  f'16_1_( a'_3 g' a' f' a' g' a' f' a' g' a' f' a' g' a') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.87)) \euterpes-bars "31.0 55.6 80.0 104.0"
  f'16_( a' g' a' f' a' g' a' f' a' g' a' f' g' a' f') |
  d''16^2^( f''^4 e'' f'' d'' f'' e'' f'' d'' f'' e'' f'' d'' f'' e'' f'') |
  d''16^( f'' e'' f'' d'' f'' e'' f'' d'' f'' e'' f'' d'' f'' e'' d'') |
  c''16^1^( f''^4 e'' f'' c'' f'' e'' f'' c'' f'' e'' f'' c'' f'' e'' f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.77)) \euterpes-bars "38.5 70.8 104.0"
  c''16^( f'' e'' f'' c'' f'' e'' f'' c'' f'' e'' f'' c'' f'' e'' d'') |
  c''16^1^( bes''^3 a'' bes'' g'' bes'' a'' bes'' c''' bes'' a'' bes'' g'' bes'' a'' bes'') |
  c''16^1^( a''^2 g'' a'' bes'' a'' g'' a'' c''' a'' g'' a'' bes'' a'' g'' a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.69)) \euterpes-bars "33.4 51.5 78.0 104.0"
  g''16^1^( c'''^4 b''!^3 a'' g'' f'' e'' d'' c'') c''^1^( b'!^4 a' g' f' e' d' |
  c'16_2) d'_( c' b! c'_1 d' e' d') c'2 |
  d'16_2_( f' e' f' d' f' e' f' d' f' e' f' d' f' e' f') |
  d'16_( f' e' f' d' f' e' f' d' f' e' f' d' f' e' d') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.61)) \euterpes-bars "30.4 55.1 79.7 104.0"
  c'16_( f' e' f' c' f' e' f' c' f' e' f' c' f' e' f') |
  c'16_( f' e' f' c' f' e' f' c' f' e' f' c' f' e' d') |
  c'16_( bes' a' bes' g' bes' a' bes' \stemUp c'' bes' a' bes' \stemNeutral g' bes' a' bes') |
  c'16_( a' g' a' bes' a' g' a' c'' a' g' a' bes' a' g' f') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.24)) \euterpes-bars "31.8 57.5 80.7 104.0"
  c'16->^( c'' b'! c'' b' c'' b' c'' d'_0-> c''_2 b' c'' b' c'' b' c'') |
  e'16->^( c'' b'! c'' d'' c'' b' c'' g'-> bes' a' bes' \stemUp c'' bes' a' bes') \stemNeutral |
  a'16^( c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'') |
  a'16^( c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'' a' bes' c'' a') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.27)) \euterpes-bars "30.4 54.8 79.3 104.0"
  bes'16^( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'') |
  bes'16^( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'' bes' c'' d'' bes') |
  c''16^( e''^4 d'' e'' c'' e'' d'' e'' c'' e'' d'' e'' c'' e'' d'' e'') |
  c''16^( e'' d'' e'' c'' e'' d'' e'' c'' e'' d'' e'' c'' d'' e'' c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.24)) \euterpes-bars "38.9 71.6 104.0"
  f''16^( a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'') |
  f''16^( a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' f'') |
  bes''16^2^( d''' c''' d''' bes'' d''' c''' d''' bes'' d''' c''' d''' bes'' d''' c''' d''') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.22)) \euterpes-bars "39.1 71.5 104.0"
  bes''16^( d''' c''' d''' bes'' d''' c''' d''' bes'' d''' c''' d''' bes'' d''' c''' bes'') |
  a''16^( c''' bes'' c''' a'' c''' bes'' c''' a'' c''' bes'' c''' a'' c''' bes'' c''') |
  a''16^( c''' bes'' c''' a'' c''' bes'' c''' a'' c''' bes'' c''' a'' c''' bes'' a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.13)) \euterpes-bars "30.9 55.4 79.8 104.0"
  g''16^1^( bes'' a'' bes'' g'' bes'' a'' bes'' g'' bes'' a'' bes'' g'' bes'' a'' bes'') |
  g''16^( bes'' a'' bes'' g'' bes'' a'' bes'' g'' bes'' a'' bes'' g'' bes'' a'' g'') |
  f''16^1^( a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'') |
  f''16^( a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.62)) \euterpes-bars "30.9 55.4 79.8 104.0"
  bes'16^( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'') |
  bes'16^( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'' bes' c'' d'' bes') |
  c''16^( e'' d'' e'' c'' e'' d'' e'' c'' e'' d'' e'' c'' e'' d'' e'') |
  c''16^( e'' d'' e'' c'' e'' d'' e'' c'' e'' d'' e'' c'' d'' e'' c'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.99)) \euterpes-bars "36.6 66.6 97.0 104.0"
  f''16^( a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'' f'' a'' g'' a'') |
  f''16^( a'' g'' a'' f'' a'' c'''^4 a'' f'' a'' g'' a'' f'' a'' c''' a'') |
  f''16^( a'' g'' a'' f'' a'' g'' a'' f'' a'' c'''^4 a'' f'' a'' c''' a'') |
  f''1 \bar "|."
}

\markup \fill-line { \null \line { \bold \fontsize #0.1 "21" } } % printed page number
\noPageBreak
\euterpes-space "-1"
\markup \line { \hspace #6 \bold \fontsize #0.2 "Nº51. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

