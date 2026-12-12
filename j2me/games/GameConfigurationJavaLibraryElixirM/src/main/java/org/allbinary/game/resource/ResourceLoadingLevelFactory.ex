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
# package org.allbinary.game.resource

defmodule ResourceLoadingLevelFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ResourceLoadingLevelFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :LOAD_EARLY, nil)
    JR.put(this, :LOAD_TOUCH, nil)
    JR.put(this, :LOAD_GAME, nil)
    JR.put(this, :LEVEL, nil)
    JR.put(this, :MAX_LEVEL, nil)
    JR.put(this, :LOAD_ALL, nil)
    JR.put(this, :RESOURCE_LOADING_LEVEL_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :LOAD_EARLY, ResourceLoadingLevel.jnew("Load Early", J.Integer.jstatic_MAX_VALUE()))
        JR.put(this, :LOAD_TOUCH, ResourceLoadingLevel.jnew("Load Touch", JR.int32(J.Integer.jstatic_MAX_VALUE() - 1)))
        JR.put(this, :LOAD_GAME, ResourceLoadingLevel.jnew("Load Game", JR.int32(J.Integer.jstatic_MAX_VALUE() - 2)))
        JR.put(this, :LEVEL, ResourceLoadingLevel.jnew("Level", JR.int32(J.Integer.jstatic_MAX_VALUE() - 99)))
        JR.put(this, :MAX_LEVEL, ResourceLoadingLevel.jnew("Max Level", JR.int32(J.Integer.jstatic_MAX_VALUE() - 100)))
        JR.put(this, :LOAD_ALL, ResourceLoadingLevel.jnew("Load All", -1))
        JR.put(this, :RESOURCE_LOADING_LEVEL_ARRAY, JR.afrom([JR.get(this, :LOAD_ALL), JR.get(this, :MAX_LEVEL), JR.get(this, :LEVEL), JR.get(this, :LOAD_GAME), JR.get(this, :LOAD_TOUCH), JR.get(this, :LOAD_EARLY)]))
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


  def jm_getInstance() do
    ResourceLoadingLevelFactory.jstatic_instance()
  end


  def jm_getLevelString(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n66277 = fn jloop_n66277, l_index ->
          if (l_index < JR.alength(JR.get(this, :RESOURCE_LOADING_LEVEL_ARRAY))) do
            if (p_level == JR.call(JR.aget(JR.get(this, :RESOURCE_LOADING_LEVEL_ARRAY), l_index), :jm_getLevel, [])) do
                throw({:jreturn, JR.call(JR.aget(JR.get(this, :RESOURCE_LOADING_LEVEL_ARRAY), l_index), :jm_getName, [])})
            end
            jloop_n66277.(jloop_n66277, JR.int32(l_index + 1))
          end
        end
        jloop_n66277.(jloop_n66277, 0))
        throw({:jreturn, JR.str(p_level)})
    end)
  end
end


