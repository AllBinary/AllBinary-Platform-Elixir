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

defmodule AuthenticationRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :request, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    cond do
      JR.instance_of(p_pageContext, PageContext) -> jctor_N72772(this, p_hashMap, p_pageContext)
      true -> jctor_N72930(this, p_hashMap, p_pageContext)
    end
  end
  def jctors_2(), do: [{:jctor_N72772, [J.HashMap, PageContext]}, {:jctor_N72930, [J.HashMap, HttpServletRequest]}]


  def jctor_N72772(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_pageContext))
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
    end)
  end

  def jctor_N72930(this, p_hashMap, p_httpServletRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_httpServletRequest))
        JR.rput(this, :request, p_httpServletRequest)
    end)
  end



  def jm_generateNewPassword(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :weblisketSession) != nil) && (JR.call(JR.get(this, :weblisketSession), :jm_getId, []) != nil)) do
            l_startIndex = JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getId, []), :jm_length, [])
            if (l_startIndex >= 8) do
                throw({:jreturn, JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getId, []), :jm_substring, [JR.int32(l_startIndex - 8)])})
            else
                throw({:jexception, JR.exception("Exception", "Error Generating New Password")})
            end
        else
            throw({:jexception, JR.exception("Exception", "No Session Available For Generating New Password")})
        end
    end)
  end


  def jm_newPassword(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_userName = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()])
            l_email = JR.call(JR.get(this, :request), :jm_getParameter, [UserData.jstatic_MAINEMAIL()])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Generating New Password For: " <> JR.str(l_userName), this, "newPassword()"])
            end
            l_userEntityInterface = UserEntityFactory.jm_getInstance()
            l_userInterface = JR.call(l_userEntityInterface, :jm_getUser, [l_userName])
            if (JR.call(JR.call(l_userInterface, :jm_getMainEmail, []), :jm_compareTo, [l_email]) != 0) do
                if ((JR.call(l_userInterface, :jm_getSecondaryEmail, []) != nil) && (JR.call(JR.call(l_userInterface, :jm_getSecondaryEmail, []), :jm_compareTo, [l_email]) != 0)) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Requested Email Is Not In User Profile", this, "newPassword()"])
                    end
                    throw({:jreturn, false})
                end
            end
            l_newPassword = __MODULE__.jm_generateNewPassword(this)
            JR.call(l_userInterface, :jm_setPassword, [l_newPassword])
            l_newPasswordHashMap = JR.call(l_userInterface, :jm_toPasswordHashMap, [])
            JR.call(UserEntityFactory.jm_getInstance(), :jm_update, [l_userName, l_newPasswordHashMap])
            JR.call(NewPasswordEmail.jnew(JR.get(this, :abeClientInformation), l_userInterface, l_newPassword), :jm_process, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Generated New Password For: " <> JR.str(l_userName), this, "newPassword()"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "newPassword()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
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
            l_passwordString = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEPASSWORD()])
            l_newPassword = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD()])
            l_newReenteredPassword = JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD()])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Changing Password For User: " <> JR.str(l_userName), this, "changePassword()"])
            end
            l_password = Password.jnew(l_newPassword)
            if !JR.call(JR.call(l_password, :jm_isValid, []), :jm_booleanValue, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["New Password Is Not Valid", this, "changePassword()"])
                end
                throw({:jreturn, false})
            end
            if (JR.call(l_newPassword, :jm_compareTo, [l_newReenteredPassword]) != 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["New Password Fields Do Not Match", this, "changePassword()"])
                end
                throw({:jreturn, false})
            end
            l_sessionPassword = JR.call(JR.get(this, :weblisketSession), :jm_getPassword, [])
            l_userEntityInterface = UserEntityFactory.jm_getInstance()
            l_userInterface = JR.call(l_userEntityInterface, :jm_getUser, [l_userName])
            l_login = JR.call(l_userEntityInterface, :jm_login, [l_userName, l_passwordString])
            if (JR.call(l_login, :jm_compareTo, [GLOBALS2.jstatic_LOGINSUCCESS()]) == 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Authentication Successful", this, "changePassword()"])
                end
                l_newPasswordHashMap = JR.call(l_password, :jm_toHashMap, [nil])
                JR.call(UserEntityFactory.jm_getInstance(), :jm_update, [l_userName, l_newPasswordHashMap])
                JR.call(NewPasswordEmail.jnew(JR.get(this, :abeClientInformation), l_userInterface, l_newPassword), :jm_process, [])
                throw({:jreturn, true})
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Authentication Failed", this, "changePassword()"])
            end
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Authentication Failed", this, "changePassword()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isRoleValid(this, p_userName, p_password, p_roles) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_userEntityInterface = UserEntityFactory.jm_getInstance()
            l_userInterface = JR.call(l_userEntityInterface, :jm_getUser, [p_userName])
            if (JR.call(l_userInterface, :jm_getRole, []) == nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Role is null: " <> JR.str(JR.call(l_userInterface, :jm_getRole, [])) <> " Valid Roles: " <> JR.str(JR.call(p_roles, :jm_toString, [])), this, "isRoleValid()"])
                end
                throw({:jreturn, false})
            end
            l_basicUserRoleArray = JR.call(p_roles, :jm_toArray, [])
            l_size = JR.alength(l_basicUserRoleArray)
            (jloop_n76553 = fn jloop_n76553, l_index ->
              if (l_index < l_size) do
                l_nextRole = JR.aget(l_basicUserRoleArray, l_index)
                if JR.call(JR.call(JR.call(l_userInterface, :jm_getRole, []), :jm_getBasicUserRole, []), :jm_equals, [l_nextRole]) do
                    JR.call(l_userInterface, :jm_validateSession, [JR.get(this, :weblisketSession)])
                    JR.call(JR.get(this, :request), :jm_removeAttribute, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()])
                    JR.call(JR.get(this, :request), :jm_removeAttribute, [WeblisketSessionData.jstatic_REMOVABLEPASSWORD()])
                    throw({:jreturn, true})
                end
                jloop_n76553.(jloop_n76553, JR.int32(l_index + 1))
              end
            end
            jloop_n76553.(jloop_n76553, 0))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Role is not valid: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(l_userInterface, :jm_getRole, []), :jm_toString, [])])
                JR.call(l_stringBuffer, :jm_append, [" Valid Roles: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_roles, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "isRoleValid()"])
            end
            throw({:jreturn, false})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "isRoleValid()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_isRoleValid(this, a1, a2, a3), do: JR.scall(TagHelper, :jm_isRoleValid, [this, a1, a2, a3])
end


