\version "2.24.0"
\language "english"
\header {
  title = "Beautiful Star of Bethlehem"
  composer = "R. Fisher Boyce"
  poet = "arr. Adger M. Pace"
  tagline = ##f
}
\paper {
  property-defaults.fonts.serif = "Hoefler Text"
  two-sided = ##t
  inner-margin = 20\mm % binding side
  outer-margin = 12\mm
  first-page-number = 2         % want first page to be a verso (left)
  print-page-number = ##f
}

global = {
  \key g \major
  \time 12/8
  \partial 8*4
}

% ---------- Music (placeholder notes) ----------

sopranoMusic = {
  \relative {
    d'8 g a b | d4 d8 d4 b8 g4. b8 a g | e4 g8 g4 e8 d4. \bar "."  g8 a b |
    d4 d8 d4 b8 g4. g4. | a2.~ a4 d,8 g8 a8 b8 | d4 d8 d4 b8 g4. b8 a8 g8 |
    e4 g8 g4 e8 d4. g8 a8 b8 | d4 d8 d4 b8 g4. a4. |
    g2.~g4 \bar "." \pageBreak
    % chorus
    d8 g8 a8 b8 | d2.~d4 e8 d4 b8 | g2.~g4. g8 a b | d4 d8 d4 b8 g4. g4. |
    a2.~a4 d,8 g8 a8 b8 | d4 d8 d4 b8 g4. b8 a g |  e4 g8 g4 e8 d4. g8 a8 b8 |
    d4 d8 d4 b8 g4. a4. | g2.~g4 \bar ":|."
  }
}

altoMusic = {
  \relative {
    d'8 d d g | g4 g8 g4 g8 d4. d8 d8 d8 | c4 e8 e4 c8 b4. d8 d g |
    g4 g8 g4 g8 d4. e4. | fs4. e4. d4
    % sign
    d8 d d g | g4 g8 g4 g8 d4. d8 d d |
    c4 e8 e4 c8 b4. d8 d g | g4 g8 g4 g8 g4( e8) fs4. |
    d4. e4. d4
    % chorus
    r8 r4. | g8 g g fs fs fs g4.~g4. | d4 d8 e4 e8 d4. d8 d g |
    g4 g8 g4 g8 d4. e4. | fs4. e4. d4
    % dal segno al fine
    d8 d d g | g4 g8 g4 g8 d4. d8 d d |
    c4 e8 e4 c8 b4. d8 d g | g4 g8 g4 g8 g4( e8) fs4. |
    d4. e4. d4
    
  }
}

tenorMusic = {
  \relative {
    b8 b c d | b4 b8 b4 d8 b4. g8 fs g | g4 c8 c4 g8 g4. b8 c d |
    b4 b8 b4 d8 b4. b4. | d4. cs4.
    % sign
    d4 b8 b c d | b4 b8 b4 d8 b4. g8 fs8 g8 |
    g4 c8 c4 g8 g4. b8 c d | b4 b8 b4 d8 cs4. c4. | b4. c4. b4
    % chorus
    r8 r4. | b8 b b a a a b4.~b4. | b4 b8 c4 c8 b4. b8 c d |
    b4 b8 b4 d8 b4. b4. | d4. cs4. d4
    % dal segno al fine
    b8 b c d | b4 b8 b4 d8 b4. g8 fs8 g8 |
    g4 c8 c4 g8 g4. b8 c d | b4 b8 b4 d8 cs4. c4. | b4. c4. b4
    
    
  }
}

bassMusic = {
  \relative {
    g8 g g g | g4 g8 g4 g8 g4. g,8 a b | c4 c8 c4 c8 g4. g'8 g g |
    g4 g8 g4 g8 g4. e4. | d4. e4. fs4
    % sign
    g8 g g g | g4 g8 g4 g8 g4. g,8 a b | c4 c8 c4 c8 g4. g'8 g g |
    g4 g8 g4 g8 e4. d4. <g g,>2.~<g g,>4
    % chorus
    r8 r4. | g8 g g d d d g4.~g4. | g4 g8 c,4 c8 g'4. g8 g g |
    g4 g8 g4 g8 g4. e4. | d4. e4. fs4
    % D. S. al fine
    g8 g g g | g4 g8 g4 g8 g4. g,8 a b | c4 c8 c4 c8 g4. g'8 g g |
    g4 g8 g4 g8 e4. d4. <g g,>2.~<g g,>4    
  }
}

% ---------- Lyrics (aligned to the soprano) ----------

endingEcho = \lyricmode {
  \repeat unfold 10 \skip 1
  shine on.
}

chorusSoprano = \lyricmode {
  Oh, beau -- ti -- ful star of Beth -- le -- hem,
  Shine up -- on us un -- til the glo -- ry dawn;
  Oh give us thy light to light the way in -- to the land of per -- fect day,
  Beau -- ti -- ful star of Beth -- le -- hem, shine on.
}

chorusOther = \lyricmode {
  Beau -- ti -- ful, beau -- ti -- ful star, star of Beth -- le -- hem,
  \repeat unfold 9 \skip 1
  % Shine up -- on us un -- til the glo -- ry
  glo -- ry dawn;
  \repeat unfold 17 \skip 1
  \endingEcho
}

verseOne = \lyricmode {
  \set stanza = "1."
  Oh, beau -- ti -- ful star of Beth -- le -- hem, shin -- ing a -- far
  through sha -- dows dim,
  Giv -- ing a light for those who long have
  \set associatedVoice = "alto"
  gone, have
  \set associatedVoice = "soprano"
  gone;
  And guid -- ing
  the wise men on their way un -- to the place where Je -- sus lay,
  \repeat unfold 10 \skip 1
  \chorusSoprano
}

verseTwo = \lyricmode {
  \set stanza = "2."
  Oh beau -- ti -- ful star, the hope of light, guid -- ing the pil -- grim
  through the night,
  O -- ver the moun -- tain till the break of
  \set associatedVoice = "alto"
  dawn, of
  \set associatedVoice = "soprano"
  dawn;
  And in -- to
  the light of per -- fect day
  it will give out a love -- ly ray,
  Beau -- ti -- ful star of Beth -- le -- hem, shine
  \set associatedVoice = "alto"
  on.
  \skip 1 \skip 1
  \chorusOther
  % Beau -- ti -- ful star of
  % Beth -- le -- hem,
  % shine
  %   on, shine on.
  % \chorusOther
}

verseThree = \lyricmode {
  \set stanza = "3."
  Oh beau -- ti -- ful star, the hope of rest, for the re -- deemed, the good,
  and blest,
  Yon -- der in glo -- ry when the crown is
  \set associatedVoice = "alto"
  won, is
  \set associatedVoice = "soprano"
  won;
  For Je -- sus is
  now that star
  di -- vine, bright -- er and bright -- er he will
  \set associatedVoice = "alto"
  shine,
  \endingEcho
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
    }
   % \context {
   %   \Lyrics
   %   \override LyricText.font-size = #1
   % }
  }
  \midi { \tempo 4 = 90 }
}
