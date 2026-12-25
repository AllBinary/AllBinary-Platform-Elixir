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
# package org.allbinary.input.automation.configuration

defmodule InputAutomationConfigurationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InputAutomationConfigurationFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :inputAutomationConfiguration, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :inputAutomationConfiguration, nil)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InputAutomationConfigurationFactory.jstatic_instance()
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


  def jm_init(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        l_INPUT_AUTOMATION_CONFIGURATION = "InputAutomationConfiguration"
        l_file = InputAutomationConfiguration.jm_getFile()
        if JR.call(l_file, :jm_isFile, []) do
            JR.call(l_logUtil, :jm_putF, ["LoadingConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, JR.get(l_commonStrings, :INIT)])
            l_jaxbContext = JAXBContext.jm_newInstance("InputAutomationConfiguration")
            l_unmarshaller = JR.call(l_jaxbContext, :jm_createUnmarshaller, [])
            l_root = JR.call(l_unmarshaller, :jm_unmarshal, [StreamSource.jnew(FileInputStream.jnew(l_file)), "InputAutomationConfiguration"])
            JR.rput(this, :inputAutomationConfiguration, JR.call(l_root, :jm_getValue, []))
            l_inputAutomationModuleConfigurationList = JR.call(JR.get(this, :inputAutomationConfiguration), :jm_getInputAutomationModuleConfigurationList, [])
            JR.call(l_logUtil, :jm_putF, ["isInstalled: " <> JR.str(JR.call(JR.get(this, :inputAutomationConfiguration), :jm_isInstalled, [])) <> " inputAutomationModuleConfigurationList: " <> JR.str(l_inputAutomationModuleConfigurationList), l_INPUT_AUTOMATION_CONFIGURATION, JR.get(l_commonStrings, :INIT)])
            if (l_inputAutomationModuleConfigurationList != nil) do
                l_size = JR.call(l_inputAutomationModuleConfigurationList, :jm_size, [])
                JR.lset(f, :inputAutomationModuleConfiguration, nil)
                (jloop_n71245 = fn jloop_n71245, l_index ->
                  if (l_index < l_size) do
                    JR.lset(f, :inputAutomationModuleConfiguration, JR.call(l_inputAutomationModuleConfigurationList, :jm_get, [l_index]))
                    JR.call(JR.lget(f, :inputAutomationModuleConfiguration), :jm_init, [p_abeClientInformation])
                    jloop_n71245.(jloop_n71245, JR.int32(l_index + 1))
                  end
                end
                jloop_n71245.(jloop_n71245, 0))
            end
            JR.call(l_logUtil, :jm_putF, ["LoadedConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, JR.get(l_commonStrings, :INIT)])
        else
            JR.call(l_logUtil, :jm_putF, ["New Configuration", l_INPUT_AUTOMATION_CONFIGURATION, JR.get(l_commonStrings, :INIT)])
            JR.rput(this, :inputAutomationConfiguration, InputAutomationConfiguration.jnew())
        end
    end)
  end
end


