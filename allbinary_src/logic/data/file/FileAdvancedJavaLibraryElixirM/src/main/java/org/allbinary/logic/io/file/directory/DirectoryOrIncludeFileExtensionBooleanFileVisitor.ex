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

defmodule DirectoryOrIncludeFileExtensionBooleanFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IncludeFileExtensionsBooleanFileVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AbFile
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :includesString, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_filterStringBasicArrayList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filterStringBasicArrayList)
    this
  end

  def jinit(this, p_filterStringBasicArrayList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IncludeFileExtensionsBooleanFileVisitor.jinit(this, p_filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinitfields(this)
        JR.rput(this, :includesString, nil)
    end)
  end


  def jnew(p_filterStringBasicArrayList, p_includesString) when (is_binary(p_includesString) or is_nil(p_includesString)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filterStringBasicArrayList, p_includesString)
    this
  end

  def jinit(this, p_filterStringBasicArrayList, p_includesString) when (is_binary(p_includesString) or is_nil(p_includesString)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IncludeFileExtensionsBooleanFileVisitor.jinit(this, p_filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinitfields(this)
        JR.rput(this, :includesString, p_includesString)
    end)
  end


  def jm_visit(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_file, :jm_isDirectory, []) do
            throw({:jreturn, true})
        end
        if ((JR.get(this, :includesString) == nil) || (JR.call(JR.call(p_file, :jm_getAbsolutePath, []), :jm_indexOf, [JR.get(this, :includesString)]) >= 0)) do
            throw({:jreturn, JR.scall(IncludeFileExtensionsBooleanFileVisitor, :jm_visit, [this, p_file])})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


