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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ImageTypes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_valueOf, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :vector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :vector, BasicArrayListD.jnew())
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
        nil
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
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        (jloop_n69913 = fn jloop_n69913, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ImageActionScriptOutputData.jstatic_TYPE()]) == 0) do
                l_nextImageTypeString = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                JR.call(JR.call(this, :jm_getVector, []), :jm_add, [InputImageType.jm_getInstance(l_nextImageTypeString)])
            else
                throw({:jexception, JR.exception("Exception", "ImageTypes Unknown Node")})
            end
            jloop_n69913.(jloop_n69913, JR.int32(l_index + 1))
          end
        end
        jloop_n69913.(jloop_n69913, 0))
    end)
  end


  def jm_valueOf(p_anyType) do
    JR.method(fn ->
      _ = nil
        l_imageTypes = ImageTypes.jnew()
        (jloop_n70341 = fn jloop_n70341, l_index ->
          if (l_index < JR.alength(p_anyType)) do
            l_imageType = InputImageType.jm_getInstance(JR.aget(p_anyType, l_index))
            JR.call(JR.call(l_imageTypes, :jm_getVector, []), :jm_add, [l_imageType])
            jloop_n70341.(jloop_n70341, JR.int32(l_index + 1))
          end
        end
        jloop_n70341.(jloop_n70341, 0))
        throw({:jreturn, l_imageTypes})
    end)
  end


  def jm_getVector(this) do
    _ = this
    JR.get(this, :vector)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newNode = JR.call(p_document, :jm_createElement, [ImageActionScriptOutputData.jstatic_TYPES()])
        l_size = JR.call(JR.get(this, :vector), :jm_size, [])
        (jloop_n70778 = fn jloop_n70778, l_index ->
          if (l_index < l_size) do
            l_imageType = JR.call(JR.get(this, :vector), :jm_get, [l_index])
            JR.call(l_newNode, :jm_appendChild, [ModDomHelper.jm_createTextNode(p_document, ImageActionScriptOutputData.jstatic_TYPE(), JR.call(l_imageType, :jm_getName, []))])
            jloop_n70778.(jloop_n70778, JR.int32(l_index + 1))
          end
        end
        jloop_n70778.(jloop_n70778, 0))
        throw({:jreturn, l_newNode})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["ImageTypes: "])
        l_size = JR.call(JR.get(this, :vector), :jm_size, [])
        (jloop_n71198 = fn jloop_n71198, l_index ->
          if (l_index < l_size) do
            l_imageType = JR.call(JR.get(this, :vector), :jm_get, [l_index])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_imageType, :jm_getName, [])])
            if (l_index < JR.int32(l_size - 1)) do
                JR.call(l_stringBuffer, :jm_append, [", "])
            end
            jloop_n71198.(jloop_n71198, JR.int32(l_index + 1))
          end
        end
        jloop_n71198.(jloop_n71198, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


