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

% Page 14 of the scan: the page number, the six bowing variations on a small staff with their note, Study No. 19 with
% its eight lines and the plate number at the foot.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 9\mm
  left-margin = 10.1\mm
  right-margin = 14.1\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-0.4 "17549" " " }
  evenFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-0.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-markup-spacing.basic-distance = 4
}

\header { tagline = ##f }

bowings = {
  \key ees \major
  \time 4/4
  \omit Score.BarNumber
  \override TupletNumber.stencil = ##f
  \override TupletBracket.stencil = ##f
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \slurDown
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.74)) \euterpes-bars "53.5 96.9 137.2"
  \tuplet 3/2 { c'8-.[ g-. b!-.] } \tuplet 3/2 { c'-.[ ees'-. g'-.] } \tuplet 3/2 { aes'-.[ g'-. fis'-.] } \tuplet 3/2 { g'-.[ c''-. ees''-.] } \bar "||" \noBreak
  \tuplet 3/2 { c'8([ g b!)] } \tuplet 3/2 { c'([ ees' g')] } \tuplet 3/2 { aes'([ g' fis')] } \slurUp \tuplet 3/2 { g'([ c'' ees'')] } \slurDown \bar "||" \noBreak
  \tuplet 3/2 { c'8([ g b!] } \tuplet 3/2 { c')[ ees'-. g'-.] } \tuplet 3/2 { aes'([ g' fis'] } \tuplet 3/2 { g')[ c''-. ees''] } \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.40)) \euterpes-bars "51.0 95.2 137.2"
  \tuplet 3/2 { c'8-.[ g-. b!-.] } \tuplet 3/2 { c'([ ees' g')] } \tuplet 3/2 { aes'-.[ g'-. fis'-.] } \slurUp \tuplet 3/2 { g'([ c'' ees'')] } \slurDown \bar "||" \noBreak
  \tuplet 3/2 { c'8-.[ g( b!] } \tuplet 3/2 { c')[ ees'-. g'-.] } \tuplet 3/2 { aes'-.[ g'( fis'] } \tuplet 3/2 { g')[ c''-. ees''-.] } \bar "||" \noBreak
  \tuplet 3/2 { c'8-.[ g-. b!(] } \tuplet 3/2 { c')[ ees'-. g'(] } \tuplet 3/2 { aes')[ g'-. fis'(] } \tuplet 3/2 { g')[ c''-. ees''\laissezVibrer] } \bar "||"
}

