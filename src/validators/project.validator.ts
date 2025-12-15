import { body, param } from 'express-validator';

export const createProjectValidator = [
  body('name')
    .trim()
    .notEmpty()
    .withMessage('Project name is required')
    .isLength({ min: 3 })
    .withMessage('Project name must be at least 3 characters long'),
  body('description')
    .optional()
    .trim(),
];

export const updateProjectValidator = [
  param('id')
    .isMongoId()
    .withMessage('Invalid project ID'),
  body('name')
    .optional()
    .trim()
    .isLength({ min: 3 })
    .withMessage('Project name must be at least 3 characters long'),
  body('description')
    .optional()
    .trim(),
  body('status')
    .optional()
    .isIn(['ACTIVE', 'ARCHIVED', 'COMPLETED'])
    .withMessage('Invalid status'),
];

export const projectIdValidator = [
  param('id')
    .isMongoId()
    .withMessage('Invalid project ID'),
];

export const addMemberValidator = [
  param('id')
    .isMongoId()
    .withMessage('Invalid project ID'),
  body('userId')
    .isMongoId()
    .withMessage('Invalid user ID'),
  body('role')
    .optional()
    .isIn(['OWNER', 'ADMIN', 'MEMBER'])
    .withMessage('Invalid role'),
];
