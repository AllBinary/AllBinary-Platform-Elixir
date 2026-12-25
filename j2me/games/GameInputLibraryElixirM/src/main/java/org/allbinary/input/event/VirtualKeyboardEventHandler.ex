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
# package org.allbinary.input.event

defmodule VirtualKeyboardEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_gameKeyEventHandler(), do: JR.static_get(__MODULE__, :gameKeyEventHandler, fn -> nil end)
  def jstatic_set_gameKeyEventHandler(value), do: JR.static_put(__MODULE__, :gameKeyEventHandler, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :gameKeyEventHandler, fn -> jstatic_set_gameKeyEventHandler(VirtualKeyboardEventHandler.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SHOW_EVENT, nil)
    JR.put(this, :HIDE_EVENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SHOW_EVENT, VirtualKeyboardEvent.jnew(JR.get(BooleanFactory.jm_getInstance(), :TRUE)))
        JR.rput(this, :HIDE_EVENT, VirtualKeyboardEvent.jnew(JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
      BasicEventHandler.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler()
  end


  def jm_process(this, p_eventObject, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_virtualKeyboardEventListenerInterface = p_eventListenerInterface
        JR.call(l_virtualKeyboardEventListenerInterface, :jm_onVirtualKeyboardEvent, [p_eventObject])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            J.Thread.jm_sleep(120)
            JR.call(this, :jm_fireEvent, [JR.get(this, :SHOW_EVENT)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "open", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            J.Thread.jm_sleep(120)
            JR.call(this, :jm_fireEvent, [JR.get(this, :HIDE_EVENT)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CLOSE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


