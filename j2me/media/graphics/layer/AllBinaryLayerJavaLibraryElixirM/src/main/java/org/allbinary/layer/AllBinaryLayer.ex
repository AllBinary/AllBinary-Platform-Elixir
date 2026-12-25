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
# package org.allbinary.layer

defmodule AllBinaryLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Layer
  def jinterfaces(), do: [LayerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_onChangeEvent), do: ViewPositionEvent
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setViewPosition), do: ViewPositionBase
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_NULL_ALLBINARY_LAYER(), do: JR.static_get(__MODULE__, :NULL_ALLBINARY_LAYER, fn -> nil end)
  def jstatic_set_NULL_ALLBINARY_LAYER(value), do: JR.static_put(__MODULE__, :NULL_ALLBINARY_LAYER, value)
def jstatic_TYPE(), do: "Type: "
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ALLBINARY_LAYER, fn -> jstatic_set_NULL_ALLBINARY_LAYER(AllBinaryLayer.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :viewPositionEvent, nil)
    JR.put(this, :halfWidth, 0)
    JR.put(this, :halfHeight, 0)
    JR.put(this, :name, nil)
    JR.put(this, :viewPosition, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :viewPositionEvent, ViewPositionEvent.jnew(this))
        
        
        
        JR.rput(this, :viewPosition, ViewPositionBase.jstatic_NULL_VIEW_POSITION())
    nil
  end


  def jnew(p_name, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_rectangle, p_viewPosition)
    this
  end

  def jinit(this, p_name, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Layer.jinit(this, JR.call(p_rectangle, :jm_getWidth, []), JR.call(p_rectangle, :jm_getHeight, []))
        AllBinaryLayer.jinitfields(this)
        JR.lset(f, :localName, nil)
        JR.lset(f, :localName, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_name]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this]))]), :jm_toString, []))
        JR.rput(this, :name, JR.lget(f, :localName))
        l_point = JR.call(p_rectangle, :jm_getPoint, [])
        JR.call(this, :jm_setPosition, [JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, []), JR.call(l_point, :jm_getZ, [])])
        JR.call(this, :jm_setHalfWidth, [(Bitwise.bsr(JR.call(this, :jm_getWidth, []), 1))])
        JR.call(this, :jm_setHalfHeight, [(Bitwise.bsr(JR.call(this, :jm_getHeight, []), 1))])
        JR.rput(this, :viewPosition, p_viewPosition)
        JR.call(JR.get(this, :viewPosition), :jm_setAllbinaryLayer, [this])
    end)
  end


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(Layer, :jm_setPosition, [this, p_x, p_y, p_z])
    end)
  end

  def jm_setPosition(this, a1, a2, a3), do: JR.scall(Layer, :jm_setPosition, [this, a1, a2, a3])


  def jm_moveDXYZ(this, p_dx, p_dy, p_dz) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_dz) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(Layer, :jm_moveDXYZ, [this, p_dx, p_dy, p_dz])
    end)
  end

  def jm_moveDXYZ(this, a1, a2, a3), do: JR.scall(Layer, :jm_moveDXYZ, [this, a1, a2, a3])


  def jm_getXP(this) do
    _ = this
    JR.scall(Layer, :jm_getXP, [this])
  end


  def jm_getYP(this) do
    _ = this
    JR.scall(Layer, :jm_getYP, [this])
  end


  def jm_getZP(this) do
    _ = this
    JR.scall(Layer, :jm_getZP, [this])
  end


  def jm_getWidth(this) do
    _ = this
    JR.scall(Layer, :jm_getWidth, [this])
  end


  def jm_getHeight(this) do
    _ = this
    JR.scall(Layer, :jm_getHeight, [this])
  end


  def jm_setVisible(this, p_visible) when is_boolean(p_visible) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(Layer, :jm_setVisible, [this, p_visible])
    end)
  end

  def jm_setVisible(this, a1), do: JR.scall(Layer, :jm_setVisible, [this, a1])


  def jm_isVisible(this) do
    _ = this
    JR.scall(Layer, :jm_isVisible, [this])
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(Layer, :jm_paint, [this, p_graphics])
    end)
  end


  def jm_onChangeEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_release(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getX2(this) do
    _ = this
    JR.int32(JR.call(this, :jm_getXP, []) + JR.call(this, :jm_getWidth, []))
  end


  def jm_getY2(this) do
    _ = this
    JR.int32(JR.call(this, :jm_getYP, []) + JR.call(this, :jm_getHeight, []))
  end


  def jm_getZ2(this) do
    _ = this
    JR.int32((JR.int64(JR.call(this, :jm_getZP, []) + JR.call(this, :jm_getDepth, []))))
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setHalfWidth(this, p_halfWidth) when is_integer(p_halfWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :halfWidth, p_halfWidth)
    end)
  end

  def jm_setHalfWidth(this, a1), do: JR.scall(Layer, :jm_setHalfWidth, [this, a1])


  def jm_getHalfWidth(this) do
    _ = this
    JR.get(this, :halfWidth)
  end


  def jm_setHalfHeight(this, p_halfHeight) when is_integer(p_halfHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :halfHeight, p_halfHeight)
    end)
  end

  def jm_setHalfHeight(this, a1), do: JR.scall(Layer, :jm_setHalfHeight, [this, a1])


  def jm_getHalfHeight(this) do
    _ = this
    JR.get(this, :halfHeight)
  end


  def jm_getHalfDepth(this) do
    _ = this
    div(JR.int32(JR.call(this, :jm_getDepth, [])), 2)
  end


  def jm_getViewPosition(this) do
    _ = this
    JR.get(this, :viewPosition)
  end


  def jm_setViewPosition(this, p_viewPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :viewPosition, p_viewPosition)
    end)
  end


  def jm_getGroupInterface(this) do
    _ = this
    JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY)
  end


  def jm_implmentsTickableInterface(this) do
    _ = this
    false
  end


  def jm_implmentsGameInputInterface(this) do
    _ = this
    false
  end


  def jm_implmentsArtificialIntelligenceCompositeInterface(this) do
    _ = this
    false
  end


  def jm_implmentsCollidableInterface(this) do
    _ = this
    false
  end


  def jm_implementsThreedInterface(this) do
    _ = this
    JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, [])
  end


  def jm_getType(this) do
    _ = this
    -1
  end


  def jm_getMultiPlayerType(this) do
    _ = this
    -1
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        JR.call(p_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COLON)])
        JR.call(p_stringBuffer, :jm_append, [AllBinaryLayer.jstatic_TYPE()])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getType, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :X_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getXP, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Y_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getYP, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Z_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getZP, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getWidth, [])])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.call(this, :jm_getHeight, [])])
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


