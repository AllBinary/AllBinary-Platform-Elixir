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

defmodule DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IncludeFileExtensionsBooleanFileVisitor
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AbFile
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :trackedStrings, nil)
    JR.put(this, :gitProcessHelper, nil)
    JR.put(this, :includesString, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :trackedStrings, TrackedStrings.jm_getInstance())
        JR.rput(this, :gitProcessHelper, GitProcessHelper.jm_getInstance())
        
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
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinitfields(this)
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
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinitfields(this)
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


  def jm_visit(this, p_file, p_fileNameString) when (is_binary(p_fileNameString) or is_nil(p_fileNameString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_filePath = JR.call(p_file, :jm_getPath, [])
        if JR.scall(IncludeFileExtensionsBooleanFileVisitor, :jm_visit, [this, p_file, p_fileNameString]) do
            if !(((JR.call(l_filePath, :jm_contains, [JR.get(JR.get(this, :trackedStrings), :APPLICATION)]) || JR.call(l_filePath, :jm_contains, [JR.get(JR.get(this, :trackedStrings), :APP)])) || JR.call(l_filePath, :jm_contains, [JR.get(JR.get(this, :trackedStrings), :HTML_TEMP)]))) do
                if !((JR.call(l_filePath, :jm_contains, [JR.get(JR.get(this, :trackedStrings), :TARGET_PATH_WINDOWS)]) || JR.call(l_filePath, :jm_contains, [JR.get(JR.get(this, :trackedStrings), :TARGET_PATH_UNIX)]))) do
                    if JR.call(JR.get(this, :gitProcessHelper), :jm_isTracked, [p_file]) do
                        throw({:jreturn, true})
                    else
                        nil
                    end
                else
                    nil
                end
            else
                nil
            end
        end
        throw({:jreturn, false})
    end)
  end

  def jm_visit(this, a1, a2), do: JR.scall(IncludeFileExtensionsBooleanFileVisitor, :jm_visit, [this, a1, a2])


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        l_commonFileStrings = CommonDataFileStrings.jm_getInstance()
        l_list = BasicArrayListD.jnew()
        JR.call(l_list, :jm_add, [JR.get(l_commonFileStrings, :JAVA)])
        l_filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
        l_result = JR.call(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew(l_list), :jm_visit, [AbFile.jm_createAbFileFromRawPath(l_filePath)])
        IO.puts(JR.str(JR.str(l_filePath) <> " is Tracked: " <> JR.str(l_result)))
    end)
  end
end


