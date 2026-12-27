-- Wordwell: curated English dictionary. Safe to import more than once.
CREATE DATABASE IF NOT EXISTS wordwell CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wordwell;
CREATE TABLE IF NOT EXISTS words (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    word VARCHAR(50) NOT NULL UNIQUE,
    part_of_speech VARCHAR(30) NOT NULL,
    definition VARCHAR(255) NOT NULL,
    example VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS synonyms (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    word_id INT UNSIGNED NOT NULL,
    synonym VARCHAR(80) NOT NULL,
    UNIQUE KEY unique_synonym (word_id, synonym),
    FOREIGN KEY (word_id) REFERENCES words(id) ON DELETE CASCADE
) ENGINE=InnoDB;

START TRANSACTION;
INSERT INTO words (word, part_of_speech, definition, example) VALUES
    ('happy', 'adjective', 'Feeling or showing pleasure and contentment.', 'She was happy to hear the good news.'),
    ('beautiful', 'adjective', 'Pleasing to the senses or mind.', 'They watched a beautiful sunset.'),
    ('brave', 'adjective', 'Willing to face danger or difficulty.', 'The brave firefighter entered the building.'),
    ('serene', 'adjective', 'Calm, peaceful, and free from disturbance.', 'The lake was serene at dawn.'),
    ('creative', 'adjective', 'Able to produce original ideas or things.', 'Her creative approach solved the problem.'),
    ('sad', 'adjective', 'Feeling sorrow or unhappiness.', 'He felt sad after saying goodbye.'),
    ('fast', 'adjective', 'Moving or happening at high speed.', 'The fast train reached the city before noon.'),
    ('slow', 'adjective', 'Moving or happening at a low speed.', 'We took a slow walk through the park.'),
    ('big', 'adjective', 'Large in size or extent.', 'A big tree stood beside the house.'),
    ('small', 'adjective', 'Limited in size or amount.', 'She carried a small bag.'),
    ('smart', 'adjective', 'Showing intelligence or good judgment.', 'That was a smart decision.'),
    ('kind', 'adjective', 'Showing care and consideration for others.', 'A kind neighbor helped us.'),
    ('angry', 'adjective', 'Feeling strong displeasure.', 'He was angry about the unfair decision.'),
    ('strong', 'adjective', 'Having great physical power or strength.', 'The strong athlete lifted the weight.'),
    ('weak', 'adjective', 'Lacking strength or power.', 'She felt weak after the illness.'),
    ('bright', 'adjective', 'Giving out or reflecting much light.', 'A bright light filled the room.'),
    ('quiet', 'adjective', 'Making little or no noise.', 'The library was quiet in the morning.'),
    ('loud', 'adjective', 'Producing much noise.', 'The loud music woke the neighbors.'),
    ('easy', 'adjective', 'Requiring little effort or difficulty.', 'The first question was easy.'),
    ('hard', 'adjective', 'Requiring significant effort or skill.', 'It was a hard problem to solve.'),
    ('important', 'adjective', 'Having great value or significance.', 'This is an important meeting.'),
    ('interesting', 'adjective', 'Holding someone''s attention or curiosity.', 'The book tells an interesting story.'),
    ('funny', 'adjective', 'Causing laughter or amusement.', 'He told a funny joke.'),
    ('honest', 'adjective', 'Truthful and free from deception.', 'She gave an honest answer.'),
    ('careful', 'adjective', 'Acting with attention to avoid mistakes.', 'Be careful when crossing the road.'),
    ('clean', 'adjective', 'Free from dirt or impurities.', 'The room was clean and tidy.'),
    ('cold', 'adjective', 'Having a low temperature.', 'It was a cold winter evening.'),
    ('hot', 'adjective', 'Having a high temperature.', 'The soup was still hot.'),
    ('new', 'adjective', 'Recently made, introduced, or discovered.', 'She bought a new notebook.'),
    ('old', 'adjective', 'Having existed for a long time.', 'They visited an old castle.'),
    ('help', 'verb', 'To make it easier for someone to do something.', 'Could you help me carry this box?'),
    ('begin', 'verb', 'To start doing or experiencing something.', 'We begin the lesson at nine.'),
    ('finish', 'verb', 'To bring something to an end.', 'Please finish your work before lunch.'),
    ('improve', 'verb', 'To make or become better.', 'Practice will improve your writing.'),
    ('explain', 'verb', 'To make something clear or understandable.', 'The teacher will explain the answer.'),
    ('choose', 'verb', 'To decide which option to take.', 'Choose the word that fits the sentence.'),
    ('think', 'verb', 'To use the mind to consider something.', 'Take a moment to think about the question.'),
    ('speak', 'verb', 'To express thoughts using words.', 'She will speak at the conference.'),
    ('look', 'verb', 'To direct one''s eyes toward something.', 'Look at the picture on the wall.'),
    ('make', 'verb', 'To bring something into existence.', 'They make furniture by hand.'),
    ('find', 'verb', 'To discover something after searching.', 'I hope to find my missing keys.'),
    ('ask', 'verb', 'To request information or an answer.', 'You can ask a question at any time.'),
    ('answer', 'noun', 'A reply to a question.', 'She wrote her answer on the paper.'),
    ('idea', 'noun', 'A thought or suggestion about what to do.', 'He shared an idea for the project.'),
    ('journey', 'noun', 'An act of traveling from one place to another.', 'Our journey took three days.'),
    ('friend', 'noun', 'A person with whom one shares affection or trust.', 'My friend called me yesterday.'),
    ('problem', 'noun', 'A matter that requires a solution.', 'We worked together to solve the problem.'),
    ('success', 'noun', 'The achievement of a desired result.', 'Their hard work led to success.'),
    ('peace', 'noun', 'A state of calm or freedom from conflict.', 'She found peace in the garden.'),
    ('hope', 'noun', 'A feeling of expectation for a positive outcome.', 'They held on to hope during the difficult time.'),
    ('curious', 'adjective', 'Eager to learn or know something.', 'The curious child asked many questions.'),
    ('confident', 'adjective', 'Feeling sure of one''s abilities or judgment.', 'She felt confident before the presentation.'),
    ('patient', 'adjective', 'Able to wait without becoming annoyed.', 'He was patient with the new students.'),
    ('generous', 'adjective', 'Willing to give or share more than expected.', 'A generous donor supported the school.'),
    ('gentle', 'adjective', 'Showing a mild, kind, or tender manner.', 'She spoke in a gentle voice.'),
    ('calm', 'adjective', 'Free from agitation or excitement.', 'Stay calm during the exam.'),
    ('clear', 'adjective', 'Easy to understand or perceive.', 'The instructions were clear.'),
    ('simple', 'adjective', 'Easy to understand or do.', 'The app has a simple interface.'),
    ('quick', 'adjective', 'Moving or happening in a short time.', 'We made a quick decision.'),
    ('wise', 'adjective', 'Showing good judgment based on experience.', 'Her wise advice helped us.')
ON DUPLICATE KEY UPDATE part_of_speech=VALUES(part_of_speech), definition=VALUES(definition), example=VALUES(example);

-- Each synonym references its dictionary word.
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'joyful' FROM words WHERE word = 'happy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'cheerful' FROM words WHERE word = 'happy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'glad' FROM words WHERE word = 'happy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'delighted' FROM words WHERE word = 'happy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'pleased' FROM words WHERE word = 'happy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'lovely' FROM words WHERE word = 'beautiful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'attractive' FROM words WHERE word = 'beautiful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'stunning' FROM words WHERE word = 'beautiful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gorgeous' FROM words WHERE word = 'beautiful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'elegant' FROM words WHERE word = 'beautiful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'courageous' FROM words WHERE word = 'brave';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'bold' FROM words WHERE word = 'brave';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fearless' FROM words WHERE word = 'brave';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'valiant' FROM words WHERE word = 'brave';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'daring' FROM words WHERE word = 'brave';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'peaceful' FROM words WHERE word = 'serene';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tranquil' FROM words WHERE word = 'serene';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'calm' FROM words WHERE word = 'serene';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'placid' FROM words WHERE word = 'serene';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'still' FROM words WHERE word = 'serene';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'inventive' FROM words WHERE word = 'creative';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'imaginative' FROM words WHERE word = 'creative';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'innovative' FROM words WHERE word = 'creative';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'original' FROM words WHERE word = 'creative';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'resourceful' FROM words WHERE word = 'creative';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unhappy' FROM words WHERE word = 'sad';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sorrowful' FROM words WHERE word = 'sad';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'downcast' FROM words WHERE word = 'sad';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gloomy' FROM words WHERE word = 'sad';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'dejected' FROM words WHERE word = 'sad';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'quick' FROM words WHERE word = 'fast';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'rapid' FROM words WHERE word = 'fast';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'swift' FROM words WHERE word = 'fast';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'speedy' FROM words WHERE word = 'fast';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fleet' FROM words WHERE word = 'fast';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sluggish' FROM words WHERE word = 'slow';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unhurried' FROM words WHERE word = 'slow';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'leisurely' FROM words WHERE word = 'slow';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gradual' FROM words WHERE word = 'slow';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'deliberate' FROM words WHERE word = 'slow';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'large' FROM words WHERE word = 'big';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'huge' FROM words WHERE word = 'big';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'enormous' FROM words WHERE word = 'big';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'substantial' FROM words WHERE word = 'big';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'immense' FROM words WHERE word = 'big';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'little' FROM words WHERE word = 'small';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tiny' FROM words WHERE word = 'small';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'compact' FROM words WHERE word = 'small';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'miniature' FROM words WHERE word = 'small';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'petite' FROM words WHERE word = 'small';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'intelligent' FROM words WHERE word = 'smart';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'clever' FROM words WHERE word = 'smart';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'bright' FROM words WHERE word = 'smart';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sharp' FROM words WHERE word = 'smart';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'wise' FROM words WHERE word = 'smart';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'caring' FROM words WHERE word = 'kind';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'considerate' FROM words WHERE word = 'kind';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'compassionate' FROM words WHERE word = 'kind';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gentle' FROM words WHERE word = 'kind';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'thoughtful' FROM words WHERE word = 'kind';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'furious' FROM words WHERE word = 'angry';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'irritated' FROM words WHERE word = 'angry';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'annoyed' FROM words WHERE word = 'angry';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'resentful' FROM words WHERE word = 'angry';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'outraged' FROM words WHERE word = 'angry';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'powerful' FROM words WHERE word = 'strong';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'robust' FROM words WHERE word = 'strong';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'mighty' FROM words WHERE word = 'strong';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sturdy' FROM words WHERE word = 'strong';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'muscular' FROM words WHERE word = 'strong';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'frail' FROM words WHERE word = 'weak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'feeble' FROM words WHERE word = 'weak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fragile' FROM words WHERE word = 'weak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'faint' FROM words WHERE word = 'weak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'puny' FROM words WHERE word = 'weak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'luminous' FROM words WHERE word = 'bright';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'radiant' FROM words WHERE word = 'bright';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'shining' FROM words WHERE word = 'bright';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'brilliant' FROM words WHERE word = 'bright';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gleaming' FROM words WHERE word = 'bright';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'silent' FROM words WHERE word = 'quiet';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'still' FROM words WHERE word = 'quiet';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'hushed' FROM words WHERE word = 'quiet';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'noiseless' FROM words WHERE word = 'quiet';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'peaceful' FROM words WHERE word = 'quiet';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'noisy' FROM words WHERE word = 'loud';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'booming' FROM words WHERE word = 'loud';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'deafening' FROM words WHERE word = 'loud';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'thunderous' FROM words WHERE word = 'loud';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'blaring' FROM words WHERE word = 'loud';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'simple' FROM words WHERE word = 'easy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'straightforward' FROM words WHERE word = 'easy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'effortless' FROM words WHERE word = 'easy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'uncomplicated' FROM words WHERE word = 'easy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'manageable' FROM words WHERE word = 'easy';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'difficult' FROM words WHERE word = 'hard';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tough' FROM words WHERE word = 'hard';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'challenging' FROM words WHERE word = 'hard';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'demanding' FROM words WHERE word = 'hard';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'arduous' FROM words WHERE word = 'hard';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'significant' FROM words WHERE word = 'important';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'essential' FROM words WHERE word = 'important';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'crucial' FROM words WHERE word = 'important';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'major' FROM words WHERE word = 'important';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'vital' FROM words WHERE word = 'important';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'engaging' FROM words WHERE word = 'interesting';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fascinating' FROM words WHERE word = 'interesting';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'compelling' FROM words WHERE word = 'interesting';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'intriguing' FROM words WHERE word = 'interesting';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'captivating' FROM words WHERE word = 'interesting';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'humorous' FROM words WHERE word = 'funny';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'amusing' FROM words WHERE word = 'funny';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'comical' FROM words WHERE word = 'funny';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'witty' FROM words WHERE word = 'funny';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'hilarious' FROM words WHERE word = 'funny';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'truthful' FROM words WHERE word = 'honest';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sincere' FROM words WHERE word = 'honest';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'candid' FROM words WHERE word = 'honest';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'trustworthy' FROM words WHERE word = 'honest';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'frank' FROM words WHERE word = 'honest';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'cautious' FROM words WHERE word = 'careful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'attentive' FROM words WHERE word = 'careful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'meticulous' FROM words WHERE word = 'careful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'thorough' FROM words WHERE word = 'careful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'prudent' FROM words WHERE word = 'careful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'spotless' FROM words WHERE word = 'clean';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'immaculate' FROM words WHERE word = 'clean';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unsoiled' FROM words WHERE word = 'clean';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tidy' FROM words WHERE word = 'clean';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'pure' FROM words WHERE word = 'clean';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'chilly' FROM words WHERE word = 'cold';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'cool' FROM words WHERE word = 'cold';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'frigid' FROM words WHERE word = 'cold';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'icy' FROM words WHERE word = 'cold';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'freezing' FROM words WHERE word = 'cold';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'warm' FROM words WHERE word = 'hot';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'heated' FROM words WHERE word = 'hot';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'scorching' FROM words WHERE word = 'hot';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sweltering' FROM words WHERE word = 'hot';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'boiling' FROM words WHERE word = 'hot';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fresh' FROM words WHERE word = 'new';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'recent' FROM words WHERE word = 'new';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'novel' FROM words WHERE word = 'new';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'modern' FROM words WHERE word = 'new';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'brand-new' FROM words WHERE word = 'new';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'ancient' FROM words WHERE word = 'old';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'aged' FROM words WHERE word = 'old';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'long-standing' FROM words WHERE word = 'old';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'antique' FROM words WHERE word = 'old';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'venerable' FROM words WHERE word = 'old';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'assist' FROM words WHERE word = 'help';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'aid' FROM words WHERE word = 'help';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'support' FROM words WHERE word = 'help';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'facilitate' FROM words WHERE word = 'help';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'serve' FROM words WHERE word = 'help';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'start' FROM words WHERE word = 'begin';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'commence' FROM words WHERE word = 'begin';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'initiate' FROM words WHERE word = 'begin';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'launch' FROM words WHERE word = 'begin';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'undertake' FROM words WHERE word = 'begin';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'complete' FROM words WHERE word = 'finish';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'conclude' FROM words WHERE word = 'finish';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'end' FROM words WHERE word = 'finish';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'finalize' FROM words WHERE word = 'finish';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'wrap up' FROM words WHERE word = 'finish';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'enhance' FROM words WHERE word = 'improve';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'refine' FROM words WHERE word = 'improve';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'develop' FROM words WHERE word = 'improve';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'upgrade' FROM words WHERE word = 'improve';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'better' FROM words WHERE word = 'improve';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'clarify' FROM words WHERE word = 'explain';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'describe' FROM words WHERE word = 'explain';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'elucidate' FROM words WHERE word = 'explain';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'interpret' FROM words WHERE word = 'explain';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'illustrate' FROM words WHERE word = 'explain';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'select' FROM words WHERE word = 'choose';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'pick' FROM words WHERE word = 'choose';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'opt for' FROM words WHERE word = 'choose';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'decide on' FROM words WHERE word = 'choose';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'settle on' FROM words WHERE word = 'choose';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'consider' FROM words WHERE word = 'think';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'ponder' FROM words WHERE word = 'think';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'reflect' FROM words WHERE word = 'think';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'contemplate' FROM words WHERE word = 'think';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'deliberate' FROM words WHERE word = 'think';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'talk' FROM words WHERE word = 'speak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'address' FROM words WHERE word = 'speak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'communicate' FROM words WHERE word = 'speak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'converse' FROM words WHERE word = 'speak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'utter' FROM words WHERE word = 'speak';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'gaze' FROM words WHERE word = 'look';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'glance' FROM words WHERE word = 'look';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'peer' FROM words WHERE word = 'look';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'observe' FROM words WHERE word = 'look';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'view' FROM words WHERE word = 'look';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'create' FROM words WHERE word = 'make';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'produce' FROM words WHERE word = 'make';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'construct' FROM words WHERE word = 'make';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'build' FROM words WHERE word = 'make';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'craft' FROM words WHERE word = 'make';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'discover' FROM words WHERE word = 'find';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'locate' FROM words WHERE word = 'find';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'uncover' FROM words WHERE word = 'find';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'identify' FROM words WHERE word = 'find';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'detect' FROM words WHERE word = 'find';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'inquire' FROM words WHERE word = 'ask';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'question' FROM words WHERE word = 'ask';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'query' FROM words WHERE word = 'ask';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'request' FROM words WHERE word = 'ask';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'seek' FROM words WHERE word = 'ask';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'response' FROM words WHERE word = 'answer';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'reply' FROM words WHERE word = 'answer';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'rejoinder' FROM words WHERE word = 'answer';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'solution' FROM words WHERE word = 'answer';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'concept' FROM words WHERE word = 'idea';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'notion' FROM words WHERE word = 'idea';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'thought' FROM words WHERE word = 'idea';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'proposal' FROM words WHERE word = 'idea';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'suggestion' FROM words WHERE word = 'idea';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'trip' FROM words WHERE word = 'journey';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'voyage' FROM words WHERE word = 'journey';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'expedition' FROM words WHERE word = 'journey';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'trek' FROM words WHERE word = 'journey';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'passage' FROM words WHERE word = 'journey';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'companion' FROM words WHERE word = 'friend';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'buddy' FROM words WHERE word = 'friend';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'pal' FROM words WHERE word = 'friend';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'confidant' FROM words WHERE word = 'friend';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'ally' FROM words WHERE word = 'friend';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'issue' FROM words WHERE word = 'problem';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'difficulty' FROM words WHERE word = 'problem';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'challenge' FROM words WHERE word = 'problem';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'obstacle' FROM words WHERE word = 'problem';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'complication' FROM words WHERE word = 'problem';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'achievement' FROM words WHERE word = 'success';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'accomplishment' FROM words WHERE word = 'success';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'triumph' FROM words WHERE word = 'success';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'victory' FROM words WHERE word = 'success';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'attainment' FROM words WHERE word = 'success';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tranquility' FROM words WHERE word = 'peace';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'harmony' FROM words WHERE word = 'peace';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'calm' FROM words WHERE word = 'peace';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'serenity' FROM words WHERE word = 'peace';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'quiet' FROM words WHERE word = 'peace';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'optimism' FROM words WHERE word = 'hope';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'expectation' FROM words WHERE word = 'hope';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'aspiration' FROM words WHERE word = 'hope';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'confidence' FROM words WHERE word = 'hope';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'inquisitive' FROM words WHERE word = 'curious';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'interested' FROM words WHERE word = 'curious';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'investigative' FROM words WHERE word = 'curious';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'questioning' FROM words WHERE word = 'curious';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'inquiring' FROM words WHERE word = 'curious';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'self-assured' FROM words WHERE word = 'confident';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'assured' FROM words WHERE word = 'confident';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'positive' FROM words WHERE word = 'confident';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'secure' FROM words WHERE word = 'confident';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'poised' FROM words WHERE word = 'confident';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tolerant' FROM words WHERE word = 'patient';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'understanding' FROM words WHERE word = 'patient';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'forbearing' FROM words WHERE word = 'patient';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'composed' FROM words WHERE word = 'patient';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'uncomplaining' FROM words WHERE word = 'patient';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'giving' FROM words WHERE word = 'generous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'charitable' FROM words WHERE word = 'generous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'bountiful' FROM words WHERE word = 'generous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'openhanded' FROM words WHERE word = 'generous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unselfish' FROM words WHERE word = 'generous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'soft' FROM words WHERE word = 'gentle';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tender' FROM words WHERE word = 'gentle';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'mild' FROM words WHERE word = 'gentle';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'kind' FROM words WHERE word = 'gentle';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'soothing' FROM words WHERE word = 'gentle';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'serene' FROM words WHERE word = 'calm';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'peaceful' FROM words WHERE word = 'calm';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'composed' FROM words WHERE word = 'calm';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tranquil' FROM words WHERE word = 'calm';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'collected' FROM words WHERE word = 'calm';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'plain' FROM words WHERE word = 'clear';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'explicit' FROM words WHERE word = 'clear';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'understandable' FROM words WHERE word = 'clear';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unambiguous' FROM words WHERE word = 'clear';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'lucid' FROM words WHERE word = 'clear';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'straightforward' FROM words WHERE word = 'simple';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'easy' FROM words WHERE word = 'simple';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'uncomplicated' FROM words WHERE word = 'simple';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'basic' FROM words WHERE word = 'simple';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'plain' FROM words WHERE word = 'simple';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fast' FROM words WHERE word = 'quick';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'rapid' FROM words WHERE word = 'quick';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'swift' FROM words WHERE word = 'quick';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'speedy' FROM words WHERE word = 'quick';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'prompt' FROM words WHERE word = 'quick';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sensible' FROM words WHERE word = 'wise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'prudent' FROM words WHERE word = 'wise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'judicious' FROM words WHERE word = 'wise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'thoughtful' FROM words WHERE word = 'wise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'discerning' FROM words WHERE word = 'wise';
COMMIT;

-- Additional dictionary entries
START TRANSACTION;
INSERT IGNORE INTO words (word, part_of_speech, definition, example) VALUES
    ('joyful', 'adjective', 'Feeling or showing great happiness.', 'The crowd was joyful after the final whistle.'),
    ('courageous', 'adjective', 'Willing to act despite danger or fear.', 'It took a courageous decision to speak up.'),
    ('peaceful', 'adjective', 'Free from noise or disturbance.', 'The library was peaceful before the doors opened.'),
    ('reliable', 'adjective', 'Consistently working well or keeping promises.', 'We need a reliable bus service for the early shift.'),
    ('precise', 'adjective', 'Exact and clear about the details.', 'The recipe gives precise measurements for each ingredient.'),
    ('difficult', 'adjective', 'Requiring considerable effort or skill.', 'The last question was difficult to answer.'),
    ('well-known', 'adjective', 'Recognized by many people.', 'A well-known writer visited our school.'),
    ('useful', 'adjective', 'Helping someone achieve a purpose.', 'The map was useful on our first day in town.'),
    ('discover', 'verb', 'To find something that was previously unknown.', 'We hope to discover a shorter route to campus.'),
    ('assist', 'verb', 'To help someone with a task.', 'Two volunteers will assist the visitors.'),
    ('repair', 'verb', 'To make something damaged work again.', 'The mechanic can repair the bicycle today.'),
    ('protect', 'verb', 'To keep someone or something safe from harm.', 'These cases protect the instruments during travel.'),
    ('beginning', 'noun', 'The point at which something starts.', 'The first rain marked the beginning of winter.'),
    ('mistake', 'noun', 'An action or judgment that is wrong.', 'A spelling mistake changed the meaning of the sentence.'),
    ('solution', 'noun', 'A way of dealing with a problem.', 'The team found a solution to the delay.'),
    ('goal', 'noun', 'Something a person intends to achieve.', 'My goal is to read one book each month.'),
    ('opportunity', 'noun', 'A suitable time or situation to do something.', 'The workshop gave us an opportunity to practice.'),
    ('look up', 'verb', 'To search for information in a reference source.', 'You can look up a word in the dictionary.'),
    ('rapid', 'adjective', 'Happening or moving very quickly.', 'We made rapid progress after the first test.'),
    ('honesty', 'noun', 'The quality of telling the truth and acting fairly.', 'We appreciated her honesty about the mistake.');

INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'happy' FROM words WHERE word = 'joyful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'cheerful' FROM words WHERE word = 'joyful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'delighted' FROM words WHERE word = 'joyful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'elated' FROM words WHERE word = 'joyful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'glad' FROM words WHERE word = 'joyful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'brave' FROM words WHERE word = 'courageous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'bold' FROM words WHERE word = 'courageous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fearless' FROM words WHERE word = 'courageous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'daring' FROM words WHERE word = 'courageous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'valiant' FROM words WHERE word = 'courageous';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'quiet' FROM words WHERE word = 'peaceful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'calm' FROM words WHERE word = 'peaceful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'serene' FROM words WHERE word = 'peaceful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tranquil' FROM words WHERE word = 'peaceful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'still' FROM words WHERE word = 'peaceful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'dependable' FROM words WHERE word = 'reliable';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'trustworthy' FROM words WHERE word = 'reliable';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'steady' FROM words WHERE word = 'reliable';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'consistent' FROM words WHERE word = 'reliable';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'faithful' FROM words WHERE word = 'reliable';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'exact' FROM words WHERE word = 'precise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'accurate' FROM words WHERE word = 'precise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'specific' FROM words WHERE word = 'precise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'definite' FROM words WHERE word = 'precise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'unambiguous' FROM words WHERE word = 'precise';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'hard' FROM words WHERE word = 'difficult';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'challenging' FROM words WHERE word = 'difficult';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'tough' FROM words WHERE word = 'difficult';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'demanding' FROM words WHERE word = 'difficult';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'arduous' FROM words WHERE word = 'difficult';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'famous' FROM words WHERE word = 'well-known';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'renowned' FROM words WHERE word = 'well-known';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'celebrated' FROM words WHERE word = 'well-known';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'noted' FROM words WHERE word = 'well-known';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'prominent' FROM words WHERE word = 'well-known';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'helpful' FROM words WHERE word = 'useful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'practical' FROM words WHERE word = 'useful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'valuable' FROM words WHERE word = 'useful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'handy' FROM words WHERE word = 'useful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'beneficial' FROM words WHERE word = 'useful';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'find' FROM words WHERE word = 'discover';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'uncover' FROM words WHERE word = 'discover';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'detect' FROM words WHERE word = 'discover';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'locate' FROM words WHERE word = 'discover';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'identify' FROM words WHERE word = 'discover';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'help' FROM words WHERE word = 'assist';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'aid' FROM words WHERE word = 'assist';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'support' FROM words WHERE word = 'assist';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'guide' FROM words WHERE word = 'assist';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'lend a hand' FROM words WHERE word = 'assist';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fix' FROM words WHERE word = 'repair';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'mend' FROM words WHERE word = 'repair';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'restore' FROM words WHERE word = 'repair';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'patch' FROM words WHERE word = 'repair';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'service' FROM words WHERE word = 'repair';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'guard' FROM words WHERE word = 'protect';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'defend' FROM words WHERE word = 'protect';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'shield' FROM words WHERE word = 'protect';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'safeguard' FROM words WHERE word = 'protect';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'preserve' FROM words WHERE word = 'protect';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'start' FROM words WHERE word = 'beginning';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'onset' FROM words WHERE word = 'beginning';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'opening' FROM words WHERE word = 'beginning';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'outset' FROM words WHERE word = 'beginning';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'commencement' FROM words WHERE word = 'beginning';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'error' FROM words WHERE word = 'mistake';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'slip' FROM words WHERE word = 'mistake';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'blunder' FROM words WHERE word = 'mistake';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'oversight' FROM words WHERE word = 'mistake';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'misstep' FROM words WHERE word = 'mistake';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'answer' FROM words WHERE word = 'solution';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'remedy' FROM words WHERE word = 'solution';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fix' FROM words WHERE word = 'solution';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'resolution' FROM words WHERE word = 'solution';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'way out' FROM words WHERE word = 'solution';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'aim' FROM words WHERE word = 'goal';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'objective' FROM words WHERE word = 'goal';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'target' FROM words WHERE word = 'goal';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'purpose' FROM words WHERE word = 'goal';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'ambition' FROM words WHERE word = 'goal';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'chance' FROM words WHERE word = 'opportunity';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'opening' FROM words WHERE word = 'opportunity';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'occasion' FROM words WHERE word = 'opportunity';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'possibility' FROM words WHERE word = 'opportunity';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'prospect' FROM words WHERE word = 'opportunity';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'search for' FROM words WHERE word = 'look up';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'check' FROM words WHERE word = 'look up';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'find' FROM words WHERE word = 'look up';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'consult' FROM words WHERE word = 'look up';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'research' FROM words WHERE word = 'look up';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'fast' FROM words WHERE word = 'rapid';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'quick' FROM words WHERE word = 'rapid';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'swift' FROM words WHERE word = 'rapid';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'speedy' FROM words WHERE word = 'rapid';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'brisk' FROM words WHERE word = 'rapid';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'truthfulness' FROM words WHERE word = 'honesty';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'integrity' FROM words WHERE word = 'honesty';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'sincerity' FROM words WHERE word = 'honesty';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'candor' FROM words WHERE word = 'honesty';
INSERT IGNORE INTO synonyms (word_id, synonym) SELECT id, 'frankness' FROM words WHERE word = 'honesty';
COMMIT;
