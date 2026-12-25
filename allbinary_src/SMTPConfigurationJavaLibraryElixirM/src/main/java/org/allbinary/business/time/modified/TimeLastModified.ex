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
# package org.allbinary.business.time.modified

defmodule TimeLastModified do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Time
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_time) when is_integer(p_time) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_time)
    this
  end

  def jnew(p_time) when (is_binary(p_time) or is_nil(p_time)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_time)
    this
  end

  def jinit(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Time.jinit(this, p_time)
        TimeLastModified.jinitfields(this)
    end)
  end

  def jinit(this, p_time) when (is_binary(p_time) or is_nil(p_time)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Time.jinit(this, JR.parse_integer(p_time, 10, 64))
        TimeLastModified.jinitfields(this)
    end)
  end
  def jctors_1(), do: [{:jctor_N66029, [String]}, {:jctor_N66110, [nil]}]


  def jctor_N66029(this, p_time) when (is_binary(p_time) or is_nil(p_time)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Time.jinit(this, JR.parse_integer(p_time, 10, 64))
        TimeLastModified.jinitfields(this)
    end)
  end

  def jctor_N66110(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Time.jinit(this, p_time)
        TimeLastModified.jinitfields(this)
    end)
  end

end


