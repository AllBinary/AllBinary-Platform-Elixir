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
# package org.allbinary.game.collision.layer

defmodule AllBinaryCollisionManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_allBinaryCollisionManager(), do: JR.static_get(__MODULE__, :allBinaryCollisionManager, fn -> AllBinaryCollisionManager.jnew() end)
  def jstatic_set_allBinaryCollisionManager(value), do: JR.static_put(__MODULE__, :allBinaryCollisionManager, value)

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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    AllBinaryCollisionManager.jstatic_allBinaryCollisionManager()
  end


  def jm_process(this, p_layerManager, p_collidableInterfaceCompositeInterface, p_startIndex) when is_integer(p_startIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_layerManager, :jm_getSize, [])
        (jloop_n65868 = fn jloop_n65868, l_index ->
          if (l_index < l_size) do
            l_collidableInterfaceCompositeInterface2 = JR.call(p_layerManager, :jm_getLayerAt, [l_index])
            JR.call(this, :jm_collide, [p_layerManager, p_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2])
            jloop_n65868.(jloop_n65868, JR.int32(l_index + 1))
          end
        end
        jloop_n65868.(jloop_n65868, JR.int32(p_startIndex + 1)))
    end)
  end


  def jm_collide(this, p_layerManager, p_collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_collidableBase2 = JR.call(p_collidableInterfaceCompositeInterface2, :jm_getCollidableInferface, [])
        l_collidableBase = JR.call(p_collidableInterfaceCompositeInterface, :jm_getCollidableInferface, [])
        if JR.call(l_collidableBase2, :jm_isCollidable, [p_collidableInterfaceCompositeInterface]) do
            if JR.call(l_collidableBase, :jm_isCollisionInterface, [p_collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface2]) do
                JR.call(l_collidableBase, :jm_collideInterface, [p_collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface2])
                JR.call(l_collidableBase2, :jm_collideInterface, [p_collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface])
            end
        end
    end)
  end
end


