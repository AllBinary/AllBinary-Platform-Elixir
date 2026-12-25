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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule MouseActionScriptInputData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> "MOUSE_ACTION_INPUT_NAME" end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_BUTTONS(), do: JR.static_get(__MODULE__, :BUTTONS, fn -> "MOUSE_ACTION_INPUT_BUTTONS" end)
  def jstatic_set_BUTTONS(value), do: JR.static_put(__MODULE__, :BUTTONS, value)
def jstatic_MOVE(), do: JR.static_get(__MODULE__, :MOVE, fn -> "MOUSE_ACTION_INPUT_MOVE" end)
  def jstatic_set_MOVE(value), do: JR.static_put(__MODULE__, :MOVE, value)
def jstatic_MOVE_X(), do: JR.static_get(__MODULE__, :MOVE_X, fn -> "MOUSE_ACTION_INPUT_MOVE_X" end)
  def jstatic_set_MOVE_X(value), do: JR.static_put(__MODULE__, :MOVE_X, value)
def jstatic_MOVE_Y(), do: JR.static_get(__MODULE__, :MOVE_Y, fn -> "MOUSE_ACTION_INPUT_MOVE_Y" end)
  def jstatic_set_MOVE_Y(value), do: JR.static_put(__MODULE__, :MOVE_Y, value)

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


