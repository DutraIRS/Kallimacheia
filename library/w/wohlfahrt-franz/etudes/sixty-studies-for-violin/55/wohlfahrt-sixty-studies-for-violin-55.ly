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


% Study No. 55: page 24 of the scan (the page number, twelve lines and the plate number).

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 14.2\mm
  right-margin = 12.7\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #6.3 \with-dimensions #'(0 . 0) #'(-6.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #6.3 \with-dimensions #'(0 . 0) #'(-6.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \time 9/8
  \partial 8
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.63)) \euterpes-bars "11.7 34.4 57.5 80.4 104.0"
  g8\downbow-\tweak extra-offset #'(-2.4 . 3.6) \f ( |
  c'8)^1 c''^4^\markup \translate #'(-1.0 . -1.5) \bold \fontsize #-6 "____" c'( b8)^1 b'^4^\markup \translate #'(-1.0 . -1.5) \bold \fontsize #-6 "____" b( a8)^1 a'^4^\markup \translate #'(-1.0 . -1.5) \bold \fontsize #-6 "____" a( |
  g8) g' g( a8) a'^4 a( b8)^1 b'^4 b( |
  c'8)^1 c''^4 c'( b8)^1 b' b( a8) a' a( |
  g8) g' g( a8) a' a( b8)^1 b' b( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.15)) \euterpes-bars "27.2 48.9 70.1 83.0 104.0"
  c'8)^1 c'' c'( b8)^1 b' b( a8)^1 a' a( |
  g8) g' g( a8) a' a( b8)^1 b' b( |
  c'8) c'' g( c'8)^1 e' g' c'' e'' g'' |
  c'''4_3( e'''8_0_4) e'''4.~ e'''4 g8( |
  c'8)^1 c'' c'( b8)^1 b' b^1( a8)^1 a' a( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.86)) \euterpes-bars "29.8 54.4 78.9 104.0"
  g8) g' g( a8) a' a( b8)_1 b' b( |
  c'8)_1 c'' c'( b8) b' b( a8) a' a( |
  g8) g' g( a8) a' a( b8) b' b( |
  c'8) c'' c'( b8) b' b( a8) a' a( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.07)) \euterpes-bars "30.2 57.3 75.3 104.0"
  g8) g' g( a8) a' a( b8) b' b( |
  c'8) c'' g( c'8)_1 e'_3 g' c'' e'' g'' |
  c'''4_3( e'''8_0_4) e'''4.~ e'''4 e''8^0( |
  d'''8) e''^0 d'''( c'''8) e''^0 c'''( b''8) e''^0 b''( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.14)) \euterpes-bars "26.6 47.6 66.4 85.3 104.0"
  c'''8) e''^0 c'''( b''8) e''^0 b''( a''8) e''^0 a''^3( |
  b''8) e''^0 b''( a''8) e''^0 a''( gis''8) e''^0 gis''( |
  a''8) e''^0 a''^1( c'''8) a'' c''' e'''4^0^4 d'8_0( |
  c''8^4) d'^0 c''^3( b'8^3) d'^0 b'^3( a'8^2) d'^0 a'^2( |
  b'8^3) d'^0 b'^3( a'8^2) d'^0 a'^2( g'8^1) d'^0 g'^3( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.62)) \euterpes-bars "27.0 46.5 66.2 85.4 104.0"
  a'8) d'_0 a'( g'8) d'_0 g'( fis'8) d'_0 fis'( |
  g'8) d'_0 g'_1( b'8) g' b' d''4^0 g8( |
  f'8)^4 g f'^4( e'8)^3 g e'^3( d'8)^2 g d'^2( |
  e'8)^3 g e'^3( d'8)^2 g d'^2( c'8)^1 g c'^3( |
  d'8) g d'( c'8) g c'( b8) g b( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.40)) \euterpes-bars "27.1 51.6 76.5 104.0"
  c'8) g c'( e'8) c'_1( e') g'4_0 g8( |
  f'8)_4 g f'( e'8) g e'( d'8) g d'( |
  e'8) g e'( d'8) g d'( c'8) g c'( |
  d'8) g d'( e'8) g e'( d'8) g d'( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.69)) \euterpes-bars "24.4 44.6 64.7 84.9 104.0"
  c'8)_1 c'' c'_1( b8)_1 b' b_1( a8)_1 a' a( |
  g8) g' g( a8) a' a( b8)_1 b' b( |
  c'8)_1 c'' c'( b8) b' b( a8) a' a( |
  g8) g' g( a8) a' a( b8) b' b( |
  c'8)_1 e' g' c'' g' e' c' g c'_3( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.26)) \euterpes-bars "23.9 42.8 59.8 81.9 104.0"
  e'8) g' c'' e''^4 c'' g' e' c' e'( |
  g'8) c'' e''^0 g'' e'' c'' g' e' g'( |
  c''8) e'' g''^1( c'''8) g'' e'' c''4. |
  << { \voiceOne bes'8^1^3_( c'' bes') } \new Voice { \voiceTwo c'4._1 } >> \oneVoice <bes' e''>8^. c'( d' e' d') c' |
  << { \voiceOne a'8^1^2_( bes' a') } \new Voice { \voiceTwo c'4. } >> \oneVoice <a' f''>8\staccato a''( d''' c''' a'') f'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.05)) \euterpes-bars "26.2 43.2 64.0 83.7 104.0"
  aes''8^4 f'' d''^1( f''8)^3 d'' b'!^( g'8) a'! b'^( |
  c''8)^1 e'' g''( c'''8) g'' e'' c''4. |
  << { \voiceOne bes'8^3( c'' bes') } \new Voice { \voiceTwo c'4._1 } >> \oneVoice <bes' e''>8^. c'( d' e' d') c' |
  << { \voiceOne a'8( bes' a') } \new Voice { \voiceTwo c'4. } >> \oneVoice <a' f''>8\staccato a'^0( d''^3 c'' a') f' |
  aes'8 f' d'( f'8) d' b!( g8) a! b( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.80)) \euterpes-bars "22.9 43.8 61.1 83.1 104.0"
  c'8) g c'( e'8) c' e' g'4. |
  a'!8_4 f' d'( f'8) d' b( g8) a b( |
  c'8) g c'( e'8) c' e' g'4. |
  a'8_4 f' d'( f'8) d' b( g8) a b( |
  c'8) g c'_1( e'8) c' e' g'4_0_4 g8( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.49)) \euterpes-bars "24.2 43.9 63.7 82.2 104.0"
  c'8)_1 g c'( e'8) c' e' g'4_0 g8( |
  c'8)_1 g e'_3( c'8) g e'( c'8) g e'( |
  c'8) g e'( c'8) g e'( c'8) g e'( |
  c'8) r r r4 r8 \set fingeringOrientations = #'(left) <g g'-1 f''-3 b''-2>8\downbow r r |
  <c' g' e'' c'''>8\downbow r r r4 r8 r4 r8 \bar "|."
}

\markup \line { \bold \fontsize #0.2 "24" } % printed page number
\noPageBreak
\euterpes-space "-0.78"
\markup \line { \hspace #3.8 \bold \fontsize #0.2 "Nº55. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

