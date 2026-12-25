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
# package org.allbinary.logic.control.workflow.request

defmodule BasicWorkFlow do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :workFlowDoc, nil)
    JR.put(this, :workFlowName, nil)
    JR.put(this, :storeName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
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
        JR.rput(this, :workFlowName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :workFlowDoc, DomDocumentHelper.jm_create())
        l_workFlowNode = JR.call(JR.get(this, :workFlowDoc), :jm_createElement, [JR.get(WorkFlowData.jm_getInstance(), :WORKFLOW)])
        JR.call(JR.get(this, :workFlowDoc), :jm_appendChild, [l_workFlowNode])
    end)
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_weblisketSession = WeblisketSession.jnew(p_hashMap, p_pageContext)
        JR.rput(this, :storeName, JR.call(l_weblisketSession, :jm_getStoreName, []))
        l_requestHashMap = JR.call(RequestParams.jnew(p_pageContext), :jm_toHashMap, [])
        JR.rput(this, :workFlowName, JR.call(l_requestHashMap, :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :NAME)]))
        JR.rput(this, :workFlowDoc, DomDocumentHelper.jm_create(JR.call(l_requestHashMap, :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :DATA)])))
    end)
  end


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :workFlowName, JR.call(p_hashMap, :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :NAME)]))
        JR.rput(this, :storeName, JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]))
        JR.rput(this, :workFlowDoc, DomDocumentHelper.jm_create(JR.call(p_hashMap, :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :DATA)])))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :workFlowName)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = BasicArrayListD.jnew()
        JR.call(l_values, :jm_add, [JR.get(this, :workFlowName)])
        JR.call(l_values, :jm_add, [JR.get(this, :storeName)])
        JR.call(l_values, :jm_add, [XmlDocumentHelper.jm_toString(JR.get(this, :workFlowDoc))])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(WorkFlowData.jm_getInstance(), :NAME), JR.get(this, :workFlowName)])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
        JR.call(l_hashMap, :jm_put, [JR.get(WorkFlowData.jm_getInstance(), :DATA), XmlDocumentHelper.jm_toString(JR.get(this, :workFlowDoc))])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_hashMap = JR.call(this, :jm_toHashMap, [])
            l_keySet = JR.call(l_hashMap, :jm_keySet, [])
            l_node = JR.call(p_document, :jm_createElement, [JR.get(WorkFlowData.jm_getInstance(), :WORKFLOW)])
            l_nameArray = JR.call(l_keySet, :jm_toArray, [])
            l_size = JR.alength(l_nameArray)
            (jloop_n76181 = fn jloop_n76181, l_index ->
              if (l_index < l_size) do
                l_name = JR.aget(l_nameArray, l_index)
                l_value = JR.call(l_hashMap, :jm_get, [l_name])
                JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, l_value)])
                jloop_n76181.(jloop_n76181, JR.int32(l_index + 1))
              end
            end
            jloop_n76181.(jloop_n76181, 0))
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "toXmlNode()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.get(this, :workFlowDoc)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "toXmlDoc()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :returnBoolean, true)
            if (JR.get(this, :workFlowName) == nil) do
                JR.lset(f, :returnBoolean, false)
            end
            throw({:jreturn, JR.lget(f, :returnBoolean)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            if (JR.get(this, :workFlowName) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["No WorkFlow name specified."])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Getting Validation Info"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end
end


