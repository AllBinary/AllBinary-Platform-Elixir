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
# package org.allbinary.business.user.commerce.inventory.item

defmodule BasicItemView do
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
    JR.put(this, :basicItemData, nil)
    JR.put(this, :itemInterface, nil)
    JR.put(this, :vector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
    nil
  end


  def jnew(p_itemInterface, p_vector) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_itemInterface, p_vector)
    this
  end

  def jinit(this, p_itemInterface, p_vector) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :itemInterface, p_itemInterface)
        JR.rput(this, :vector, p_vector)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "toXmlNode"])
        end
        l_hashMap = JR.call(JR.get(this, :itemInterface), :jm_toHashMap, [])
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :IMAGE), l_EMPTY_STRING])
        l_stringUtil = StringUtil.jm_getInstance()
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_node = JR.call(p_document, :jm_createElement, [JR.get(JR.get(this, :basicItemData), :ITEM)])
        l_nameArray = JR.call(l_keySet, :jm_toArray, [])
        l_size2 = JR.alength(l_nameArray)
        (jloop_n72097 = fn jloop_n72097, l_index ->
          if (l_index < l_size2) do
            l_name = JR.aget(l_nameArray, l_index)
            JR.lset(f, :value, JR.call(l_hashMap, :jm_get, [l_name]))
            JR.lset(f, :value, JR.call(l_stringUtil, :jm_getNonNull, [JR.lget(f, :value)]))
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            jloop_n72097.(jloop_n72097, JR.int32(l_index + 1))
          end
        end
        jloop_n72097.(jloop_n72097, 0))
        l_totalNode = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(JR.get(this, :basicItemData), :TOTAL), JR.call(JR.call(JR.get(this, :itemInterface), :jm_getTotal, []), :jm_toString, []))
        JR.call(l_node, :jm_appendChild, [l_totalNode])
        l_size = JR.call(JR.get(this, :vector), :jm_size, [])
        (jloop_n72586 = fn jloop_n72586, l_index ->
          if (l_index < l_size) do
            l_domNodeInterface = JR.call(JR.get(this, :vector), :jm_get, [l_index])
            l_customNode = JR.call(l_domNodeInterface, :jm_toXmlNode, [p_document])
            JR.call(l_node, :jm_appendChild, [l_customNode])
            jloop_n72586.(jloop_n72586, JR.int32(l_index + 1))
          end
        end
        jloop_n72586.(jloop_n72586, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_toXmlDoc(this) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    nil
  end
end


