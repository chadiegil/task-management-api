import { body, param } from 'express-validator';

export const createTaskValidator = [
  body('title')
    .trim()
    .notEmpty()
    .withMessage('Task title is required')
    .isLength({ min: 3 })
    .withMessage('Task title must be at least 3 characters long'),
  body('description')
    .optional()
    .trim(),
  body('projectId')
    .isMongoId()
    .withMessage('Invalid project ID'),
  body('priority')
    .optional()
    .isIn(['LOW', 'MEDIUM', 'HIGH', 'URGENT'])
    .withMessage('Invalid priority'),
  body('dueDate')
    .optional()
    .isISO8601()
    .withMessage('Invalid date format'),
  body('assignedToId')
    .optional()
    .isMongoId()
    .withMessage('Invalid user ID'),
];

export const updateTaskValidator = [
  param('id')
    .isMongoId()
    .withMessage('Invalid task ID'),
  body('title')
    .optional()
    .trim()
    .isLength({ min: 3 })
    .withMessage('Task title must be at least 3 characters long'),
  body('description')
    .optional()
    .trim(),
  body('status')
    .optional()
    .isIn(['TODO', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'CANCELLED'])
    .withMessage('Invalid status'),
  body('priority')
    .optional()
    .isIn(['LOW', 'MEDIUM', 'HIGH', 'URGENT'])
    .withMessage('Invalid priority'),
  body('dueDate')
    .optional()
    .isISO8601()
    .withMessage('Invalid date format'),
  body('assignedToId')
    .optional()
    .isMongoId()
    .withMessage('Invalid user ID'),
];

export const taskIdValidator = [
  param('id')
    .isMongoId()
    .withMessage('Invalid task ID'),
];
