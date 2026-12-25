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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule MouseInputAutomationProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_process, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        nil
    end)
  end


  def jm_process(p_mouseActionScriptInputInterface) do
    JR.method(fn ->
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Start - Processing Mouse Input at: "]), :jm_append, [JR.call(JR.call(p_mouseActionScriptInputInterface, :jm_getPoint, []), :jm_toString, [])]), :jm_append, [" clicks: "]), :jm_appendint, [JR.call(p_mouseActionScriptInputInterface, :jm_getButtonClicks, [])]), :jm_toString, []), "MouseInputAutomationProcessor", JR.get(l_commonStrings, :PROCESS)])
        l_inputRobotInterface = JR.call(p_mouseActionScriptInputInterface, :jm_getInputRobotInterface, [])
        if ((JR.get(JR.call(p_mouseActionScriptInputInterface, :jm_getPoint, []), :x) != -1) && (JR.get(JR.call(p_mouseActionScriptInputInterface, :jm_getPoint, []), :y) != -1)) do
            JR.call(l_inputRobotInterface, :jm_mouseMove, [JR.call(p_mouseActionScriptInputInterface, :jm_getPoint, [])])
        end
        J.Thread.jm_sleep(JR.call(p_mouseActionScriptInputInterface, :jm_getTime, []))
        if (JR.call(p_mouseActionScriptInputInterface, :jm_getButtonClicks, []) != 0) do
            JR.call(l_inputRobotInterface, :jm_mousePress, [JR.call(p_mouseActionScriptInputInterface, :jm_getButtonClicks, [])])
            J.Thread.jm_sleep(JR.call(p_mouseActionScriptInputInterface, :jm_getTime, []))
            JR.call(l_inputRobotInterface, :jm_mouseRelease, [JR.call(p_mouseActionScriptInputInterface, :jm_getButtonClicks, [])])
        end
        J.Thread.jm_sleep(JR.call(p_mouseActionScriptInputInterface, :jm_getTime, []))
    end)
  end
end


