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
# package org.allbinary.game.displayable.canvas

defmodule PreGameLockablePaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: LockablePaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :halfWidth, 0)
    JR.put(this, :paintableForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_paintableForm, p_lockedIndex) when is_integer(p_lockedIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paintableForm, p_lockedIndex)
    this
  end

  def jinit(this, p_paintableForm, p_lockedIndex) when is_integer(p_lockedIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :paintableForm, p_paintableForm)
      JR.lset(f, :lockedIndex, p_lockedIndex)
        LockablePaintable.jinit(this, JR.lget(f, :lockedIndex))
        PreGameLockablePaintable.jinitfields(this)
        JR.put(this, :paintableForm, JR.lget(f, :paintableForm))
        JR.put(this, :halfWidth, JR.divide(JR.call(JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_getWithKey, [JR.get(LockedResources.jm_getInstance(), :LOCKED_DEMO_GAME_FEATURE_RESOURCE)]), :jm_getWidth, []), 2))
    end)
  end


  def jm_paint(this, p_graphics, p_currentIndex, p_x, p_y) when is_integer(p_currentIndex) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :currentIndex, p_currentIndex)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        if (JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, []) && (JR.call(JR.call(this, :jm_getPaintableForm, []), :jm_getSelectedIndex, []) >= JR.call(this, :jm_getLockedIndex, []))) do
            JR.call(JR.call(this, :jm_getAnimation, []), :jm_paintXY, [JR.lget(f, :graphics), (JR.call(JR.call(this, :jm_getPaintableForm, []), :jm_getDx, []) - JR.get(this, :halfWidth)), JR.add(JR.call(JR.call(this, :jm_getPaintableForm, []), :jm_getDy, []), 34)])
        end
    end)
  end

  def jm_paint(this, a1, a2, a3, a4), do: JR.scall(LockablePaintable, :jm_paint, [this, a1, a2, a3, a4])


  def jm_getPaintableForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :paintableForm)})
    end)
  end
end


