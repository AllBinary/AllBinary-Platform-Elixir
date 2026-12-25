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
# package org.allbinary.logic.communication.smtp.event.handler.factory

defmodule UserEmailEventHandlerSingletons do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(UserEmailEventHandlerSingletons.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :userEmailEventHandlerHashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :userEmailEventHandlerHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    UserEmailEventHandlerSingletons.jstatic_instance()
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
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_userEmailEventNameData, p_userInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
        end
        l_userEmailEventHandler = JR.call(JR.get(this, :userEmailEventHandlerHashMap), :jm_get, [p_userEmailEventNameData])
        if (l_userEmailEventHandler == nil) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating New Named UserEmailEventHandler", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            l_newUserEmailEventHandler = UserEmailEventHandler.jnew()
            l_vector = EmailEventHandlerUtil.jm_getUserEmailEventListenerVector(p_abeClientInformation, p_userEmailEventNameData, p_userInterface)
            JR.call(l_newUserEmailEventHandler, :jm_addListener, [l_vector])
            JR.call(l_newUserEmailEventHandler, :jm_addListener, [LogUserEmailEventListenerModule.jnew()])
            JR.call(JR.get(this, :userEmailEventHandlerHashMap), :jm_put, [p_userEmailEventNameData, l_newUserEmailEventHandler])
            throw({:jreturn, l_newUserEmailEventHandler})
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Returning existing UserEmailEventHandler", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            throw({:jreturn, l_userEmailEventHandler})
        end
    end)
  end
end


