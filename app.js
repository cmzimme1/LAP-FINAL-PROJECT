const students = [
  { id: "s001", name: "Alice",
    courses: ["CS101", "CS102", "MATH101", "MATH201"],
    grades: [95, 85, 90, 80] },
  { id: "s002", name: "Bob",
    courses: ["CS101", "MATH101", "CS102"], grades: [75, 65, 55] },
  { id: "s003", name: "Charlie",
    courses: ["CS101", "CS102", "CS201", "MATH101", "MATH201"],
    grades: [88, 92, 85, 78, 90] },
  { id: "s004", name: "Diana", courses: ["CS101", "MATH101"],
    grades: [50, 70] }
];

const prerequisites = {
  CS101: [], CS102: ["CS101"], CS201: ["CS101"],
  CS202: ["CS102"], CS301: ["CS102", "CS201"],
  CS302: ["CS102", "MATH201"], CS303: ["CS302", "MATH201"],
  MATH101: [], MATH201: ["MATH101"], WEB101: []
};

const PASSING_GRADE = 60;function getStudent(id) {
  return students.find((student) => student.id === id);
}

function calculateAverage(grades) {
  if (grades.length === 0) return 0;
  return grades.reduce((sum, grade) => sum + grade, 0) / grades.length;
}

function gradePoints(grade) {
  if (grade >= 90) return 4.0;
  if (grade >= 80) return 3.0;
  if (grade >= 70) return 2.0;
  if (grade >= 60) return 1.0;
  return 0.0;
}

// All courses carry 3 credits, so the GPA is the mean of the grade points
function calculateGPA(grades) {
  return calculateAverage(grades.map(gradePoints));
}

function hasPassed(student, course) {
  const index = student.courses.indexOf(course);
  return index !== -1 && student.grades[index] >= PASSING_GRADE;
}

// Display 
function addParagraph(parent, text, className) {
  const p = document.createElement("p");
  p.textContent = text;
  if (className) p.className = className;
  parent.appendChild(p);
}

function showInformation() {
  const student = getStudent(document.querySelector("#studentSelect").value);
  const output = document.querySelector("#studentInfo");
  output.textContent = "";

  const heading = document.createElement("h3");
  heading.textContent = `${student.name} (${student.id})`;
  output.appendChild(heading);

  const list = document.createElement("ul");
  student.courses.forEach((course, i) => {
    const item = document.createElement("li");
    item.textContent = `${course}: ${student.grades[i]}`;
    if (student.grades[i] < PASSING_GRADE) item.className = "failed";
    list.appendChild(item);
  });
  output.appendChild(list);

  const failed = student.courses.filter((_, i) => student.grades[i] < PASSING_GRADE);
  addParagraph(output, `Average: ${calculateAverage(student.grades).toFixed(2)}`);
  addParagraph(output, `GPA: ${calculateGPA(student.grades).toFixed(2)}`);
  addParagraph(output, `Failed courses: ${failed.length ? failed.join(", ") : "None"}`);
}

function checkEligibility(student, course) {
  const result = document.querySelector("#eligibilityResult");
  const missing = prerequisites[course].filter((p) => !hasPassed(student, p));
  let eligible = false;
  let message;

  if (hasPassed(student, course)) {
    message = `Not eligible: ${student.name} has already passed ${course}.`;
  } else if (missing.length > 0) {
    message = `Not eligible: missing ${missing.join(" and ")}.`;
  } else {
    eligible = true;
    message = `Eligible: ${student.name} can register for ${course}.`;
  }

  result.textContent = message;
  result.className = eligible ? "success" : "error";
  return eligible;
}

// Events 
document.querySelector("#studentForm").addEventListener("submit", (event) => {
  event.preventDefault();
  showInformation();
});

document.querySelector("#eligibilityForm").addEventListener("submit", (event) => {
  event.preventDefault();
  const student = getStudent(document.querySelector("#studentSelect").value);
  checkEligibility(student, document.querySelector("#courseSelect").value);
});
