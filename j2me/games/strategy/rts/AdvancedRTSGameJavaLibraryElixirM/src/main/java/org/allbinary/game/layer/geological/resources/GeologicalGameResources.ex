# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

defmodule GeologicalGameResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasicGameResources
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT) end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        if (GeologicalGameResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GeologicalGameResources.jstatic_set_instance(GeologicalGameResources.jnew())
        end
        throw({:jreturn, GeologicalGameResources.jstatic_instance()})
    end)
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
      BasicGameResources.jinit(this)
      jinitfields(this)
        JR.lset(f, :ROOT, "/resource")
        JR.lset(f, :SMALL, "_20_by_20.png")
        JR.lset(f, :MEDIUM, JR.lget(f, :SMALL))
        JR.lset(f, :SIZE_FOUR, JR.lget(f, :SMALL))
        JR.lset(f, :SIZE_FIVE, JR.lget(f, :SMALL))
        JR.lset(f, :SIZE_SIX, JR.lget(f, :SMALL))
        JR.lset(f, :SIZE, JR.afrom([JR.lget(f, :SMALL), JR.lget(f, :MEDIUM), JR.lget(f, :SIZE_FOUR), JR.lget(f, :SIZE_FIVE), JR.lget(f, :SIZE_SIX)]))
        JR.scall(BasicGameResources, :jm_init, [this, JR.lget(f, :ROOT), JR.lget(f, :SIZE)])
    end)
  end


  def jm_append(this, p_ROOT, p_sizeString) when (is_binary(p_ROOT) or is_nil(p_ROOT)) and (is_binary(p_sizeString) or is_nil(p_sizeString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ROOT, p_ROOT)
      JR.lset(f, :sizeString, p_sizeString)
        JR.scall(BasicGameResources, :jm_append, [this, JR.lget(f, :ROOT), JR.lget(f, :sizeString)])
    end)
  end

  def jm_append(this, a1, a2), do: JR.scall(BasicGameResources, :jm_append, [this, a1, a2])


  def jm_getString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, JR.call(GameGraphicsResourceUtil.jm_getInstance(), :jm_getStringForFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :SPRITE_QUARTER_ROTATION_GRAPHICS)])})
        else
            throw({:jreturn, JR.scall(BasicGameResources, :jm_getString, [this])})
        end
    end)
  end
end


