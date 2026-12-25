# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

defmodule CollidableWaypointBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableRTSBehavior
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


  def jnew(p_collidable) when is_boolean(p_collidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidable)
    this
  end

  def jinit(this, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableRTSBehavior.jinit(this, p_collidable)
        CollidableWaypointBehavior.jinitfields(this)
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    _ = this
    false
  end


  def jm_collide(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterface) do
    _ = this
    false
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


