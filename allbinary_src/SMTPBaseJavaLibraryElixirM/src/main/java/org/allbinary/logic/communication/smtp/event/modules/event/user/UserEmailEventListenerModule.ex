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
# package org.allbinary.logic.communication.smtp.event.modules.event.user

defmodule UserEmailEventListenerModule do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UserEmailEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEmailSendFailure), do: EmailEvent
  def jparam_type(:jm_onEmailSendRequest), do: EmailEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :userInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_userInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userInterface)
    this
  end

  def jinit(this, p_userInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userInterface, p_userInterface)
    end)
  end


  def jm_onEmailSendFailure(this, p_emailEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_to = JR.call(JR.get(this, :userInterface), :jm_getSecondaryEmail, [])
        l_email = BasicEmail.jnew(JR.call(p_emailEvent, :jm_getEmailInfo, []), l_to)
        JR.call(EmailQueueFactory.jm_getInstance(), :jm_offer, [JR.call(l_email, :jm_getEmail, [])])
    end)
  end


  def jm_onEmailSendRequest(this, p_emailEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Add Email To Que For Sending: " <> JR.str(JR.call(p_emailEvent, :jm_toString, [])), this, "onEmailSendRequest"])
        end
        l_to = JR.call(JR.get(this, :userInterface), :jm_getMainEmail, [])
        l_email = BasicEmail.jnew(JR.call(p_emailEvent, :jm_getEmailInfo, []), l_to)
        JR.call(EmailQueueFactory.jm_getInstance(), :jm_offer, [JR.call(l_email, :jm_getEmail, [])])
    end)
  end
end


