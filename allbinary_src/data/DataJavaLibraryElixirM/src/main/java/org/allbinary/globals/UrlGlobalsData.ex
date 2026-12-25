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
# package org.allbinary.globals

defmodule UrlGlobalsData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "URLGLOBALS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_WEBAPPPATH(), do: "URLGLOBALS_WEBAPPPATH"
  def jstatic_set_WEBAPPPATH(value), do: JR.static_put(__MODULE__, :WEBAPPPATH, value)
def jstatic_TESTINGMODE(), do: "URLGLOBALS_TESTINGMODE"
  def jstatic_set_TESTINGMODE(value), do: JR.static_put(__MODULE__, :TESTINGMODE, value)
def jstatic_TESTINGHTMLPATH(), do: "URLGLOBALS_TESTINGHTMLPATH"
  def jstatic_set_TESTINGHTMLPATH(value), do: JR.static_put(__MODULE__, :TESTINGHTMLPATH, value)
def jstatic_MAINPATH(), do: "URLGLOBALS_MAINPATH"
  def jstatic_set_MAINPATH(value), do: JR.static_put(__MODULE__, :MAINPATH, value)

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


