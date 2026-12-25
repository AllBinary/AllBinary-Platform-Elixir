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
# package org.allbinary.logic.communication.smtp.event

defmodule EmailEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: EventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :emailInfo, nil)
    JR.put(this, :userEmailEventNameData, nil)
    JR.put(this, :attempts, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_emailEventHandler, p_userEmailEventNameData, p_emailInfo, p_attempts) when is_integer(p_attempts) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_emailEventHandler, p_userEmailEventNameData, p_emailInfo, p_attempts)
    this
  end

  def jinit(this, p_emailEventHandler, p_userEmailEventNameData, p_emailInfo, p_attempts) when is_integer(p_attempts) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        EventObject.jinit(this, p_emailEventHandler)
        EmailEvent.jinitfields(this)
        JR.rput(this, :userEmailEventNameData, p_userEmailEventNameData)
        JR.rput(this, :emailInfo, p_emailInfo)
    end)
  end


  def jm_getEmailInfo(this) do
    _ = this
    JR.get(this, :emailInfo)
  end


  def jm_getAttempts(this) do
    _ = this
    JR.get(this, :attempts)
  end


  def jm_setAttempts(this, p_attempts) when is_integer(p_attempts) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :attempts, p_attempts)
    end)
  end

  def jm_setAttempts(this, a1), do: JR.scall(EventObject, :jm_setAttempts, [this, a1])


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["EmailEvent Log: \n"])
        JR.call(l_stringBuffer, :jm_append, ["Event Name: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :userEmailEventNameData), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getEmailInfo, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nNumber of Attempts: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getAttempts, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


