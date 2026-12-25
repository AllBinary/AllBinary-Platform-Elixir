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

defmodule CollidableBaseBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CollidableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isCollidable), do: CollidableCompositeLayer
  def jparam_type(:jm_getCollisionTypeWith), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :layerCollisionUtil, nil)
    JR.put(this, :collidable, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :layerCollisionUtil, LayerCollisionUtil.jm_getInstance())
        JR.put(this, :collidable, true)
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
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :collidable, p_collidable)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.class_name(this)
  end


  def jm_setCollidable(this, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :collidable, p_collidable)
    end)
  end


  def jm_isCollidable(this, p_ownerLayer) do
    _ = this
    JR.get(this, :collidable)
  end


  def jm_collide(this, p_ownerLayer, p_allbinaryCollidableLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED)]), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)]), :jm_append, [JR.class_name(this)]), :jm_toString, []))})
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    _ = this
    JR.call(JR.get(this, :layerCollisionUtil), :jm_isCollision, [p_ownerLayer, p_collisionLayer])
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    _ = this
    JR.call(JR.get(this, :layerCollisionUtil), :jm_isCollision, [p_ownerLayer, p_collidableInterfaceCompositeInterface])
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_paint(this, p_ownerLayer, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getCollisionTypeWith(this, p_layerInterface) do
    _ = this
    JR.get(CollisionTypeFactory.jm_getInstance(), :NONE)
  end
end


