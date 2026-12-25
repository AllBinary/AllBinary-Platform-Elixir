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
# package org.allbinary.media.image.analysis

defmodule ColorAverage do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :avgRed, 0.0)
    JR.put(this, :avgGreen, 0.0)
    JR.put(this, :avgBlue, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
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
        JR.call(this, :jm_setAvgRed, [0])
        JR.call(this, :jm_setAvgGreen, [0])
        JR.call(this, :jm_setAvgBlue, [0])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["getAvgRed(): "])
        JR.call(l_stringBuffer, :jm_appendfloat, [JR.call(this, :jm_getAvgRed, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getAvgRed(): "])
        JR.call(l_stringBuffer, :jm_appendfloat, [JR.call(this, :jm_getAvgRed, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getAvgGreen(): "])
        JR.call(l_stringBuffer, :jm_appendfloat, [JR.call(this, :jm_getAvgGreen, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getAvgRed(this) do
    _ = this
    JR.get(this, :avgRed)
  end


  def jm_setAvgRed(this, p_avgRed) when is_number(p_avgRed) do
    p_avgRed = JR.f32(p_avgRed)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :avgRed, p_avgRed)
    end)
  end


  def jm_getAvgGreen(this) do
    _ = this
    JR.get(this, :avgGreen)
  end


  def jm_setAvgGreen(this, p_avgGreen) when is_number(p_avgGreen) do
    p_avgGreen = JR.f32(p_avgGreen)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :avgGreen, p_avgGreen)
    end)
  end


  def jm_getAvgBlue(this) do
    _ = this
    JR.get(this, :avgBlue)
  end


  def jm_setAvgBlue(this, p_avgBlue) when is_number(p_avgBlue) do
    p_avgBlue = JR.f32(p_avgBlue)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :avgBlue, p_avgBlue)
    end)
  end
end


