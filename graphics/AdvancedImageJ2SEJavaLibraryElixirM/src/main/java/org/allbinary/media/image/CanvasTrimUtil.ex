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

defmodule CanvasTrimUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CanvasTrimUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CanvasTrimUtil.jstatic_instance()
  end


  def jm_process(this, p_imageProcessorInput, p_cutCanvasFromLeftReduction, p_cutCanvasFromTopReduction, p_cutCanvasFromRightReduction, p_cutCanvasFromBottomReduction, p_visitor) when is_integer(p_cutCanvasFromLeftReduction) and is_integer(p_cutCanvasFromTopReduction) and is_integer(p_cutCanvasFromRightReduction) and is_integer(p_cutCanvasFromBottomReduction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_bufferedImageArray = JR.call(p_imageProcessorInput, :jm_getBufferedImageArray, [])
        l_subBufferedImageArray = JR.anew(JR.alength(l_bufferedImageArray), nil)
        l_size = JR.alength(l_bufferedImageArray)
        JR.lset(f, :bufferedImage, nil)
        (jloop_n67779 = fn jloop_n67779, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bufferedImage, JR.aget(l_bufferedImageArray, l_index))
            JR.aset(l_subBufferedImageArray, l_index, JR.call(JR.lget(f, :bufferedImage), :jm_getSubimage, [p_cutCanvasFromLeftReduction, p_cutCanvasFromTopReduction, ((JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, []) - p_cutCanvasFromLeftReduction) - p_cutCanvasFromRightReduction), ((JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, []) - p_cutCanvasFromTopReduction) - p_cutCanvasFromBottomReduction)]))
            JR.call(p_visitor, :jm_visit, [JR.aget(l_subBufferedImageArray, l_index), JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), l_index])
            jloop_n67779.(jloop_n67779, JR.int32(l_index + 1))
          end
        end
        jloop_n67779.(jloop_n67779, 0))
    end)
  end
end


