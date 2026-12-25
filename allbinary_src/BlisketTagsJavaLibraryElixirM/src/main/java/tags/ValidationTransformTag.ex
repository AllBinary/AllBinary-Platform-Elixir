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

defmodule ValidationTransformTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setXsl), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :xslFile, nil)
    JR.put(this, :logic, false)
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
        TransformTag.jinit(this, ValidatedViewHelperFactory.jnew())
        ValidationTransformTag.jinitfields(this)
        JR.put(this, :logic, true)
    end)
  end


  def jm_setXsl(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :xslFile, p_value)
        JR.call(this, :jm_setTemplateFile, [JR.get(this, :xslFile)])
    end)
  end

  def jm_setXsl(this, a1), do: JR.scall(TransformTag, :jm_setXsl, [this, a1])


  def jm_setLogic(this, p_logic) when is_boolean(p_logic) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :logic, p_logic)
    end)
  end

  def jm_setLogic(this, a1), do: JR.scall(TransformTag, :jm_setLogic, [this, a1])


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helperClass = JR.class_name(JR.call(this, :jm_getHelper, []))
            l_method = JR.call(l_helperClass, :jm_getMethod, [JR.get(JR.get(this, :commonStrings), :IS_VALID), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.call(this, :jm_getHelper, []), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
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
            l_addressHelperClass = JR.class_name(JR.call(this, :jm_getHelper, []))
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["validationInfo", nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.call(this, :jm_getHelper, []), nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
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
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                l_request = JR.call(JR.get(this, :pageContext), :jm_getRequest, [])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["ValidationViewTag Start For: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getName, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nView FIle: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getObjectFile, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nRequest URI: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_request, :jm_getRequestURI, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            JR.call(this, :jm_setHelper, [])
            if __MODULE__.jm_isValid(this) do
                JR.scall(TransformTag, :jm_doStartTag, [this])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["View File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getObjectFile, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nLogic includes body if true="])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.get(this, :logic)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                end
                if JR.get(this, :logic) do
                    throw({:jreturn, TransformTag.jstatic_EVAL_BODY_INCLUDE()})
                else
                    throw({:jreturn, TransformTag.jstatic_SKIP_BODY()})
                end
            else
                JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_validationInfo(this)])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["View File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(this, :jm_getObjectFile, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nisValid()=false"])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nLogic skips body if true="])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.get(this, :logic)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                end
                if JR.get(this, :logic) do
                    throw({:jreturn, TransformTag.jstatic_SKIP_BODY()})
                else
                    throw({:jreturn, TransformTag.jstatic_EVAL_BODY_INCLUDE()})
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, TransformTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, TransformTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_doEndTag(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Tag Ended", this, "doEndTag"])
        end
        JR.put(this, :logic, true)
        throw({:jreturn, JR.scall(TransformTag, :jm_doEndTag, [this])})
    end)
  end
end


