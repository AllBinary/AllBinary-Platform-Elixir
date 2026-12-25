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

defmodule AbTransformer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicTransformerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputStream), do: J.InputStream
  def jparam_type(:jm_setURIResolver), do: URIResolver
  def jparam_type(:jm_translate), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :transformInfoInterface, nil)
    JR.put(this, :inputStream, nil)
    JR.put(this, :uriResolver, nil)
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
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.get(this, :transformInfoInterface)
  end


  def jm_setInputStream(this, p_inputStream) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputStream, p_inputStream)
    end)
  end


  def jm_setURIResolver(this, p_uriResolver) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :uriResolver, p_uriResolver)
    end)
  end


  def jm_getInputStream(this) do
    _ = this
    JR.get(this, :inputStream)
  end


  def jm_getURIResolver(this) do
    _ = this
    JR.get(this, :uriResolver)
  end


  def jm_getStreamSource(this) do
    _ = this
    StreamSource.jnew(JR.call(this, :jm_getInputStream, []))
  end


  def jm_translate(this, p_xmlDocumentStr) when (is_binary(p_xmlDocumentStr) or is_nil(p_xmlDocumentStr)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XMLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["xml: \n" <> JR.str(p_xmlDocumentStr), this, "translate(String xmlDocumentStr)"])
            end
            if (JR.call(this, :jm_getURIResolver, []) == nil) do
                throw({:jexception, JR.exception("Exception", "No URIResolver")})
            end
            l_result = JR.call(XslHelper.jm_getInstance(), :jm_translate, [JR.call(this, :jm_getURIResolver, []), StreamSource.jnew(JR.call(this, :jm_getInputStream, [])), StreamSource.jnew(StringBufferInputStream.jnew(p_xmlDocumentStr))])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["translated xml: " <> JR.str(l_result), this, "translate(String xmlDocumentStr)"])
            end
            l_transformInfoObjectConfigGeneratorInterface = JR.call(TransformInfoObjectConfigGeneratorFactory.jm_getInstance(), :jm_getInstance, [JR.call(this, :jm_getTransformInfoInterface, [])])
            throw({:jreturn, JR.call(l_transformInfoObjectConfigGeneratorInterface, :jm_process, [l_result])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.get(this, :transformInfoInterface), :jm_log, []), this, "translate(document)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


