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
# package org.allbinary.logic.system.security.licensing

defmodule LicensingException do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Exception
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_serialVersionUID(), do: 1
  def jstatic_set_serialVersionUID(value), do: JR.static_put(__MODULE__, :serialVersionUID, value)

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
      J.Exception.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_msg) when (is_binary(p_msg) or is_nil(p_msg)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_msg)
    this
  end

  def jinit(this, p_msg) when (is_binary(p_msg) or is_nil(p_msg)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_msg)
        LicensingException.jinitfields(this)
    end)
  end
end


