# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.unit

defmodule UnitWaypointStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(UnitWaypointStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PATHING, nil)
    JR.put(this, :WANDERING, nil)
    JR.put(this, :THINKING, nil)
    JR.put(this, :THINKING_ABOUT_TARGET, nil)
    JR.put(this, :TARGET, nil)
    JR.put(this, :KILL, nil)
    JR.put(this, :STOP, nil)
    JR.put(this, :WAYPOINT_DESTROYED_SHORT, nil)
    JR.put(this, :WAYPOINT_DESTROYED, nil)
    JR.put(this, :ALL_VISITED_SHORT, nil)
    JR.put(this, :ALL_VISITED, nil)
    JR.put(this, :ALREADY_THERE_SHORT, nil)
    JR.put(this, :ALREADY_THERE, nil)
    JR.put(this, :NEXT_PATH_NODE, nil)
    JR.put(this, :_ALL_VISITED_SHORT, nil)
    JR.put(this, :_ALREADY_THERE_SHORT, nil)
    JR.put(this, :VISITED_MOST_OF_THE_PATH, nil)
    JR.put(this, :RETURNING_AS_WAYPOINT_PATH_LIST, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PATHING, "Pathing")
        JR.rput(this, :WANDERING, "Order?")
        JR.rput(this, :THINKING, "Thinking")
        JR.rput(this, :THINKING_ABOUT_TARGET, "Hmmm")
        JR.rput(this, :TARGET, "Target")
        JR.rput(this, :KILL, "Kill!")
        JR.rput(this, :STOP, "Stop")
        JR.rput(this, :WAYPOINT_DESTROYED_SHORT, "Uh Oh")
        JR.rput(this, :WAYPOINT_DESTROYED, "Waypoint Destroyed")
        JR.rput(this, :ALL_VISITED_SHORT, "Arrived")
        JR.rput(this, :ALL_VISITED, "All Visited")
        JR.rput(this, :ALREADY_THERE_SHORT, "Again?")
        JR.rput(this, :ALREADY_THERE, "Already There")
        JR.rput(this, :NEXT_PATH_NODE, JR.str(JR.get(CommonLabels.jm_getInstance(), :NEXT)) <> " Path Node")
        JR.rput(this, :_ALL_VISITED_SHORT, " Arrived")
        JR.rput(this, :_ALREADY_THERE_SHORT, " Again?")
        JR.rput(this, :VISITED_MOST_OF_THE_PATH, " visited most of the path")
        JR.rput(this, :RETURNING_AS_WAYPOINT_PATH_LIST, " returning as waypointPathsList was runningWaypointPathList")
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
    UnitWaypointStrings.jstatic_instance()
  end
end


