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
# package org.allbinary.game.health

defmodule Health do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HealthInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: HealthListenerInterface
  def jparam_type(_), do: nil

def jstatic_NULL_HEALTH(), do: JR.static_get(__MODULE__, :NULL_HEALTH, fn -> nil end)
  def jstatic_set_NULL_HEALTH(value), do: JR.static_put(__MODULE__, :NULL_HEALTH, value)
def jstatic_NAME(), do: "Health Resource"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_HEALTH_LABEL(), do: "Health: "
  def jstatic_set_HEALTH_LABEL(value), do: JR.static_put(__MODULE__, :HEALTH_LABEL, value)
def jstatic_MAX_HEALTH_LABEL(), do: " Max: "
  def jstatic_set_MAX_HEALTH_LABEL(value), do: JR.static_put(__MODULE__, :MAX_HEALTH_LABEL, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_HEALTH, fn -> jstatic_set_NULL_HEALTH(Health.jnew(0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :health, 0)
    JR.put(this, :maxHealth, 0)
    JR.put(this, :healthListenerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :healthListenerInterface, NullHealthListener.jstatic_NULL_HEALTH_LISTENER())
    nil
  end


  def jnew(p_maxHealth) when is_integer(p_maxHealth) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxHealth)
    this
  end

  def jinit(this, p_maxHealth) when is_integer(p_maxHealth) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setMaxHealth, [p_maxHealth])
        JR.call(this, :jm_setHealth, [p_maxHealth])
    end)
  end


  def jm_heal(this, p_ahealth) when is_integer(p_ahealth) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newHealth = JR.int32(JR.call(this, :jm_getHealth, []) + p_ahealth)
        if (l_newHealth > JR.call(this, :jm_getMaxHealth, [])) do
            JR.call(this, :jm_setHealth, [JR.call(this, :jm_getMaxHealth, [])])
        else
            JR.call(this, :jm_setHealth, [l_newHealth])
        end
    end)
  end


  def jm_healMax(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setHealth, [JR.call(this, :jm_getMaxHealth, [])])
    end)
  end


  def jm_isDamaged(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getHealth, []) != JR.call(this, :jm_getMaxHealth, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_damage(this, p_ahealth) when is_integer(p_ahealth) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_ahealth < 0) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["******* Trying to heal when damaging. Damage: "])
            JR.call(l_stringBuffer, :jm_appendint, [p_ahealth])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_toString, [])])
            ForcedLogUtil.jm_log(JR.call(l_stringBuffer, :jm_toString, []), this)
            throw({:jreturn, nil})
        end
        l_health = JR.int32(JR.call(this, :jm_getHealth, []) - p_ahealth)
        JR.call(this, :jm_setHealth, [l_health])
    end)
  end


  def jm_isAlive(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getHealth, []) <= 0) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_getMaxHealth(this) do
    _ = this
    JR.get(this, :maxHealth)
  end


  def jm_setMaxHealth(this, p_maxHealth) when is_integer(p_maxHealth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxHealth, p_maxHealth)
    end)
  end


  def jm_setHealth(this, p_health) when is_integer(p_health) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_health > JR.call(this, :jm_getMaxHealth, [])) do
            JR.put(this, :health, JR.call(this, :jm_getMaxHealth, []))
        else
            if (p_health < 0) do
            JR.put(this, :health, 0)
        else
            JR.put(this, :health, p_health)
        end
        end
        if (JR.get(this, :healthListenerInterface) != nil) do
            JR.call(JR.get(this, :healthListenerInterface), :jm_onHealthChange, [])
        end
    end)
  end


  def jm_getHealth(this) do
    _ = this
    JR.get(this, :health)
  end


  def jm_addListener(this, p_healthGraphic) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :healthListenerInterface, p_healthGraphic)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [Health.jstatic_HEALTH_LABEL()])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :health)])
        JR.call(l_stringBuffer, :jm_append, [Health.jstatic_MAX_HEALTH_LABEL()])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :maxHealth)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


