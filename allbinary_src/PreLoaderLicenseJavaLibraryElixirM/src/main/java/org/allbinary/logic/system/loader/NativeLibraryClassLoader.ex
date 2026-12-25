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
# package org.allbinary.logic.system.loader

defmodule NativeLibraryClassLoader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ClassLoader
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :message, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :message, "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries")
    nil
  end


  def jnew(p_parent) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent)
    this
  end

  def jinit(this, p_parent) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ClassLoader.jinit(this, p_parent)
        NativeLibraryClassLoader.jinitfields(this)
    end)
  end
end


