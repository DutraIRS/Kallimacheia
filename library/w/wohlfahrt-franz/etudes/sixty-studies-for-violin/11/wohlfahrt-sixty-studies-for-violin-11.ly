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

% Page 8 of the scan, lower part: the four bowing variations on a small staff, Study No. 11 with its six lines and the
% plate number at the foot of the page. No. 10, above on the same page, is in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 12.0\mm
  right-margin = 12.5\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.7 \with-dimensions #'(0 . 0) #'(-2.7 . 0) \translate #'(0.5 . 0) \fill-line { \bold \fontsize #-0.4 "17549" " " }
  evenFooterMarkup = \markup \raise #2.7 \with-dimensions #'(0 . 0) #'(-2.7 . 0) \translate #'(0.5 . 0) \fill-line { \bold \fontsize #-0.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

bowings = {
  \key ees \major
  \time 2/4
  \omit Score.BarNumber
  \override TupletNumber.stencil = ##f
  \override TupletBracket.stencil = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.25)) \euterpes-bars "44.1 76.2 107.3 139.1"
  \tuplet 3/2 { ees'16-.[ d'-. c'-.] } \tuplet 3/2 { bes-.[ aes-. g-.] } \tuplet 3/2 { aes-.[ bes-. c'-.] } \tuplet 3/2 { d'-.[ ees'-. f'-.] } \bar "||" \noBreak
  \tuplet 3/2 { ees'16_>([ d') c'-.] } \tuplet 3/2 { bes-.[ aes-. g-.] } \tuplet 3/2 { aes_>([ bes) c'-.] } \tuplet 3/2 { d'-.[ ees'-. f'-.] } \bar "||" \noBreak
  \tuplet 3/2 { ees'16_>([ d') c'] } \tuplet 3/2 { bes_>([ aes) g] } \tuplet 3/2 { aes_>([ bes) c'] } \tuplet 3/2 { d'_>([ ees') f'] } \bar "||" \noBreak
  \tuplet 3/2 { ees'16_>[ d'( c'] } \tuplet 3/2 { bes_>)[ aes( g] } \tuplet 3/2 { aes_>)[ bes( c'] } \tuplet 3/2 { d'_>)[ ees'( f')] } \bar "||"
}

study = {
  \key ees \major
  \time 2/4
  \omit Score.BarNumber
  \override TupletNumber.stencil = ##f
  \override TupletBracket.stencil = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.0)) \euterpes-bars "39.8 67.5 98.4"
  \tuplet 3/2 { ees'16[ d'_0 c'] } \tuplet 3/2 { bes[ aes g] } \tuplet 3/2 { aes[ bes c'] } \tuplet 3/2 { d'_0[ ees' f'] } |
  \tuplet 3/2 { g'16[ f' ees'] } \tuplet 3/2 { d'_0[ ees' f'] } \tuplet 3/2 { g'[ f' g'] } \tuplet 3/2 { aes'_4[ g' aes'_4] } |
  \tuplet 3/2 { bes'16_1[ g' ees'] } \tuplet 3/2 { g'[ bes' ees''^4] } \tuplet 3/2 { c''[ aes'_4 ees'] } \tuplet 3/2 { aes'^4[ c'' ees''^4] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.9)) \euterpes-bars "38.2 68.0 98.4"
  \tuplet 3/2 { bes'16[ g' ees'] } \tuplet 3/2 { g'[ bes' ees''^4] } \tuplet 3/2 { g''[ bes'' aes''^3] } \tuplet 3/2 { g''[ f'' ees''^4] } |
  \tuplet 3/2 { d''16[ f'' ees''^4] } \tuplet 3/2 { d''[ c'' bes'] } \tuplet 3/2 { a'!^0[ c'' bes'] } \tuplet 3/2 { a'_0[ g' f'] } |
  \tuplet 3/2 { ees'16[ g' f'] } \tuplet 3/2 { ees'[ d'_0 c'] } \tuplet 3/2 { d'[ f' ees'] } \tuplet 3/2 { d'[ c' bes] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.25)) \euterpes-bars "38.0 67.8 98.4"
  \tuplet 3/2 { aes'!16^4[ c'' bes'] } \tuplet 3/2 { aes'[ g' f'] } \tuplet 3/2 { g'[ bes' aes'] } \tuplet 3/2 { g'[ f' ees'] } |
  \tuplet 3/2 { d'16_0[ g' f'] } \tuplet 3/2 { ees'[ d' c'] } \tuplet 3/2 { bes[ d'_0 f'] } \tuplet 3/2 { aes'_4[ g' f'] } |
  \tuplet 3/2 { ees'16[ d'_0 c'] } \tuplet 3/2 { bes[ aes g] } \tuplet 3/2 { aes[ bes c'] } \tuplet 3/2 { d'[ ees' f'] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.1)) \euterpes-bars "38.0 67.8 98.4"
  \tuplet 3/2 { g'16[ f' ees'] } \tuplet 3/2 { d'[ ees' f'] } \tuplet 3/2 { g'[ f' g'] } \tuplet 3/2 { aes'_4[ g' aes'_4] } |
  \tuplet 3/2 { bes'16[ g' ees'] } \tuplet 3/2 { g'[ bes' ees''^4] } \tuplet 3/2 { c''[ aes'_4 ees'] } \tuplet 3/2 { aes'^4[ c'' ees''^4] } |
  \tuplet 3/2 { bes'16[ g' ees'] } \tuplet 3/2 { g'[ bes' ees''^4] } \tuplet 3/2 { g''[ bes'' aes''] } \tuplet 3/2 { g''[ f'' ees''] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.2)) \euterpes-bars "38.0 67.9 98.4"
  \tuplet 3/2 { d''16[ f'' ees''^4] } \tuplet 3/2 { d''[ c'' bes'] } \tuplet 3/2 { g''[ bes'' aes''] } \tuplet 3/2 { g''[ f'' ees''^4] } |
  \tuplet 3/2 { d''16[ f'' ees''^4] } \tuplet 3/2 { d''[ c'' bes'] } \tuplet 3/2 { g''[ bes'' aes''] } \tuplet 3/2 { g''[ f'' ees''^4] } |
  \tuplet 3/2 { c''16[ f'' aes''] } \tuplet 3/2 { g''[ f'' ees''^4] } \tuplet 3/2 { d''[ c'' bes'] } \tuplet 3/2 { aes'_4[ g' f'] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.35)) \euterpes-bars "33.9 59.0 82.4 98.4"
  \tuplet 3/2 { ees'16[ g' bes'] } \tuplet 3/2 { ees''^4[ g'' bes''] } \tuplet 3/2 { aes''[ f'' d''] } \tuplet 3/2 { bes'[ aes'_4 f'] } |
  \tuplet 3/2 { ees'16[ g' bes'] } \tuplet 3/2 { ees''^4[ g'' bes''] } \tuplet 3/2 { aes''[ f'' d''] } \tuplet 3/2 { bes'[ aes' f'] } |
  \tuplet 3/2 { ees'16[ f' g'] } \tuplet 3/2 { bes[ c' d'_0] } \tuplet 3/2 { ees'[ f' g'] } \tuplet 3/2 { bes[ c' d'_0] } |
  \tuplet 3/2 { ees'16[ g' bes'] } \tuplet 3/2 { ees''[ bes' g'] } ees'8 r \bar "|."
}

\markup \vspace #20
\euterpes-space "0"

\score {
  \new Staff \with { \magnifyStaff #5/7 } \bowings
  \layout { ragged-right = ##f }
}

\euterpes-space "1.8"
\markup \line { \hspace #7.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 4.7) \bold \fontsize #0 "Nº 11. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
