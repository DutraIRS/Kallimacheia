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


% Study No. 54: page 23 of the scan (the page number, twelve lines and the plate number).

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 10.9\mm
  right-margin = 15.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #5.91 \with-dimensions #'(0 . 0) #'(-5.91 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #5.91 \with-dimensions #'(0 . 0) #'(-5.91 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key d \major
  \time 6/8
  \override Fingering.avoid-slur = #'outside

  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.10)) \euterpes-bars "32.1 54.5 78.4 104.0"
  a8\downbow_1_(_\markup \translate #'(1.4 . 1.7) \bold \fontsize #-6 "_________________" bes16_2 b c' cis' d'_4 a d'_0 fis' a'8_4) |
  bes'16^( a' b' a' cis'' a' d'' a' d'' fis'' a''8) |
  a'8^( bes'16 b' c'' cis'' d'' a'^0 d''^1 fis'' a''8) |
  bes''16^( a'' b'' a'' cis''' a'' d''') a''^( bes'' a'' cis''' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.46)) \euterpes-bars "35.3 64.1 86.3 104.0"
  d''') a''^( bes'' b'' c''' cis''' d''') a''^( bes'' b'' c''' cis''' |
  d''') a'^0^( bes' b' c'' cis'' d'') a_( bes b c' cis' |
  d'_4) a^( d'_0 fis' a' cis'' d'') a'^( d'' fis'' a'' ais'' |
  b'') a''^( g'' fis'' e'' d'' cis'' b' a' g' fis' e') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.43)) \euterpes-bars "32.2 53.3 80.6 104.0"
  d'8_( es'16 e' f' fis' g' gis'_4 a'_0 bes' b' cis'') |
  d''16^( a' fis' d' fis' a' d'' fis'' a'' fis'' d'' a'^0) |
  d''8^1^( es''16 e'' f'' fis'' g''^4 gis''^1 a''^1 bes'' b'' cis''') |
  d'''16 a''^( fis''^3 d'' a'^0 fis'^4 d'^2 fis' a' d'' fis'' a''^1) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.37)) \euterpes-bars "32.2 49.1 76.7 104.0"
  d'''16 a''^( bes'' b'' c''' cis''' d''') a''^( bes'' b'' c''' cis''' |
  d'''8) d''16^1^( e'' fis'' g'') a''8^0 a'16^0^( b' cis'' a') |
  d''16^3 a'^( bes' b' c'' cis'' d'') a'^( bes' b' c'' cis'' |
  d'') b''^( ais'' a'' gis'' g'' fis'') b''^( ais'' a'' gis'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.25)) \euterpes-bars "29.4 52.5 81.3 104.0"
  fis'') b''^( a'' g'' fis'' e'' d'') fis''^( e'' d'' cis'' b' |
  \stemUp a') d''_( cis'' b' a' g' \stemNeutral fis') b'_( a' g' fis' e' |
  d') d'_( es' e' f' fis' g' gis'_4 a'_0 bes' b' cis'' |
  d'') a'^( fis' d' fis' a' d'' fis'' a'' fis'' d'' a' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.30)) \euterpes-bars "34.8 55.9 75.3 104.0"
  d'') d''^( es'' e'' f'' fis'' g'' gis'' a''^1 bes'' b'' cis''' |
  d'''16) a'' fis''^3^( d'' a'^0 fis' d' fis' a' d'' fis'' a''^1 |
  d'''8) d''16^( e'' fis'' g'') a''8^0 a'16^0^( b' cis'' a' |
  d''16) a'^( bes' b' c'' cis'' d'') b''^( ais'' a'' gis'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.72)) \euterpes-bars "35.9 64.8 84.8 104.0"
  fis'') a'^( bes' b' c'' cis'' d'') b''^( ais'' a'' gis'' g'' |
  fis'') a'^( bes' b' c'' cis'' d'') a^( bes b c' cis' |
  d'^4) fis'^( a' d''^1 fis'' a'' d''') a''^( fis'' d'' a'^0 fis' |
  d') fis'^( a' d'' fis'' b'') a'' fis''^( d'' a' fis' d' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.01)) \euterpes-bars "32.7 55.0 81.4 104.0"
  cis') a_( cis' e' a'_4 a gis') a'^( bes' b' c'' cis'' |
  d'') a'^( d'' fis'' a'' a' b') a'_4_( g' fis' e' d' |
  cis') a_( cis' e' a'_4 a gis') a'^( bes' b' c'' cis'' |
  d'') a'^( d'' fis'' a'' a' b') a'_4_( g' fis' e' d' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.01)) \euterpes-bars "31.2 53.4 81.3 104.0"
  g) b^( d' g'_1 b' d'' g'') a''^( bes'' b'' c''' cis''' |
  d''') a''^( fis'' d'' a'^0 fis' d') fis'^( g' gis'_4 a'_0 ais' |
  b') b''^( ais'' a'' gis'' g'' fis'') a''^( gis'' g'' fis'' f'' |
  e'') a''^( e'' cis'' a' gis' b') a'_4_( g' fis' g' e' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.04)) \euterpes-bars "32.7 52.5 80.3 104.0"
  d') a_( bes b c' cis'_4 d'_0) fis'^( g' gis'_4 a'_0 ais' |
  b') e''^( g'' fis'' e'' d'' cis'') b'_( a' g' fis' e' |
  d') a_( bes b c' cis'_4 d'_0) fis'^( g' gis'_4 a'_0 ais' |
  b') e''^( g'' fis'' e'' d'' cis'') b'_( a' g' fis' e' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.08)) \euterpes-bars "30.2 54.5 78.6 104.0"
  d') a_( gis a b cis' d'_4) a_( gis a b cis' |
  d'_4) cis'^( d' e' fis' g'_1 a' gis' a' b' cis'' a' |
  d''^4^0) a'^( gis' a' b' cis'' d''^4^0) a'^( gis' a' b' cis'' |
  d''^4^0) cis''^4 d''^1^( e'' fis'' g'' a'' gis''^1 a''^1 b'' cis''' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.16)) \euterpes-bars "38.0 68.9 87.2 104.0"
  d''') a''^( bes'' b'' c''' cis''' d''') a''^( bes'' b'' c''' cis''' |
  d''') a''^( bes'' b'' c''' cis''' d''') a''^( bes'' b'' c''' cis''' |
  d'''8) r r <d' d'' d'''>8\downbow_\tweak extra-offset #'(-2.6 . 3.4) \sf r r |
  << { \voiceOne d'4.^2\downbow d'8 \oneVoice r r } \new Voice { \voiceTwo d'4._0_~_\tweak extra-offset #'(-2.8 . 2.6) \sf d'8 s4 } >> \oneVoice \bar "|."
}

\markup \fill-line { \null \line { \bold \fontsize #0.1 "23" } } % printed page number
\noPageBreak
\euterpes-space "-1"
\markup \line { \hspace #6 \bold \fontsize #0.2 "Nº54. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

