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
# package admin.tags

defmodule ShippingAddressTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TableTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setValue), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :value, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
      TableTag.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setTagHelperFactory, [ShippingAddressHelperFactory.jnew()])
        JR.call(this, :jm_setTagRequestHelperFactory, [ShippingAddressHelperFactory.jnew()])
    end)
  end


  def jm_setValue(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :value, p_value)
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(TableTag, :jm_setValue, [this, a1])


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(ShippingAddressHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["set", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set Shipping Address"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "set()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setToBillingAddress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(ShippingAddressHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["setToBillingAddress", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed Setting Shipping address to Billing Address"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setShippingAddressToBillingAddress()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(this, :jm_isEnabled, []) do
                if (JR.call(this, :jm_getCommand, []) != nil) do
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [ShippingAddressData.jstatic_SELECT()]) == 0) do
                        __MODULE__.jm_set(this)
                        throw({:jreturn, JR.get(this, :EVAL_BODY_INCLUDE)})
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [ShippingAddressData.jstatic_SETTOBILLINGADDRESS()]) == 0) do
                        __MODULE__.jm_setToBillingAddress(this)
                    else
                        throw({:jreturn, JR.scall(TableTag, :jm_doStartTag, [this])})
                    end
                    end
                end
            end
            throw({:jreturn, TableTag.jstatic_SKIP_BODY()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, TableTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, TableTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


