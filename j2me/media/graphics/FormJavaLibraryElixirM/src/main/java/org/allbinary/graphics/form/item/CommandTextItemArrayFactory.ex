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
# package org.allbinary.graphics.form.item

defmodule CommandTextItemArrayFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :visitorInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
        
    nil
  end


  def jnew(p_visitorInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_visitorInterface)
    this
  end

  def jinit(this, p_visitorInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :visitorInterface, p_visitorInterface)
    end)
  end


  def jm_getInstance(this, p_vector, p_backgroundBasicColor, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_vectorUtil = VectorUtil.jm_getInstance()
        l_size = JR.call(l_vectorUtil, :jm_getSize, [p_vector])
        JR.call(JR.get(this, :list), :jm_clear, [])
        JR.lset(f, :textItem, nil)
        JR.lset(f, :priorityLimit, 7)
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_isLargeEnoughDisplayForBigMenu = (((JR.call(l_displayInfo, :jm_isPortrait, []) && (JR.call(l_displayInfo, :jm_getLastHeight, []) >= JR.get(ScreenInfo.jm_getInstance(), :MEDIUM_WIDTH)))) || ((!JR.call(l_displayInfo, :jm_isPortrait, []) && (JR.call(l_displayInfo, :jm_getLastWidth, []) >= JR.get(ScreenInfo.jm_getInstance(), :MEDIUM_WIDTH)))))
        if (!l_isLargeEnoughDisplayForBigMenu && (l_size > 3)) do
            JR.lset(f, :priorityLimit, 3)
        end
        JR.lset(f, :command, nil)
        (jloop_n73858 = fn jloop_n73858, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :command, JR.call(l_vectorUtil, :jm_elementAt, [p_vector, l_index]))
            if (JR.call(JR.lget(f, :command), :jm_getPriority, []) < JR.lget(f, :priorityLimit)) do
                l_aBoolean = JR.call(JR.get(this, :visitorInterface), :jm_visit, [JR.lget(f, :command)])
                if JR.call(l_aBoolean, :jm_booleanValue, []) do
                    JR.lset(f, :textItem, CommandTextItem.jnew(JR.lget(f, :command), MidpImageItem.jstatic_LAYOUT_DEFAULT(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), p_backgroundBasicColor, p_foregroundBasicColor))
                    JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :textItem)])
                end
            end
            jloop_n73858.(jloop_n73858, JR.int32(l_index + 1))
          end
        end
        jloop_n73858.(jloop_n73858, 0))
        l_textItemArray = JR.anew(JR.call(JR.get(this, :list), :jm_size, []), nil)
        l_size2 = JR.alength(l_textItemArray)
        (jloop_n74394 = fn jloop_n74394, l_index ->
          if (l_index < l_size2) do
            JR.aset(l_textItemArray, l_index, JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index))
            jloop_n74394.(jloop_n74394, JR.int32(l_index + 1))
          end
        end
        jloop_n74394.(jloop_n74394, 0))
        throw({:jreturn, l_textItemArray})
    end)
  end
end


