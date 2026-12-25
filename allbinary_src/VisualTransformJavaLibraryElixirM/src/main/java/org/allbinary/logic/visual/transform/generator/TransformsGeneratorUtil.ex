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
# package org.allbinary.logic.visual.transform.generator

defmodule TransformsGeneratorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformsGeneratorUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TransformsGeneratorUtil.jstatic_instance()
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
        nil
    end)
  end


  def jm_generateComponentsFromObjectConfig(this, p_abeClientInformation, p_transformInfoInterface, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Started Group: " <> JR.str(p_group), this, "generateComponentsFromObjectConfig(2)"])
        end
        l_transformInfoObjectConfigInterface = JR.call(p_transformInfoInterface, :jm_getObjectConfigInterface, [])
        l_result = JR.call(this, :jm_generateComponentsFromObjectConfig, [p_abeClientInformation, l_transformInfoObjectConfigInterface, p_transformInfoInterface, p_group])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["End Group: " <> JR.str(p_group), this, "generateComponentsFromObjectConfig(2)"])
        end
        throw({:jreturn, l_result})
    end)
  end


  def jm_generateComponentsFromObjectConfig(this, p_abeClientInformation, p_transformInfoObjectConfigInterface, p_transformInfoInterface, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Started Group: " <> JR.str(p_group), this, "generateComponentsFromObjectConfig()"])
        end
        l_transformInfoObjectConfigComponentVector = JR.call(p_transformInfoObjectConfigInterface, :jm_getTransformsGroup, [p_group])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Processing "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(l_transformInfoObjectConfigComponentVector, :jm_size, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Components Group: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_group])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "generateComponentsFromObjectConfig()"])
        end
        if (JR.call(l_transformInfoObjectConfigComponentVector, :jm_size, []) < 1) do
            throw({:jexception, JR.exception("Exception", "No Pages Generated For Template.")})
        end
        l_size = JR.call(l_transformInfoObjectConfigComponentVector, :jm_size, [])
        (jloop_n70816 = fn jloop_n70816, l_index ->
          if (l_index < l_size) do
            l_transformInfoObjectConfigComponent = JR.call(l_transformInfoObjectConfigComponentVector, :jm_get, [l_index])
            JR.call(TransformGeneratorUtil.jm_getInstance(), :jm_generate, [p_abeClientInformation, l_transformInfoObjectConfigComponent, p_transformInfoInterface])
            jloop_n70816.(jloop_n70816, JR.int32(l_index + 1))
          end
        end
        jloop_n70816.(jloop_n70816, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Done Group: " <> JR.str(p_group), this, "generateComponentsFromObjectConfig()"])
        end
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["<!-- Generated all template views successfully for View: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_transformInfoInterface, :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["-->"])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


