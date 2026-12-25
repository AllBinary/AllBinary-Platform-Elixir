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
# package views.admin.payment.gateway

defmodule PaymentGatewayViewAbstract do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoHttpComposite
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: HttpServletRequest
  def jparam_type(:jm_setPaymentGatewayPrimaryKey), do: PaymentGatewayPrimaryKey
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paymentGatewayPrimaryKey, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TransformInfoHttpComposite.jinit(this, p_transformInfoInterface)
        PaymentGatewayViewAbstract.jinitfields(this)
        JR.call(this, :jm_getFormData, [JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, [])])
    end)
  end


  def jm_getFormData(this, p_request) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeName = JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, [])
        l_gatewayName = JR.call(p_request, :jm_getParameter, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])])
        JR.call(this, :jm_setPaymentGatewayPrimaryKey, [PaymentGatewayPrimaryKey.jnew(l_storeName, l_gatewayName)])
    end)
  end


  def jm_getPaymentGatewayPrimaryKey(this) do
    _ = this
    JR.get(this, :paymentGatewayPrimaryKey)
  end


  def jm_setPaymentGatewayPrimaryKey(this, p_paymentGatewayPrimaryKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paymentGatewayPrimaryKey, p_paymentGatewayPrimaryKey)
    end)
  end
end


