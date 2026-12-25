#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 leIIgal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title

defmodule TitleBodyValidation do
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
    JR.put(this, :body, nil)
    JR.put(this, :titleValidation, nil)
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
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        l_stringUtil = StringUtil.jm_getInstance()
        JR.rput(this, :body, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.rput(this, :titleValidation, TitleNotRequiredValidation.jnew())
    end)
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    cond do
      JR.instance_of(p_document, Document) -> jctor_N71769(this, p_document)
      true -> jctor_N72538(this, p_document)
    end
  end
  def jctors_1(), do: [{:jctor_N71769, [Document]}, {:jctor_N72538, [J.HashMap]}]


  def jctor_N71769(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, "Constructor(document)"])
        end
        l_nodeList = JR.call(p_document, :jm_getElementsByTagName, [JR.get(BodyData.jm_getInstance(), :NAME)])
        (jloop_n71961 = fn jloop_n71961, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_aBodyNode = JR.call(l_nodeList, :jm_item, [l_index])
            l_aBodyValueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(l_aBodyNode, :jm_getChildNodes, []))
            JR.rput(this, :body, DomNodeHelper.jm_getTextNodeValue(l_aBodyValueNode))
            l_titleNode = DomSearchHelper.jm_getNode(JR.get(TitleData.jm_getInstance(), :NAME), JR.call(l_aBodyNode, :jm_getChildNodes, []))
            JR.rput(this, :titleValidation, TitleNotRequiredValidation.jnew(l_titleNode))
            if (l_index > 1) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["To Many Body Nodes", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                end
            end
            jloop_n71961.(jloop_n71961, JR.int32(l_index + 1))
          end
        end
        jloop_n71961.(jloop_n71961, 0))
    end)
  end

  def jctor_N72538(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "Constructor(hashmap)"])
        end
        JR.call(this, :jm_getFormData, [p_hashMap])
    end)
  end



  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :body, JR.call(p_hashMap, :jm_get, [JR.get(BodyData.jm_getInstance(), :NAME)]))
        JR.rput(this, :titleValidation, TitleNotRequiredValidation.jnew(p_hashMap))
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
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TitleBodyValidation", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidNotRequired, [JR.get(this, :body), JR.get(BodyData.jm_getInstance(), :MIN), AbSqlData.jstatic_MAXBLOB()]) do
                JR.lset(f, :isValid, false)
            end
            if !JR.call(JR.call(JR.get(this, :titleValidation), :jm_isValid, []), :jm_booleanValue, []) do
                JR.lset(f, :isValid, false)
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TitleBodyValidation: " <> JR.str(JR.lget(f, :isValid)), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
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
            (
                JR.call(l_stringBuffer, :jm_append, ["Error: Data submitted is < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(BodyData.jm_getInstance(), :MIN)])
                JR.call(l_stringBuffer, :jm_append, [" or > "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXBLOB()])
            )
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
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Title Body: " <> JR.str(JR.get(this, :body)), this, "toXmlNode(document)"])
        end
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(BodyData.jm_getInstance(), :NAME), JR.get(this, :body))
        JR.call(l_node, :jm_appendChild, [JR.call(JR.get(this, :titleValidation), :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


