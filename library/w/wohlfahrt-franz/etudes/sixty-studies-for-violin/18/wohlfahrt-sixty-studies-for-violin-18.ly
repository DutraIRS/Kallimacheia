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

% The lower part of page 13 of the scan: Study No. 18 with its ten lines and the plate number at the foot. The end of
% No. 17, above it on the same page, is not part of this file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 9.6\mm
  right-margin = 12.2\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #0.75 \with-dimensions #'(0 . 0) #'(-0.75 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #0.75 \with-dimensions #'(0 . 0) #'(-0.75 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 6/8
  \omit Score.BarNumber
  \slurUp
    \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.25)) \euterpes-bars "31.8 54.5 76.8 100.0"
  e''16^4\mf([ d'' b' d'' b' d''] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  c''16^\mf([ a'^0 c'' a'^0 b' d''] c''[\< a'^0 c'' fis'' a''8])\! |
  b'16\mf([ g' fis' a'_4\< g' b'] a'^0[ c'' b' d'' c'' e''^4])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.96)) \euterpes-bars "28.2 50.4 73.9 99.7"
  d''16_\tweak extra-offset #'(-1.3 . 1.0) \mf([ b' d'' b' d'' b'] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  fis''16\f([ a'' b'' a'' g'' fis''] e''^0[\> a'' b'' a'' g'' e''^0])\! |
  d''16([ a'^0 d''\< a' cis'' a']\! e''^4[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.5 . -1.9) \italic "rit." a' d''\> a' c''! a'])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.43)) \euterpes-bars "28.4 51.3 74.3 99.7"
  b'16\mf^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.9 . -0.55) \italic "a tempo"([ d'' b' d'' b' d''] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  c''16([ a'^0 c'' a' b' d''] c''[\< a'^0 c'' fis'' a''8])\! |
  b'16([ g' fis' a'_4\< g' b'] a'^0[ c'' b' d'' c'' e''^4])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.34)) \euterpes-bars "27.7 50.6 73.5 99.6"
  d''16\mf([ b' d'' b' d'' b'] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  b''16\f([ a'' b'' a'' fis'' a''] b''[\> a'' b'' a'' g'' e''^0])\! |
  d''8([ cis''16 d'' cis'' d''] e''^4[ d'' e''^4 d'' e''^4 d'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.32)) \euterpes-bars "28.9 52.0 74.6 99.8"
  c''!16\mf([\< d'' c'' d'' c'' fis'']\! b''[\> a'' b'' a'' fis'' c''])\! |
  b'16([\< d'' cis'' d'' cis'' d'']\! e''^4[\> d'' e''^4 d'' b' g'])\! |
  c''!16([\< d'' c'' d'' c'' fis'']\! b''[\> a'' b'' a'' fis'' c''])\! |
  b'16([\< d'' cis'' d'' cis'' d'']\! e''^4[\> d'' e''^4 d'' b' g'])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.11)) \euterpes-bars "26.9 50.0 73.9 98.3"
  \slurDown e'16([ g' e' g' e' g'] a'_4[ g' fis' g' a'_0 b']) \slurUp |
  c''16([ b' c'' b' c'' b'] c''[ b' c'' b' c'' b']) |
  c''16([ d'' e''^4 d'' e''^4 d''] b'[ d'' e''^4 d'' e''^4 d'']) |
  a'16^0([ d'' cis'' d'' cis'' d''] e''^4[ d'' e''^4 d'' e''^4 d'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.85)) \euterpes-bars "27.3 50.9 74.0 98.2"
  c''!16([\< d'' c'' d'' c'' fis'']\! b''[\> a'' b'' a'' fis'' c''])\! |
  b'16([\< d'' cis'' d'' cis'' d'']\! e''^4[\> d'' e''^4 d'' b' g'])\! |
  c''!16([\< d'' c'' d'' c'' fis'']\! b''[\> a'' b'' a'' fis'' c''])\! |
  b'16([\< d'' cis'' d'' cis'' d'']\! e''^4[\> d'' e''^4 d'' b' g'])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.15)) \euterpes-bars "27.2 50.9 74.7 98.2"
  \slurDown e'16([ g' e' g' e' g'] a'_4[ g' fis' g' a'_0 b']) \slurUp |
  c''16([ b' c'' b' c'' b'] c''[ b' a'^0 b' c'' d'']) |
  e''16^4([ d'' e''^4 d'' c'' d''] b'[ d'' e''^4 d'' b' d'']) |
  a'16^0([ d'' e''^4 d'' e''^4 d''] e''^4[ d'' e''^4 d'' e''^4 d'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.73)) \euterpes-bars "27.6 50.7 73.1 98.2"
  e''16^4([ d'' b' d'' b' d''] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  c''16([ a'^0 c'' a'^0 b' d''] c''[\< a'^0 c'' fis'' a''8])\! |
  b'16([ g' fis' a'_4\< g' b'] a'^0[ c'' b' d'' c'' e''^4])\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.64)) \euterpes-bars "29.4 53.8 75.8 98.2"
  d''16\mf([ b' d'' b' d'' b'] c''[ e''^4 c'' e''^4 c'' e''^4]) |
  d''16([ b' d'' b' c'' e''^4] d''[\< b' d'' g'' b''8])\! |
  a'16^0\f([ c'' e''^4 d'' e''^4 d''] c''[\< fis'' b'' a'' b'' a''])\! |
  g''16([ d''^3 b'^1 g'] d'_0[ b] g8) r8 r8 \bar "|."
}

\markup \vspace #0
\noPageBreak
\euterpes-space "33"

\markup \line { \hspace #5.5 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -29.3) \bold \fontsize #0.6 "Nº 18. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
