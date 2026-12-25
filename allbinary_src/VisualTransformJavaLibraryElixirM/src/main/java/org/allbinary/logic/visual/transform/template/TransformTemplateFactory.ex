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
# package org.allbinary.logic.visual.transform.template

defmodule TransformTemplateFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformTemplateFactory.jnew()) end)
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
    TransformTemplateFactory.jstatic_instance()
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


  def jm_getInstance(this, p_abeClientInformation, p_templateName, p_propertiesHashMap, p_pageContext) when (is_binary(p_templateName) or is_nil(p_templateName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_transformInfoEntity = TransformInfoEntityBuilder.jm_getInstance()
            l_transformInfoInterface = JR.call(l_transformInfoEntity, :jm_get, [p_templateName, p_propertiesHashMap, p_pageContext])
            throw({:jreturn, JR.call(TransformInfoObjectFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, l_transformInfoInterface])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed To Get Instance"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(l_error) <> JR.str(p_templateName) <> "->TemplateFactory", this, "getInstance(viewName, HashMap, PageContext)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


