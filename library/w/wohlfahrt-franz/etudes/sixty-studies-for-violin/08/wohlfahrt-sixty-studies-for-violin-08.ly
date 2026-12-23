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

% Page 7 of the scan, middle part: Study No. 8 with its three lines. Nos. 7 and 9 on the same page are in their own
% files.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 14.7\mm
  right-margin = 13.4\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key a \minor
  \time 3/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.61)) \euterpes-bars "12.1 19.2 28.1 37.1 47.0 57.0 63.1 69.4 75.6 82.2 89.9 97.7"
  e'2.\downbow_\tweak extra-offset #'(-0.5 . 1.2) \p ( |
  f'2.) |
  \slurUp e'2(\< a'4_0 |
  c''2 e''4^4)\! | \slurNeutral
  d''2( e''8^4 d'' |
  c''2\> d''8 c'')\! |
  b'2.(\< |
  e''2.^4)\! |
  e'2._\tweak extra-offset #'(0 . 1.2) \p ( |
  f'2.) |
  \slurUp e'2(\< a'4_0 |
  c''2 d''4)\! | \slurNeutral
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.49)) \euterpes-bars "7.6 18.4 24.6 34.9 43.9 59.3 69.8 80.0 88.5 97.7"
  e''2.^4_\tweak extra-offset #'(0 . 0.9) \f ( |
  d''4 a'_0 b') |
  c''2.~ |
  c''4 r r |
  e''2^4_\tweak extra-offset #'(0 . 0.9) \mf ( b'4 |
  c''4 d''8 c'' b' a'^0) |
  b'2(\< e''4^0 |
  gis''2 b''4)\! |
  a''2(\> fis''4 |
  cis''2 dis''4)\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.81)) \euterpes-bars "9.3 16.9 24.9 32.8 43.7 54.7 66.7 78.3 85.4 97.7"
  e''2.^4~\< |
  e''2.\! |
  e'2._\tweak extra-offset #'(0 . 1.2) \p ( |
  f'2.) |
  \slurUp e'2(\< a'4_0 |
  c''2 d''4)\! | \slurNeutral
  e''4^4^>\f f'^> e'^> |
  d'4_0^> c'^> b^> |
  a2.~^>\> |
  a4\! r r \bar "|."
}

\markup \vspace #20
\euterpes-space "7.5"

\markup \line { \hspace #2.8 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 13.2) \bold \fontsize #0.6 "Nº 8. Largo." }

\score {
  \new Staff \study
  \layout { }
}
