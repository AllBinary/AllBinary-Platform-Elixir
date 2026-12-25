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

defmodule TransformHttpRequestDocument do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformDocumentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_language(), do: "en"
  def jstatic_set_language(value), do: JR.static_put(__MODULE__, :language, value)
def jstatic_local(), do: "US"
  def jstatic_set_local(value), do: JR.static_put(__MODULE__, :local, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :baseNode, nil)
    JR.put(this, :document, nil)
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


  def jnew(p_pageContext, p_weblisketSession) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pageContext, p_weblisketSession)
    this
  end

  def jinit(this, p_pageContext, p_weblisketSession) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            l_contentType = JR.call(AcceptableResponseGenerator.jm_getInstance(), :jm_get, [JR.call(p_pageContext, :jm_getRequest, [])])
            JR.rput(this, :document, DomDocumentHelper.jm_create())
            l_contentTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [l_contentType])
            l_languageTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [TransformHttpRequestDocument.jstatic_language()])
            l_localTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [TransformHttpRequestDocument.jstatic_local()])
            JR.rput(this, :baseNode, l_localTypeNode)
            JR.call(l_languageTypeNode, :jm_appendChild, [l_localTypeNode])
            JR.call(l_contentTypeNode, :jm_appendChild, [l_languageTypeNode])
            JR.call(JR.get(this, :document), :jm_appendChild, [l_contentTypeNode])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_log, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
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
      JObject.jinit(this)
      jinitfields(this)
        try do
            l_contentType = JR.call(p_searchRequest, :jm_getContentType, [])
            JR.rput(this, :document, DomDocumentHelper.jm_create())
            l_contentTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [l_contentType])
            l_languageTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [TransformHttpRequestDocument.jstatic_language()])
            l_localTypeNode = JR.call(JR.get(this, :document), :jm_createElement, [TransformHttpRequestDocument.jstatic_local()])
            JR.rput(this, :baseNode, l_localTypeNode)
            JR.call(l_languageTypeNode, :jm_appendChild, [l_localTypeNode])
            JR.call(l_contentTypeNode, :jm_appendChild, [l_languageTypeNode])
            JR.call(JR.get(this, :document), :jm_appendChild, [l_contentTypeNode])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getBaseNode(this) do
    _ = this
    JR.get(this, :baseNode)
  end


  def jm_getDoc(this) do
    _ = this
    JR.get(this, :document)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if (JR.get(this, :baseNode) != nil) do
            JR.call(l_stringBuffer, :jm_append, ["BaseNode: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :baseNode), :jm_getNodeName, [])])
        else
            JR.call(l_stringBuffer, :jm_append, ["Log-Error: BaseNode is Null"])
        end
        JR.call(l_stringBuffer, :jm_append, ["\nDocument: "])
        JR.call(l_stringBuffer, :jm_append, [XmlDocumentHelper.jm_toString(JR.get(this, :document))])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


