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
# package org.allbinary.input.motion.button

defmodule TouchButtonInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JavaInput
  def jinterfaces(), do: [GameKeyEventSourceInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: InputToGameKeyMapping
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :TOUCH_BUTTON_SOURCE_ID, 0)
    JR.put(this, :gameKeyEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        JR.put(this, :TOUCH_BUTTON_SOURCE_ID, JR.get(JR.get(this, :gameKeyEventFactory), :TOUCH_BUTTON_SOURCE_ID))
        JR.rput(this, :gameKeyEvent, GameKeyEvent.jstatic_NONE())
    nil
  end


  def jnew(p_id, p_name) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name)
    this
  end

  def jinit(this, p_id, p_name) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JavaInput.jinit(this, p_id, p_name)
        TouchButtonInput.jinitfields(this)
        l_inputFactory = InputFactory.jm_getInstance()
        JR.call(l_inputFactory, :jm_add, [JR.call(this, :jm_getId, []), this])
    end)
  end


  def jm_update(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(p_inputToGameKeyMapping, :jm_getInstance, [JR.call(this, :jm_getId, [])])
            JR.rput(this, :gameKeyEvent, JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, l_gameKey]))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    JR.get(this, :TOUCH_BUTTON_SOURCE_ID)
  end


  def jm_getGameKeyEvent(this) do
    _ = this
    JR.get(this, :gameKeyEvent)
  end
end


