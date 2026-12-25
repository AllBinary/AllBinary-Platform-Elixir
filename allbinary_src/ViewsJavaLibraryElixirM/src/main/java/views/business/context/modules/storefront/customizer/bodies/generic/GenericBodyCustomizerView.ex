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
# package views.business.context.modules.storefront.customizer.bodies.generic

defmodule GenericBodyCustomizerView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "None"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :body, nil)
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
        GenericBodyCustomizerView.jinitfields(this)
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addDomNodeInterface, [JR.get(this, :body)])
        JR.call(this, :jm_addDomNodeInterface, [this])
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :pageName, JR.call(TransformTemplateCustomizerUtil.jm_getInstance(), :jm_getPageNameHack, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, []), JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, [])]))
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.lget(f, :pageName)]) do
            JR.lset(f, :pageName, GenericBodyCustomizerView.jstatic_NAME())
        end
        throw({:jreturn, ModDomHelper.jm_createNameValueNodes(p_document, JR.get(PageData.jm_getInstance(), :NAME), JR.lget(f, :pageName))})
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            l_success = XmlDocumentHelper.jm_toString(JR.call(this, :jm_getDoc, []))
            l_result = JR.call(StoreTransformer.jnew(JR.get(this, :abeClientInformation), JR.call(this, :jm_getTransformInfoInterface, [])), :jm_translate, [l_success])
            throw({:jreturn, StringEscapeUtils.jm_unescapeHtml3(l_result)})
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


