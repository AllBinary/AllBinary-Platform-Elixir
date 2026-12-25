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

defmodule StaticPagesTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TableTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setXsl), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :xslFile, nil)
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
        JR.call(this, :jm_setTagHelperFactory, [StaticPagesHelperFactory.jnew()])
        JR.call(this, :jm_setTagRequestHelperFactory, [StaticPagesRequestHelperFactory.jnew()])
    end)
  end


  def jm_setXsl(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :xslFile, p_value)
    end)
  end

  def jm_setXsl(this, a1), do: JR.scall(TableTag, :jm_setXsl, [this, a1])


  def jm_generateStaticPages(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(StaticPagesRequestHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_helperClass, :jm_getMethod, ["generateStaticPages", nil])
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
            l_error = "Failed to generate staticpages table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateStaticPages()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_makePublic(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(StaticPagesRequestHelperFactory.jnew(), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_helperClass, :jm_getMethod, ["makePublic", nil])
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
            l_error = "Failed to makePublic"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "makePublic()", JR.lget(f, :e)])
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
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [SearchData.jstatic_GENERATESTATICPAGES()]) == 0) do
                        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :TEMPLATEFILENAME), JR.get(this, :xslFile)])
                        JR.lset(f, :output, JR.call(this, :jm_generateStaticPages, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.lget(f, :output)])
                        end
                    else
                        if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [SearchData.jstatic_MAKEPUBLIC()]) == 0) do
                        JR.lset(f, :output, JR.call(this, :jm_makePublic, []))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGEXTRAOUTPUT)]) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.lget(f, :output)])
                        end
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


