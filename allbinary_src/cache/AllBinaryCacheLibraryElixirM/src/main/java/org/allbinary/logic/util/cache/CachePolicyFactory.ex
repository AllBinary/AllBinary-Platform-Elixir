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
# package org.allbinary.logic.util.cache

defmodule CachePolicyFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CachePolicyFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :MAX_TIME_THOUSAND_MAX, nil)
    JR.put(this, :THIRTY_MINUTES_TEN_THOUSAND_MAX, nil)
    JR.put(this, :THIRTY_MINUTES_FIFTY_THOUSAND_MAX, nil)
    JR.put(this, :ONE_MINUTE_FIVE_MAX, nil)
    JR.put(this, :ONE_MINUTE_TEN_MAX, nil)
    JR.put(this, :ONE_MINUTE_ONE_HUNDRED_MAX, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "lru")
        JR.rput(this, :MAX_TIME_THOUSAND_MAX, CachePolicy.jnew(JR.get(this, :NAME), J.Long.jstatic_MAX_VALUE(), 1000))
        JR.rput(this, :THIRTY_MINUTES_TEN_THOUSAND_MAX, CachePolicy.jnew(JR.get(this, :NAME), JR.int32(JR.int32(1000 * 60) * 30), 10000))
        JR.rput(this, :THIRTY_MINUTES_FIFTY_THOUSAND_MAX, CachePolicy.jnew(JR.get(this, :NAME), JR.int32(JR.int32(1000 * 60) * 30), 100000))
        JR.rput(this, :ONE_MINUTE_FIVE_MAX, CachePolicy.jnew(JR.get(this, :NAME), JR.int32(JR.int32(1000 * 60) * 1), 5))
        JR.rput(this, :ONE_MINUTE_TEN_MAX, CachePolicy.jnew(JR.get(this, :NAME), JR.int32(JR.int32(1000 * 60) * 1), 10))
        JR.rput(this, :ONE_MINUTE_ONE_HUNDRED_MAX, CachePolicy.jnew(JR.get(this, :NAME), JR.int32(JR.int32(1000 * 60) * 1), 100))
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
    JR.class_init(__MODULE__)
    CachePolicyFactory.jstatic_instance()
  end
end


