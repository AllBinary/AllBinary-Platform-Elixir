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
# package org.allbinary.game.combat.damage

defmodule PtsDamageFloaters do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DamageFloaters
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_basicColorArrayIndexer(), do: JR.static_get(__MODULE__, :basicColorArrayIndexer, fn -> nil end)
  def jstatic_set_basicColorArrayIndexer(value), do: JR.static_put(__MODULE__, :basicColorArrayIndexer, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :basicColorArrayIndexer, fn -> jstatic_set_basicColorArrayIndexer(BasicColorArrayIndexer.jnew(JR.afrom([JR.get(BasicColorFactory.jm_getInstance(), :WHITE), JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(BasicColorFactory.jm_getInstance(), :YELLOW), JR.get(BasicColorFactory.jm_getInstance(), :BLUE)]))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :layerInterface, nil)
    JR.put(this, :lastDamage, nil)
    JR.put(this, :lastDamageString, nil)
    JR.put(this, :lastDamageStringSizeArray, nil)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :myRandomFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        
        JR.rput(this, :lastDamage, JR.anew(5, 0, "I"))
        JR.rput(this, :lastDamageString, JR.anew_of(5, fn -> JR.anew(0, 0) end))
        JR.rput(this, :lastDamageStringSizeArray, JR.anew(5, 0, "I"))
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(5))
        
        JR.rput(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
    nil
  end


  def jnew(p_layerInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface)
    this
  end

  def jinit(this, p_layerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      DamageFloaters.jinit(this)
      jinitfields(this)
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(100000))
        JR.rput(this, :layerInterface, p_layerInterface)
        l_CHAR_ARRAY = JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, [])
        (jloop_n70746 = fn jloop_n70746, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :lastDamageString), l_index, l_CHAR_ARRAY)
            jloop_n70746.(jloop_n70746, JR.int32(l_index - 1))
          end
        end
        jloop_n70746.(jloop_n70746, JR.int32(JR.alength(JR.get(this, :lastDamageString)) - 1)))
    end)
  end


  def jm_add(this, p_damage) when is_integer(p_damage) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.aset(JR.get(this, :lastDamage), l_index, p_damage)
        JR.aset(JR.get(this, :lastDamageString), l_index, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.aget(JR.get(this, :lastDamage), l_index)]))
        JR.aset(JR.get(this, :lastDamageStringSizeArray), l_index, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
    end)
  end

  def jm_add(this, a1), do: JR.scall(DamageFloaters, :jm_add, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(JR.get(this, :layerInterface), :jm_getViewPosition, [])
        l_x = JR.call(l_viewPosition, :jm_getX, [])
        l_y = JR.call(l_viewPosition, :jm_getY, [])
        (jloop_n71406 = fn jloop_n71406, l_index ->
          if (l_index >= 0) do
            if (JR.aget(JR.get(this, :lastDamage), l_index) != 0) do
                l_delta = JR.int32(10 * (JR.int32(l_index + 2)))
                JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(PtsDamageFloaters.jstatic_basicColorArrayIndexer(), :jm_get, [])])
                JR.call(p_graphics, :jm_drawChars, [JR.aget(JR.get(this, :lastDamageString), l_index), 0, JR.aget(JR.get(this, :lastDamageStringSizeArray), l_index), JR.int32(l_x - JR.call(JR.get(this, :myRandomFactory), :jm_getNextInt, [l_delta])), JR.int32(l_y - l_delta), 0])
                JR.call(PtsDamageFloaters.jstatic_basicColorArrayIndexer(), :jm_next, [])
            end
            JR.aset(JR.get(this, :lastDamage), l_index, 0)
            jloop_n71406.(jloop_n71406, JR.int32(l_index - 1))
          end
        end
        jloop_n71406.(jloop_n71406, JR.int32(JR.alength(JR.get(this, :lastDamage)) - 1)))
    end)
  end
end


