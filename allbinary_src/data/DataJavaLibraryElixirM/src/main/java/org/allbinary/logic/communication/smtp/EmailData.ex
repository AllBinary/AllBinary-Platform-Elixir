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
# package org.allbinary.logic.communication.smtp

defmodule EmailData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SERVER(), do: "EMAIL_SERVER"
  def jstatic_set_SERVER(value), do: JR.static_put(__MODULE__, :SERVER, value)
def jstatic_NAME(), do: "EMAIL_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_FROM(), do: "EMAIL_FROM"
  def jstatic_set_FROM(value), do: JR.static_put(__MODULE__, :FROM, value)
def jstatic_TO(), do: "EMAIL_TO"
  def jstatic_set_TO(value), do: JR.static_put(__MODULE__, :TO, value)
def jstatic_CC(), do: "EMAIL_CC"
  def jstatic_set_CC(value), do: JR.static_put(__MODULE__, :CC, value)
def jstatic_BCC(), do: "EMAIL_BCC"
  def jstatic_set_BCC(value), do: JR.static_put(__MODULE__, :BCC, value)
def jstatic_SUBJECT(), do: "EMAIL_SUBJECT"
  def jstatic_set_SUBJECT(value), do: JR.static_put(__MODULE__, :SUBJECT, value)
def jstatic_CONTENT(), do: "EMAIL_CONTENT"
  def jstatic_set_CONTENT(value), do: JR.static_put(__MODULE__, :CONTENT, value)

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


