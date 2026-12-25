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
# package org.allbinary

defmodule AllBinaryAndroidGameInitializationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init() do
    JR.method(fn ->
      _ = nil
        l_resourceUtil = ResourceUtil.jm_getInstance()
        l_androidResources = AndroidResources.jm_getInstance()
        l_licenseInitInfoUtil = LicenseInitInfoUtil.jm_getInstance()
        JR.call(l_resourceUtil, :jm_addResource, [JR.get(l_licenseInitInfoUtil, :INITFILENAME), JR.get(JR.get(l_androidResources, :raw), :licenseinitdata)])
        JR.call(l_resourceUtil, :jm_addResource, [JR.get(PartnerIdentifierFileUtil.jm_getInstance(), :FILE_NAME), JR.get(JR.get(l_androidResources, :raw), :partner)])
        JR.call(l_resourceUtil, :jm_addResource, [JR.get(l_licenseInitInfoUtil, :ABOUT), JR.get(JR.get(l_androidResources, :raw), :about)])
    end)
  end
end


