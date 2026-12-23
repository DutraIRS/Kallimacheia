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


% Page 5 of the scan (book II, plate 17550): the page number, the twenty-one bowings of Study No. 34 (three lines in
% small type), the study in nine lines and the plate number. A slur that runs past the last note of a bowing is a
% \laissezVibrer on that note. In the nineteenth bowing the second group is so printed (dotted first note).

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 8\mm
  bottom-margin = 4\mm
  left-margin = 10.9\mm
  right-margin = 15.4\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-markup-spacing = #'((basic-distance . 6) (padding . 2))
  system-system-spacing = #'((basic-distance . 14) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

bowings = {
  \key d \major
  \time 6/8
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.90))
  d''8[ fis'' a''] d'''([ cis''' d''')] \bar "||" \noBreak
  d''8([ fis'' a'')] d'''[ cis''' d'''] \bar "||" \noBreak
  d''8([ fis'' a'')] d'''([ cis''' d''')] \bar "||" \noBreak
  d''8([ fis'' a''] d'''[ cis''' d''')] \bar "||" \noBreak
  d''8[ fis''( a''] d''')[ cis'''( d''')^\laissezVibrer] \bar "||" \noBreak
  d''8[ fis'' a''(] d''')[ cis''' d'''^\laissezVibrer] \bar "||" \noBreak
  d''8[ fis'' a''] d'''[ cis'''( d''')] \bar "||" \noBreak
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.91))
  d''8([ fis'') a''(] d''')[ cis'''( d''')] \bar "||" \noBreak
  d''8[ fis''( a''] d''')[ cis''' d'''] \bar "||" \noBreak
  d''8[ fis'' a''(] d''')[ cis''' d'''] \bar "||" \noBreak
  d''8[ fis''-.( a''-.)] d'''[ cis'''-.( d'''-.)] \bar "||" \noBreak
  d''8.->[ fis''16 a''8] d'''8.->[ cis'''16 d'''8] \bar "||" \noBreak
  d''8[ fis''8.-> a''16] d'''8[ cis'''8.-> d'''16] \bar "||" \noBreak
  d''8.[ fis''16( a''8)] d'''8.[ cis'''16( d'''8)] \bar "||" \noBreak
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.54))
  d''8.([ fis''16 a''8)] d'''8.([ cis'''16 d'''8)] \bar "||" \noBreak
  d''8.([ fis''16 a''8] d'''8.[ cis'''16 d'''8)] \bar "||" \noBreak
  d''8.([ fis''16-.) a''8] d'''8.([ cis'''16-.) d'''8] \bar "||" \noBreak
  d''8[ fis''8.( a''16)] d'''8[ cis'''8.( d'''16)] \bar "||" \noBreak
  d''8([ fis''8. a''16)] d'''8.([ cis'''16 d'''8)] \bar "||" \noBreak
  d''8([ fis''8. a''16] d'''8[ cis'''8. d'''16)] \bar "||" \noBreak
  d''8-.([ fis''8.) a''16] d'''8-.([ cis'''8.) d'''16] \bar "||"
}

study = {
  \key d \major
  \time 6/8
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.42)) \euterpes-bars "26.7 42.2 57.5 73.1 88.5 104.2"
  d''8_\f^1 fis'' a'' d''' cis''' d''' |
  d'' g'' b'' d''' cis''' d''' |
  d'' fis'' a'' d''' cis''' d''' |
  a'^0 d''^3 fis'' a'' b'' a'' |
  g'' e'' cis'' a' g' e' |
  cis' e' a' cis'' e'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.89)) \euterpes-bars "23.6 39.5 55.4 71.3 87.6 104.3"
  fis'' b'' a'' fis'' d'' a' |
  b'' a'' g'' e'' cis'' a'^0 |
  d''^1 fis'' a'' d''' cis''' d''' |
  d'' fis'' b'' d''' cis''' d''' |
  e''^2 gis'' b'' d''' cis''' d''' |
  e''^0 b''^2 cis''' d''' cis''' b'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.94)) \euterpes-bars "23.8 40.5 56.5 73.1 89.0 104.4"
  cis'''^3 e''^0 a''^1 cis''' b'' a'' |
  gis''^4 fis'' e'' d'' cis''^4 b' |
  a' cis'' e'' a'' b'' a'' |
  cis''' b'' a'' g''! fis'' e'' |
  d'' fis'' a'' d''' cis''' d''' |
  d'' g'' b'' d''' cis''' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.27)) \euterpes-bars "23.7 39.8 56.0 72.4 88.4 104.3"
  d'' fis'' a'' d''' cis''' d''' |
  a'^0 d''^3 fis'' a'' b'' a'' |
  g'' e'' cis'' a' g' e' |
  cis' e' a' cis'' e'' g'' |
  fis'' b'' a'' g'' e'' a'^0 |
  d''^1 fis'' a'' d''' d'' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.36)) \euterpes-bars "25.0 42.8 59.3 75.0 89.5 104.3"
  d'' ees'' d'' f''! g'' f'' |
  bes'' c'''! bes'' d''' c''' bes'' |
  a'' bes'' a'' c'''! d''' c''' |
  ees'' f''! ees'' g'' f'' ees'' |
  d'' ees'' d'' f''! g'' f'' |
  bes'' c'''! bes'' d''' c''' bes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.65)) \euterpes-bars "22.8 38.8 53.4 70.8 87.1 104.4"
  a'' bes'' a'' c'''! d''' c''' |
  d'' ees'' d'' c''!^1 bes' a' |
  g' bes' d'' g'' fis'' g'' |
  g' c''! ees'' g'' fis'' g'' |
  g' bes' d'' g'' fis'' g'' |
  d'_0 g'_1 bes' d'' ees'' d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.34)) \euterpes-bars "25.0 40.9 56.5 72.1 87.5 104.3"
  ees'' d'' e''! d'' fis'' d'' |
  g'' d'' g'' d'' gis'' d'' |
  a'' e'' cis'' a' cis'' e'' |
  a'' b'' a'' g'' fis'' e'' |
  d'' fis'' a'' d''' cis''' d''' |
  d'' g'' b'' d''' cis''' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.65)) \euterpes-bars "21.2 35.2 49.0 62.8 76.6 90.6 104.3"
  d'' fis'' a'' d''' cis''' d''' |
  a'^0 d''^3 fis'' a'' b'' a'' |
  g'' e'' cis'' a' g' e' |
  cis' e' a' cis'' e'' g'' |
  fis'' b'' a'' fis'' d'' a' |
  b'' a'' g'' e'' cis'' a' |
  d'' fis'' a'' d''' cis''' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.70)) \euterpes-bars "22.7 36.6 50.9 65.1 78.2 91.6 104.3"
  d'' fis'' a'' c'''! b'' c''' |
  b'' d''' b'' g'' d'' b' |
  g' b' d'' g'' fis'' g'' |
  a'^0 d''^1 fis'' a'' b'' a'' |
  cis''' b'' a'' g'' fis'' e'' |
  d'' b'^1 a' g' fis' e' |
  d'4 r8 r4 r8 \bar "|."
}

\markup \line { \hspace #102.6 \bold \fontsize #0.2 "5" } % printed page number
\euterpes-space "-0.8"

\score {
  \new Staff \with { \magnifyStaff #5/7 } \bowings
  \layout { ragged-right = ##f }
}

\euterpes-space "1.8"
\markup \line { \hspace #9 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 0.8) \with-dimensions #'(0 . 14) #'(0 . 2) \translate #'(0 . 2.5) \bold \fontsize #0.6 "Nº 34. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

\euterpes-space "-2.9"
\markup \line { \hspace #0 \bold \abs-fontsize #8.2 "17550" }