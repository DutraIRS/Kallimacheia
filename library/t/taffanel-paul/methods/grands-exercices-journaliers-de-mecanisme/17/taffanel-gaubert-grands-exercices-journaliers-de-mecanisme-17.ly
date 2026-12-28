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
% Exercise 17: printed pages 134. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 12.00\mm
  line-width = 297.00\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 134
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \raise #2.97 \with-dimensions #'(0 . 0) #'(-2.97 . 0) \fill-line { \line { \hspace #62.02 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.97 \with-dimensions #'(0 . 0) #'(-2.97 . 0) \fill-line { \line { \hspace #62.02 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
octaveHigher = { \ottava 1 \set Staff.ottavation = "8" }

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(2.19 . -9.89) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "17" } \fontsize #0.6 \line { \bold " — " \bold \italic "SUR LE TRILLE" } }
  \translate #'(2.81 . -158.93) \fontsize #-0.7 \italic \override #'(line-width . 108.03) \justify-line { "N." "B." "—" "Arrivé" "à" "la" "fin" "de" "la" "Quatrième" "Partie" "de" "la" "Méthode," "l’élève" "travaillera" "utilement" "les" "ouvrages" "suivants:" }
  \translate #'(16.87 . -162.83) \fontsize #-2.7 \bold \override #'(line-width . 13.44) \justify-line { "Marcel" "MOYSE" }
  \translate #'(32.65 . -162.52) \fontsize #-3.0 \bold \italic \override #'(line-width . 38.12) \justify-line { "EXERCICES" "TECHNIQUES" "POUR" "LA" "FLÛTE" }
  \translate #'(71.63 . -162.21) \fontsize #-0.3 "(Liaisons)"
  \translate #'(16.87 . -166.04) \fontsize #-1.8 \bold "GARIBOLDI"
  \translate #'(32.49 . -165.72) \fontsize #-3.0 \bold \italic \override #'(line-width . 33.82) \justify-line { "GRANDS" "EXERCICES" "POUR" "LA" "FLÛTE" }
  \translate #'(22.34 . -168.85) \fontsize #-6.4 \bold "»"
  \translate #'(32.65 . -168.54) \fontsize #-2.9 \bold \italic \override #'(line-width . 68.50) \justify-line { "DOUZE" "ÉTUDES" "DE" "PERFECTIONNEMENT" "ET" "DE" "VIRTUOSITÉ" "POUR" "FLÛTE" }
  \translate #'(22.50 . -171.82) \fontsize #-6.4 \bold "»"
  \translate #'(32.49 . -171.66) \fontsize #-2.7 \bold \italic \override #'(line-width . 42.42) \justify-line { "GRANDES" "ÉTUDES" "DE" "STYLE" "POUR" "LA" "FLÛTE" }
  \translate #'(17.18 . -175.25) \fontsize #-2.5 \bold "MIRAMONT"
  \translate #'(32.49 . -174.79) \fontsize #-3.0 \bold \italic \override #'(line-width . 45.23) \justify-line { "QUINZE" "ÉTUDES" "DE" "MÉCANISME" "POUR" "LA" "FLÛTE" }
  \translate #'(17.18 . -178.38) \fontsize #-2.3 \bold "CAMUS"
  \translate #'(32.65 . -177.91) \fontsize #-2.8 \bold \italic \override #'(line-width . 36.56) \justify-line { "SIX" "GRANDES" "ÉTUDES" "POUR" "LA" "FLÛTE," }
  \translate #'(70.07 . -177.44) \fontsize #-1.5 \override #'(line-width . 20.15) \justify-line { "revues" "par" "L." "FLEURY." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.60))
    \euterpes-bars "68.66 123.57"
    \euterpes-places "12.73 14.45 16.33 17.97 19.76 21.40 23.04 24.68 26.56 28.20 30.00 31.71 33.43 35.15 37.03 38.67 40.54 42.34 44.06 45.77 47.49 49.29 50.93 52.65 54.44 56.24 57.96 59.76 61.47 63.35 65.07 66.86 | 70.61 72.41 73.89 75.54 77.25 78.97 80.61 82.41 84.05 85.69 87.33 89.20 90.85 92.64 94.36 96.00 97.48 99.20 100.92 102.72 104.28 105.92 107.72 109.51 111.00 113.03 114.44 116.93 118.58 121.67"
    \repeat volta 2 {
    d32[( e d \innerEnd e \innerStart d e d e] d[ e d \innerEnd e \innerStart d e d e] d[ e d \innerEnd e \innerStart d e d e] d[ e d \innerEnd e \innerStart d e d e] |
    d32[ e d \innerEnd e \innerStart d e d e] d[ e d \innerEnd e \innerStart d e d e] d[ e d \innerEnd e \innerStart d e d e] d[ e d cis] d16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.51))
    \euterpes-bars "68.11 130.60"
    \euterpes-places "5.70 8.51 10.39 12.26 14.22 16.09 18.04 20.07 21.95 23.82 25.70 27.50 29.45 31.32 33.28 35.07 37.18 38.90 40.70 42.73 44.60 46.56 48.43 50.15 52.26 54.05 56.09 57.88 59.83 61.79 63.66 65.77 | 70.69 73.58 75.61 77.49 79.36 81.32 83.11 84.99 86.94 88.89 90.92 92.88 94.75 96.47 98.50 100.38 102.48 104.36 106.31 108.19 110.06 111.94 113.97 115.76 117.72 119.59 121.54 123.50 125.53 128.68"
    d32[( es d \innerEnd es \innerStart d es d es] d[ es d \innerEnd es \innerStart d es d es] d[ es d \innerEnd es \innerStart d es d es] d[ es d \innerEnd es \innerStart d es d es] |
    d32[ es d \innerEnd es \innerStart d es d es] d[ es d \innerEnd es \innerStart d es d es] d[ es d \innerEnd es \innerStart d es d es] d[ es d c] d16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.44))
    \euterpes-bars "13.36 35.07 44.91 66.79 76.55 98.50 108.58 131.70"
    \euterpes-places "5.94 10.00 | 15.47 18.90 22.18 24.06 26.01 27.81 29.76 33.05 | 37.65 41.56 | 47.02 50.46 53.82 55.62 57.49 60.23 62.02 64.98 | 69.13 73.43 | 78.82 82.25 85.69 87.56 89.36 92.02 93.89 96.75 | 100.92 105.14 | 110.53 113.97 117.09 119.20 121.07 123.11 125.06 129.18"
    \once \override Beam.positions = #'(1.8 . 2.0) \repeat tremolo 16 { es32( f } |
    \repeat tremolo 12 { es32 f } es[ f es d] es16) r |
    \once \override Beam.positions = #'(1.8 . 1.8) \repeat tremolo 16 { dis32( e } |
    \repeat tremolo 12 { dis32 e } dis[ e dis cis] dis16) r |
    \once \override Beam.positions = #'(1.8 . 2.0) \repeat tremolo 16 { e32( fis } |
    \repeat tremolo 12 { e32 fis } e[ fis e dis] e16) r |
    \once \override Beam.positions = #'(1.4 . 1.8) \repeat tremolo 16 { e32( f } |
    \repeat tremolo 12 { e32 f } e[ f e d] e16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.35))
    \euterpes-bars "13.59 35.15 45.15 67.02 77.02 98.89 108.73 131.70"
    \euterpes-places "6.17 10.31 | 15.62 19.22 22.42 24.29 26.17 28.04 30.07 33.22 | 37.81 41.87 | 47.18 50.77 53.90 55.77 57.57 60.23 62.10 65.15 | 69.60 73.74 | 79.13 82.72 85.69 87.64 89.60 91.47 93.50 96.84 | 101.39 105.30 | 111.00 114.28 117.40 119.51 121.31 123.26 125.14 129.20"
    \once \override Beam.positions = #'(2.5 . 2.6) \repeat tremolo 16 { f32( g } |
    \repeat tremolo 12 { f32 g } f[ g f e] f16) r |
    \once \override Beam.positions = #'(2.2 . 2.5) \repeat tremolo 16 { f32( ges } |
    \repeat tremolo 12 { f32 ges } f[ ges f es] f16) r |
    \once \override Beam.positions = #'(2.8 . 2.9) \repeat tremolo 16 { ges32( as } |
    \repeat tremolo 12 { ges32 as } ges[ as ges f] ges16) r |
    \once \override Beam.positions = #'(2.1 . 2.3) \repeat tremolo 16 { fis32( g } |
    \repeat tremolo 12 { fis32 g } fis[ g fis e] fis16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.04))
    \euterpes-bars "13.75 35.39 45.31 67.33 77.33 99.05 109.05 131.70"
    \euterpes-places "6.33 10.39 | 15.94 19.37 22.50 24.45 26.40 29.14 31.01 33.72 | 37.81 42.02 | 47.18 50.77 54.05 56.16 57.96 59.76 61.79 65.23 | 69.91 73.97 | 79.28 82.88 86.00 87.88 89.67 91.70 93.58 96.97 | 101.70 105.76 | 111.47 114.59 117.72 119.75 121.62 124.51 126.46 129.71"
    \once \override Beam.positions = #'(2.7 . 2.9) \repeat tremolo 16 { g32( a } |
    \repeat tremolo 12 { g32 a } g[ a g fis] g16) r |
    \once \override Beam.positions = #'(3.0 . 3.3) \repeat tremolo 16 { g32( as } |
    \repeat tremolo 12 { g32 as } g[ as g f] g16) r |
    \once \override Beam.positions = #'(3.2 . 3.5) \repeat tremolo 16 { as32( bes } |
    \repeat tremolo 12 { as32 bes } as[ bes as g] as16) r |
    \once \override Beam.positions = #'(2.3 . 2.5) \repeat tremolo 16 { gis32( a } |
    \repeat tremolo 12 { gis32 a } gis[ a gis fis] gis16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.91))
    \euterpes-bars "13.98 35.54 45.54 67.49 77.25 99.13 109.20 131.70"
    \euterpes-places "6.56 10.62 | 15.94 19.68 22.89 24.76 26.48 29.29 31.01 33.82 | 37.96 41.95 | 47.49 51.09 54.37 56.16 58.04 59.91 61.87 65.35 | 69.91 74.05 | 79.60 82.72 86.08 87.96 89.91 91.86 93.81 97.11 | 101.70 105.92 | 111.78 114.90 118.26 120.22 121.93 124.90 126.62 129.77"
    \once \override Beam.positions = #'(3.1 . 3.4) \repeat tremolo 16 { a32( b } |
    \repeat tremolo 12 { a32 b } a[ b a gis] a16) r |
    \once \override Beam.positions = #'(3.2 . 3.4) \repeat tremolo 16 { a32( bes } |
    \repeat tremolo 12 { a32 bes } a[ bes a g] a16) r |
    \once \override Beam.positions = #'(-3.7 . -3.5) \repeat tremolo 16 { bes32( c' } |
    \repeat tremolo 12 { bes32 c' } bes[ c' bes a] bes16) r |
    \once \override Beam.positions = #'(2.9 . 3.1) \repeat tremolo 16 { ais32( b } |
    \repeat tremolo 12 { ais32 b } ais[ b ais gis] ais16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.48))
    \euterpes-bars "14.22 35.85 45.62 67.41 77.41 99.28 109.44 131.70"
    \euterpes-places "6.64 10.94 | 16.33 20.23 23.28 25.15 26.95 29.68 31.40 34.16 | 38.12 42.34 | 47.88 51.48 54.44 56.48 58.43 60.30 62.18 65.42 | 69.91 74.13 | 79.52 82.80 86.16 88.03 89.99 91.86 93.81 97.20 | 101.94 106.08 | 111.70 115.14 118.42 120.45 122.17 124.98 127.01 129.92"
    \once \override Beam.positions = #'(-3.6 . -3.4) \repeat tremolo 16 { b32( cis' } |
    \repeat tremolo 12 { b32 cis' } b[ cis' b ais] b16) r |
    \once \override Beam.positions = #'(-3.6 . -3.4) \repeat tremolo 16 { b32( c' } |
    \repeat tremolo 12 { b32 c' } b[ c' b a] b16) r |
    \once \override Beam.positions = #'(-3.6 . -3.3) \repeat tremolo 16 { c'32( d' } |
    \repeat tremolo 12 { c'32 d' } c'[ d' c' b] c'16) r |
    \once \override Beam.positions = #'(-3.6 . -3.3) \repeat tremolo 16 { c'32( des' } |
    \repeat tremolo 12 { c'32 des' } c'[ des' c' bes] c'16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.54))
    \euterpes-bars "18.67 46.09 60.38 87.67 103.42 131.70"
    \euterpes-places "7.03 13.20 | 21.40 26.87 31.32 33.74 36.01 38.43 40.62 44.01 | 49.29 54.76 | 62.80 68.04 73.19 75.54 77.96 80.38 82.64 85.76 | 92.02 98.11 | 105.84 111.15 116.39 118.81 121.07 124.12 126.46 129.71"
    \once \override Beam.positions = #'(-3.4 . -2.8) \repeat tremolo 16 { des'32( es' } |
    \repeat tremolo 12 { des'32 es' } des'[ es' des' c'] des'16) r |
    \once \override Beam.positions = #'(-3.5 . -3.1) \repeat tremolo 16 { cis'32( d' } |
    \repeat tremolo 12 { cis'32 d' } cis'[ d' cis' b] cis'16) r }
    \octaveHigher
    \once \override Beam.positions = #'(-3.3 . -2.9) \repeat tremolo 16 { d''32( e'' } |
    \repeat tremolo 12 { d''32 e'' } d''[ e'' d'' cis''] d''16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.03))
    \euterpes-bars "14.61 36.01 46.16 67.80 77.96 99.59 109.75 131.70"
    \euterpes-places "7.03 11.48 | 16.72 20.31 23.59 25.54 27.42 29.29 31.17 34.17 | 38.98 42.73 | 48.27 51.40 54.99 56.87 58.74 60.54 62.57 65.81 | 70.46 74.36 | 80.22 83.50 86.86 88.66 90.45 93.11 94.99 97.84 | 102.09 106.23 | 111.78 115.53 118.65 120.45 122.40 125.06 127.01 129.92"
    \once \override Beam.positions = #'(-3.2 . -2.9) \repeat tremolo 16 { d''32( es'' } |
    \repeat tremolo 12 { d''32 es'' } d''[ es'' d'' c''] d''16) r |
    \once \override Beam.positions = #'(-2.9 . -2.6) \repeat tremolo 16 { es''32( f'' } |
    \repeat tremolo 12 { es''32 f'' } es''[ f'' es'' d''] es''16) r |
    \once \override Beam.positions = #'(-3.2 . -2.9) \repeat tremolo 16 { dis''32( e'' } |
    \repeat tremolo 12 { dis''32 e'' } dis''[ e'' dis'' cis''] dis''16) r |
    \once \override Beam.positions = #'(-2.7 . -2.4) \repeat tremolo 16 { e''32( fis'' } |
    \repeat tremolo 12 { e''32 fis'' } e''[ fis'' e'' dis''] e''16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.29))
    \euterpes-bars "14.92 36.48 46.48 68.19 78.27 99.83 109.98 131.70"
    \euterpes-places "7.26 11.40 | 16.72 20.31 23.67 25.62 27.57 29.37 31.40 34.55 | 38.98 42.96 | 48.59 52.34 55.38 57.26 59.13 61.01 63.04 66.23 | 70.61 74.75 | 80.22 83.82 87.10 88.89 90.61 93.34 95.06 98.02 | 102.48 106.55 | 112.09 115.84 118.97 120.92 122.79 124.67 126.54 129.74"
    \once \override Beam.positions = #'(-2.6 . -2.4) \repeat tremolo 16 { e''32( f'' } |
    \repeat tremolo 12 { e''32 f'' } e''[ f'' e'' d''] e''16) r |
    \once \override Beam.positions = #'(-2.0 . -1.9) \repeat tremolo 16 { f''32( g'' } |
    \repeat tremolo 12 { f''32 g'' } f''[ g'' f'' e''] f''16) r |
    \once \override Beam.positions = #'(-2.2 . -2.0) \repeat tremolo 16 { f''32( ges'' } |
    \repeat tremolo 12 { f''32 ges'' } f''[ ges'' f'' es''] f''16) r |
    \once \override Beam.positions = #'(-1.9 . -1.6) \repeat tremolo 16 { ges''32( as'' } |
    \repeat tremolo 12 { ges''32 as'' } ges''[ as'' ges'' f''] ges''16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.12))
    \euterpes-bars "15.23 36.79 46.56 68.58 78.50 100.14 110.06 131.70"
    \euterpes-places "6.87 12.73 | 17.26 21.01 24.06 26.01 27.96 29.84 31.64 34.83 | 38.98 42.96 | 48.82 52.26 55.46 57.33 59.29 62.10 64.05 66.86 | 70.69 74.91 | 80.61 84.21 87.25 89.05 91.00 92.80 94.91 98.15 | 102.56 106.62 | 112.48 116.08 119.20 121.07 122.87 124.90 126.86 129.86"
    \once \override Beam.positions = #'(-2.8 . -2.5) \repeat tremolo 16 { fis''32( g'' } |
    \repeat tremolo 12 { fis''32 g'' } fis''[ g'' fis'' e''] fis''16) r |
    \once \override Beam.positions = #'(-1.8 . -1.8) \repeat tremolo 16 { g''32( a'' } |
    \repeat tremolo 12 { g''32 a'' } g''[ a'' g'' fis''] g''16) r |
    \once \override Beam.positions = #'(-1.8 . -1.4) \repeat tremolo 16 { g''32( as'' } |
    \repeat tremolo 12 { g''32 as'' } g''[ as'' g'' f''] g''16) r |
    \once \override Beam.positions = #'(-1.6 . -1.3) \repeat tremolo 16 { as''32( bes'' } |
    \repeat tremolo 12 { as''32 bes'' } as''[ bes'' as'' g''] as''16) r |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.28))
    \euterpes-bars "14.92 36.40 46.01 68.11 77.88 99.59 109.59 130.73"
    \euterpes-places "7.89 11.64 | 17.03 20.31 23.28 25.15 26.87 29.60 31.56 34.56 | 38.67 42.49 | 47.96 51.55 54.52 56.40 58.43 60.38 62.41 65.95 | 70.61 74.13 | 80.07 83.19 86.39 88.19 89.99 92.72 94.52 97.66 | 102.02 105.76 | 111.62 115.06 118.34 120.37 122.32 124.12 125.92 129.50"
    \once \override Beam.positions = #'(-1.9 . -1.5) \repeat tremolo 16 { gis''32( a'' } |
    \repeat tremolo 12 { gis''32 a'' } gis''[ a'' gis'' fis''] gis''16) r |
    \once \override Beam.positions = #'(-1.5 . -1.4) \repeat tremolo 16 { a''32( bes'' } |
    \repeat tremolo 12 { a''32 bes'' } a''[ bes'' a'' g''] a''16) r |
    \once \override Beam.positions = #'(-1.3 . -1.1) \repeat tremolo 16 { ais''32( b'' } |
    \repeat tremolo 12 { ais''32 b'' } ais''[ b'' ais'' gis''] ais''16) r |
    \once \override Beam.positions = #'(-0.9 . -0.9) \repeat tremolo 16 { b''32( c''' } |
    \repeat tremolo 12 { b''32 c''' } b''[ c''' b'' a''] b''16) r \ottava 0 \bar "|."
  }
  \layout { indent = 13.05\mm short-indent = -2.47\mm line-width = 295.41\mm }
}
