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
# package org.allbinary.logic.communication.log.config.type

defmodule LogConfigTypeFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LogConfigTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NO_DESCRIPTION, nil)
    JR.put(this, :INIT_SERVER, nil)
    JR.put(this, :LOBBY_SERVER, nil)
    JR.put(this, :GAME_SERVER, nil)
    JR.put(this, :GAME_SIMULATOR, nil)
    JR.put(this, :CUSTOM_TYPES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NO_DESCRIPTION, "No Description")
        JR.rput(this, :INIT_SERVER, LogConfigType.jnew("Init Server", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :LOBBY_SERVER, LogConfigType.jnew("Lobby Server", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :GAME_SERVER, LogConfigType.jnew("Game Server", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :GAME_SIMULATOR, LogConfigType.jnew("Game Simulator", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :CUSTOM_TYPES, LogConfigType.jnew("Custom Types", JR.get(this, :NO_DESCRIPTION)))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LogConfigTypeFactory.jstatic_instance()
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
        JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_add, [JR.get(this, :INIT_SERVER)])
    end)
  end
end


