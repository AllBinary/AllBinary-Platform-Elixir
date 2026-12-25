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
# package org.allbinary.midlet

defmodule AllBinaryMidlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MIDlet
  def jinterfaces(), do: [CommandListener]
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDisplay), do: Displayable
  def jparam_type(:jm_setStartStateHashtable), do: ABHashtable
  def jparam_type(_), do: nil

def jstatic_NULL_ALLBINARY_MIDLET(), do: JR.static_get(__MODULE__, :NULL_ALLBINARY_MIDLET, fn -> nil end)
  def jstatic_set_NULL_ALLBINARY_MIDLET(value), do: JR.static_put(__MODULE__, :NULL_ALLBINARY_MIDLET, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ALLBINARY_MIDLET, fn -> jstatic_set_NULL_ALLBINARY_MIDLET(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :SET_DISPLAY, nil)
    JR.put(this, :SETTING_, nil)
    JR.put(this, :_DISPLAY_, nil)
    JR.put(this, :SETTING_NO_TITLE, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :midletDestroyed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :SET_DISPLAY, "setDisplay")
        JR.rput(this, :SETTING_, "Setting: ")
        JR.rput(this, :_DISPLAY_, " Display: ")
        JR.rput(this, :SETTING_NO_TITLE, "Setting: No Title, Display: ")
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            AllBinaryMidlet.jstatic_set_NULL_ALLBINARY_MIDLET(AllBinaryMidlet.jnew())
        end
        throw({:jreturn, AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET()})
    end)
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
      MIDlet.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, "AllBinaryMidlet::AllBinaryMidlet"])
    end)
  end


  def jm_setDisplay(this, p_newDisplay) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :title, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        if (p_newDisplay != NullCanvas.jstatic_NULL_CANVAS()) do
            JR.lset(f, :title, JR.call(p_newDisplay, :jm_getTitle, []))
            if (JR.lget(f, :title) == nil) do
                JR.lset(f, :title, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :SETTING_)]), :jm_append, [(JR.lget(f, :title) || "No Title")]), :jm_append, [JR.get(this, :_DISPLAY_)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_newDisplay])]), :jm_toString, []), this, JR.get(this, :SET_DISPLAY)])
        end
        l_display = JR.call(this, :jm_getDisplay, [])
        JR.call(l_display, :jm_setCurrent, [p_newDisplay])
    end)
  end


  def jm_getDisplay(this) do
    _ = this
    MidpDisplay.jm_getDisplay(this)
  end


  def jm_getCurrentDisplayable(this) do
    _ = this
    JR.call(MidpDisplay.jm_getDisplay(this), :jm_getCurrent, [])
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :midletDestroyed, p_destroyed)
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MIDlet, :jm_setDestroyed, [this, a1])


  def jm_isDestroyed(this) do
    _ = this
    JR.get(this, :midletDestroyed)
  end


  def jm_startApp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_pauseApp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_destroyAppInRunnable(this, p_unconditional, p_isProgress) when is_boolean(p_unconditional) and is_boolean(p_isProgress) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_destroyAppInRunnable(this, a1, a2), do: JR.scall(MIDlet, :jm_destroyAppInRunnable, [this, a1, a2])


  def jm_destroyApp(this, p_unconditional) when is_boolean(p_unconditional) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "AllBinaryMidlet::destroyApp"
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, l_METHOD_NAME])
            PreLogUtil.jm_put(Memory.jm_getInfo(), this, l_METHOD_NAME)
            JR.call(this, :jm_setDestroyed, [true])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_destroyApp(this, a1), do: JR.scall(MIDlet, :jm_destroyApp, [this, a1])


  def jm_setStartStateHashtable(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_hashtable])]), :jm_toString, []), this, "setStartStateHashtable"])
        JR.rput(this, :hashtable, p_hashtable)
    end)
  end


  def jm_getStartStateHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :hashtable)])]), :jm_toString, []), this, "getStartStateHashtable"])
        throw({:jreturn, JR.get(this, :hashtable)})
    end)
  end


  def jm_getCurrentStateHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getStateHashtable"])
        throw({:jreturn, JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)})
    end)
  end


  def jm_commandAction(this, p_command, p_displayable) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


