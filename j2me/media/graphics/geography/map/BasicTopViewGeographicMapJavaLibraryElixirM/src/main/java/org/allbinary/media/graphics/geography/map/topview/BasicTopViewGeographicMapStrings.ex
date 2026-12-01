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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BasicTopViewGeographicMapStrings.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :DEFAULT, "Default")
        JR.put(this, :OTHER, "Other")
        JR.put(this, :WALL, "Wall")
        JR.put(this, :OFF_MAP, "OffMap")
        JR.put(this, :FLOOR, "Floor")
        JR.put(this, :DOOR, "Door")
        JR.put(this, :STAIRS_UP, "StairsUp")
        JR.put(this, :STAIRS_DOWN, "StairsDown")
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BasicTopViewGeographicMapStrings.jstatic_instance()})
    end)
  end
end


