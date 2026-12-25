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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

defmodule TransformInfoObjectConfigGeneratorFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInfoObjectConfigGeneratorFactoryInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: TransformInfoInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformInfoObjectConfigGeneratorFactory.jnew()) end)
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
    TransformInfoObjectConfigGeneratorFactory.jstatic_instance()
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


  def jm_getInstance(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_type = JR.call(JR.call(p_transformInfoInterface, :jm_getObjectConfigInterface, []), :jm_getOutputTypeName, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Generating Instance for type: " <> JR.str(l_type), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        if (((l_type == nil) || (JR.call(l_type, :jm_compareTo, [JR.get(InputOutputTypeData.jm_getInstance(), :RESPONSE)]) == 0)) || JR.call(p_transformInfoInterface, :jm_isChild, [])) do
            throw({:jreturn, BasicGenerator.jnew()})
        else
            if (JR.call(l_type, :jm_compareTo, [JR.get(InputOutputTypeData.jm_getInstance(), :FILE)]) == 0) do
            throw({:jreturn, StoreFileGenerator.jnew(p_transformInfoInterface)})
        else
            throw({:jexception, JR.exception("Exception", "No Such TransformInfoObjectConfigGenerator Type")})
        end
        end
    end)
  end
end


