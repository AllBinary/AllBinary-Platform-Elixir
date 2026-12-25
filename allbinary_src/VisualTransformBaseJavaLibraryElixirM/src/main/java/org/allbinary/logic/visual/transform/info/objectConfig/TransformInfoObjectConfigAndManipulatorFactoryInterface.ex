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
# package org.allbinary.logic.visual.transform.info.objectConfig

defmodule TransformInfoObjectConfigAndManipulatorFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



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
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end

  def jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(this, p_abeClientInformation, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end

end


