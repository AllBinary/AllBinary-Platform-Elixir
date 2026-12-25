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
# package org.allbinary.data.tree.dom.document

defmodule DomDocumentFileHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createDocument, 1), do: true
  def jstatic_method?(:jm_save, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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


  def jm_createDocument(p_xmlFile) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, DomDocumentHelper.jm_create(AbFileInputStream.jm_createFromAbFile(p_xmlFile))})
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


  def jm_save(p_file, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :dataOutputStream, nil)
        try do
            l_copyTransformerFactory = TransformerFactory.jm_newInstance()
            l_copyTransformer = JR.call(l_copyTransformerFactory, :jm_newTransformer, [])
            l_domSource = DOMSource.jnew(p_document)
            if JR.call(p_file, :jm_isFile, []) do
                JR.call(p_file, :jm_delete, [])
            end
            JR.call(p_file, :jm_createNewFile, [])
            JR.lset(f, :dataOutputStream, JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [p_file]))
            l_streamResult = StreamResult.jnew(JR.lget(f, :dataOutputStream))
            JR.call(l_copyTransformer, :jm_transform, [l_domSource, l_streamResult])
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end
end


