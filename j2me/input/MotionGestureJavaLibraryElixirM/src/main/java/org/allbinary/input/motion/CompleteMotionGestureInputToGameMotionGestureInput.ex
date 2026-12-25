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
# package org.allbinary.input.motion

defmodule CompleteMotionGestureInputToGameMotionGestureInput do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CompleteMotionGestureInputToGameMotionGestureInput.jnew()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance()
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            PreLogUtil.jm_put("Compound Motion Gestures", this, JR.get(l_commonStrings, :INIT))
            l_motionGestureConfiguration = MotionGestureConfigurationFactory.jm_getInstance()
            l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :DIAGONAL_DOWN_LEFT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), DiagonalDownLeftTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :DIAGONAL_DOWN_RIGHT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :DIAGONAL_UP_LEFT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), DiagonalUpLeftTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :DIAGONAL_UP_RIGHT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :LEFT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), LeftTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :RIGHT)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), RightTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :DOWN)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), DownTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :UP)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), UpTouchInputToGameKeyEventAction.jm_getInstance()])
            JR.lset(f, :list, BasicArrayListD.jnew())
            JR.call(JR.lget(f, :list), :jm_add, [JR.get(l_touchMotionGestureFactory, :RELEASED)])
            JR.call(l_motionGestureConfiguration, :jm_addMotionGestureAction, [JR.lget(f, :list), ReleaseTouchInputToGameKeyEventAction.jm_getInstance()])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


