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

% Page 9 of the scan: the page number, Study No. 12 with its ten lines and the plate number at the foot of the page.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 15.0\mm
  right-margin = 11.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #4 \with-dimensions #'(0 . 0) #'(-4 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #4 \with-dimensions #'(0 . 0) #'(-4 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key ees \major
  \time 3/8
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.17)) \euterpes-bars "22.3 32.9 43.6 55.0 65.9 76.9 88.0 97.7"
  ees'8[_\tweak extra-offset #'(-1.2 . 1) \f -> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( g'')] | ees''8[->^4 bes'( g')] |
  ees'8[-> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( d'')] | c''8[-> aes'_4( ees')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.53)) \euterpes-bars "19.6 31.3 42.8 53.7 64.6 75.5 87.5 97.7"
  c'8[-> ees'( aes')] | c''8[-> ees''( c'')] | bes'8[-> ees''( g'')] | bes''8[-> g''( ees'')] |
  d''8[-> g''( f'')] | ees''8[->^4 c''( a'!^0)] | bes'8[-> f'( d'_0)] | bes8[-> c'( d'_0)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.89)) \euterpes-bars "19.6 31.2 42.7 53.4 64.6 75.4 87.4 97.6"
  ees'8[-> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( g'')] | ees''8[->^4 bes'( g')] |
  ees'8[-> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( d'')] | c''8[-> aes'_4( ees')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.25)) \euterpes-bars "19.5 31.1 42.5 53.5 64.5 75.6 87.3 97.6"
  c'8[-> ees'( c')] | bes8[-> ees'( g')] | c''8[->^2 ees''^4( c'')] | bes'8[-> ees''^4( g'')] |
  bes''8[-> bes'( c'')] | d''8[-> c''( d'')] | ees''8[->^4 bes'( g')] | ees'8[-> d'_0( ees')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.7)) \euterpes-bars "19.5 31.0 42.4 53.3 64.4 75.5 87.1 97.4"
  f'8[-> bes'( d'')] | f''8[-> bes''( g'')] | f''8[-> ees''^4( c'')] | d''8[^> d'_0( ees')] |
  f'8[-> bes'( d'')] | f''8[-> bes''( g'')] | f''8[-> ees''^4( c'')] | bes'8[-> g''( f'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.89)) \euterpes-bars "19.4 31.0 42.2 53.2 64.4 75.5 87.0 97.3"
  ees''8[->^4 d''( c'')] | d''8[-> g''( f'')] | ees''8[->^4 d''( c'')] | d''8[-> ees''^4( d'')] |
  c''8[-> bes'( a'!^0)] | bes'8[-> ees''^4( d'')] | c''8[-> bes'( a'!)] | bes'8[-> c''( bes')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.17)) \euterpes-bars "19.3 30.8 42.1 53.1 64.3 75.4 87.0 97.3"
  aes'!8[->_4 g'( f')] | g'8[-> c''( bes')] | aes'8[->_4 g'( f')] | g'8[-> c''( bes')] |
  a'!8[^0-> d''( c'')] | bes'8[-> d''( g'')] | f''8[-> g''( a''!)] | bes''8[-> d''( g'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.4)) \euterpes-bars "19.3 30.6 42.0 53.0 64.3 75.5 86.7 97.2"
  f''8[-> g''( a''!)] | bes''8[-> g''( f'')] | ees''8[->^4 d''( c'')] | bes'8[-> g'( f')] |
  ees'8[-> d'_0( c')] | bes8[-> a!( bes)] | d'8[->_0 f'( aes'!_4)] | d''8[->^3 c''( bes')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.8)) \euterpes-bars "19.1 30.5 41.9 53.0 64.2 75.4 86.8 97.1"
  aes'8[->^4 g'( f')] | ees'8[-> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( g'')] |
  ees''8[->^4 bes'( g')] | ees'8[-> bes( g)] | bes8[-> ees'( g')] | bes'8[-> ees''^4( d'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.03)) \euterpes-bars "18.1 27.8 37.7 47.5 57.3 66.9 77.0 86.4 96.9"
  c''8[-> aes'_4( ees')] | c'8[-> ees'( aes'_4)] | c''8[-> ees''^4( c'')] | bes'8[-> ees''^4( g'')] | bes''8[-> g''( ees''^4)] |
  aes''8[->^3 f''( d'')] | bes'8[-> c''( d'')] | ees''8[->^4 bes'( g')] | ees'8 r r \bar "|."
}

\euterpes-space "2"
\markup \fill-line { \null \bold \fontsize #-0.4 "9" } % printed page number
\euterpes-space "2.10"
\markup \line { \hspace #8.4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -2.9) \bold \fontsize #0 "Nº 12. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
