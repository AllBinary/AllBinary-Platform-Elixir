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
# package org.allbinary.input.automation.InputAutomationJFrame

defmodule InputAutomationJFrame_Anon_create_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputAutomationBundleActivatorListenerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_inputAutomationBundleActivatorListenerInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationBundleActivatorListenerInterface)
    this
  end

  def jinit(this, p_inputAutomationBundleActivatorListenerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ARunnable.jinit(this)
        InputAutomationJFrame_Anon_create_1.jinitfields(this)
        JR.rput(this, :inputAutomationBundleActivatorListenerInterface, p_inputAutomationBundleActivatorListenerInterface)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            JR.call(l_logUtil, :jm_putF, ["Running", this, JR.get(l_commonStrings, :RUN)])
            InputAutomationJFrame.jstatic_set_INPUTAUTOMATION_JFRAME(InputAutomationJFrame.jnew())
            JR.call(InputRobotFactory.jm_getInstance(), :jm_addListener, [InputAutomationJFrame.jm_getInstance()])
            if (JR.get(this, :inputAutomationBundleActivatorListenerInterface) != nil) do
                JR.call(JR.get(this, :inputAutomationBundleActivatorListenerInterface), :jm_registerAsService, [])
                JR.call(JR.get(this, :inputAutomationBundleActivatorListenerInterface), :jm_useServices, [])
            end
            JR.call(InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME(), :jm_setVisible, [true])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


