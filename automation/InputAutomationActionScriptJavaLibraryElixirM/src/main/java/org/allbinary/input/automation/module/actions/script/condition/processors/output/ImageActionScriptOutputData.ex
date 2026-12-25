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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ImageActionScriptOutputData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> "IMAGE_ACTION_OUTPUT_NAME" end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_SAVE(), do: JR.static_get(__MODULE__, :SAVE, fn -> "SAVE_IMAGE_ACTION_OUTPUT_NAME" end)
  def jstatic_set_SAVE(value), do: JR.static_put(__MODULE__, :SAVE, value)
def jstatic_DISPLAY(), do: JR.static_get(__MODULE__, :DISPLAY, fn -> "DISPLAY_IMAGE_ACTION_OUTPUT_NAME" end)
  def jstatic_set_DISPLAY(value), do: JR.static_put(__MODULE__, :DISPLAY, value)
def jstatic_TYPE(), do: JR.static_get(__MODULE__, :TYPE, fn -> "TYPE_IMAGE_ACTION_OUTPUT_NAME" end)
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)
def jstatic_TYPES(), do: JR.static_get(__MODULE__, :TYPES, fn -> "TYPES_IMAGE_ACTION_OUTPUT_NAME" end)
  def jstatic_set_TYPES(value), do: JR.static_put(__MODULE__, :TYPES, value)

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
end


