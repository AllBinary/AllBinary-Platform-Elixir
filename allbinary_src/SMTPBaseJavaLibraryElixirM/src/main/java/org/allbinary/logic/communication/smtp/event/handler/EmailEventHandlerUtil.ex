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
# package org.allbinary.logic.communication.smtp.event.handler

defmodule EmailEventHandlerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getUserEmailEventListenerVector, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(EmailEventHandlerUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    EmailEventHandlerUtil.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getEventHandler(this, p_abeClientInformation, p_userEmailEventNameData, p_userVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Returning UserEmailEventHandler for "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_userVector, :jm_size, [])])
            JR.call(l_stringBuffer, :jm_append, [" users."])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getEventHandler"])
        end
        l_userEmailEventHandler = UserEmailEventHandler.jnew()
        JR.call(l_userEmailEventHandler, :jm_addListener, [LogUserEmailEventListenerModule.jnew()])
        l_size = JR.call(p_userVector, :jm_size, [])
        (jloop_n71460 = fn jloop_n71460, l_index ->
          if (l_index < l_size) do
            l_userInterface = JR.call(p_userVector, :jm_get, [l_index])
            l_vector = EmailEventHandlerUtil.jm_getUserEmailEventListenerVector(p_abeClientInformation, p_userEmailEventNameData, l_userInterface)
            JR.call(l_userEmailEventHandler, :jm_addListener, [l_vector])
            jloop_n71460.(jloop_n71460, JR.int32(l_index + 1))
          end
        end
        jloop_n71460.(jloop_n71460, 0))
        throw({:jreturn, l_userEmailEventHandler})
    end)
  end


  def jm_getUserEmailEventListenerVector(p_abeClientInformation, p_userEmailEventNameData, p_userInterface) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_userConfigurationInterface = JR.call(p_userInterface, :jm_getUserConfigurationInterface, [])
        l_userEmailConfigurationInterface = JR.call(l_userConfigurationInterface, :jm_getUserEmailConfigurationInterface, [])
        l_userEmailEventsConfigurationInterface = JR.call(l_userEmailConfigurationInterface, :jm_getUserEmailEventsConfigurationInterface, [])
        l_userEmailEventListenerInterface = JR.call(l_userEmailEventsConfigurationInterface, :jm_getEventListener, [p_abeClientInformation, p_userEmailEventNameData, p_userInterface])
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [l_userEmailEventListenerInterface])
        throw({:jreturn, l_vector})
    end)
  end
end


