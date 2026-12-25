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
# package org.allbinary.logic.communication.smtp.email

defmodule NewPasswordEmail do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :userInterface, nil)
    JR.put(this, :newPassword, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_abeClientInformation, p_userInterface, p_newPassword) when (is_binary(p_newPassword) or is_nil(p_newPassword)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_userInterface, p_newPassword)
    this
  end

  def jinit(this, p_abeClientInformation, p_userInterface, p_newPassword) when (is_binary(p_newPassword) or is_nil(p_newPassword)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :userInterface, p_userInterface)
        JR.rput(this, :newPassword, p_newPassword)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_notifyStoreAdmin(this)
        __MODULE__.jm_notifyUser(this)
    end)
  end


  def jm_notifyStoreAdmin(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["notifyStoreAdmin", this, "notifyStoreAdmin"])
            end
            l_emailSubject = "New Password For User: " <> JR.str(JR.call(JR.get(this, :userInterface), :jm_getUserName, []))
            l_emailBody = "New Password: " <> JR.str(JR.get(this, :newPassword))
            l_basicEmailInfo = AdminEmailInfo.jnew(l_emailSubject, l_emailBody)
            l_emailInfo = EmailInfo.jnew(l_basicEmailInfo)
            l_adminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_NEWPASSWORD()])
            JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_NEWPASSWORD(), l_emailInfo])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "emailAdmin", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_notifyUser(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Email User", this, "notifyUser()"])
            end
            l_subject = "New Password"
            l_body = "New Password: " <> JR.str(JR.get(this, :newPassword))
            l_basicEmailInfo = AdminEmailInfo.jnew(l_subject, l_body)
            l_emailInfo = EmailInfo.jnew(l_basicEmailInfo)
            l_userEmailEventHandler = JR.call(UserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_NEWPASSWORD(), JR.get(this, :userInterface)])
            JR.call(l_userEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_NEWPASSWORD(), l_emailInfo])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "notifyUser", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


