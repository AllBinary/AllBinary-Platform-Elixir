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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

defmodule LogoImageFileUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_saveFiles), do: FileItem
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :directory, nil)
    JR.put(this, :fileName, nil)
    JR.put(this, :imageFileAbPath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :directory, Directory.jm_getInstance())
        
        
    nil
  end


  def jnew(p_imageAbPath, p_imageFile) when (is_binary(p_imageFile) or is_nil(p_imageFile)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageAbPath, p_imageFile)
    this
  end

  def jinit(this, p_imageAbPath, p_imageFile) when (is_binary(p_imageFile) or is_nil(p_imageFile)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileName, p_imageFile)
        JR.rput(this, :imageFileAbPath, p_imageAbPath)
    end)
  end


  def jm_saveFiles(this, p_fileItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :fileName) == nil) do
            throw({:jexception, JR.exception("Exception", "Image File Name Was Null")})
        end
        if !JR.call(JR.get(this, :directory), :jm_create, [JR.get(this, :imageFileAbPath)]) do
            throw({:jexception, JR.exception("Exception", "Unable to save file to non creatable directory")})
        end
        l_originalImageFile = AbFile.jm_createAbFile(JR.str(JR.call(JR.get(this, :imageFileAbPath), :jm_toString, [])) <> JR.str(JR.get(this, :fileName)))
        JR.call(l_originalImageFile, :jm_createNewFile, [])
        JR.call(FileUtil.jm_getInstance(), :jm_write, [ByteArrayInputStream.jnew(JR.call(p_fileItem, :jm_get, [])), l_originalImageFile])
    end)
  end
end


