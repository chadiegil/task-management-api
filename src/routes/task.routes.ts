import { Router } from 'express';
import {
  createTask,
  getAllTasks,
  getTaskById,
  updateTask,
  deleteTask,
} from '../controllers/task.controller';
import {
  createTaskValidator,
  updateTaskValidator,
  taskIdValidator,
} from '../validators/task.validator';
import { validate } from '../middleware/validation.middleware';
import { authenticate } from '../middleware/auth.middleware';

const router = Router();

router.use(authenticate);

router.post('/', validate(createTaskValidator), createTask);
router.get('/', getAllTasks);
router.get('/:id', validate(taskIdValidator), getTaskById);
router.put('/:id', validate(updateTaskValidator), updateTask);
router.delete('/:id', validate(taskIdValidator), deleteTask);

export default router;
