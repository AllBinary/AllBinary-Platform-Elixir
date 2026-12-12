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

defmodule DiveAndDirectionalTrackingAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasicAI
  def jinterfaces(), do: [TrackingEventListenerInterface, DestroyedEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(:jm_target), do: AllBinaryLayerManager
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onMovement), do: TrackingEvent
  def jparam_type(:jm_onDestroyed), do: DestroyedEvent
  def jparam_type(:jm_setLastDirection), do: Direction
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    JR.put(this, :directionFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :list, nil)
    JR.put(this, :directionalInterface, nil)
    JR.put(this, :velocityInterface, nil)
    JR.put(this, :directionToKeyMap, nil)
    JR.put(this, :initialDropped, false)
    JR.put(this, :diveP, false)
    JR.put(this, :directionOfTarget, nil)
    JR.put(this, :MIN_DISTANCE, 0)
    JR.put(this, :lastTrackingLayerInterface, nil)
    JR.put(this, :artificialIntelligenceInterface, nil)
    JR.put(this, :aiVistor, nil)
    JR.put(this, :lastDirection, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :mathUtil, MathUtil.jm_getInstance())
        JR.put(this, :directionFactory, DirectionFactory.jm_getInstance())
        JR.put(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.put(this, :timeDelayHelper, TimeDelayHelper.jnew(500))
        JR.put(this, :list, BasicArrayListD.jnew())
        
        
        JR.put(this, :directionToKeyMap, JR.afrom([MidpCanvas.jstatic_LEFT(), MidpCanvas.jstatic_DOWN(), MidpCanvas.jstatic_UP(), MidpCanvas.jstatic_RIGHT()]))
        
        
        JR.put(this, :directionOfTarget, Direction.jm_getInstance(0))
        JR.put(this, :MIN_DISTANCE, 40)
        JR.put(this, :lastTrackingLayerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        
        
        JR.put(this, :lastDirection, JR.get(DirectionFactory.jm_getInstance(), :NO_DIRECTION))
    nil
  end


  def jnew(p_ownerLayerInterface, p_artificialIntelligenceInterface, p_gameInput, p_visitor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_artificialIntelligenceInterface, p_gameInput, p_visitor)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_artificialIntelligenceInterface, p_gameInput, p_visitor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        DiveAndDirectionalTrackingAI.jinitfields(this)
        JR.put(this, :aiVistor, p_visitor)
        JR.put(this, :artificialIntelligenceInterface, p_artificialIntelligenceInterface)
        l_directionalCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.put(this, :directionalInterface, JR.call(l_directionalCompositeInterface, :jm_getDirectionalInterface, []))
        l_velocityInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.put(this, :velocityInterface, JR.call(l_velocityInterfaceCompositeInterface, :jm_getVelocityProperties, []))
        JR.call(DestroyedEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isBeyondTarget, []) do
            JR.call(this, :jm_init, [])
            JR.call(JR.get(this, :velocityInterface), :jm_zero, [])
        end
        if !JR.get(this, :diveP) do
            JR.call(this, :jm_target, [p_allBinaryLayerManager])
        else
            JR.call(this, :jm_dive, [])
            JR.call(this, :jm_attack, [])
        end
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :diveP, false)
        JR.put(this, :directionOfTarget, JR.get(DirectionFactory.jm_getInstance(), :NOT_BORDERED_WITH))
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
    end)
  end


  def jm_target(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :list), :jm_size, []) == 0) do
            throw({:jreturn, nil})
        end
        l_lastTrackingEvent = JR.call(JR.get(this, :list), :jm_removeAt, [0])
        JR.put(this, :lastTrackingLayerInterface, JR.call(l_lastTrackingEvent, :jm_getLayerInterface, []))
        l_layerInterface = JR.get(this, :lastTrackingLayerInterface)
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_groupArray = JR.call(l_layerInterface, :jm_getGroupInterface, [])
        l_ownerGroupArray = JR.call(l_ownerLayerInterface, :jm_getGroupInterface, [])
        if (l_groupArray == l_ownerGroupArray) do
            throw({:jreturn, nil})
        end
        l_x = JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getXP, [])
        l_y = JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getYP, [])
        l_yDistance = ((JR.call(l_ownerLayerInterface, :jm_getYP, []) - l_y) - JR.call(l_ownerLayerInterface, :jm_getHeight, []))
        l_xDistance = ((JR.call(l_ownerLayerInterface, :jm_getXP, []) - l_x) - JR.call(l_ownerLayerInterface, :jm_getWidth, []))
        l_directionFactory = DirectionFactory.jm_getInstance()
        if (JR.call(JR.get(this, :mathUtil), :jm_abs, [l_yDistance]) > JR.call(JR.get(this, :mathUtil), :jm_abs, [l_xDistance])) do
            if (l_yDistance > JR.get(this, :MIN_DISTANCE)) do
                JR.put(this, :directionOfTarget, JR.get(l_directionFactory, :UP))
            else
                if (l_yDistance < -JR.get(this, :MIN_DISTANCE)) do
                JR.put(this, :directionOfTarget, JR.get(l_directionFactory, :DOWN))
            end
            end
        else
            if (l_xDistance > JR.get(this, :MIN_DISTANCE)) do
                JR.put(this, :directionOfTarget, JR.get(l_directionFactory, :LEFT))
            else
                if (l_xDistance < -JR.get(this, :MIN_DISTANCE)) do
                JR.put(this, :directionOfTarget, JR.get(l_directionFactory, :RIGHT))
            end
            end
        end
        if (!JR.get(this, :initialDropped) && (JR.get(this, :directionOfTarget) != JR.get(l_directionFactory, :NOT_BORDERED_WITH))) do
            JR.call(this, :jm_drop, [])
        end
        if JR.get(this, :initialDropped) do
            if ((JR.get(this, :directionOfTarget) == JR.get(l_directionFactory, :UP)) || (JR.get(this, :directionOfTarget) == JR.get(l_directionFactory, :DOWN))) do
                JR.call(this, :jm_verticalTargeting, [l_x])
            else
                if ((JR.get(this, :directionOfTarget) == JR.get(l_directionFactory, :LEFT)) || (JR.get(this, :directionOfTarget) == JR.get(l_directionFactory, :RIGHT))) do
                JR.call(this, :jm_horizontalTargeting, [l_y])
            else
                JR.call(JR.get(this, :artificialIntelligenceInterface), :jm_processAI, [p_allBinaryLayerManager])
            end
            end
        end
    end)
  end


  def jm_verticalTargeting(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        if (JR.call(l_ownerLayerInterface, :jm_getXP, []) < p_x) do
            JR.call(this, :jm_moveRight, [])
        end
        if (JR.call(l_ownerLayerInterface, :jm_getXP, []) > p_x) do
            JR.call(this, :jm_moveLeft, [])
        end
        if ((JR.call(l_ownerLayerInterface, :jm_getXP, []) > JR.int32(p_x - 3)) && (JR.call(l_ownerLayerInterface, :jm_getXP, []) < JR.int32(p_x + 3))) do
            JR.call(this, :jm_setDive, [])
        end
    end)
  end

  def jm_verticalTargeting(this, a1), do: JR.scall(BasicAI, :jm_verticalTargeting, [this, a1])


  def jm_horizontalTargeting(this, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        if (JR.call(l_ownerLayerInterface, :jm_getYP, []) < p_y) do
            JR.call(this, :jm_moveDown, [])
        end
        if (JR.call(l_ownerLayerInterface, :jm_getYP, []) > p_y) do
            JR.call(this, :jm_moveUp, [])
        end
        if ((JR.call(l_ownerLayerInterface, :jm_getYP, []) > JR.int32(p_y - 3)) && (JR.call(l_ownerLayerInterface, :jm_getYP, []) < JR.int32(p_y + 3))) do
            JR.call(this, :jm_setDive, [])
        end
    end)
  end

  def jm_horizontalTargeting(this, a1), do: JR.scall(BasicAI, :jm_horizontalTargeting, [this, a1])


  def jm_setDive(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :diveP, true)
        JR.call(JR.get(this, :velocityInterface), :jm_zero, [])
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
    end)
  end


  def jm_moveRight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastDirection, [JR.get(JR.get(this, :directionFactory), :RIGHT)])
        JR.call(JR.get(this, :directionalInterface), :jm_setFrameByDirection, [JR.get(this, :lastDirection)])
        JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
    end)
  end


  def jm_moveLeft(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastDirection, [JR.get(JR.get(this, :directionFactory), :LEFT)])
        JR.call(JR.get(this, :directionalInterface), :jm_setFrameByDirection, [JR.get(this, :lastDirection)])
        JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
    end)
  end


  def jm_moveDown(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastDirection, [JR.get(JR.get(this, :directionFactory), :DOWN)])
        JR.call(JR.get(this, :directionalInterface), :jm_setFrameByDirection, [JR.get(this, :lastDirection)])
        JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
    end)
  end


  def jm_moveUp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastDirection, [JR.get(JR.get(this, :directionFactory), :UP)])
        JR.call(JR.get(this, :directionalInterface), :jm_setFrameByDirection, [JR.get(this, :lastDirection)])
        JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
    end)
  end


  def jm_dive(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :directionalInterface), :jm_setFrameByDirection, [JR.get(this, :directionOfTarget)])
        JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
    end)
  end


  def jm_attack(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            JR.put(this, :initialDropped, true)
            JR.call(JR.get(this, :aiVistor), :jm_visit, [this])
        end
    end)
  end


  def jm_isBeyondTarget(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :directionOfTarget) == JR.get(JR.get(this, :directionFactory), :DOWN)) do
            if (JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getYP, []) > JR.add(JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getYP, []), JR.get(this, :MIN_DISTANCE))) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            if (JR.get(this, :directionOfTarget) == JR.get(JR.get(this, :directionFactory), :UP)) do
            if (JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getYP, []) < JR.add(JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getYP, []), JR.get(this, :MIN_DISTANCE))) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            if (JR.get(this, :directionOfTarget) == JR.get(JR.get(this, :directionFactory), :RIGHT)) do
            if (JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getXP, []) > JR.add(JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getXP, []), JR.get(this, :MIN_DISTANCE))) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            if (JR.get(this, :directionOfTarget) == JR.get(JR.get(this, :directionFactory), :LEFT)) do
            if (JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getXP, []) < JR.add(JR.call(JR.get(this, :lastTrackingLayerInterface), :jm_getXP, []), JR.get(this, :MIN_DISTANCE))) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            throw({:jreturn, false})
        end
        end
        end
        end
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onMovement(this, p_trackingEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_trackingEvent])
    end)
  end


  def jm_onDestroyed(this, p_destroyedEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getOwnerLayerInterface, []) == JR.call(p_destroyedEvent, :jm_getLayerInterface, [])) do
            JR.call(TrackingEventHandler.jm_getInstance(), :jm_removeListener, [this])
            JR.call(DestroyedEventHandler.jm_getInstance(), :jm_removeListener, [this])
        end
    end)
  end


  def jm_setLastDirection(this, p_lastDirection) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lastDirection, p_lastDirection)
        l_value = JR.call(JR.call(this, :jm_getLastDirection, []), :jm_getValue, [])
        if (l_value < 4) do
            JR.scall(BasicAI, :jm_setLastKey, [this, JR.aget(JR.get(this, :directionToKeyMap), l_value)])
        end
    end)
  end


  def jm_setLastKey(this, p_lastKey) when is_integer(p_lastKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicAI, :jm_setLastKey, [this, p_lastKey])
        if (JR.call(this, :jm_getLastKey, []) == MidpCanvas.jstatic_LEFT()) do
            JR.put(this, :lastDirection, JR.get(DirectionFactory.jm_getInstance(), :LEFT))
        else
            if (JR.call(this, :jm_getLastKey, []) == MidpCanvas.jstatic_DOWN()) do
            JR.put(this, :lastDirection, JR.get(DirectionFactory.jm_getInstance(), :DOWN))
        else
            if (JR.call(this, :jm_getLastKey, []) == MidpCanvas.jstatic_UP()) do
            JR.put(this, :lastDirection, JR.get(DirectionFactory.jm_getInstance(), :UP))
        else
            if (JR.call(this, :jm_getLastKey, []) == MidpCanvas.jstatic_RIGHT()) do
            JR.put(this, :lastDirection, JR.get(DirectionFactory.jm_getInstance(), :RIGHT))
        end
        end
        end
        end
    end)
  end

  def jm_setLastKey(this, a1), do: JR.scall(BasicAI, :jm_setLastKey, [this, a1])


  def jm_getLastDirection(this) do
    _ = this
    JR.get(this, :lastDirection)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(BasicAI, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [" LastDirection: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getLastDirection, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


