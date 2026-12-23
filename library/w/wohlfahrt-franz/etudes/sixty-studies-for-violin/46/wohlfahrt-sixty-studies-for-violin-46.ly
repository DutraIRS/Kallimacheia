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


% Study No. 46: page 16 of the scan (the page number, twelve lines and the plate number). The quavers are triplets
% throughout; the print numbers only the first two groups.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 16.5\mm
  right-margin = 10.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #6.35 \with-dimensions #'(0 . 0) #'(-6.35 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #6.35 \with-dimensions #'(0 . 0) #'(-6.35 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key a \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \override TupletBracket.bracket-visibility = ##f
  \tupletUp
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.99)) \euterpes-bars "39.5 58.6 85.1 104.0"
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis') } \override TupletNumber.stencil = ##f \tuplet 3/2 { e'_( dis' e' } \tuplet 3/2 { a'_4 gis' a'_4) } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { e''^4 dis'' e''^4) } a''2 |
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { d'_4 cis' d'_4) } \tuplet 3/2 { fis'_( eis' fis' } \tuplet 3/2 { a'_4 gis' a'_4) } |
  \tuplet 3/2 { d''8^( cis'' d'' } \tuplet 3/2 { fis'' eis'' fis'') } a''2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.66)) \euterpes-bars "32.1 55.3 79.1 104.0"
  \tuplet 3/2 { gis''8^( fis'' gis'' } \tuplet 3/2 { e'' fis'' gis'') } \tuplet 3/2 { a''^( e''^0 a''^1 } \tuplet 3/2 { cis''' a'' cis''') } |
  \tuplet 3/2 { e'''8^\markup { \hspace #0.4 \lower #0.5 \bold \fontsize #-2.6 "40" }^( e''^0 fis'' } \tuplet 3/2 { gis'' fis'' gis'') } \tuplet 3/2 { a''^( e'' a''^1 } \tuplet 3/2 { cis''' a'' cis''') } |
  \tuplet 3/2 { e'''8^0^( e''^0 fis'' } \tuplet 3/2 { gis'' fis'' e'') } \tuplet 3/2 { a''^( e''^0 cis'' } \tuplet 3/2 { e''^4 cis'' a') } |
  \tuplet 3/2 { e'8^( gis' b' } \tuplet 3/2 { e''^4 b' gis') } \tuplet 3/2 { e'_( fis' e' } \tuplet 3/2 { d' cis' b) } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.98)) \euterpes-bars "36.5 54.7 82.9 104.0"
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis') } \tuplet 3/2 { e'_( dis' e' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { e''^4 dis'' e'') } a''2 |
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis') } \tuplet 3/2 { fis'_( eis' fis' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { fis'' eis'' fis'') } a''2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.56)) \euterpes-bars "33.1 57.7 82.7 104.0"
  \tuplet 3/2 { b'8^( ais' b' } \tuplet 3/2 { dis'' fis'' a'') } \tuplet 3/2 { gis''^( fisis'' gis'' } \tuplet 3/2 { cis'''^3 b'' ais'') } |
  \tuplet 3/2 { b''8^( dis''' cis''' } \tuplet 3/2 { b'' a''! fis''^3) } \tuplet 3/2 { e''^( gis'' fis'' } \tuplet 3/2 { e'' dis'' cis''^2) } |
  \tuplet 3/2 { b'8^( ais' b' } \tuplet 3/2 { dis'' fis'' a'') } \tuplet 3/2 { gis''^( fisis'' gis'' } \tuplet 3/2 { b''^2 ais'' b'') } |
  \tuplet 3/2 { dis'''8^( a''! cis''' } \tuplet 3/2 { b'' a'' fis''^3) } \tuplet 3/2 { e''^( dis'' fis'' } \tuplet 3/2 { e'' gis'' b'') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.51)) \euterpes-bars "33.6 58.8 80.2 104.0"
  \tuplet 3/2 { e'''8^0^( cis'''^3 ais'' } \tuplet 3/2 { fis''^3 eis'' fis'') } \tuplet 3/2 { gis''^( fis'' dis'' } \tuplet 3/2 { fis'' b'' dis''') } |
  \tuplet 3/2 { e'''8^0^( cis''' ais'' } \tuplet 3/2 { fis''^3 eis'' fis'') } \tuplet 3/2 { gis''^( fis'' dis'' } \tuplet 3/2 { fis'' b'' dis''') } |
  e'''4^0 \tuplet 3/2 { e''8^2^( dis'' e'' } \tuplet 3/2 { g''! fis'' g'' } \tuplet 3/2 { b'' ais'' b'') } |
  e'''4^0 \tuplet 3/2 { e''8^2^( dis'' e'' } \tuplet 3/2 { g''! fis'' g'' } \tuplet 3/2 { c'''! b'' c''') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.09)) \euterpes-bars "27.7 50.9 76.2 104.0"
  e'''4^0 \tuplet 3/2 { e''8^2^( dis'' e'' } \tuplet 3/2 { g''! fis'' g'' } \tuplet 3/2 { b'' ais'' b'') } |
  \tuplet 3/2 { e'''8^0^( cis'''!^3 ais''^1 } \tuplet 3/2 { g''!^4 e'' cis''^2) } \tuplet 3/2 { ais'_( e'_4 fis' } \tuplet 3/2 { g'! fis' e') } |
  \tuplet 3/2 { dis'8_( fis' a' } \stemUp \tuplet 3/2 { cis'' b' ais') } \stemNeutral \tuplet 3/2 { b'^( dis''^1 fis'' } \tuplet 3/2 { b'' ais'' b'') } |
  \tuplet 3/2 { c'''!8^3^( b'' a''! } \tuplet 3/2 { fis''^3 dis'' b'^3) } \stemUp \tuplet 3/2 { c''!_( b' ais' } \stemNeutral \tuplet 3/2 { b' c'' dis'_2) } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.53)) \euterpes-bars "30.4 54.0 78.7 104.0"
  \tuplet 3/2 { e'8_3_( dis' e' } \tuplet 3/2 { gis' cis'' b') } \tuplet 3/2 { a'^( gis' a' } \tuplet 3/2 { dis'' gis'' fis'') } |
  \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { gis' cis'' b') } \tuplet 3/2 { a'^( gis' a' } \tuplet 3/2 { dis'' gis'' fis'') } |
  \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { b' gis' b' } \tuplet 3/2 { e'' dis'' e'' } \tuplet 3/2 { f''! e'' dis'') } |
  \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { b' gis' b' } \tuplet 3/2 { e'' dis'' e'' } \tuplet 3/2 { f''! e'' dis'') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.41)) \euterpes-bars "33.5 58.4 85.8 104.0"
  \tuplet 3/2 { e''8^( dis'' e'' } \tuplet 3/2 { f''! e'' dis'' } \tuplet 3/2 { e'' dis'' e'' } \tuplet 3/2 { f'' e'' dis'') } |
  \tuplet 3/2 { e''8^( b'^1 gis' } \tuplet 3/2 { e' dis' e' } \tuplet 3/2 { gis' fis' e' } \tuplet 3/2 { d'! cis' b) } |
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis' } \tuplet 3/2 { e' dis' e' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { e''^4 dis'' e'' } a''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.79)) \euterpes-bars "35.1 52.8 78.3 104.0"
  \tuplet 3/2 { a8^( gis a } \tuplet 3/2 { d'_4 cis' d' } \tuplet 3/2 { fis' eis' fis' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { d''8^( cis'' d'' } \tuplet 3/2 { fis'' eis'' fis'' } a''2) |
  \tuplet 3/2 { gis''8^( fis'' gis'' } \tuplet 3/2 { e'' fis'' gis'') } \tuplet 3/2 { a''^( e'' a''^1 } \tuplet 3/2 { cis''' a'' cis''') } |
  \tuplet 3/2 { e'''8^0^( e''^0 fis'' } \tuplet 3/2 { gis'' fis'' gis'') } \tuplet 3/2 { a''^( e'' a''^1 } \tuplet 3/2 { cis''' a'' cis''') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.47)) \euterpes-bars "33.4 58.8 85.4 104.0"
  \tuplet 3/2 { e'''8_0^( e''_0 fis'' } \tuplet 3/2 { gis'' fis'' e'') } \tuplet 3/2 { a''^( e'' cis'' } \tuplet 3/2 { e''^4 cis'' a') } |
  \tuplet 3/2 { e'8^( gis' b' } \tuplet 3/2 { e''^4 b' gis') } \tuplet 3/2 { e'_( fis' e' } \tuplet 3/2 { d' cis' b) } |
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis' } \tuplet 3/2 { e' dis' e' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { e''^4 dis'' e'' } a''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.42)) \euterpes-bars "32.7 50.2 77.6 104.0"
  \tuplet 3/2 { a8_( gis a } \tuplet 3/2 { cis' bis cis' } \tuplet 3/2 { fis' eis' fis' } \tuplet 3/2 { a'_4 gis' a') } |
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { fis'' eis'' fis'' } a''2) |
  \tuplet 3/2 { e'8_( dis' e' } \tuplet 3/2 { a'_4 gis' a') } \tuplet 3/2 { cis''^( bis' cis'' } \tuplet 3/2 { e''^4 dis'' e'') } |
  \tuplet 3/2 { a''8^( gis'' a''^1 } \tuplet 3/2 { cis''' bis'' cis''') } \tuplet 3/2 { a''^3^( gis'' a'' } \tuplet 3/2 { e''^4 dis'' e'') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.05)) \euterpes-bars "35.4 56.5 78.0 92.1 104.0"
  \tuplet 3/2 { cis''8^( bis' cis'' } \tuplet 3/2 { a'_4 gis' a') } \tuplet 3/2 { e'_( dis' e' } \tuplet 3/2 { cis' bis cis') } |
  \tuplet 3/2 { a8^( cis' e' } \tuplet 3/2 { a' cis'' e'' } \tuplet 3/2 { a'' e'' cis'' } \tuplet 3/2 { a' e' cis') } |
  \tuplet 3/2 { a8^( cis' e' } \tuplet 3/2 { a' cis'' e'' } \tuplet 3/2 { a'' e'' cis'' } \tuplet 3/2 { a' e' cis') } |
  a4 r8 <a a'>8\upbow <a a'>4 <a a'>4 |
  <a a'>4 r4 r2 \bar "|."
}

\markup \line { \hspace #0 \bold \fontsize #0.1 "16" } % printed page number
\noPageBreak
\euterpes-space "-1"
\markup \line { \hspace #9.3 \bold \fontsize #0.2 "Nº46. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

