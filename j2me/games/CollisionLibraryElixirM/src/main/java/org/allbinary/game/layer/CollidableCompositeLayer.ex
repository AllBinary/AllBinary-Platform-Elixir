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
# package org.allbinary.game.layer

defmodule CollidableCompositeLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameLayer
  def jinterfaces(), do: [CollidableInterfaceCompositeInterface]
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCollidableInferface), do: CollidableBaseBehavior
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER(), do: JR.static_get(__MODULE__, :NULL_COLLIDABLE_COMPOSITE_LAYER, fn -> nil end)
  def jstatic_set_NULL_COLLIDABLE_COMPOSITE_LAYER(value), do: JR.static_put(__MODULE__, :NULL_COLLIDABLE_COMPOSITE_LAYER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COLLIDABLE_COMPOSITE_LAYER, fn -> jstatic_set_NULL_COLLIDABLE_COMPOSITE_LAYER(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :collidableInferface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :collidableInferface, JR.call(CollidableNeverCollideBehaviorFactory.jm_getInstance(), :jm_createBehavior, []))
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            CollidableCompositeLayer.jstatic_set_NULL_COLLIDABLE_COMPOSITE_LAYER(CollidableCompositeLayer.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION(), CollidableNeverCollideBehaviorFactory.jm_getInstance()))
        end
        throw({:jreturn, CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER()})
    end)
  end


  def jnew(p_name, p_layerInfo, p_viewPosition, p_collidableBaseBehaviorFactory) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_layerInfo, p_viewPosition, p_collidableBaseBehaviorFactory)
    this
  end

  def jinit(this, p_name, p_layerInfo, p_viewPosition, p_collidableBaseBehaviorFactory) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryGameLayer.jinit(this, p_name, p_layerInfo, p_viewPosition)
        CollidableCompositeLayer.jinitfields(this)
        if (p_collidableBaseBehaviorFactory != CollidableNeverCollideBehaviorFactory.jm_getInstance()) do
            JR.call(this, :jm_setCollidableInferface, [JR.call(p_collidableBaseBehaviorFactory, :jm_createBehavior, [])])
        end
    end)
  end


  def jm_getArtificialIntelligenceInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
        throw({:jreturn, ArtificialIntelligence.jm_getInstance()})
    end)
  end


  def jm_getCollidableInferface(this) do
    _ = this
    JR.get(this, :collidableInferface)
  end


  def jm_setCollidableInferface(this, p_collidableInferface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :collidableInferface, p_collidableInferface)
    end)
  end


  def jm_implmentsCollidableInterface(this) do
    _ = this
    true
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.scall(AllBinaryGameLayer, :jm_toStringAppend, [this, p_stringBuffer])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(p_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getCollidableInferface, []), :jm_toString, [])])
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


