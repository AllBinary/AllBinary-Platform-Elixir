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
# package org.allbinary.business.user.commerce.money.payment.types

defmodule PaymentType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicPaymentType, nil)
    JR.put(this, :paymentTransactionInterfaceFactoryInterface, nil)
    JR.put(this, :paymentProcessorInterfaceFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_basicPaymentType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicPaymentType)
    this
  end

  def jinit(this, p_basicPaymentType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicPaymentType, p_basicPaymentType)
        JR.rput(this, :paymentTransactionInterfaceFactoryInterface, nil)
        JR.rput(this, :paymentProcessorInterfaceFactoryInterface, nil)
        JR.call(PaymentTypeUtil.jm_getInstance(), :jm_add, [this])
    end)
  end


  def jnew(p_basicPaymentType, p_paymentTransactionInterfaceFactoryInterface, p_paymentProcessorInterfaceFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicPaymentType, p_paymentTransactionInterfaceFactoryInterface, p_paymentProcessorInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_basicPaymentType, p_paymentTransactionInterfaceFactoryInterface, p_paymentProcessorInterfaceFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicPaymentType, p_basicPaymentType)
        JR.rput(this, :paymentTransactionInterfaceFactoryInterface, p_paymentTransactionInterfaceFactoryInterface)
        JR.rput(this, :paymentProcessorInterfaceFactoryInterface, p_paymentProcessorInterfaceFactoryInterface)
        JR.call(PaymentTypeUtil.jm_getInstance(), :jm_add, [this])
    end)
  end


  def jm_getPaymentTransactionInterfaceFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :paymentTransactionInterfaceFactoryInterface) == nil) do
            throw({:jexception, JR.exception("Exception", "PaymentTransactionInterfaceFactoryInterface is Null")})
        end
        throw({:jreturn, JR.get(this, :paymentTransactionInterfaceFactoryInterface)})
    end)
  end


  def jm_getPaymentProcessorInterfaceFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :paymentProcessorInterfaceFactoryInterface) == nil) do
            throw({:jexception, JR.exception("Exception", "PaymentProcessorInterfaceFactoryInterface is Null")})
        end
        throw({:jreturn, JR.get(this, :paymentProcessorInterfaceFactoryInterface)})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_addAllList, [JR.call(JR.call(this, :jm_getBasicPaymentType, []), :jm_toVector, [])])
        if (JR.get(this, :paymentTransactionInterfaceFactoryInterface) != nil) do
            JR.call(l_vector, :jm_add, [JR.class_name(JR.get(this, :paymentTransactionInterfaceFactoryInterface))])
        end
        if (JR.get(this, :paymentProcessorInterfaceFactoryInterface) != nil) do
            JR.call(l_vector, :jm_add, [JR.class_name(JR.get(this, :paymentProcessorInterfaceFactoryInterface))])
        end
        throw({:jreturn, l_vector})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_putAll, [JR.call(JR.call(this, :jm_getBasicPaymentType, []), :jm_toHashMap, [])])
        if (JR.get(this, :paymentTransactionInterfaceFactoryInterface) != nil) do
            JR.call(l_hashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE(), :jm_toString, []), JR.class_name(JR.get(this, :paymentTransactionInterfaceFactoryInterface))])
        end
        if (JR.get(this, :paymentProcessorInterfaceFactoryInterface) != nil) do
            JR.call(l_hashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE(), :jm_toString, []), JR.class_name(JR.get(this, :paymentProcessorInterfaceFactoryInterface))])
        end
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getBasicPaymentType(this) do
    _ = this
    JR.get(this, :basicPaymentType)
  end
end


