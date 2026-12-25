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

defmodule Email do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [EmailInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_DEBUG(), do: "mail.debug"
  def jstatic_set_DEBUG(value), do: JR.static_put(__MODULE__, :DEBUG, value)
def jstatic_SMTP_HOST(), do: "mail.smtp.host"
  def jstatic_set_SMTP_HOST(value), do: JR.static_put(__MODULE__, :SMTP_HOST, value)
def jstatic_SMTP_PORT(), do: "mail.smtp.port"
  def jstatic_set_SMTP_PORT(value), do: JR.static_put(__MODULE__, :SMTP_PORT, value)
def jstatic_SMTP_USER(), do: "mail.smtp.user"
  def jstatic_set_SMTP_USER(value), do: JR.static_put(__MODULE__, :SMTP_USER, value)
def jstatic_SMTP_RETURN_ADDRESS(), do: "mail.from"
  def jstatic_set_SMTP_RETURN_ADDRESS(value), do: JR.static_put(__MODULE__, :SMTP_RETURN_ADDRESS, value)
def jstatic_SMTP_LOCAL_HOST(), do: "mail.smtp.localhost"
  def jstatic_set_SMTP_LOCAL_HOST(value), do: JR.static_put(__MODULE__, :SMTP_LOCAL_HOST, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :msg, nil)
    JR.put(this, :properties, nil)
    JR.put(this, :bs, nil)
    JR.put(this, :isDebug, false)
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


  def jnew(p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase) when (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase)
    this
  end

  def jinit(this, p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase) when (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :isDebug, false)
        JR.call(this, :jm_init, [p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase])
    end)
  end


  def jnew(p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase, p_isDebug) when (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) and is_boolean(p_isDebug) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase, p_isDebug)
    this
  end

  def jinit(this, p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase, p_isDebug) when (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) and is_boolean(p_isDebug) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :isDebug, p_isDebug)
        JR.call(this, :jm_init, [p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase])
    end)
  end


  def jm_init(this, p_from, p_to, p_subject, p_server, p_textBody, p_htmlAttachment, p_contentBase) when (is_binary(p_from) or is_nil(p_from)) and (is_binary(p_to) or is_nil(p_to)) and (is_binary(p_subject) or is_nil(p_subject)) and (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_textBody) or is_nil(p_textBody)) and (is_binary(p_htmlAttachment) or is_nil(p_htmlAttachment)) and (is_binary(p_contentBase) or is_nil(p_contentBase)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            l_mimeBodyParts = JR.anew((if !JR.call(l_stringValidationUtil, :jm_isEmpty, [p_htmlAttachment]), do: 2, else: 1), nil)
            JR.aset(l_mimeBodyParts, 0, MimeBodyPart.jnew())
            JR.call(JR.aget(l_mimeBodyParts, 0), :jm_setText, [p_textBody])
            if !JR.call(l_stringValidationUtil, :jm_isEmpty, [p_htmlAttachment]) do
                l_internetHeaders = InternetHeaders.jnew()
                JR.call(l_internetHeaders, :jm_addHeader, ["Content-Type", "text/html"])
                if !JR.call(l_stringValidationUtil, :jm_isEmpty, [p_contentBase]) do
                    JR.call(l_internetHeaders, :jm_addHeader, ["Content-Base", p_contentBase])
                end
                JR.aset(l_mimeBodyParts, 1, MimeBodyPart.jnew(l_internetHeaders, JR.call(p_htmlAttachment, :jm_getBytes, [])))
            end
            JR.call(this, :jm_init, [p_server, nil, JR.afrom([InternetAddress.jnew(p_from)]), JR.afrom([InternetAddress.jnew(p_to)]), nil, nil, p_subject, l_mimeBodyParts])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "emailConstructor", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_init(this, p_server, p_authenticator, p_addresses_from, p_addresses_to, p_addresses_cc, p_addresses_bcc, p_subject, p_mimeBodyParts) when (is_binary(p_server) or is_nil(p_server)) and (is_binary(p_subject) or is_nil(p_subject)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :properties, J.Properties.jnew())
        JR.call(JR.get(this, :properties), :jm_put, [Email.jstatic_SMTP_HOST(), p_server])
        try do
            l_hostName = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_hostName]) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Unable to get HostName so using fake", this, "init()"])
                end
                JR.call(JR.get(this, :properties), :jm_put, [Email.jstatic_SMTP_LOCAL_HOST(), "FakeHostName"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Continuing on Exception: Unable to get HostName", this, "init()", JR.lget(f, :e)])
            end
            JR.call(JR.get(this, :properties), :jm_put, [Email.jstatic_SMTP_LOCAL_HOST(), "FakeHostName"])
                    true -> throw({:jexception, jexception})
                end
        end
        if JR.get(this, :isDebug) do
            JR.call(JR.get(this, :properties), :jm_put, [Email.jstatic_DEBUG(), "true"])
        end
        l_session = Session.jm_getInstance(JR.get(this, :properties), p_authenticator)
        if JR.get(this, :isDebug) do
            JR.call(l_session, :jm_setDebug, [true])
            JR.rput(this, :bs, J.ByteArrayOutputStream.jnew())
            l_printStream = J.PrintStream.jnew(JR.get(this, :bs))
            JR.call(l_session, :jm_setDebugOut, [l_printStream])
        end
        JR.rput(this, :msg, MimeMessage.jnew(l_session))
        JR.call(JR.get(this, :msg), :jm_addFrom, [p_addresses_from])
        JR.call(JR.get(this, :msg), :jm_setRecipients, [JR.get(J.Message.jstatic_RecipientType(), :TO), p_addresses_to])
        JR.call(JR.get(this, :msg), :jm_setRecipients, [JR.get(J.Message.jstatic_RecipientType(), :CC), p_addresses_cc])
        JR.call(JR.get(this, :msg), :jm_setRecipients, [JR.get(J.Message.jstatic_RecipientType(), :BCC), p_addresses_bcc])
        JR.call(JR.get(this, :msg), :jm_setSubject, [p_subject])
        l_mimeMultipart = MimeMultipart.jnew()
        (jloop_n76263 = fn jloop_n76263, l_i ->
          if (l_i < JR.alength(p_mimeBodyParts)) do
            JR.call(l_mimeMultipart, :jm_addBodyPart, [JR.aget(p_mimeBodyParts, l_i)])
            jloop_n76263.(jloop_n76263, JR.int32(l_i + 1))
          end
        end
        jloop_n76263.(jloop_n76263, 0))
        JR.call(JR.get(this, :msg), :jm_setContent, [l_mimeMultipart])
    end)
  end


  def jm_getMimeMessage(this) do
    _ = this
    JR.get(this, :msg)
  end


  def jm_getDebugInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :isDebug) do
            throw({:jreturn, "More Logging Before This To Standard Out: " <> JR.str(JR.new_string(JR.call(JR.get(this, :bs), :jm_toString, [])))})
        else
            throw({:jreturn, "Debugging Is Off"})
        end
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "\nHashMap: " <> JR.str(JR.call(JR.call(this, :jm_toHashMap, []), :jm_toString, []))})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_hashMap, :jm_put, [EmailData.jstatic_SERVER(), JR.call(JR.get(this, :properties), :jm_get, [Email.jstatic_SMTP_HOST()])])
            JR.lset(f, :addresses, JR.call(JR.get(this, :msg), :jm_getFrom, []))
            if (JR.lget(f, :addresses) != nil) do
                (jloop_n77081 = fn jloop_n77081, l_index ->
                  if (l_index < JR.alength(JR.lget(f, :addresses))) do
                    JR.call(l_hashMap, :jm_put, [EmailData.jstatic_FROM(), JR.call(JR.aget(JR.lget(f, :addresses), l_index), :jm_toString, [])])
                    jloop_n77081.(jloop_n77081, JR.int32(l_index + 1))
                  end
                end
                jloop_n77081.(jloop_n77081, 0))
            end
            JR.lset(f, :addresses, JR.call(JR.get(this, :msg), :jm_getRecipients, [JR.get(J.Message.jstatic_RecipientType(), :TO)]))
            if (JR.lget(f, :addresses) != nil) do
                (jloop_n77320 = fn jloop_n77320, l_index ->
                  if (l_index < JR.alength(JR.lget(f, :addresses))) do
                    JR.call(l_hashMap, :jm_put, [EmailData.jstatic_TO(), JR.call(JR.aget(JR.lget(f, :addresses), l_index), :jm_toString, [])])
                    jloop_n77320.(jloop_n77320, JR.int32(l_index + 1))
                  end
                end
                jloop_n77320.(jloop_n77320, 0))
            end
            JR.lset(f, :addresses, JR.call(JR.get(this, :msg), :jm_getRecipients, [JR.get(J.Message.jstatic_RecipientType(), :CC)]))
            if (JR.lget(f, :addresses) != nil) do
                (jloop_n77559 = fn jloop_n77559, l_index ->
                  if (l_index < JR.alength(JR.lget(f, :addresses))) do
                    JR.call(l_hashMap, :jm_put, [EmailData.jstatic_CC(), JR.call(JR.aget(JR.lget(f, :addresses), l_index), :jm_toString, [])])
                    jloop_n77559.(jloop_n77559, JR.int32(l_index + 1))
                  end
                end
                jloop_n77559.(jloop_n77559, 0))
            end
            JR.lset(f, :addresses, JR.call(JR.get(this, :msg), :jm_getRecipients, [JR.get(J.Message.jstatic_RecipientType(), :BCC)]))
            if (JR.lget(f, :addresses) != nil) do
                (jloop_n77798 = fn jloop_n77798, l_index ->
                  if (l_index < JR.alength(JR.lget(f, :addresses))) do
                    JR.call(l_hashMap, :jm_put, [EmailData.jstatic_BCC(), JR.call(JR.aget(JR.lget(f, :addresses), l_index), :jm_toString, [])])
                    jloop_n77798.(jloop_n77798, JR.int32(l_index + 1))
                  end
                end
                jloop_n77798.(jloop_n77798, 0))
            end
            JR.call(l_hashMap, :jm_put, [EmailData.jstatic_SUBJECT(), JR.call(JR.get(this, :msg), :jm_getSubject, [])])
            l_mimeMultipart = JR.call(JR.get(this, :msg), :jm_getContent, [])
            if (l_mimeMultipart != nil) do
                (jloop_n78087 = fn jloop_n78087, l_index ->
                  if (l_index < JR.call(l_mimeMultipart, :jm_getCount, [])) do
                    l_content = JR.call(JR.call(l_mimeMultipart, :jm_getBodyPart, [l_index]), :jm_getContent, [])
                    JR.call(l_hashMap, :jm_put, [EmailData.jstatic_CONTENT(), l_content])
                    jloop_n78087.(jloop_n78087, JR.int32(l_index + 1))
                  end
                end
                jloop_n78087.(jloop_n78087, 0))
            end
            throw({:jreturn, l_hashMap})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "toHashMap()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, EmailData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))
        throw({:jreturn, l_node})
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end
end


