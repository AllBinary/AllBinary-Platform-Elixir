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

defmodule StoreUriResolver do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [URIResolver]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :uriResolverStrings, nil)
    JR.put(this, :basicURIResolver, nil)
    JR.put(this, :parentTransformInfoInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :uriResolverStrings, URIResolverStrings.jm_getInstance())
        
        
    nil
  end


  def jnew(p_parentTransformInfoInterface, p_basicURIResolver) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parentTransformInfoInterface, p_basicURIResolver)
    this
  end

  def jinit(this, p_parentTransformInfoInterface, p_basicURIResolver) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :parentTransformInfoInterface, p_parentTransformInfoInterface)
        JR.rput(this, :basicURIResolver, p_basicURIResolver)
    end)
  end


  def jm_resolve(this, p_href, p_base) when (is_binary(p_href) or is_nil(p_href)) and (is_binary(p_base) or is_nil(p_base)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            l_transformInfoHttpStoreInterface = JR.get(this, :parentTransformInfoInterface)
            JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()]), :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)]), :jm_append, [JR.call(l_transformInfoHttpStoreInterface, :jm_getStoreName, [])]), :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)]), :jm_append, [p_href])
            l_fileAbPath = AbFilePath.jnew(JR.call(l_stringBuffer, :jm_toString, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XMLLOGGING)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :ATTEMPT)])
                JR.call(l_stringBuffer, :jm_append, [p_href])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :BASE)])
                JR.call(l_stringBuffer, :jm_append, [p_base])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :NEW_PATH)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_fileAbPath, :jm_toString, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :NOTE)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :URL_GLOBAL)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :uriResolverStrings), :REQUIRED_EXTENSION)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :basicURIResolver), :jm_getExtension, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :uriResolverStrings), :RESOLVE)])
            end
            throw({:jreturn, StreamSource.jnew(JR.call(CryptFileReader.jnew(JR.get(TransformInfoTemplateData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoTemplateData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_getInputStream, [l_fileAbPath]))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "TransformerException", TransformerException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, TransformerException.jnew(JR.lget(f, :e))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)) <> "{Store Name if Any}/{import url}"})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, "StoreUriResolver - Does not work without webapp path should be changed"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


