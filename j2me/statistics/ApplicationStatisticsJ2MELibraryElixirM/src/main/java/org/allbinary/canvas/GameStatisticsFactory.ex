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
  def jsuper(), do: BaseGameStatistics
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameStatisticsFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stringBuffer, nil)
    JR.put(this, :lockObject, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringBuffer, StringMaker.jnew())
        JR.rput(this, :lockObject, JObject.jnew())
    nil
  end

  def jinit(this) do
    BaseGameStatistics.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameStatisticsFactory.jstatic_instance()
  end


  def jm_add(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if (JR.call(JR.get(this, :stringBuffer), :jm_length, []) > 12000) do
                JR.call(JR.get(this, :stringBuffer), :jm_delete, [0, JR.call(JR.get(this, :stringBuffer), :jm_length, [])])
                JR.call(JR.get(this, :stringBuffer), :jm_append, ["Old Stats Cleared"])
            end
            JR.call(JR.get(this, :stringBuffer), :jm_append, [p_string])
        end)
    end)
  end

  def jm_add(this, a1), do: JR.scall(BaseGameStatistics, :jm_add, [this, a1])


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(BaseGameStatistics, :jm_toString, [this])]), :jm_append, [JR.call(JR.get(this, :stringBuffer), :jm_toString, [])]), :jm_toString, [])})
        end)
    end)
  end
end


