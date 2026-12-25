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
# package org.allbinary.game.input

defmodule CompleteMotionGestureInputEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jinterfaces(), do: [CompleteMotionGestureInputInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setMotionGestureInput), do: MotionGestureInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :motionGestureInput, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance(), :NO_MOTION))
    nil
  end


  def jnew(p_name, p_motionGestureInput) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_motionGestureInput)
    this
  end

  def jinit(this, p_name, p_motionGestureInput) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_motionGestureInput)
        CompleteMotionGestureInputEvent.jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        try do
            JR.call(this, :jm_setMotionGestureInput, [p_motionGestureInput])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "InputToGameKeyEventAction", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end

  def jm_setName(this, a1), do: JR.scall(AllBinaryEventObject, :jm_setName, [this, a1])


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setMotionGestureInput(this, p_motionGestureInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :motionGestureInput, p_motionGestureInput)
    end)
  end


  def jm_getMotionGestureInput(this) do
    _ = this
    JR.get(this, :motionGestureInput)
  end
end


