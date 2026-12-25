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
# package views.generic.order

defmodule ValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OrderView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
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
        OrderView.jinit(this, p_transformInfoInterface)
        ValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_valid = true
            if (JR.call(JR.get(this, :order), :jm_isIdValid, []) == false) do
                throw({:jreturn, false})
            else
                JR.rput(this, :orderHistory, OrderHistoryFactory.jm_getInstance(JR.call(JR.get(this, :order), :jm_getId, [])))
                if ((JR.get(this, :orderHistory) == nil) || (JR.call(JR.get(this, :orderHistory), :jm_isValid, []) == false)) do
                    throw({:jreturn, false})
                end
                l_orderItems = OrderItemsEntity.jnew()
                JR.rput(this, :basketReview, JR.call(l_orderItems, :jm_getBasketReview, [JR.call(JR.get(this, :order), :jm_getId, [])]))
                if ((JR.get(this, :basketReview) == nil) || (JR.call(JR.get(this, :basketReview), :jm_isValid, []) == false)) do
                    throw({:jreturn, false})
                end
            end
            throw({:jreturn, l_valid})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            if (JR.call(JR.get(this, :order), :jm_isIdValid, []) == false) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :order), :jm_getIdValidationInfo, [])])
            else
                JR.rput(this, :orderHistory, OrderHistoryFactory.jm_getInstance(JR.call(JR.get(this, :order), :jm_getId, [])))
                if ((JR.get(this, :orderHistory) == nil) || (JR.call(JR.get(this, :orderHistory), :jm_isValid, []) == false)) do
                    JR.call(l_stringBuffer, :jm_append, ["Order History data error for: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :order), :jm_getId, [])])
                    JR.call(l_stringBuffer, :jm_append, ["<br />"])
                end
                l_orderItems = OrderItemsEntity.jnew()
                JR.rput(this, :basketReview, JR.call(l_orderItems, :jm_getBasketReview, [JR.call(JR.get(this, :order), :jm_getId, [])]))
                if (JR.get(this, :basketReview) == nil) do
                    JR.call(l_stringBuffer, :jm_append, ["Order Items data error - does not exist for: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :order), :jm_getId, [])])
                    JR.call(l_stringBuffer, :jm_append, ["<br />"])
                else
                    if (JR.call(JR.get(this, :basketReview), :jm_isValid, []) == false) do
                    JR.call(l_stringBuffer, :jm_append, ["Order Items data error - not valid for: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :order), :jm_getId, [])])
                    JR.call(l_stringBuffer, :jm_append, ["<br />"])
                end
                end
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(OrderView, :jm_getTransformInfoInterface, [this])
  end
end


