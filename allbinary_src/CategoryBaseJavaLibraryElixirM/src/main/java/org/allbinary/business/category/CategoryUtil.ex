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
# package org.allbinary.business.category

defmodule CategoryUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getPathLevel, 1), do: true
  def jstatic_method?(:jm_getNameFromNode, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_getPathLevel(p_categoryPath) do
    JR.method(fn ->
      _ = nil
        l_count = StringUtils.jm_countMatches(JR.call(p_categoryPath, :jm_toString, []), JR.get(AbPathData.jm_getInstance(), :SEPARATOR))
        throw({:jreturn, l_count})
    end)
  end


  def jm_getNameFromNode(p_node) do
    JR.method(fn ->
      _ = nil
        l_attributes = JR.call(p_node, :jm_getAttributes, [])
        l_attrNode = JR.call(l_attributes, :jm_getNamedItem, [JR.get(CategoryData.jm_getInstance(), :LABEL)])
        if (l_attrNode != nil) do
            throw({:jreturn, JR.call(l_attrNode, :jm_getValue, [])})
        else
            l_labelNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(CategoryData.jm_getInstance(), :LABEL), JR.call(p_node, :jm_getChildNodes, []))
            if (l_labelNode != nil) do
                throw({:jreturn, DomNodeHelper.jm_getTextNodeValue(l_labelNode)})
            end
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end
end


