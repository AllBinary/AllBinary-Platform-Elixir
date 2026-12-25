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

defmodule TableTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PropertiesTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setIsSelected), do: String
  def jparam_type(:jm_setTagHelperFactory), do: TagHelperFactoryInterface
  def jparam_type(:jm_setTagRequestHelperFactory), do: TagHelperFactoryInterface
  def jparam_type(:jm_setCurrent), do: J.Integer
  def jparam_type(:jm_setTotal), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :enabled, nil)
    JR.put(this, :tagHelperFactoryInterface, nil)
    JR.put(this, :tagRequestHelperFactoryInterface, nil)
    JR.put(this, :requestObject, nil)
    JR.put(this, :current, nil)
    JR.put(this, :total, nil)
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
      PropertiesTag.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_setIsSelected(this, p_enabled) when (is_binary(p_enabled) or is_nil(p_enabled)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :enabled, p_enabled)
    end)
  end

  def jm_setIsSelected(this, a1), do: JR.scall(PropertiesTag, :jm_setIsSelected, [this, a1])


  def jm_isEnabled(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :enabled)]) do
            if (JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :enabled)]) || (JR.call(JR.get(this, :enabled), :jm_compareTo, ["on"]) == 0)) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_setTagHelperFactory(this, p_tagHelperFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tagHelperFactoryInterface, p_tagHelperFactoryInterface)
    end)
  end


  def jm_getTagHelperFactoryInterface(this) do
    _ = this
    JR.get(this, :tagHelperFactoryInterface)
  end


  def jm_setTagRequestHelperFactory(this, p_tagHelperFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tagRequestHelperFactoryInterface, p_tagHelperFactoryInterface)
    end)
  end


  def jm_getTagRequestHelperFactoryInterface(this) do
    _ = this
    JR.get(this, :tagRequestHelperFactoryInterface)
  end


  def jm_setCurrent(this, p_current) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :current, p_current)
    end)
  end


  def jm_getCurrent(this) do
    _ = this
    JR.get(this, :current)
  end


  def jm_setTotal(this, p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :total, p_total)
    end)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :total)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.call(this, :jm_getTagHelperFactoryInterface, []), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["drop", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to drop table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :DROP), JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.call(this, :jm_getTagHelperFactoryInterface, []), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["create", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to create table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "create()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_restore(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.call(this, :jm_getTagHelperFactoryInterface, []), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["restore", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to restore backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "restore()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.call(this, :jm_getTagHelperFactoryInterface, []), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["backup", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to make backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helperClass = JR.class_name(JR.get(this, :requestObject))
            l_method = JR.call(l_helperClass, :jm_getMethod, ["insert", nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :requestObject), nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to insert"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insert()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helperClass = JR.class_name(JR.get(this, :requestObject))
            l_method = JR.call(l_helperClass, :jm_getMethod, [JR.get(JR.get(this, :commonStrings), :delete), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :requestObject), nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to delete"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helperClass = JR.class_name(JR.get(this, :requestObject))
            l_method = JR.call(l_helperClass, :jm_getMethod, ["update", nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :requestObject), nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to update"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                l_request = JR.call(JR.get(this, :pageContext), :jm_getRequest, [])
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["TableTag Helper: "])
                JR.call(l_stringBuffer, :jm_append, [JR.class_name(JR.call(this, :jm_getTagHelperFactoryInterface, []))])
                JR.call(l_stringBuffer, :jm_append, [" Request URI: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_request, :jm_getRequestURI, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            if (JR.call(this, :jm_getTagRequestHelperFactoryInterface, []) != nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["TableTag RequestHelper: " <> JR.str(JR.class_name(JR.call(this, :jm_getTagRequestHelperFactoryInterface, []))), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["TableTag RequestHelper: null", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                end
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["TableTag this.getCommand(): " <> JR.str(JR.call(this, :jm_getCommand, [])), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            if JR.call(this, :jm_isEnabled, []) do
                if (JR.call(this, :jm_getCommand, []) != nil) do
                    if (((((JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :INSERT)]) == 0) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(SqlStrings.jm_getInstance(), :INSERT_INTO)]) == 0)) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DELETE)]) == 0)) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :UPDATE)]) == 0)) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(SqlStrings.jm_getInstance(), :UPDATE)]) == 0)) do
                        JR.rput(this, :requestObject, JR.call(JR.call(this, :jm_getTagRequestHelperFactoryInterface, []), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)]))
                    end
                    if ((JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :INSERT)]) == 0) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(SqlStrings.jm_getInstance(), :INSERT_INTO)]) == 0)) do
                        JR.call(this, :jm_insert, [])
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DELETE)]) == 0) do
                        JR.call(this, :jm_delete, [])
                    else
                        if ((JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :UPDATE)]) == 0) || (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(SqlStrings.jm_getInstance(), :UPDATE)]) == 0)) do
                        JR.call(this, :jm_update, [])
                    end
                    end
                    end
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_BACKUP()]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_backup, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                        throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_RESTORE()]) == 0) do
                        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, ["current", JR.call(this, :jm_getCurrent, [])])
                        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, ["total", JR.call(this, :jm_getTotal, [])])
                        JR.lset(f, :output, JR.call(this, :jm_restore, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                        throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DROP)]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_drop, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                        throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :CREATE)]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_create, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                        throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :INSERT)]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_insert, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DELETE)]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_delete, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :UPDATE)]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_update, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                        end
                    end
                    end
                    end
                    end
                    end
                    end
                    end
                end
            end
            throw({:jreturn, PropertiesTag.jstatic_EVAL_BODY_INCLUDE()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, PropertiesTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


