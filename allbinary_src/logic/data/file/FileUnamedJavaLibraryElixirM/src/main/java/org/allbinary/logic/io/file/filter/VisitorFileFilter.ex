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
# package org.allbinary.logic.io.file.filter

defmodule VisitorFileFilter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [FileFilter]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :booleanVisitorInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_booleanVisitorInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_booleanVisitorInterface)
    this
  end

  def jinit(this, p_booleanVisitorInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :booleanVisitorInterface, p_booleanVisitorInterface)
    end)
  end


  def jm_accept(this, p_file) do
    cond do
      JR.instance_of(p_file, J.File) -> jm_accept__LFile_2(this, p_file)
      true -> jm_accept__LAbFile_2(this, p_file)
    end
  end

  # Java overload accept(AbFile file) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_accept__LFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abFile = FileWrapperUtil.jm_wrapFile(p_file)
        l_isFileAcceptable = JR.call((JR.call(JR.get(this, :booleanVisitorInterface), :jm_visit, [l_abFile])), :jm_booleanValue, [])
        throw({:jreturn, (l_isFileAcceptable || JR.call(p_file, :jm_isDirectory, []))})
    end)
  end

  def jm_accept__LAbFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isFileAcceptable = JR.call((JR.call(JR.get(this, :booleanVisitorInterface), :jm_visit, [p_file])), :jm_booleanValue, [])
        throw({:jreturn, (l_isFileAcceptable || JR.call(p_file, :jm_isDirectory, []))})
    end)
  end

end


