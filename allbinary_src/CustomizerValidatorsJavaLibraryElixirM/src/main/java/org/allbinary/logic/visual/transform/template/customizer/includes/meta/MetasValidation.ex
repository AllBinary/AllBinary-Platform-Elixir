#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# II
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

defmodule MetasValidation do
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
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :metaValidationVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeName)
    this
  end

  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(p_storeName))
        JR.rput(this, :metaValidationVector, BasicArrayListD.jnew())
        l_contentValue = JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])) <> " E-Commerce Site"
        l_keywordsMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Keywords", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :KEYWORDS), l_contentValue)
        l_abstractMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Abstract", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :ABSTRACT), l_contentValue)
        l_descriptionMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Description", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :DESCRIPTION), l_contentValue)
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_keywordsMetaValidation])
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_abstractMetaValidation])
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_descriptionMetaValidation])
    end)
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
  def jctors_1(), do: [{:jctor_N73174, [String]}, {:jctor_N73762, [Document]}]


  def jctor_N73174(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(p_storeName))
        JR.rput(this, :metaValidationVector, BasicArrayListD.jnew())
        l_contentValue = JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])) <> " E-Commerce Site"
        l_keywordsMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Keywords", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :KEYWORDS), l_contentValue)
        l_abstractMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Abstract", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :ABSTRACT), l_contentValue)
        l_descriptionMetaValidation = MetaValidation.jnew(JR.get(HtmlMetaAttributeDataFactory.jm_getInstance(), :NAME), "Description", JR.get(HtmlMetaAttributeValuesData.jm_getInstance(), :DESCRIPTION), l_contentValue)
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_keywordsMetaValidation])
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_abstractMetaValidation])
        JR.call(JR.get(this, :metaValidationVector), :jm_add, [l_descriptionMetaValidation])
    end)
  end

  def jctor_N73762(this, p_document) do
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


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [JR.get(HtmlMetasData.jm_getInstance(), :NAME)])
        l_metaArray = JR.call(JR.get(this, :metaValidationVector), :jm_toArrayType, [JR.anew(JR.call(JR.get(this, :metaValidationVector), :jm_size, []), nil)])
        l_size = JR.alength(l_metaArray)
        (jloop_n74709 = fn jloop_n74709, l_i ->
          if (l_i < l_size) do
            l_metaValidation = JR.aget(l_metaArray, l_i)
            JR.call(l_node, :jm_appendChild, [JR.call(l_metaValidation, :jm_toXmlNode, [p_document])])
            jloop_n74709.(jloop_n74709, JR.int32(l_i + 1))
          end
        end
        jloop_n74709.(jloop_n74709, 0))
        throw({:jreturn, l_node})
    end)
  end
end


