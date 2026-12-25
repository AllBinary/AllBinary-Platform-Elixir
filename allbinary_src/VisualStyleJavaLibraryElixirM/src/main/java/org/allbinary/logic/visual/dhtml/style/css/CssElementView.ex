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
# package org.allbinary.logic.visual.dhtml.style.css

defmodule CssElementView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :TITLE, nil)
    JR.put(this, :DESCRIPTION, nil)
    JR.put(this, :value, nil)
    JR.put(this, :title, nil)
    JR.put(this, :description, nil)
    JR.put(this, :cssElementVector, nil)
    JR.put(this, :cssPropertyVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :TITLE, "title")
        JR.rput(this, :DESCRIPTION, "description")
        
        
        
        
        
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
        JR.rput(this, :cssPropertyVector, BasicArrayListD.jnew())
        l_stringUtil = StringUtil.jm_getInstance()
        JR.rput(this, :title, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.rput(this, :description, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.rput(this, :value, JR.get(l_stringUtil, :EMPTY_STRING))
    end)
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            l_valueNode = DomSearchHelper.jm_getNode(DomData.jstatic_VALUE(), JR.call(p_node, :jm_getChildNodes, []))
            JR.rput(this, :value, DomNodeHelper.jm_getTextNodeValue(l_valueNode))
            l_titleValueNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(this, :TITLE), JR.call(p_node, :jm_getChildNodes, []))
            if (l_titleValueNode != nil) do
                JR.rput(this, :title, DomNodeHelper.jm_getTextNodeValue(l_titleValueNode))
            else
                l_stringUtil = StringUtil.jm_getInstance()
                JR.rput(this, :title, JR.get(l_stringUtil, :EMPTY_STRING))
            end
            l_descriptionValueNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(this, :DESCRIPTION), JR.call(p_node, :jm_getChildNodes, []))
            if (l_descriptionValueNode != nil) do
                JR.rput(this, :description, DomNodeHelper.jm_getTextNodeValue(l_descriptionValueNode))
            else
                JR.rput(this, :description, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Value: "]), :jm_append, [JR.get(this, :value)]), :jm_append, ["\nTitle: "]), :jm_append, [JR.get(this, :title)]), :jm_append, ["\nDescription: "]), :jm_append, [JR.get(this, :description)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            end
            l_cssElementStyleNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(CssElementData.jm_getInstance(), :NAME), JR.call(p_node, :jm_getChildNodes, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Child Css Elements: " <> JR.str(JR.call(l_cssElementStyleNodeVector, :jm_size, [])), this, "CssElementView()"])
            end
            JR.rput(this, :cssElementVector, CssElementsValidationFactory.jm_getInstance(l_cssElementStyleNodeVector))
            l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
            JR.rput(this, :cssPropertyVector, CssPropertiesValidationFactory.jm_getInstance(l_nodeList))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Value: "]), :jm_append, [JR.get(this, :value)]), :jm_append, ["\nTitle: "]), :jm_append, [JR.get(this, :title)]), :jm_append, ["\nDescription: "]), :jm_append, [JR.get(this, :description)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.exception("Exception", "CssElementView")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [DomData.jstatic_VALUE(), JR.get(this, :value)])
        JR.call(l_hashMap, :jm_put, [JR.get(this, :TITLE), JR.get(this, :title)])
        JR.call(l_hashMap, :jm_put, [JR.get(this, :DESCRIPTION), JR.get(this, :description)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["CssView HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toXmlNode"])
        end
        l_node = ModDomHelper.jm_createNodeWithValueNodes(p_document, JR.get(CssElementData.jm_getInstance(), :NAME), l_hashMap)
        l_size = JR.call(JR.get(this, :cssPropertyVector), :jm_size, [])
        (jloop_n74605 = fn jloop_n74605, l_index ->
          if (l_index < l_size) do
            l_cssPropertyDomNodeInterface = JR.call(JR.get(this, :cssPropertyVector), :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_cssPropertyDomNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n74605.(jloop_n74605, JR.int32(l_index + 1))
          end
        end
        jloop_n74605.(jloop_n74605, 0))
        l_size2 = JR.call(JR.get(this, :cssElementVector), :jm_size, [])
        (jloop_n74847 = fn jloop_n74847, l_index ->
          if (l_index < l_size2) do
            l_cssElementDomNodeInterface = JR.call(JR.get(this, :cssElementVector), :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_cssElementDomNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n74847.(jloop_n74847, JR.int32(l_index + 1))
          end
        end
        jloop_n74847.(jloop_n74847, 0))
        throw({:jreturn, l_node})
    end)
  end
end


