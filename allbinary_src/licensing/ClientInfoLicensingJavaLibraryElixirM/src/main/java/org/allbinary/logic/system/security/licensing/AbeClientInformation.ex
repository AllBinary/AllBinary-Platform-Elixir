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

# This is the information sent to the license server
defmodule AbeClientInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ClientInformation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jnew(p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_version, p_specialName, p_shortName)
    this
  end

  def jinit(this, p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ClientInformation.jinit(this, p_name, p_version, p_specialName, p_shortName)
        AbeClientInformation.jinitfields(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_setOperatingSystemInterface, [JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])])
            l_licenseInitInfo = JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_read, [])
            JR.call(this, :jm_setLicenseId, [JR.call(l_licenseInitInfo, :jm_getLicenseId, [])])
            JR.call(this, :jm_setLicenseServers, [JR.call(l_licenseInitInfo, :jm_getServerList, [])])
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(this, :jm_getLicenseId, [])]) do
                l_NONE = "No License Id"
                JR.call(this, :jm_setLicenseId, [l_NONE])
            end
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Special Name: "]), :jm_append, [JR.call(this, :jm_getSpecialName, [])]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(l_logUtil, :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


