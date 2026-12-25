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

defmodule FileData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FileData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :ISFILE, nil)
    JR.put(this, :ISDIRECTORY, nil)
    JR.put(this, :ISHIDDEN, nil)
    JR.put(this, :ISABSOLUTE, nil)
    JR.put(this, :ROOT_NAME, nil)
    JR.put(this, :PATH, nil)
    JR.put(this, :ABSOLUTE_PATH, nil)
    JR.put(this, :CANONICAL_PATH, nil)
    JR.put(this, :PARENT, nil)
    JR.put(this, :MINLEN, 0)
    JR.put(this, :MAXLEN, 0)
    JR.put(this, :MAXIMAGEFILESIZE, 0)
    JR.put(this, :MINIMAGEFILESIZE, 0)
    JR.put(this, :MAXDOWNLOADABLEFILESIZE, 0)
    JR.put(this, :MINDOWNLOADABLEFILESIZE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "FILE_NAME")
        JR.rput(this, :ISFILE, "FILE_ISFILE")
        JR.rput(this, :ISDIRECTORY, "FILE_ISDIRECTORY")
        JR.rput(this, :ISHIDDEN, "FILE_ISHIDDEN")
        JR.rput(this, :ISABSOLUTE, "FILE_ISABSOLUTE")
        JR.rput(this, :ROOT_NAME, "FILE_ROOT_NAME")
        JR.rput(this, :PATH, "FILE_PATH")
        JR.rput(this, :ABSOLUTE_PATH, "FILE_ABSOLUTE_PATH")
        JR.rput(this, :CANONICAL_PATH, "FILE_CANONICAL_PATH")
        JR.rput(this, :PARENT, "FILE_PARENT")
        JR.put(this, :MINLEN, 1)
        JR.put(this, :MAXLEN, 120)
        JR.put(this, :MAXIMAGEFILESIZE, 1048576)
        JR.put(this, :MINIMAGEFILESIZE, 32)
        JR.put(this, :MAXDOWNLOADABLEFILESIZE, JR.int32(1048576 * 20))
        JR.put(this, :MINDOWNLOADABLEFILESIZE, 1)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FileData.jstatic_instance()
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
end


