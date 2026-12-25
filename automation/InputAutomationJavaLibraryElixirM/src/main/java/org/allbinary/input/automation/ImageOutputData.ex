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
# package org.allbinary.input.automation

defmodule ImageOutputData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SAVE_PATH(), do: JR.static_get(__MODULE__, :SAVE_PATH, fn -> nil end)
  def jstatic_set_SAVE_PATH(value), do: JR.static_put(__MODULE__, :SAVE_PATH, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAVE_PATH, fn -> jstatic_set_SAVE_PATH(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [J.System.jm_getProperty("user.dir")]), :jm_appendchar, [JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR)]), :jm_append, ["saves"]), :jm_appendchar, [JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR)]), :jm_toString, [])) end)
    end)
    nil
  end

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
end


