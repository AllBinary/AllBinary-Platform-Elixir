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

defmodule AbeNoLicense do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AbeLicenseInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getKey), do: String
  def jparam_type(_), do: nil

def jstatic_abeNoLicense(), do: JR.static_get(__MODULE__, :abeNoLicense, fn -> nil end)
  def jstatic_set_abeNoLicense(value), do: JR.static_put(__MODULE__, :abeNoLicense, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :abeNoLicense, fn -> jstatic_set_abeNoLicense(AbeNoLicense.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :serverVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :serverVector, BasicArrayListD.jnew())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbeNoLicense.jstatic_abeNoLicense()
  end


  def jm_hasKey(this) do
    _ = this
    false
  end


  def jm_getKey(this, p_keyName) when (is_binary(p_keyName) or is_nil(p_keyName)) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getLicenseId(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getSpecial(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getServers(this) do
    _ = this
    JR.get(this, :serverVector)
  end


  def jm_isValid(this) do
    _ = this
    false
  end


  def jm_getLicenseType(this) do
    _ = this
    JR.get(LicenseTypeFactory.jm_getInstance(), :UNKNOWN)
  end
end


