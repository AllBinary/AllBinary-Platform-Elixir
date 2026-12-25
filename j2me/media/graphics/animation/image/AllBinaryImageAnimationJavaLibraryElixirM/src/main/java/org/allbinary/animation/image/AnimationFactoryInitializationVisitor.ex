# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image

defmodule AnimationFactoryInitializationVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :originalDx, 0)
    JR.put(this, :originalDy, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_visit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(PositionStrings.jm_getInstance(), :DX_LABEL)]), :jm_appendfloat, [JR.i2f(JR.get(this, :dx))])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(PositionStrings.jm_getInstance(), :DY_LABEL)]), :jm_appendfloat, [JR.i2f(JR.get(this, :dy))])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :width)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :height)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


