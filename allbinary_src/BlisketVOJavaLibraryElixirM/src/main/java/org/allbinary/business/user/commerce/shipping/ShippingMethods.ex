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
# package org.allbinary.business.user.commerce.shipping

defmodule ShippingMethods do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ShippingMethodsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getShippingInterface), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :shippingVector, nil)
    JR.put(this, :defaultShippingMethodInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
    nil
  end


  def jnew(p_abeClientInformation, p_storeFrontInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_storeFrontInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_storeFrontInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :defaultShippingMethodInterface, JR.call(ShippingMethodsFactory.jnew(p_abeClientInformation, p_storeFrontInterface), :jm_getDefaultInstance, []))
        JR.rput(this, :shippingVector, JR.call(ShippingMethodsFactory.jnew(p_abeClientInformation, p_storeFrontInterface), :jm_getInstance, []))
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :shippingVector)
  end


  def jm_getShippingInterface(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :shipping, nil)
        l_size = JR.call(JR.get(this, :shippingVector), :jm_size, [])
        (jloop_n70595 = fn jloop_n70595, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :shipping, JR.call(JR.get(this, :shippingVector), :jm_get, [l_index]))
            if (JR.call(p_name, :jm_compareTo, [JR.call(JR.lget(f, :shipping), :jm_getName, [])]) == 0) do
                throw({:jreturn, JR.lget(f, :shipping)})
            end
            jloop_n70595.(jloop_n70595, JR.int32(l_index + 1))
          end
        end
        jloop_n70595.(jloop_n70595, 0))
        l_error = "Error Finding Shipping: " <> JR.str(p_name)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SHIPPINGERROR)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getShippingInterface(String name)"])
        end
        throw({:jexception, JR.exception("Exception", l_error)})
    end)
  end


  def jm_getDefault(this) do
    _ = this
    JR.get(this, :defaultShippingMethodInterface)
  end
end


