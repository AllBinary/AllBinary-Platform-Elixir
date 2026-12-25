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
# package org.allbinary.input.automation.module.generic

defmodule GenericConfigData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_RELATIVE_PATH(), do: JR.static_get(__MODULE__, :RELATIVE_PATH, fn -> "./" end)
  def jstatic_set_RELATIVE_PATH(value), do: JR.static_put(__MODULE__, :RELATIVE_PATH, value)
def jstatic_CONFIG_PATH(), do: JR.static_get(__MODULE__, :CONFIG_PATH, fn -> "modules/configs/" end)
  def jstatic_set_CONFIG_PATH(value), do: JR.static_put(__MODULE__, :CONFIG_PATH, value)
def jstatic_MODULE_RELATIVE_PATH(), do: JR.static_get(__MODULE__, :MODULE_RELATIVE_PATH, fn -> nil end)
  def jstatic_set_MODULE_RELATIVE_PATH(value), do: JR.static_put(__MODULE__, :MODULE_RELATIVE_PATH, value)
def jstatic_GAME_MODULE_RELATIVE_PATH(), do: JR.static_get(__MODULE__, :GAME_MODULE_RELATIVE_PATH, fn -> nil end)
  def jstatic_set_GAME_MODULE_RELATIVE_PATH(value), do: JR.static_put(__MODULE__, :GAME_MODULE_RELATIVE_PATH, value)
def jstatic_MMO_GAME_MODULE_RELATIVE_PATH(), do: JR.static_get(__MODULE__, :MMO_GAME_MODULE_RELATIVE_PATH, fn -> nil end)
  def jstatic_set_MMO_GAME_MODULE_RELATIVE_PATH(value), do: JR.static_put(__MODULE__, :MMO_GAME_MODULE_RELATIVE_PATH, value)
def jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH(), do: JR.static_get(__MODULE__, :FREE_MMO_GAME_MODULE_RELATIVE_PATH, fn -> "free/" end)
  def jstatic_set_FREE_MMO_GAME_MODULE_RELATIVE_PATH(value), do: JR.static_put(__MODULE__, :FREE_MMO_GAME_MODULE_RELATIVE_PATH, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MODULE_RELATIVE_PATH, fn -> jstatic_set_MODULE_RELATIVE_PATH(JR.str(GenericConfigData.jstatic_RELATIVE_PATH()) <> JR.str(GenericConfigData.jstatic_CONFIG_PATH()) <> "allbinary/input/automation/module/") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GAME_MODULE_RELATIVE_PATH, fn -> jstatic_set_GAME_MODULE_RELATIVE_PATH(JR.str(GenericConfigData.jstatic_MODULE_RELATIVE_PATH()) <> "game/") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MMO_GAME_MODULE_RELATIVE_PATH, fn -> jstatic_set_MMO_GAME_MODULE_RELATIVE_PATH(JR.str(GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH()) <> "mmog/") end)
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


