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
# package org.allbinary.business.user.modules.configuration

defmodule UserConfigurationData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "USER_CONFIGURATION_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_UNCRYPTED_EXTENSION(), do: JR.static_get(__MODULE__, :UNCRYPTED_EXTENSION, fn -> nil end)
  def jstatic_set_UNCRYPTED_EXTENSION(value), do: JR.static_put(__MODULE__, :UNCRYPTED_EXTENSION, value)
def jstatic_ENCRYPTED_EXTENSION(), do: JR.static_get(__MODULE__, :ENCRYPTED_EXTENSION, fn -> nil end)
  def jstatic_set_ENCRYPTED_EXTENSION(value), do: JR.static_put(__MODULE__, :ENCRYPTED_EXTENSION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :UNCRYPTED_EXTENSION, fn -> jstatic_set_UNCRYPTED_EXTENSION(JR.get(CommonDataFileStrings.jm_getInstance(), :UNCRYPTED_EXTENSION)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ENCRYPTED_EXTENSION, fn -> jstatic_set_ENCRYPTED_EXTENSION(JR.get(CommonDataFileStrings.jm_getInstance(), :ENCRYPTED_EXTENSION)) end)
    end)
    nil
  end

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


