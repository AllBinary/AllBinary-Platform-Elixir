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
# package org.allbinary.logic.io.path

defmodule AbFilePath do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbPath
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


  def jnew(p_aPath) when (is_binary(p_aPath) or is_nil(p_aPath)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aPath)
    this
  end

  def jinit(this, p_aPath) when (is_binary(p_aPath) or is_nil(p_aPath)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbPath.jinit(this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        AbFilePath.jinitfields(this)
        l_pathData = AbPathData.jm_getInstance()
        l_abPathUtil = PathUtil.jm_getInstance()
        JR.rput(this, :schema, JR.call(this, :jm_getSchema, [p_aPath]))
        JR.call(this, :jm_setName, [JR.call(l_pathData, :jm_getNameFromPath, [p_aPath])])
        JR.call(this, :jm_setPath, [JR.call(l_abPathUtil, :jm_adjust, [JR.call(this, :jm_getPathFromPath, [JR.call(JR.call(l_abPathUtil, :jm_removeNameFromPath, [p_aPath]), :jm_toString, [])])])])
    end)
  end
end


