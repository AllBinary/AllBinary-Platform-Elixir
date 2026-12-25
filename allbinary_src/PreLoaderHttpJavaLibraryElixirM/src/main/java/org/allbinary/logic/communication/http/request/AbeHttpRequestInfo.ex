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
# package org.allbinary.logic.communication.http.request

defmodule AbeHttpRequestInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :abeHttpRequestInfoData, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :httpUserAgent, nil)
    JR.put(this, :remoteAddress, nil)
    JR.put(this, :remoteHost, nil)
    JR.put(this, :remoteHostByAddr, nil)
    JR.put(this, :remotePort, nil)
    JR.put(this, :requestedFilePath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "AbeHttpRequestInfo")
        JR.rput(this, :abeHttpRequestInfoData, AbeHttpRequestInfoData.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        
        
        
        
        
        
    nil
  end


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    cond do
      JR.instance_of(p_hashMap, J.HashMap) -> jctor_N68362(this, p_hashMap)
      true -> jctor_N68981(this, p_hashMap)
    end
  end
  def jctors_1(), do: [{:jctor_N68362, [J.HashMap]}, {:jctor_N68981, [HttpServletRequest]}]


  def jctor_N68362(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_stringUtil = StringUtil.jm_getInstance()
        JR.rput(this, :httpUserAgent, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :HTTP_USER_AGENT)])]))
        JR.rput(this, :remoteAddress, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_ADDRESS)])]))
        JR.rput(this, :remoteHost, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST)])]))
        JR.rput(this, :remoteHostByAddr, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST_BY_ADDRESS)])]))
        JR.rput(this, :remotePort, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_PORT)])]))
        JR.rput(this, :requestedFilePath, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REQUEST_FILE_PATH)])]))
    end)
  end

  def jctor_N68981(this, p_httpServletRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_stringUtil = StringUtil.jm_getInstance()
        JR.rput(this, :httpUserAgent, JR.get(l_stringUtil, :EMPTY_STRING))
        l_enumuration = JR.call(p_httpServletRequest, :jm_getHeaderNames, [])
        JR.jwhile(fn -> JR.call(l_enumuration, :jm_hasMoreElements, []) end, fn ->
            l_key = JR.call(l_enumuration, :jm_nextElement, [])
            l_value = JR.call(p_httpServletRequest, :jm_getHeader, [l_key])
            if (JR.index_of(l_key, "user") >= 0) do
                JR.rput(this, :httpUserAgent, "key: " <> JR.str(l_key) <> " value: " <> JR.str(l_value))
            end
        end)
        JR.rput(this, :remoteHostByAddr, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.rput(this, :remoteAddress, JR.call(p_httpServletRequest, :jm_getRemoteAddr, []))
        JR.rput(this, :remoteHost, JR.call(p_httpServletRequest, :jm_getRemoteHost, []))
        JR.rput(this, :requestedFilePath, JR.call(p_httpServletRequest, :jm_getServletPath, []))
        JR.rput(this, :remotePort, JR.str(JR.call(p_httpServletRequest, :jm_getRemotePort, [])))
    end)
  end



  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :HTTP_USER_AGENT), JR.get(this, :httpUserAgent)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_ADDRESS), JR.get(this, :remoteAddress)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST), JR.get(this, :remoteHost)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST_BY_ADDRESS), JR.get(this, :remoteHostByAddr)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_PORT), JR.get(this, :remotePort)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REQUEST_FILE_PATH), JR.get(this, :requestedFilePath)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.get(this, :httpUserAgent)])
        JR.call(l_vector, :jm_add, [JR.get(this, :remoteAddress)])
        JR.call(l_vector, :jm_add, [JR.get(this, :remoteHost)])
        JR.call(l_vector, :jm_add, [JR.get(this, :remoteHostByAddr)])
        JR.call(l_vector, :jm_add, [JR.get(this, :remotePort)])
        JR.call(l_vector, :jm_add, [JR.get(this, :requestedFilePath)])
        throw({:jreturn, l_vector})
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :NAME)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :HTTP_USER_AGENT)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :httpUserAgent)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_ADDRESS)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :remoteAddress)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :remoteHost)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_HOST_BY_ADDRESS)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :remoteHostByAddr)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REMOTE_PORT)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :remotePort)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :abeHttpRequestInfoData), :REQUEST_FILE_PATH)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON_SEP)]), :jm_append, [JR.get(this, :requestedFilePath)]), :jm_toString, [])
  end
end


