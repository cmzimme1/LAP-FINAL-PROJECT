% ===== Facts: students =====
student(s001, alice).
student(s002, bob).
student(s003, charlie).
student(s004, diana).

% ===== Facts: courses =====
course(cs101,   introduction_to_programming, 3).
course(cs102,   data_structures,             3).
course(cs201,   computer_organization,       3).
course(cs202,   programming_languages,       3).
course(cs301,   operating_systems,           3).
course(cs302,   artificial_intelligence,     3).
course(cs303,   machine_learning,            3).
course(math101, college_mathematics,         3).
course(math201, linear_algebra,              3).
course(web101,  web_development,             3).

% ===== Facts: prerequisites =====
prerequisite(cs102,   cs101).
prerequisite(cs201,   cs101).
prerequisite(cs202,   cs102).
prerequisite(cs301,   cs102).
prerequisite(cs301,   cs201).
prerequisite(cs302,   cs102).
prerequisite(cs302,   math201).
prerequisite(cs303,   cs302).
prerequisite(cs303,   math201).
prerequisite(math201, math101).

% ===== Facts: grades =====
grade(s001, cs101,   95).
grade(s001, cs102,   85).
grade(s001, math101, 90).
grade(s001, math201, 80).
grade(s002, cs101,   75).
grade(s002, math101, 65).
grade(s002, cs102,   55).
grade(s003, cs101,   88).
grade(s003, cs102,   92).
grade(s003, cs201,   85).
grade(s003, math101, 78).
grade(s003, math201, 90).
grade(s004, cs101,   50).
grade(s004, math101, 70).

% ===== Rules: grades =====
passed(Student, Course) :- grade(Student, Course, G), G >= 60.
failed(Student, Course) :- grade(Student, Course, G), G < 60.

% ===== Rules: prerequisites and eligibility =====
has_prerequisite(Course) :- prerequisite(Course, _), !.

missing_prerequisite(Student, Course, Prereq) :-
    student(Student, _),
    prerequisite(Course, Prereq),
    \+ passed(Student, Prereq).

eligible(Student, Course) :-
    student(Student, _),
    course(Course, _, _),
    \+ passed(Student, Course),
    \+ missing_prerequisite(Student, Course, _).

classmate(S1, S2) :-
    grade(S1, Course, _),
    grade(S2, Course, _),
    S1 \== S2.

% ===== Rules: recursion =====
required_before(Course, Prereq) :- prerequisite(Course, Prereq).
required_before(Course, Prereq) :-
    prerequisite(Course, Mid),
    required_before(Mid, Prereq).
