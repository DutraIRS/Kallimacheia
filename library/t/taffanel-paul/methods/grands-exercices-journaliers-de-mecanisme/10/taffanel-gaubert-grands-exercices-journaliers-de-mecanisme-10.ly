\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% P. Taffanel and Ph. Gaubert, Methode complete de flute, Quatrieme partie: 17 grands exercices journaliers de mecanisme (Leduc, 1923).
% Exercise 10: printed pages 120 to 121. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 1.95\mm
  line-width = 307.05\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 120
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #1.4 \lower #3.4 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #0.78 \with-dimensions #'(0 . 0) #'(-0.78 . 0) \fill-line { \line { \hspace #63.90 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #1.0 \bold \fromproperty #'page:page-number-string \hspace #4.0 } } % printed page number
  oddFooterMarkup = \markup \raise #3.59 \with-dimensions #'(0 . 0) #'(-3.59 . 0) \fill-line { \line { \hspace #59.99 \bold \fontsize #-2.5 "A. L. 16588" } "" }
}

\header {
  tagline = ##f
}

\layout {
  \context {
    \Score
    \omit BarNumber
  }
}

\defineBarLine "||-start" #'("||" "||" "")
barsFirst = \override BreakAlignment.break-align-orders = #(make-vector 3 '(left-edge clef staff-bar key-signature time-signature))
innerEnd = \set stemRightBeamCount = #1
innerStart = \set stemLeftBeamCount = #1
% facsimile only: begin
% a sign the print leaves out though its note needs it
noSign = \once \omit Staff.Accidental
% facsimile only: end
%{ optimized only:
noSign = {}
%}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(6.72 . -4.58) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "10" }
  \translate #'(4.84 . -9.03) \fontsize #0.2 \override #'(line-width . 72.57) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.78))
    \euterpes-bars "39.50 76.77 113.71 150.76 185.54"
    \euterpes-places "3.65 6.00 9.09 11.97 14.86 17.71 20.72 23.58 26.48 29.38 32.29 35.34 | 41.48 44.33 47.22 50.12 53.01 55.87 58.88 61.23 64.13 67.03 70.49 73.39 | 78.75 81.39 84.64 87.53 90.43 93.48 96.49 99.15 102.09 105.13 108.01 110.89 | 115.79 118.55 121.46 124.37 127.44 130.30 133.43 136.37 139.28 142.19 145.09 148.04 | 152.95 155.96 158.73 161.84 164.74 167.80 171.03 173.86 175.85 178.26 180.67 183.08"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 6/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e e e] e[ e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e e e]) e[( e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e e e) e-. e]-. e[( e e e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e-. e( e e e]) e[-. e-. e( e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e-. e-. e]-. e[( e) e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 6.70\mm short-indent = 6.70\mm line-width = 303.86\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.25))
    \euterpes-bars "38.83 75.66 115.72 152.54 185.98"
    \euterpes-places "4.21 7.04 9.93 12.63 15.52 18.27 20.94 23.79 26.68 29.45 32.47 35.12 | 41.03 43.67 46.64 49.44 52.14 54.98 57.99 60.62 63.50 66.19 69.08 71.72 | 81.20 83.85 86.74 89.69 92.42 95.26 98.16 100.90 103.59 106.28 109.17 112.00 | 117.92 120.75 123.45 126.33 129.22 131.86 134.65 137.32 140.39 143.09 145.98 148.83 | 154.96 157.61 160.30 163.33 166.08 168.91 171.92 174.70 176.57 178.89 181.21 183.53"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 2/4 \set Timing.measureLength = #3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e \innerEnd e) \innerStart e( e e]) e[( e \innerEnd e) \innerStart e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e \innerEnd e) \innerStart e-. e-. e]-. e[( e \innerEnd e) \innerStart e-. e-. e]-. \bar "||" \noBreak
    \time 6/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e) e( e) e( e]) e[( e) e( e) e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e( e) e]( e[) e( e) e( e) e]\laissezVibrer \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e-. e-. e-. e-. e]-. e[-. e-. e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 6.00\mm short-indent = 6.00\mm line-width = 303.86\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \once \override Staff.TimeSignature.stencil = #ly:text-interface::print \once \override Staff.TimeSignature.text = \markup \concat { \compound-meter #'(2 4) \hspace #0.8 \compound-meter #'(6 8) } \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.46))
    \euterpes-bars "39.13 67.65 96.86 126.00"
    \euterpes-places "12.58 15.15 17.73 19.37 22.34 25.23 27.96 29.84 31.71 33.51 35.39 37.26 | 41.48 44.29 47.34 49.05 51.63 54.21 56.48 58.35 60.30 62.02 63.97 65.77 | 69.99 72.88 75.69 77.41 80.46 82.88 85.06 87.17 89.13 91.00 92.95 94.75 | 98.58 101.16 104.20 106.16 108.34 111.08 113.58 115.84 118.03 119.83 121.39 123.57"
    c16[ es ges c' es' ges'] c''[ ges' es' c' ges es] |
    c[ es g! c' es' g'!] c''[ g' es' c' g es] |
    \stemUp c[ es as c' es' as'] \stemNeutral c''[ as' es' c' as es] |
    c[ e! gis c' e' gis'] c''[ gis' e' c' gis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 40.54))
    \euterpes-bars "35.23 66.24 99.44 133.18"
    \euterpes-places "6.95 9.30 11.80 14.14 16.72 18.83 21.32 23.90 26.48 28.67 31.09 33.12 | 37.81 40.15 42.57 44.84 47.10 49.52 52.18 54.44 57.02 59.29 61.79 63.97 | 68.50 71.79 74.29 76.55 79.83 81.86 84.91 87.25 89.67 92.02 94.52 96.55 | 101.55 104.67 106.94 109.36 112.72 114.83 118.34 120.76 123.42 125.68 128.34 130.84"
    \stemUp c16[ e a c' e' a'] \stemNeutral c''[ a' e' c' a e] |
    \stemUp c[ f a c' f' a'] \stemNeutral c''[ a' f' c' a f] |
    \stemUp c[ es a c' es' a'] \stemNeutral c''[ a' es' c' a es] |
    \stemUp c[ fis a c' fis' a'] \stemNeutral c''[ a' fis' c' a fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 51.32))
    \euterpes-bars "36.95 66.55 98.97 133.18"
    \euterpes-places "6.80 9.76 13.20 15.39 17.73 20.54 23.90 25.93 28.59 30.70 32.89 35.07 | 39.13 41.32 43.98 46.24 48.43 50.54 53.12 55.23 57.49 59.60 62.02 63.97 | 69.44 71.47 73.97 77.25 79.60 81.94 85.38 87.64 90.14 92.02 94.44 96.55 | 101.39 103.27 106.23 109.83 112.09 115.53 118.97 121.39 124.04 126.31 128.42 131.00"
    \stemUp c16[ f! as c' f' as'] \stemNeutral c''[ as' f' c' as f] |
    c[ e g c' e' g'] c''[ g' e' c' g e] \bar "||"
    cis[ e g cis' e' g'] cis''[ g' e' cis' g e] |
    cis[ e gis cis' e' gis'] cis''[ gis' e' cis' gis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 63.55))
    \euterpes-bars "34.68 65.54 97.80 133.18"
    \euterpes-places "6.95 9.14 11.25 14.37 16.64 18.83 22.18 24.37 26.48 28.43 30.54 32.49 | 37.18 39.29 41.48 44.76 47.26 49.37 52.80 54.68 57.10 59.13 61.24 63.27 | 68.11 70.30 73.58 76.47 78.66 81.55 84.75 86.94 89.36 91.39 93.50 95.77 | 100.22 103.42 106.55 109.67 112.95 116.00 119.75 122.01 124.43 126.46 128.42 131.15"
    \stemUp cis16[ e a cis' e' a'] \stemNeutral cis''[ a' e' cis' a e] |
    des[ f a des' f' a'] des''[ a' f' des' a f] |
    des[ f bes des' f' bes'] des''[ bes' f' des' bes f] |
    des[ ges bes des' ges' bes'] des''[ bes' ges' des' bes ges] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 74.93))
    \euterpes-bars "37.03 66.55 101.00 132.52"
    \euterpes-places "6.95 9.84 12.97 15.94 19.14 22.11 25.31 27.50 29.60 31.48 33.43 35.31 | 39.45 41.40 44.45 47.26 49.52 51.63 54.99 56.87 58.90 60.69 62.88 64.68 | 69.21 72.25 76.24 79.13 82.02 85.46 88.66 90.61 93.11 94.75 97.02 98.97 | 103.50 105.61 108.42 111.39 113.65 116.78 119.83 121.70 124.12 126.07 128.18 130.53"
    des16[ fes bes des' fes' bes'] des''[ bes' fes' des' bes fes] |
    des[ g bes des' g' \noSign bes'] des''[ bes' g' des' bes g] |
    des[ ges beses des' ges' beses'] des''[ beses' ges' des' beses ges] |
    des[ f as des' f' as'] des''[ as' f' des' as f] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 85.83))
    \euterpes-bars "36.17 66.86 98.66 133.18"
    \euterpes-places "6.87 9.06 12.50 14.76 16.95 20.62 23.28 25.23 27.73 29.84 32.10 34.14 | 38.59 40.93 44.45 46.56 48.90 51.16 53.35 55.46 58.04 59.99 62.33 64.44 | 69.29 71.55 74.83 76.86 79.21 82.33 85.06 87.33 89.60 91.78 94.05 96.24 | 100.84 103.73 106.86 108.81 112.56 115.61 118.42 120.61 123.42 125.68 127.95 130.53"
    d!16[ f as d'! f' as'] d''![ as' f' d' as f] |
    d[ f a! d' f' a'!] d''[ a' f' d' a f] |
    d[ f bes d' f' bes'] d''[ bes' f' d' bes f] |
    d[ fis ais d' fis' ais'] d''[ ais' fis' d' ais fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 96.96))
    \euterpes-bars "36.95 68.35 99.28 133.18"
    \euterpes-places "6.72 10.08 12.73 15.62 18.36 20.78 23.12 25.54 28.12 30.31 32.81 34.76 | 39.45 41.71 44.29 46.71 49.29 51.71 54.13 56.40 59.05 61.24 63.74 65.85 | 70.93 73.19 75.93 78.19 80.77 83.11 85.69 88.03 90.30 92.56 95.06 97.17 | 101.94 104.98 107.95 110.37 114.04 116.62 118.97 121.31 123.89 126.15 128.57 131.00"
    d16[ fis b d' fis' b'] d''[ b' fis' d' b fis] |
    d[ g b d' g' b'] d''[ b' g' d' b g] |
    d[ f b d' f' b'] d''[ b' f' d' b f] |
    d[ gis b d' gis' b'] d''[ b' gis' d' b gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 105.70))
    \euterpes-bars "35.70 66.24 98.89 133.18"
    \euterpes-places "6.87 9.92 13.12 15.23 17.65 20.78 22.97 25.31 27.65 29.60 31.87 33.82 | 37.96 41.17 43.67 45.85 49.21 51.24 53.43 55.46 57.96 60.07 62.41 64.60 | 69.21 72.18 74.44 77.33 80.92 82.88 86.47 88.58 90.85 92.72 94.99 97.09 | 101.39 104.20 107.41 110.30 113.50 116.31 119.83 122.09 124.82 126.86 128.57 131.31"
    d16[ g! bes d' g'! bes'] d''[ bes' g' d' bes g] |
    d[ fis a d' fis' a'] d''[ a' fis' d' a fis] \bar "||"
    dis[ fis a dis' fis' a'] dis''[ a' fis' dis' a fis] |
    es[ ges bes es' ges' bes'] es''[ bes' ges' es' bes ges] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 116.63))
    \euterpes-bars "38.28 69.60 99.98 133.18"
    \euterpes-places "6.72 10.00 13.12 16.17 19.14 22.18 25.46 27.65 29.76 31.79 34.29 36.17 | 40.62 43.43 45.93 48.98 51.32 53.35 56.40 58.43 60.93 63.04 65.22 67.49 | 72.02 73.97 76.16 79.28 81.55 83.66 86.94 88.97 91.39 93.42 95.69 97.88 | 102.72 105.69 108.03 110.84 114.20 116.62 119.98 121.93 124.59 126.46 128.65 131.15"
    es16[ ges ces' es' ges' ces''] es''[ ces'' ges' es' ces' ges] |
    es[ g! b es' g'! b'] es''[ b' g' es' b g] |
    es[ g c' es' g' c''] es''[ c'' g' es' c' g] |
    es[ as c' es' as' c''] es''[ c'' as' es' c' as] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 127.66))
    \euterpes-bars "36.24 66.24 100.14 132.52"
    \euterpes-places "6.80 9.92 12.26 15.39 18.36 20.39 23.67 25.86 28.12 30.23 32.42 34.29 | 38.67 40.77 43.04 46.01 47.96 50.15 53.51 55.93 58.19 60.30 62.57 64.52 | 69.13 71.71 74.60 77.72 80.53 83.58 86.86 89.13 91.39 93.74 95.84 98.03 | 103.03 105.14 107.95 111.00 113.19 116.31 119.36 121.78 124.12 126.31 128.42 130.84"
    es16[ ges c' es' ges' c''] es''[ c'' ges' es' c' ges] |
    es[ a c' es' a' c''] es''[ c'' a' es' c' a] |
    es[ as ces' es' as' ces''] es''[ ces'' as' es' ces' as] |
    es[ g bes es' g' bes'] es''[ bes' g' es' bes g] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 139.92))
    \euterpes-bars "36.71 67.96 98.27 133.18"
    \euterpes-places "6.87 9.14 12.58 14.92 17.18 20.47 22.89 25.07 27.57 29.84 32.10 34.45 | 39.45 41.63 44.91 47.18 49.60 51.87 54.21 56.24 58.66 60.93 63.35 65.77 | 70.46 72.64 75.07 77.25 79.75 82.02 84.44 86.78 89.13 91.31 93.58 95.84 | 100.69 103.42 106.86 109.05 112.56 115.84 118.34 120.68 123.57 125.84 128.34 130.84"
    e!16[ g bes e'! g' bes'] e''[ bes' g' e' bes g] |
    e[ g b! e' g' b'!] e''[ b' g' e' b g] |
    e[ g c' e' g' c''] e''[ c'' g' e' c' g] |
    e[ gis bis e' gis' bis'] e''[ bis' gis' e' bis gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 151.05))
    \euterpes-bars "37.10 68.27 99.52 133.18"
    \euterpes-places "6.95 9.92 13.36 15.47 19.14 21.87 24.14 26.25 28.82 30.93 33.35 35.23 | 39.53 41.87 45.07 47.41 49.68 52.80 55.07 57.65 59.83 62.26 64.44 66.55 | 70.85 72.96 76.08 78.27 80.69 84.05 86.47 88.50 91.00 93.11 95.53 97.72 | 102.17 104.98 108.34 110.69 113.81 117.17 119.43 121.93 124.43 126.62 128.65 131.07"
    e16[ gis cis' e' gis' cis''] e''[ cis'' gis' e' cis' gis] |
    e[ a cis' e' a' cis''] e''[ cis'' a' e' cis' a] |
    e[ g cis' e' g' cis''] e''[ cis'' g' e' cis' g] |
    e[ ais cis' e' ais' cis''] e''[ cis'' ais' e' cis' ais] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 161.76))
    \euterpes-bars "34.14 66.32 99.52 133.18"
    \euterpes-places "6.80 9.22 11.72 13.90 16.09 18.51 20.70 22.97 25.23 27.50 29.84 32.03 | 36.48 39.60 42.18 44.37 47.65 49.84 52.26 54.29 56.79 58.98 61.16 63.43 | 68.43 71.32 74.60 76.86 80.30 83.58 85.92 88.11 90.38 92.64 95.06 97.33 | 101.94 104.83 108.42 110.69 113.89 116.54 118.89 120.76 123.50 125.84 128.18 130.53"
    e16[ a! c'! e' a'! c''!] e''[ c'' a' e' c' a] |
    e[ gis b e' gis' b'] e''[ b' gis' e' b gis] \bar "||"
    f[ as ces' f' as' ces''] f''[ ces'' as' f' ces' as] |
    f[ as c'! f' as' c''!] f''[ c'' as' f' c' as] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.06) (Y-offset . 173.02))
    \euterpes-bars "38.43 69.52 99.83 133.18"
    \euterpes-places "6.87 10.15 13.28 15.62 18.67 22.26 24.76 27.18 29.60 31.87 34.37 36.48 | 40.93 43.51 46.63 48.51 50.54 53.59 55.54 57.88 60.54 62.80 65.30 67.41 | 72.33 74.44 76.78 78.97 81.32 83.42 85.77 88.27 90.61 92.80 95.14 97.48 | 102.33 105.06 107.64 109.98 113.19 115.53 117.72 120.14 122.79 125.29 127.87 130.37"
    f16[ as des' f' as' des''] f''[ des'' as' f' des' as] |
    f[ a cis' f' a' cis''] f''[ cis'' a' f' cis' a] |
    f[ a d' f' a' d''] f''[ d'' a' f' d' a] |
    f[ bes d' f' bes' d''] f''[ d'' bes' f' d' bes] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.00))
    \euterpes-bars "36.79 67.80 101.78 132.95"
    \euterpes-places "6.64 9.84 12.42 14.84 18.12 20.47 22.81 25.23 27.81 30.00 32.42 34.45 | 39.21 41.32 44.06 46.48 48.90 51.32 53.59 56.01 58.66 60.85 63.19 65.69 | 70.15 72.96 76.71 79.05 82.33 85.85 88.27 90.53 93.03 95.30 97.80 99.98 | 104.36 106.70 109.12 111.39 113.65 116.00 118.18 120.45 123.26 125.45 128.03 130.37"
    f16[ as d' f' as' d''] f''[ d'' as' f' d' as] |
    f[ b d' f' b' d''] f''[ d'' b' f' d' b] |
    f[ bes des' f' bes' des''] f''[ des'' bes' f' des' bes] |
    f[ a c' f' a' c''] f''[ c'' a' f' c' a] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.35))
    \euterpes-bars "35.23 68.11 98.81 132.95"
    \euterpes-places "6.64 8.83 11.17 14.37 16.72 19.14 22.11 24.29 26.71 28.82 31.01 33.20 | 38.35 40.38 43.27 46.24 48.43 51.63 54.99 57.02 59.52 61.55 63.82 66.01 | 70.77 72.96 75.22 78.50 80.69 82.96 86.00 88.11 90.38 92.49 94.75 96.70 | 101.31 104.05 106.86 109.83 113.11 116.23 119.59 121.78 124.36 126.54 128.89 131.07"
    fis16[ a c' fis' a' c''] fis''[ c'' a' fis' c' a] |
    fis[ a cis' fis' a' cis''] fis''[ cis'' a' fis' cis' a] |
    fis[ a d' fis' a' d''] fis''[ d'' a' fis' d' a] |
    fis[ ais cisis' fis' ais' cisis''] fis''[ cisis'' ais' fis' cisis' ais] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.50))
    \euterpes-bars "37.73 69.44 101.23 132.95"
    \euterpes-places "6.80 9.92 13.04 15.94 18.98 21.87 24.92 26.95 29.37 31.32 33.74 35.70 | 40.54 42.26 44.99 48.04 50.07 53.27 56.32 58.35 60.85 62.72 65.07 67.49 | 72.10 73.97 76.94 79.99 82.17 85.06 88.19 90.30 92.64 94.59 96.94 98.89 | 103.73 105.69 108.89 111.70 113.89 116.70 120.22 122.17 124.90 126.78 129.12 131.39"
    fis16[ ais dis' fis' ais' dis''] fis''[ dis'' ais' fis' dis' ais] |
    fis[ b dis' fis' b' dis''] fis''[ dis'' b' fis' dis' b] |
    fis[ a dis' fis' a' dis''] fis''[ dis'' a' fis' dis' a] |
    fis[ c' dis' fis' c'' dis''] fis''[ dis'' c'' fis' dis' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.24))
    \euterpes-bars "35.39 70.38 102.95 132.95"
    \euterpes-places "6.72 8.90 11.33 14.45 16.56 19.06 22.50 24.61 27.03 28.98 31.25 33.35 | 38.12 41.01 44.13 47.02 50.30 53.51 57.02 59.05 61.40 63.66 66.01 68.04 | 72.88 75.77 78.74 80.77 83.97 87.17 89.83 91.78 94.20 96.31 98.81 101.08 | 105.06 108.03 110.53 112.72 115.92 118.18 120.22 122.32 124.82 127.09 129.20 131.23"
    fis16[ b d'! fis' b' d''!] fis''[ d'' b' fis' d' b] |
    fis[ ais cis' fis' ais' cis''] fis''[ cis'' ais' fis' cis' ais] \bar "||"
    g[ bes des' g' bes' des''] g''[ des'' bes' g' des' bes] |
    g[ bes d'! g' bes' d''!] g''[ d'' bes' g' d' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.16))
    \euterpes-bars "38.35 71.63 102.17 132.95"
    \euterpes-places "6.80 10.00 13.12 15.39 18.75 22.26 24.68 27.03 29.21 31.48 33.90 36.01 | 40.77 43.67 46.95 49.13 51.55 54.76 57.18 59.52 62.18 64.44 67.10 69.29 | 74.05 76.32 78.74 81.00 83.35 85.85 88.19 90.38 92.72 94.83 97.41 99.59 | 104.91 107.09 109.59 111.78 114.20 116.39 118.97 121.07 123.81 125.92 128.34 130.60"
    g16[ bes es' g' bes' es''] g''[ es'' bes' g' es' bes] |
    g[ b! dis' g' b'! dis''] g''[ dis'' b' g' dis' b] |
    g[ b e' g' b' e''] g''[ e'' b' g' e' b] |
    g[ c' e' g' c'' e''] g''[ e'' c'' g' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.97))
    \euterpes-bars "36.32 68.82 101.94 132.95"
    \euterpes-places "6.56 9.76 12.26 14.61 18.04 20.54 22.97 25.15 27.50 29.60 32.10 34.29 | 39.06 41.71 43.98 46.16 49.84 52.18 54.44 56.55 59.21 61.32 63.82 66.16 | 71.32 74.44 77.64 80.07 82.57 85.61 88.03 90.30 93.03 95.06 97.48 99.75 | 104.51 106.78 109.36 111.70 114.04 116.39 118.81 121.07 123.57 125.68 128.03 130.14"
    g16[ bes e' g' bes' e''] g''[ e'' bes' g' e' bes] |
    g[ cis' e' g' cis'' e''] g''[ e'' cis'' g' e' cis'] |
    g[ c'! es' g' c''! es''] g''[ es'' c'' g' es' c'] |
    g[ b d' g' b' d''] g''[ d'' b' g' d' b] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.95))
    \euterpes-bars "35.70 69.44 101.16 132.87"
    \euterpes-places "6.80 8.98 11.33 14.45 16.79 19.14 22.57 24.53 26.71 28.98 31.32 33.59 | 38.67 40.46 43.51 46.79 49.21 52.26 55.54 57.65 60.23 62.33 64.76 67.18 | 72.02 74.21 76.63 79.91 82.17 84.44 87.96 89.99 92.49 94.75 97.25 99.44 | 103.58 105.69 108.03 111.23 113.73 116.00 119.20 121.23 123.89 126.15 128.42 130.68"
    gis16[ b d' gis' b' d''] gis''[ d'' b' gis' d' b] |
    gis[ b dis' gis' b' dis''] gis''[ dis'' b' gis' dis' b] |
    gis[ b e' gis' b' e''] gis''[ e'' b' gis' e' b] |
    as[ c' e' as' c'' e''] as''[ e'' c'' as' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.47))
    \euterpes-bars "35.85 68.74 101.94 132.64"
    \euterpes-places "6.80 8.83 11.25 14.45 16.72 18.90 22.03 24.37 26.87 29.06 31.17 33.35 | 38.67 41.24 43.74 46.79 50.15 52.26 55.69 57.73 60.23 62.26 64.68 66.79 | 71.32 74.29 76.71 79.60 83.03 85.22 88.42 90.69 93.11 95.22 97.56 99.59 | 104.20 106.31 108.73 112.09 114.59 117.01 119.83 122.01 124.59 126.62 129.04 131.07"
    as16[ c' f' as' c'' f''] as''[ f'' c'' as' f' c'] |
    as[ des' f' as' des'' f''] as''[ f'' des'' as' f' des'] |
    as[ ces' f' as' ces'' f''] as''[ f'' ces'' as' f' ces'] |
    as[ d' f' as' d'' f''] as''[ f'' d'' as' f' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.79))
    \euterpes-bars "38.67 70.69 102.87 132.71"
    \euterpes-places "6.80 9.92 13.20 16.40 19.53 22.81 25.78 27.81 30.00 32.18 34.60 36.63 | 41.17 43.27 46.32 49.52 51.63 54.91 58.19 60.07 62.65 64.60 66.94 68.90 | 73.58 75.69 78.82 80.92 83.03 86.16 89.52 91.55 94.05 96.08 98.50 100.77 | 105.45 107.64 110.84 113.03 115.22 117.79 119.75 121.93 124.51 126.46 128.81 130.92"
    as16[ des' fes' as' des'' fes''] as''[ fes'' des'' as' fes' des'] |
    as[ c' es' as' c'' es''] as''[ es'' c'' as' es' c'] \bar "||"
    a![ c' es' a'! c'' es''] a''![ es'' c'' a' es' c'] |
    a[ c' e'! a' c'' e''!] a''[ e'' c'' a' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.43))
    \euterpes-bars "34.06 67.49 101.16 132.64"
    \euterpes-places "6.64 8.98 11.40 13.67 15.78 18.04 20.39 22.50 24.84 26.95 29.29 31.40 | 36.32 39.29 42.42 44.45 47.57 50.54 52.96 55.07 57.65 59.83 62.26 64.52 | 69.83 72.80 76.00 78.03 81.55 84.75 87.25 89.44 91.94 94.05 96.39 98.50 | 103.81 105.76 108.81 111.15 113.65 116.62 119.04 121.07 123.42 125.45 128.03 130.14"
    a16[ c' f' a' c'' f''] a''[ f'' c'' a' f' c'] |
    a[ cis' eis' a' cis'' eis''] a''[ eis'' cis'' a' eis' cis'] |
    a[ cis' fis' a' cis'' fis''] a''[ fis'' cis'' a' fis' cis'] |
    a[ d' fis' a' d'' fis''] a''[ fis'' d'' a' fis' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.78))
    \euterpes-bars "34.76 69.13 100.69 132.17"
    \euterpes-places "6.72 8.90 12.11 14.45 16.87 19.29 21.48 23.90 26.09 28.12 30.46 32.57 | 37.18 40.07 43.43 45.54 49.05 52.57 55.15 57.26 59.68 61.79 64.13 66.47 | 71.47 74.36 77.72 79.99 82.25 84.83 87.02 89.13 91.55 93.81 96.16 98.42 | 103.34 106.23 108.34 110.37 113.65 116.23 118.58 120.45 123.11 125.14 127.32 129.59"
    a16[ c' fis' a' c'' fis''] a''[ fis'' c'' a' fis' c'] |
    a[ dis' fis' a' dis'' fis''] a''[ fis'' dis'' a' fis' dis'] |
    a[ d'! f'! a' d''! f''!] a''[ f'' d'' a' f' d'] |
    a[ cis' e' a' cis'' e''] a''[ e'' cis'' a' e' cis'] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.45))
    \euterpes-bars "35.70 67.41 100.77 132.56"
    \euterpes-places "6.48 9.53 11.72 14.69 17.97 20.15 23.28 25.31 27.81 29.92 31.95 34.14 | 38.35 41.24 43.43 46.48 49.60 51.87 55.15 57.18 59.37 61.40 63.51 65.61 | 69.91 72.72 75.77 78.74 81.94 84.83 88.19 90.14 92.56 94.59 96.78 98.66 | 103.66 105.53 108.50 111.31 113.65 116.78 120.06 121.86 124.43 126.39 128.57 130.68"
    ais16[ cis' e' ais' cis'' e''] ais''[ e'' cis'' ais' e' cis'] |
    bes[ des' f' bes' des'' f''] bes''[ f'' des'' bes' f' des'] |
    bes[ des' ges' bes' des'' ges''] bes''[ ges'' des'' bes' ges' des'] |
    bes[ d'! fis' bes' d''! fis''] bes''[ fis'' d'' bes' fis' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.02))
    \euterpes-bars "35.62 68.50 101.70 132.32"
    \euterpes-places "6.33 8.75 11.09 14.29 16.56 18.90 22.11 24.37 26.71 28.90 31.32 33.51 | 38.51 41.01 43.35 46.40 49.45 51.71 54.99 57.02 59.44 61.71 63.97 66.24 | 71.16 74.05 76.47 79.36 82.72 84.91 88.19 90.45 92.80 94.91 97.33 99.52 | 104.28 106.55 108.81 111.70 113.89 116.39 119.75 121.62 124.12 126.15 128.57 130.68"
    bes16[ d' g' bes' d'' g''] bes''[ g'' d'' bes' g' d'] |
    bes[ es' g' bes' es'' g''] bes''[ g'' es'' bes' g' es'] |
    bes[ des' g' bes' des'' g''] bes''[ g'' des'' bes' g' des'] |
    bes[ e' g' bes' e'' g''] bes''[ g'' e'' bes' g' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.59))
    \euterpes-bars "39.37 71.16 101.00 132.32"
    \euterpes-places "6.56 9.61 12.89 16.01 19.14 22.26 25.78 27.96 30.39 32.34 34.92 37.18 | 41.95 44.06 46.40 49.60 52.02 54.37 57.65 59.68 62.18 64.21 66.63 68.82 | 73.66 75.93 78.43 80.61 82.80 85.30 87.72 89.67 91.94 93.97 96.39 98.73 | 103.50 105.53 108.73 111.00 113.19 116.39 118.81 121.00 123.50 125.61 127.95 130.14"
    bes16[ es' ges' bes' es'' ges''] bes''[ ges'' es'' bes' ges' es'] |
    bes[ d' f' bes' d'' f''] bes''[ f'' d'' bes' f' d'] \bar "||"
    b![ d' f' b'! d'' f''] b''![ f'' d'' b' f' d'] |
    b[ d' fis' b' d'' fis''] b''[ fis'' d'' b' fis' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.08))
    \euterpes-bars "33.67 67.57 100.77 132.17"
    \euterpes-places "6.41 8.75 11.09 13.36 15.54 17.97 20.23 22.57 24.76 26.95 29.21 31.25 | 36.01 39.06 42.57 44.68 47.88 51.09 53.66 55.69 58.19 60.23 62.65 64.76 | 69.91 72.96 76.32 78.35 81.63 84.83 87.17 89.52 91.94 94.05 96.55 98.58 | 103.27 105.30 108.73 111.00 113.19 116.62 118.97 121.23 123.65 125.76 128.18 130.37"
    b16[ d' g' b' d'' g''] b''[ g'' d'' b' g' d'] |
    b[ dis' fis' b' dis'' fis''] b''[ fis'' dis'' b' fis' dis'] |
    b[ dis' gis' b' dis'' gis''] b''[ gis'' dis'' b' gis' dis'] |
    b[ e' gis' b' e'' gis''] b''[ gis'' e'' b' gis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 168.63))
    \euterpes-bars "33.67 64.36 92.64 123.18 132.01"
    \euterpes-places "6.41 8.36 11.48 13.59 16.40 19.37 21.48 23.51 25.39 27.50 29.53 31.56 | 36.09 38.90 41.79 43.82 46.79 50.07 52.41 54.60 56.71 58.58 60.54 62.49 | 66.94 69.75 72.49 74.52 76.47 78.58 80.69 82.72 84.83 86.63 88.66 90.61 | 94.75 97.72 100.84 102.87 105.84 109.12 111.47 113.73 115.76 117.95 119.67 121.62 | 125.53 128.81"
    b16[ d' gis' b' d'' gis''] b''[ gis'' d'' b' gis' d'] |
    b[ eis' gis' b' eis'' gis''] b''[ gis'' eis'' b' gis' eis'] |
    b[ e'! g'! b' e''! g''!] b''[ g'' e'' b' g' e'] |
    b[ dis' fis' b' dis'' fis''] b''[ fis'' dis'' b' fis' dis'] |
    b4 r \bar "|."
  }
  \layout { indent = 22.05\mm short-indent = -3.35\mm line-width = 307.05\mm }
}
