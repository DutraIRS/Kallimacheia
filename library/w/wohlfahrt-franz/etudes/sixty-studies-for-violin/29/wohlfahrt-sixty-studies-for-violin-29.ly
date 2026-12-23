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


% Page 22 of the scan: the page number, Study No. 29 with its twelve lines and the plate number. Every bar is an
% accented quarter tied into a slurred run of sixteenths up, then a slurred run down.

#(set-default-paper-size "letter")
#(set-global-staff-size 20.5)

\paper {
  top-margin = 5.6\mm
  bottom-margin = 0\mm
  left-margin = 16.6\mm
  right-margin = 11\mm
  indent = 0
  first-page-number = 22
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { \bold \fontsize #0.2 "22" " " } % printed page number
  evenHeaderMarkup = \markup \fill-line { \bold \fontsize #0.2 "22" " " } % printed page number
  oddFooterMarkup = \markup \raise #5.62 \with-dimensions #'(0 . 0) #'(-5.62 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
  evenFooterMarkup = \markup \raise #5.62 \with-dimensions #'(0 . 0) #'(-5.62 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key a \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.04)) \euterpes-bars "34.4 57.4 80.1 104.2"
  a4-\tweak extra-offset #'(-2 . 3.7) \f^>_(_~ a16[ cis' e' a'_4]) a'16_([ e' cis' a]) |
  cis'4^>_(_~ cis'16[ e' a'_0 cis'']) cis''16_([ a' e' cis']) |
  e'4^>_(_~ e'16[ a'_0 cis'' e''_4]) e''16_([ cis'' a' e']) |
  a'4_0^>^(_~ a'16[ cis'' e''^0 a'']) a''16^([ e''^0 cis'' a'^0]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.61)) \euterpes-bars "32.0 55.8 79.2 104.2"
  fis'4^>^(_~ fis'16[ a' d'' fis'']) fis''16^([ d'' a' fis']) |
  e'4^>_(_~ e'16[ a' cis'' e''_4]) e''16_([ cis'' a' e']) |
  d'4_0^>_(_~ d'16[ gis' b' d'']) d''16_([ b' gis' d']) |
  cis'4^>_(_~ cis'16[ e' a'_0 cis'']) cis''16_([ a' e' cis']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.58)) \euterpes-bars "32.1 55.9 79.3 104.1"
  b4^>_(_~ b16[ e' gis' b']) b'16_([ gis' e' b]) |
  e'4^>_(_~ e'16[ gis' b' e''_4]) e''16_([ b' gis' e']) |
  gis'4^>^(_~ gis'16[ b' e''^0 gis'']) gis''16^([ e'' b' gis']) |
  fis'4^>^(_~ fis'16[ a' dis''^3 fis'']) fis''16^([ dis''^3 a'^0 fis']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.68)) \euterpes-bars "32.0 55.7 79.3 104.2"
  e'4^>_(_~ e'16[ gis' b' e''_4]) e''16_([ b' gis' e']) |
  gis'4^>^(_~ gis'16[ b' e''^0 gis'']) gis''16^([ e'' b' gis']) |
  b'4^>^(^~ b'16[ e'' gis'' b'']) b''16^([ gis'' e''^0 b']) |
  d'4_0^>_(_~ d'16[ e' gis' fis']) e'16_([ d'_0 cis' b]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.78)) \euterpes-bars "32.0 55.7 79.3 104.2"
  a4^>_(_~ a16[ cis' e' a'_4]) a'16_([ e' cis' a]) |
  cis'4^>_(_~ cis'16[ e' a'_0 cis'']) cis''16_([ a' e' cis']) |
  e'4^>_(_~ e'16[ a' cis'' e''_4]) e''16_([ cis'' a' e']) |
  g'!4^>^(_~ g'16[ cis''^2 e'' g''!]) g''16^([ e''^0 cis'' g']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.88)) \euterpes-bars "32.1 55.7 79.2 104.3"
  fis'4^>^(_~ fis'16[ a'^0 d'' fis'']) fis''16^([ d'' a'^0 fis']) |
  b'4^>^(^~ b'16[ d'' fis'' b'']) b''16^([ fis'' d'' b']) |
  gis'4^>^(_~ gis'16[ b' e''^0 gis'']) gis''16^([ e'' b' gis']) |
  e'4^>_(_~ e'16[ gis' b' e''_4]) e''16_([ b' gis' e']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.18)) \euterpes-bars "32.1 55.8 79.3 104.3"
  a'4_0^>^(_~ a'16[ cis'' e''^0 a'']) a''16^([ e'' cis'' a']) |
  gis'4^>^(_~ gis'16[ cis''^2 e'' gis'']) gis''16^([ e''^0 cis'' gis']) |
  fis'4^>^(_~ fis'16[ b' d'' fis'']) fis''16^([ d'' b' fis']) |
  b'4^>^(^~ b'16[ d'' fis'' b'']) b''16^([ fis'' d'' b']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.03)) \euterpes-bars "30.9 54.7 78.3 103.2"
  a'4_0^>^(_~ a'16[ cis'' e''^0 a'']) a''16^([ e'' cis'' a']) |
  gis'4^>^(_~ gis'16[ b' d'' gis'']) gis''16^([ d'' b' gis']) |
  a'4_0^>^(_~ a'16[ cis'' e'' a'']) a''16^([ e'' cis'' a']) |
  e'4^>_(_~ e'16[ a'_0 cis'' e''_4]) e''16_([ cis'' a'_0 e']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.76)) \euterpes-bars "30.3 54.0 77.6 102.4"
  fis'4^>^(_~ fis'16[ b'^1 d'' fis''^1]) fis''16^([ d'' b' fis']) |
  gis'4^>^(_~ gis'16[ b' d'' gis'']) gis''16^([ d'' b' gis']) |
  a'4_0^>^(_~ a'16[ cis'' e''^0 a'']) a''16^([ e'' cis'' a']) |
  e'4^>_(_~ e'16[ a' cis'' e''_4]) e''16_([ cis'' a'_0 e']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.57)) \euterpes-bars "30.3 54.0 77.8 102.4"
  fis'4^>^(_~ fis'16[ b' d'' fis'']) fis''16^([ d'' b' fis']) |
  gis'4^>^(_~ gis'16[ b' d'' gis'']) gis''16^([ d'' b' gis']) |
  a'4_0^>^(_~ a'16[ cis'' e''^0 a'']) a''16^([ e'' cis'' a']) |
  fis'4^>^(_~ fis'16[ a'^0 cis'' fis'']) fis''16^([ cis'' a' fis']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.26)) \euterpes-bars "38.1 70.5 102.6"
  e'4^>_(_~ e'16[ a' cis'' e''_4]) e''16_([ cis'' a' e']) |
  cis'4^>_(_~ cis'16[ e' a'_0 cis''_2]) cis''16_([ a' e' cis']) |
  a4^>_(_~ a16[ cis' e' a'_4]) a'16_([ e' cis' a]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.42)) \euterpes-bars "33.6 61.4 88.2 102.1"
  fis'4^>^(_~ fis'16[ a'^0 cis''^2 fis'']) fis''16^([ cis'' a' fis']) |
  e'4^>_(_~ e'16[ a'_0 cis'' e''_4]) e''16_([ cis'' a' e']) |
  cis'4^>_(_~ cis'16[ e' a'_0 cis'']) cis''16_([ a'_0 e' cis']) |
  a4 r r \bar "|."
}

\euterpes-space "2.9"
\markup \line { \hspace #8.1 \bold \fontsize #0.6 "Nº 29. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
