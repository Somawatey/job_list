
// import 'package:assignment/models/address_model.dart';
// import 'package:assignment/models/company_model.dart';
// import 'package:assignment/models/job_model.dart';
// import 'package:assignment/models/job_reference_model.dart';

// class MockJobData {
//   static List<Job> getMockJobs() {
//     return [
//       Job(
//         id: 1,
//         title: 'Python Backend Developer',
//         description: 'Build and maintain server-side logic using Django/FastAPI.',
//         skills: 'Python, Django, SQL, API',
//         experience: '2 Years',
//         salaryMin: '800.00',
//         salaryMax: '1500.00',
//         numPosition: 3,
//         contactPerson: 'Sophea Chan',
//         startDate: '2025-12-01',
//         endDate: '2026-01-01',
//         applyRecordCount: 5,
//         createdAt: '2025-11-27T08:42:46.316711',
//         jbTypeWork: TypeWork(
//           id: 3,
//           name: 'Internship',
//           languageCode: 'EN',
//         ),
//         jbExperienceLevel: ExperienceLevel(
//           id: 1,
//           name: 'Entry Level',
//           languageCode: 'EN',
//         ),
//         jbStatus: Status(
//           id: 1,
//           name: 'Pending',
//           languageCode: 'EN',
//         ),
//         jbIndustry: Industry(
//           id: 2,
//           name: 'Infrastructure, Cloud & Security',
//           languageCode: 'EN',
//         ),
//         jbQualify: Qualify(
//           id: 3,
//           name: 'Bachelor',
//           languageCode: 'EN',
//         ),
//         address: Address(
//           id: 1,
//           province: Province(
//             id: 1,
//             name: 'Banteay Meanchey',
//             languageCode: 'EN',
//           ),
//           district: District(
//             id: 1,
//             name: 'Mongkol Borei',
//             languageCode: 'EN',
//           ),
//         ),
//         jbCompanyHub: [
//           CompanyHub(
//             id: 1,
//             jbCompany: Company(
//               id: 1,
//               name: 'ACLEDA Bank Plc.',
//               logo: '/static/media/elitevigour.com/Image_asset/sos_me/jb/logo/1.jpg',
//               description: "Cambodia's largest locally-owned commercial bank.",
//               email: 'info@acledabank.com.kh',
//               phone: '023 994 444',
//               website: 'www.acledabank.com.kh',
//               specialize: 'Banking & Finance',
//             ),
//           ),
//         ],
//       ),
//       Job(
//         id: 2,
//         title: 'Frontend Developer',
//         description: 'Create responsive and user-friendly web applications.',
//         skills: 'HTML, CSS, JavaScript, React',
//         experience: '1-3 Years',
//         salaryMin: '600.00',
//         salaryMax: '1200.00',
//         numPosition: 2,
//         contactPerson: 'Rachana Lim',
//         startDate: '2025-12-05',
//         endDate: '2026-01-05',
//         applyRecordCount: 8,
//         createdAt: '2025-11-28T10:00:00.000000',
//         jbTypeWork: TypeWork(
//           id: 1,
//           name: 'Full-time',
//           languageCode: 'EN',
//         ),
//         jbExperienceLevel: ExperienceLevel(
//           id: 2,
//           name: 'Junior',
//           languageCode: 'EN',
//         ),
//         jbStatus: Status(
//           id: 1,
//           name: 'Active',
//           languageCode: 'EN',
//         ),
//         jbIndustry: Industry(
//           id: 1,
//           name: 'Software Development',
//           languageCode: 'EN',
//         ),
//         jbQualify: Qualify(
//           id: 2,
//           name: 'Associate Degree',
//           languageCode: 'EN',
//         ),
//         address: Address(
//           id: 2,
//           province: Province(
//             id: 2,
//             name: 'Phnom Penh',
//             languageCode: 'EN',
//           ),
//           district: District(
//             id: 2,
//             name: 'Chamkar Mon',
//             languageCode: 'EN',
//           ),
//         ),
//         jbCompanyHub: [
//           CompanyHub(
//             id: 2,
//             jbCompany: Company(
//               id: 2,
//               name: 'Wing Bank',
//               logo: '/static/media/elitevigour.com/Image_asset/sos_me/jb/logo/2.jpg',
//               description: 'Leading mobile banking and payment solutions.',
//               email: 'contact@wing.com.kh',
//               phone: '023 999 123',
//               website: 'www.wing.com.kh',
//               specialize: 'Mobile Banking',
//             ),
//           ),
//         ],
//       ),
//       Job(
//         id: 3,
//         title: 'Mobile App Developer',
//         description: 'Develop cross-platform mobile applications using Flutter.',
//         skills: 'Flutter, Dart, Firebase, REST API',
//         experience: '2-4 Years',
//         salaryMin: '900.00',
//         salaryMax: '1800.00',
//         numPosition: 1,
//         contactPerson: 'Sokha Tep',
//         startDate: '2025-12-10',
//         endDate: '2026-02-10',
//         applyRecordCount: 12,
//         createdAt: '2025-11-29T14:30:00.000000',
//         jbTypeWork: TypeWork(
//           id: 2,
//           name: 'Remote',
//           languageCode: 'EN',
//         ),
//         jbExperienceLevel: ExperienceLevel(
//           id: 3,
//           name: 'Mid-level',
//           languageCode: 'EN',
//         ),
//         jbStatus: Status(
//           id: 1,
//           name: 'Active',
//           languageCode: 'EN',
//         ),
//         jbIndustry: Industry(
//           id: 3,
//           name: 'Mobile Development',
//           languageCode: 'EN',
//         ),
//         jbQualify: Qualify(
//           id: 3,
//           name: 'Bachelor',
//           languageCode: 'EN',
//         ),
//         address: Address(
//           id: 3,
//           province: Province(
//             id: 3,
//             name: 'Siem Reap',
//             languageCode: 'EN',
//           ),
//           district: District(
//             id: 3,
//             name: 'Siem Reap',
//             languageCode: 'EN',
//           ),
//         ),
//         jbCompanyHub: [
//           CompanyHub(
//             id: 3,
//             jbCompany: Company(
//               id: 3,
//               name: 'SmartTech Solutions',
//               logo: '/static/media/elitevigour.com/Image_asset/sos_me/jb/logo/3.jpg',
//               description: 'Innovative technology solutions provider.',
//               email: 'hr@smarttech.com.kh',
//               phone: '063 888 777',
//               website: 'www.smarttech.com.kh',
//               specialize: 'IT Solutions',
//             ),
//           ),
//         ],
//       ),
//       Job(
//         id: 4,
//         title: 'UI/UX Designer',
//         description: 'Design intuitive and beautiful user interfaces.',
//         skills: 'Figma, Adobe XD, Sketch, Prototyping',
//         experience: '1-2 Years',
//         salaryMin: '500.00',
//         salaryMax: '1000.00',
//         numPosition: 2,
//         contactPerson: 'Makara Chea',
//         startDate: '2025-12-15',
//         endDate: '2026-01-15',
//         applyRecordCount: 15,
//         createdAt: '2025-11-30T09:00:00.000000',
//         jbTypeWork: TypeWork(
//           id: 4,
//           name: 'Part-time',
//           languageCode: 'EN',
//         ),
//         jbExperienceLevel: ExperienceLevel(
//           id: 2,
//           name: 'Junior',
//           languageCode: 'EN',
//         ),
//         jbStatus: Status(
//           id: 1,
//           name: 'Active',
//           languageCode: 'EN',
//         ),
//         jbIndustry: Industry(
//           id: 4,
//           name: 'Design',
//           languageCode: 'EN',
//         ),
//         jbQualify: Qualify(
//           id: 2,
//           name: 'Associate Degree',
//           languageCode: 'EN',
//         ),
//         address: Address(
//           id: 4,
//           province: Province(
//             id: 4,
//             name: 'Battambang',
//             languageCode: 'EN',
//           ),
//           district: District(
//             id: 4,
//             name: 'Battambang',
//             languageCode: 'EN',
//           ),
//         ),
//         jbCompanyHub: [
//           CompanyHub(
//             id: 4,
//             jbCompany: Company(
//               id: 4,
//               name: 'Creative Studio KH',
//               logo: '/static/media/elitevigour.com/Image_asset/sos_me/jb/logo/4.jpg',
//               description: 'Creative design agency.',
//               email: 'hello@creativestudio.kh',
//               phone: '053 777 999',
//               website: 'www.creativestudio.kh',
//               specialize: 'Design & Branding',
//             ),
//           ),
//         ],
//       ),
//       Job(
//         id: 5,
//         title: 'DevOps Engineer',
//         description: 'Manage cloud infrastructure and CI/CD pipelines.',
//         skills: 'AWS, Docker, Kubernetes, Jenkins',
//         experience: '3-5 Years',
//         salaryMin: '1200.00',
//         salaryMax: '2500.00',
//         numPosition: 1,
//         contactPerson: 'Vicheka Long',
//         startDate: '2025-12-20',
//         endDate: '2026-03-20',
//         applyRecordCount: 6,
//         createdAt: '2025-12-01T11:00:00.000000',
//         jbTypeWork: TypeWork(
//           id: 1,
//           name: 'Full-time',
//           languageCode: 'EN',
//         ),
//         jbExperienceLevel: ExperienceLevel(
//           id: 4,
//           name: 'Senior',
//           languageCode: 'EN',
//         ),
//         jbStatus: Status(
//           id: 1,
//           name: 'Active',
//           languageCode: 'EN',
//         ),
//         jbIndustry: Industry(
//           id: 2,
//           name: 'Infrastructure, Cloud & Security',
//           languageCode: 'EN',
//         ),
//         jbQualify: Qualify(
//           id: 4,
//           name: 'Master',
//           languageCode: 'EN',
//         ),
//         address: Address(
//           id: 5,
//           province: Province(
//             id: 5,
//             name: 'Kampong Cham',
//             languageCode: 'EN',
//           ),
//           district: District(
//             id: 5,
//             name: 'Kampong Cham',
//             languageCode: 'EN',
//           ),
//         ),
//         jbCompanyHub: [
//           CompanyHub(
//             id: 5,
//             jbCompany: Company(
//               id: 5,
//               name: 'CloudNet Services',
//               logo: '/static/media/elitevigour.com/Image_asset/sos_me/jb/logo/5.jpg',
//               description: 'Cloud infrastructure and DevOps solutions.',
//               email: 'info@cloudnet.kh',
//               phone: '042 888 555',
//               website: 'www.cloudnet.kh',
//               specialize: 'Cloud Services',
//             ),
//           ),
//         ],
//       ),
//     ];
//   }
// }