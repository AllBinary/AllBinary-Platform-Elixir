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
# package tags.generic.inventory

defmodule InventoryTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StoreValidationTransformTag
  def jstatic_method?(_, _), do: false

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
        InventoryTag.jinitfields(this)
    end)
  end


  def jm_search(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(InventoryHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["search", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [l_result])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to search Inventory by keyword"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "search()", JR.lget(f, :e)])
            end
            try do
                JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(l_error) <> "<br>"])
                JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Exception: " <> JR.str(JR.lget(f, :e)) <> "<br>"])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e2, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Exception in Exception Handling", this, "search()", JR.lget(f, :e)])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_viewSummary(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(InventoryHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_helperClass, :jm_getMethod, ["viewSummary", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [l_result])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to View Summary"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "viewSummary()", JR.lget(f, :e)])
            end
            try do
                JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(l_error) <> "<br>"])
                JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Exception: " <> JR.str(JR.lget(f, :e)) <> "<br>"])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e2, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Exception in Exception Handling", this, "viewSummary())", JR.lget(f, :e)])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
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
            if (JR.call(this, :jm_getCommand, []) != nil) do
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_SEARCH()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Search Inventory View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.inventory.AutoSearchValidationInventoryView"])
                    __MODULE__.jm_search(this)
                    throw({:jreturn, StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE()})
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEWSUMMARY()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Inventory View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.inventory.AutoValidationInventoryView"])
                    __MODULE__.jm_viewSummary(this)
                    throw({:jreturn, StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE()})
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEW()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Inventory View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.inventory.AutoValidationInventoryView"])
                    throw({:jreturn, JR.scall(StoreValidationTransformTag, :jm_doStartTag, [this])})
                else
                    throw({:jexception, JR.exception("Exception", "No Such View Command: " <> JR.str(JR.call(this, :jm_getCommand, [])))})
                end
                end
                end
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


