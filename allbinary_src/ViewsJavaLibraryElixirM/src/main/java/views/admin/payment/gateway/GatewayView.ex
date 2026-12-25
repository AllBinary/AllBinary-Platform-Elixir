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

defmodule GatewayView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PaymentGatewayViewAbstract
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: HttpServletRequest
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        PaymentGatewayViewAbstract.jinit(this, p_transformInfoInterface)
        GatewayView.jinitfields(this)
    end)
  end


  def jm_getFormData(this, p_request) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(PaymentGatewayViewAbstract, :jm_getFormData, [this, p_request])
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.call(JR.call(this, :jm_getPaymentGatewayPrimaryKey, []), :jm_getName, [])]) do
            JR.call(JR.call(this, :jm_getPaymentGatewayPrimaryKey, []), :jm_setName, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getPaymentMethod, [])])
        end
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_paymentGatewayInterface = JR.call(PaymentGatewayEntityFactory.jm_getInstance(), :jm_getPaymentGatewayInterface, [JR.call(JR.call(this, :jm_getPaymentGatewayPrimaryKey, []), :jm_getStoreName, []), JR.call(BasicPaymentTypeUtil.jm_getInstance(), :jm_get, [JR.call(JR.call(this, :jm_getPaymentGatewayPrimaryKey, []), :jm_getName, [])])])
            throw({:jreturn, JR.call(PaymentGatewayComponent.jnew(JR.call(this, :jm_getTransformInfoInterface, []), l_paymentGatewayInterface), :jm_view, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "edit()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


