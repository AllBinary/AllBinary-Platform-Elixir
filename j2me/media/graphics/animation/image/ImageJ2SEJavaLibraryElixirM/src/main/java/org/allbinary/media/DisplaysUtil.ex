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
# package org.allbinary.media

defmodule DisplaysUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DisplaysUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
    DisplaysUtil.jstatic_instance()
  end


  def jm_getPrimaryScreenSize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dimension = JR.call(J.Toolkit.jm_getDefaultToolkit(), :jm_getScreenSize, [])
        throw({:jreturn, GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.get(l_dimension, :width), JR.get(l_dimension, :height))})
    end)
  end


  def jm_getScreenSizesAsRectangleArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_graphicsEnvironment = GraphicsEnvironment.jm_getLocalGraphicsEnvironment()
        l_graphicsDeviceArray = JR.call(l_graphicsEnvironment, :jm_getScreenDevices, [])
        JR.lset(f, :graphicsDevice, nil)
        JR.lset(f, :displayMode, nil)
        JR.lset(f, :rectangle, nil)
        l_size = JR.alength(l_graphicsDeviceArray)
        l_rectangleArray = JR.anew(l_size, nil)
        (jloop_n67224 = fn jloop_n67224, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :graphicsDevice, JR.aget(l_graphicsDeviceArray, l_index))
            JR.lset(f, :displayMode, JR.call(JR.lget(f, :graphicsDevice), :jm_getDisplayMode, []))
            JR.lset(f, :rectangle, GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.call(JR.lget(f, :displayMode), :jm_getWidth, []), JR.call(JR.lget(f, :displayMode), :jm_getHeight, [])))
            JR.aset(l_rectangleArray, l_index, JR.lget(f, :rectangle))
            jloop_n67224.(jloop_n67224, JR.int32(l_index + 1))
          end
        end
        jloop_n67224.(jloop_n67224, 0))
        throw({:jreturn, l_rectangleArray})
    end)
  end
end


