\version "2.24.0"
\language "english"
\header {
  title = "The Angel Gabriel from Heaven Came"
  subtitle = "(Gabriel’s Message)"
  composer = "Basque carol"
  arranger = "arr. Edgar Pettman"
  poet = "S. Baring-Gould"
  tagline = ##f
}
\paper {
  property-defaults.fonts.serif = "Hoefler Text"
  two-sided = ##t
  inner-margin = 20\mm % binding side
  outer-margin = 12\mm
  first-page-number = 1
  print-page-number = ##f
}

global = {
  \key c \major
  \time 9/8
  \partial 8*1
}

sopranoMusic = {
  \relative {
    e'8 | a4 c8 b4 d8 c4 b8 |
    \time 12/8
    a4. b4. e,4.~e4 e8 |
    \time 9/8
    a4 c8 b4 d8 c4 b8 |
    \time 12/8
    a4.~a4^\markup { \italic "poco rit." } g8 a4.~a4 \bar "||" \break
    c8^\markup { \italic "a tempo" } | c4 d8 c4 b8 c4 d8 e4 e8 |
    \once \slurDashed d4.( c4.) b4.~b4 \breathe c8 |
    d4 c8 b4^\> a8 b4. e,4.\! | a4.( c8^\< b8 c8\! a4.^\>~a4)\!
    g8^\markup { \override #'(word-space . 2) \line \italic { rit. e dim. } } |
%    g8^\markup { \italic { rit. e dim. } } |
    \time 9/8
    a2.~a4 \bar "|."
  }
}

altoMusic = {
  \relative {
    e'8 | c4 e8 d4 f8 e4 d8 |
    \time 12/8
    e4. f4. d4.~d4 d8 |
    \time 9/8
    c4 e8 d4 f8 e4 f8 |
    \time 12/8
    e4. e4. e4.~e4
    e8 | e4 f8 e4 f8 g4 f8 e4 e8 |
    \once \slurDashed a4.( a4.) a4.( g4) g8 |
    d4 d8 d4 d8 d4. d4. | c4.( f4. e4.) e4. | c2.~c4
  }
}

tenorMusic = {
  \relative {
    e8 | e4 e8 e4 e8 e4 e8 |
    \time 12/8
    c'4. d4. b4.~b4 b8 |
    \time 9/8
    a4 a8 a4 a8 a4 b8 | c4. b4. c4.~c4
    c8 | c4 g8 g4 d'8 c4 b8 c4 c8 |
    \once \slurDashed a4.( d4.) d4.~d4
    \once \override BreathingSign.extra-offset = #'(0 . 2.5) \breathe c8
    a4 a8 a4 a8 a4. gs4. | a2.( c4.) b4. |
    \time 9/8
    a2.~a4
  }
}

bassMusic = {
  \relative {
    e8 | a,4 a8 a4 a8 a4 a8 |
    \time 12/8
    a'4. a4. a4.( gs4) gs8 |
    \time 9/8
    a4 a,8 a4 a8 a4 d8 | c4. e4. a4.~a4
    c,8 | c4 b8 c4 d8 e4 d8 c4 c8 |
    \once \slurDashed f4.( fs4.) g4.~g4 e8 |
    f4 f8 f4 f8 e4. e4. | f4.( d4. c4.) e4. <e a,>2.~<e a,>4
    
  }
}

% ---------- Lyrics (aligned to the soprano) ----------

Moff = \set ignoreMelismata = ##t
Mon = \unset ignoreMelismata

gloria = \lyricmode { \Moff Glo -- _ _ _ _ ri -- _ \Mon a! }

chorus = \lyricmode {
  Most high -- ly fa -- vour’d la -- dy,”
  \Moff Glo --  _ _ _ _ ri -- _ \Mon a!
}


verseOne = \lyricmode {
  \set stanza = "1."
  The an -- gel Ga -- bri -- el from hea -- ven came,
  His wings as drift -- ed snow, his \Moff eyes as \Mon _ flame:
  “All hail,” said he, “thou low -- ly maid -- en Ma  -- ry,
  Most high -- ly fa -- vour’d la -- dy,” \gloria
}

verseTwo = \lyricmode {
  \set stanza = "2."
  “For known a bless -- ed Mo -- ther thou shalt be.
  All gen -- er -- a -- tions laud and \Moff hon -- our \Mon _ thee,
  Thy Son shall be Em -- man -- u -- el, \Moff by seers \Mon fore -- told.
  Most high -- ly fa -- vour’d la -- dy,” \gloria
}

verseThree = \lyricmode {
  \set stanza = "3."
  Then gen -- tle Ma -- ry meek -- ly bowed her head,
  “To me be as it pleas -- eth \Moff God,” she \Mon _ said,
  “My soul shall laud and mag -- ni -- fy his \Moff ho -- ly \Mon name.”
  Most high -- ly fa -- vour’d la -- dy,  \gloria
}

verseFour = \lyricmode {
  \set stanza = "4."
  Of her, Em -- man -- u -- el the Christ was born
  In Beth -- le -- hem, all on a \Moff Christ -- mas \Mon _ morn,
  And Chris -- tian folk through -- out the world will \Moff ev -- er \Mon say
  “Most high -- ly fa -- vour’d la -- dy,” \gloria
}

% ---------- Score ----------

\score {
  \new ChoirStaff <<
    \new Staff = "women" <<
      \new Voice = "soprano" { \voiceOne \global \sopranoMusic }
      \new Voice = "alto"    { \voiceTwo \global \altoMusic }
    >>
    % Lyrics placed here sit between the two staves
    \new Lyrics \lyricsto "soprano" \verseOne
    \new Lyrics \lyricsto "soprano" \verseTwo
    \new Lyrics \lyricsto "soprano" \verseThree
    \new Lyrics \lyricsto "soprano" \verseFour
    \new Staff = "men" <<
      \clef bass
      \new Voice = "tenor" { \voiceOne \global \tenorMusic }
      \new Voice = "bass"  { \voiceTwo \global \bassMusic }
    >>
  >>
  \layout {
   indent = 0
    \context {
      \Score
      \omit BarNumber
      \override BreathingSign.extra-offset = #'(0 . 1)
    }
    \context {
      \Lyrics
      \override LyricHyphen.minimum-distance = #1
      \override LyricSpace.minimum-distance = #0.8

      %\override LyricText.font-size = #1
    }
  }
  \midi { \tempo 4 = 90 }
}
