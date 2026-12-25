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
# package org.allbinary.game.ag.ai

defmodule NumberOnOwnGroupSequenceAIFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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


  def jm_getInstance(this, p_hashtable, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_integerArray = JR.get(NumberInSameGroupSequence.jm_getInstance(), :NUMBER_ON_SAME_TEAM_SEQUENCE)
        l_list = BasicArrayListD.jnew()
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.alength(l_integerArray)) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_integerCanBeNull = JR.call(p_hashtable, :jm_get, [JR.aget(l_integerArray, JR.lget(f, :index))])
            if (l_integerCanBeNull == nil) do
                throw(:jbreak)
            end
            JR.call(l_list, :jm_add, [l_integerCanBeNull])
        end)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Total AI Properties: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_list, :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" == Total AI: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.alength(p_artificialIntelligenceInterface)])
        JR.call(l_stringBuffer, :jm_append, [" + 1"])
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        if (JR.int32(JR.alength(p_artificialIntelligenceInterface) - 1) > JR.call(l_list, :jm_size, [])) do
            throw({:jexception, JR.exception("Exception", "Not enough AI properties.")})
        end
        if (JR.int32(JR.alength(p_artificialIntelligenceInterface) - 1) < JR.call(l_list, :jm_size, [])) do
            throw({:jexception, JR.exception("Exception", "Too Many AI properties.")})
        end
        l_numberOnSameTeam = JR.anew(JR.call(l_list, :jm_size, []), nil)
        (jloop_n72166 = fn jloop_n72166, l_index ->
          if (l_index < JR.alength(l_numberOnSameTeam)) do
            JR.aset(l_numberOnSameTeam, l_index, JR.aget(JR.get(l_list, :objectArray), l_index))
            jloop_n72166.(jloop_n72166, JR.int32(l_index + 1))
          end
        end
        jloop_n72166.(jloop_n72166, 0))
        throw({:jreturn, NumberOnOwnGroupSequenceAI.jnew(l_numberOnSameTeam, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput)})
    end)
  end
end


