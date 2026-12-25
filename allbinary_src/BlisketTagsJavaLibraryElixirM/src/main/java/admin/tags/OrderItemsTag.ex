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

defmodule OrderItemsTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TableTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStatus), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :status, nil)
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
        JR.call(this, :jm_setTagHelperFactory, [OrderItemsHelperFactory.jnew()])
        JR.call(this, :jm_setTagRequestHelperFactory, [OrderItemsRequestHelperFactory.jnew()])
    end)
  end


  def jm_setStatus(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :status, p_value)
    end)
  end

  def jm_setStatus(this, a1), do: JR.scall(TableTag, :jm_setStatus, [this, a1])


  def jm_setOrderStatus(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(OrderItemsRequestHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            if (JR.get(this, :status) == nil) do
                JR.lset(f, :helperClass, JR.class_name(l_anyType))
                JR.lset(f, :method, JR.call(JR.lget(f, :helperClass), :jm_getMethod, ["setOrderStatus", nil]))
                JR.lset(f, :result, JR.call(JR.lget(f, :method), :jm_invoke, [l_anyType, nil]))
                throw({:jreturn, JR.lget(f, :result)})
            else
                JR.lset(f, :helperClass, JR.class_name(l_anyType))
                l_methodParams = JR.afrom([JR.class_name(JR.get(this, :status))])
                JR.lset(f, :method, JR.call(JR.lget(f, :helperClass), :jm_getMethod, ["setOrderStatus", l_methodParams]))
                l_methodArgs = JR.afrom([JR.get(this, :status)])
                JR.lset(f, :result, JR.call(JR.lget(f, :method), :jm_invoke, [l_anyType, l_methodArgs]))
                throw({:jreturn, JR.lget(f, :result)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set Order status to: " <> JR.str(JR.get(this, :status))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setOrderStatus()", JR.lget(f, :e)])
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
                    JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [OrderHistoryData.jstatic_STATUS(), JR.get(this, :status)])
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [OrderHistoryData.jstatic_SETSTATUS()]) == 0) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_setOrderStatus(this)])
                    else
                        throw({:jreturn, JR.scall(TableTag, :jm_doStartTag, [this])})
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


