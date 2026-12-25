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

defmodule ColorRange do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ColorRangeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isInRange), do: J.Color
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :minRed, 0)
    JR.put(this, :maxRed, 0)
    JR.put(this, :minGreen, 0)
    JR.put(this, :maxGreen, 0)
    JR.put(this, :minBlue, 0)
    JR.put(this, :maxBlue, 0)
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
        JR.put(this, :minRed, 0)
        JR.put(this, :maxRed, 0)
        JR.put(this, :minGreen, 0)
        JR.put(this, :maxGreen, 0)
        JR.put(this, :minBlue, 0)
        JR.put(this, :maxBlue, 0)
    end)
  end


  def jm_getMinRed(this) do
    _ = this
    JR.get(this, :minRed)
  end


  def jm_setMinRed(this, p_minRed) when is_integer(p_minRed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :minRed, p_minRed)
    end)
  end


  def jm_getMaxRed(this) do
    _ = this
    JR.get(this, :maxRed)
  end


  def jm_setMaxRed(this, p_maxRed) when is_integer(p_maxRed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxRed, p_maxRed)
    end)
  end


  def jm_getMinGreen(this) do
    _ = this
    JR.get(this, :minGreen)
  end


  def jm_setMinGreen(this, p_minGreen) when is_integer(p_minGreen) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :minGreen, p_minGreen)
    end)
  end


  def jm_getMaxGreen(this) do
    _ = this
    JR.get(this, :maxGreen)
  end


  def jm_setMaxGreen(this, p_maxGreen) when is_integer(p_maxGreen) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxGreen, p_maxGreen)
    end)
  end


  def jm_getMinBlue(this) do
    _ = this
    JR.get(this, :minBlue)
  end


  def jm_setMinBlue(this, p_minBlue) when is_integer(p_minBlue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :minBlue, p_minBlue)
    end)
  end


  def jm_getMaxBlue(this) do
    _ = this
    JR.get(this, :maxBlue)
  end


  def jm_setMaxBlue(this, p_maxBlue) when is_integer(p_maxBlue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxBlue, p_maxBlue)
    end)
  end


  def jm_isInRange(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((((JR.call(p_color, :jm_getRed, []) >= JR.call(this, :jm_getMinRed, [])) && (JR.call(p_color, :jm_getRed, []) <= JR.call(this, :jm_getMaxRed, []))) && (JR.call(p_color, :jm_getGreen, []) >= JR.call(this, :jm_getMinGreen, []))) && (JR.call(p_color, :jm_getGreen, []) <= JR.call(this, :jm_getMaxGreen, []))) && (JR.call(p_color, :jm_getBlue, []) >= JR.call(this, :jm_getMinBlue, []))) && (JR.call(p_color, :jm_getBlue, []) <= JR.call(this, :jm_getMaxBlue, []))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["getMinRed(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMinRed, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getMaxRed(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMaxRed, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getMinGreen(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMinGreen, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getMaxGreen(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMaxGreen, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getMinBlue(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMinGreen, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["getMaxBlue(): "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getMaxBlue, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


