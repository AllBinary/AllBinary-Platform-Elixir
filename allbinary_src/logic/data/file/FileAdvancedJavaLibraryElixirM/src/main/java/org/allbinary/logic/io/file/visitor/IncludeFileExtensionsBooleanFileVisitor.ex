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
# package org.allbinary.logic.io.file.visitor

defmodule IncludeFileExtensionsBooleanFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BooleanFileVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AbFile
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


  def jnew(p_filterStringBasicArrayList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filterStringBasicArrayList)
    this
  end

  def jinit(this, p_filterStringBasicArrayList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BooleanFileVisitor.jinit(this, p_filterStringBasicArrayList)
        IncludeFileExtensionsBooleanFileVisitor.jinitfields(this)
    end)
  end


  def jm_visit(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.call(this, :jm_getFilterStringBasicArrayList, []), :jm_size, []) == 0) do
            throw({:jreturn, false})
        end
        throw({:jreturn, JR.scall(BooleanFileVisitor, :jm_visit, [this, p_file])})
    end)
  end


  def jm_visit(this, p_file, p_fileNameString) when (is_binary(p_fileNameString) or is_nil(p_fileNameString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileNameAndExtension = JR.call(p_file, :jm_getPath, [])
        if (JR.string_length(l_fileNameAndExtension) > JR.string_length(p_fileNameString)) do
            l_startIndex = JR.int32(JR.string_length(l_fileNameAndExtension) - JR.string_length(p_fileNameString))
            l_fileName = JR.substring(l_fileNameAndExtension, l_startIndex)
            if (JR.call(l_fileName, :jm_compareTo, [p_fileNameString]) == 0) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end

  def jm_visit(this, a1, a2), do: JR.scall(BooleanFileVisitor, :jm_visit, [this, a1, a2])
end


