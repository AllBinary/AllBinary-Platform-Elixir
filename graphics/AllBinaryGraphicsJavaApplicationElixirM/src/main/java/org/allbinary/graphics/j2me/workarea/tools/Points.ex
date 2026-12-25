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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule Points do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PointsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addPoints), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pointVector, nil)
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
        JR.rput(this, :pointVector, BasicArrayListD.jnew())
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pointVector), :jm_clear, [])
    end)
  end


  def jm_getPoints(this) do
    _ = this
    JR.get(this, :pointVector)
  end


  def jm_addPoints(this, p_vector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pointVector), :jm_addAll2, [p_vector])
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :pointVector), :jm_size, []) > 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :pointVector), :jm_size, [])
  end
end


