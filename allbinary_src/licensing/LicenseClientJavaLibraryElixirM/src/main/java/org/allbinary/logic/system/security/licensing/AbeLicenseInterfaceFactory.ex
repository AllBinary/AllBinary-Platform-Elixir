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

defmodule AbeLicenseInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getLicenseInstance), do: AbeClientInformationInterface
  def jparam_type(:jm_get), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(AbeLicenseInterfaceFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :time, 0)
    JR.put(this, :check, false)
    JR.put(this, :checkPeriod, 0)
    JR.put(this, :abeLicenseInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :time, 0)
        JR.put(this, :check, false)
        JR.put(this, :checkPeriod, 36000000)
        JR.rput(this, :abeLicenseInterface, nil)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbeLicenseInterfaceFactory.jstatic_SINGLETON()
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


  def jm_getLicenseInstance(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_isTimeToGetKey(this) do
            throw({:jreturn, __MODULE__.jm_get(this, p_abeClientInformation)})
        else
            throw({:jreturn, JR.get(this, :abeLicenseInterface)})
        end
    end)
  end


  def jm_get(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting Keys", this, JR.get(JR.get(this, :commonStrings), :GET)])
            JR.rput(this, :abeLicenseInterface, AbeNoLicense.jm_getInstance())
            l_licenseClient = AbeLicenseClient.jnew()
            JR.rput(this, :abeLicenseInterface, JR.call(l_licenseClient, :jm_get, [p_abeClientInformation]))
            if (JR.get(this, :abeLicenseInterface) != nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Default Key: " <> JR.str(JR.call(JR.get(this, :abeLicenseInterface), :jm_getKey, [JR.get(AbeClientInformationData.jm_getInstance(), :KEY)])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            end
            throw({:jreturn, JR.get(this, :abeLicenseInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Licensing IO Error", this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            throw({:jexception, LicensingException.jnew("License Server Connection Error")})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Licensing Failure", this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            throw({:jexception, LicensingException.jnew("Unknown License Failure: " <> JR.str(JR.class_name(this)))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isTimeToGetKey(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_calendar = J.Calendar.jm_getInstance()
        l_currentTime = JR.call(l_calendar, :jm_getTimeInMillis, [])
        if (((((JR.get(this, :abeLicenseInterface) == nil) || (JR.get(this, :abeLicenseInterface) == AbeNoLicense.jm_getInstance())) || !JR.call(JR.get(this, :abeLicenseInterface), :jm_hasKey, [])) || __MODULE__.jm_isCheck(this)) || (JR.int64(l_currentTime - JR.get(this, :checkPeriod)) > JR.get(this, :time))) do
            JR.rput(this, :abeLicenseInterface, nil)
            JR.put(this, :time, l_currentTime)
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_setCheck(this, p_check) when is_boolean(p_check) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :check, p_check)
    end)
  end


  def jm_isCheck(this) do
    _ = this
    JR.get(this, :check)
  end
end


