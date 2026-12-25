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

defmodule ItemView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :itemInterface, nil)
    JR.put(this, :vector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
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
        l_hashMap = JR.call(JR.get(this, :itemInterface), :jm_toHashMap, [])
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_node = JR.call(p_document, :jm_createElement, [ItemData.jstatic_ITEM()])
        l_basicItemView = BasicItemView.jnew(JR.get(this, :itemInterface), JR.get(this, :vector))
        JR.call(l_node, :jm_appendChild, [JR.call(l_basicItemView, :jm_toXmlNode, [p_document])])
        l_stringUtil = StringUtil.jm_getInstance()
        l_nameArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_nameArray)
        (jloop_n70788 = fn jloop_n70788, l_index ->
          if (l_index < l_size) do
            l_name = JR.aget(l_nameArray, l_index)
            JR.lset(f, :value, JR.call(l_hashMap, :jm_get, [l_name]))
            JR.lset(f, :value, JR.call(l_stringUtil, :jm_getNonNull, [JR.lget(f, :value)]))
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            jloop_n70788.(jloop_n70788, JR.int32(l_index + 1))
          end
        end
        jloop_n70788.(jloop_n70788, 0))
        l_shippingAddressNode = JR.call(p_document, :jm_createElement, [StreetAddressData.jstatic_NAME()])
        JR.call(l_shippingAddressNode, :jm_appendChild, [JR.call(JR.call(JR.get(this, :itemInterface), :jm_getShippingAddress, []), :jm_toXmlNode, [p_document])])
        throw({:jreturn, l_node})
    end)
  end
end


