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

defmodule KeyboardActionScriptInputData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> "KEY_ACTION_INPUT_NAME" end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_KEY(), do: JR.static_get(__MODULE__, :KEY, fn -> "KEY_ACTION_INPUT_KEY" end)
  def jstatic_set_KEY(value), do: JR.static_put(__MODULE__, :KEY, value)
def jstatic_DELAY_BETWEEN_KEYS(), do: JR.static_get(__MODULE__, :DELAY_BETWEEN_KEYS, fn -> "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS" end)
  def jstatic_set_DELAY_BETWEEN_KEYS(value), do: JR.static_put(__MODULE__, :DELAY_BETWEEN_KEYS, value)
def jstatic_PRESS(), do: JR.static_get(__MODULE__, :PRESS, fn -> "KEY_ACTION_INPUT_PRESS" end)
  def jstatic_set_PRESS(value), do: JR.static_put(__MODULE__, :PRESS, value)
def jstatic_RELEASE(), do: JR.static_get(__MODULE__, :RELEASE, fn -> "KEY_ACTION_INPUT_RELEASE" end)
  def jstatic_set_RELEASE(value), do: JR.static_put(__MODULE__, :RELEASE, value)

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


