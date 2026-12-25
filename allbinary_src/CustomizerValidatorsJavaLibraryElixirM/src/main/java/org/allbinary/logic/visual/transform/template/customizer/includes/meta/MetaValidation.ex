#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# III
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

defmodule MetaValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :label, nil)
    JR.put(this, :name, nil)
    JR.put(this, :httpEquiv, nil)
    JR.put(this, :content, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_htmlMetaAttributeData, p_label, p_attributeValue, p_contentValue) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_attributeValue) or is_nil(p_attributeValue)) and (is_binary(p_contentValue) or is_nil(p_contentValue)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_htmlMetaAttributeData, p_label, p_attributeValue, p_contentValue)
    this
  end

  def jinit(this, p_htmlMetaAttributeData, p_label, p_attributeValue, p_contentValue) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_attributeValue) or is_nil(p_attributeValue)) and (is_binary(p_contentValue) or is_nil(p_contentValue)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :label, p_label)
        if JR.call(p_htmlMetaAttributeData, :jm_equals, [JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :HTTP_EQUIV)]) do
            JR.rput(this, :httpEquiv, p_attributeValue)
        else
            if JR.call(p_htmlMetaAttributeData, :jm_equals, [JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME)]) do
            JR.rput(this, :name, p_attributeValue)
        end
        end
        JR.rput(this, :content, p_contentValue)
    end)
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_valid = true
            throw({:jreturn, l_valid})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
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
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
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


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_htmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory.jm_getInstance()
        JR.call(l_hashMap, :jm_put, [JR.call(JR.get(HtmlMetaData.jm_getInstance(), :LABEL), :jm_toString, []), JR.get(this, :label)])
        JR.call(l_hashMap, :jm_put, [JR.call(JR.get(l_htmlMetaAttributeDataFactory, :NAME), :jm_toString, []), JR.get(this, :name)])
        JR.call(l_hashMap, :jm_put, [JR.call(JR.get(l_htmlMetaAttributeDataFactory, :HTTP_EQUIV), :jm_toString, []), JR.get(this, :httpEquiv)])
        JR.call(l_hashMap, :jm_put, [JR.call(JR.get(l_htmlMetaAttributeDataFactory, :CONTENT), :jm_toString, []), JR.get(this, :content)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.call(JR.get(HtmlMetaData.jm_getInstance(), :NAME), :jm_toString, []), JR.call(this, :jm_toHashMap, []))
        throw({:jreturn, l_node})
    end)
  end
end


