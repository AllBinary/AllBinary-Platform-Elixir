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
# package org.allbinary.logic.visual.transform.data

defmodule TransformStoreDocument do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformHttpRequestDocument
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


  def jnew(p_pageContext, p_weblisketSession) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pageContext, p_weblisketSession)
    this
  end

  def jinit(this, p_pageContext, p_weblisketSession) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformHttpRequestDocument.jinit(this, p_pageContext, p_weblisketSession)
        TransformStoreDocument.jinitfields(this)
        try do
            l_storeName = JR.call(p_weblisketSession, :jm_getStoreName, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Using Session StoreName: " <> JR.str(l_storeName), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            end
            JR.call(JR.call(this, :jm_getBaseNode, []), :jm_appendChild, [JR.call(StoreFrontViewFactory.jm_getInstance(l_storeName), :jm_toXmlNode, [JR.call(this, :jm_getDoc, [])])])
            JR.call(JR.call(this, :jm_getBaseNode, []), :jm_appendChild, [JR.call(RequestParams.jnew(JR.call(p_pageContext, :jm_getRequest, [])), :jm_toXmlNode, [JR.call(this, :jm_getDoc, [])])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_searchRequest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_searchRequest)
    this
  end

  def jinit(this, p_searchRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformHttpRequestDocument.jinit(this, p_searchRequest)
        TransformStoreDocument.jinitfields(this)
        try do
            JR.call(JR.call(this, :jm_getBaseNode, []), :jm_appendChild, [JR.call(StoreFrontViewFactory.jm_getInstance(JR.call(JR.call(p_searchRequest, :jm_getStoreFront, []), :jm_getName, [])), :jm_toXmlNode, [JR.call(this, :jm_getDoc, [])])])
            JR.call(JR.call(this, :jm_getBaseNode, []), :jm_appendChild, [JR.call(JR.call(p_searchRequest, :jm_getParams, []), :jm_getParamsNode, [JR.call(this, :jm_getDoc, [])])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


