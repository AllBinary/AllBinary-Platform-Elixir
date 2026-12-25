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

defmodule NameSpaceRequestParamData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "NAMESPACE_REQUESTDATA_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_VALUE(), do: "INPUT_VALUE"
  def jstatic_set_VALUE(value), do: JR.static_put(__MODULE__, :VALUE, value)
def jstatic_PROPERTIES(), do: "_PROPERTIES_"
  def jstatic_set_PROPERTIES(value), do: JR.static_put(__MODULE__, :PROPERTIES, value)
def jstatic_SEP(), do: "_DOT_"
  def jstatic_set_SEP(value), do: JR.static_put(__MODULE__, :SEP, value)
def jstatic_PROPERTIESSEPARATOR(), do: "_PROPDOT_"
  def jstatic_set_PROPERTIESSEPARATOR(value), do: JR.static_put(__MODULE__, :PROPERTIESSEPARATOR, value)
def jstatic_DOCUMENT(), do: "NAMESPACE_REQUESTDATA_DOCUMENT"
  def jstatic_set_DOCUMENT(value), do: JR.static_put(__MODULE__, :DOCUMENT, value)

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


