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
# package org.allbinary.logic.system.security.licensing.registration

defmodule LicenseRegistrationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_process, 2), do: true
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


  def jm_process(p_abeClientInformation, p_registrationId) when (is_binary(p_registrationId) or is_nil(p_registrationId)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_put(JR.str(JR.get(CommonLabels.jm_getInstance(), :START_LABEL)) <> "License Registration", "LicenseRegistrationUtil", JR.get(l_commonStrings, :PROCESS))
            l_registrationConfiguration = RegistrationConfiguration.jm_getInstance()
            JR.call(l_registrationConfiguration, :jm_setRegistrationCode, [p_registrationId])
            JR.call(l_registrationConfiguration, :jm_write, [])
            l_hashtable = JR.call(p_abeClientInformation, :jm_toHashtable, [])
            JR.call(l_hashtable, :jm_put, [JR.get(RegistrationConfiguration.jm_getInstance(), :NAME), p_registrationId])
            JR.call(l_hashtable, :jm_put, ["message", JR.call(SpecialMessageUtil.jm_getInstance(), :jm_get, [])])
            JR.call(XmlRpcRemoteLicenseRegistrationClient.jnew(p_abeClientInformation), :jm_get, [l_hashtable])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("License Registration Exception", "LicenseRegistrationUtil", "License Registration", JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


