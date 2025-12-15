import { Response, NextFunction } from 'express';
import prisma from '../config/database';
import { AppError } from '../middleware/error.middleware';
import { AuthRequest } from '../middleware/auth.middleware';

export const createTask = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    const { title, description, projectId, priority, dueDate, assignedToId } = req.body;
    const userId = req.user?.userId;

    if (!userId) {
      throw new AppError('User not authenticated', 401);
    }

    const membership = await prisma.projectMember.findFirst({
      where: {
        projectId,
        userId,
      },
    });

    if (!membership) {
      throw new AppError('Not authorized to create tasks in this project', 403);
    }

    if (assignedToId) {
      const assigneeMembership = await prisma.projectMember.findFirst({
        where: {
          projectId,
          userId: assignedToId,
        },
      });

      if (!assigneeMembership) {
        throw new AppError('Assigned user is not a member of this project', 400);
      }
    }

    const task = await prisma.task.create({
      data: {
        title,
        description,
        projectId,
        createdById: userId,
        priority,
        ...(dueDate && { dueDate: new Date(dueDate) }),
        ...(assignedToId && { assignedToId }),
      },
      include: {
        project: {
          select: {
            id: true,
            name: true,
          },
        },
        createdBy: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
        assignedTo: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
      },
    });

    res.status(201).json({
      success: true,
      message: 'Task created successfully',
      data: task,
    });
  } catch (error) {
    next(error);
  }
};

export const getAllTasks = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    const userId = req.user?.userId;
    const { projectId, status, priority, assignedToMe } = req.query;

    if (!userId) {
      throw new AppError('User not authenticated', 401);
    }

    const where: any = {
      project: {
        members: {
          some: {
            userId,
          },
        },
      },
    };

    if (projectId) {
      where.projectId = projectId as string;
    }

    if (status) {
      where.status = status as string;
    }

    if (priority) {
      where.priority = priority as string;
    }

    if (assignedToMe === 'true') {
      where.assignedToId = userId;
    }

    const tasks = await prisma.task.findMany({
      where,
      include: {
        project: {
          select: {
            id: true,
            name: true,
          },
        },
        createdBy: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
        assignedTo: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
      },
      orderBy: {
        createdAt: 'desc',
      },
    });

    res.status(200).json({
      success: true,
      data: tasks,
    });
  } catch (error) {
    next(error);
  }
};

export const getTaskById = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    const { id } = req.params;
    const userId = req.user?.userId;

    if (!userId) {
      throw new AppError('User not authenticated', 401);
    }

    const task = await prisma.task.findFirst({
      where: {
        id,
        project: {
          members: {
            some: {
              userId,
            },
          },
        },
      },
      include: {
        project: {
          select: {
            id: true,
            name: true,
          },
        },
        createdBy: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
        assignedTo: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
      },
    });

    if (!task) {
      throw new AppError('Task not found or access denied', 404);
    }

    res.status(200).json({
      success: true,
      data: task,
    });
  } catch (error) {
    next(error);
  }
};

export const updateTask = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    const { id } = req.params;
    const { title, description, status, priority, dueDate, assignedToId } = req.body;
    const userId = req.user?.userId;

    if (!userId) {
      throw new AppError('User not authenticated', 401);
    }

    const existingTask = await prisma.task.findFirst({
      where: {
        id,
        project: {
          members: {
            some: {
              userId,
            },
          },
        },
      },
    });

    if (!existingTask) {
      throw new AppError('Task not found or access denied', 404);
    }

    if (assignedToId) {
      const assigneeMembership = await prisma.projectMember.findFirst({
        where: {
          projectId: existingTask.projectId,
          userId: assignedToId,
        },
      });

      if (!assigneeMembership) {
        throw new AppError('Assigned user is not a member of this project', 400);
      }
    }

    const task = await prisma.task.update({
      where: { id },
      data: {
        ...(title && { title }),
        ...(description !== undefined && { description }),
        ...(status && { status }),
        ...(priority && { priority }),
        ...(dueDate && { dueDate: new Date(dueDate) }),
        ...(assignedToId !== undefined && { assignedToId }),
      },
      include: {
        project: {
          select: {
            id: true,
            name: true,
          },
        },
        createdBy: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
        assignedTo: {
          select: {
            id: true,
            name: true,
            email: true,
          },
        },
      },
    });

    res.status(200).json({
      success: true,
      message: 'Task updated successfully',
      data: task,
    });
  } catch (error) {
    next(error);
  }
};

export const deleteTask = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    const { id } = req.params;
    const userId = req.user?.userId;

    if (!userId) {
      throw new AppError('User not authenticated', 401);
    }

    const task = await prisma.task.findFirst({
      where: {
        id,
        project: {
          members: {
            some: {
              userId,
              role: {
                in: ['OWNER', 'ADMIN'],
              },
            },
          },
        },
      },
    });

    if (!task) {
      throw new AppError('Task not found or not authorized to delete', 404);
    }

    await prisma.task.delete({
      where: { id },
    });

    res.status(200).json({
      success: true,
      message: 'Task deleted successfully',
    });
  } catch (error) {
    next(error);
  }
};
