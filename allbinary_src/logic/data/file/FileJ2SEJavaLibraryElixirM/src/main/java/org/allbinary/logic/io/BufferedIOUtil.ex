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
# package org.allbinary.logic.io

defmodule BufferedIOUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_copy, 2), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_copy(p_backupFile, p_backupFileBak) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :line, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_tmpOut = BufferedWriter.jnew(FileWriter.jnew(AbFileNativeUtil.jm_get(p_backupFileBak)))
        l_tmpIn = BufferedReader.jnew(FileReader.jnew(AbFileNativeUtil.jm_get(p_backupFile)))
        JR.jwhile(fn -> JR.call(l_tmpIn, :jm_ready, []) end, fn ->
            JR.lset(f, :line, JR.call(l_tmpIn, :jm_readLine, []))
            JR.call(l_tmpOut, :jm_write, [JR.lget(f, :line), 0, JR.string_length(JR.lget(f, :line))])
            JR.call(l_tmpOut, :jm_newLine, [])
        end)
        JR.call(l_tmpOut, :jm_flush, [])
    end)
  end
end


