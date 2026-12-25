# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.topview

defmodule BasicTopViewGeographicMapStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicTopViewGeographicMapStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :DEFAULT, nil)
    JR.put(this, :OTHER, nil)
    JR.put(this, :WALL, nil)
    JR.put(this, :OFF_MAP, nil)
    JR.put(this, :FLOOR, nil)
    JR.put(this, :DOOR, nil)
    JR.put(this, :STAIRS_UP, nil)
    JR.put(this, :STAIRS_DOWN, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :DEFAULT, "Default")
        JR.rput(this, :OTHER, "Other")
        JR.rput(this, :WALL, "Wall")
        JR.rput(this, :OFF_MAP, "OffMap")
        JR.rput(this, :FLOOR, "Floor")
        JR.rput(this, :DOOR, "Door")
        JR.rput(this, :STAIRS_UP, "StairsUp")
        JR.rput(this, :STAIRS_DOWN, "StairsDown")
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
    BasicTopViewGeographicMapStrings.jstatic_instance()
  end
end


