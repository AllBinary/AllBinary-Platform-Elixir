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
# package org.allbinary.logic.communication.sql

defmodule AbSqlData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ANYSINGLECHARACTERMATCH(), do: "_"
  def jstatic_set_ANYSINGLECHARACTERMATCH(value), do: JR.static_put(__MODULE__, :ANYSINGLECHARACTERMATCH, value)
def jstatic_ANYMULTICHARACTERMATCH(), do: "%"
  def jstatic_set_ANYMULTICHARACTERMATCH(value), do: JR.static_put(__MODULE__, :ANYMULTICHARACTERMATCH, value)
def jstatic_MAXNUM(), do: 19
  def jstatic_set_MAXNUM(value), do: JR.static_put(__MODULE__, :MAXNUM, value)
def jstatic_MINSTRING(), do: 1
  def jstatic_set_MINSTRING(value), do: JR.static_put(__MODULE__, :MINSTRING, value)
def jstatic_MAXSTRING(), do: 255
  def jstatic_set_MAXSTRING(value), do: JR.static_put(__MODULE__, :MAXSTRING, value)
def jstatic_MAXBLOB(), do: 32000
  def jstatic_set_MAXBLOB(value), do: JR.static_put(__MODULE__, :MAXBLOB, value)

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


