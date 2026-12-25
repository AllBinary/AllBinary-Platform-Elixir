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
# package org.allbinary.logic.communication.log

defmodule XmlRpcRemoteLogClient do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: XmlRpcAbeClient
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :noCrypt, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :noCrypt, NoCrypt.jnew())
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
        XmlRpcAbeClient.jinit(this, p_clientInfo, "SSLLogServ.logUtil")
        XmlRpcRemoteLogClient.jinitfields(this)
    end)
  end


  def jm_get(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_param = BasicArrayListD.jnew()
            JR.lset(f, :serverUrl, JR.call(JR.implicit(this, __MODULE__, :jm_getClientInfo, []), :jm_getLicenseServer, [JR.call(this, :jm_getServer, [])]))
            l_index = JR.call(JR.lget(f, :serverUrl), :jm_lastIndexOf, ["/"])
            JR.lset(f, :serverUrl, JR.str(JR.substring(JR.lget(f, :serverUrl), 0, JR.int32(l_index + 1))) <> "logservssl.php")
            l_xmlRpcClient = XmlRpcClient.jnew(JR.lget(f, :serverUrl))
            JR.call(this, :jm_setClient, [l_xmlRpcClient])
            JR.call(l_xmlRpcClient, :jm_setBasicAuthentication, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            l_hashtable = p_anyType
            JR.call(l_param, :jm_add, [l_hashtable])
            l_result = JR.call(l_xmlRpcClient, :jm_executeWithCrypt, [JR.call(this, :jm_getRemoteMethod, []), l_param, JR.get(this, :noCrypt)])
            IO.puts(JR.str(JR.str(JR.get(CommonLabels.jm_getInstance(), :RESULT_)) <> JR.str(JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)) <> JR.str(JR.call(l_result, :jm_toString, []))))
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            IO.puts(JR.str("IOException Trying Other Servers"))
            if !JR.call(JR.call(JR.lget(f, :e), :jm_getMessage, []), :jm_startsWith, [JR.get(this, :HOST_NOT_RESOLVED)]) do
                throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
            else
                throw({:jexception, JR.exception("Exception", JR.get(this, :HOST_NOT_RESOLVED_MSG))})
            end
                    JR.exception_is(jexception, "XmlRpcException", XmlRpcException) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, JR.call(this, :jm_tryAnother, [p_anyType])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


