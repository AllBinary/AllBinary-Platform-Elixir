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

defmodule AllBinaryJ2SEImageRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageBaseRotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_changeBasicColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageRotationUtil, nil)
    JR.put(this, :imageModifierUtil, nil)
    JR.put(this, :realOriginalImage, nil)
    JR.put(this, :originalImageArray, nil)
    JR.put(this, :twoImages, nil)
    JR.put(this, :imageToShow, nil)
    JR.put(this, :bufferedImageIndex, 0)
    JR.put(this, :lastScaleX, 0.0)
    JR.put(this, :lastScaleY, 0.0)
    JR.put(this, :scaleX, 0.0)
    JR.put(this, :scaleY, 0.0)
    JR.put(this, :maxScaleX, 0.0)
    JR.put(this, :maxScaleY, 0.0)
    JR.put(this, :alphaProcessor, nil)
    JR.put(this, :setColorProcessor, nil)
    JR.put(this, :changeColorProcessor, nil)
    JR.put(this, :scaleProcessor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageRotationUtil, ImageRotationUtil.jm_getInstance())
        JR.rput(this, :imageModifierUtil, ImageModifierUtil.jm_getInstanceOrCreate())
        
        JR.rput(this, :originalImageArray, JR.anew(1, nil))
        JR.rput(this, :twoImages, JR.anew(2, nil))
        
        
        JR.put(this, :lastScaleX, 1.0)
        JR.put(this, :lastScaleY, 1.0)
        JR.put(this, :scaleX, 1.0)
        JR.put(this, :scaleY, 1.0)
        
        
        JR.rput(this, :alphaProcessor, ModifierBaseProcessor.jm_getInstance())
        JR.rput(this, :setColorProcessor, ModifierBaseProcessor.jm_getInstance())
        JR.rput(this, :changeColorProcessor, ModifierBaseProcessor.jm_getInstance())
        JR.rput(this, :scaleProcessor, ScaleProcessor.jm_getInstance())
    nil
  end


  def jnew(p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
    this
  end

  def jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageBaseRotationAnimation.jinit(this, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
        AllBinaryJ2SEImageRotationAnimation.jinitfields(this)
        JR.rput(this, :realOriginalImage, p_originalImage)
        JR.aset(JR.get(this, :originalImageArray), 0, p_originalImage)
        JR.rput(this, :imageToShow, p_image)
        JR.aset(JR.get(this, :twoImages), 0, p_image)
        JR.aset(JR.get(this, :twoImages), 1, JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImageForRotation, [p_image]))
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :changed, false)
        if ((JR.call(this, :jm_getBasicColorP, []) == nil) || (JR.call(JR.call(this, :jm_getBasicColorP, []), :jm_intValue, []) != JR.call(p_basicColor, :jm_intValue, []))) do
            JR.lset(f, :changed, true)
        end
        JR.scall(ImageBaseRotationAnimation, :jm_setBasicColorP, [this, p_basicColor])
        if JR.lget(f, :changed) do
            JR.rput(this, :setColorProcessor, SetColorProcessor.jm_getInstance())
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_changeBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :changed, false)
        if ((JR.call(this, :jm_getChangeBasicColor, []) == nil) || (JR.call(JR.call(this, :jm_getChangeBasicColor, []), :jm_intValue, []) != JR.call(p_basicColor, :jm_intValue, []))) do
            JR.lset(f, :changed, true)
        end
        JR.scall(ImageBaseRotationAnimation, :jm_changeBasicColor, [this, p_basicColor])
        if JR.lget(f, :changed) do
            JR.rput(this, :changeColorProcessor, ChangeColorProcessor.jm_getInstance())
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :changed, false)
        if (JR.get(this, :alphaP) != p_alpha) do
            JR.lset(f, :changed, true)
        end
        JR.scall(ImageBaseRotationAnimation, :jm_setAlpha, [this, p_alpha])
        if JR.lget(f, :changed) do
            JR.rput(this, :alphaProcessor, AlphaProcessor.jm_getInstance())
            __MODULE__.jm_updateImage(this)
        end
    end)
  end

  def jm_setAlpha(this, a1), do: JR.scall(ImageBaseRotationAnimation, :jm_setAlpha, [this, a1])


  def jm_setScale(this, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :scaleX, p_scaleX)
        JR.put(this, :scaleY, p_scaleY)
        if ((JR.get(this, :scaleX) != JR.get(this, :lastScaleX)) || (JR.get(this, :scaleY) != JR.get(this, :lastScaleY))) do
            JR.call(JR.get(this, :scaleProcessor), :jm_update, [JR.get(this, :realOriginalImage), JR.get(this, :originalImageArray), JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex), JR.get(this, :scaleX), JR.get(this, :scaleY), JR.get(this, :maxScaleX), JR.get(this, :maxScaleY)])
            __MODULE__.jm_updateImage(this)
        end
        JR.put(this, :lastScaleX, JR.get(this, :scaleX))
        JR.put(this, :lastScaleY, JR.get(this, :scaleY))
    end)
  end

  def jm_setScale(this, a1, a2), do: JR.scall(ImageBaseRotationAnimation, :jm_setScale, [this, a1, a2])


  def jm_setMaxScale(this, p_maxScaleX, p_maxScaleY) when is_number(p_maxScaleX) and is_number(p_maxScaleY) do
    p_maxScaleX = JR.f32(p_maxScaleX)
    p_maxScaleY = JR.f32(p_maxScaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxScaleX, p_maxScaleX)
        JR.put(this, :maxScaleY, p_maxScaleY)
        JR.call(JR.get(this, :scaleProcessor), :jm_update, [JR.get(this, :realOriginalImage), JR.get(this, :originalImageArray), JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex), JR.get(this, :scaleX), JR.get(this, :scaleY), JR.get(this, :maxScaleX), JR.get(this, :maxScaleY)])
        __MODULE__.jm_updateImage(this)
    end)
  end

  def jm_setMaxScale(this, a1, a2), do: JR.scall(ImageBaseRotationAnimation, :jm_setMaxScale, [this, a1, a2])


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_nextRotation, [this])
        __MODULE__.jm_updateImage(this)
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_previousRotation, [this])
        __MODULE__.jm_updateImage(this)
    end)
  end


  def jm_updateImage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :imageRotationUtil), :jm_rotateImage, [JR.aget(JR.get(this, :originalImageArray), 0), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), JR.int32(JR.int32(JR.call(JR.get(this, :angleInfo), :jm_getAngle, [])) + 90)])
        JR.call(JR.get(this, :alphaProcessor), :jm_updateAlpha, [JR.get(this, :imageModifierUtil), NullImage.jstatic_NULL_IMAGE(), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), 0, JR.get(this, :alphaP)])
        JR.call(JR.get(this, :setColorProcessor), :jm_updateColor, [JR.get(this, :imageModifierUtil), NullImage.jstatic_NULL_IMAGE(), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), 0, JR.get(this, :basicColor)])
        JR.call(JR.get(this, :changeColorProcessor), :jm_updateColor, [JR.get(this, :imageModifierUtil), NullImage.jstatic_NULL_IMAGE(), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), 0, JR.get(this, :changeBasicColorP)])
        JR.call(this, :jm_swap, [])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_setFrame, [this, p_index])
        __MODULE__.jm_updateImage(this)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(ImageBaseRotationAnimation, :jm_setFrame, [this, a1])


  def jm_swap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageToShow, JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)))
        if (JR.get(this, :bufferedImageIndex) == 0) do
            JR.put(this, :bufferedImageIndex, 1)
        else
            JR.put(this, :bufferedImageIndex, 0)
        end
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawImage, [JR.get(this, :imageToShow), p_x, p_y, JR.get(this, :anchor)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ImageBaseRotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_close, [this])
        l_disposalUtil = DisposalUtil.jm_getInstance()
        l_size2 = JR.alength(JR.get(this, :twoImages))
        (jloop_n75047 = fn jloop_n75047, l_index ->
          if (l_index < l_size2) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :twoImages), l_index)])
            jloop_n75047.(jloop_n75047, JR.int32(l_index + 1))
          end
        end
        jloop_n75047.(jloop_n75047, 0))
        l_size = JR.alength(JR.get(this, :originalImageArray))
        (jloop_n75216 = fn jloop_n75216, l_index ->
          if (l_index < l_size) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :originalImageArray), l_index)])
            jloop_n75216.(jloop_n75216, JR.int32(l_index + 1))
          end
        end
        jloop_n75216.(jloop_n75216, 0))
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :realOriginalImage)])
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :imageToShow)])
    end)
  end


  def jm_finalize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_finalize, [this])
        l_disposalUtil = DisposalUtil.jm_getInstance()
        l_size2 = JR.alength(JR.get(this, :twoImages))
        (jloop_n75565 = fn jloop_n75565, l_index ->
          if (l_index < l_size2) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :twoImages), l_index)])
            jloop_n75565.(jloop_n75565, JR.int32(l_index + 1))
          end
        end
        jloop_n75565.(jloop_n75565, 0))
        l_size = JR.alength(JR.get(this, :originalImageArray))
        (jloop_n75734 = fn jloop_n75734, l_index ->
          if (l_index < l_size) do
            JR.call(l_disposalUtil, :jm_disposeImage, [JR.aget(JR.get(this, :originalImageArray), l_index)])
            jloop_n75734.(jloop_n75734, JR.int32(l_index + 1))
          end
        end
        jloop_n75734.(jloop_n75734, 0))
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :realOriginalImage)])
        JR.call(l_disposalUtil, :jm_disposeImage, [JR.get(this, :imageToShow)])
    end)
  end
end


