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
# package org.allbinary.game.layer.special

defmodule CollidableDestroyableDamageableLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableCompositeLayer
  def jinterfaces(), do: [DestroyableInterface, DamageableInterface, PickupCompositeInterface, SpecialGameInputInterface]
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_onDestroyed), do: DestroyedEvent
  def jparam_type(:jm_setPickupBehavior), do: PickupBehavior
  def jparam_type(:jm_addPart), do: PickedUpLayerInterfaceFactoryInterface
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(), do: JR.static_get(__MODULE__, :NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, fn -> nil end)
  def jstatic_set_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(value), do: JR.static_put(__MODULE__, :NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, value)
def jstatic_READYFOREXPLOSION(), do: "ReadyForExplosion: "
  def jstatic_set_READYFOREXPLOSION(value), do: JR.static_put(__MODULE__, :READYFOREXPLOSION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, fn -> jstatic_set_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :groupInterface, nil)
    JR.put(this, :readyForExplosion, false)
    JR.put(this, :initWidth, 0)
    JR.put(this, :initHeight, 0)
    JR.put(this, :initX, 0)
    JR.put(this, :initY, 0)
    JR.put(this, :initZ, 0)
    JR.put(this, :partInterfaceArrayP, nil)
    JR.put(this, :pickupBehavior, nil)
    JR.put(this, :allBinaryGameLayerManagerP, nil)
    JR.put(this, :isDraggable, false)
    JR.put(this, :isDragged, false)
    JR.put(this, :isDropped, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        JR.rput(this, :partInterfaceArrayP, PartInterfaceUtil.jm_getZeroArray())
        
        JR.rput(this, :allBinaryGameLayerManagerP, AllBinaryGameLayerManager.jm_getNullInstance())
        JR.put(this, :isDraggable, false)
        JR.put(this, :isDragged, false)
        JR.put(this, :isDropped, false)
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            CollidableDestroyableDamageableLayer.jstatic_set_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(CollidableDestroyableDamageableLayer.jnew(JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION()))
        end
        throw({:jreturn, CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER()})
    end)
  end


  def jnew(p_groupInterface, p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_groupInterface, p_name, p_layerInfo, p_viewPosition)
    this
  end

  def jinit(this, p_groupInterface, p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableCompositeLayer.jinit(this, p_name, p_layerInfo, p_viewPosition, CollidableNeverCollideBehaviorFactory.jm_getInstance())
        CollidableDestroyableDamageableLayer.jinitfields(this)
        JR.put(this, :initWidth, JR.call(p_layerInfo, :jm_getWidth, []))
        JR.put(this, :initHeight, JR.call(p_layerInfo, :jm_getHeight, []))
        JR.rput(this, :groupInterface, p_groupInterface)
        JR.rput(this, :pickupBehavior, PickupBehavior.jm_getNullInstance())
    end)
  end


  def jm_initPosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setPosition, [JR.get(this, :initX), JR.get(this, :initY), JR.get(this, :initZ)])
    end)
  end


  def jm_initPositionXYZ(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initX, p_x)
        JR.put(this, :initY, p_y)
        JR.put(this, :initZ, p_z)
    end)
  end

  def jm_initPositionXYZ(this, a1, a2, a3), do: JR.scall(CollidableCompositeLayer, :jm_initPositionXYZ, [this, a1, a2, a3])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CollidableCompositeLayer, :jm_paint, [this, p_graphics])
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(CollidableCompositeLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_getDamage(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_getDamage, [this, a1])


  def jm_isDestroyed(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getGroupInterface(this) do
    _ = this
    JR.get(this, :groupInterface)
  end


  def jm_setGroupInterface(this, p_teamInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :groupInterface, p_teamInterface)
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryGameLayerManagerP, p_allBinaryGameLayerManager)
        if (JR.get(this, :allBinaryGameLayerManagerP) == nil) do
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
    end)
  end


  def jm_isReadyForExplosion(this) do
    _ = this
    JR.get(this, :readyForExplosion)
  end


  def jm_setReadyForExplosion(this, p_isReadyForExplosion) when is_boolean(p_isReadyForExplosion) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :readyForExplosion, p_isReadyForExplosion)
    end)
  end

  def jm_setReadyForExplosion(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_setReadyForExplosion, [this, a1])


  def jm_getInitWidth(this) do
    _ = this
    JR.get(this, :initWidth)
  end


  def jm_getInitHeight(this) do
    _ = this
    JR.get(this, :initHeight)
  end


  def jm_getInitX(this) do
    _ = this
    JR.get(this, :initX)
  end


  def jm_getInitY(this) do
    _ = this
    JR.get(this, :initY)
  end


  def jm_up(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_down(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_strafeLeft(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_strafeRight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_fire(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_special1(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_special2(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_special3(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_special4(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_special5(this, p_layerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_upAnalog(this, p_yAnalogValue) when is_integer(p_yAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_upAnalog(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_upAnalog, [this, a1])


  def jm_downAnalog(this, p_yAnalogValue) when is_integer(p_yAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_downAnalog(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_downAnalog, [this, a1])


  def jm_rightAnalog(this, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_rightAnalog(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_rightAnalog, [this, a1])


  def jm_leftAnalog(this, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_leftAnalog(this, a1), do: JR.scall(CollidableCompositeLayer, :jm_leftAnalog, [this, a1])


  def jm_rightTrigger(this, p_layerManager, p_gameKeyEvent, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_rightTrigger(this, a1, a2, a3), do: JR.scall(CollidableCompositeLayer, :jm_rightTrigger, [this, a1, a2, a3])


  def jm_leftTrigger(this, p_layerManager, p_gameKeyEvent, p_xAnalogValue) when is_integer(p_xAnalogValue) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_leftTrigger(this, a1, a2, a3), do: JR.scall(CollidableCompositeLayer, :jm_leftTrigger, [this, a1, a2, a3])


  def jm_onDestroyed(this, p_destroyedEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getPickupBehavior(this) do
    _ = this
    JR.get(this, :pickupBehavior)
  end


  def jm_setPickupBehavior(this, p_pickupBehavior) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pickupBehavior, p_pickupBehavior)
    end)
  end


  def jm_addPart(this, p_pickedUpLayerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setPartInterfaceArray(this, p_partInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :partInterfaceArrayP, p_partInterfaceArray)
    end)
  end


  def jm_getPartInterfaceArray(this) do
    _ = this
    JR.get(this, :partInterfaceArrayP)
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        JR.scall(CollidableCompositeLayer, :jm_toStringAppend, [this, p_stringBuffer])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        l_groupInterfaceArray = JR.call(this, :jm_getGroupInterface, [])
        l_size = JR.alength(l_groupInterfaceArray)
        (jloop_n81407 = fn jloop_n81407, l_index ->
          if (l_index < l_size) do
            JR.call(p_stringBuffer, :jm_append, [JR.call(JR.aget(l_groupInterfaceArray, l_index), :jm_toString, [])])
            JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA)])
            jloop_n81407.(jloop_n81407, JR.int32(l_index + 1))
          end
        end
        jloop_n81407.(jloop_n81407, 0))
        l_pickupBehavior = JR.call(this, :jm_getPickupBehavior, [])
        if (l_pickupBehavior != nil) do
            JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
            JR.call(p_stringBuffer, :jm_append, [JR.call(l_pickupBehavior, :jm_toString, [])])
        end
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(p_stringBuffer, :jm_append, [CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION()])
        JR.call(p_stringBuffer, :jm_appendboolean, [JR.get(this, :readyForExplosion)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonStrings), :INIT)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :X_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.get(this, :initX)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Y_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.get(this, :initX)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Z_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.get(this, :initZ)])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(this, :jm_toStringAppend, [l_stringBuffer])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


