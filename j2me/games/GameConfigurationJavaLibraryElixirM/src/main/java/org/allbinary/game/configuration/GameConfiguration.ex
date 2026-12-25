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
# package org.allbinary.game.configuration

defmodule GameConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setValue), do: J.Integer
  def jparam_type(:jm_setMaxValue), do: J.Integer
  def jparam_type(:jm_setMinValue), do: J.Integer
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setDefaultValue), do: J.Integer
  def jparam_type(:jm_setModifiable), do: J.Boolean
  def jparam_type(_), do: nil

def jstatic_MIN_VALUE(), do: JR.static_get(__MODULE__, :MIN_VALUE, fn -> nil end)
  def jstatic_set_MIN_VALUE(value), do: JR.static_put(__MODULE__, :MIN_VALUE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MIN_VALUE, fn -> jstatic_set_MIN_VALUE(J.Integer.jstatic_MIN_VALUE()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :defaultValue, nil)
    JR.put(this, :value, nil)
    JR.put(this, :minValue, nil)
    JR.put(this, :maxValue, nil)
    JR.put(this, :modifiable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :defaultValue, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.rput(this, :value, GameConfiguration.jstatic_MIN_VALUE())
        JR.rput(this, :minValue, JR.get(this, :defaultValue))
        JR.rput(this, :maxValue, JR.get(this, :defaultValue))
        JR.rput(this, :modifiable, JR.get(BooleanFactory.jm_getInstance(), :TRUE))
    nil
  end


  def jnew(p_name, p_defaultValue, p_minValue, p_maxValue) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_defaultValue, p_minValue, p_maxValue)
    this
  end

  def jinit(this, p_name, p_defaultValue, p_minValue, p_maxValue) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.call(this, :jm_setDefaultValue, [p_defaultValue])
        JR.rput(this, :value, JR.call(this, :jm_getDefaultValue, []))
        JR.call(this, :jm_setMinValue, [p_minValue])
        JR.call(this, :jm_setMaxValue, [p_maxValue])
        JR.call(JR.call(GameConfigurationSingleton.jm_getInstance(), :jm_getHashtable, []), :jm_put, [JR.call(this, :jm_getName, []), this])
    end)
  end


  def jm_setValue(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :value) != p_value) do
            l_oldValue = JR.get(this, :value)
            JR.rput(this, :value, p_value)
            JR.call(GameFeatureEventHandler.jm_getInstance(), :jm_fireEvent, [GameFeatureEvent.jnew(this, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :name)]), :jm_append, [" value: from: "]), :jm_appendint, [JR.call(l_oldValue, :jm_intValue, [])]), :jm_append, [" to "]), :jm_appendint, [JR.call(JR.get(this, :value), :jm_intValue, [])]), :jm_toString, []))])
        end
    end)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_setMaxValue(this, p_maxValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxValue, p_maxValue)
    end)
  end


  def jm_getMaxValue(this) do
    _ = this
    JR.get(this, :maxValue)
  end


  def jm_setMinValue(this, p_minValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minValue, p_minValue)
    end)
  end


  def jm_getMinValue(this) do
    _ = this
    JR.get(this, :minValue)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setDefaultValue(this, p_defaultValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :defaultValue, p_defaultValue)
    end)
  end


  def jm_getDefaultValue(this) do
    _ = this
    JR.get(this, :defaultValue)
  end


  def jm_setDefault(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setValue, [JR.call(this, :jm_getDefaultValue, [])])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Name: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :name)])
        JR.call(l_stringBuffer, :jm_append, [" Min: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getMinValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [" Max: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getMaxValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [" Value: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [" Default: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getDefaultValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [" Modifiable: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(JR.call(this, :jm_isModifiable, []), :jm_booleanValue, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_setModifiable(this, p_modifiable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :modifiable, p_modifiable)
    end)
  end


  def jm_isModifiable(this) do
    _ = this
    JR.get(this, :modifiable)
  end
end


