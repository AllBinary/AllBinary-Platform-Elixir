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
# package org.allbinary.game.combat.weapon

defmodule WeaponProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SimpleWeaponProperties
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSpeed), do: BasicDecimal
  def jparam_type(_), do: nil

def jstatic_NULL_WEAPON_PROPERTIES(), do: JR.static_get(__MODULE__, :NULL_WEAPON_PROPERTIES, fn -> nil end)
  def jstatic_set_NULL_WEAPON_PROPERTIES(value), do: JR.static_put(__MODULE__, :NULL_WEAPON_PROPERTIES, value)
def jstatic_messageSent(), do: JR.static_get(__MODULE__, :messageSent, fn -> false end)
  def jstatic_set_messageSent(value), do: JR.static_put(__MODULE__, :messageSent, value)
def jstatic_DAMAGE(), do: "Damage: "
  def jstatic_set_DAMAGE(value), do: JR.static_put(__MODULE__, :DAMAGE, value)
def jstatic_RANGE(), do: "Range: "
  def jstatic_set_RANGE(value), do: JR.static_put(__MODULE__, :RANGE, value)
def jstatic_RELOAD(), do: "Reload: "
  def jstatic_set_RELOAD(value), do: JR.static_put(__MODULE__, :RELOAD, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_WEAPON_PROPERTIES, fn -> jstatic_set_NULL_WEAPON_PROPERTIES(WeaponProperties.jnew(0, 0, 0, 0, JR.int16(0))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :reloadTime, 0)
    JR.put(this, :targetingTime, 0)
    JR.put(this, :speed, nil)
    JR.put(this, :MAX, 0)
    JR.put(this, :ZERO, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :speed, BasicDecimal.jstatic_ZERO_BIGDECIMAL())
        JR.put(this, :MAX, 10240)
        JR.put(this, :ZERO, 0)
    nil
  end


  def jnew(p_reloadTime, p_targetingTime, p_speed, p_damage, p_dissipation) when is_integer(p_reloadTime) and is_integer(p_targetingTime) and is_integer(p_speed) and is_integer(p_damage) and is_integer(p_dissipation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_reloadTime, p_targetingTime, p_speed, p_damage, p_dissipation)
    this
  end

  def jinit(this, p_reloadTime, p_targetingTime, p_speed, p_damage, p_dissipation) when is_integer(p_reloadTime) and is_integer(p_targetingTime) and is_integer(p_speed) and is_integer(p_damage) and is_integer(p_dissipation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      SimpleWeaponProperties.jinit(this)
      jinitfields(this)
        if (((p_speed < JR.get(this, :MAX)) && (p_speed != 0)) && !WeaponProperties.jstatic_messageSent()) do
            l_MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_MESSAGE]), :jm_appendlong, [p_speed]), :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR))
            WeaponProperties.jstatic_set_messageSent(true)
        end
        __MODULE__.jm_setReloadTime(this, p_reloadTime)
        __MODULE__.jm_setTargetingTime(this, p_targetingTime)
        JR.call(this, :jm_setDamage, [p_damage])
        JR.call(this, :jm_setDissipation, [p_dissipation])
        JR.call(this, :jm_setSpeed, [BasicDecimal.jnew(p_speed)])
        if (p_dissipation != JR.get(this, :ZERO)) do
            l_unscaledDamage = JR.int64(JR.call(JR.get(this, :speed), :jm_getUnscaled, []) * p_damage)
            l_scaledDissipation = JR.int32(JR.int32(p_dissipation) * JR.call(JR.get(this, :speed), :jm_getScaledFactorValue, []))
            l_value = (JR.ldiv(l_unscaledDamage, l_scaledDissipation))
            JR.call(this, :jm_setRange, [div(JR.int32((JR.int64(l_value * 9))), 10)])
        end
    end)
  end


  def jm_setReloadTime(this, p_reloadTime) when is_integer(p_reloadTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :reloadTime, p_reloadTime)
    end)
  end

  def jm_setReloadTime(this, a1), do: JR.scall(SimpleWeaponProperties, :jm_setReloadTime, [this, a1])


  def jm_getReloadTime(this) do
    _ = this
    JR.get(this, :reloadTime)
  end


  def jm_setTargetingTime(this, p_targetingTime) when is_integer(p_targetingTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :targetingTime, p_targetingTime)
    end)
  end

  def jm_setTargetingTime(this, a1), do: JR.scall(SimpleWeaponProperties, :jm_setTargetingTime, [this, a1])


  def jm_getTargetingTime(this) do
    _ = this
    JR.get(this, :targetingTime)
  end


  def jm_getSpeed(this) do
    _ = this
    JR.get(this, :speed)
  end


  def jm_setSpeed(this, p_speed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :speed, p_speed)
    end)
  end


  def jm_getDamageI(this, p_range) when is_integer(p_range) do
    _ = this
    JR.int32(JR.call(this, :jm_getDamage, []) - (JR.idiv((JR.int32(JR.int32(JR.call(this, :jm_getDissipation, [])) * p_range)), JR.call(JR.get(this, :speed), :jm_getScaled, []))))
  end

  def jm_getDamageI(this, a1), do: JR.scall(SimpleWeaponProperties, :jm_getDamageI, [this, a1])


  def jm_toStringArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        l_stringArray = JR.anew(3, nil)
        l_stringBuffer = StringMaker.jnew()
        JR.aset(l_stringArray, JR.lpostinc(f, :index, 1, :int32), JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_DAMAGE()]), :jm_appendint, [JR.call(this, :jm_getDamage, [])]), :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.aset(l_stringArray, JR.lpostinc(f, :index, 1, :int32), JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_RANGE()]), :jm_appendint, [JR.call(this, :jm_getRange, [])]), :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.aset(l_stringArray, JR.lpostinc(f, :index, 1, :int32), JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_RELOAD()]), :jm_appendlong, [JR.call(this, :jm_getReloadTime, [])]), :jm_toString, []))
        throw({:jreturn, l_stringArray})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_DAMAGE()]), :jm_appendint, [JR.call(this, :jm_getDamage, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_RANGE()]), :jm_appendint, [JR.call(this, :jm_getRange, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [WeaponProperties.jstatic_RELOAD()]), :jm_appendlong, [JR.call(this, :jm_getReloadTime, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


