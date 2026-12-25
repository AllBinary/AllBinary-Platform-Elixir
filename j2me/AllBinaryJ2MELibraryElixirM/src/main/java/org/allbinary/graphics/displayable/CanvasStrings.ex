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
# package org.allbinary.graphics.displayable

defmodule CanvasStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CanvasStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CONSTRUCTOR, nil)
    JR.put(this, :PAUSE, nil)
    JR.put(this, :UN_PAUSE, nil)
    JR.put(this, :SET_FULL_SCREEN_MODE, nil)
    JR.put(this, :SIZE_CHANGED, nil)
    JR.put(this, :SCALED_IMAGES, nil)
    JR.put(this, :PAINT, nil)
    JR.put(this, :ON_DISPLAY_CHANGE_EVENT, nil)
    JR.put(this, :UPDATE_MEASUREMENT, nil)
    JR.put(this, :FD_WIDTH, nil)
    JR.put(this, :FD_HEIGHT, nil)
    JR.put(this, :EMPTY_CHILD_NAME_LIST, nil)
    JR.put(this, :ABOUT, nil)
    JR.put(this, :OPTIONS, nil)
    JR.put(this, :FONT_ATLAS, nil)
    JR.put(this, :OBJ_MODEL, nil)
    JR.put(this, :MD2_MODEL, nil)
    JR.put(this, :_PNG, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CONSTRUCTOR, "MyCanvas::MyCanvas")
        JR.rput(this, :PAUSE, "MyCanvas::pause")
        JR.rput(this, :UN_PAUSE, "MyCanvas::unPause")
        JR.rput(this, :SET_FULL_SCREEN_MODE, "setFullScreenMode")
        JR.rput(this, :SIZE_CHANGED, "sizeChanged")
        JR.rput(this, :SCALED_IMAGES, "scaledImages")
        JR.rput(this, :PAINT, "paint")
        JR.rput(this, :ON_DISPLAY_CHANGE_EVENT, "onDisplayChangeEvent")
        JR.rput(this, :UPDATE_MEASUREMENT, "updateMeasurement")
        JR.rput(this, :FD_WIDTH, " font/display width: ")
        JR.rput(this, :FD_HEIGHT, " font/display height: ")
        JR.rput(this, :EMPTY_CHILD_NAME_LIST, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.rput(this, :ABOUT, "About")
        JR.rput(this, :OPTIONS, "Options")
        JR.rput(this, :FONT_ATLAS, "/font.png")
        JR.rput(this, :OBJ_MODEL, "_obj")
        JR.rput(this, :MD2_MODEL, "_md2")
        JR.rput(this, :_PNG, ".png")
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
    CanvasStrings.jstatic_instance()
  end
end


