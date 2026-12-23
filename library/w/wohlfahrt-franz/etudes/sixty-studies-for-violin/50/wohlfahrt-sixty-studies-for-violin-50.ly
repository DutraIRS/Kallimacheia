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


% Study No. 50: page 20 of the scan (the page number, twelve lines and the plate number).

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 15\mm
  right-margin = 11.5\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #6.49 \with-dimensions #'(0 . 0) #'(-6.49 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #6.49 \with-dimensions #'(0 . 0) #'(-6.49 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside

  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.78)) \euterpes-bars "13.6 31.3 50.3 68.6 86.9 104.0"
  \partial 8 d'8^0\downbow( |
  g'8-.^1) g''-.^4^\markup \translate #'(1.6 . -1.5) "__________" a'-. g''-. b'-. g''-. a'-. g''-. |
  g'8-. g''( d'') b'( g') f'!_4( ees') d'( |
  c'8-.) c''-. d'-. c''-. ees'-. c''-. d'-. c''-. |
  c'8-. c''( g') ees'( c') g( c') ees'( |
  d'8) d'( g'_1) b'^( d'') d''( g'') b''( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.49)) \euterpes-bars "24.4 42.6 61.0 82.8 104.0"
  d'''8)[ b''](  d'''8) r r4 r8 d'8_0( |
  g'8^1) g''( g') a'_( b') a'( b') g'( |
  fis'8^1) fis''( fis') g'^( a') g'( a') fis'_1( |
  e'8_1) e''_4( e') fis'( g') fis'( g') e'( |
  d'8) d''( d') e'( fis') e'( fis') d'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.92)) \euterpes-bars "23.7 42.6 61.0 82.8 104.0"
  g'8^1) g''( g') a'( b') a'( b') g'_1( |
  fis'8^1) fis''( fis') g'( a') g'( a') fis'_1( |
  e'8_1) e''_4( e') fis'( g') fis'( g') e'( |
  d'8) b( g) b( d') g'( b') d''_2^( |
  c''8^1) c'''( c'') d''( e'') d''( e'') c''( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.30)) \euterpes-bars "22.6 39.0 55.3 71.6 88.1 104.0"
  b'8^1) b''( b') c''( d'') c''( d'') b'( |
  a'8) a''( a') b'( c'') b'( c'') a'( |
  d''8) fis''( a'') fis''( d'') a'( fis') d'( |
  g'8^1) g''( g') a'_( b') a'( b') g'_1( |
  fis'8^1) fis''( fis') g'^( a') g'( a') fis'_1( |
  e'8) e''_4( e') fis'( g') fis'( g') e'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.67)) \euterpes-bars "22.6 39.6 55.8 73.7 88.7 104.0"
  d'8) d''( d') e'( fis') e'( fis') d'( |
  g'8^1) g''( g') a'( bes') a'( bes') g'_1( |
  fis'8^1) fis''( fis') g'_( a') g'( a') fis'( |
  ees'8_1) ees''( ees') f'!( g') f'( g') ees'( |
  d'8) b( g) b( d') g'( b') d''_2^( |
  c''8^1) c'''( c'') d''( ees'') d''( ees'') c''( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.67)) \euterpes-bars "22.6 38.6 56.3 72.5 88.3 104.0"
  bes'8^1) bes''^4( bes') c''( d'') c''( d'') bes'( |
  a'8) a''( a') bes'( c'') bes'( c'') a'( |
  g'8) bes'( ees'') d''( c'') fis''( bes'') a''( |
  g''8) bes'( ees'') d''( c'') fis''( bes'') a''( |
  g''8) ees''( d'') bes'( g') ees'( d') bes( |
  g8-.) g'-. a-. g'-. bes-. g'-. a-. g'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.81)) \euterpes-bars "22.7 38.6 55.2 70.2 86.8 104.0"
  g8-. bes( d') g'( bes') g'( d') bes( |
  g8-.) g'-. a-. g'-. b!-. g'-. g-. g'-. |
  c'8-. ees'( g') c''( ees'') g'( ees') c'( |
  d'8) g'( b') d''_1^( g'') b''( d''') d''( |
  c'''8) a''( fis''^1) d''( c'') a'( fis') d'( |
  g'8-.^1) g''-. a'-. g''-. b'-. g''-. a'-. g''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.55)) \euterpes-bars "25.7 42.4 58.8 73.7 90.3 104.0"
  g'8-. bes'( cis'') e''( g'') bes''( cis''') g'^1( |
  fis'8-.^1) fis''-. g'-. fis''-. a'-. fis''-. g'-. fis''-. |
  \stemDown fis'8^1 a'( c'') dis''( \stemNeutral fis'') a''( c''') fis'_( |
  \stemUp e'8-._1) e''-. fis'-. e''-. g'-. e''-. fis'-. e''-. \stemNeutral |
  e'8-. g'( bes') cis''^( e'') g''( bes'') e'_( |
  d'8-.) d''-. e'-. d''-. fis'-. d''-. e'-. d''-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.64)) \euterpes-bars "22.5 38.9 55.2 71.6 88.1 104.0"
  d'8-. fis'( a') d''_1^( fis'') a''( d''') d'^2_( |
  c'8-._1) c''-. d'-. c''-. e'-. c''-. d'-. c''-. |
  \set fingeringOrientations = #'(left)
  c'8-. e'( g') c''^( e'') g''( c''') <c'-1>_( |
  <b-1>8-.) b'-. c'-. b'-. d'-. b'-. c'-. b'-. |
  b8-.^1 d'( g') b'^( d'') g''( b'') b^1_( |
  a8-.^1) a'-._4 b-. a'-. c'-. a'-. b-. a'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.10)) \euterpes-bars "22.6 39.0 55.3 71.7 88.1 104.0"
  a8-. c'( fis') a'( c'') fis''( a'') a( |
  g8-.) g'-. a-. g'-. b-. g'-. a-. g'-. |
  g8-. b( d') g'^( b') d''^1( g'') b''( |
  d'''8) c'''( a'') fis''^1( d'') c''( a') d'( |
  g'8_3) b( d') g'^( b') d''^1( g'') b''( |
  d'''8) c'''( a'') fis''^1( d'') c''( a') d'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.94)) \euterpes-bars "22.6 39.1 55.4 71.6 88.2 104.0"
  g'8-.^1) g''-. a'-. g''-. b'-. g''-. a'-. g''\upbow( |
  g'8-.) g-.\downbow a'-._2\upbow g-. b'-._3 g-. a'-. g\downbow( |
  g'8-.) g''-. a'-. g''-. b'-. g''-. a'-. g''( |
  g'8) g-. a'-. g-. b'-. g-. a'-. g( |
  g'8) d'_0( g') b'^( d'') fis''( b'') a''( |
  g''8) d''( b') g'( fis') d'( e') fis'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.72)) \euterpes-bars "23.9 41.2 57.7 75.3 91.9 104.0"
  g'8) d'( g') b'^( d'') fis''( b'') a''( |
  g''8) d''( b') g'( fis') e'( fis') d'( |
  g'4_1) a'8-. g-. b'-. g-. a'-. g-. |
  g'8-. g-. a'-. g-. b'-. g-. a'-. g-. |
  g'8-. g( b) d'( \stemUp g') g'_1( b') d''^( \stemNeutral |
  g''8) r r4 r2 \bar "|."
}

\euterpes-space "1"
\markup \line { \hspace #0 \bold \fontsize #0.1 "20" } % printed page number
\euterpes-space "-1"
\markup \line { \hspace #8 \bold \fontsize #0.2 "Nº50. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

