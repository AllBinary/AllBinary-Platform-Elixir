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
# package org.allbinary.game.ag.ai.tactical

defmodule BasicRandomAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :i_random, 0)
    JR.put(this, :inputProbability, nil)
    JR.put(this, :visitor, nil)
    JR.put(this, :keyArray, nil)
    JR.put(this, :myRandomFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :i_random, 0)
        
        
        JR.rput(this, :keyArray, JR.afrom([MidpCanvas.jstatic_UP(), MidpCanvas.jstatic_DOWN(), MidpCanvas.jstatic_LEFT(), MidpCanvas.jstatic_RIGHT(), MidpCanvas.jstatic_KEY_NUM1(), MidpCanvas.jstatic_KEY_NUM7(), MidpCanvas.jstatic_KEY_NUM9()]))
        JR.rput(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
    nil
  end


  def jnew(p_ownerLayerInterface, p_gameInput, p_inputProbability, p_visitor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_gameInput, p_inputProbability, p_visitor)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_gameInput, p_inputProbability, p_visitor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        BasicRandomAI.jinitfields(this)
        JR.rput(this, :inputProbability, p_inputProbability)
        JR.rput(this, :visitor, p_visitor)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.call(JR.get(this, :inputProbability), :jm_getTimeDelayHelper, []), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.put(this, :i_random, JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [JR.call(JR.get(this, :inputProbability), :jm_getMax, [])]))
            JR.lset(f, :repeat, false)
            l_repeatLikelyhoodIntegerArray = JR.call(JR.get(this, :inputProbability), :jm_getRepeatLikelyhoodIntegerArray, [])
            if ((JR.call(this, :jm_getLastKey, []) != -1) && (JR.call(JR.aget(l_repeatLikelyhoodIntegerArray, JR.call(this, :jm_getLastKey, [])), :jm_intValue, []) >= JR.get(this, :i_random))) do
                JR.lset(f, :repeat, true)
            end
            if !JR.lget(f, :repeat) do
                l_likelyhoodIntegerArray = JR.call(JR.get(this, :inputProbability), :jm_getLikelyhoodIntegerArray, [])
                JR.put(this, :i_random, JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [JR.call(JR.get(this, :inputProbability), :jm_getMax, [])]))
                l_size = JR.alength(JR.get(this, :keyArray))
                JR.lset(f, :likelyhoodIntegerKeyArray, nil)
                JR.lset(f, :index, 0)
                JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                    l_key = JR.aget(JR.get(this, :keyArray), JR.lget(f, :index))
                    JR.lset(f, :likelyhoodIntegerKeyArray, JR.aget(l_likelyhoodIntegerArray, l_key))
                    if ((JR.alength(l_likelyhoodIntegerArray) >= l_key) && (JR.aget(JR.lget(f, :likelyhoodIntegerKeyArray), 0) != nil)) do
                        if ((JR.get(this, :i_random) >= JR.call(JR.aget(JR.lget(f, :likelyhoodIntegerKeyArray), 0), :jm_intValue, [])) && (JR.get(this, :i_random) < JR.call(JR.aget(JR.lget(f, :likelyhoodIntegerKeyArray), 1), :jm_intValue, []))) do
                            JR.call(this, :jm_setLastKey, [l_key])
                            throw(:jbreak)
                        end
                    end
                end)
            end
            JR.call(JR.get(this, :visitor), :jm_visit, [this])
        end
    end)
  end
end


