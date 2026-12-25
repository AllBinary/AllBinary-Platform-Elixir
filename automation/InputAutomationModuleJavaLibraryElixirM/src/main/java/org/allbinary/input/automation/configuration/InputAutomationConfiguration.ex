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

#name="inputAutomationConfiguration", 
defmodule InputAutomationConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getFile, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_FILENAME(), do: "InputAutomationConfig.xml"
  def jstatic_set_FILENAME(value), do: JR.static_put(__MODULE__, :FILENAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :installed, false)
    JR.put(this, :inputAutomationModuleConfigurationList, nil)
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
        nil
    end)
  end


  def jm_getFile() do
    J.File.jnew(InputAutomationConfiguration.jstatic_FILENAME())
  end


  def jm_isInstalled(this) do
    _ = this
    JR.get(this, :installed)
  end


  def jm_setInstalled(this, p_installed) when is_boolean(p_installed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :installed, p_installed)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Installed: " <> JR.str(p_installed), this, "setIntalled"])
    end)
  end


  def jm_getInputAutomationModuleConfigurationList(this) do
    _ = this
    JR.get(this, :inputAutomationModuleConfigurationList)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = DomDocumentHelper.jm_create()
        l_file = J.File.jnew(InputAutomationConfiguration.jstatic_FILENAME())
        JR.call(FileUtil.jm_getInstance(), :jm_copy, [AbPath.jnew(JR.call(l_file, :jm_getAbsolutePath, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), AbPath.jnew(JR.str(JR.call(l_file, :jm_getAbsolutePath, [])) <> ".bak.xml", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))])
        l_jaxbContext = JAXBContext.jm_newInstance("InputAutomationConfiguration")
        l_marshaller = JR.call(l_jaxbContext, :jm_createMarshaller, [])
        JR.call(l_marshaller, :jm_setProperty, [Marshaller.jstatic_JAXB_FORMATTED_OUTPUT(), true])
        JR.call(l_marshaller, :jm_marshal, [this, l_document])
        DomDocumentFileHelper.jm_save(FileWrapperUtil.jm_wrapFile(l_file), l_document)
    end)
  end
end


