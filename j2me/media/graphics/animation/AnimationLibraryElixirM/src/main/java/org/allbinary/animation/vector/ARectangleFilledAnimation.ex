# Generated Code Do Not Modify
# package org.allbinary.animation.vector

defmodule ARectangleFilledAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RectangleFilledAnimation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RectangleFilledAnimation.jinit(this, 0, 0, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        ARectangleFilledAnimation.jinitfields(this)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_unusedX, p_unusedY) when is_integer(p_unusedX) and is_integer(p_unusedY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :unusedX, p_unusedX)
      JR.lset(f, :unusedY, p_unusedY)
        JR.scall(RectangleFilledAnimation, :jm_paintXY, [this, JR.lget(f, :graphics), JR.get(this, :x), JR.get(this, :y)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RectangleFilledAnimation, :jm_paintXY, [this, a1, a2, a3])
end


