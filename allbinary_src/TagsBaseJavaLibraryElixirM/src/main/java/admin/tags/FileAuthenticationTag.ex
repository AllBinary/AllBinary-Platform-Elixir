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

defmodule FileAuthenticationTag do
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
    JR.put(this, :attemptsInteger, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :request, nil)
    JR.put(this, :command, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :password, nil)
    JR.put(this, :newPassword, nil)
    JR.put(this, :authenticated, nil)
    JR.put(this, :sessionUserName, nil)
    JR.put(this, :role, nil)
    JR.put(this, :timeout, nil)
    JR.put(this, :roles, nil)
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


  def jm_makeSessionValid(this, p_storedRole, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :weblisketSession), :jm_setAuthenticated, [])
        JR.call(JR.get(this, :weblisketSession), :jm_setRole, [p_storedRole])
        JR.call(JR.get(this, :weblisketSession), :jm_setUserName, [p_userName])
        JR.call(JR.get(this, :request), :jm_removeAttribute, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()])
        JR.call(JR.get(this, :request), :jm_removeAttribute, [WeblisketSessionData.jstatic_REMOVABLEPASSWORD()])
    end)
  end

  def jm_makeSessionValid(this, a1, a2), do: JR.scall(CustomTagSupport, :jm_makeSessionValid, [this, a1, a2])


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :authenticated, JR.call(JR.get(this, :weblisketSession), :jm_getAuthentication, []))
        JR.rput(this, :sessionUserName, JR.call(JR.get(this, :weblisketSession), :jm_getUserName, []))
        JR.rput(this, :role, JR.call(JR.get(this, :weblisketSession), :jm_getRole, []))
        JR.rput(this, :attemptsInteger, JR.call(JR.get(this, :weblisketSession), :jm_getAttempts, []))
        JR.rput(this, :timeout, JR.call(JR.get(this, :weblisketSession), :jm_getTimeout, []))
    end)
  end


  def jm_nextAttempt(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :attemptsInteger) != nil) && (JR.call(JR.get(this, :attemptsInteger), :jm_intValue, []) > 0)) do
            JR.call(JR.get(this, :weblisketSession), :jm_setAttempts, [JR.int32(JR.call(JR.get(this, :attemptsInteger), :jm_intValue, []) + 1)])
        else
            JR.call(JR.get(this, :weblisketSession), :jm_setAttempts, [1])
        end
    end)
  end


  def jm_changePassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_userName = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()])
            l_password = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEPASSWORD()])
            l_newPassword = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD()])
            l_newReenteredPassword = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD()])
            if (JR.call(l_newPassword, :jm_compareTo, [l_newReenteredPassword]) != 0) do
                throw({:jreturn, false})
            end
            l_installerInfo = InstallerInfo.jnew()
            if JR.call(l_installerInfo, :jm_isValid, [l_userName, l_password]) do
                JR.call(l_installerInfo, :jm_setPassword, [l_newPassword])
                JR.call(l_installerInfo, :jm_write, [])
                JR.call(JR.get(this, :weblisketSession), :jm_setUserName, [l_userName])
                JR.call(JR.get(this, :weblisketSession), :jm_setPassword, [l_newPassword])
                throw({:jreturn, true})
            end
            throw({:jreturn, false})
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
            JR.call(JR.get(this, :weblisketSession), :jm_clear, [])
            throw({:jreturn, JR.call(TagSupport.jstatic_EVAL_BODY_INCLUDE(), :jm_intValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            if (JR.get(this, :role) != nil) do
                l_timeCreated = JR.call(JR.get(this, :weblisketSession), :jm_getCreationTime, [])
                l_sessionTimout = JR.call(JR.get(this, :role), :jm_getSessionTimeout, [])
                l_calendar = J.Calendar.jm_getInstance()
                l_timeFirst = JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) - l_sessionTimout)
                if (l_timeFirst > l_timeCreated) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                        l_stringBuffer = StringMaker.jnew()
                        JR.call(l_stringBuffer, :jm_append, ["Session Is Old - Timeout: "])
                        JR.call(l_stringBuffer, :jm_appendlong, [l_sessionTimout])
                        JR.call(l_stringBuffer, :jm_append, [" Eval: "])
                        JR.call(l_stringBuffer, :jm_appendlong, [l_timeFirst])
                        JR.call(l_stringBuffer, :jm_append, [" > "])
                        JR.call(l_stringBuffer, :jm_appendlong, [l_timeCreated])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "isSessionOld()"])
                    end
                    throw({:jreturn, JR.call(true, :jm_booleanValue, [])})
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Role Is Not In Session", this, "isSessionOld()"])
                end
            end
            throw({:jreturn, JR.call(__MODULE__.jm_isRarelyUsedSession(this), :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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


  def jm_isRarelyUsedSession(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :role) != nil) do
            l_timeCreated = JR.call(JR.get(this, :weblisketSession), :jm_getCreationTime, [])
            l_lastAccess = JR.call(JR.get(this, :weblisketSession), :jm_getLastAccessedTime, [])
            l_timePassed = JR.call(JR.get(this, :role), :jm_getSessionInactivityTimeout, [])
            l_calendar = J.Calendar.jm_getInstance()
            l_timeFirst = JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) - l_lastAccess)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Session Is Rarely Used - Timeout: "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_lastAccess])
                JR.call(l_stringBuffer, :jm_append, [" Eval: "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_timeFirst])
                JR.call(l_stringBuffer, :jm_append, [" > "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_timePassed])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "isRarelyUsedSession()"])
            end
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Role Is Not In Session", this, "isRarelyUsedSession()"])
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isRoleValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_makeSessionValid(this, JR.get(BasicUserRoleFactory.jm_getInstance(), :INSTALLER), JR.get(this, :userName))
            throw({:jreturn, JR.call(true, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Trying New login<p>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            JR.call(JR.get(this, :weblisketSession), :jm_setAuthenticated, [false])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Sorry your username and password is invalid on this page."])
            JR.call(l_stringBuffer, :jm_append, ["Trying New login<p>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            if JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :authenticated)]) do
                l_size = JR.call(JR.get(this, :roles), :jm_size, [])
                (jloop_n76238 = fn jloop_n76238, l_index ->
                  if (l_index < l_size) do
                    l_mustBeOfRole = JR.call(JR.get(this, :roles), :jm_get, [l_index])
                    if ((JR.get(this, :sessionUserName) != nil) && JR.call(JR.get(this, :role), :jm_equals, [l_mustBeOfRole])) do
                        throw({:jreturn, JR.call(true, :jm_booleanValue, [])})
                    end
                    jloop_n76238.(jloop_n76238, JR.int32(l_index + 1))
                  end
                end
                jloop_n76238.(jloop_n76238, 0))
                throw({:jreturn, JR.call(false, :jm_booleanValue, [])})
            end
            throw({:jreturn, JR.call(false, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting for User: " <> JR.str(JR.get(this, :userName)) <> " Attempt: " <> JR.str(JR.call(JR.get(this, :weblisketSession), :jm_getAttempts, [])), this, "processIfNewLogin()"])
            end
            if ((((JR.get(this, :userName) != nil) && (JR.call(JR.get(this, :userName), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) && (JR.get(this, :password) != nil)) && (JR.call(JR.get(this, :password), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :login, nil)
                l_installerInfo = InstallerInfo.jnew()
                if JR.call(l_installerInfo, :jm_isValid, [JR.get(this, :userName), JR.get(this, :password)]) do
                    JR.lset(f, :login, GLOBALS2.jstatic_LOGINSUCCESS())
                else
                    JR.lset(f, :login, GLOBALS2.jstatic_LOGINFAILED())
                end
                if (JR.call(JR.lget(f, :login), :jm_compareTo, [GLOBALS2.jstatic_LOGINSUCCESS()]) == 0) do
                    JR.call(JR.get(this, :weblisketSession), :jm_setAttempts, [0])
                    throw({:jreturn, JR.call(true, :jm_booleanValue, [])})
                end
                JR.call(this, :jm_nextAttempt, [])
                throw({:jreturn, JR.call(false, :jm_booleanValue, [])})
            end
            JR.call(this, :jm_nextAttempt, [])
            throw({:jreturn, JR.call(false, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            if JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :timeout)]) do
                __MODULE__.jm_invalidateSession(this)
                throw({:jreturn, JR.call(true, :jm_booleanValue, [])})
            end
            (
                JR.call(JR.get(this, :weblisketSession), :jm_setTimeout, [JR.get(BooleanFactory.jm_getInstance(), :TRUE_STRING)])
                throw({:jreturn, JR.call(false, :jm_booleanValue, [])})
            )
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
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
            JR.rput(this, :request, JR.call(JR.get(this, :pageContext), :jm_getRequest, []))
            JR.rput(this, :weblisketSession, BasicWeblisketSession.jnew(JR.get(this, :pageContext)))
            __MODULE__.jm_getFormData(this)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Started", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            if (JR.get(this, :command) != nil) do
                if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_CHANGEPASSWORD()]) == 0) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Change Password", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    if !__MODULE__.jm_changePassword(this) do
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Password Change Attempt Failed.<p>"])
                        throw({:jreturn, CustomTagSupport.jstatic_EVAL_BODY_INCLUDE()})
                    else
                        JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Password Changed Successfully.<p>"])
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
                        if ((((JR.get(this, :userName) != nil) && (JR.call(JR.get(this, :userName), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) && (JR.get(this, :password) != nil)) && (JR.call(JR.get(this, :password), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) do
                            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, ["Sorry your username and/or password is invalid.<p>"])
                        end
                    end
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                        l_stringBuffer = StringMaker.jnew()
                        JR.call(l_stringBuffer, :jm_append, ["Major authentication error - userName: "])
                        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :userName)])
                        JR.call(l_stringBuffer, :jm_append, [" Password: "])
                        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :password)])
                        JR.call(l_stringBuffer, :jm_append, [" Command: "])
                        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :command)])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
                    end
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()]) == 0) do
                        throw({:jreturn, TagSupport.jstatic_SKIP_BODY()})
                    else
                        throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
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


