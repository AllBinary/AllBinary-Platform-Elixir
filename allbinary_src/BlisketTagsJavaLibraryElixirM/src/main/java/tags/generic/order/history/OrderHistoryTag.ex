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
# package tags.generic.order.history

defmodule OrderHistoryTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StoreValidationTransformTag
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
      StoreValidationTransformTag.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setStatus(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :status, p_value)
    end)
  end

  def jm_setStatus(this, a1), do: JR.scall(StoreValidationTransformTag, :jm_setStatus, [this, a1])


  def jm_setOrderStatus(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(OrderHistoryHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_helperClass, :jm_getMethod, ["setOrderStatus", nil])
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
            l_error = "Failed to view order table"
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
            JR.call(this, :jm_setName, ["Basic Order History View"])
            JR.call(this, :jm_setObjectFile, ["views.generic.order.history.ValidationView"])
            if (JR.call(this, :jm_getCommand, []) != nil) do
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [OrderHistoryData.jstatic_SETSTATUS()]) == 0) do
                    JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [OrderHistoryData.jstatic_STATUS(), JR.get(this, :status)])
                    JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_setOrderStatus(this)])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEW()]) == 0) do
                    nil
                else
                    throw({:jexception, JR.exception("Exception", "No Such View Command: " <> JR.str(JR.call(this, :jm_getCommand, [])))})
                end
                end
                throw({:jreturn, JR.scall(StoreValidationTransformTag, :jm_doStartTag, [this])})
            end
            throw({:jexception, JR.exception("Exception", "Command Null")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


