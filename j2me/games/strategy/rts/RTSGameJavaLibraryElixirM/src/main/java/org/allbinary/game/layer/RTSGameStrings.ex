# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

defmodule RTSGameStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RTSGameStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :DRAG_TO_SPOT, nil)
    JR.put(this, :NOT_YOURS, nil)
    JR.put(this, :NEW_UNIT, nil)
    JR.put(this, :NEW_WAYPOINT, nil)
    JR.put(this, :BUILDING, nil)
    JR.put(this, :UPGRADE, nil)
    JR.put(this, :DOWNGRADE, nil)
    JR.put(this, :NO_MONEY, nil)
    JR.put(this, :SPOT_TAKEN, nil)
    JR.put(this, :BUILDING_COLLISION, nil)
    JR.put(this, :STRUCTURE_TO_CLOSE, nil)
    JR.put(this, :MAP_EDGE, nil)
    JR.put(this, :ROAD_COLLISION, nil)
    JR.put(this, :SELECT_BUILD_SPOT, nil)
    JR.put(this, :BUILD_ON_PATH, nil)
    JR.put(this, :DRAGGABLE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :DRAG_TO_SPOT, "Please Drag")
        JR.rput(this, :NOT_YOURS, "Not Yours")
        JR.rput(this, :NEW_UNIT, "New Unit")
        JR.rput(this, :NEW_WAYPOINT, "New Waypoint")
        JR.rput(this, :BUILDING, "Building")
        JR.rput(this, :UPGRADE, "Upgrading")
        JR.rput(this, :DOWNGRADE, "Downgrading")
        JR.rput(this, :NO_MONEY, "Not Enough Money")
        JR.rput(this, :SPOT_TAKEN, "Spot Taken")
        JR.rput(this, :BUILDING_COLLISION, "Building Collision")
        JR.rput(this, :STRUCTURE_TO_CLOSE, "Building To Close")
        JR.rput(this, :MAP_EDGE, "Map Edge")
        JR.rput(this, :ROAD_COLLISION, "Road Collision")
        JR.rput(this, :SELECT_BUILD_SPOT, "Select Build Spot")
        JR.rput(this, :BUILD_ON_PATH, "Not On Path")
        JR.rput(this, :DRAGGABLE, "Draggable")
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
    RTSGameStrings.jstatic_instance()
  end
end


