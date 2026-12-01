# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

defmodule UnitGameResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasicGameResources
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ICON(), do: JR.static_get(__MODULE__, :ICON, fn -> "_icon" end)
  def jstatic_set_ICON(value), do: JR.static_put(__MODULE__, :ICON, value)
def jstatic_BUILD(), do: JR.static_get(__MODULE__, :BUILD, fn -> "_build" end)
  def jstatic_set_BUILD(value), do: JR.static_put(__MODULE__, :BUILD, value)
def jstatic_DESTROY(), do: JR.static_get(__MODULE__, :DESTROY, fn -> "_destroy" end)
  def jstatic_set_DESTROY(value), do: JR.static_put(__MODULE__, :DESTROY, value)
def jstatic_ICON_BUILD(), do: JR.static_get(__MODULE__, :ICON_BUILD, fn -> "_icon" <> JR.str(UnitGameResources.jstatic_BUILD()) end)
  def jstatic_set_ICON_BUILD(value), do: JR.static_put(__MODULE__, :ICON_BUILD, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :RESOURCE_ICON_ANIMATION, nil)
    JR.put(this, :RESOURCE_ICON_BUILD, nil)
    JR.put(this, :RESOURCE_ICON, nil)
    JR.put(this, :ICON_SIZE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :NAME, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :RESOURCE_ICON_ANIMATION, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :RESOURCE_ICON_BUILD, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :RESOURCE_ICON, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :ICON_SIZE, "_64_by_64.png")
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
      BasicGameResources.jinit(this)
      jinitfields(this)
        nil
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
        JR.lset(f, :string, JR.call(GameGraphicsResourceUtil.jm_getInstance(), :jm_getName, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :ROOT)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_DESTROY()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :string)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :sizeString)])
        JR.put(this, :RESOURCE_DESTROY, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :ROOT)])
        JR.put(this, :RESOURCE_ICON_ANIMATION, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :ROOT)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :string)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.get(this, :ICON_SIZE)])
        JR.put(this, :RESOURCE_ICON, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :ROOT)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON_BUILD()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.lget(f, :string)])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.get(this, :ICON_SIZE)])
        JR.put(this, :RESOURCE_ICON_BUILD, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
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


