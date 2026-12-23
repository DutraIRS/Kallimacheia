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


% Study No. 59: page 27 of the scan (the page number, the heading, twelve lines and the plate number).

#(set-global-staff-size 19.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9.3\mm
  bottom-margin = 5\mm
  left-margin = 9.7\mm
  right-margin = 17.0\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #5.54 \with-dimensions #'(0 . 0) #'(-5.54 . 0) \fill-line { \bold \fontsize #-2.3 "17550" " " }
  evenFooterMarkup = \markup \raise #5.54 \with-dimensions #'(0 . 0) #'(-5.54 . 0) \fill-line { \bold \fontsize #-2.3 "17550" " " }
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
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.06)) \euterpes-bars "41.5 72.3 109.5"
  << { \voiceOne d''8-3-1^( e''16 d'' e'' d'' e'' d'' e'' d'' e'' d'') g''16-3-4 \oneVoice r16 r8 } \new Voice { \voiceTwo b'2.\f b'16 s8. } >> \oneVoice |
  << { \voiceOne b'8-3-1^( c''16 b' c'' b' c'' b' c'' b' c'' b') e''16-3-4 \oneVoice r16 r8 } \new Voice { \voiceTwo g'2. g'16 s8. } >> \oneVoice |
  << { \voiceOne a'2^0 a'4^.^( a'^.) } \new Voice { \voiceTwo fis'16_( e' fis' d' fis' e' fis' d') fis'_( e' fis' d') fis'_( e' fis' d') } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.14)) \euterpes-bars "38.0 73.1 109.5"
  << { \voiceOne b'4 a' g' \stemUp d'16_( g'_1 b' d'') \stemNeutral } \new Voice { \voiceTwo g'16_( fis' g' d') fis'_( e' fis' d') b4 s } >> \oneVoice |
  << { \voiceOne e''16^( d'' e'' d'' e'' d'' e'' d'' e'' d'' e'' d'') g''16 \oneVoice r16 r8 } \new Voice { \voiceTwo b'2. b'16 s8. } >> \oneVoice |
  << { \voiceOne c''16^( b' c'' b' c'' b' c'' b' c'' b' c'' b') e''16 \oneVoice r16 r8 } \new Voice { \voiceTwo g'2. g'16 s8. } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.74)) \euterpes-bars "44.3 77.1 109.5"
  << { \voiceOne a'4 d'' fis''16^( a'' g'' fis'') e''^( g'' fis'' e'') } \new Voice { \voiceTwo fis'16_( e' fis' d') fis'_( e' fis' d') a'4 a' } >> \oneVoice |
  << { \voiceOne d''16^( a') d'' e'' fis''^( g'') fis'' e'' d''4 \stemDown e''16^4^( d'' e'' d'') \stemNeutral } \new Voice { \voiceTwo fis'8 fis'16 a' d''8 d''16 a' fis'4 s } >> \oneVoice |
  << { \voiceOne c''16^( d'' c'' b' c''8 fis'') b''4.^( a''8) } \new Voice { \voiceTwo d'4. a'8 c''16 d'' c'' b' c''4 } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.02)) \euterpes-bars "38.6 69.7 109.5"
  << { \voiceOne b'16^( c'' b' a' b'8 g'') b''4.^( b'8) } \new Voice { \voiceTwo d'4. b'8 b'16 c'' b' a' b'8 g' } >> \oneVoice |
  << { \voiceOne c''16^( d'' c'' b' c''8) } \new Voice { \voiceTwo d'4_~ d'8 } >> \oneVoice r16 \set fingeringOrientations = #'(left) <e''-2 c'''-3>16\downbow \set fingeringOrientations = #'(up down) <e'' c'''>8^( <a' fis''>-0-1 <d'' b''> <c'' fis''>) |
  << { \voiceOne a''4^( g''8) s s2 } \new Voice { \voiceTwo c''16 b' c'' a' b'8[ d'16_( e'] \stemUp fis'[ g' fis' g'] a'[ b' a' b']) } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.88)) \euterpes-bars "40.5 71.5 109.5"
  << { \voiceOne c''16^( d'' c'' b' c''8. fis''16^.) b''4^( a''8. c''16) } \new Voice { \voiceTwo d'4_~ d'8. a'16 c'' d'' c'' b' c''8. d'16 } >> \oneVoice |
  << { \voiceOne b'16^( c'' b' a' b'8. g''16^.) b''4^( g''8. b''16^.) } \new Voice { \voiceTwo g'4_~ g'8. b'16 b' c'' b' a' b'8. b'16 } >> \oneVoice |
  << { \voiceOne e''4 a''16^( b'' a'' g'') fis''4 e'' } \new Voice { \voiceTwo cis''16_( d'' cis'' b') cis''8 a' d''16_( cis'' d'' a') cis''_( b' cis'' a') } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.58)) \euterpes-bars "39.6 75.2 109.5"
  << { \voiceOne d''16^( a') d'' e'' fis''^( g'') fis'' e'' d''4 \stemDown e''16^4^( d'' e'' d'') \stemNeutral } \new Voice { \voiceTwo fis'8 fis'16 a' d''8 d''16 a' fis'4 s } >> \oneVoice |
  << { \voiceOne c''16^( d'' c'' b' c''8 fis'') b''4.^( a''8) } \new Voice { \voiceTwo d'4. a'8 c''16 d'' c'' b' c''4 } >> \oneVoice |
  << { \voiceOne b'16^( c'' b' a' b'8 g'') b''4.^( b'8) } \new Voice { \voiceTwo d'4. b'8 b'16 c'' b' a' b'8 g' } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.10)) \euterpes-bars "39.3 78.3 109.5"
  << { \voiceOne c''16^( d'' c'' b' c''8) } \new Voice { \voiceTwo d'4_~ d'8 } >> \oneVoice r16 <e'' c'''>16\downbow <e'' c'''>8^( <a' fis''> <d'' b''> <c'' fis''>) |
  << { \voiceOne a''4^( g''8) s s2 } \new Voice { \voiceTwo c''16 b' c'' a' b'8[ d'16_( e'] \stemUp fis'[ g' fis' g'] a'[ b' a' b']) } >> \oneVoice |
  << { \voiceOne c''16^( d'' c'' b' c''8. fis''16^.) b''4^( a''8. c''16^.) } \new Voice { \voiceTwo d'4_~ d'8. a'16 c'' d'' c'' b' a'8. d'16 } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.91)) \euterpes-bars "38.2 72.4 109.5"
  << { \voiceOne b'16^( c'' b' a' b'8. g''16^.) b''4^( g''8. b''16^.) } \new Voice { \voiceTwo g'4 g'8. b'16 b' c'' b' a' b'8. b'16 } >> \oneVoice |
  << { \voiceOne e''4 a''16^( b'' a'' g'') fis''4 e'' } \new Voice { \voiceTwo cis''16_( d'' cis'' b') cis''8 a' d''16_( cis'' d'' a') cis''_( b' cis'' a') } >> \oneVoice |
  << { \voiceOne d''16^( a') d'' e'' } \new Voice { \voiceTwo fis'8 fis'16 a' } >> \oneVoice <d'' fis''>16\<^( <e'' g''>) <fis'' a''>-3-1 <eis'' gis''>-3-1 <fis'' a''>-3-1^( <g''! b''>)\! <fis'' a''>_\markup \translate #'(0.2 . 1.2) \italic "rit." <e''! g''>-4-2 <d'' fis''>\>^( <c'' e''>) <b' d''>-3-1 <a' c''>-0-4\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.54)) \euterpes-bars "41.5 75.8 109.5"
  << { \voiceOne e''16_\markup \translate #'(0 . 1.6) \italic "a tempo"^( d'' e'' d'' e'' d'' e'' d'' e'' d'' e'' d'') g''16 \oneVoice r16 r8 } \new Voice { \voiceTwo b'2. b'16 s8. } >> \oneVoice |
  << { \voiceOne c''16^( b' c'' b' c'' b' c'' b' c'' b' c'' b') e''16 \oneVoice r16 r8 } \new Voice { \voiceTwo g'2. g'16 s8. } >> \oneVoice |
  << { \voiceOne a'2 a'4^.^( a'^.) } \new Voice { \voiceTwo fis'16_( e' fis' d' fis' e' fis' d') fis'_( e' fis' d') fis'_( e' fis' d') } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.36)) \euterpes-bars "30.3 55.8 81.8 109.5"
  << { \voiceOne b'4 a' g' \stemUp d'16_( g'_1 b' d'') \stemNeutral } \new Voice { \voiceTwo g'16_( fis' g' d') fis'_( e' fis' d') b4 s } >> \oneVoice |
  << { \voiceOne e''16^( d'' e'' d'' e'' d'' e'' d'' e'' d'' e'' d'') g''16 \oneVoice r16 r8 } \new Voice { \voiceTwo b'2. b'16 s8. } >> \oneVoice |
  << { \voiceOne c''16^( b' c'' b' c'' b' c'' b' c'' b' c'' b') e''16 \oneVoice r16 r8 } \new Voice { \voiceTwo g'2. g'16 s8. } >> \oneVoice |
  << { \voiceOne a'4 d'' a' d' } \new Voice { \voiceTwo fis'16_( e' fis' d') fis'_( e' fis' d') fis'_( e' fis' d') c'_( b c' a) } >> \oneVoice |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.67)) \euterpes-bars "37.1 67.0 87.2 109.5"
  <b g'>8 r \stemUp <f'! e''>16-._>^\downbow d''^( e'' d'' <e' c''>-._>) b'^( c'' a' <c' fis'>-._>^\markup \bold ".") e'^( fis' d' |
  <b g'>16-._>) a^( b g <f'! e''>-._>) d''^( e'' d'' <e' c''>-._>) b'^( c'' a' <c' fis'>-._>^\markup \bold ".") e'^( fis' d' |
  <b g'>8-._>) \stemDown <g' b'>[^( <b' d''>^.-3-1)] <b' g''>[^( <g'' b''>^.)] <fis'' a''>[^( d'''^.)] <fis'' a''>8^( |
  <g'' b''>8^.) <g' b'>[-3-1^( <b' d''>^.-3-1)] <b' g''>[\downbow^( <g'' b''>^.)] <fis'' a''>[\downbow^( d''')] <fis'' a''>8\downbow^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.12)) \euterpes-bars "36.1 68.0 95.2 109.5"
  <g'' b''>8^.) \stemNeutral r << { \voiceOne a'4\upbow b' a' } \new Voice { \voiceTwo fis'16_( e' fis' d') g'_( fis' g' d') fis'_( e' fis' d') } >> \oneVoice |
  << { \voiceOne b'4 a' b' d' } \new Voice { \voiceTwo g'16_( fis' g' d') fis'_( e' fis' d') g'_( fis' g' d') c'_( b c' a) } >> \oneVoice |
  << { \voiceOne g'2 g' } \new Voice { \voiceTwo b16_( d'^4 a d'^4 g^0 d' a d') b_( d' a d' g d' a d') } >> \oneVoice |
  << { \voiceOne g'2~ g'4 \oneVoice r } \new Voice { \voiceTwo b2~ b4 s } >> \oneVoice \bar "|."
}

\markup \fill-line { \null \line { \bold \fontsize #0.6 "27" } } % printed page number
\noPageBreak
\euterpes-space "-1.26"
\markup \line { \hspace #5.3 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -4.4) \with-dimensions #'(0 . 0) #'(0 . 2) \translate #'(0 . 2.5) \bold \fontsize #0.2 "Nº 59. Moderato assai." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

