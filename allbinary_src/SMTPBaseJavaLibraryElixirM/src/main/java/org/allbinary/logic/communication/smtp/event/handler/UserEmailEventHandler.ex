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

defmodule UserEmailEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_removeListener), do: UserEmailEventListenerInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :emailVector, nil)
    JR.put(this, :emailInfo, nil)
    JR.put(this, :userEmailEventNameData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :emailVector, BasicArrayListD.jnew())
    end)
  end


  def jm_receiveEmailInfo(this, p_userEmailEventNameData, p_emailInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userEmailEventNameData, p_userEmailEventNameData)
        JR.rput(this, :emailInfo, p_emailInfo)
        JR.call(this, :jm_fireEmailEvent, [])
    end)
  end


  def jm_addListener(this, p_vector) do
    cond do
      JR.instance_of(p_vector, BasicArrayList) -> jm_addListener__LBasicArrayList_2(this, p_vector)
      true -> jm_addListener__LUserEmailEventListenerInterface_2(this, p_vector)
    end
  end

  # Java overload addListener(UserEmailEventListenerInterface emailEventListenerInterface) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_addListener__LBasicArrayList_2(this, p_vector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n68372 = fn jloop_n68372, l_index ->
          if (l_index < l_size) do
            l_userEmailEventListenerInterface = JR.call(p_vector, :jm_get, [l_index])
            JR.call(this, :jm_addListener, [l_userEmailEventListenerInterface])
            jloop_n68372.(jloop_n68372, JR.int32(l_index + 1))
          end
        end
        jloop_n68372.(jloop_n68372, 0))
    end)
  end

  def jm_addListener__LUserEmailEventListenerInterface_2(this, p_emailEventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :emailVector), :jm_add, [p_emailEventListenerInterface])
    end)
  end



  def jm_removeListener(this, p_emailEventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :emailVector), :jm_remove, [p_emailEventListenerInterface])
    end)
  end


  def jm_fireEmailEvent(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_emailEvent = EmailEvent.jnew(this, JR.get(this, :userEmailEventNameData), JR.get(this, :emailInfo), 0)
        l_size = JR.call(JR.get(this, :emailVector), :jm_size, [])
        (jloop_n68873 = fn jloop_n68873, l_index ->
          if (l_index < l_size) do
            l_emailEventListenerInterface = JR.call(JR.get(this, :emailVector), :jm_get, [l_index])
            JR.call(l_emailEventListenerInterface, :jm_onEmailSendRequest, [l_emailEvent])
            jloop_n68873.(jloop_n68873, JR.int32(l_index + 1))
          end
        end
        jloop_n68873.(jloop_n68873, 0))
    end)
  end
end


