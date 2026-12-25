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

defmodule AuthenticationTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomTagSupport
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCommand), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setNewPassword), do: String
  def jparam_type(:jm_setRoles), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :command, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :password, nil)
    JR.put(this, :newPassword, nil)
    JR.put(this, :roles, nil)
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
        l_stringUtil = StringUtil.jm_getInstance()
        JR.rput(this, :userName, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.rput(this, :password, JR.get(l_stringUtil, :EMPTY_STRING))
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


  def jm_setUserName(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_userName)
    end)
  end

  def jm_setUserName(this, a1), do: JR.scall(CustomTagSupport, :jm_setUserName, [this, a1])


  def jm_setPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, p_value)
    end)
  end

  def jm_setPassword(this, a1), do: JR.scall(CustomTagSupport, :jm_setPassword, [this, a1])


  def jm_setNewPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newPassword, p_value)
    end)
  end

  def jm_setNewPassword(this, a1), do: JR.scall(CustomTagSupport, :jm_setNewPassword, [this, a1])


  def jm_setRoles(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :roles, p_values)
    end)
  end


  def jm_changePassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationRequestHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["changePassword", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "changePassword()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_newPassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationRequestHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["newPassword", nil])
            l_result = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "newPassword()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_invalidateSession(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["invalidateSession", nil])
            l_resultInteger = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, JR.call(l_resultInteger, :jm_intValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "invalidateSession()", JR.lget(f, :e)])
            end
            throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isSessionOld(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_helperClass, :jm_getMethod, ["isSessionOld", nil])
            l_resultBoolean = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, JR.call(l_resultBoolean, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isSessionOld()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isRoleValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationRequestHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_methodParams = JR.afrom([JR.class_name(JR.get(this, :userName)), JR.class_name(JR.get(this, :password)), JR.class_name(JR.get(this, :roles))])
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["isRoleValid", l_methodParams])
            l_methodArgs = JR.afrom([JR.get(this, :userName), JR.get(this, :password), JR.get(this, :roles)])
            l_resultBoolean = JR.call(l_method, :jm_invoke, [l_anyType, l_methodArgs])
            throw({:jreturn, JR.call(l_resultBoolean, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isRoleValid()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validRole(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["validRole", nil])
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
            l_error = "Failed to set valid role"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "validRole()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_invalidRole(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["invalidRole", nil])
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
            l_error = "Failed to set role invalid"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "invalidRole()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isAuthenticationSessionValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_methodParams = JR.afrom([JR.class_name(JR.get(this, :roles))])
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["isAuthenticationSessionValid", l_methodParams])
            l_methodArgs = JR.afrom([JR.get(this, :roles)])
            l_resultBoolean = JR.call(l_method, :jm_invoke, [l_anyType, l_methodArgs])
            throw({:jreturn, JR.call(l_resultBoolean, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isAuthenticationSessionValid()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processIfNewLogin(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_helperClass = JR.class_name(l_anyType)
            l_methodParams = JR.afrom([JR.class_name(JR.get(this, :userName)), JR.class_name(JR.get(this, :password))])
            l_method = JR.call(l_helperClass, :jm_getMethod, ["processIfNewLogin", l_methodParams])
            l_methodArgs = JR.afrom([JR.get(this, :userName), JR.get(this, :password)])
            l_resultBoolean = JR.call(l_method, :jm_invoke, [l_anyType, l_methodArgs])
            throw({:jreturn, JR.call(l_resultBoolean, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processIfNewLogin()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processInvalidation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)])
            l_addressHelperClass = JR.class_name(l_anyType)
            l_method = JR.call(l_addressHelperClass, :jm_getMethod, ["processInvalidation", nil])
            l_resultBoolean = JR.call(l_method, :jm_invoke, [l_anyType, nil])
            throw({:jreturn, JR.call(l_resultBoolean, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isSetToInvalidate()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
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
            l_stringUtil = StringUtil.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                l_request = JR.call(JR.get(this, :pageContext), :jm_getRequest, [])
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [" Request URI: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_request, :jm_getRequestURI, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            if (JR.get(this, :command) != nil) do
                JR.rput(this, :propertiesHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
                if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_NEWPASSWORD()]) == 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["New Password", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    if !__MODULE__.jm_newPassword(this) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["New Password Request Failed.<p/>"])
                        throw({:jreturn, CustomTagSupport.jstatic_EVAL_BODY_INCLUDE()})
                    else
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["New Password Was Sent.<p/>"])
                        throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                    end
                else
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_CHANGEPASSWORD()]) == 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Change Password", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    if !__MODULE__.jm_changePassword(this) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Password Change Attempt Failed.<p/>"])
                        throw({:jreturn, CustomTagSupport.jstatic_EVAL_BODY_INCLUDE()})
                    else
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Password Changed Successfully.<p/>"])
                        throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                    end
                else
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [WeblisketSessionData.jstatic_INVALIDATESESSION()]) == 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["INVALIDATESESSION", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    throw({:jreturn, __MODULE__.jm_invalidateSession(this)})
                else
                    if __MODULE__.jm_isSessionOld(this) do
                        if __MODULE__.jm_processInvalidation(this) do
                            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Invalidation", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                            end
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Please login again.<p>"])
                            if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                                throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                            else
                                throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
                            end
                        else
                            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Preparing session for invalidation", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                            end
                            if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                                throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                            else
                                throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
                            end
                        end
                    end
                    if ((((((JR.get(this, :userName) == nil) || (JR.call(JR.get(this, :userName), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0))) && (((JR.get(this, :password) == nil) || (JR.call(JR.get(this, :password), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)))) && (JR.get(this, :roles) != nil)) && __MODULE__.jm_isAuthenticationSessionValid(this)) do
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Authenticated session is valid", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                        end
                        if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                            throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
                        else
                            throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                        end
                    end
                    if (((JR.get(this, :userName) != nil) && (JR.get(this, :password) != nil)) && __MODULE__.jm_processIfNewLogin(this)) do
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing new login.", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                        end
                        if __MODULE__.jm_isRoleValid(this) do
                            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Role is valid - Processing new login", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                            end
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_validRole(this)])
                            if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                                throw({:jreturn, CustomTagSupport.jstatic_EVAL_BODY_INCLUDE()})
                            else
                                throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                            end
                        else
                            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Role is not valid - Processing new login", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                            end
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [__MODULE__.jm_invalidRole(this)])
                            if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                                throw({:jreturn, CustomTagSupport.jstatic_SKIP_BODY()})
                            else
                                throw({:jreturn, CustomTagSupport.jstatic_EVAL_BODY_INCLUDE()})
                            end
                        end
                    else
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Invalid Login", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                        end
                        if ((((JR.get(this, :userName) != nil) && (JR.call(JR.get(this, :userName), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) && (JR.get(this, :password) != nil)) && (JR.call(JR.get(this, :password), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Sorry your username and/or password is invalid.<p/>"])
                        end
                    end
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Major authentication error - userName: "]), :jm_append, [JR.get(this, :userName)]), :jm_append, [" Password: "]), :jm_append, [JR.get(this, :password)]), :jm_append, [" Command: "]), :jm_append, [JR.get(this, :command)]), :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                        throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                    else
                        throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
                    end
                end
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


