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

% Page 5 of the scan, the part that belongs to No. 5: the nine bowing exercises, Study No. 5 with its five lines and
% the plate number at the foot. The upper part of the page is No. 4, in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 10.3\mm
  right-margin = 11.3\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 12.4) (minimum-distance . 8) (padding . 1) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-markup-spacing.basic-distance = 4
}

\header { tagline = ##f }

bowings = {
  \key f \major
  \time 3/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.58))
  c''8( bes') a'-. bes'-. c''( d'') \bar "||" \noBreak
  c''8-. bes'-. a'( bes') c''-. d''-. \bar "||" \noBreak
  c''8-. bes'-. a'( bes' c'' d'') \bar "||" \noBreak
  c''8( bes' a' bes') c''-. d''-. \bar "||" \noBreak
  c''8-. bes'( a' bes' c'') d''-. \bar "||" \noBreak
  c''8-. bes'( a' bes') c''-. d''-. \bar "||" \noBreak
  c''8( bes' a' bes' c'' d'') \bar "||" \noBreak
  c''8-. bes'( a') bes'( c'') d''^\laissezVibrer \bar "||" \noBreak
  c''8( bes' a') bes'( c'' d'') \bar "||"
}

study = {
  \key f \major
  \time 3/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.13)) \euterpes-bars "21.9 37.7 53.6 69.4 85 101.2"
  c''8_\tweak extra-offset #'(-0.6 . 1.3) \f bes' a'^0 bes' c'' d'' |
  c''8 bes' a'^0 bes' c'' d'' |
  c''8 bes' a'^0 bes' c'' d'' |
  e''8^0 f'' g'' a'' bes'' a'' |
  g''8 a'' bes'' a'' g'' f'' |
  e''8^0 f'' g'' f'' e''^0 d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.62)) \euterpes-bars "19.5 36 52.4 68.8 85.1 101.2"
  c''8 d'' e''^4 d'' c'' bes' |
  a'8^0 bes' c'' d'' c'' bes' |
  a'8^0 bes' c'' d'' c'' bes' |
  a'8^0 bes' c'' d'' c'' bes' |
  a'8^0 bes' c'' d'' e''^0 f'' |
  g''8 a'' bes'' a'' g'' f'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.04)) \euterpes-bars "19.6 36.2 52.7 69 85.2 101.2"
  e''8^0 f'' g'' a'' bes'' a'' |
  g''8 f'' e''^0 d'' c'' bes' |
  a'8_0 g' f' e' d'_0 e' |
  f'8 a bes c' d'_0 e' |
  f'8 a'^0 c'' f'' e''^0 d'' |
  c''8 bes' e''^0 g'' a'' bes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.63)) \euterpes-bars "17.6 31.4 45.2 59.2 73 86.9 101.2"
  a''8[ f'' c'' a'^0] g'[ f'] |
  e'8 g' f' e' d'_0 e' |
  f'8 a'^0 c'' f'' e''^0 d'' |
  c''8 bes' e''^0 g'' a'' bes'' |
  a''8[ f'' c'' a'^0] g'[ f'] |
  e'8 g' f' e' d'_0 e' |
  f'8 a c' f' a'_4 f' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.20)) \euterpes-bars "18.1 32.6 47 62 76.6 91.1 101.2"
  e'8 g bes e' a'_4 g' |
  f'8 a c' f' a'_4 f' |
  e'8 g bes e' a'_4 g' |
  f'8 a'^0 c'' f'' g'' a'' |
  bes''8 g'' e''^0 c'' bes' g' |
  f'8[ a'_0] c''[ f''] c''[ a'^0] |
  f'4 r r \bar "|."
}

\euterpes-space "0"

\score {
  \new Staff \with { \magnifyStaff #5/7 } \bowings
  \layout { ragged-right = ##f }
}

\euterpes-space "0"

\euterpes-space "2.7"

\markup \line { \hspace #5.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -79.0) \bold \fontsize #0.6 "Nº 5. Moderato." }

\score {
  \new Staff \study
  \layout { }
}

\euterpes-space "-3.2"

\markup \line { \hspace #0 \bold \abs-fontsize #8.2 "17549" }
