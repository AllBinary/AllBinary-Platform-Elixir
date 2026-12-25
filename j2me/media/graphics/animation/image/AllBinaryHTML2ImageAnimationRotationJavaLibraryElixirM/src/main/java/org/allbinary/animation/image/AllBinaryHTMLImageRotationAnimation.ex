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

defmodule AllBinaryHTMLImageRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageBaseRotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCanvasSurface), do: MidpImage
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageRotationUtil, nil)
    JR.put(this, :imageModifierUtil, nil)
    JR.put(this, :originalImage, nil)
    JR.put(this, :twoImages, nil)
    JR.put(this, :canvasSurfaceArray, nil)
    JR.put(this, :imageToShow, nil)
    JR.put(this, :bufferedImageIndex, 0)
    JR.put(this, :alphaProcessor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageRotationUtil, ImageRotationUtil.jm_getInstance())
        JR.rput(this, :imageModifierUtil, ImageModifierUtil.jm_getInstanceOrCreate())
        
        JR.rput(this, :twoImages, JR.anew(2, nil))
        JR.rput(this, :canvasSurfaceArray, JR.anew(2, nil))
        
        
        JR.rput(this, :alphaProcessor, AlphaBaseProcessor.jm_getInstance())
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
        AllBinaryHTMLImageRotationAnimation.jinitfields(this)
        JR.rput(this, :originalImage, p_originalImage)
        JR.rput(this, :imageToShow, p_image)
        JR.aset(JR.get(this, :twoImages), 0, p_image)
        JR.aset(JR.get(this, :twoImages), 1, JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImage, [p_image]))
        JR.aset(JR.get(this, :canvasSurfaceArray), 0, JR.call(this, :jm_getCanvasSurface, [JR.aget(JR.get(this, :twoImages), 0)]))
        JR.aset(JR.get(this, :canvasSurfaceArray), 1, JR.call(this, :jm_getCanvasSurface, [JR.aget(JR.get(this, :twoImages), 1)]))
    end)
  end


  def jm_getCanvasSurface(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_htmlImage = p_image
        l_canvasImage = JR.call(l_htmlImage, :jm_getImage, [])
        l_playN = PlayN.jm_getInstance()
        l_htmlGraphics = JR.call(l_playN, :jm_graphics, [])
        l_canvas = JR.call(l_htmlGraphics, :jm_get, [l_canvasImage])
        JR.call(l_canvas, :jm_translate, [div(JR.call(JR.get(this, :originalImage), :jm_getWidth, []), 2), div(JR.call(JR.get(this, :originalImage), :jm_getHeight, []), 2)])
        throw({:jreturn, l_canvas})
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
        l_canvasSurface = JR.aget(JR.get(this, :canvasSurfaceArray), JR.get(this, :bufferedImageIndex))
        JR.call(l_canvasSurface, :jm_save, [])
        JR.call(JR.get(this, :imageRotationUtil), :jm_rotateImageCanvasSurfaceClear, [JR.get(this, :originalImage), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), l_canvasSurface, JR.int32(JR.int32(JR.call(JR.get(this, :angleInfo), :jm_getAngle, [])) + 90)])
        JR.call(JR.get(this, :alphaProcessor), :jm_setAlpha, [JR.get(this, :imageModifierUtil), JR.get(this, :originalImage), JR.aget(JR.get(this, :twoImages), JR.get(this, :bufferedImageIndex)), JR.get(this, :alphaP)])
        JR.call(JR.get(this, :imageRotationUtil), :jm_drawImage, [JR.get(this, :originalImage), JR.get(this, :imageToShow), l_canvasSurface])
        JR.call(l_canvasSurface, :jm_restore, [])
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
end


