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
# package org.allbinary.input.motion.gesture

defmodule MotionGestureRecognizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :j2seMath, nil)
    JR.put(this, :origin, nil)
    JR.put(this, :previous, nil)
    JR.put(this, :intermediate, nil)
    JR.put(this, :line, nil)
    JR.put(this, :motionGesturesHandler, nil)
    JR.put(this, :movedMotionGesturesHandler, nil)
    JR.put(this, :scrolledMotionGesturesHandler, nil)
    JR.put(this, :motionEventCircularPool, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :j2seMath, J2SEMath.jm_getInstance())
        JR.rput(this, :origin, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.rput(this, :previous, JR.get(this, :origin))
        JR.rput(this, :intermediate, JR.get(this, :origin))
        JR.rput(this, :line, Line.jnew(JR.get(this, :origin), JR.get(this, :origin)))
        
        
        
        
    nil
  end


  def jnew(p_id) when is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id)
    this
  end

  def jinit(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :motionEventCircularPool, MotionEventCircularPool.jm_createPool(p_id))
        JR.lset(f, :motionGesturesHandler, BasicEventHandler.jnew())
        JR.lset(f, :movedMotionGesturesHandler, JR.lget(f, :motionGesturesHandler))
        JR.lset(f, :scrolledMotionGesturesHandler, JR.lget(f, :motionGesturesHandler))
        try do
            JR.lset(f, :motionGesturesHandler, BasicMotionGesturesHandler.jm_getInstance())
            JR.lset(f, :movedMotionGesturesHandler, MovedMotionGesturesHandler.jm_getInstance())
            JR.lset(f, :scrolledMotionGesturesHandler, ScrolledMotionGesturesHandler.jm_getInstance())
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :motionGesturesHandler, JR.lget(f, :motionGesturesHandler))
        JR.rput(this, :movedMotionGesturesHandler, JR.lget(f, :movedMotionGesturesHandler))
        JR.rput(this, :scrolledMotionGesturesHandler, JR.lget(f, :scrolledMotionGesturesHandler))
    end)
  end


  def jm_processPressedMotionEvent(this, p_current, p_deviceId, p_button) when is_integer(p_deviceId) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :intermediate, JR.get(this, :origin))
        JR.rput(this, :previous, JR.get(this, :origin))
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.get(TouchMotionGestureFactory.jm_getInstance(), :PRESSED)])
        JR.call(l_event, :jm_setPreviousPoint, [JR.get(this, :previous)])
        JR.call(l_event, :jm_setCurrentPoint, [p_current])
        JR.call(JR.get(this, :motionGesturesHandler), :jm_fireEvent, [l_event])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleasedMotionEvent(this, p_current, p_deviceId, p_button) when is_integer(p_deviceId) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.get(TouchMotionGestureFactory.jm_getInstance(), :RELEASED)])
        JR.call(l_event, :jm_setPreviousPoint, [JR.get(this, :previous)])
        JR.call(l_event, :jm_setCurrentPoint, [p_current])
        JR.call(JR.get(this, :motionGesturesHandler), :jm_fireEvent, [l_event])
        throw({:jreturn, true})
    end)
  end


  def jm_processDraggedMotionEvent(this, p_current, p_deviceId, p_buttonMask) when is_integer(p_deviceId) and is_integer(p_buttonMask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :previous) == JR.get(this, :origin)) || (JR.get(this, :intermediate) == JR.get(this, :origin))) do
            JR.rput(this, :previous, p_current)
            JR.rput(this, :intermediate, p_current)
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :line), :jm_setP1, [JR.get(this, :previous)])
        JR.call(JR.get(this, :line), :jm_setP2, [p_current])
        l_minimumMotionGesture = JR.call(MotionGestureConfigurationFactory.jm_getInstance(), :jm_getMinimumMotionGesture, [])
        if ((JR.call(JR.get(this, :j2seMath), :jm_abs, [JR.f32(JR.call(JR.get(this, :line), :jm_getDeltaX, []))]) < l_minimumMotionGesture) && (JR.call(JR.get(this, :j2seMath), :jm_abs, [JR.f32(JR.call(JR.get(this, :line), :jm_getDeltaY, []))]) < l_minimumMotionGesture)) do
            JR.rput(this, :intermediate, p_current)
            throw({:jreturn, nil})
        end
        l_gradient = JR.call(JR.get(this, :line), :jm_getGradient, [])
        l_absGradient = (JR.call(JR.get(this, :j2seMath), :jm_abs, [JR.f32(l_gradient)]) * 1.0)
        l_conf = MotionGestureConfigurationFactory.jm_getInstance()
        l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :NO_MOTION))
        JR.lset(f, :diagonalToleranceHigher, 12.0)
        JR.lset(f, :diagonalToleranceLower, 12.0)
        if JR.call(l_conf, :jm_isDiagonalMotionGestureAllowed, []) do
            JR.lset(f, :diagonalToleranceHigher, ((JR.int32(90 - JR.call(l_conf, :jm_getDiagonalTolerance, []))) * 1.0))
            JR.lset(f, :diagonalToleranceLower, (JR.call(l_conf, :jm_getDiagonalTolerance, []) * 1.0))
        end
        if (l_absGradient > :math.tan(:math.toRadians(JR.lget(f, :diagonalToleranceHigher)))) do
            if (JR.call(JR.get(this, :line), :jm_getDeltaY, []) > 0.0) do
                JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :UP))
            else
                JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :DOWN))
            end
        else
            if (l_absGradient < :math.tan(:math.toRadians(JR.lget(f, :diagonalToleranceLower)))) do
                if (JR.call(JR.get(this, :line), :jm_getDeltaX, []) > 0.0) do
                    JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :LEFT))
                else
                    JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :RIGHT))
                end
            else
                if (l_gradient > 0.0) do
                    if (JR.call(JR.get(this, :line), :jm_getDeltaX, []) > 0.0) do
                        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :DIAGONAL_UP_LEFT))
                    else
                        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :DIAGONAL_DOWN_RIGHT))
                    end
                else
                    if (JR.call(JR.get(this, :line), :jm_getDeltaX, []) > 0.0) do
                        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :DIAGONAL_DOWN_LEFT))
                    else
                        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :DIAGONAL_UP_RIGHT))
                    end
                end
            end
        end
        JR.rput(this, :previous, p_current)
        JR.rput(this, :intermediate, p_current)
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.lget(f, :newMotionGesture)])
        JR.call(l_event, :jm_setPreviousPoint, [JR.get(this, :previous)])
        JR.call(l_event, :jm_setCurrentPoint, [p_current])
        JR.call(JR.get(this, :motionGesturesHandler), :jm_fireEvent, [l_event])
        throw({:jreturn, nil})
    end)
  end


  def jm_processMovedMotionEvent(this, p_current, p_deviceId, p_button) when is_integer(p_deviceId) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.get(TouchMotionGestureFactory.jm_getInstance(), :NO_MOTION)])
        JR.call(l_event, :jm_setPreviousPoint, [JR.get(this, :previous)])
        JR.call(l_event, :jm_setCurrentPoint, [p_current])
        JR.call(JR.get(this, :movedMotionGesturesHandler), :jm_fireEvent, [l_event])
        throw({:jreturn, true})
    end)
  end


  def jm_processScrolledMotionEvent(this, p_current, p_deviceId, p_button) when is_integer(p_deviceId) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
        JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :NO_MOTION))
        if (p_button > 0) do
            JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :SCROLL_UP))
        else
            if (p_button < 0) do
            JR.lset(f, :newMotionGesture, JR.get(l_touchMotionGestureFactory, :SCROLL_DOWN))
        end
        end
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.lget(f, :newMotionGesture)])
        JR.call(l_event, :jm_setPreviousPoint, [JR.get(this, :previous)])
        JR.call(l_event, :jm_setCurrentPoint, [p_current])
        JR.call(JR.get(this, :scrolledMotionGesturesHandler), :jm_fireEvent, [l_event])
        throw({:jreturn, true})
    end)
  end


  def jm_getMotionGesturesHandler(this) do
    _ = this
    JR.get(this, :motionGesturesHandler)
  end
end


