import morgan from 'morgan';
import { Request, Response } from 'express';

const stream = {
  write: (message: string) => {
    console.log(message.trim());
  },
};

const skip = (_req: Request, res: Response) => {
  return res.statusCode < 400;
};

export const morganMiddleware = morgan(
  ':method :url :status :res[content-length] - :response-time ms',
  { stream, skip: process.env.NODE_ENV === 'production' ? skip : () => false }
);
