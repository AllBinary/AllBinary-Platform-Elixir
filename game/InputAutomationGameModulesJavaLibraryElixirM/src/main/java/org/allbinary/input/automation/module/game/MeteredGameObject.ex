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
# package org.allbinary.input.automation.module.game

defmodule MeteredGameObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MeteredGameObjectInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMinX), do: J.Integer
  def jparam_type(:jm_setMaxX), do: J.Integer
  def jparam_type(:jm_setY), do: J.Integer
  def jparam_type(:jm_setSize), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ratios, nil)
    JR.put(this, :good, false)
    JR.put(this, :dropping, false)
    JR.put(this, :minX, nil)
    JR.put(this, :maxX, nil)
    JR.put(this, :y, nil)
    JR.put(this, :size, nil)
    JR.put(this, :RATIOS_LABEL, nil)
    JR.put(this, :IS_GOOD_LABEL, nil)
    JR.put(this, :IS_DROPPPING_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :good, false)
        JR.put(this, :dropping, false)
        
        
        
        
        JR.rput(this, :RATIOS_LABEL, "Ratios: ")
        JR.rput(this, :IS_GOOD_LABEL, "isGood: ")
        JR.rput(this, :IS_DROPPPING_LABEL, "isDropping: ")
    nil
  end


  def jnew(p_bufferedImage, p_minX, p_maxX, p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bufferedImage, p_minX, p_maxX, p_y)
    this
  end

  def jinit(this, p_bufferedImage, p_minX, p_maxX, p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRatios, [JR.anew(JR.alength(p_bufferedImage), nil)])
        JR.call(this, :jm_setMinX, [p_minX])
        JR.call(this, :jm_setMaxX, [p_maxX])
        JR.call(this, :jm_setY, [p_y])
        JR.call(this, :jm_setSize, [(p_maxX - p_minX)])
        (jloop_n67332 = fn jloop_n67332, l_index ->
          if (l_index < JR.alength(p_bufferedImage)) do
            l_nominator = GraphicsAnalysisUtil.jm_getNominator(JR.aget(p_bufferedImage, l_index), JR.call(this, :jm_getMinX, []), JR.call(this, :jm_getMaxX, []), JR.call(this, :jm_getY, []))
            JR.aset(JR.call(this, :jm_getRatios, []), l_index, JR.fdiv(l_nominator, JR.call(this, :jm_getSize, [])))
            jloop_n67332.(jloop_n67332, JR.int32(l_index + 1))
          end
        end
        jloop_n67332.(jloop_n67332, 0))
        if (JR.call(JR.aget(JR.call(this, :jm_getRatios, []), JR.int32(JR.alength(p_bufferedImage) - 1)), :jm_doubleValue, []) > (JR.f32(0.93) * 1.0)) do
            JR.call(this, :jm_setGood, [true])
        else
            JR.call(this, :jm_setGood, [false])
        end
        if (JR.call(JR.aget(JR.call(this, :jm_getRatios, []), JR.int32(JR.alength(p_bufferedImage) - 1)), :jm_doubleValue, []) < JR.call(JR.aget(JR.call(this, :jm_getRatios, []), 0), :jm_doubleValue, [])) do
            JR.call(this, :jm_setDropping, [true])
        else
            JR.call(this, :jm_setDropping, [false])
        end
    end)
  end


  def jm_isGood(this) do
    _ = this
    JR.get(this, :good)
  end


  def jm_setGood(this, p_good) when is_boolean(p_good) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :good, p_good)
    end)
  end


  def jm_isDropping(this) do
    _ = this
    JR.get(this, :dropping)
  end


  def jm_setDropping(this, p_dropping) when is_boolean(p_dropping) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dropping, p_dropping)
    end)
  end


  def jm_getRatios(this) do
    _ = this
    JR.get(this, :ratios)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :RATIOS_LABEL)])
        (jloop_n68389 = fn jloop_n68389, l_index ->
          if (l_index < JR.alength(JR.call(this, :jm_getRatios, []))) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(JR.call(this, :jm_getRatios, []), l_index), :jm_toString, [])])
            if (l_index < JR.int32(JR.alength(JR.call(this, :jm_getRatios, [])) - 1)) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
            end
            jloop_n68389.(jloop_n68389, JR.int32(l_index + 1))
          end
        end
        jloop_n68389.(jloop_n68389, 0))
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IS_GOOD_LABEL)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isGood, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IS_DROPPPING_LABEL)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isDropping, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_setRatios(this, p_ratios) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ratios, p_ratios)
    end)
  end


  def jm_getMinX(this) do
    _ = this
    JR.get(this, :minX)
  end


  def jm_setMinX(this, p_minX) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minX, p_minX)
    end)
  end


  def jm_getMaxX(this) do
    _ = this
    JR.get(this, :maxX)
  end


  def jm_setMaxX(this, p_maxX) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxX, p_maxX)
    end)
  end


  def jm_getY(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_setY(this, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :y, p_y)
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.get(this, :size)
  end


  def jm_setSize(this, p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :size, p_size)
    end)
  end
end


