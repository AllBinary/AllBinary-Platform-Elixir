# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

defmodule ImageModifierUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageModifierUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageUtil, nil)
    JR.put(this, :colorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
        JR.rput(this, :colorArray, JR.anew(1, 0, "I"))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstanceOrCreate() do
    JR.class_init(__MODULE__)
    ImageModifierUtil.jstatic_instance()
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_getBufferedImage, [p_image])
        l_r = JR.get(p_basicColor, :red)
        l_g = JR.get(p_basicColor, :green)
        l_b = JR.get(p_basicColor, :blue)
        l_width = JR.call(p_image, :jm_getWidth, [])
        l_height = JR.call(p_image, :jm_getHeight, [])
        JR.lset(f, :colorModel, nil)
        JR.lset(f, :dataElements, nil)
        JR.lset(f, :ax, 0)
        JR.lset(f, :rx, 0)
        JR.lset(f, :gx, 0)
        JR.lset(f, :bx, 0)
        (jloop_n69890 = fn jloop_n69890, l_index ->
          if (l_index < l_width) do
            (jloop_n69898 = fn jloop_n69898, l_index2 ->
              if (l_index2 < l_height) do
                JR.lset(f, :colorModel, JR.call(l_newBufferedImage, :jm_getColorModel, []))
                JR.lset(f, :dataElements, JR.call(JR.call(l_newBufferedImage, :jm_getRaster, []), :jm_getDataElements, [l_index, l_index2, nil]))
                JR.lset(f, :ax, JR.call(JR.lget(f, :colorModel), :jm_getAlpha, [JR.lget(f, :dataElements)]))
                JR.lset(f, :rx, JR.call(JR.lget(f, :colorModel), :jm_getRed, [JR.lget(f, :dataElements)]))
                JR.lset(f, :gx, JR.call(JR.lget(f, :colorModel), :jm_getGreen, [JR.lget(f, :dataElements)]))
                JR.lset(f, :bx, JR.call(JR.lget(f, :colorModel), :jm_getBlue, [JR.lget(f, :dataElements)]))
                if (((JR.lget(f, :rx) != 0) || (JR.lget(f, :gx) != 0)) || (JR.lget(f, :bx) != 0)) do
                    JR.call(l_newBufferedImage, :jm_setRGB, [l_index, l_index2, Bitwise.bor(Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(JR.lget(f, :ax), 24))), (JR.int32(Bitwise.bsl(l_r, 16)))), (JR.int32(Bitwise.bsl(l_g, 8)))), JR.int32((l_b)))])
                end
                jloop_n69898.(jloop_n69898, JR.int32(l_index2 + 1))
              end
            end
            jloop_n69898.(jloop_n69898, 0))
            jloop_n69890.(jloop_n69890, JR.int32(l_index + 1))
          end
        end
        jloop_n69890.(jloop_n69890, 0))
    end)
  end


  def jm_changeColor(this, p_unusedOriginalImage, p_image, p_imageIndex, p_basicColor) when is_integer(p_imageIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_getBufferedImage, [p_image])
        l_MAX = 255.0
        l_r = JR.f32(JR.fdiv(((JR.get(p_basicColor, :red) * 1.0)), l_MAX))
        l_g = JR.f32(JR.fdiv(((JR.get(p_basicColor, :green) * 1.0)), l_MAX))
        l_b = JR.f32(JR.fdiv(((JR.get(p_basicColor, :blue) * 1.0)), l_MAX))
        l_width = JR.call(p_image, :jm_getWidth, [])
        l_height = JR.call(p_image, :jm_getHeight, [])
        JR.lset(f, :colorModel, nil)
        JR.lset(f, :dataElements, nil)
        JR.lset(f, :ax, 0)
        JR.lset(f, :rx, 0)
        JR.lset(f, :gx, 0)
        JR.lset(f, :bx, 0)
        (jloop_n71186 = fn jloop_n71186, l_index ->
          if (l_index < l_width) do
            (jloop_n71194 = fn jloop_n71194, l_index2 ->
              if (l_index2 < l_height) do
                JR.lset(f, :colorModel, JR.call(l_newBufferedImage, :jm_getColorModel, []))
                JR.lset(f, :dataElements, JR.call(JR.call(l_newBufferedImage, :jm_getRaster, []), :jm_getDataElements, [l_index, l_index2, nil]))
                JR.lset(f, :ax, JR.call(JR.lget(f, :colorModel), :jm_getAlpha, [JR.lget(f, :dataElements)]))
                JR.lset(f, :rx, JR.call(JR.lget(f, :colorModel), :jm_getRed, [JR.lget(f, :dataElements)]))
                JR.lset(f, :gx, JR.call(JR.lget(f, :colorModel), :jm_getGreen, [JR.lget(f, :dataElements)]))
                JR.lset(f, :bx, JR.call(JR.lget(f, :colorModel), :jm_getBlue, [JR.lget(f, :dataElements)]))
                JR.lset(f, :rx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :rx)) * l_r))))
                JR.lset(f, :gx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :gx)) * l_g))))
                JR.lset(f, :bx, JR.int32(JR.d2i((JR.i2f(JR.lget(f, :bx)) * l_b))))
                JR.call(l_newBufferedImage, :jm_setRGB, [l_index, l_index2, Bitwise.bor(Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(JR.lget(f, :ax), 24))), (JR.int32(Bitwise.bsl(JR.lget(f, :rx), 16)))), (JR.int32(Bitwise.bsl(JR.lget(f, :gx), 8)))), (JR.lget(f, :bx)))])
                jloop_n71194.(jloop_n71194, JR.int32(l_index2 + 1))
              end
            end
            jloop_n71194.(jloop_n71194, 0))
            jloop_n71186.(jloop_n71186, JR.int32(l_index + 1))
          end
        end
        jloop_n71186.(jloop_n71186, 0))
    end)
  end


  def jm_setAlpha(this, p_unusedOriginalImage, p_image, p_imageIndex, p_alphaInt) when is_integer(p_imageIndex) and is_integer(p_alphaInt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_alpha = JR.int8(p_alphaInt)
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_getBufferedImage, [p_image])
        l_width = JR.call(p_image, :jm_getWidth, [])
        l_height = JR.call(p_image, :jm_getHeight, [])
        l_raster = JR.call(l_newBufferedImage, :jm_getAlphaRaster, [])
        (jloop_n72185 = fn jloop_n72185, l_index ->
          if (l_index < l_width) do
            (jloop_n72193 = fn jloop_n72193, l_index2 ->
              if (l_index2 < l_height) do
                JR.call(l_raster, :jm_getPixel, [l_index, l_index2, JR.get(this, :colorArray)])
                JR.aset(JR.get(this, :colorArray), 0, Bitwise.band(JR.int32(l_alpha), JR.aget(JR.get(this, :colorArray), 0)))
                JR.call(l_raster, :jm_setPixel, [l_index, l_index2, JR.get(this, :colorArray)])
                jloop_n72193.(jloop_n72193, JR.int32(l_index2 + 1))
              end
            end
            jloop_n72193.(jloop_n72193, 0))
            jloop_n72185.(jloop_n72185, JR.int32(l_index + 1))
          end
        end
        jloop_n72185.(jloop_n72185, 0))
    end)
  end


  def jm_getImageArray(this, p_originalImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_newImageArray = JR.anew(JR.alength(p_originalImageArray), nil)
            l_size = JR.alength(l_newImageArray)
            JR.lset(f, :originalImage, nil)
            (jloop_n72773 = fn jloop_n72773, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :originalImage, JR.aget(p_originalImageArray, l_index))
                l_image = JR.call(ImageCreationUtil.jm_getInstance(), :jm_createImageWH, [JR.call(JR.lget(f, :originalImage), :jm_getWidth, []), JR.call(JR.lget(f, :originalImage), :jm_getHeight, [])])
                JR.call(JR.call(l_image, :jm_getGraphics, []), :jm_drawImage, [JR.lget(f, :originalImage), 0, 0, Anchor.jstatic_TOP_LEFT()])
                JR.aset(l_newImageArray, l_index, l_image)
                jloop_n72773.(jloop_n72773, JR.int32(l_index + 1))
              end
            end
            jloop_n72773.(jloop_n72773, 0))
            throw({:jreturn, l_newImageArray})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, "getImageArray", JR.lget(f, :e))
            throw({:jreturn, p_originalImageArray})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_handleImage(this, p_imageArray, p_index, p_image) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


