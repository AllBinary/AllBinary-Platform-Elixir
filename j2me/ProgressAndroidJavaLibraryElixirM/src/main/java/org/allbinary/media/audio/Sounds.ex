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
# package org.allbinary.media.audio

defmodule Sounds do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :soundStrings, nil)
    JR.put(this, :soundsFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :soundStrings, SoundStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_soundsFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_soundsFactoryInterface)
    this
  end

  def jinit(this, p_soundsFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :soundsFactoryInterface, p_soundsFactoryInterface)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        l_commonLabels = CommonLabels.jm_getInstance()
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(JR.get(this, :soundsFactoryInterface), :jm_init, [])
        l_soundInterfaceArray = JR.call(JR.get(this, :soundsFactoryInterface), :jm_getSoundInterfaceArray, [])
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        JR.lset(f, :indexInteger, nil)
        JR.lset(f, :indexString, nil)
        l_stringBuffer = StringMaker.jnew()
        (jloop_n82708 = fn jloop_n82708, l_i ->
          if (l_i < JR.alength(l_soundInterfaceArray)) do
            l_soundInterfaceCanBeNull = JR.aget(l_soundInterfaceArray, l_i)
            if (l_soundInterfaceCanBeNull != nil) do
                JR.lset(f, :indexInteger, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_i]))
                JR.lset(f, :indexString, JR.call(JR.lget(f, :indexInteger), :jm_toString, []))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :INDEX_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :indexString)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :soundStrings), :SOUND)])
                JR.call(l_stringBuffer, :jm_append, [JR.class_name(l_soundInterfaceCanBeNull)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT)])
                JR.call(l_soundInterfaceCanBeNull, :jm_init, [])
                JR.call(l_progressCanvas, :jm_addNormalPortion, [100, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :soundStrings), :INIT_SOUND)]), :jm_append, [JR.lget(f, :indexString)]), :jm_toString, [])])
            end
            jloop_n82708.(jloop_n82708, JR.int32(l_i + 1))
          end
        end
        jloop_n82708.(jloop_n82708, 0))
        JR.call(JR.get(this, :soundsFactoryInterface), :jm_setInitialized, [true])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :INIT)])
    end)
  end


  def jm_stopAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :soundStrings), :STOP_ALL)])
        l_soundInterfaceArray = JR.call(JR.get(this, :soundsFactoryInterface), :jm_getSoundInterfaceArray, [])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.lset(f, :player, nil)
        (jloop_n83658 = fn jloop_n83658, l_index ->
          if (l_index < JR.alength(l_soundInterfaceArray)) do
            if (JR.aget(l_soundInterfaceArray, l_index) != nil) do
                JR.lset(f, :player, JR.call(JR.aget(l_soundInterfaceArray, l_index), :jm_getPlayerP, []))
                if (JR.lget(f, :player) != nil) do
                    JR.call(JR.lget(f, :player), :jm_stop, [])
                    JR.call(l_progressCanvas, :jm_addPortion, [100, JR.get(JR.get(this, :soundStrings), :STOPPING_SOUND), l_index])
                end
            end
            jloop_n83658.(jloop_n83658, JR.int32(l_index + 1))
          end
        end
        jloop_n83658.(jloop_n83658, 0))
    end)
  end


  def jm_closeAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :soundStrings), :CLOSE_ALL)])
        l_soundInterfaceArray = JR.call(JR.get(this, :soundsFactoryInterface), :jm_getSoundInterfaceArray, [])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.lset(f, :player, nil)
        (jloop_n84163 = fn jloop_n84163, l_index ->
          if (l_index < JR.alength(l_soundInterfaceArray)) do
            if (JR.aget(l_soundInterfaceArray, l_index) != nil) do
                JR.lset(f, :player, JR.call(JR.aget(l_soundInterfaceArray, l_index), :jm_getPlayerP, []))
                if (JR.lget(f, :player) != nil) do
                    JR.call(JR.lget(f, :player), :jm_close, [])
                    JR.call(l_progressCanvas, :jm_addPortion, [100, JR.get(JR.get(this, :soundStrings), :CLOSING_SOUND), l_index])
                end
            end
            jloop_n84163.(jloop_n84163, JR.int32(l_index + 1))
          end
        end
        jloop_n84163.(jloop_n84163, 0))
    end)
  end
end


