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
# package org.allbinary.math

defmodule PositionStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PositionStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :X, nil)
    JR.put(this, :Y, nil)
    JR.put(this, :X_LABEL, nil)
    JR.put(this, :Y_LABEL, nil)
    JR.put(this, :Z_LABEL, nil)
    JR.put(this, :DX_LABEL, nil)
    JR.put(this, :DY_LABEL, nil)
    JR.put(this, :DZ_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :X, "x")
        JR.rput(this, :Y, "y")
        JR.rput(this, :X_LABEL, "x: ")
        JR.rput(this, :Y_LABEL, "y: ")
        JR.rput(this, :Z_LABEL, "z: ")
        JR.rput(this, :DX_LABEL, "dx: ")
        JR.rput(this, :DY_LABEL, "dy: ")
        JR.rput(this, :DZ_LABEL, "dz: ")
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
    PositionStrings.jstatic_instance()
  end
end


