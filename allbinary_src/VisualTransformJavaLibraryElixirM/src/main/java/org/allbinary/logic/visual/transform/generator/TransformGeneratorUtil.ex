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

defmodule TransformGeneratorUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformGeneratorUtil.jnew()) end)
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
    TransformGeneratorUtil.jstatic_instance()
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


  def jm_generate(this, p_abeClientInformation, p_transformInfoInterface, p_ownerTransformInfoInterface) do
    cond do
      JR.instance_of(p_transformInfoInterface, TransformInfoInterface) -> jm_generate__LAbeClientInformationInterface_2LTransformInfoInterface_2LTransformInfoInterface_2(this, p_abeClientInformation, p_transformInfoInterface, p_ownerTransformInfoInterface)
      true -> jm_generate__LAbeClientInformationInterface_2LTransformInfoDomNode_2LTransformInfoInterface_2(this, p_abeClientInformation, p_transformInfoInterface, p_ownerTransformInfoInterface)
    end
  end

  # Java overload generate(AbeClientInformationInterface abeClientInformation, TransformInfoDomNode transformInfoDomNode, TransformInfoInterface ownerTransformInfoInterface) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_generate__LAbeClientInformationInterface_2LTransformInfoInterface_2LTransformInfoInterface_2(this, p_abeClientInformation, p_transformInfoInterface, p_ownerTransformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Generating View: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "generate()"])
            end
            l_componentInterface = JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, JR.call(p_transformInfoInterface, :jm_getName, []), p_ownerTransformInfoInterface])
            l_result = JR.call(l_componentInterface, :jm_view, [])
            l_httpTransformInfoInterface = JR.call(l_componentInterface, :jm_getTransformInfoInterface, [])
            l_inputOutputTypeData = InputOutputTypeData.jm_getInstance()
            if (JR.index_of(l_result, "<HTML>") >= 0) do
                JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(l_inputOutputTypeData, :NAME), JR.get(l_inputOutputTypeData, :DEFAULT)])
            else
                JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(l_inputOutputTypeData, :NAME), JR.get(l_inputOutputTypeData, :DEFAULT_FRAGMENT)])
            end
            JR.call(StoreFileGenerator.jnew(JR.call(l_componentInterface, :jm_getTransformInfoInterface, [])), :jm_process, [l_result])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate a view", this, "generate()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_generate__LAbeClientInformationInterface_2LTransformInfoDomNode_2LTransformInfoInterface_2(this, p_abeClientInformation, p_transformInfoDomNode, p_ownerTransformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_generate, [p_abeClientInformation, JR.call(p_transformInfoDomNode, :jm_getTransformInfoInterface, []), p_ownerTransformInfoInterface])
    end)
  end

end


