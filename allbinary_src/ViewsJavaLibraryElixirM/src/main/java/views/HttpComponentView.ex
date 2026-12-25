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
# package views

defmodule HttpComponentView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoHttpComposite
  def jinterfaces(), do: [TransformInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTransformDocumentInterface), do: TransformDocumentInterface
  def jparam_type(:jm_addDomNodeInterface), do: DomNodeInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :domNodeInterfaceVector, nil)
    JR.put(this, :transformDocumentInterface, nil)
    JR.put(this, :NO_TYPE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
        JR.put(this, :NO_TYPE, 0)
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
        TransformInfoHttpComposite.jinit(this, p_transformInfoInterface)
        HttpComponentView.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.rput(this, :domNodeInterfaceVector, BasicArrayListD.jnew())
        JR.call(this, :jm_setTransformDocumentInterface, [TransformHttpRequestDocumentFactory.jm_getInstance(JR.call(this, :jm_getPageContext, []), JR.call(this, :jm_getWeblisketSession, []))])
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    JR.get(this, :NO_TYPE)
  end


  def jm_getTransformDocumentInterface(this) do
    _ = this
    JR.get(this, :transformDocumentInterface)
  end


  def jm_setTransformDocumentInterface(this, p_transformDocumentInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :transformDocumentInterface, p_transformDocumentInterface)
    end)
  end


  def jm_addDomNodeInterface(this, p_domNodeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :domNodeInterfaceVector), :jm_add, [p_domNodeInterface])
    end)
  end


  def jm_toXmlDoc(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_size = JR.call(JR.get(this, :domNodeInterfaceVector), :jm_size, [])
            (jloop_n73631 = fn jloop_n73631, l_index ->
              if (l_index < l_size) do
                l_domNodeInterface = JR.call(JR.get(this, :domNodeInterfaceVector), :jm_get, [l_index])
                JR.call(JR.call(JR.get(this, :transformDocumentInterface), :jm_getBaseNode, []), :jm_appendChild, [JR.call(l_domNodeInterface, :jm_toXmlNode, [JR.call(JR.get(this, :transformDocumentInterface), :jm_getDoc, [])])])
                jloop_n73631.(jloop_n73631, JR.int32(l_index + 1))
              end
            end
            jloop_n73631.(jloop_n73631, 0))
            throw({:jreturn, JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "toXmlDoc()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getDataDocument, [])
        l_node = DomNodeHelper.jm_getFirstChildElement(l_document)
        if (l_node != nil) do
            l_dataNode = JR.call(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, []), :jm_importNode, [l_node, true])
            if (l_dataNode != nil) do
                JR.call(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getBaseNode, []), :jm_appendChild, [l_dataNode])
            end
        end
        throw({:jreturn, JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, [])})
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_toXmlDoc, [])
            l_success = XmlDocumentHelper.jm_toString(JR.call(this, :jm_getDoc, []))
            l_result = JR.call(BasicTransformer.jnew(JR.get(this, :abeClientInformation), JR.call(this, :jm_getTransformInfoInterface, [])), :jm_translate, [l_success])
            throw({:jreturn, l_result})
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


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(TransformInfoHttpComposite, :jm_getTransformInfoInterface, [this])
  end
end


