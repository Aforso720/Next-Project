// prisma/seed.ts
import { PrismaClient, Role, Status, Checker, StatusSubmission } from '../lib/generated/prisma';

const prisma = new PrismaClient();

async function main() {
  // 1) Team (временно leaderUserId = 'TEMP')
  const team = await prisma.team.create({
    data: {
      name: 'Импульс',
      status: 'PENDING',
      leaderUserId: 'TEMP',
      description: 'Команда разработчиков обучающей платформы',
    },
  });

  // 2) Users (leader + student)
  const leader = await prisma.user.create({
    data: {
      email: 'leader@example.com',
      passwordHash: '$2b$10$examplehashleader', // заглушка
      name: 'Лидер Команды',
      role: Role.ADMIN,
      teamId: team.id,
      avatarUrl: null,
    },
  });

  const student = await prisma.user.create({
    data: {
      email: 'student@example.com',
      passwordHash: '$2b$10$examplehashstudent', // заглушка
      name: 'Студент Платформы',
      role: Role.USER,
      teamId: team.id,
      avatarUrl: null,
    },
  });

  // 3) Обновим leaderUserId у Team теперь на реальный ID
  await prisma.team.update({
    where: { id: team.id },
    data: { leaderUserId: leader.id },
  });

  // 4) Course
  const course = await prisma.course.create({
    data: {
      title: 'React для начинающих',
      slug: 'react-dlya-nachinayushchikh',
      description: 'Базовый курс по React с практикой.',
      status: Status.PUBLISHED,
      authorId: leader.id,
    },
  });

  // 5) Sections
  const sectionIntro = await prisma.courseSection.create({
    data: {
      courseId: course.id,
      title: 'Введение',
      order: 1,
    },
  });

  const sectionBasics = await prisma.courseSection.create({
    data: {
      courseId: course.id,
      title: 'Основы',
      order: 2,
    },
  });

  // 6) Theory
  await prisma.theory.create({
    data: {
      sectionId: sectionIntro.id,
      title: 'Что такое React',
      order: 1,
      contentMd: [
        '# Что такое React',
        '',
        'React — библиотека для построения пользовательских интерфейсов.',
        'В этом уроке разберём компоненты, JSX и state.',
      ].join('\n'),
    },
  });

  // 7) PracticeTask
  const task = await prisma.practiceTask.create({
    data: {
      sectionId: sectionIntro.id,
      title: 'Первая компонента',
      order: 2,
      statementMd: [
        '# Задача: Первая компонента',
        '',
        'Создайте React-компонент `Hello`, который выводит `Hello, world!`.',
        'Подсказка: используйте функцию и JSX.',
      ].join('\n'),
      checkerKind: Checker.INTERNAL,
      maxScore: 100,
      timeLimitMs: 2000,
      memoryLimitMb: 256,
      externalRef: null,
    },
  });

  // 8) Enrollment (студент записан на курс)
  await prisma.enrollment.create({
    data: {
      courseId: course.id,
      userId: student.id,
      progressPct: 20,
    },
  });

  // 9) Submission (студент отправил решение по задаче)
  await prisma.submission.create({
    data: {
      taskId: task.id,
      userId: student.id,
      payloadJson: { answer: '<Hello />' },
      status: StatusSubmission.PASSED,
      score: 80,
      externalAttemptId: null,
      externalSubmissionId: null,
    },
  });

  // 10) LibraryTheory
  await prisma.libraryTheory.create({
    data: {
      slug: 'solid-principles',
      status: Status.PUBLISHED,
      title: 'Принципы SOLID простыми словами',
      contentMd: [
        '# SOLID',
        '',
        'Набор принципов проектирования, помогающих держать код гибким и поддерживаемым.',
      ].join('\n'),
    },
  });

  // 11) LibraryPractice
  await prisma.libraryPractice.create({
    data: {
      slug: 'two-sum-js',
      status: Status.PUBLISHED,
      title: 'Two Sum (JS)',
      statementMd: [
        '# Two Sum',
        '',
        'Дан массив чисел и целевое число target.',
        'Верни индексы двух чисел, сумма которых равна target.',
      ].join('\n'),
      checkerKind: Checker.INTERNAL,
      maxScore: 100,
      timeLimitMs: 2000,
      memoryLimitMb: 256,
      externalRef: null,
    },
  });

  console.log('✅ Seed успешно выполнен');
}

main()
  .catch((e) => {
    console.error('❌ Ошибка в seed:', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
