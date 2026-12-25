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
# package org.allbinary.logic.visual.dhtml.style

defmodule StylesValidationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StylesValidationFactory.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StylesValidationFactory.jstatic_instance()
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
        nil
    end)
  end


  def jm_getInstance(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_nodeList = JR.call(p_document, :jm_getElementsByTagName, [JR.get(StylesData.jm_getInstance(), :NAME)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Style Present: " <> JR.str(XmlDocumentHelper.jm_toString(p_document)), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Styles Present: " <> JR.str(JR.call(l_nodeList, :jm_getLength, [])), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        (jloop_n71260 = fn jloop_n71260, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_stylesNode = JR.call(l_nodeList, :jm_item, [l_index])
            l_styleNodeList = DomSearchHelper.jm_getAllNodes(JR.get(StyleData.jm_getInstance(), :NAME), JR.call(l_stylesNode, :jm_getChildNodes, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Style Nodes Present: " <> JR.str(JR.call(l_styleNodeList, :jm_size, [])), this, JR.get(l_commonStrings, :GET_INSTANCE)])
            end
            (jloop_n71544 = fn jloop_n71544, l_styleNodesIndex ->
              if (l_styleNodesIndex < JR.call(l_styleNodeList, :jm_size, [])) do
                l_styleNode = JR.call(l_styleNodeList, :jm_get, [l_styleNodesIndex])
                l_cssElementStyleNodeList = DomSearchHelper.jm_getAllNodes(JR.get(CssElementData.jm_getInstance(), :NAME), JR.call(l_styleNode, :jm_getChildNodes, []))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Element Nodes Present: " <> JR.str(JR.call(l_cssElementStyleNodeList, :jm_size, [])), this, JR.get(l_commonStrings, :GET_INSTANCE)])
                end
                throw({:jreturn, CssElementsValidationFactory.jm_getInstance(l_cssElementStyleNodeList)})
                jloop_n71544.(jloop_n71544, JR.int32(l_styleNodesIndex + 1))
              end
            end
            jloop_n71544.(jloop_n71544, 0))
            jloop_n71260.(jloop_n71260, JR.int32(l_index + 1))
          end
        end
        jloop_n71260.(jloop_n71260, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Style Present", this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        throw({:jreturn, BasicArrayListD.jnew()})
    end)
  end


  def jm_getInstance(p_hashMap) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_stylesDocument = JR.call(p_hashMap, :jm_get, [NameSpaceRequestParamData.jstatic_DOCUMENT()])
        throw({:jreturn, JR.call(StylesValidationFactory.jm_getInstance(), :jm_getInstance, [l_stylesDocument])})
    end)
  end
end


