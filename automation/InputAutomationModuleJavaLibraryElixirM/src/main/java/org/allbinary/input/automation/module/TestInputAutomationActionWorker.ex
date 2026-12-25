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
# package org.allbinary.input.automation.module

defmodule TestInputAutomationActionWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractInputAutomationWorker
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :sleep, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_sleep, p_inputAutomationActionInterface, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface) when is_integer(p_sleep) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sleep, p_inputAutomationActionInterface, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface)
    this
  end

  def jinit(this, p_sleep, p_inputAutomationActionInterface, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface) when is_integer(p_sleep) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbstractInputAutomationWorker.jinit(this, p_inputAutomationActionInterface)
        TestInputAutomationActionWorker.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["BasicTestAttackWorder", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.put(this, :sleep, p_sleep)
    end)
  end


  def jm_processBetweenWorkers(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.Thread.jm_sleep(2000)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        l_hashtable = JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [])
        l_set = JR.call(l_hashtable, :jm_keySet, [])
        l_inputTypeNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_inputTypeNameArray)
        (jloop_n71675 = fn jloop_n71675, l_index ->
          if (l_index < l_size) do
            l_inputTypeNameString = JR.aget(l_inputTypeNameArray, l_index)
            l_robot = JR.call(l_hashtable, :jm_get, [l_inputTypeNameString])
            if (JR.get(this, :sleep) > 0) do
                J.Thread.jm_sleep(JR.get(this, :sleep))
            end
            jloop_n71675.(jloop_n71675, JR.int32(l_index + 1))
          end
        end
        jloop_n71675.(jloop_n71675, 0))
    end)
  end
end


