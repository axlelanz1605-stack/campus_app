class Course {
  final String id;
  final String code;
  final String name;
  final String description;
  final String instructor;
  final int units;

  const Course({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.instructor,
    required this.units,
  });
}

const List<Course> courses = [
  Course(
    id: '1',
    code: 'IT101',
    name: 'Introduction to Computing',
    description: 'Learn the fundamentals of computers and information technology.',
    instructor: 'Mr. Santos',
    units: 3,
  ),
  Course(
    id: '2',
    code: 'IT102',
    name: 'Programming Fundamentals',
    description: 'Learn basic programming concepts and problem solving.',
    instructor: 'Ms. Reyes',
    units: 3,
  ),
  Course(
    id: '3',
    code: 'IT103',
    name: 'Database Management',
    description: 'Understand databases, SQL, and data management.',
    instructor: 'Mr. Cruz',
    units: 3,
  ),
  Course(
    id: '4',
    code: 'IT104',
    name: 'Web Development',
    description: 'Explore HTML, CSS, JavaScript, and website development.',
    instructor: 'Ms. Garcia',
    units: 3,
  ),
  Course(
    id: '5',
    code: 'IT105',
    name: 'Networking Fundamentals',
    description: 'Study computer networks and their basic configurations.',
    instructor: 'Mr. Dela Cruz',
    units: 3,
  ),
  Course(
    id: '6',
    code: 'IT106',
    name: 'Information Assurance',
    description: 'Learn the fundamentals of information security.',
    instructor: 'Ms. Flores',
    units: 3,
  ),
];
