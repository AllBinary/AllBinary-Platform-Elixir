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
# package org.allbinary.game.input

defmodule PlatformKeyFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isSubmission), do: JavaInput
  def jparam_type(:jm_isDelete), do: JavaInput
  def jparam_type(:jm_isBackSpace), do: JavaInput
  def jparam_type(:jm_isLeft), do: JavaInput
  def jparam_type(:jm_isRight), do: JavaInput
  def jparam_type(:jm_isUp), do: JavaInput
  def jparam_type(:jm_isDown), do: JavaInput
  def jparam_type(:jm_isEnter), do: JavaInput
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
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
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (PlatformKeyFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            PlatformKeyFactory.jstatic_set_instance(PlatformKeyFactory.jnew())
        end
        throw({:jreturn, PlatformKeyFactory.jstatic_instance()})
    end)
  end


  def jm_getString(this, p_keyCode) when is_integer(p_keyCode) do
    _ = this
    J2MEGameKey.jm_getString(p_keyCode)
  end


  def jm_isSubmission(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isSubmission, [p_input])
  end


  def jm_isDelete(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isDelete, [p_input])
  end


  def jm_isBackSpace(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isBackSpace, [p_input])
  end


  def jm_isLeft(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isLeft, [p_input])
  end


  def jm_isRight(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isRight, [p_input])
  end


  def jm_isUp(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isUp, [p_input])
  end


  def jm_isDown(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isDown, [p_input])
  end


  def jm_isEnter(this, p_input) do
    _ = this
    JR.call(J2MEKeyFactory.jm_getInstance(), :jm_isEnter, [p_input])
  end
end


