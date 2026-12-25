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
# package org.allbinary.input.automation.actions.script.condition

defmodule ColorAtActionScriptConditionData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> "COLOR_AT_ACTION_CONDITION_NAME" end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_LOCATION_X(), do: JR.static_get(__MODULE__, :LOCATION_X, fn -> "COLOR_AT_ACTION_CONDITION_LOCATION_X" end)
  def jstatic_set_LOCATION_X(value), do: JR.static_put(__MODULE__, :LOCATION_X, value)
def jstatic_LOCATION_Y(), do: JR.static_get(__MODULE__, :LOCATION_Y, fn -> "COLOR_AT_ACTION_CONDITION_LOCATION_Y" end)
  def jstatic_set_LOCATION_Y(value), do: JR.static_put(__MODULE__, :LOCATION_Y, value)
def jstatic_MIN_RED(), do: JR.static_get(__MODULE__, :MIN_RED, fn -> "COLOR_AT_ACTION_CONDITION_MIN_RED" end)
  def jstatic_set_MIN_RED(value), do: JR.static_put(__MODULE__, :MIN_RED, value)
def jstatic_MAX_RED(), do: JR.static_get(__MODULE__, :MAX_RED, fn -> "COLOR_AT_ACTION_CONDITION_MAX_RED" end)
  def jstatic_set_MAX_RED(value), do: JR.static_put(__MODULE__, :MAX_RED, value)
def jstatic_MIN_GREEN(), do: JR.static_get(__MODULE__, :MIN_GREEN, fn -> "COLOR_AT_ACTION_CONDITION_MIN_GREEN" end)
  def jstatic_set_MIN_GREEN(value), do: JR.static_put(__MODULE__, :MIN_GREEN, value)
def jstatic_MAX_GREEN(), do: JR.static_get(__MODULE__, :MAX_GREEN, fn -> "COLOR_AT_ACTION_CONDITION_MAX_GREEN" end)
  def jstatic_set_MAX_GREEN(value), do: JR.static_put(__MODULE__, :MAX_GREEN, value)
def jstatic_MIN_BLUE(), do: JR.static_get(__MODULE__, :MIN_BLUE, fn -> "COLOR_AT_ACTION_CONDITION_MIN_BLUE" end)
  def jstatic_set_MIN_BLUE(value), do: JR.static_put(__MODULE__, :MIN_BLUE, value)
def jstatic_MAX_BLUE(), do: JR.static_get(__MODULE__, :MAX_BLUE, fn -> "COLOR_AT_ACTION_CONDITION_MAX_BLUE" end)
  def jstatic_set_MAX_BLUE(value), do: JR.static_put(__MODULE__, :MAX_BLUE, value)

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


