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

% Page 15 of the scan: the page number, Study No. 20 with its eleven lines and the plate number at the foot.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 10.6\mm
  right-margin = 12.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #1.57 \with-dimensions #'(0 . 0) #'(-1.57 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #1.57 \with-dimensions #'(0 . 0) #'(-1.57 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \minor
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \partial 4.
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.37)) \euterpes-bars "18.8 32.5 46.6 59.2 73.8 86.8 98.8"
  d''8\downbow[\f\<( cis''-> d''] |
  ees''4.^4\!) d''8[\<( cis'' d''] |
  ees''4.^4\!) d''8[\<( cis'' d''] |
  ees''4.^4\!) d''8[\<( bes' g'] |
  fis'4.\!) d''8[\<( cis'' d''] |
  ees''4.^4\!) d''8[\<( cis'' d''] |
  ees''4.^4\!) d''8[( cis'' d''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.12)) \euterpes-bars "20.0 33.7 47.3 60.6 73.6 86.7 98.8"
  ees''4.) d''8[( c''! a'^0] |
  bes'4.) d''8[( g'' bes''] |
  a''4.) a'8^0[( c'' ees''^4] |
  d''4.) bes'8[( g' d'_0] |
  c'4.) a8[( d'_4 c'] |
  bes4.) g'8[( bes' ees''^4] |
  d''4.) fis''8[( g'' a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.57)) \euterpes-bars "19.8 33.2 46.5 59.6 73.1 86.2 98.9"
  bes''4.) a''8[( g'' ees''^4] |
  d''4.) c''8[( bes' a'^0] |
  bes'4.) bes'8[( d'' g''] |
  f''!4.) c''8[( d'' ees''^4] |
  d''4.) bes'8[( d'' g''] |
  f''4.) c''8[( d'' ees''^4] |
  d''4.) d'8_0[( ees' f'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.49)) \euterpes-bars "19.8 32.8 46.5 59.3 72.9 85.3 98.7"
  g'4.) \slurUp g'8[( fis' g'] |
  bes'4.) \slurNeutral a'8^0[( bes' c''] |
  d''4.) fis''8[( g'' a''] |
  bes''4.) d''8[( bes' g'] |
  fis'4.) d'8[( e'! fis'] |
  g'4.) g8[( bes c'] |
  d'4._4) d'8_0[( e'! fis'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.93)) \euterpes-bars "19.1 32.6 45.9 51.0 62.9 74.7 86.1 98.9"
  g'4.) fis'8[^( g' bes'] |
  d''4.) ees''8^4[( d'' cis''] |
  d''4.)_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic { "riten." \hspace #2 "-" } ees''8^4[( d'' cis''] |
  d''2.)~ |
  d''4._\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic "-" d''8[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic "a tempo" ( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( bes' g'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.79)) \euterpes-bars "19.2 32.4 45.0 58.3 71.8 85.0 98.8"
  fis'4.) d'8_0[( fis' g'] |
  a'4._4) fis'8[^( a'_0 bes'_1] |
  c''4.) a'8[( c'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  bes''4.) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.35)) \euterpes-bars "19.1 32.9 47.0 60.4 74.4 86.8 98.8"
  ees''4.^4) d''8[( bes' g'] |
  fis'4.) d'8[( fis' g'] |
  a'4._4) fis'8[^( a'_0 bes'] |
  c''4.) a'8[( c'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  bes''4.) bes''8[( a'' g''] |
  f''4.) g''8[( f'' g''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.98)) \euterpes-bars "19.6 33.2 46.5 59.9 73.2 86.3 99.0"
  f''4.) bes''8[( a'' g''] |
  f''4.) g''8[( f'' g''] |
  f''4.) d''8[( c'' bes'] |
  a'4._0) g'8[( f' ees'] |
  g'4.) f'8[( ees' d'_0] |
  f'4.) ees'8[( g a] |
  bes4.) a8[( bes c'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.74)) \euterpes-bars "19.6 32.2 45.6 58.7 72.1 85.5 98.8"
  d'4._4) d'8_0[^( fis' a'_0] |
  d''4.) d'8[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic { "riten." \hspace #1.8 "-" } ^( g' bes'] |
  d''4.) ees''8^4[( d'' cis''] |
  d''4.)_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic "-" d''8[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.6 . -1.1) \italic "a tempo" ( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( bes' g'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.34)) \euterpes-bars "20.4 33.7 47.2 59.7 71.8 84.6 98.6"
  fis'4.) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( cis'' d''] |
  ees''4.^4) d''8[( c''! a'^0] |
  g'4.) bes'8[^( a' bes'] |
  d''4.) g''8[( fis'' g''] |
  bes''4.) bes'8[^( a'_0 bes'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.96)) \euterpes-bars "19.2 32.8 45.4 57.9 64.3 77.3 84.0 98.8"
  d''4.) g''8[( fis'' g''] |
  bes''4.) g''8[( fis'' g''] |
  bes''4.) bes'8[^( a'_0 bes'] |
  d''4.) d'8_0[\<( ees' d'] |
  g'2.)~^\markup \italic "molto riten." |
  g'4.\! bes8[-\tweak extra-offset #'(-0.6 . 2) \p\>( d'_4 bes] |
  g2.)~ |
  g4\! r r \bar "|."
}

\euterpes-space "1.6"
\markup \line { \hspace #97.4 \bold \fontsize #-0.4 "15" } % printed page number
\euterpes-space "-1.6"

\markup \vspace #0
\euterpes-space "-0.10"
\markup \line { \hspace #6.4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 0.8) \with-dimensions #'(0 . 20) #'(0 . 1.5) \translate #'(0 . 2) \bold \fontsize #0.6 "Nº 20. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
