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
# package org.allbinary.graphics.j2me.workarea.canvas.event

defmodule MyCanvasEventService do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_addListener, 1), do: true
  def jstatic_method?(:jm_removeListener, 1), do: true
  def jstatic_method?(:jm_fire, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_listenerList(), do: JR.static_get(__MODULE__, :listenerList, fn -> nil end)
  def jstatic_set_listenerList(value), do: JR.static_put(__MODULE__, :listenerList, value)
def jstatic_DELETE(), do: JR.static_get(__MODULE__, :DELETE, fn -> "delete" end)
  def jstatic_set_DELETE(value), do: JR.static_put(__MODULE__, :DELETE, value)
def jstatic_DUPLICATE(), do: JR.static_get(__MODULE__, :DUPLICATE, fn -> "duplicate" end)
  def jstatic_set_DUPLICATE(value), do: JR.static_put(__MODULE__, :DUPLICATE, value)
def jstatic_SELECT(), do: JR.static_get(__MODULE__, :SELECT, fn -> "select" end)
  def jstatic_set_SELECT(value), do: JR.static_put(__MODULE__, :SELECT, value)
def jstatic_ROTATE(), do: JR.static_get(__MODULE__, :ROTATE, fn -> "rotate" end)
  def jstatic_set_ROTATE(value), do: JR.static_put(__MODULE__, :ROTATE, value)
def jstatic_EXPLODE(), do: JR.static_get(__MODULE__, :EXPLODE, fn -> "explode" end)
  def jstatic_set_EXPLODE(value), do: JR.static_put(__MODULE__, :EXPLODE, value)
def jstatic_AUTOEXPLODE(), do: JR.static_get(__MODULE__, :AUTOEXPLODE, fn -> "autoExplode" end)
  def jstatic_set_AUTOEXPLODE(value), do: JR.static_put(__MODULE__, :AUTOEXPLODE, value)
def jstatic_CENTER(), do: JR.static_get(__MODULE__, :CENTER, fn -> "center" end)
  def jstatic_set_CENTER(value), do: JR.static_put(__MODULE__, :CENTER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :listenerList, fn -> jstatic_set_listenerList(EventListenerList.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_addListener(p_listener) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(MyCanvasEventService.jstatic_listenerList(), :jm_add, [JR.class_name(p_listener), p_listener])
    end)
  end


  def jm_removeListener(p_listener) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(MyCanvasEventService.jstatic_listenerList(), :jm_remove, [JR.class_name(p_listener), p_listener])
    end)
  end


  def jm_fire(p_evt) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_listeners = JR.call(MyCanvasEventService.jstatic_listenerList(), :jm_getListenerList, [])
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_listeners)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            if (JR.aget(l_listeners, JR.lget(f, :i)) == JR.class_name(JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1)))) do
                if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_DELETE()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_delete, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_DUPLICATE()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_duplicate, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_SELECT()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_select, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_ROTATE()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_rotate, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_EXPLODE()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_explode, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_AUTOEXPLODE()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_autoExplode, [p_evt])
                else
                    if (JR.call(JR.call(p_evt, :jm_getCommand, []), :jm_compareTo, [MyCanvasEventService.jstatic_CENTER()]) == 0) do
                    JR.call((JR.aget(l_listeners, JR.int32(JR.lget(f, :i) + 1))), :jm_center, [p_evt])
                end
                end
                end
                end
                end
                end
                end
            end
        end)
    end)
  end
end


