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


% Page 21 of the scan, lower part: Study No. 28 with its four lines and the plate number at the foot. The page number
% and the end of No. 27 above it are in the file of No. 27. A fingering printed for the second voice above a chord's
% upper note is written on the upper note, where the page has it. A pencil mark after bar 12 is left out.

#(set-default-paper-size "letter")
#(set-global-staff-size 20.5)

\paper {
  top-margin = 0\mm
  bottom-margin = 0\mm
  left-margin = 15.7\mm
  right-margin = 14.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #7.11 \with-dimensions #'(0 . 0) #'(-7.11 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
  evenFooterMarkup = \markup \raise #7.11 \with-dimensions #'(0 . 0) #'(-7.11 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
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
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.15)) \euterpes-bars "28.3 41.3 59.7 72.7 91.4 102.2"
  << { \voiceTwo d'1_0\f_( } \new Voice { \voiceOne c''8[ d'' e''_4 d''] c''[ b' c'' a'_0] } >> \oneVoice |
  <d' b'>4-.) d'-. g'-. b-. |
  <c' d'>4-.^\markup \finger \column { 0 3 } <c' d'>-. << { \voiceOne d'2^\markup \finger \column { 0 1 }^( } \new Voice { \voiceTwo a8[ b c' a] } >> \oneVoice |
  <b d'>4-.) <b d'>-. <g g'>-. <g'^3 b'^1>-. |
  << { \voiceTwo d'1_( } \new Voice { \voiceOne c''8^\markup \finger \column { 2 0 }[ d'' e''^4 d''] c''[ b' c'' a'_0] } >> \oneVoice |
  <d' b'>4-.) <d' b'>-. <b^2 g'^3>-. <b d'>-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.37)) \euterpes-bars "19.5 35.5 55.9 71.4 86.9 102.1"
  <c'^3 e'^1>4-. <e' c''>-. \once \stemDown <c'' e''>-. \stemNeutral <d'_0 c''^2 fis''^1> |
  <g d' b' g''>4 d''8[ b'] g'4 r \bar ":|.|:" |
  e'8_([ gis') b' d''] c''[ b'] a'4 |
  << { e''2^( \once \stemDown <c'' e''>4) \stemNeutral \once \stemDown a'' \stemNeutral } \\ { b'8[ d'' c'' b'] s2 } >> |
  d'8_0_([ fis') a'_0 c''] b'[ a'_0] g'4 |
  << { \voiceOne d'2^\markup \finger \column { 0 1 }^( } \new Voice { \voiceTwo a8[ c' b a] } >> \oneVoice <b d'>4) g' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.11)) \euterpes-bars "24.8 43.2 63.0 80.5 101.5"
  <a^1 g'^3 cis''^2>8^([ d'') e''_4 d''] cis''^([ b') a' b'] |
  cis''8^([ d'') e'' fis''] g''[ a''] b''4 |
  << { \voiceTwo a'1_0 } \new Voice { \voiceOne g''8^([ a'' b'' a''] g''[ a'' b'' a'']) } >> \oneVoice |
  <a' g''>8^([ fis'') e''_\markup \italic "rit." d''] cis''2\fermata |
  << { \voiceTwo d'1_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(3.2 . -0.6) \italic "a tempo" _( } \new Voice { \voiceOne c''!8[ d'' e'' d''] c''[ b' c'' a'] } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.27)) \euterpes-bars "17.2 34.9 47.8 65.7 76.8 88.5 100.6"
  <d' b'>4-.) d'-. g'-. b-. |
  <c' d'>4-. <c' d'>-. << { \voiceOne d'2^( } \new Voice { \voiceTwo a8[ b c' a] } >> \oneVoice |
  <b d'>4) <b d'>-. <g^0 g'^3>-. <g'^3 b'^1>-. |
  << { \voiceTwo d'1_( | \oneVoice <d' b'>4-.) } \new Voice { \voiceOne c''8^([ d'' e'' d''] c''[ b' c'' a'] | \once \override NoteColumn.ignore-collision = ##t \once \override NoteHead.transparent = ##t \once \override Stem.transparent = ##t b'4) } >> <d' b'>4-. <b_2 g'^3>-. <b d'>-. |
  <c' e'>4 <e' c''>-. \once \stemDown <c'' e''>-. \stemNeutral <d'_0 c''^2 fis''^1> |
  <g d' b' g''>4 d''8[ b'] g'4 r \bar ":|."
}

\markup \vspace #30
\noPageBreak
\euterpes-space "34"
\markup \line { \hspace #5.5 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -3.3) \bold \fontsize #0.6 "Nº 28. Allegretto." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
