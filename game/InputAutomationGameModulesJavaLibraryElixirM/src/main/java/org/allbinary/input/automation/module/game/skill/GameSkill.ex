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

defmodule GameSkill do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGameSkillType), do: GameSkillType
  def jparam_type(:jm_setExtra), do: String
  def jparam_type(:jm_addProperty), do: GameSkillPropertyInterface
  def jparam_type(_), do: nil

def jstatic_hashMap(), do: JR.static_get(__MODULE__, :hashMap, fn -> nil end)
  def jstatic_set_hashMap(value), do: JR.static_put(__MODULE__, :hashMap, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashMap, fn -> jstatic_set_hashMap(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameSkillType, nil)
    JR.put(this, :extra, nil)
    JR.put(this, :time, 0)
    JR.put(this, :vector, nil)
    JR.put(this, :GAME_SKILL_LABEL, nil)
    JR.put(this, :EXTRA_LABEL, nil)
    JR.put(this, :TIME_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :GAME_SKILL_LABEL, "GameSkill: ")
        JR.rput(this, :EXTRA_LABEL, "Extra: ")
        JR.rput(this, :TIME_LABEL, "Time: ")
    nil
  end


  def jnew(p_gameSkillType, p_extra, p_time) when (is_binary(p_extra) or is_nil(p_extra)) and is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameSkillType, p_extra, p_time)
    this
  end

  def jinit(this, p_gameSkillType, p_extra, p_time) when (is_binary(p_extra) or is_nil(p_extra)) and is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setGameSkillType, [p_gameSkillType])
        JR.call(this, :jm_setExtra, [p_extra])
        JR.call(this, :jm_setTime, [p_time])
        JR.rput(this, :vector, BasicArrayListD.jnew())
        JR.call(GameSkill.jstatic_hashMap(), :jm_put, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.call(this, :jm_getGameSkillType, []), :jm_getName, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [p_extra]), :jm_toString, []), this])
    end)
  end


  def jm_getGameSkillType(this) do
    _ = this
    JR.get(this, :gameSkillType)
  end


  def jm_setGameSkillType(this, p_gameSkillType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameSkillType, p_gameSkillType)
    end)
  end


  def jm_getExtra(this) do
    _ = this
    JR.get(this, :extra)
  end


  def jm_setExtra(this, p_extra) when (is_binary(p_extra) or is_nil(p_extra)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :extra, p_extra)
    end)
  end


  def jm_getTime(this) do
    _ = this
    JR.get(this, :time)
  end


  def jm_setTime(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :time, p_time)
    end)
  end


  def jm_addProperty(this, p_gameSkillPropertyInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :vector), :jm_add, [p_gameSkillPropertyInterface])
    end)
  end


  def jm_getProperties(this) do
    _ = this
    JR.get(this, :vector)
  end


  def jm_getInstance(p_gameSkillType, p_extra) when (is_binary(p_extra) or is_nil(p_extra)) do
    JR.class_init(__MODULE__)
    JR.call(GameSkill.jstatic_hashMap(), :jm_get, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_gameSkillType, :jm_getName, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [p_extra]), :jm_toString, [])])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :GAME_SKILL_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getGameSkillType, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EXTRA_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getExtra, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TIME_LABEL)])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.call(this, :jm_getTime, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


