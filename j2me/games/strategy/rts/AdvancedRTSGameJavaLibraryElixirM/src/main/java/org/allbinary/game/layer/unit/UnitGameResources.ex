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

  def jrc(), do: 1
  def jsuper(), do: BasicGameResources
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ICON(), do: "_icon"
  def jstatic_set_ICON(value), do: JR.static_put(__MODULE__, :ICON, value)
def jstatic_BUILD(), do: "_build"
  def jstatic_set_BUILD(value), do: JR.static_put(__MODULE__, :BUILD, value)
def jstatic_DESTROY(), do: "_destroy"
  def jstatic_set_DESTROY(value), do: JR.static_put(__MODULE__, :DESTROY, value)
def jstatic_ICON_BUILD(), do: JR.static_get(__MODULE__, :ICON_BUILD, fn -> nil end)
  def jstatic_set_ICON_BUILD(value), do: JR.static_put(__MODULE__, :ICON_BUILD, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ICON_BUILD, fn -> jstatic_set_ICON_BUILD("_icon" <> JR.str(UnitGameResources.jstatic_BUILD())) end)
    end)
    nil
  end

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
        JR.rput(this, :NAME, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :RESOURCE_ICON_ANIMATION, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :RESOURCE_ICON_BUILD, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :RESOURCE_ICON, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :ICON_SIZE, "_64_by_64.png")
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
      _ = nil
        JR.scall(BasicGameResources, :jm_append, [this, p_ROOT, p_sizeString])
        l_string = JR.call(GameGraphicsResourceUtil.jm_getInstance(), :jm_getName, [])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [p_ROOT])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_DESTROY()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [l_string])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [p_sizeString])
        JR.rput(this, :RESOURCE_DESTROY, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [p_ROOT])
        JR.rput(this, :RESOURCE_ICON_ANIMATION, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [p_ROOT])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [l_string])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.get(this, :ICON_SIZE)])
        JR.rput(this, :RESOURCE_ICON, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_delete, [0, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_length, [])])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [p_ROOT])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [UnitGameResources.jstatic_ICON_BUILD()])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [l_string])
        JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_append, [JR.get(this, :ICON_SIZE)])
        JR.rput(this, :RESOURCE_ICON_BUILD, JR.call(BasicGameResources.jstatic_stringBuffer(), :jm_toString, []))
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


