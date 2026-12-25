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
# package org.allbinary.logic.io.file.directory

defmodule DirectoryBooleanFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [VisitorInterface]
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


  def jm_visit(this, p_anyType) do
    cond do
      JR.instance_of(p_anyType, AbFile) -> jm_visit__LAbFile_2(this, p_anyType)
      true -> jm_visit__LAny_2(this, p_anyType)
    end
  end

  # Java overload visit(AbFile file) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_visit__LAny_2(this, p_anyType) do
    _ = this
    JR.call(this, :jm_visit, [p_anyType])
  end

  def jm_visit__LAbFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_file, :jm_isDirectory, []) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

end


