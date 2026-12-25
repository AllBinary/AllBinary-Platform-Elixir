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
# package org.allbinary.logic.communication.smtp.info

defmodule BasicEmailInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setEmailServerConfigurationInterface), do: EmailServerConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :subject, nil)
    JR.put(this, :textBody, nil)
    JR.put(this, :emailServerConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_subject, p_textBody) when (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_subject, p_textBody)
    this
  end

  def jinit(this, p_subject, p_textBody) when (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
        JR.rput(this, :subject, p_subject)
        JR.rput(this, :textBody, p_textBody)
    end)
  end


  def jm_getSubject(this) do
    _ = this
    JR.get(this, :subject)
  end


  def jm_getTextBody(this) do
    _ = this
    JR.get(this, :textBody)
  end


  def jm_getEmailServerConfigurationInterface(this) do
    _ = this
    JR.get(this, :emailServerConfigurationInterface)
  end


  def jm_setEmailServerConfigurationInterface(this, p_emailServerConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :emailServerConfigurationInterface, p_emailServerConfigurationInterface)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getEmailServerConfigurationInterface, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Subject: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getSubject, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nText Body: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTextBody, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


