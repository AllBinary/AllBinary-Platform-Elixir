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
# package org.allbinary.input.automation.module.generic

defmodule InputAutomationGenericModuleServiceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InputAutomationModuleServiceFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_inputAutomationGenericModuleServiceFactory(), do: JR.static_get(__MODULE__, :inputAutomationGenericModuleServiceFactory, fn -> nil end)
  def jstatic_set_inputAutomationGenericModuleServiceFactory(value), do: JR.static_put(__MODULE__, :inputAutomationGenericModuleServiceFactory, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :inputAutomationGenericModuleServiceFactory, fn -> jstatic_set_inputAutomationGenericModuleServiceFactory(InputAutomationGenericModuleServiceFactory.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InputAutomationModuleServiceFactory.jinit(this)
      jinitfields(this)
        try do
            l_inputAutomationModuleInterfaceArray = JR.anew(1, nil)
            JR.aset(l_inputAutomationModuleInterfaceArray, 0, GenericModuleFactory.jnew())
            JR.call(this, :jm_setInputAutomationModuleInterfaceArray, [l_inputAutomationModuleInterfaceArray])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory()
  end
end


