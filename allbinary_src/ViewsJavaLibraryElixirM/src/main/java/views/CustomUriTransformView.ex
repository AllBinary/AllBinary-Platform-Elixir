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

defmodule CustomUriTransformView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTransformInfoInterface), do: TransformInfoInterface
  def jparam_type(:jm_setTransformDocumentInterface), do: TransformDocumentInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :transformInfoInterface, nil)
    JR.put(this, :transformDocumentInterface, nil)
    JR.put(this, :NO_TYPE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["View Name: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.call(this, :jm_setTransformInfoInterface, [p_transformInfoInterface])
        JR.call(this, :jm_setTransformDocumentInterface, [TransformDocumentFactory.jm_getInstance()])
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    JR.get(this, :NO_TYPE)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_setTransformInfoInterface(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
    end)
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


  def jm_toXmlDoc(this) do
    _ = this
    JR.call(JR.get(this, :transformDocumentInterface), :jm_getDoc, [])
  end


  def jm_getDoc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_document = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getDataDocument, [])
        l_dataNode = JR.call(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getDoc, []), :jm_importNode, [JR.call(l_document, :jm_getFirstChild, []), true])
        if (l_dataNode != nil) do
            JR.call(JR.call(JR.call(this, :jm_getTransformDocumentInterface, []), :jm_getBaseNode, []), :jm_appendChild, [l_dataNode])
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
            l_success = XmlDocumentHelper.jm_toString(JR.call(this, :jm_getDoc, []))
            l_result = JR.call(TransformInfoCustomUriTransformer.jnew(JR.get(this, :abeClientInformation), JR.call(this, :jm_getTransformInfoInterface, [])), :jm_translate, [l_success])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


