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

defmodule XmlRpcAbeLicenseRetrievalClient do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: XmlRpcAbeClient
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


  def jnew(p_clientInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clientInfo)
    this
  end

  def jinit(this, p_clientInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        XmlRpcAbeClient.jinit(this, p_clientInfo, "LicServ.getLicense")
        XmlRpcAbeLicenseRetrievalClient.jinitfields(this)
    end)
  end


  def jm_get(this, p_anyType, p_cryptInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_server = JR.call(JR.implicit(this, __MODULE__, :jm_getClientInfo, []), :jm_getLicenseServer, [JR.call(this, :jm_getServer, [])])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TRYING)])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getServer, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SEP)])
            JR.call(l_stringBuffer, :jm_append, [l_server])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START_LABEL)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            l_param = BasicArrayListD.jnew()
            l_xmlRpcClient = XmlRpcClient.jnew(l_server)
            JR.call(this, :jm_setClient, [l_xmlRpcClient])
            JR.call(l_xmlRpcClient, :jm_setBasicAuthentication, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            l_hashtable = JR.call(JR.call(this, :jm_getClientInfo, []), :jm_toHashtable, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CLIENT_INFO)) <> JR.str(JR.call(l_hashtable, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            JR.call(l_param, :jm_add, [l_hashtable])
            l_result = JR.call(l_xmlRpcClient, :jm_executeWithCrypt, [JR.call(this, :jm_getRemoteMethod, []), l_param, p_cryptInterface])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :RESULT)) <> JR.str(JR.call(l_result, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            l_resultHashtable = l_result
            if !AbeClientLicense.jm_hasRequiredKeys(l_resultHashtable) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :INVALID), this, JR.get(JR.get(this, :commonStrings), :GET)])
                throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
            end
            l_abeLicenseInterface = AbeClientLicense.jnew(l_resultHashtable)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :END)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            XmlRpcAbeLicenseRetrievalClient.jstatic_set_isOnline(true)
            throw({:jreturn, l_abeLicenseInterface})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :EXCEPTION_IN_CLIENT), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :TRYING_OTHER_SERVERS)) <> JR.str(JR.call(ExceptionUtil.jm_getInstance(), :jm_getStackTrace, [JR.lget(f, :e)])), this, JR.get(JR.get(this, :commonStrings), :GET)])
            if !JR.call(JR.call(JR.lget(f, :e), :jm_getMessage, []), :jm_startsWith, [JR.get(this, :HOST_NOT_RESOLVED)]) do
                throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
            else
                XmlRpcAbeLicenseRetrievalClient.jstatic_set_isOnline(false)
                throw({:jexception, JR.exception("Exception", JR.get(this, :HOST_NOT_RESOLVED_MSG))})
            end
                    JR.exception_is(jexception, "XmlRpcException", XmlRpcException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :SERVER_REPORTED_ERROR), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :UNKNOWN_ERROR), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


