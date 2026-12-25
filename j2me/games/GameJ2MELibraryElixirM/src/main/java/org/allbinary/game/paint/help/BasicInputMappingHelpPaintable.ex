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
# package org.allbinary.game.paint.help

defmodule BasicInputMappingHelpPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HelpPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameInputMappingArray, nil)
    JR.put(this, :NONE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :NONE, JR.get(GameKeyFactory.jm_getInstance(), :NONE))
    nil
  end


  def jnew(p_gameInputMappingArray, p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameInputMappingArray, p_basicColor)
    this
  end

  def jinit(this, p_gameInputMappingArray, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HelpPaintable.jinit(this, "Help Screen", JR.get(BasicColorFactory.jm_getInstance(), :BLACK), p_basicColor)
        BasicInputMappingHelpPaintable.jinitfields(this)
        JR.rput(this, :gameInputMappingArray, p_gameInputMappingArray)
        JR.call(this, :jm_update, [JR.get(this, :NONE), JR.get(this, :NONE)])
    end)
  end


  def jm_update(this, p_selectedGameKey, p_selectedInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gameKeyMapping = JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, [])
        l_EQUAL = " = "
        l_stringMaker = StringMaker.jnew()
        l_size = JR.alength(JR.get(this, :gameInputMappingArray))
        l_keyInfo = JR.anew(l_size, nil)
        JR.lset(f, :gameInputMapping, nil)
        JR.lset(f, :gameKey, nil)
        JR.lset(f, :list, nil)
        (jloop_n69733 = fn jloop_n69733, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameInputMapping, JR.aget(JR.get(this, :gameInputMappingArray), l_index))
            JR.lset(f, :gameKey, JR.call(JR.lget(f, :gameInputMapping), :jm_getGameKey, []))
            JR.lset(f, :list, JR.call(JR.call(l_gameKeyMapping, :jm_getInputMapping, []), :jm_getMappedInput, [JR.lget(f, :gameKey)]))
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.aset(l_keyInfo, l_index, JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(JR.lget(f, :gameInputMapping), :jm_getName, [])]), :jm_append, [l_EQUAL]), :jm_append, [__MODULE__.jm_get(this, JR.lget(f, :list))]), :jm_toString, []))
            jloop_n69733.(jloop_n69733, JR.int32(l_index + 1))
          end
        end
        jloop_n69733.(jloop_n69733, 0))
        JR.scall(HelpPaintable, :jm_setInputInfoP, [this, l_keyInfo])
    end)
  end


  def jm_get(this, p_keyList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        l_AND = "and "
        JR.lset(f, :key, nil)
        l_size = JR.call(p_keyList, :jm_size, [])
        (jloop_n70408 = fn jloop_n70408, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :key, JR.aget(JR.get(p_keyList, :objectArray), l_index))
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :key), :jm_getName, [])])
            if (JR.int32(l_index + 1) < JR.call(p_keyList, :jm_size, [])) do
                if (JR.call(p_keyList, :jm_size, []) == 2) do
                    JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [l_AND])
                else
                    if (JR.int32(l_index + 2) == JR.call(p_keyList, :jm_size, [])) do
                        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
                        JR.call(l_stringBuffer, :jm_append, [l_AND])
                    else
                        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
                    end
                end
            end
            jloop_n70408.(jloop_n70408, JR.int32(l_index + 1))
          end
        end
        jloop_n70408.(jloop_n70408, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


