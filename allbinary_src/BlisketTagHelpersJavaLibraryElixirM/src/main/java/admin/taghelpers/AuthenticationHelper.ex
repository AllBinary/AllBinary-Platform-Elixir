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
# package admin.taghelpers

defmodule AuthenticationHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isAuthenticationSessionValid), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :authenticated, nil)
    JR.put(this, :sessionUserName, nil)
    JR.put(this, :role, nil)
    JR.put(this, :timeout, nil)
    JR.put(this, :attemptsInteger, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    cond do
      JR.instance_of(p_pageContext, PageContext) -> jctor_N72824(this, p_hashMap, p_pageContext)
      true -> jctor_N72942(this, p_hashMap, p_pageContext)
    end
  end
  def jctors_2(), do: [{:jctor_N72824, [J.HashMap, PageContext]}, {:jctor_N72942, [J.HashMap, HttpServletRequest]}]


  def jctor_N72824(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AuthenticationHelper.jinit(this, p_hashMap, JR.call(p_pageContext, :jm_getRequest, []))
    end)
  end

  def jctor_N72942(this, p_hashMap, p_httpServletRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_httpServletRequest))
        __MODULE__.jm_getFormData(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_outputSessionInfo, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end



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


  def jm_invalidateSession(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :weblisketSession), :jm_clear, [])
            throw({:jreturn, TagSupport.jstatic_EVAL_BODY_INCLUDE()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "invalidateSession()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isSessionOld(this) do
    JR.method(fn ->
      _ = this
      _ = nil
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
                throw({:jreturn, true})
            end
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Role Is Not In Session", this, "isSessionOld()"])
            end
        end
        throw({:jreturn, __MODULE__.jm_isRarelyUsedSession(this)})
    end)
  end


  def jm_isRarelyUsedSession(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :role) != nil) do
            l_timeCreated = JR.call(JR.get(this, :weblisketSession), :jm_getCreationTime, [])
            l_lastAccess = JR.call(JR.get(this, :weblisketSession), :jm_getLastAccessedTime, [])
            l_inactivityAllowed = JR.call(JR.get(this, :role), :jm_getSessionInactivityTimeout, [])
            l_calendar = J.Calendar.jm_getInstance()
            l_timeFirst = JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) - l_lastAccess)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Session Is Rarely Used - Timeout: "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_lastAccess])
                JR.call(l_stringBuffer, :jm_append, [" Eval: "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_timeFirst])
                JR.call(l_stringBuffer, :jm_append, [" > "])
                JR.call(l_stringBuffer, :jm_appendlong, [l_inactivityAllowed])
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


  def jm_validRole(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Trying New login<p/>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set valid role"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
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
            JR.call(l_stringBuffer, :jm_append, ["Sorry your username and password is invalid on this page. "])
            JR.call(l_stringBuffer, :jm_append, ["Trying New login<p/>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set role invalid"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "invalidRole()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isAuthenticated(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :authenticated)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isAuthenticationSessionValid(this, p_roles) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :role) != nil) do
                if JR.call(this, :jm_isAuthenticated, []) do
                    if (JR.get(this, :sessionUserName) != nil) do
                        l_basicUserRole = JR.call(JR.get(this, :role), :jm_getBasicUserRole, [])
                        l_basicUserRoleArray = JR.call(p_roles, :jm_toArray, [])
                        l_size = JR.alength(l_basicUserRoleArray)
                        (jloop_n76333 = fn jloop_n76333, l_index ->
                          if (l_index < l_size) do
                            l_mustBeOfRole = JR.aget(l_basicUserRoleArray, l_index)
                            if JR.call(l_basicUserRole, :jm_equals, [l_mustBeOfRole]) do
                                if JR.call(l_basicUserRole, :jm_equals, [JR.get(UserRoleFactory.jm_getInstance(), :CUSTOMER)]) do
                                    l_userEntityInterface = UserEntityFactory.jm_getInstance()
                                    l_userInterface = JR.call(l_userEntityInterface, :jm_getUser, [JR.get(this, :sessionUserName)])
                                    if !JR.call(JR.call(l_userInterface, :jm_isSessionValid, []), :jm_booleanValue, []) do
                                        throw({:jreturn, false})
                                    end
                                end
                                throw({:jreturn, true})
                            end
                            jloop_n76333.(jloop_n76333, JR.int32(l_index + 1))
                          end
                        end
                        jloop_n76333.(jloop_n76333, 0))
                    end
                    throw({:jreturn, false})
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATION)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Role Is Not In Session", this, "isAuthenticationSessionValid()"])
                end
            end
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isAuthenticatedSessionValid()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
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


  def jm_processIfNewLogin(this, p_userName, p_password) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting: " <> JR.str(p_userName), this, "processIfNewLogin()"])
            end
            if ((((p_userName != nil) && (JR.call(p_userName, :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) && (p_password != nil)) && (JR.call(p_password, :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :login, nil)
                l_userEntityInterface = UserEntityFactory.jm_getInstance()
                JR.lset(f, :login, JR.call(l_userEntityInterface, :jm_login, [p_userName, p_password]))
                if (JR.call(JR.lget(f, :login), :jm_compareTo, [GLOBALS2.jstatic_LOGINSUCCESS()]) == 0) do
                    l_userInterface = JR.call(l_userEntityInterface, :jm_getUser, [p_userName])
                    if JR.call(JR.call(l_userInterface, :jm_isSessionValid, []), :jm_booleanValue, []) do
                        JR.call(JR.get(this, :weblisketSession), :jm_setAttempts, [0])
                        throw({:jreturn, true})
                    end
                end
                JR.call(this, :jm_nextAttempt, [])
                throw({:jreturn, false})
            end
            JR.call(this, :jm_nextAttempt, [])
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processIfNewLogin()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_processIfNewLogin(this, a1, a2), do: JR.scall(TagHelper, :jm_processIfNewLogin, [this, a1, a2])


  def jm_processInvalidation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(BooleanUtil.jm_getInstance(), :jm_getFromString, [JR.get(this, :timeout)]) do
                JR.call(this, :jm_invalidateSession, [])
                throw({:jreturn, true})
            end
            (
                JR.call(JR.get(this, :weblisketSession), :jm_setTimeout, [JR.get(BooleanFactory.jm_getInstance(), :TRUE_STRING)])
                throw({:jreturn, false})
            )
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :AUTHENTICATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processInvalidation()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_outputSessionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_timeCreated = JR.call(JR.get(this, :weblisketSession), :jm_getCreationTime, [])
            l_stringBuffer = StringMaker.jnew()
            l_lastAccess = JR.call(JR.get(this, :weblisketSession), :jm_getLastAccessedTime, [])
            JR.call(l_stringBuffer, :jm_append, ["Time Since Last Access: " <> JR.str((JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) - l_lastAccess))) <> "<br/>\n"])
            if (JR.get(this, :role) != nil) do
                JR.call(l_stringBuffer, :jm_append, ["Auth: "])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :authenticated)])
                JR.call(l_stringBuffer, :jm_append, [" UserName: "])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :sessionUserName)])
                JR.call(l_stringBuffer, :jm_append, [" Role: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :role), :jm_toString, [])])
                JR.call(l_stringBuffer, :jm_append, ["<br/>\n"])
                JR.call(l_stringBuffer, :jm_append, ["Time Left: "])
                JR.call(l_stringBuffer, :jm_appendlong, [(JR.int64(JR.call(JR.get(this, :role), :jm_getSessionTimeout, []) - (JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) - l_timeCreated))))])
                JR.call(l_stringBuffer, :jm_append, ["<br/>\n"])
                JR.call(l_stringBuffer, :jm_append, ["Inactivity Time Allowed: "])
                JR.call(l_stringBuffer, :jm_appendlong, [JR.call(JR.get(this, :role), :jm_getSessionTimeout, [])])
                JR.call(l_stringBuffer, :jm_append, ["<br/>\n"])
                JR.call(l_stringBuffer, :jm_append, ["Inactivity Time Allowed: "])
                JR.call(l_stringBuffer, :jm_appendlong, [JR.call(JR.get(this, :role), :jm_getSessionInactivityTimeout, [])])
                JR.call(l_stringBuffer, :jm_append, ["<br/>\n"])
            else
                JR.call(l_stringBuffer, :jm_append, ["Role Is Not Set<br/>\n"])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, "Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRole(this) do
    _ = this
    JR.get(this, :role)
  end
end


