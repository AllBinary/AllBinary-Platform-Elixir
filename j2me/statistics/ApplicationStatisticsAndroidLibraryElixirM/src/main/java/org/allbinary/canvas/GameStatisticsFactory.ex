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
# package org.allbinary.canvas

#ActualPlatform
defmodule GameStatisticsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AndroidGameStatistics
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: String
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(GameStatisticsFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stringBuffer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringBuffer, StringMaker.jnew())
    nil
  end

  def jinit(this) do
    AndroidGameStatistics.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameStatisticsFactory.jstatic_SINGLETON()
  end


  def jm_add(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :stringBuffer), :jm_length, []) > 12000) do
            JR.call(JR.get(this, :stringBuffer), :jm_delete, [0, JR.call(JR.get(this, :stringBuffer), :jm_length, [])])
            JR.call(JR.get(this, :stringBuffer), :jm_append, ["Old Stats Cleared"])
        end
        JR.call(JR.get(this, :stringBuffer), :jm_append, [p_string])
    end)
  end

  def jm_add(this, a1), do: JR.scall(AndroidGameStatistics, :jm_add, [this, a1])


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(AndroidGameStatistics, :jm_toString, [this])]), :jm_append, [JR.call(JR.get(this, :stringBuffer), :jm_toString, [])]), :jm_toString, [])
  end
end


