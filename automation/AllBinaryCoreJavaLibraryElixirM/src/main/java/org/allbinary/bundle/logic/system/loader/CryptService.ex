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
# package org.allbinary.bundle.logic.system.loader

defmodule CryptService do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abCryptUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :abCryptUtil, AbCryptUtil.jm_getInstance())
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
        JR.call(Globals.jm_getInstance(), :jm_init, [JR.call(JR.class_name(this), :jm_getClassLoader, []), "./"])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Set Globals: " <> JR.str(URLGLOBALS.jm_getWebappPath()), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_getDecryptedInputStream(this, p_abeClientInformation, p_name, p_inputStream) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_key = JR.call(AbKeys.jm_getInstance(), :jm_getKey, [p_abeClientInformation, p_name])
            l_decrypted = JR.call(JR.get(this, :abCryptUtil), :jm_decrypt, [p_inputStream, l_key])
            throw({:jreturn, ByteArrayInputStream.jnew(l_decrypted)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            __MODULE__.jm_showLicenseDialog(this, p_abeClientInformation, JR.lget(f, :e))
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            __MODULE__.jm_showLicenseDialog(this, p_abeClientInformation, JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_showLicenseDialog(this, p_abeClientInformation, p_e) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), p_e])
            l_basicTextJDialog = BasicTextJDialog.jnew(JR.call(p_e, :jm_getMessage, []))
            try do
                l_abeLicenseInterface = JR.call(AbeLicenseInterfaceFactory.jm_getInstance(), :jm_getLicenseInstance, [p_abeClientInformation])
                if (l_abeLicenseInterface != AbeNoLicense.jm_getInstance()) do
                    if JR.call(l_abeLicenseInterface, :jm_isValid, []) do
                        JR.call(l_basicTextJDialog, :jm_setText, ["Subscription Invalid"])
                    end
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "LicensingException", LicensingException) ->
                            JR.lset(f, :e2, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e2)])
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.call(l_basicTextJDialog, :jm_addCloseListener, [ExitCloseListener.jnew()])
            JR.call(l_basicTextJDialog, :jm_setVisible, [true])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e3, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e3)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


