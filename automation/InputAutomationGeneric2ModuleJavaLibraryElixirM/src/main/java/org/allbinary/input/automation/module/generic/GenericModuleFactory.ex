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

defmodule GenericModuleFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractInputAutomationFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> nil end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NAME, fn -> jstatic_set_NAME("Generic" <> JR.str(InputAutomationModuleData.jstatic_MODULE_NAME_END())) end)
    end)
    nil
  end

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
        AbstractInputAutomationFactory.jinit(this, GenericModuleFactory.jstatic_NAME(), GenericModuleConfigurationJPanel.jnew())
        GenericModuleFactory.jinitfields(this)
    end)
  end


  def jm_getInstance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_genericProfile = JR.call((JR.call(this, :jm_getConfigurationJPanel, [])), :jm_getSelectedGenericProfile, [])
        l_inputAutomationActionInterface = GenericInputAutomationAction.jnew()
        throw({:jreturn, GenericInputAutomationWorker.jnew(l_inputAutomationActionInterface, l_genericProfile, NoMotionRectangleConstraints.jnew(), NoImageComparatorConstraints.jnew())})
    end)
  end
end


