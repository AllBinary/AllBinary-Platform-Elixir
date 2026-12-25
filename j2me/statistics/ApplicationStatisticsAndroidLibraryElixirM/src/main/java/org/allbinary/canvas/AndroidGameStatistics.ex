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
# package org.allbinary.canvas

defmodule AndroidGameStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseGameStatistics
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initView), do: View
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :view, nil)
    JR.put(this, :totalOnDraws, 0)
    JR.put(this, :ANDROID_STRING_ARRAY, nil)
    JR.put(this, :TOTAL_ONDRAWS, nil)
    JR.put(this, :ONDRAWS_RATE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :view, BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER())
        
        JR.rput(this, :ANDROID_STRING_ARRAY, JR.anew(14, nil))
        JR.rput(this, :TOTAL_ONDRAWS, " Total onDraws: ")
        JR.rput(this, :ONDRAWS_RATE, " onDraws(/10) Sec: ")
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
      BaseGameStatistics.jinit(this)
      jinitfields(this)
        l_stringUtil = StringUtil.jm_getInstance()
        (jloop_n66963 = fn jloop_n66963, l_index ->
          if (l_index < JR.alength(JR.get(this, :ANDROID_STRING_ARRAY))) do
            JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), l_index, JR.get(l_stringUtil, :EMPTY_STRING))
            jloop_n66963.(jloop_n66963, JR.int32(l_index + 1))
          end
        end
        jloop_n66963.(jloop_n66963, 0))
    end)
  end


  def jm_initView(this, p_view) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BaseGameStatistics, :jm_init, [this])
        JR.rput(this, :view, ViewWrapper.jnew(p_view))
        JR.put(this, :totalOnDraws, 0)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :view), :jm_postInvalidate, [])
    end)
  end


  def jm_nextOnDraw(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :totalOnDraws, 1, :int64)
    end)
  end


  def jm_toStringArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringArray = JR.scall(BaseGameStatistics, :jm_toStringArray, [this])
        (jloop_n67479 = fn jloop_n67479, l_index ->
          if (l_index < JR.alength(l_stringArray)) do
            JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), l_index, JR.aget(l_stringArray, l_index))
            jloop_n67479.(jloop_n67479, JR.int32(l_index + 1))
          end
        end
        jloop_n67479.(jloop_n67479, 0))
        JR.lset(f, :totalTime, JR.call(JR.call(this, :jm_getTimeDelayHelper, []), :jm_getElapsed, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]))
        JR.lset(f, :totalTime, (div(JR.lget(f, :totalTime), 10000)))
        JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), 10, JR.get(this, :TOTAL_ONDRAWS))
        JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), 11, JR.str(JR.get(this, :totalOnDraws)))
        JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), 12, JR.get(this, :ONDRAWS_RATE))
        JR.aset(JR.get(this, :ANDROID_STRING_ARRAY), 13, JR.str(JR.ldiv(JR.get(this, :totalOnDraws), JR.lget(f, :totalTime))))
        throw({:jreturn, JR.get(this, :ANDROID_STRING_ARRAY)})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :totalTime, JR.call(JR.call(this, :jm_getTimeDelayHelper, []), :jm_getElapsed, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]))
        JR.lset(f, :totalTime, (div(JR.lget(f, :totalTime), 1000)))
        if (JR.lget(f, :totalTime) > 0) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.scall(BaseGameStatistics, :jm_toStringAt, [this, JR.lget(f, :totalTime)])])
            if (JR.get(this, :totalOnDraws) > 0) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TOTAL_ONDRAWS)])
                JR.call(l_stringBuffer, :jm_append, [JR.str(JR.get(this, :totalOnDraws))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ONDRAWS_RATE)])
                l_drawsOverTime = JR.str(JR.ldiv(JR.get(this, :totalOnDraws), JR.lget(f, :totalTime)))
                JR.call(l_stringBuffer, :jm_append, [l_drawsOverTime])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, JR.get(this, :NOT)})
        end
    end)
  end
end


