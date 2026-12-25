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
# package org.allbinary.logic.communication.smtp

defmodule AbEmail do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [EmailInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :email, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_server, p_from, p_to, p_subject, p_textBody, p_htmlAttachment, p_contentBase) when (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_server, p_from, p_to, p_subject, p_textBody, p_htmlAttachment, p_contentBase)
    this
  end

  def jinit(this, p_server, p_from, p_to, p_subject, p_textBody, p_htmlAttachment, p_contentBase) when (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
            JR.rput(this, :email, Email.jnew(p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase, true))
        else
            JR.rput(this, :email, Email.jnew(p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase))
        end
    end)
  end


  def jm_getMimeMessage(this) do
    _ = this
    JR.call(JR.get(this, :email), :jm_getMimeMessage, [])
  end


  def jm_getDebugInfo(this) do
    _ = this
    JR.call(JR.get(this, :email), :jm_getDebugInfo, [])
  end


  def jm_log(this) do
    _ = this
    JR.call(JR.get(this, :email), :jm_log, [])
  end


  def jm_toHashMap(this) do
    _ = this
    JR.call(JR.get(this, :email), :jm_toHashMap, [])
  end


  def jm_toXmlNode(this, p_document) do
    _ = this
    JR.call(JR.get(this, :email), :jm_toXmlNode, [p_document])
  end


  def jm_getEmail(this) do
    _ = this
    JR.get(this, :email)
  end


  def jm_toXmlDoc(this) do
    _ = this
    JR.call(JR.get(this, :email), :jm_toXmlDoc, [])
  end
end


