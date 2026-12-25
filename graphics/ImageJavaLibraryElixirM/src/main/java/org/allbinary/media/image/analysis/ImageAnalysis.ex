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
# package org.allbinary.media.image.analysis

defmodule ImageAnalysis do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_process, 2), do: true
  def jstatic_method?(:jm_processColorRangeResults, 3), do: true
  def jstatic_method?(:jm_processImageColorResults, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageAnalysis.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageAnalysis.jstatic_instance()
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


  def jm_process(this, p_bufferedImageArray, p_colorRangeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(JR.call(p_colorRangeInterface, :jm_toString, [])), this, JR.get(l_commonStrings, :PROCESS)])
        l_imageAnalysisResultsArray = JR.anew(JR.alength(p_bufferedImageArray), nil)
        (jloop_n69532 = fn jloop_n69532, l_index ->
          if (l_index < JR.alength(p_bufferedImageArray)) do
            JR.aset(l_imageAnalysisResultsArray, l_index, ImageAnalysis.jm_process(JR.aget(p_bufferedImageArray, l_index), p_colorRangeInterface))
            jloop_n69532.(jloop_n69532, JR.int32(l_index + 1))
          end
        end
        jloop_n69532.(jloop_n69532, 0))
        throw({:jreturn, l_imageAnalysisResultsArray})
    end)
  end


  def jm_process(p_bufferedImage, p_colorRangeInterface) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_imageAnalysisResults = ImageAnalysisResults.jnew()
        JR.lset(f, :redTotal, 0)
        JR.lset(f, :greenTotal, 0)
        JR.lset(f, :blueTotal, 0)
        (jloop_n69910 = fn jloop_n69910, l_indexY ->
          if (l_indexY < JR.call(p_bufferedImage, :jm_getHeight, [])) do
            (jloop_n69918 = fn jloop_n69918, l_indexX ->
              if (l_indexX < JR.call(p_bufferedImage, :jm_getWidth, [])) do
                l_keyInteger = JR.box_integer(JR.call(p_bufferedImage, :jm_getRGB, [l_indexX, l_indexY]), 32)
                l_colorCacheable = JR.call(ColorCacheFactory.jm_getInstance(), :jm_get, [l_keyInteger])
                l_color = JR.call(l_colorCacheable, :jm_getColor, [])
                ImageAnalysis.jm_processColorRangeResults(l_imageAnalysisResults, p_colorRangeInterface, l_color)
                ImageAnalysis.jm_processImageColorResults(JR.call(l_imageAnalysisResults, :jm_getImageColorResults, []), p_colorRangeInterface, l_color)
                JR.lset(f, :redTotal, JR.int64(JR.lget(f, :redTotal) + JR.call(l_color, :jm_getRed, [])))
                JR.lset(f, :greenTotal, JR.int64(JR.lget(f, :greenTotal) + JR.call(l_color, :jm_getGreen, [])))
                JR.lset(f, :blueTotal, JR.int64(JR.lget(f, :blueTotal) + JR.call(l_color, :jm_getBlue, [])))
                jloop_n69918.(jloop_n69918, JR.int32(l_indexX + 1))
              end
            end
            jloop_n69918.(jloop_n69918, 0))
            jloop_n69910.(jloop_n69910, JR.int32(l_indexY + 1))
          end
        end
        jloop_n69910.(jloop_n69910, 0))
        l_totalPixels = JR.call(JR.call(l_imageAnalysisResults, :jm_getImageColorRangeResults, []), :jm_getTotalPixelsChecked, [])
        l_colorAverage = JR.call(JR.call(l_imageAnalysisResults, :jm_getImageColorResults, []), :jm_getColorAverage, [])
        JR.call(l_colorAverage, :jm_setAvgRed, [JR.fdiv(JR.f32(JR.lget(f, :redTotal)), JR.f32(l_totalPixels))])
        JR.call(l_colorAverage, :jm_setAvgGreen, [JR.fdiv(JR.f32(JR.lget(f, :greenTotal)), JR.f32(l_totalPixels))])
        JR.call(l_colorAverage, :jm_setAvgBlue, [JR.fdiv(JR.f32(JR.lget(f, :blueTotal)), JR.f32(l_totalPixels))])
        throw({:jreturn, l_imageAnalysisResults})
    end)
  end


  def jm_processColorRangeResults(p_imageAnalysisResults, p_colorRangeInterface, p_color) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if JR.call(p_colorRangeInterface, :jm_isInRange, [p_color]) do
            JR.call(JR.call(p_imageAnalysisResults, :jm_getImageColorRangeResults, []), :jm_addMatchingPixelsChecked, [])
        else
            nil
        end
        JR.call(JR.call(p_imageAnalysisResults, :jm_getImageColorRangeResults, []), :jm_addTotalPixelsChecked, [])
    end)
  end


  def jm_processImageColorResults(p_imageColorResults, p_colorRangeInterface, p_color) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (JR.call(p_color, :jm_getRed, []) < JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMinRed, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMinRed, [JR.call(p_color, :jm_getRed, [])])
        end
        if (JR.call(p_color, :jm_getGreen, []) < JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMinGreen, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMinGreen, [JR.call(p_color, :jm_getGreen, [])])
        end
        if (JR.call(p_color, :jm_getBlue, []) < JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMinBlue, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMinBlue, [JR.call(p_color, :jm_getBlue, [])])
        end
        if (JR.call(p_color, :jm_getRed, []) > JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMaxRed, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMaxRed, [JR.call(p_color, :jm_getRed, [])])
        end
        if (JR.call(p_color, :jm_getGreen, []) > JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMaxGreen, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMaxGreen, [JR.call(p_color, :jm_getGreen, [])])
        end
        if (JR.call(p_color, :jm_getBlue, []) > JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_getMaxBlue, [])) do
            JR.call(JR.call(p_imageColorResults, :jm_getColorRange, []), :jm_setMaxBlue, [JR.call(p_color, :jm_getBlue, [])])
        end
    end)
  end
end


