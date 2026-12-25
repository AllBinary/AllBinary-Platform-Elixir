# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

defmodule DirectoryFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [VisitorInterface, FileFilter]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_accept), do: J.File
  def jparam_type(:jm_visit), do: JObject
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


  def jm_accept(this, p_arg0) do
    _ = this
    JR.call((JR.call(this, :jm_visit, [p_arg0])), :jm_booleanValue, [])
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_file = p_anyType
        JR.lset(f, :index, 1)
        JR.lset(f, :aFile, JR.call(l_file, :jm_getParentFile, []))
        JR.jwhile(fn -> ((JR.lset(f, :aFile, JR.call(JR.lget(f, :aFile), :jm_getParentFile, []))) != nil) end, fn ->
            JR.lpostinc(f, :index, 1, :int32)
        end)
        if (JR.call(l_file, :jm_isDirectory, []) && (JR.lget(f, :index) < 5)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


