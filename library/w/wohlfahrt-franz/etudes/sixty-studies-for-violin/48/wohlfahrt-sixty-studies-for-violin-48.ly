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


% Study No. 48: the upper seven lines of page 18 of the scan, with the page number. No. 49 begins below on the same
% page and is in its own file.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 14.3\mm
  right-margin = 11.8\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.99)) \euterpes-bars "25.3 44.9 64.6 84.5 104.0"
  c'8-\tweak extra-offset #'(-3 . 1.6) \mf e'_( g') b'_1^( c''^1) e''^( g'') b''^( |
  c'''8) g''^( e'') c''^1^( b'^1) g'_( f') d'_( |
  c'8) e'_( g') b'_1^( c''^1) e''^( g'') b''^( |
  c'''8) g''^( e'') c''^1^( b'^1) g'_( f') d'_( |
  c'8) e'_( g') b'_1^( c''^1) e''^( g'') c'''^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.49)) \euterpes-bars "28.2 52.7 77.9 104.0"
  bes''8) g''^( c''') bes''^( a'') f''^( c'') a'^( |
  g'8) c''^( e'') g''^( c''') b''!^( a'') b''^( |
  c'''8) g''^( e'') c''^1^( b'^1) g'_( f') d'_( |
  c'8) e'_( g') b'_1^( c''^1) e''^( g'') c'''^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.62)) \euterpes-bars "24.7 44.1 64.1 83.7 104.0"
  a''8) d'''^4^( c'''^4) a''^( f'') c''^( a') f' |
  c'8 e'_( g') b'^( c'') e''^( g'') c'''^( |
  a''8) d'''^4^( c'''^4) a''^( f'') c''^( a') f'^1^( |
  e'8_1) g'_( c'') b'_( a') d''^( f'') a''^( |
  g''8) e''^( c'') g'_( f') d'_( b) g_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.09)) \euterpes-bars "29.2 54.9 79.1 104.0"
  c'8) g_( c') e'_( g') fis'_( g') a'_4_( |
  g'8) fis'_( g') a'_4_( g') f'!_( e') d'_( |
  c'8) e'_( g') b'_1^( c''^1) e''^( g'') b''^( |
  c'''8) g''^( e'') c''^1^( b'^1) g'_( f') d'_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.42)) \euterpes-bars "26.3 47.0 66.3 85.6 104.0"
  c'8) e'_( g') b'^1^( c''^1) e''^( g'') b''^( |
  c'''8) g''^( e'') c''^1^( b'^1) g'_( f') d'_( |
  c'8) e'_( g') b'_1^( c''^1) e''^( g'') c'''^( |
  bes''8) g''^( c''') bes''^( a'') f''^( c'') a'^( |
  g'8) c''^( e'') g''^( c''') b''!^( a'') b''^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.84)) \euterpes-bars "30.2 54.5 79.4 104.0"
  c'''8) c''^( e'') g''^( c''') b''^( a'') b''^( |
  c'''8) e''^( g'') c'''^( b'') g''^( a'') b''^( |
  c'''8) e''^( g'') c'''^( b'') g''^( a'') b''^( |
  c'''8) g''^( b'') g''^( c''') g''^( b'') g''^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.70)) \euterpes-bars "26.6 48.1 69.3 91.0 104.0"
  c'''8) g''^( b'') g''^( c''') g''^( b'') g''^( |
  c'''8) g''^( e'') c''^1^( b'^1) f''^4^( d''^3) b'^( |
  c''8) g'_( e') c'_( b) g_( a) b_( |
  c'8) e'_( g') b'^1^( c''^1) e''^( g'') c'''^( |
  c''4) r4 r2 \bar "|."
}

\markup \line { \hspace #0 \bold \fontsize #0.1 "18" \hspace #0.6 \bold \fontsize #0.2 "Nº48. Allegretto." } % printed page number

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

