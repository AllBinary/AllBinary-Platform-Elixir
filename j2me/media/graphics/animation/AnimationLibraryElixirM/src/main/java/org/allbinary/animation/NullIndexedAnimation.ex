# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule NullIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationBehavior)
    this
  end

  def jinit(this, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        NullIndexedAnimation.jinitfields(this)
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    0
  end
end