study = {
  \key ees \major
  \time 4/4
  \omit Score.BarNumber
  \override TupletNumber.stencil = ##f
  \override TupletBracket.stencil = ##f
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.01)) \euterpes-bars "40.8 69.2 98.6"
  \tuplet 3/2 { c'8_\f[ g b!] } \tuplet 3/2 { c'8[ ees' g'] } \tuplet 3/2 { aes'8_4[ g' fis'] } \tuplet 3/2 { g'8[ c'' ees''^4] } |
  \tuplet 3/2 { aes''8^3[ g'' fis''] } \tuplet 3/2 { g''8[ ees''^4 c''] } \tuplet 3/2 { b'!8[ c'' d''] } \tuplet 3/2 { c''8[ g' ees'] } |
  \tuplet 3/2 { c'8[ g b!] } \tuplet 3/2 { c'8[ ees' g'] } \tuplet 3/2 { aes'8_4[ g' fis'] } \tuplet 3/2 { g'8[ c'' ees''^4] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.36)) \euterpes-bars "37.6 66.7 98.7"
  \tuplet 3/2 { aes''8[ g'' fis''] } \tuplet 3/2 { g''8[ ees''^4 c''] } \tuplet 3/2 { b'!8[ c'' d''] } \tuplet 3/2 { c''8[ d'' ees''] } |
  \tuplet 3/2 { d''8[ b'! g'] } \tuplet 3/2 { f'8[ b' d''] } \tuplet 3/2 { f''8[ g'' aes''] } \tuplet 3/2 { g''8[ ees''^4 c''] } |
  \tuplet 3/2 { b'!8[ d'' g''] } \tuplet 3/2 { b''!8[ a''! g''] } \tuplet 3/2 { fis''8[ e''!^0 fis''] } \tuplet 3/2 { g''8[ d'' b'] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.97)) \euterpes-bars "37.3 67.7 98.6"
  \tuplet 3/2 { d''8[ b'! g'] } \tuplet 3/2 { f'!8[ b' d''] } \tuplet 3/2 { f''8[ g'' aes''!] } \tuplet 3/2 { g''8[ ees''^4 c''] } |
  \tuplet 3/2 { b'!8[ b''! a''!] } \tuplet 3/2 { g''8[ d'' b'] } \tuplet 3/2 { d''8[ c'' a'!^0] } \tuplet 3/2 { g'8[ b' d''] } |
  \tuplet 3/2 { g''8[ fis'' g''] } \tuplet 3/2 { bes''!8[ aes''! g''] } \tuplet 3/2 { aes''8[ f''! d''] } \tuplet 3/2 { ees''8^4[ bes' aes'^4] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.23)) \euterpes-bars "38.0 67.8 98.6"
  \tuplet 3/2 { g'8[ fis' g'] } \tuplet 3/2 { bes'8[ g' ees'] } \tuplet 3/2 { aes'8_4[ f'! d'_0] } \tuplet 3/2 { ees'8[ g' bes'] } |
  \tuplet 3/2 { g''8[ fis'' g''] } \tuplet 3/2 { bes''8[ aes'' g''] } \tuplet 3/2 { aes''8[ f''! d''] } \tuplet 3/2 { ees''8^4[ bes' aes'^4] } |
  \tuplet 3/2 { g'8[ fis' g'] } \tuplet 3/2 { bes'8[ g' ees'] } \tuplet 3/2 { c'8[ ees' aes'] } \tuplet 3/2 { c''8[ ees''^4 f''!] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.93)) \euterpes-bars "38.2 66.4 98.5"
  \tuplet 3/2 { g''8[ d'' b'!] } \tuplet 3/2 { c''8[ fis'' a''!] } \tuplet 3/2 { g''8[ d'' b'] } \tuplet 3/2 { c''8[ fis'' a''] } |
  \tuplet 3/2 { g''8[ d'' fis''] } \tuplet 3/2 { g''8[ d'' fis''] } \tuplet 3/2 { g''8[ d'' fis''] } \tuplet 3/2 { g''8[ d'' fis''] } |
  \tuplet 3/2 { g''8[ fis'' g''] } \tuplet 3/2 { a''!8[ g'' d''] } \tuplet 3/2 { b'!8[ g' fis'] } \tuplet 3/2 { g'8[ d'_0 b!] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.63)) \euterpes-bars "38.2 69.2 98.6"
  \tuplet 3/2 { g8[ b! d'_0] } \tuplet 3/2 { g'8[ d' b] } \tuplet 3/2 { g8[ b d'] } \tuplet 3/2 { g'8[ f' d'_0] } |
  \tuplet 3/2 { c'8[ g b!] } \tuplet 3/2 { c'8[ ees' g'] } \tuplet 3/2 { aes'8_4[ g' fis'] } \tuplet 3/2 { g'8[ c'' ees''^4] } |
  \tuplet 3/2 { aes''8[ g'' fis''] } \tuplet 3/2 { g''8[ ees''^4 c''] } \tuplet 3/2 { b'!8[ c'' d''] } \tuplet 3/2 { c''8[ g' ees'] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.76)) \euterpes-bars "39.3 69.9 98.4"
  \tuplet 3/2 { c'8[ g b!] } \tuplet 3/2 { c'8[ ees' g'] } \tuplet 3/2 { aes'8_4[ g' fis'] } \tuplet 3/2 { g'8[ c'' ees''^4] } |
  \tuplet 3/2 { aes''8[ g'' fis''] } \tuplet 3/2 { g''8[ ees''^4 c''] } \tuplet 3/2 { f''!8[ d'' b'!] } \tuplet 3/2 { g'8[ f' d'_0] } |
  \tuplet 3/2 { c'8[ g b!] } \tuplet 3/2 { c'8[ g b] } \tuplet 3/2 { c'8[ g b] } \tuplet 3/2 { c'8[ g b] } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.86)) \euterpes-bars "43.5 78.9 97.8"
  c'4~ \tuplet 3/2 { c'8[ g b!] } c'4~ \tuplet 3/2 { c'8[ g b] } |
  c'4~ \tuplet 3/2 { c'8[ ees' g'] } c''4~ \tuplet 3/2 { c''8[ g' ees'] } |
  c'4 r4 r2 \bar "|."
}

\euterpes-space "-0.8"
\markup \line { \hspace #0.3 \bold \fontsize #-0.4 "14" } % printed page number
\euterpes-space "0.8"
\euterpes-space "0"

\score {
  \new Staff \with { \magnifyStaff #5/7 } \bowings
  \layout { ragged-right = ##f }
}

\markup \vspace #0.8
\euterpes-space "2.7"
\markup \line {
  \hspace #1.1
  \override #'(baseline-skip . 2.6) \fontsize #-1 \left-column { \line { \hspace #1 "Bei den letzten 3 Takten behalte man immer die-" } "selbe Strichart bei." }
  \hspace #1.5
  \raise #1 \draw-line #'(0 . -3.6)
  \hspace #1.5
  \override #'(baseline-skip . 2.6) \fontsize #-1 \left-column { \line { \hspace #1.8 "In the last three measures, employ the same bowing" } "without change." }
}

\euterpes-space "0"
\markup \line { \hspace #8.3 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -0.4) \bold \fontsize #0.6 "Nº 19. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
