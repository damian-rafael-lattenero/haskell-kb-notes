{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE StandaloneDeriving #-}
{-# LANGUAGE UndecidableInstances #-}

-- | The free monad over a functor: a program written as a tree of instructions.
--
-- Concept: /free monad/ (see @concepts/free-monad-tagless-final.md@).  The
-- functor @f@ is the instruction set; what it contains is the continuation of
-- each instruction.  @Pure a@ is a finished program that returns @a@, and
-- @Free fa@ is one instruction followed by the rest of the program.  The
-- definition and the @Monad@ instance are the ones the mirrored manual gives
-- (@../official/wiwinwlh/src/10-advanced-monads/free_impl.hs@).  Its laws are
-- properties in @test/Canon/FreeMonad.hs@.
--
-- The three extensions exist only for the derived 'Show' and 'Eq': the field
-- of @Free@ mentions the type being defined, so a plain @deriving@ clause
-- cannot infer the context.
module Canon.Free
  ( Free (..)
  , liftF
  ) where

-- | A program over the instruction set @f@ that yields an @a@.
data Free f a
  = Pure a
  | Free (f (Free f a))

deriving instance (Show a, Show (f (Free f a))) => Show (Free f a)

deriving instance (Eq a, Eq (f (Free f a))) => Eq (Free f a)

instance Functor f => Functor (Free f) where
  fmap f (Pure a) = Pure (f a)
  fmap f (Free fa) = Free (fmap (fmap f) fa)

instance Functor f => Applicative (Free f) where
  pure = Pure
  Pure f <*> x = fmap f x
  Free ff <*> x = Free (fmap (<*> x) ff)

instance Functor f => Monad (Free f) where
  Pure a >>= k = k a
  Free fa >>= k = Free (fmap (>>= k) fa)

-- | One instruction that yields an @a@ and then stops: the only way to
-- introduce an @f@ into a 'Free' program.
liftF :: Functor f => f a -> Free f a
liftF = Free . fmap Pure
