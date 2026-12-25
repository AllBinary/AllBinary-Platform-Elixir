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

defmodule CaptionIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    JR.put(this, :movieIndexedAnimationInterface, nil)
    JR.put(this, :captionDx, 0)
    JR.put(this, :captionDy, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :time, 0)
    JR.put(this, :END_EVENT, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :player, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_animationInterface, p_movieIndexedAnimationInterface, p_player, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehavior) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_movieIndexedAnimationInterface, p_player, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehavior)
    this
  end

  def jinit(this, p_animationInterface, p_movieIndexedAnimationInterface, p_player, p_captionDx, p_captionDy, p_dx, p_dy, p_time, p_animationBehavior) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        CaptionIndexedAnimation.jinitfields(this)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :movieIndexedAnimationInterface, p_movieIndexedAnimationInterface)
        JR.put(this, :captionDx, p_captionDx)
        JR.put(this, :captionDy, p_captionDy)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
        JR.put(this, :time, p_time)
        JR.rput(this, :END_EVENT, AllBinaryEventObject.jnew(this))
        l_timePerFrame = JR.idiv(JR.get(this, :time), JR.call(this, :jm_getSize, []))
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(l_timePerFrame))
        JR.rput(this, :player, p_player)
        JR.call(JR.get(this, :player), :jm_start, [])
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_nextFrame, [])
        end
        if JR.call(this, :jm_isLastFrame, []) do
            JR.call(AnimationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :END_EVENT)])
        end
    end)
  end


  def jm_isLastFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_getFrame, []) == JR.int32(JR.call(this, :jm_getSize, []) - 1)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_previousFrame, [])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_setFrame, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_getFrame, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_getSize, [])
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSequence(this) do
    _ = this
    PrimitiveIntUtil.jm_getArrayInstance()
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.int32(p_x + JR.get(this, :captionDx)), JR.int32(p_y + JR.get(this, :captionDy))])
        JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_paintXY, [p_graphics, JR.int32(JR.int32(p_x + JR.get(this, :captionDx)) + JR.get(this, :dx)), JR.int32(JR.int32(p_y + JR.get(this, :captionDy)) + JR.get(this, :dy))])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, JR.int32(p_x + JR.get(this, :captionDx)), JR.int32(p_y + JR.get(this, :captionDy)), p_z])
        JR.call(JR.get(this, :movieIndexedAnimationInterface), :jm_paintThreedXYZ, [p_graphics, JR.int32(JR.int32(p_x + JR.get(this, :captionDx)) + JR.get(this, :dx)), JR.int32(JR.int32(p_y + JR.get(this, :captionDy)) + JR.get(this, :dy)), p_z])
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(IndexedAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


