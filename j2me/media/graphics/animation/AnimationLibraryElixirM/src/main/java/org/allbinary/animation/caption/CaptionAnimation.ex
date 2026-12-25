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

defmodule CaptionAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    JR.put(this, :overlayAnimationInterface, nil)
    JR.put(this, :captionDx, 0)
    JR.put(this, :captionDy, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_animationInterface, p_overlayAnimationInterface, p_captionDx, p_captionDy, p_dx, p_dy) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_overlayAnimationInterface, p_captionDx, p_captionDy, p_dx, p_dy)
    this
  end

  def jinit(this, p_animationInterface, p_overlayAnimationInterface, p_captionDx, p_captionDy, p_dx, p_dy) when is_integer(p_captionDx) and is_integer(p_captionDy) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :overlayAnimationInterface, p_overlayAnimationInterface)
        JR.put(this, :captionDx, p_captionDx)
        JR.put(this, :captionDy, p_captionDy)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.int32(p_x + JR.get(this, :captionDx)), JR.int32(p_y + JR.get(this, :captionDy))])
        JR.call(JR.get(this, :overlayAnimationInterface), :jm_paintXY, [p_graphics, JR.int32(JR.int32(p_x + JR.get(this, :captionDx)) + JR.get(this, :dx)), JR.int32(JR.int32(p_y + JR.get(this, :captionDy)) + JR.get(this, :dy))])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, JR.int32(p_x + JR.get(this, :captionDx)), JR.int32(p_y + JR.get(this, :captionDy)), p_z])
        JR.call(JR.get(this, :overlayAnimationInterface), :jm_paintThreedXYZ, [p_graphics, JR.int32(JR.int32(p_x + JR.get(this, :captionDx)) + JR.get(this, :dx)), JR.int32(JR.int32(p_y + JR.get(this, :captionDy)) + JR.get(this, :dy)), p_z])
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(Animation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])
end


