# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

defmodule TrackedStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TrackedStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TARGET_PATH_WINDOWS, nil)
    JR.put(this, :TARGET_PATH_UNIX, nil)
    JR.put(this, :HTML_TEMP, nil)
    JR.put(this, :APPLICATION, nil)
    JR.put(this, :APP, nil)
    JR.put(this, :GIT_COMMAND, nil)
    JR.put(this, :CHANGE_DIRECTORY_OPTION, nil)
    JR.put(this, :LIST_FILES_COMMAND, nil)
    JR.put(this, :ERROR_UNMATCH_OPTION, nil)
    JR.put(this, :PATHSPEC_SEPARATOR, nil)
    JR.put(this, :SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TARGET_PATH_WINDOWS, "\\target\\")
        JR.rput(this, :TARGET_PATH_UNIX, "/target/")
        JR.rput(this, :HTML_TEMP, "HTMLTemp")
        JR.rput(this, :APPLICATION, "Application")
        JR.rput(this, :APP, "\\app")
        JR.rput(this, :GIT_COMMAND, "git")
        JR.rput(this, :CHANGE_DIRECTORY_OPTION, "-C")
        JR.rput(this, :LIST_FILES_COMMAND, "ls-files")
        JR.rput(this, :ERROR_UNMATCH_OPTION, "--error-unmatch")
        JR.rput(this, :PATHSPEC_SEPARATOR, "--")
        JR.rput(this, :SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, "-z")
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TrackedStrings.jstatic_instance()
  end
end


