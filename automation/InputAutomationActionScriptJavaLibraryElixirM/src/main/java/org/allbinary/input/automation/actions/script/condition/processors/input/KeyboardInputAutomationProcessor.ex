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

defmodule KeyboardInputAutomationProcessor do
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


  def jm_process(p_keyActionScriptInputInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(JR.call(p_keyActionScriptInputInterface, :jm_toString, [])), "KeyInputAutomationProcessor", JR.get(l_commonStrings, :PROCESS)])
        l_inputRobotInterface = JR.call(p_keyActionScriptInputInterface, :jm_getInputRobotInterface, [])
        l_integer = JR.call(p_keyActionScriptInputInterface, :jm_getKeyArray, [])
        if (JR.call(p_keyActionScriptInputInterface, :jm_getDelayBetweenKeys, []) == 0) do
            (jloop_n70739 = fn jloop_n70739, l_index ->
              if (l_index < JR.alength(JR.call(p_keyActionScriptInputInterface, :jm_getKeyArray, []))) do
                if JR.call(p_keyActionScriptInputInterface, :jm_isPress, []) do
                    JR.call(l_inputRobotInterface, :jm_keyPress, [JR.aget(l_integer, l_index)])
                end
                jloop_n70739.(jloop_n70739, JR.int32(l_index + 1))
              end
            end
            jloop_n70739.(jloop_n70739, 0))
            J.Thread.jm_sleep(JR.call(p_keyActionScriptInputInterface, :jm_getTime, []))
            (jloop_n70938 = fn jloop_n70938, l_index ->
              if (l_index >= 0) do
                if JR.call(p_keyActionScriptInputInterface, :jm_isRelease, []) do
                    JR.call(l_inputRobotInterface, :jm_keyRelease, [JR.aget(l_integer, l_index)])
                end
                jloop_n70938.(jloop_n70938, JR.int32(l_index - 1))
              end
            end
            jloop_n70938.(jloop_n70938, JR.int32(JR.alength(JR.call(p_keyActionScriptInputInterface, :jm_getKeyArray, [])) - 1)))
        else
            (jloop_n70280 = fn jloop_n70280, l_index ->
              if (l_index < JR.alength(JR.call(p_keyActionScriptInputInterface, :jm_getKeyArray, []))) do
                if JR.call(p_keyActionScriptInputInterface, :jm_isPress, []) do
                    JR.call(l_inputRobotInterface, :jm_keyPress, [JR.aget(l_integer, l_index)])
                end
                J.Thread.jm_sleep(JR.call(p_keyActionScriptInputInterface, :jm_getTime, []))
                if JR.call(p_keyActionScriptInputInterface, :jm_isRelease, []) do
                    JR.call(l_inputRobotInterface, :jm_keyRelease, [JR.aget(l_integer, l_index)])
                end
                l_timeHelper = TimeDelayHelper.jnew(JR.call(p_keyActionScriptInputInterface, :jm_getDelayBetweenKeys, []))
                JR.lset(f, :toLong, 0)
                JR.jwhile(fn -> (!JR.call(l_timeHelper, :jm_isTimeTNT, []) || (JR.lget(f, :toLong) > 6000)) end, fn ->
                    JR.lpostinc(f, :toLong, 1, :int32)
                    J.Thread.jm_sleep(50)
                end)
                jloop_n70280.(jloop_n70280, JR.int32(l_index + 1))
              end
            end
            jloop_n70280.(jloop_n70280, 0))
        end
    end)
  end
end


