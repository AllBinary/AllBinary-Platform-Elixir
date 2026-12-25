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

defmodule StoreFrontTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomTagSupport
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCommand), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :command, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :propertiesHashMap, nil)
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
      CustomTagSupport.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setCommand(this, p_command) when (is_binary(p_command) or is_nil(p_command)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :command, p_command)
    end)
  end

  def jm_setCommand(this, a1), do: JR.scall(CustomTagSupport, :jm_setCommand, [this, a1])


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
    end)
  end

  def jm_setStoreName(this, a1), do: JR.scall(CustomTagSupport, :jm_setStoreName, [this, a1])


  def jm_getCurrentLocation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(StoreFrontHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_method = JR.call(JR.class_name(l_anyType), :jm_getMethod, ["getCurrentLocation", nil])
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
            l_error = "Failed to retrieve current location"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getCurrentLocation()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getCurrentHomeLocation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(StoreFrontHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_method = JR.call(JR.class_name(l_anyType), :jm_getMethod, ["getCurrentHomeLocation", nil])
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
            l_error = "Failed to retrieve current home location"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getCurrentHomeLocation()", JR.lget(f, :e)])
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
            if (JR.get(this, :command) != nil) do
                JR.rput(this, :propertiesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
                JR.call(JR.get(this, :propertiesHashMap), :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
                if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_GETCURRENTLOCATION()]) == 0) do
                    JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_getCurrentLocation(this)])
                else
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_GETCURRENTHOMELOCATION()]) == 0) do
                    JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_getCurrentHomeLocation(this)])
                end
                end
            end
            throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


