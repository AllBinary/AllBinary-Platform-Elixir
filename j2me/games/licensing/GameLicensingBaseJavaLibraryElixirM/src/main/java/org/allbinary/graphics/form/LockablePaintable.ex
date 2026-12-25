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
# package org.allbinary.graphics.form

defmodule LockablePaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ItemPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animation, nil)
    JR.put(this, :lockedIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animation, JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(LockedResources.jm_getInstance(), :LOCKED_DEMO_GAME_FEATURE_RESOURCE)]), :jm_getInstance, [0]))
        
    nil
  end


  def jnew(p_lockedIndex) when is_integer(p_lockedIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_lockedIndex)
    this
  end

  def jinit(this, p_lockedIndex) when is_integer(p_lockedIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ItemPaintable.jinit(this)
      jinitfields(this)
        JR.put(this, :lockedIndex, p_lockedIndex)
    end)
  end


  def jm_paint(this, p_graphics, p_currentIndex, p_x, p_y) when is_integer(p_currentIndex) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, []) && (p_currentIndex >= JR.call(this, :jm_getLockedIndex, []))) do
            JR.call(JR.call(this, :jm_getAnimation, []), :jm_paintXY, [p_graphics, p_x, p_y])
        end
    end)
  end

  def jm_paint(this, a1, a2, a3, a4), do: JR.scall(ItemPaintable, :jm_paint, [this, a1, a2, a3, a4])


  def jm_getLockedIndex(this) do
    _ = this
    JR.get(this, :lockedIndex)
  end


  def jm_getAnimation(this) do
    _ = this
    JR.get(this, :animation)
  end
end


