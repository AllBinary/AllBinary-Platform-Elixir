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

defmodule HitPointGameObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MeteredGameObject
  def jinterfaces(), do: [HitPointGameObjectInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :damaged, false)
    JR.put(this, :closeDeath, false)
    JR.put(this, :HP_LABEL, nil)
    JR.put(this, :IS_DAMAGED_LABEL, nil)
    JR.put(this, :IS_CLOSE_DEATH_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :damaged, false)
        JR.put(this, :closeDeath, false)
        JR.rput(this, :HP_LABEL, "HP: ")
        JR.rput(this, :IS_DAMAGED_LABEL, "isDamaged: ")
        JR.rput(this, :IS_CLOSE_DEATH_LABEL, "isCloseDeath: ")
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
        MeteredGameObject.jinit(this, p_bufferedImage, p_minX, p_maxX, p_y)
        HitPointGameObject.jinitfields(this)
        if (JR.call(JR.aget(JR.call(this, :jm_getRatios, []), JR.int32(JR.alength(p_bufferedImage) - 1)), :jm_doubleValue, []) < (1.0 * 1.0)) do
            JR.call(this, :jm_setDamaged, [true])
        else
            JR.call(this, :jm_setDamaged, [false])
        end
        if (JR.call(JR.aget(JR.call(this, :jm_getRatios, []), JR.int32(JR.alength(p_bufferedImage) - 1)), :jm_doubleValue, []) > (0.25 * 1.0)) do
            JR.put(this, :closeDeath, false)
        else
            JR.put(this, :closeDeath, true)
        end
    end)
  end


  def jm_isMoreThan(this, p_aFloat) when is_number(p_aFloat) do
    p_aFloat = JR.f32(p_aFloat)
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.aget(JR.call(this, :jm_getRatios, []), JR.int32(JR.alength(JR.call(this, :jm_getRatios, [])) - 1)), :jm_doubleValue, []) > (p_aFloat * 1.0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end

  def jm_isMoreThan(this, a1), do: JR.scall(MeteredGameObject, :jm_isMoreThan, [this, a1])


  def jm_isCloseDeath(this) do
    _ = this
    JR.get(this, :closeDeath)
  end


  def jm_setCloseDeath(this, p_closeDeath) when is_boolean(p_closeDeath) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :closeDeath, p_closeDeath)
    end)
  end

  def jm_setCloseDeath(this, a1), do: JR.scall(MeteredGameObject, :jm_setCloseDeath, [this, a1])


  def jm_isDamaged(this) do
    _ = this
    JR.get(this, :damaged)
  end


  def jm_setDamaged(this, p_damaged) when is_boolean(p_damaged) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :damaged, p_damaged)
    end)
  end

  def jm_setDamaged(this, a1), do: JR.scall(MeteredGameObject, :jm_setDamaged, [this, a1])


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :HP_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.scall(MeteredGameObject, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IS_DAMAGED_LABEL)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isDamaged, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IS_CLOSE_DEATH_LABEL)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isCloseDeath, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


