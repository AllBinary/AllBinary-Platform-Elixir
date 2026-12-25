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
# package org.allbinary.business.user.commerce.money.payment.gateway

defmodule PaymentGatewayEncryptedMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paymentGatewayInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_paymentGatewayInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paymentGatewayInterface)
    this
  end

  def jinit(this, p_paymentGatewayInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :paymentGatewayInterface, p_paymentGatewayInterface)
    end)
  end


  def jm_toHashMap(this) do
    _ = this
    JR.call(JR.get(this, :paymentGatewayInterface), :jm_toHashMap, [true])
  end


  def jm_toVector(this) do
    _ = this
    JR.call(JR.get(this, :paymentGatewayInterface), :jm_toVector, [true])
  end


  def jm_getKey(this) do
    _ = this
    JR.call(JR.get(this, :paymentGatewayInterface), :jm_getKey, [])
  end
end


