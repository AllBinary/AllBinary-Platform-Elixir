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

defmodule OverrideObjectConfigRootContextView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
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
        OverrideObjectConfigRootContextView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "OverrideObjectRootContextView()"])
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
            l_rootTransformInfoInterface = TransformInfoHttp.jnew(JR.call(this, :jm_getTransformInfoInterface, []))
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            l_nameStart = JR.call(l_stringBuffer, :jm_toString, [])
            if (JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []), :jm_indexOf, [GeneratorTransformInfoData.jstatic_NAME()]) > 0) do
                JR.call(l_rootTransformInfoInterface, :jm_setName, [JR.str(l_nameStart) <> JR.str(GeneratorTransformInfoData.jstatic_NAME())])
            else
                if (JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []), :jm_indexOf, [RootTransformInfoData.jstatic_NAME()]) > 0) do
                JR.call(l_rootTransformInfoInterface, :jm_setName, [JR.str(l_nameStart) <> JR.str(RootTransformInfoData.jstatic_NAME())])
            else
                throw({:jexception, JR.exception("Exception", "Override Currently Not Supported")})
            end
            end
            l_overrideObjectConfigDocument = JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toXmlDoc, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Retrieved OverrideObjectConfig: " <> JR.str(XmlDocumentHelper.jm_toString(l_overrideObjectConfigDocument)), this, "view()"])
            end
            l_transformFactory = TransformFactory.jm_getInstance()
            l_rootComponentInterface = JR.call(l_transformFactory, :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(l_rootTransformInfoInterface, :jm_getName, []), l_rootTransformInfoInterface])
            l_transformTemplateInterface = l_rootComponentInterface
            l_componentInterface = JR.call(l_transformFactory, :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(l_transformTemplateInterface, :jm_getName, []), JR.call(l_rootComponentInterface, :jm_getTransformInfoInterface, [])])
            l_transformInfoObjectConfigInterface = JR.call(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), l_overrideObjectConfigDocument])
            JR.call(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), :jm_setObjectConfigInterface, [l_transformInfoObjectConfigInterface])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Set OverrideObjectConfig: " <> JR.str(JR.call(JR.call(JR.call(l_componentInterface, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toString, [])), this, "view()"])
            end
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
end


