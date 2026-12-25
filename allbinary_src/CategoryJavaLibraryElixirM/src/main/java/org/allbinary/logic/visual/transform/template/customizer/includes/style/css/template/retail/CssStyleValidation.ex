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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

defmodule CssStyleValidation do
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
    JR.put(this, :cssStyleElementVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :cssStyleElementVector, BasicArrayListD.jnew())
    end)
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    cond do
      JR.instance_of(p_document, Document) -> jctor_N71828(this, p_document)
      true -> jctor_N71936(this, p_document)
    end
  end
  def jctors_1(), do: [{:jctor_N71828, [Document]}, {:jctor_N71936, [J.HashMap]}]


  def jctor_N71828(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :cssStyleElementVector, JR.call(StylesValidationFactory.jm_getInstance(), :jm_getInstance, [p_document]))
    end)
  end

  def jctor_N71936(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :cssStyleElementVector, StylesValidationFactory.jm_getInstance(p_hashMap))
    end)
  end



  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :isValid, true)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            l_size = JR.call(JR.get(this, :cssStyleElementVector), :jm_size, [])
            (jloop_n72266 = fn jloop_n72266, l_i ->
              if (l_i < l_size) do
                l_styleValidationInterface = JR.call(JR.get(this, :cssStyleElementVector), :jm_get, [l_i])
                if !JR.call(JR.call(l_styleValidationInterface, :jm_isValid, []), :jm_booleanValue, []) do
                    JR.lset(f, :isValid, false)
                end
                jloop_n72266.(jloop_n72266, JR.int32(l_i + 1))
              end
            end
            jloop_n72266.(jloop_n72266, 0))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["End: " <> JR.str(JR.lget(f, :isValid)), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, JR.lget(f, :isValid)})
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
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
        l_node = JR.call(p_document, :jm_createElement, [JR.get(StylesData.jm_getInstance(), :NAME)])
        l_styleNode = JR.call(p_document, :jm_createElement, [JR.get(StyleData.jm_getInstance(), :NAME)])
        JR.call(l_node, :jm_appendChild, [l_styleNode])
        l_size = JR.call(JR.get(this, :cssStyleElementVector), :jm_size, [])
        (jloop_n73380 = fn jloop_n73380, l_i ->
          if (l_i < l_size) do
            l_styleDomNodeInterface = JR.call(JR.get(this, :cssStyleElementVector), :jm_get, [l_i])
            JR.call(l_styleNode, :jm_appendChild, [JR.call(l_styleDomNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n73380.(jloop_n73380, JR.int32(l_i + 1))
          end
        end
        jloop_n73380.(jloop_n73380, 0))
        throw({:jreturn, l_node})
    end)
  end
end


