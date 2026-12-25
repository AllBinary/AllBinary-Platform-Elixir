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
# package org.allbinary.logic.io.file

#Used to correct user input for paths
defmodule FilePathUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_adjust, 1), do: true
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


  def jm_adjust(p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        l_abPathData = AbPathData.jm_getInstance()
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_filePathData = FilePathData.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :path)]) do
            throw({:jreturn, JR.get(l_filePathData, :PATH_START)})
        end
        JR.lset(f, :path, JR.call(JR.lget(f, :path), :jm_replace, [JR.get(l_abPathData, :SEPARATORCHAR), JR.get(l_filePathData, :SEPARATORCHAR)]))
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end
end


