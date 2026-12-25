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
# package org.allbinary.data.tree.dom

defmodule FileTableMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :file, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_file) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_file)
    this
  end

  def jinit(this, p_file) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :file, p_file)
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getPath, [])
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_filePropertyVector = BasicArrayListD.jnew()
        JR.call(l_filePropertyVector, :jm_add, [JR.call(JR.get(this, :file), :jm_getAbsolutePath, [])])
        JR.call(l_filePropertyVector, :jm_add, [JR.call(JR.get(this, :file), :jm_getCanonicalPath, [])])
        JR.call(l_filePropertyVector, :jm_add, [JR.call(JR.get(this, :file), :jm_getName, [])])
        JR.call(l_filePropertyVector, :jm_add, [JR.call(JR.get(this, :file), :jm_getParent, [])])
        JR.call(l_filePropertyVector, :jm_add, [JR.call(JR.get(this, :file), :jm_getPath, [])])
        throw({:jreturn, l_filePropertyVector})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_filePropertyHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_pathData = AbPathData.jm_getInstance()
        l_pathUtil = PathUtil.jm_getInstance()
        l_rootFileName = JR.call(l_pathData, :jm_getNameFromPath, [JR.call(l_pathUtil, :jm_getWithoutExtension, [JR.call(JR.get(this, :file), :jm_getPath, [])])])
        l_fileData = FileData.jm_getInstance()
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ROOT_NAME), l_rootFileName])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ISFILE), JR.call(JR.box_boolean(JR.call(JR.get(this, :file), :jm_isFile, [])), :jm_toString, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ISDIRECTORY), JR.call(JR.box_boolean(JR.call(JR.get(this, :file), :jm_isDirectory, [])), :jm_toString, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ISHIDDEN), JR.call(JR.box_boolean(JR.call(JR.get(this, :file), :jm_isHidden, [])), :jm_toString, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ISABSOLUTE), JR.call(JR.box_boolean(JR.call(JR.get(this, :file), :jm_isAbsolute, [])), :jm_toString, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :ABSOLUTE_PATH), JR.call(JR.get(this, :file), :jm_getAbsolutePath, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :CANONICAL_PATH), JR.call(JR.get(this, :file), :jm_getCanonicalPath, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :NAME), JR.call(JR.get(this, :file), :jm_getName, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :PARENT), JR.call(JR.get(this, :file), :jm_getParent, [])])
        JR.call(l_filePropertyHashMap, :jm_put, [JR.get(l_fileData, :PATH), JR.call(JR.get(this, :file), :jm_getPath, [])])
        throw({:jreturn, l_filePropertyHashMap})
    end)
  end
end


