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
# package org.allbinary.media.graphics.geography.map

defmodule ColorFromEventUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getForegroundColor), do: AllBinaryGameCanvas
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ColorFromEventUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :YELLOW, nil)
    JR.put(this, :COLOR_INT, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :YELLOW, JR.get(BasicColorFactory.jm_getInstance(), :YELLOW))
        JR.put(this, :COLOR_INT, JR.call(JR.get(this, :YELLOW), :jm_intValue, []))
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ColorFromEventUtil.jstatic_instance()})
    end)
  end


  def jm_getForegroundColor(this, p_gameCanvasInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gameCanvasInterface, p_gameCanvasInterface)
        JR.lset(f, :color, JR.get(this, :YELLOW))
        JR.lset(f, :geographicMapCompositeInterface, JR.call(JR.lget(f, :gameCanvasInterface), :jm_getLayerManager, []))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        if (JR.lget(f, :geographicMapInterface) != nil) do
            JR.lset(f, :foregroundBasicColor, JR.call(JR.lget(f, :geographicMapInterface), :jm_getForegroundBasicColor, []))
            JR.lset(f, :color, JR.lget(f, :foregroundBasicColor))
        end
        throw({:jreturn, JR.lget(f, :color)})
    end)
  end
end


