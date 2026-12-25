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
# package tags

defmodule ModifyTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HelperTag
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


  def jnew(p_tagHelperFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tagHelperFactoryInterface)
    this
  end

  def jinit(this, p_tagHelperFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HelperTag.jinit(this, p_tagHelperFactoryInterface)
        ModifyTag.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helperClass = JR.class_name(JR.call(this, :jm_getHelper, []))
            l_method = JR.call(l_helperClass, :jm_getMethod, ["insert", nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.call(this, :jm_getHelper, []), nil])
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
            l_helperClass = JR.class_name(JR.call(this, :jm_getHelper, []))
            l_method = JR.call(l_helperClass, :jm_getMethod, [JR.get(JR.get(this, :commonStrings), :delete), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.call(this, :jm_getHelper, []), nil])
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
            l_helperClass = JR.class_name(JR.call(this, :jm_getHelper, []))
            l_method = JR.call(l_helperClass, :jm_getMethod, ["update", nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.call(this, :jm_getHelper, []), nil])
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
                JR.call(l_stringBuffer, :jm_append, ["Command: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getCommand, [])])
                JR.call(l_stringBuffer, :jm_append, [" Request URI: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_request, :jm_getRequestURI, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                nil
            end
            if (JR.call(this, :jm_getCommand, []) != nil) do
                JR.call(this, :jm_setHelper, [])
                l_commonStrings = CommonStrings.jm_getInstance()
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(l_commonStrings, :INSERT)]) == 0) do
                    JR.lset(f, :output, JR.call(this, :jm_insert, []))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                    end
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(l_commonStrings, :DELETE)]) == 0) do
                    JR.lset(f, :output, JR.call(this, :jm_delete, []))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                    end
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(l_commonStrings, :UPDATE)]) == 0) do
                    JR.lset(f, :output, JR.call(this, :jm_update, []))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.str(JR.lget(f, :output)) <> "<br />"])
                    end
                end
                end
                end
            end
            throw({:jreturn, JR.get(this, :EVAL_BODY_INCLUDE)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, HelperTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, HelperTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


