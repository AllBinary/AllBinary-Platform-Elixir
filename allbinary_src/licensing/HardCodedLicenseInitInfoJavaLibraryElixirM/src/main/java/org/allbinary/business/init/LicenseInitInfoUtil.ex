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
# package org.allbinary.business.init

defmodule LicenseInitInfoUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFilePath), do: String
  def jparam_type(:jm_write), do: LicenseInitInfo
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LicenseInitInfoUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :INITFILENAME, nil)
    JR.put(this, :ABOUT, nil)
    JR.put(this, :PRIVACY_POLICY, nil)
    JR.put(this, :OFFICIAL_ALLBINARY_SERVICES_SERVER, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :INITFILENAME, "licenseinitdata.dat")
        JR.rput(this, :ABOUT, "about")
        JR.rput(this, :PRIVACY_POLICY, "privacy_policy")
        JR.rput(this, :OFFICIAL_ALLBINARY_SERVICES_SERVER, "https://services.allbinary.com/LicServ/serverssl.php")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LicenseInitInfoUtil.jstatic_instance()
  end


  def jm_setFilePath(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            nil
        end)
    end)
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


  def jm_write(this, p_initData) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            nil
        end)
    end)
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.call(this, :jm_readAgain, [0])})
        end)
    end)
  end


  def jm_readAgain(this, p_initializeCounter) when is_integer(p_initializeCounter) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_licenseInitInfo = LicenseInitInfo.jnew()
            JR.call(l_licenseInitInfo, :jm_clearServers, [])
            JR.call(l_licenseInitInfo, :jm_addServer, [JR.get(this, :OFFICIAL_ALLBINARY_SERVICES_SERVER)])
            throw({:jreturn, l_licenseInitInfo})
        end)
    end)
  end
end


