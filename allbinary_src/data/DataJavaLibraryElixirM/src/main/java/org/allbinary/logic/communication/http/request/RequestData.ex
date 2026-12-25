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
# package org.allbinary.logic.communication.http.request

defmodule RequestData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_REQUEST(), do: "REQUESTDATA_REQUEST"
  def jstatic_set_REQUEST(value), do: JR.static_put(__MODULE__, :REQUEST, value)
def jstatic_PARAMETER(), do: "REQUESTDATA_PARAMETER"
  def jstatic_set_PARAMETER(value), do: JR.static_put(__MODULE__, :PARAMETER, value)
def jstatic_VIEWS(), do: "REQUESTDATA_VIEWS"
  def jstatic_set_VIEWS(value), do: JR.static_put(__MODULE__, :VIEWS, value)
def jstatic_VISITORS(), do: "REQUESTDATA_VISITORS"
  def jstatic_set_VISITORS(value), do: JR.static_put(__MODULE__, :VISITORS, value)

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


