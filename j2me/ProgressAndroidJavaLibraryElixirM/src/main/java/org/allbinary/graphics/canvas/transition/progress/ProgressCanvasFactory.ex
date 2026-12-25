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
# package org.allbinary.graphics.canvas.transition.progress

defmodule ProgressCanvasFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getLazyInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_PROGRESS_FORM_SCREEN(), do: JR.static_get(__MODULE__, :PROGRESS_FORM_SCREEN, fn -> nil end)
  def jstatic_set_PROGRESS_FORM_SCREEN(value), do: JR.static_put(__MODULE__, :PROGRESS_FORM_SCREEN, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PROGRESS_FORM_SCREEN, fn -> jstatic_set_PROGRESS_FORM_SCREEN(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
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
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (ProgressCanvasFactory.jstatic_PROGRESS_FORM_SCREEN() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            ProgressCanvasFactory.jstatic_set_PROGRESS_FORM_SCREEN(AndroidBasicTitleProgressBar.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, ProgressCanvasFactory.jstatic_PROGRESS_FORM_SCREEN()})
    end)
  end


  def jm_getLazyInstance() do
    JR.class_init(__MODULE__)
    NullPaintable.jm_getInstance()
  end
end


