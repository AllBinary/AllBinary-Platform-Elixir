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
# package views.business.context

defmodule RootContextView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [TransformTemplateInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        RootContextView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "RootContextView()"])
        end
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])), this, "view()"])
            end
            l_viewName = JR.call(this, :jm_getName, [])
            l_componentInterface = JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_viewName, JR.call(this, :jm_getTransformInfoInterface, [])])
            throw({:jreturn, JR.call(l_componentInterface, :jm_view, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_objectConfig = NoTemplateTransformInfoObjectConfig.jnew(JR.call(this, :jm_getTransformInfoInterface, []), JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toXmlDoc, []))
            l_componentsVector = JR.call(l_objectConfig, :jm_getTransforms, [])
            if (JR.call(l_componentsVector, :jm_size, []) == 0) do
                throw({:jexception, JR.exception("Exception", "Template View Not Set - No Components")})
            end
            if (JR.call(l_componentsVector, :jm_size, []) > 1) do
                throw({:jexception, JR.exception("Exception", "To Many Root Template Views: " <> JR.str(JR.call(l_componentsVector, :jm_size, [])))})
            end
            l_transformInfoInterface = JR.call(l_componentsVector, :jm_get, [0])
            l_viewName = JR.call(l_transformInfoInterface, :jm_getName, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Root Template With View Name: " <> JR.str(l_viewName), this, "getName()"])
            end
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_viewName]) do
                throw({:jexception, JR.exception("Exception", "Template View Not Set - No View Name")})
            end
            throw({:jreturn, l_viewName})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getName()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


