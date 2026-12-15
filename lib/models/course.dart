
class Course {
  final String id;
  final String code;
  final String name;
  final String description;

  const Course({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
  });
}

const List<Course> courses = [
  Course(
    id: '1',
    code: 'IT101',
    name: 'Introduction to Computing',
    description: 'Learn the fundamentals of computing.',
  ),
  Course(
    id: '2',
    code: 'IT102',
    name: 'Programming 1',
    description: 'Learn basic programming concepts.',
  ),
  Course(
    id: '3',
    code: 'IT103',
    name: 'Web Development',
    description: 'Learn HTML, CSS, and web development.',
  ),
  Course(
    id: '4',
    code: 'IT104',
    name: 'Database Management',
    description: 'Learn how to manage databases.',
  ),
  Course(
    id: '5',
    code: 'IT105',
    name: 'Networking',
    description: 'Learn computer networking basics.',
  ),
  Course(
    id: '6',
    code: 'IT106',
    name: 'Information Security',
    description: 'Learn the basics of cybersecurity.',
  ),
];
