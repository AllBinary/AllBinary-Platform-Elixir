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
# package org.allbinary.layer.event

defmodule LayerManagerEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLayerInterface), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layerInterface, nil)
    JR.put(this, :crud, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :layerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        
    nil
  end


  def jnew(p_layerManager, p_crud) when (is_binary(p_crud) or is_nil(p_crud)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerManager, p_crud)
    this
  end

  def jinit(this, p_layerManager, p_crud) when (is_binary(p_crud) or is_nil(p_crud)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_layerManager)
        LayerManagerEvent.jinitfields(this)
        JR.rput(this, :crud, p_crud)
    end)
  end


  def jm_getLayerInterface(this) do
    _ = this
    JR.get(this, :layerInterface)
  end


  def jm_setLayerInterface(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :layerInterface, p_layerInterface)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["LayerManagerEvent: \n"])
        JR.call(l_stringBuffer, :jm_append, ["LayerInterface: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getLayerInterface, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nCRUD: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :crud)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


