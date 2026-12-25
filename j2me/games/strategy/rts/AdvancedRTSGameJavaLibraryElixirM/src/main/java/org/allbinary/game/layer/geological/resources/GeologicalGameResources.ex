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

  def jrc(), do: 1
  def jsuper(), do: BasicGameResources
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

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
      JR.class_init(__MODULE__)
      _ = nil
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
        l_ROOT = "/resource"
        l_SMALL = "_20_by_20.png"
        l_MEDIUM = l_SMALL
        l_SIZE_FOUR = l_SMALL
        l_SIZE_FIVE = l_SMALL
        l_SIZE_SIX = l_SMALL
        l_SIZE = JR.afrom([l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])
        JR.scall(BasicGameResources, :jm_init, [this, l_ROOT, l_SIZE])
    end)
  end


  def jm_append(this, p_ROOT, p_sizeString) when (is_binary(p_ROOT) or is_nil(p_ROOT)) and (is_binary(p_sizeString) or is_nil(p_sizeString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicGameResources, :jm_append, [this, p_ROOT, p_sizeString])
    end)
  end

  def jm_append(this, a1, a2), do: JR.scall(BasicGameResources, :jm_append, [this, a1, a2])


  def jm_getString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            throw({:jreturn, JR.call(GameGraphicsResourceUtil.jm_getInstance(), :jm_getStringForFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :SPRITE_QUARTER_ROTATION_GRAPHICS)])})
        else
            throw({:jreturn, JR.scall(BasicGameResources, :jm_getString, [this])})
        end
    end)
  end
end


