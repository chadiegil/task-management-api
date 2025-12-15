import { Router } from 'express';
import {
  createProject,
  getAllProjects,
  getProjectById,
  updateProject,
  deleteProject,
  addMember,
  removeMember,
} from '../controllers/project.controller';
import {
  createProjectValidator,
  updateProjectValidator,
  projectIdValidator,
  addMemberValidator,
} from '../validators/project.validator';
import { validate } from '../middleware/validation.middleware';
import { authenticate } from '../middleware/auth.middleware';

const router = Router();

router.use(authenticate);

router.post('/', validate(createProjectValidator), createProject);
router.get('/', getAllProjects);
router.get('/:id', validate(projectIdValidator), getProjectById);
router.put('/:id', validate(updateProjectValidator), updateProject);
router.delete('/:id', validate(projectIdValidator), deleteProject);
router.post('/:id/members', validate(addMemberValidator), addMember);
router.delete('/:id/members/:memberId', removeMember);

export default router;
