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
# package org.allbinary.input.automation.module.game.skill

defmodule GameSkillType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil

def jstatic_MANA(), do: JR.static_get(__MODULE__, :MANA, fn -> nil end)
  def jstatic_set_MANA(value), do: JR.static_put(__MODULE__, :MANA, value)
def jstatic_REPLENISH(), do: JR.static_get(__MODULE__, :REPLENISH, fn -> nil end)
  def jstatic_set_REPLENISH(value), do: JR.static_put(__MODULE__, :REPLENISH, value)
def jstatic_TIMED(), do: JR.static_get(__MODULE__, :TIMED, fn -> nil end)
  def jstatic_set_TIMED(value), do: JR.static_put(__MODULE__, :TIMED, value)
def jstatic_ATTACK(), do: JR.static_get(__MODULE__, :ATTACK, fn -> nil end)
  def jstatic_set_ATTACK(value), do: JR.static_put(__MODULE__, :ATTACK, value)
def jstatic_TRANSPORT(), do: JR.static_get(__MODULE__, :TRANSPORT, fn -> nil end)
  def jstatic_set_TRANSPORT(value), do: JR.static_put(__MODULE__, :TRANSPORT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MANA, fn -> jstatic_set_MANA(GameSkillType.jnew("Mana")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :REPLENISH, fn -> jstatic_set_REPLENISH(GameSkillType.jnew("Replenish")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TIMED, fn -> jstatic_set_TIMED(GameSkillType.jnew("Timed")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ATTACK, fn -> jstatic_set_ATTACK(GameSkillType.jnew("Attack")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TRANSPORT, fn -> jstatic_set_TRANSPORT(GameSkillType.jnew("Transport")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SPELL_GAME_SKILL_TYPE, nil)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SPELL_GAME_SKILL_TYPE, "SpellGameSkillType: ")
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.str(JR.get(this, :SPELL_GAME_SKILL_TYPE)) <> JR.str(JR.call(this, :jm_getName, []))
  end
end


