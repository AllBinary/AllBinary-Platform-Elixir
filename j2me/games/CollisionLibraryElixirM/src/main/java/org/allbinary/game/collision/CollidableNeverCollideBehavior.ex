#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.collision

defmodule CollidableNeverCollideBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableBaseBehavior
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


  def jnew(p_isCollidable) when is_boolean(p_isCollidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_isCollidable)
    this
  end

  def jinit(this, p_isCollidable) when is_boolean(p_isCollidable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableBaseBehavior.jinit(this, p_isCollidable)
        CollidableNeverCollideBehavior.jinitfields(this)
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_allbinaryCollidableLayer) do
    _ = this
    false
  end


  def jm_collide(this, p_ownerLayer, p_allbinaryCollidableLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    _ = this
    false
  end
end


