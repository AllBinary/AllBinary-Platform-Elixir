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
# package org.allbinary.animation.image

defmodule ImageArrayBaseRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageModifierUtil, nil)
    JR.put(this, :originalImageArray, nil)
    JR.put(this, :imageArray, nil)
    JR.put(this, :currentImage, nil)
    JR.put(this, :totalFrames, 0)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageModifierUtil, ImageModifierUtil.jm_getInstanceOrCreate())
        
        JR.rput(this, :imageArray, NullImage.jstatic_NULL_IMAGE_ARRAY())
        
        
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jnew(p_originalImageArray, p_angleInfo, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_originalImageArray, p_angleInfo, p_animationBehavior)
    this
  end

  def jinit(this, p_originalImageArray, p_angleInfo, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, p_angleInfo, CircularIndexUtil.jm_createInstance(JR.idiv(360, JR.int32(JR.call(JR.call(p_angleInfo, :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, [])))), p_animationBehavior)
        ImageArrayBaseRotationAnimation.jinitfields(this)
        JR.rput(this, :originalImageArray, p_originalImageArray)
        JR.call(this, :jm_setImageArray, [JR.call(JR.get(this, :imageModifierUtil), :jm_getImageArray, [p_originalImageArray])])
        JR.rput(this, :currentImage, JR.aget(JR.get(this, :imageArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
  end


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :alphaP) != p_alpha) do
            JR.scall(RotationAnimation, :jm_setAlpha, [this, p_alpha])
            JR.call(JR.get(this, :imageModifierUtil), :jm_reset, [])
            l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
            JR.call(JR.get(this, :imageModifierUtil), :jm_setAlpha, [JR.aget(JR.get(this, :originalImageArray), l_index), JR.aget(JR.get(this, :imageArray), l_index), l_index, JR.get(this, :alphaP)])
        end
    end)
  end

  def jm_setAlpha(this, a1), do: JR.scall(RotationAnimation, :jm_setAlpha, [this, a1])


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RotationAnimation, :jm_nextRotation, [this])
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :imageModifierUtil), :jm_setAlpha, [JR.aget(JR.get(this, :originalImageArray), l_index), JR.aget(JR.get(this, :imageArray), l_index), l_index, JR.get(this, :alphaP)])
        JR.rput(this, :currentImage, JR.aget(JR.get(this, :imageArray), l_index))
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RotationAnimation, :jm_previousRotation, [this])
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :imageModifierUtil), :jm_setAlpha, [JR.aget(JR.get(this, :originalImageArray), l_index), JR.aget(JR.get(this, :imageArray), l_index), l_index, JR.get(this, :alphaP)])
        JR.rput(this, :currentImage, JR.aget(JR.get(this, :imageArray), l_index))
    end)
  end


  def jm_setFrame(this, p_index2) when is_integer(p_index2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RotationAnimation, :jm_setFrame, [this, p_index2])
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :imageModifierUtil), :jm_setAlpha, [JR.aget(JR.get(this, :originalImageArray), l_index), JR.aget(JR.get(this, :imageArray), l_index), l_index, JR.get(this, :alphaP)])
        JR.rput(this, :currentImage, JR.aget(JR.get(this, :imageArray), l_index))
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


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


  def jm_setImageArray(this, p_imageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageArray, p_imageArray)
        JR.put(this, :totalFrames, JR.alength(p_imageArray))
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.get(this, :totalFrames)))
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawImage, [JR.get(this, :currentImage), p_x, p_y, JR.get(this, :anchor)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_disposalUtil = DisposalUtil.jm_getInstance()
        l_size2 = JR.alength(JR.get(this, :imageArray))
        (jloop_n72165 = fn jloop_n72165, l_index ->
          if (l_index < l_size2) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :imageArray), l_index)])
            jloop_n72165.(jloop_n72165, JR.int32(l_index + 1))
          end
        end
        jloop_n72165.(jloop_n72165, 0))
        l_size = JR.alength(JR.get(this, :originalImageArray))
        (jloop_n72334 = fn jloop_n72334, l_index ->
          if (l_index < l_size) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :originalImageArray), l_index)])
            jloop_n72334.(jloop_n72334, JR.int32(l_index + 1))
          end
        end
        jloop_n72334.(jloop_n72334, 0))
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :currentImage)])
    end)
  end


  def jm_finalize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_disposalUtil = DisposalUtil.jm_getInstance()
        l_size2 = JR.alength(JR.get(this, :imageArray))
        (jloop_n72623 = fn jloop_n72623, l_index ->
          if (l_index < l_size2) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :imageArray), l_index)])
            jloop_n72623.(jloop_n72623, JR.int32(l_index + 1))
          end
        end
        jloop_n72623.(jloop_n72623, 0))
        l_size = JR.alength(JR.get(this, :originalImageArray))
        (jloop_n72792 = fn jloop_n72792, l_index ->
          if (l_index < l_size) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :originalImageArray), l_index)])
            jloop_n72792.(jloop_n72792, JR.int32(l_index + 1))
          end
        end
        jloop_n72792.(jloop_n72792, 0))
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :currentImage)])
    end)
  end
end


