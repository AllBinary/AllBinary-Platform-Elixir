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

defmodule MultipartRequestParams do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RequestParams
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processMultipartRequest), do: HttpServletRequest
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :special, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :special, false)
    nil
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N71474(this, p_request)
      true -> jctor_N71555(this, p_request)
    end
  end
  def jctors_1(), do: [{:jctor_N71474, [HttpServletRequest]}, {:jctor_N71555, [PageContext]}]


  def jctor_N71474(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RequestParams.jinit(this)
        MultipartRequestParams.jinitfields(this)
        __MODULE__.jm_processMultipartRequest(this, p_request)
    end)
  end

  def jctor_N71555(this, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RequestParams.jinit(this)
        MultipartRequestParams.jinitfields(this)
        __MODULE__.jm_processMultipartRequest(this, JR.call(p_pageContext, :jm_getRequest, []))
    end)
  end



  def jm_setSpecial(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :special, true)
    end)
  end


  def jm_processMultipartRequest(this, p_request) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_specialRequest = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_multipartRequestList = JR.call(AbFileUploadFactory.jm_getInstance(), :jm_getFileItemStreamList, [p_request])
            if (l_multipartRequestList != nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["FileItem List Size: " <> JR.str(JR.call(l_multipartRequestList, :jm_size, [])), this, "processMultipartRequest()"])
                end
                l_fileItemArray = JR.call(l_multipartRequestList, :jm_toArray, [])
                l_size = JR.alength(l_fileItemArray)
                (jloop_n72079 = fn jloop_n72079, l_index ->
                  if (l_index < l_size) do
                    l_fileItem = JR.aget(l_fileItemArray, l_index)
                    l_name = JR.call(l_fileItem, :jm_getName, [])
                    if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_name]) do
                        JR.call(l_specialRequest, :jm_put, [JR.call(l_fileItem, :jm_getFieldName, []), JR.call(l_fileItem, :jm_getString, [])])
                    else
                        JR.call(l_specialRequest, :jm_put, [JR.call(l_fileItem, :jm_getFieldName, []), l_fileItem])
                    end
                    jloop_n72079.(jloop_n72079, JR.int32(l_index + 1))
                  end
                end
                jloop_n72079.(jloop_n72079, 0))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Special Request Data: " <> JR.str(JR.call(l_specialRequest, :jm_toString, [])), this, "processMultipartRequest()"])
                end
                JR.call(this, :jm_setSpecial, [])
                JR.call(this, :jm_setMap, [l_specialRequest])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "InvalidContentTypeException", InvalidContentTypeException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Using Normal RequestParams", this, "processMultipartRequest()"])
            end
            JR.scall(RequestParams, :jm_setMap, [this, JR.call(p_request, :jm_getParameterMap, [])])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUESTERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Should Not Occur", this, "processMultipartRequest()"])
            end
            JR.scall(RequestParams, :jm_setMap, [this, JR.call(p_request, :jm_getParameterMap, [])])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :special) do
            throw({:jreturn, JR.call(this, :jm_getMap, [])})
        else
            throw({:jreturn, JR.scall(RequestParams, :jm_toHashMap, [this])})
        end
    end)
  end
end


