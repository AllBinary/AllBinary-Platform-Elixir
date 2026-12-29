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
# package org.allbinary.graphics.form

defmodule CommandFormColors do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommandFormColors.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :textBasicColor, nil)
    JR.put(this, :buttonBasicColor, nil)
    JR.put(this, :selectedButtonBasicColor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :textBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.rput(this, :buttonBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.rput(this, :selectedButtonBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CommandFormColors.jstatic_instance()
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


  def jm_set(this, p_textBasicColor, p_buttonBasicColor, p_selectedButtonBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :textBasicColor, p_textBasicColor)
        JR.rput(this, :buttonBasicColor, p_buttonBasicColor)
        JR.rput(this, :selectedButtonBasicColor, p_selectedButtonBasicColor)
    end)
  end


  def jm_isSet(this) do
    _ = this
    (JR.get(this, :textBasicColor) != JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
  end


  def jm_getTextBasicColor(this) do
    _ = this
    JR.get(this, :textBasicColor)
  end


  def jm_getButtonBasicColor(this) do
    _ = this
    JR.get(this, :buttonBasicColor)
  end


  def jm_getSelectedButtonBasicColor(this) do
    _ = this
    JR.get(this, :selectedButtonBasicColor)
  end
end


