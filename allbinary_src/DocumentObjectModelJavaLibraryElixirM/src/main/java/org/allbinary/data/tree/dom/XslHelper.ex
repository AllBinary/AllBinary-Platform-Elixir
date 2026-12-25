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
# package org.allbinary.data.tree.dom

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
defmodule XslHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setProcessor), do: Processor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(XslHelper.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :processor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :processor, Processor.jstatic_JAXP())
    nil
  end


  def jm_getProcessor(this) do
    _ = this
    JR.get(this, :processor)
  end


  def jm_setProcessor(this, p_processor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :processor, Objects.jm_requireNonNull(p_processor))
    end)
  end


  def jm_newTransformerFactory(this) do
    _ = this
    JR.call(JR.get(this, :processor), :jm_newTransformerFactory, [])
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    XslHelper.jstatic_instance()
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


  def jm_translate(this, p_xsltStreamSource, p_xmlStreamSource, p_streamResult) do
    cond do
      JR.instance_of(p_xsltStreamSource, StreamSource) and JR.instance_of(p_streamResult, StreamResult) -> jm_translate__LStreamSource_2LStreamSource_2LStreamResult_2(this, p_xsltStreamSource, p_xmlStreamSource, p_streamResult)
      true -> jm_translate__LURIResolver_2LStreamSource_2LStreamSource_2(this, p_xsltStreamSource, p_xmlStreamSource, p_streamResult)
    end
  end

  # Java overload translate(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_translate__LStreamSource_2LStreamSource_2LStreamResult_2(this, p_xsltStreamSource, p_xmlStreamSource, p_streamResult) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_transformerFactory = JR.call(this, :jm_newTransformerFactory, [])
            l_transformer = JR.call(l_transformerFactory, :jm_newTransformer, [p_xsltStreamSource])
            JR.call(l_transformer, :jm_transform, [p_xmlStreamSource, p_streamResult])
            throw({:jreturn, JR.call(p_streamResult, :jm_getOutputStream, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_translate__LURIResolver_2LStreamSource_2LStreamSource_2(this, p_resolver, p_xsltStreamSource, p_xmlStreamSource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            throw({:jreturn, JR.call(JR.call(this, :jm_translate, [p_resolver, p_xsltStreamSource, p_xmlStreamSource, StreamResult.jnew(l_outputStream)]), :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_translate(this, p_resolver, p_xsltStreamSource, p_xmlStreamSource, p_streamResult) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_tFactory = JR.call(this, :jm_newTransformerFactory, [])
            JR.call(l_tFactory, :jm_setURIResolver, [p_resolver])
            l_transformer = JR.call(l_tFactory, :jm_newTransformer, [p_xsltStreamSource])
            JR.call(l_transformer, :jm_transform, [p_xmlStreamSource, p_streamResult])
            throw({:jreturn, JR.call(p_streamResult, :jm_getOutputStream, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_translateTemplate(this, p_templates, p_xmlStreamSource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            l_streamResult = StreamResult.jnew(l_outputStream)
            JR.call(JR.call(p_templates, :jm_newTransformer, []), :jm_transform, [p_xmlStreamSource, l_streamResult])
            throw({:jreturn, JR.call(JR.call(l_streamResult, :jm_getOutputStream, []), :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_translate(this, p_xsltStreamSource, p_xmlDocument) do
    cond do
      JR.instance_of(p_xmlDocument, Document) -> jm_translate__LStreamSource_2LDocument_2(this, p_xsltStreamSource, p_xmlDocument)
      true -> jm_translate__LStreamSource_2LStreamSource_2(this, p_xsltStreamSource, p_xmlDocument)
    end
  end

  # Java overload translate(StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_translate__LStreamSource_2LDocument_2(this, p_xsltStreamSource, p_xmlDocument) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            throw({:jreturn, JR.call(JR.call(this, :jm_translate, [p_xsltStreamSource, StreamSource.jnew(StringBufferInputStream.jnew(XmlDocumentHelper.jm_toString(p_xmlDocument))), StreamResult.jnew(l_outputStream)]), :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_translate__LStreamSource_2LStreamSource_2(this, p_xsltStreamSource, p_xmlStreamSource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outputStream = J.ByteArrayOutputStream.jnew()
            throw({:jreturn, JR.call(JR.call(this, :jm_translate, [p_xsltStreamSource, p_xmlStreamSource, StreamResult.jnew(l_outputStream)]), :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end




  def jm_export(this, p_outputFile, p_xsltFilePath, p_xmlDocument) when (is_binary(p_xsltFilePath) or is_nil(p_xsltFilePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(p_outputFile, :jm_createNewFile, [])
            JR.call(this, :jm_translate, [StreamSource.jnew(p_xsltFilePath), StreamSource.jnew(StringBufferInputStream.jnew(XmlDocumentHelper.jm_toString(p_xmlDocument))), StreamResult.jnew(p_outputFile)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


