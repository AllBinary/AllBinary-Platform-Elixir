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
# package org.allbinary.business.user.commerce.inventory.order

defmodule Order do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [OrderInterface, J.Serializable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setShippingMethod), do: String
  def jparam_type(:jm_setPaymentMethod), do: String
  def jparam_type(:jm_setSpecial), do: String
  def jparam_type(:jm_setId), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setUserComments), do: String
  def jparam_type(:jm_setUserCancelComments), do: String
  def jparam_type(:jm_setStoreComments), do: String
  def jparam_type(:jm_setStoreCancelComments), do: String
  def jparam_type(:jm_reviewOrder), do: String
  def jparam_type(:jm_viewOrder), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basket, nil)
    JR.put(this, :paymentMethod, nil)
    JR.put(this, :shippingType, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :special, nil)
    JR.put(this, :id, nil)
    JR.put(this, :userComment, nil)
    JR.put(this, :userCancelComment, nil)
    JR.put(this, :storeComment, nil)
    JR.put(this, :storeCancelComment, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_basket) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basket)
    this
  end

  def jinit(this, p_basket) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basket, p_basket)
        JR.rput(this, :id, nil)
        JR.rput(this, :shippingType, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    end)
  end


  def jnew(p_storeName, p_basket, p_id, p_shippingType, p_special, p_paymentMethod) when (is_binary(p_storeName) or is_nil(p_storeName)) and (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_shippingType) or is_nil(p_shippingType)) and (is_binary(p_special) or is_nil(p_special)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeName, p_basket, p_id, p_shippingType, p_special, p_paymentMethod)
    this
  end

  def jinit(this, p_storeName, p_basket, p_id, p_shippingType, p_special, p_paymentMethod) when (is_binary(p_storeName) or is_nil(p_storeName)) and (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_shippingType) or is_nil(p_shippingType)) and (is_binary(p_special) or is_nil(p_special)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeName, p_storeName)
        JR.rput(this, :basket, p_basket)
        JR.rput(this, :id, p_id)
        JR.rput(this, :shippingType, p_shippingType)
        JR.rput(this, :special, p_special)
        JR.rput(this, :paymentMethod, p_paymentMethod)
    end)
  end


  def jm_isIdValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((JR.call(this, :jm_getId, []) == nil) || (JR.call(JR.call(this, :jm_getId, []), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) == 0)) || (JR.string_length(JR.call(this, :jm_getId, [])) > OrderHistoryData.jstatic_MAXIDLEN())) || !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.call(this, :jm_getId, [])])) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValid(this) do
    _ = this
    true
  end


  def jm_getIdValidationInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        if ((((JR.call(this, :jm_getId, []) == nil) || (JR.call(JR.call(this, :jm_getId, []), :jm_compareTo, [l_EMPTY_STRING]) == 0)) || (JR.string_length(JR.call(this, :jm_getId, [])) > OrderHistoryData.jstatic_MAXIDLEN())) || !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.call(this, :jm_getId, [])])) do
            throw({:jreturn, "Please enter a valid order Id < " <> JR.str(OrderHistoryData.jstatic_MAXIDLEN()) <> " digits in length.<br>"})
        end
        throw({:jreturn, l_EMPTY_STRING})
    end)
  end


  def jm_setShippingMethod(this, p_shippingType) when (is_binary(p_shippingType) or is_nil(p_shippingType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingType, p_shippingType)
    end)
  end


  def jm_setPaymentMethod(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paymentMethod, p_value)
    end)
  end


  def jm_setSpecial(this, p_special) when (is_binary(p_special) or is_nil(p_special)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special, p_special)
    end)
  end


  def jm_setId(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, p_value)
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
    end)
  end


  def jm_setUserComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userComment, p_value)
    end)
  end


  def jm_setUserCancelComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userCancelComment, p_value)
    end)
  end


  def jm_setStoreComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeComment, p_value)
    end)
  end


  def jm_setStoreCancelComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeCancelComment, p_value)
    end)
  end


  def jm_getBasket(this) do
    _ = this
    JR.get(this, :basket)
  end


  def jm_getShippingMethod(this) do
    _ = this
    JR.get(this, :shippingType)
  end


  def jm_getPaymentMethod(this) do
    _ = this
    JR.get(this, :paymentMethod)
  end


  def jm_getSpecial(this) do
    _ = this
    JR.get(this, :special)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_getUserComments(this) do
    _ = this
    JR.get(this, :userComment)
  end


  def jm_getUserCancelComments(this) do
    _ = this
    JR.get(this, :userCancelComment)
  end


  def jm_getStoreComments(this) do
    _ = this
    JR.get(this, :storeComment)
  end


  def jm_getStoreCancelComments(this) do
    _ = this
    JR.get(this, :storeCancelComment)
  end


  def jm_reviewOrder(this, p_paymentMethod) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Create your own Order.reviewOrder"})
    end)
  end


  def jm_viewOrder(this, p_paymentMethod) when (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Create your own Order.viewOrder"})
    end)
  end


  def jm_emailOrder(this, p_userName, p_paymentMethod, p_storeFrontInterface) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Create your own Order.emailOrder"})
    end)
  end


  def jm_toHashMapOrder(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_METHOD(), JR.get(this, :paymentMethod)])
        JR.call(l_hashMap, :jm_put, [ShippingMethodData.jstatic_NAME(), JR.get(this, :shippingType)])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :SPECIAL), JR.get(this, :special)])
        JR.call(l_hashMap, :jm_put, [OrderData.jstatic_ID(), JR.get(this, :id)])
        JR.call(l_hashMap, :jm_put, [OrderData.jstatic_CUSTOMERCOMMENT(), JR.get(this, :userComment)])
        JR.call(l_hashMap, :jm_put, [OrderData.jstatic_CUSTOMERCANCELCOMMENT(), JR.get(this, :userCancelComment)])
        JR.call(l_hashMap, :jm_put, [OrderData.jstatic_STORECOMMENT(), JR.get(this, :storeComment)])
        JR.call(l_hashMap, :jm_put, [OrderData.jstatic_STORECANCELCOMMENT(), JR.get(this, :storeCancelComment)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_hashMap = JR.call(this, :jm_toHashMapOrder, [])
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_keyArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        l_node = JR.call(p_document, :jm_createElement, [OrderData.jstatic_ORDER()])
        (jloop_n75177 = fn jloop_n75177, l_i ->
          if (l_i < l_size) do
            l_name = JR.aget(l_keyArray, l_i)
            JR.lset(f, :value, JR.call(l_hashMap, :jm_get, [l_name]))
            JR.lset(f, :value, JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.lget(f, :value)]))
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            jloop_n75177.(jloop_n75177, JR.int32(l_i + 1))
          end
        end
        jloop_n75177.(jloop_n75177, 0))
        throw({:jreturn, l_node})
    end)
  end
end


