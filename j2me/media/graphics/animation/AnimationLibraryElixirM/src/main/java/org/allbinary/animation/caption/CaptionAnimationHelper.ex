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
# package org.allbinary.animation.caption

defmodule CaptionAnimationHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CaptionAnimationHelperBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :timeHelper, nil)
    JR.put(this, :textAnimation, nil)
    JR.put(this, :captionAnimation, nil)
    JR.put(this, :animation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :timeHelper, TimeDelayHelper.jnew(620))
        JR.rput(this, :textAnimation, TextAnimation.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), AnimationBehavior.jm_getInstance()))
        
        JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
    nil
  end


  def jnew(p_captionAnimation, p_captionDx, p_captionDy, p_dx, p_dy) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_captionAnimation, p_captionDx, p_captionDy, p_dx, p_dy)
    this
  end

  def jinit(this, p_captionAnimation, p_captionDx, p_captionDy, p_dx, p_dy) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      CaptionAnimationHelperBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :captionAnimation, CaptionAnimation.jnew(p_captionAnimation, JR.get(this, :textAnimation), p_captionDx, p_captionDy, p_dx, p_dy))
    end)
  end


  def jm_isShowing(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :animation) == JR.get(this, :captionAnimation)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_tick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        end
    end)
  end


  def jm_update(this, p_message, p_basicColor) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :textAnimation), :jm_setBasicColorP, [p_basicColor])
        JR.call(JR.get(this, :textAnimation), :jm_setText, [p_message])
        JR.rput(this, :animation, JR.get(this, :captionAnimation))
        JR.call(JR.get(this, :timeHelper), :jm_setStartTimeTNT, [])
    end)
  end

  def jm_update(this, a1, a2), do: JR.scall(CaptionAnimationHelperBase, :jm_update, [this, a1, a2])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animation), :jm_paintXY, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(CaptionAnimationHelperBase, :jm_paintXY, [this, a1, a2, a3])
end


