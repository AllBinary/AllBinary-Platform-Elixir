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
# package org.allbinary.game.part

defmodule CountedLayerInterfaceFactoryPart do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PartInterface, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setAnimationInterface), do: Animation
  def jparam_type(:jm_setCountedPickedUpLayerInterfaceFactory), do: CountedPickedUpLayerInterfaceFactory
  def jparam_type(_), do: nil

def jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY(), do: JR.static_get(__MODULE__, :NULL_COUNTED_LAYER_INTERFACE_FACTORY, fn -> nil end)
  def jstatic_set_NULL_COUNTED_LAYER_INTERFACE_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_COUNTED_LAYER_INTERFACE_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COUNTED_LAYER_INTERFACE_FACTORY, fn -> jstatic_set_NULL_COUNTED_LAYER_INTERFACE_FACTORY(CountedLayerInterfaceFactoryPart.jnew(0, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :total, 0)
    JR.put(this, :totalString, nil)
    JR.put(this, :xOffset, 0)
    JR.put(this, :countedPickedUpLayerInterfaceFactory, nil)
    JR.put(this, :primitiveLongUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        
        JR.rput(this, :totalString, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        
        JR.rput(this, :countedPickedUpLayerInterfaceFactory, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY())
        
    nil
  end


  def jnew(p_total, p_countedPickedUpLayerInterfaceFactory) when is_integer(p_total) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_total, p_countedPickedUpLayerInterfaceFactory)
    this
  end

  def jinit(this, p_total, p_countedPickedUpLayerInterfaceFactory) when is_integer(p_total) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(1000))
        __MODULE__.jm_init(this, p_total, p_countedPickedUpLayerInterfaceFactory)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        __MODULE__.jm_setXOffset(this, JR.int32(JR.call(l_font, :jm_charsWidth, [JR.get(this, :totalString), 0, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, [])]) + (Bitwise.bsr(JR.call(l_font, :jm_getSize, []), 1))))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_init(this, p_total, p_countedPickedUpLayerInterfaceFactory) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setCountedPickedUpLayerInterfaceFactory, [p_countedPickedUpLayerInterfaceFactory])
        JR.put(this, :total, p_total)
    end)
  end


  def jm_getInstance(this, p_hashtable, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :total) > 0) do
            JR.call(this, :jm_setTotal, [JR.int32(JR.get(this, :total) - 1)])
            throw({:jreturn, JR.call(JR.call(this, :jm_getCountedPickedUpLayerInterfaceFactory, []), :jm_getNextInstance, [p_hashtable, p_x, p_y, p_z])})
        else
            throw({:jexception, JR.exception("Exception", "No more left. Could use a listener to automatically remove")})
        end
    end)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :total)
  end


  def jm_setTotal(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :total, p_total)
        JR.rput(this, :totalString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [p_total]))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_getXOffset(this) do
    _ = this
    JR.get(this, :xOffset)
  end


  def jm_setXOffset(this, p_totalStringWidth) when is_integer(p_totalStringWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :xOffset, p_totalStringWidth)
    end)
  end


  def jm_getTotalString(this) do
    _ = this
    JR.get(this, :totalString)
  end


  def jm_getCountedPickedUpLayerInterfaceFactory(this) do
    _ = this
    JR.get(this, :countedPickedUpLayerInterfaceFactory)
  end


  def jm_setCountedPickedUpLayerInterfaceFactory(this, p_countedPickedUpLayerInterfaceFactory) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :countedPickedUpLayerInterfaceFactory, p_countedPickedUpLayerInterfaceFactory)
    end)
  end
end


