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
# package org.allbinary.logic.system.security.licensing.client

defmodule AbeLicenseClient do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :MINSERVERS, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :MINSERVERS, 3)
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


  def jm_get(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :GET)])
            l_xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.jnew(p_abeClientInformation)
            l_abeLicenseInterface = JR.call(l_xmlRpcAbeLicenseClient, :jm_get, [nil])
            l_licenseId = JR.call(l_abeLicenseInterface, :jm_getLicenseId, [])
            l_servers = JR.call(l_abeLicenseInterface, :jm_getServers, [])
            JR.lset(f, :isNewLicenseId, false)
            JR.lset(f, :isBetterServerList, false)
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if (JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(p_abeClientInformation, :jm_getLicenseId, [])]) && !JR.call(p_abeClientInformation, :jm_isSameId, [l_licenseId])) do
                JR.lset(f, :isNewLicenseId, true)
            end
            if ((JR.call(l_servers, :jm_size, []) >= JR.get(this, :MINSERVERS)) && JR.call(p_abeClientInformation, :jm_isLargerOrDifferentServerList, [l_servers])) do
                JR.lset(f, :isBetterServerList, true)
            end
            if (JR.lget(f, :isBetterServerList) || JR.lget(f, :isNewLicenseId)) do
                l_initInfo = JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_read, [])
                JR.call(l_initInfo, :jm_setLicenseId, [l_licenseId])
                JR.call(l_initInfo, :jm_setServerList, [l_servers])
                JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_write, [l_initInfo])
                JR.call(p_abeClientInformation, :jm_init, [])
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :GET)])
            throw({:jreturn, l_abeLicenseInterface})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


