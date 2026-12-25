# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.visual.transform.info.objectConfig

defmodule TransformInfoObjectConfigAndManipulatorFactoryBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInfoObjectConfigAndManipulatorFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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


  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath) do
    cond do
      JR.instance_of(p_objectConfigFileAbPath, AbPath) -> jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LAbPath_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath)
      true -> jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath)
    end
  end

  # Java overload getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LAbPath_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(this, p_abeClientInformation, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

end


