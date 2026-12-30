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
# package org.allbinary.game.input

defmodule GameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GameKeyEvent
  def jparam_type(:jm_addForRemoval), do: GameKeyEvent
  def jparam_type(:jm_isForRemoval), do: GameKeyEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameKeyEventList, nil)
    JR.put(this, :removalGameKeyEventList, nil)
    JR.put(this, :isRemoveDuplicateKeyPresses, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_gameKeyEventList, p_removalGameKeyEventList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_removalGameKeyEventList)
    this
  end

  def jinit(this, p_gameKeyEventList, p_removalGameKeyEventList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameKeyEventList, p_gameKeyEventList)
        JR.rput(this, :removalGameKeyEventList, p_removalGameKeyEventList)
        JR.put(this, :isRemoveDuplicateKeyPresses, JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :REMOVE_DUPLICATE_KEY_PRESSES)]))
    end)
  end


  def jm_add(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if (JR.get(this, :isRemoveDuplicateKeyPresses) && JR.call(JR.get(this, :gameKeyEventList), :jm_contains, [p_gameKeyEvent])) do
                throw({:jreturn, nil})
            end
            if (p_gameKeyEvent != nil) do
                JR.call(JR.get(this, :gameKeyEventList), :jm_add, [p_gameKeyEvent])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Danger Passed Null GameKeyEvent", this, JR.get(JR.get(this, :commonStrings), :ADD)])
            end
        end)
    end)
  end


  def jm_addForRemoval(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :removalGameKeyEventList), :jm_add, [p_gameKeyEvent])
        end)
    end)
  end


  def jm_isForRemoval(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.call(JR.get(this, :removalGameKeyEventList), :jm_contains, [p_gameKeyEvent])})
        end)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :gameKeyEventList), :jm_clear, [])
        end)
    end)
  end


  def jm_removeNonAIInputGameKeyEvents(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_list = JR.get(this, :gameKeyEventList)
            JR.lset(f, :gameKeyEvent, nil)
            JR.lset(f, :index, JR.call(l_list, :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :gameKeyEvent, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index)))
                if (JR.call(JR.lget(f, :gameKeyEvent), :jm_getSourceId, []) != 1) do
                    JR.call(l_list, :jm_removeAt, [JR.lget(f, :index)])
                end
            end)
        end)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_removeList = JR.get(this, :removalGameKeyEventList)
            l_list = JR.get(this, :gameKeyEventList)
            l_size = JR.call(l_removeList, :jm_size, [])
            (jloop_n69593 = fn jloop_n69593, l_index ->
              if (l_index < l_size) do
                l_anyType = JR.aget(JR.get(l_removeList, :objectArray), l_index)
                JR.lset(f, :index2, JR.call(l_list, :jm_size, []))
                JR.jfor(fn -> (JR.lpreinc(f, :index2, -1, :int32) >= 0) end, fn -> nil end, fn ->
                    if (JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index2)) == l_anyType) do
                        JR.call(l_list, :jm_removeAt, [JR.lget(f, :index2)])
                    end
                end)
                jloop_n69593.(jloop_n69593, JR.int32(l_index + 1))
              end
            end
            jloop_n69593.(jloop_n69593, 0))
            JR.call(l_removeList, :jm_clear, [])
        end)
    end)
  end


  def jm_getRemovalGameKeyEventList(this) do
    _ = this
    JR.get(this, :removalGameKeyEventList)
  end


  def jm_getGameKeyEventList(this) do
    _ = this
    JR.get(this, :gameKeyEventList)
  end
end


