# Generated Code Do Not Modify
# package org.allbinary.game.collision

defmodule CollisionThreedProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CollisionProcessor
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

  def jinit(this) do
    CollisionProcessor.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isCollision(this, p_myLayer, p_myLayer2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :myLayer, p_myLayer)
      JR.lset(f, :myLayer2, p_myLayer2)
        if ((((((JR.call(JR.lget(f, :myLayer2), :jm_getXP, []) >= JR.call(JR.lget(f, :myLayer), :jm_getX2, [])) || (JR.call(JR.lget(f, :myLayer2), :jm_getYP, []) >= JR.call(JR.lget(f, :myLayer), :jm_getY2, []))) || (JR.call(JR.lget(f, :myLayer2), :jm_getX2, []) <= JR.call(JR.lget(f, :myLayer), :jm_getXP, []))) || (JR.call(JR.lget(f, :myLayer2), :jm_getY2, []) <= JR.call(JR.lget(f, :myLayer), :jm_getYP, []))) || (JR.call(JR.lget(f, :myLayer2), :jm_getZP, []) < JR.call(JR.lget(f, :myLayer), :jm_getZ2, []))) || (JR.call(JR.lget(f, :myLayer2), :jm_getZ2, []) > JR.call(JR.lget(f, :myLayer), :jm_getZP, []))) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end
end


