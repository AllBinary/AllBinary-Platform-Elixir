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
# package org.allbinary.logic.control.contraints.display.browser

defmodule DisplayInBrowserContraintsData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "DISPLAYBROWSERCONSTRAINTS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_FRAMEABLE(), do: "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
  def jstatic_set_FRAMEABLE(value), do: JR.static_put(__MODULE__, :FRAMEABLE, value)
def jstatic_MOUNTABLE(), do: "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
  def jstatic_set_MOUNTABLE(value), do: JR.static_put(__MODULE__, :MOUNTABLE, value)
def jstatic_QUICKFRAMEABLE(), do: "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
  def jstatic_set_QUICKFRAMEABLE(value), do: JR.static_put(__MODULE__, :QUICKFRAMEABLE, value)
def jstatic_MOUNTABLELINK(), do: "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
  def jstatic_set_MOUNTABLELINK(value), do: JR.static_put(__MODULE__, :MOUNTABLELINK, value)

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


