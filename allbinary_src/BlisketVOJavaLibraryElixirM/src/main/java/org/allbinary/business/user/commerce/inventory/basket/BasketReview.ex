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
# package org.allbinary.business.user.commerce.inventory.basket

defmodule BasketReview do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addItem), do: Item
  def jparam_type(:jm_removeItem), do: String
  def jparam_type(:jm_getNumberOf), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :items, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :items, BasicArrayListD.jnew())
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


  def jm_isValid(this) do
    _ = this
    true
  end


  def jm_addItem(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :items), :jm_add, [p_item])
    end)
  end


  def jm_getItems(this) do
    _ = this
    JR.get(this, :items)
  end


  def jm_removeItem(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n73412 = fn jloop_n73412, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            if (JR.call(JR.call(l_item, :jm_getId, []), :jm_compareTo, [p_id]) == 0) do
                JR.call(JR.get(this, :items), :jm_remove, [l_item])
            end
            jloop_n73412.(jloop_n73412, JR.int32(l_index + 1))
          end
        end
        jloop_n73412.(jloop_n73412, 0))
    end)
  end


  def jm_adjustItem(this, p_id, p_num) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_num) or is_nil(p_num)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n73783 = fn jloop_n73783, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            if (JR.call(JR.call(l_item, :jm_getId, []), :jm_compareTo, [p_id]) == 0) do
                JR.call(l_item, :jm_setNumber, [p_num])
            end
            jloop_n73783.(jloop_n73783, JR.int32(l_index + 1))
          end
        end
        jloop_n73783.(jloop_n73783, 0))
    end)
  end


  def jm_getTotalWeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :weightFloat, 0.0)
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n74195 = fn jloop_n74195, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            JR.lset(f, :weightFloat, JR.f32((JR.lget(f, :weightFloat) + JR.call(JR.call(l_item, :jm_getWeight, []), :jm_floatValue, []))))
            jloop_n74195.(jloop_n74195, JR.int32(l_index + 1))
          end
        end
        jloop_n74195.(jloop_n74195, 0))
        throw({:jreturn, JR.call(JR.lget(f, :weightFloat), :jm_toString, [])})
    end)
  end


  def jm_getNumberOfItems(this) do
    _ = this
    JR.call(JR.get(this, :items), :jm_size, [])
  end


  def jm_getIds(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_idSet = J.HashSet.jnew()
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n74660 = fn jloop_n74660, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            JR.call(l_idSet, :jm_add, [JR.call(l_item, :jm_getId, [])])
            jloop_n74660.(jloop_n74660, JR.int32(l_index + 1))
          end
        end
        jloop_n74660.(jloop_n74660, 0))
        throw({:jreturn, l_idSet})
    end)
  end


  def jm_getNumberOf(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n74990 = fn jloop_n74990, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            if (JR.call(JR.call(l_item, :jm_getId, []), :jm_compareTo, [p_id]) == 0) do
                throw({:jreturn, JR.call(l_item, :jm_getNumber, [])})
            end
            jloop_n74990.(jloop_n74990, JR.int32(l_index + 1))
          end
        end
        jloop_n74990.(jloop_n74990, 0))
        throw({:jreturn, 0})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [BasketData.jstatic_BASKET()])
        l_itemArray = JR.call(JR.get(this, :items), :jm_toArray, [])
        l_size = JR.alength(l_itemArray)
        (jloop_n75452 = fn jloop_n75452, l_index ->
          if (l_index < l_size) do
            l_item = JR.aget(l_itemArray, l_index)
            JR.call(l_node, :jm_appendChild, [JR.call(ItemView.jnew(l_item, BasicArrayListD.jnew()), :jm_toXmlNode, [p_document])])
            jloop_n75452.(jloop_n75452, JR.int32(l_index + 1))
          end
        end
        jloop_n75452.(jloop_n75452, 0))
        throw({:jreturn, l_node})
    end)
  end
end


