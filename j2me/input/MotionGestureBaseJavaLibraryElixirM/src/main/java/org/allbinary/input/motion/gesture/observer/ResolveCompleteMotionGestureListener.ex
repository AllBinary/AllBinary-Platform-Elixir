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
# package org.allbinary.input.motion.gesture.observer

defmodule ResolveCompleteMotionGestureListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CompleteMotionGestureListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureCompleted), do: BasicArrayList
  def jparam_type(_), do: nil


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
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, ["MotionGesture to CompleteMotionGesture Reciever", this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        JR.call(CompleteMotionGestureInputEventHandler.jm_getInstance(), :jm_addListener, [GameKeyFromMotionGestureEventListener.jnew()])
    end)
  end


  def jm_onMotionGestureCompleted(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_configuration = MotionGestureConfigurationFactory.jm_getInstance()
        l_commandActionsList = JR.call(l_configuration, :jm_getAssociateCommandActionsList, [])
        l_size = JR.call(l_commandActionsList, :jm_size, [])
        JR.lset(f, :index, JR.int32(l_size - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1, :int32) end, fn ->
            l_association = JR.aget(JR.get(l_commandActionsList, :objectArray), JR.lget(f, :index))
            if (JR.call(l_association, :jm_isMotionGestureArrayEquals, [p_list]) == true) do
                l_completeMotionGestureInputEvent = JR.call(l_association, :jm_getCommandAction, [])
                JR.call(CompleteMotionGestureInputEventHandler.jm_getInstance(), :jm_fireEvent, [l_completeMotionGestureInputEvent])
                throw(:jbreak)
            end
        end)
    end)
  end
end


