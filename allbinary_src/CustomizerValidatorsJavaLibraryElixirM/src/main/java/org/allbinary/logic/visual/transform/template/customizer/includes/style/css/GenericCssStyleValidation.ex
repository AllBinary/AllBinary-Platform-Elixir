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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css

defmodule GenericCssStyleValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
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
        nil
    end)
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    cond do
      JR.instance_of(p_document, Document) -> jctor_N70739(this, p_document)
      true -> jctor_N70862(this, p_document)
    end
  end
  def jctors_1(), do: [{:jctor_N70739, [Document]}, {:jctor_N70862, [J.HashMap]}]


  def jctor_N70739(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        l_nodeList = JR.call(p_document, :jm_getElementsByTagName, [JR.get(StylesData.jm_getInstance(), :NAME)])
    end)
  end

  def jctor_N70862(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_getFormData, [p_hashMap])
    end)
  end



  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_isValid = true
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["End: " <> JR.str(l_isValid), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, l_isValid})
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
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(BodyData.jm_getInstance(), :NAME), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        throw({:jreturn, l_node})
    end)
  end
end


