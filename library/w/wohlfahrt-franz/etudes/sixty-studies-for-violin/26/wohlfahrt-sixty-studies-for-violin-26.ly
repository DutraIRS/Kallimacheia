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


% Page 20 of the scan, upper part: the page number and Study No. 26 with its six lines. No. 27, which begins lower on
% the same page, is in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 21.5)

\paper {
  top-margin = 1.6\mm
  bottom-margin = 0\mm
  left-margin = 13.7\mm
  right-margin = 15.5\mm
  indent = 0
  first-page-number = 20
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { \bold \fontsize #-0.2 "20" " " } % printed page number
  evenHeaderMarkup = \markup \fill-line { \bold \fontsize #-0.2 "20" " " } % printed page number
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.65)) \euterpes-bars "26.6 44.8 62.6 80.5 98.5"
  r8 d''-\tweak extra-offset #'(-2.2 . 0) \mf\downbow^([ b' c''] d''[ b'' g'' e''^0] |
  d''8)[ b'( g' a'^0] b'[ d'' c'' e''^4] |
  d''8)[ b'^( g' b'] d''[ b'' g'' e''^0] |
  d''8)[ b'( g' a'^0] b'[ d'' c'' e''^4] |
  d''8)[ b'^( g' a'^0] b'[ g' d'_0 c'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.03)) \euterpes-bars "23.7 42.4 61.1 79.8 98.4"
  b8)[ d'_4^( c' e'] d'_0[ g' b' e''_4] |
  d''8)[ b'^( g' a'^0] b'[ g' d'_0 c'] |
  b8)[ d'_4^( c' e'] d'_0[ g' b' e''_4] |
  d''8)[ b'^( g' a'^0] b'[ g' d'_0 e''_4] |
  d''8)[ b'^( g'' e''^0] d''[ b' g'' e''^0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.95)) \euterpes-bars "23.6 42.4 61.1 79.7 98.4"
  d''8)[ b'^( g' a'^0] b'[ g' d' e''_4] |
  d''8)[ b'^( g'' e''^0] d''[ b' g'' a''] |
  g''8)[ d''^( b' a''] g''[ d'' b' a''] |
  g''8)[ d''^( b' a''] g''[ d'' b' a''] |
  g''8)[ d''^( b' c''] d''[ b' g' e''^4] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.81)) \euterpes-bars "23.0 41.8 60.4 79.2 97.7"
  d''8)[ b'^( g' a'^0] b'[ g' d'_0 c''] |
  b'8)[ g'_( d'_0 c''] b'[ g' d'_0 c''] |
  b'8)[ g'_( d'_0 fis'] g'[ d' b c'] |
  d'8_4)[ b_( g a] b[ d' g' a'_4] |
  g'8)[ d'_0_( b c'] d'[ g' b' c''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.20)) \euterpes-bars "23.7 42.5 61.0 79.9 98.5"
  b'8)[ g'^( d'_0 fis'] g'[ b' d'' e''^4] |
  d''8)[ b'^( g' a'] b'[ d'' g'' a''] |
  g''8)[ d''^( b' a''] g''[ d'' b' a''] |
  g''8)[ d''^( b' a''] g''[ d'' b'^1 b''] |
  g''8)[ d''^( b' c''] d''[ b' g' e''^4] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.52)) \euterpes-bars "21.1 37.6 54.0 70.1 83.2 90.1 97.7"
  d''8)[ b'^( g' a'^0] b'[ g' d'_0 e''_4] |
  d''8)[ b'^( g' b'] d''[ b' g'' e''^0] |
  d''8)[ b'^( g' b'] d''[ b' g'' b''] |
  g''8)[ d''^( b' g''] d''[ b' g' e''^4] |
  d''8)[ b'^( g' a'^0] b'[ g'_\markup \italic "rit." d' c')] |
  b1~ |
  b4 r r2 \bar "|."
}

\euterpes-space "2.2"
\markup \line { \hspace #5.2 \bold \fontsize #0.6 "Nº 26. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
