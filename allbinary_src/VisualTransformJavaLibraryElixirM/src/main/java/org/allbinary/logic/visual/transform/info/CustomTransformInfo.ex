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
# package org.allbinary.logic.visual.transform.info

defmodule CustomTransformInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfo
  def jinterfaces(), do: [TransformInfoInterface]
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


  def jnew(p_outputTypeName, p_inputOutputTypeName, p_inputOutputTypeFile, p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName) when (is_binary(p_outputTypeName) or is_nil(p_outputTypeName)) and (is_binary(p_inputOutputTypeName) or is_nil(p_inputOutputTypeName)) and (is_binary(p_inputOutputTypeFile) or is_nil(p_inputOutputTypeFile)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) and (is_binary(p_dataFileName) or is_nil(p_dataFileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_outputTypeName, p_inputOutputTypeName, p_inputOutputTypeFile, p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName)
    this
  end

  def jinit(this, p_outputTypeName, p_inputOutputTypeName, p_inputOutputTypeFile, p_name, p_objectFileName, p_objectConfigFileName, p_templateFileName, p_dataFileName) when (is_binary(p_outputTypeName) or is_nil(p_outputTypeName)) and (is_binary(p_inputOutputTypeName) or is_nil(p_inputOutputTypeName)) and (is_binary(p_inputOutputTypeFile) or is_nil(p_inputOutputTypeFile)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_objectFileName) or is_nil(p_objectFileName)) and (is_binary(p_objectConfigFileName) or is_nil(p_objectConfigFileName)) and (is_binary(p_templateFileName) or is_nil(p_templateFileName)) and (is_binary(p_dataFileName) or is_nil(p_dataFileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TransformInfo.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


