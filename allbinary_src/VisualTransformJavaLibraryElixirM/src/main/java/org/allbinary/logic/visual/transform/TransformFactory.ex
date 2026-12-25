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
# package org.allbinary.logic.visual.transform

defmodule TransformFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TransformFactory.jstatic_instance()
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


  def jm_getInstance(this, p_abeClientInformation, p_viewName, p_ownerTransformInfoInterface) when (is_binary(p_viewName) or is_nil(p_viewName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating Transform: " <> JR.str(p_viewName), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            l_ownerTransformInfoHttpInterface = p_ownerTransformInfoInterface
            l_transformInfoEntity = TransformInfoEntityBuilder.jm_getInstance()
            l_transformInfoInterface = JR.call(l_transformInfoEntity, :jm_get, [p_viewName, JR.call(l_ownerTransformInfoHttpInterface, :jm_getPropertiesHashMap, []), JR.call(l_ownerTransformInfoHttpInterface, :jm_getPageContext, [])])
            if (l_transformInfoInterface == nil) do
                throw({:jexception, JR.exception("Exception", "No Such View In DB: " <> JR.str(p_viewName))})
            end
            JR.call(l_transformInfoInterface, :jm_setChild, [])
            l_anyType = JR.call(TransformInfoObjectFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, l_transformInfoInterface])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Created Transform: " <> JR.str(p_viewName), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance(this, p_abeClientInformation, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_transformInfoData = TransformInfoData.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating Transform: " <> JR.str(JR.call(p_propertiesHashMap, :jm_get, [JR.get(l_transformInfoData, :NAME)])), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            l_transformInfoEntity = TransformInfoEntityBuilder.jm_getInstance()
            JR.lset(f, :transformInfoInterface, JR.call(l_transformInfoEntity, :jm_get, [JR.call(p_propertiesHashMap, :jm_get, [JR.get(l_transformInfoData, :NAME)]), p_propertiesHashMap, p_pageContext]))
            if (JR.lget(f, :transformInfoInterface) != nil) do
                JR.call(JR.lget(f, :transformInfoInterface), :jm_override, [p_propertiesHashMap])
            else
                JR.lset(f, :transformInfoInterface, TransformInfoHttpFactory.jm_getInstance(p_propertiesHashMap, p_pageContext))
            end
            l_anyType = JR.call(TransformInfoObjectFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, JR.lget(f, :transformInfoInterface)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Created Transform: " <> JR.str(JR.call(p_propertiesHashMap, :jm_get, [JR.get(l_transformInfoData, :NAME)])), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
            end
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Failed To Get Instance: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_propertiesHashMap, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :NAME)])])
                JR.call(l_stringBuffer, :jm_append, ["->TransformFactory"])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating Transform: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "getInstance(TransformInfoInterface)"])
            end
            l_anyType = JR.call(TransformInfoObjectFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, p_transformInfoInterface])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Created Transform: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "getInstance(TransformInfoInterface)"])
            end
            throw({:jreturn, l_anyType})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(TransformInfoInterface)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


