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

defmodule ImageArrayRotationUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageArrayRotationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :TOTAL_ANGLE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :TOTAL_ANGLE, "totalAngle: ")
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
    ImageArrayRotationUtil.jstatic_instance()
  end


  def jm_process(this, p_imageProcessorInput, p_input, p_visitor) when (is_binary(p_input) or is_nil(p_input)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :totalAngle, nil)
        if (p_input == JR.get(JR.get(this, :commonStrings), :UP)) do
            JR.lset(f, :totalAngle, -90)
        else
            if (p_input == JR.get(JR.get(this, :commonStrings), :DOWN)) do
            JR.lset(f, :totalAngle, 90)
        else
            JR.lset(f, :totalAngle, p_input)
        end
        end
        JR.lset(f, :generatedBufferedImage, nil)
        l_bufferedImageArray = JR.call(p_imageProcessorInput, :jm_getBufferedImageArray, [])
        (jloop_n68548 = fn jloop_n68548, l_index ->
          if (l_index < JR.alength(l_bufferedImageArray)) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :TOTAL_ANGLE)) <> JR.str(JR.lget(f, :totalAngle)), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.lset(f, :generatedBufferedImage, JR.call(ImageJ2SERotationUtil.jm_getInstance(), :jm_getRotatedImage, [JR.aget(l_bufferedImageArray, l_index), JR.call(JR.lget(f, :totalAngle), :jm_intValue, [])]))
            JR.call(p_visitor, :jm_visit, [JR.lget(f, :generatedBufferedImage), p_input, l_index])
            jloop_n68548.(jloop_n68548, JR.int32(l_index + 1))
          end
        end
        jloop_n68548.(jloop_n68548, 0))
    end)
  end
end


