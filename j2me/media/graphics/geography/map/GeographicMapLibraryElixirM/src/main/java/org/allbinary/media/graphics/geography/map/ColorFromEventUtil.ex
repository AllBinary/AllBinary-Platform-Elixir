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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getForegroundColor), do: AllBinaryGameCanvas
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ColorFromEventUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :YELLOW, JR.get(BasicColorFactory.jm_getInstance(), :YELLOW))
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
    JR.class_init(__MODULE__)
    ColorFromEventUtil.jstatic_instance()
  end


  def jm_getForegroundColor(this, p_gameCanvasInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :color, JR.get(this, :YELLOW))
        l_geographicMapCompositeInterface = JR.call(p_gameCanvasInterface, :jm_getLayerManager, [])
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        if (l_geographicMapInterface != nil) do
            l_foregroundBasicColor = JR.call(l_geographicMapInterface, :jm_getForegroundBasicColor, [])
            JR.lset(f, :color, l_foregroundBasicColor)
        end
        throw({:jreturn, JR.lget(f, :color)})
    end)
  end
end


