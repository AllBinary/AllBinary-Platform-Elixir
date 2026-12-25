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
# package org.allbinary.logic.communication.ftp.configuration

defmodule FtpConfigurationData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "FTP_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_SERVER(), do: "FTP_SERVER"
  def jstatic_set_SERVER(value), do: JR.static_put(__MODULE__, :SERVER, value)
def jstatic_PATH(), do: "FTP_PATH"
  def jstatic_set_PATH(value), do: JR.static_put(__MODULE__, :PATH, value)
def jstatic_USERNAME(), do: "FTP_USERNAME"
  def jstatic_set_USERNAME(value), do: JR.static_put(__MODULE__, :USERNAME, value)
def jstatic_PASSWORD(), do: "FTP_PASSWORD"
  def jstatic_set_PASSWORD(value), do: JR.static_put(__MODULE__, :PASSWORD, value)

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


