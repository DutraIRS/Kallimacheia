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

% Page 6 of the scan, upper part: the page number and Study No. 6 with its eight lines. No. 7, which begins lower on
% the same page, is in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 11.3\mm
  right-margin = 10.2\mm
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
  \key f \major
  \time 2/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.87)) \euterpes-bars "32.7 55.4 78.6 101.2"
  c''16_\tweak extra-offset #'(-0.6 . 1) \f ( b'!) c''-. c''-. d''( cis'') d''-. d''-. |
  c''!16( b'!) c''-. c''-. f''( g'') a''-. f''-. |
  c''16( b'!) c''-. c''-. d''( cis'') d''-. d''-. |
  c''!16( b'!) c''-. c''-. f''( g'') a''-. f''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.32)) \euterpes-bars "29.6 53.6 77.5 101.2"
  bes''16_\tweak extra-offset #'(-0.6 . 1) \f ( a'') bes''-. bes''-. bes''( a'') bes''-. bes''-. |
  bes''16( a'') g''-. f''-. e''^0( f'') g''-. a''-. |
  bes''16( a'') bes''-. bes''-. bes''( a'') bes''-. bes''-. |
  bes''16( a'') g''-. f''-. e''^0(\> d'') bes'-. d''-.\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.79)) \euterpes-bars "30.4 54.1 77.8 101.2"
  c''16_\tweak extra-offset #'(-0.6 . 0.3) \mf ( b'!) c''-. c''-. d''( cis'') d''-. d''-. |
  c''!16( b'!) c''-. c''-. f''( g'') a''-. f''-. |
  c''16( b'!) c''-. c''-. d''( cis'') d''-. d''-. |
  c''!16( b'!) c''-. c''-. f''( g'') a''-. f''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.86)) \euterpes-bars "29.7 54.8 78.7 101.2"
  d''16( cis'') d''-. d''-. g''( a'') bes''-. g''-. |
  a''16( gis'') a''-. f''-. c''!( b'!) d''-. c''-. |
  bes'!16( a'_0) bes'-. bes'-. d''( cis'') d''-. e'-. |
  f'16( e') f'-. a'_4-. g'( fis') g'-. b'!-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.73)) \euterpes-bars "28.1 50.8 74.7 101.2"
  c''16( b'!) c''-. g'-. e'( d'_0) e'-. c'-. |
  f'16( e') f'-. a'_0-. c''( b'!) c''-. a''-. |
  bes''16( a'') bes''-. g''-. a''( gis'') a''-. f''-. |
  g''!16( fis'') g''-. f''!-. e''^4( dis'') e''^4-. d''!-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.28)) \euterpes-bars "28.5 51.5 75.3 101.2"
  c''16( b'!) c''-. e''^0-. g''( fis'') g''-. bes''!^4-. |
  a''16( gis'') a''-. f''!-. f''( e''^0) f''-. d''-. |
  e''16^4( dis'') e''^4-. c''-. d''!( cis'') d''-. b'!-. |
  c''!16( b'!) c''-. c''-. e''^4( dis'') e''^4-. d''!-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.37)) \euterpes-bars "29.7 53.3 77.5 101.2"
  c''16( b'!) c''-. c''-. d''( cis'') d''-. d''-. |
  c''!16( b'!) c''-. c''-. f''( g'') a''-. f''-. |
  d''16( cis'') d''-. d''-. e''^4( dis'') e''^4-. e''-. |
  d''16( cis'') d''-. d''-. g''( a'') bes''-. g''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.81)) \euterpes-bars "32.5 60.2 85.5 101.2"
  a''16( gis'') a''-. f''-. c''( b'!) c''-. f''-. |
  a''16( gis'') a''-. f''-. g''!( fis'') g''-. e''^0-. |
  f''!16( e''^0) f''-. g''-. a''( f'') c''-. a'^0-. |
  f'4~ f'8 r \bar "|."
}

\euterpes-space "1.2"
\markup \line { \hspace #0.5 \bold \fontsize #-0.4 "6" } % printed page number
\euterpes-space "-2.50"
\markup \line { \hspace #6.4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 2.0) \bold \fontsize #0.6 "Nº 6. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
