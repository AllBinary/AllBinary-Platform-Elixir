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
# package org.allbinary.logic.communication.log.config

defmodule LoggingInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getDoc, 0), do: true
  def jstatic_method?(:jm_write, 0), do: true
  def jstatic_method?(:jm_read, 0), do: true
  def jstatic_method?(:jm_setHasRead, 1), do: true
  def jstatic_method?(:jm_updateIfNeeded, 0), do: true
  def jstatic_method?(:jm_set, 1), do: true
  def jstatic_method?(:jm_get, 0), do: true
  def jstatic_method?(:jm_getTypeNameList, 0), do: true
  def jstatic_method?(:jm_getTypeList, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INITFILENAME(), do: "logConfig.xml"
  def jstatic_set_INITFILENAME(value), do: JR.static_put(__MODULE__, :INITFILENAME, value)
def jstatic_PACKAGE(), do: JR.static_get(__MODULE__, :PACKAGE, fn -> nil end)
  def jstatic_set_PACKAGE(value), do: JR.static_put(__MODULE__, :PACKAGE, value)
def jstatic_logConfigInfoList(), do: JR.static_get(__MODULE__, :logConfigInfoList, fn -> nil end)
  def jstatic_set_logConfigInfoList(value), do: JR.static_put(__MODULE__, :logConfigInfoList, value)
def jstatic_hasRead(), do: JR.static_get(__MODULE__, :hasRead, fn -> false end)
  def jstatic_set_hasRead(value), do: JR.static_put(__MODULE__, :hasRead, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PACKAGE, fn -> jstatic_set_PACKAGE(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)) end)
    end)
    nil
  end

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


  def jm_getDoc() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_path = JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(LoggingInitInfo.jstatic_PACKAGE())
        l_FILEABPATH = AbPath.jnew(l_path, LoggingInitInfo.jstatic_INITFILENAME())
        l_file = AbFile.jm_createAbFileFromAbPath(l_FILEABPATH)
        l_document = DomDocumentHelper.jm_create(AbFileLocalInputStream.jnew(l_file))
        throw({:jreturn, l_document})
    end)
  end


  def jm_write() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            LoggingInitInfo.jstatic_set_hasRead(false)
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


  def jm_read() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            l_document = LoggingInitInfo.jm_getDoc()
            l_logConfigsNodeList = JR.call(l_document, :jm_getElementsByTagName, [JR.get(LogConfigsData.jm_getInstance(), :NAME)])
            l_logConfigsNode = JR.call(l_logConfigsNodeList, :jm_item, [0])
            l_logConfigNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(LogConfigData.jm_getInstance(), :NAME), JR.call(l_logConfigsNode, :jm_getChildNodes, []))
            LoggingInitInfo.jstatic_set_logConfigInfoList(BasicArrayListD.jnew())
            l_size = JR.call(l_logConfigNodeVector, :jm_size, [])
            (jloop_n73196 = fn jloop_n73196, l_i ->
              if (l_i < l_size) do
                l_node = JR.call(l_logConfigNodeVector, :jm_get, [l_i])
                l_logConfigInfo = LogConfig.jnew(l_node)
                JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_add, [l_logConfigInfo])
                jloop_n73196.(jloop_n73196, JR.int32(l_i + 1))
              end
            end
            jloop_n73196.(jloop_n73196, 0))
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


  def jm_setHasRead(p_value) when is_boolean(p_value) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        LoggingInitInfo.jstatic_set_hasRead(p_value)
    end)
  end


  def jm_updateIfNeeded() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if !LoggingInitInfo.jstatic_hasRead() do
            LoggingInitInfo.jm_read()
            LoggingInitInfo.jstatic_set_hasRead(true)
            if (LoggingInitInfo.jstatic_logConfigInfoList() == nil) do
                throw({:jexception, JR.exception("Exception", "Read Failed")})
            end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_set(p_logConfigInfoVector) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        LoggingInitInfo.jstatic_set_logConfigInfoList(p_logConfigInfoVector)
    end)
  end


  def jm_get() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        LoggingInitInfo.jm_updateIfNeeded()
        throw({:jreturn, LoggingInitInfo.jstatic_logConfigInfoList()})
    end)
  end


  def jm_getTypeNameList() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        LoggingInitInfo.jm_updateIfNeeded()
        l_allLogTypeVector = BasicArrayListD.jnew()
        l_size = JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_size, [])
        (jloop_n74155 = fn jloop_n74155, l_index ->
          if (l_index < l_size) do
            l_logConfigInfo = JR.aget(JR.get(LoggingInitInfo.jstatic_logConfigInfoList(), :objectArray), l_index)
            l_logTypeVector = JR.call(l_logConfigInfo, :jm_getTypeVector, [])
            if JR.call(l_logConfigInfo, :jm_isEnabled, []) do
                JR.call(l_allLogTypeVector, :jm_addAllList, [l_logTypeVector])
            end
            jloop_n74155.(jloop_n74155, JR.int32(l_index + 1))
          end
        end
        jloop_n74155.(jloop_n74155, 0))
        throw({:jreturn, l_allLogTypeVector})
    end)
  end


  def jm_getTypeList() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        LoggingInitInfo.jm_updateIfNeeded()
        l_allLogTypeVector = BasicArrayListD.jnew()
        l_size = JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_size, [])
        (jloop_n74589 = fn jloop_n74589, l_index ->
          if (l_index < l_size) do
            l_logConfigInfo = JR.aget(JR.get(LoggingInitInfo.jstatic_logConfigInfoList(), :objectArray), l_index)
            l_logTypeVector = JR.call(l_logConfigInfo, :jm_getTypeVector, [])
            if JR.call(l_logConfigInfo, :jm_isEnabled, []) do
                JR.call(l_allLogTypeVector, :jm_addAllList, [l_logTypeVector])
            end
            jloop_n74589.(jloop_n74589, JR.int32(l_index + 1))
          end
        end
        jloop_n74589.(jloop_n74589, 0))
        throw({:jreturn, l_allLogTypeVector})
    end)
  end


  def jm_getNumberOfLogConfigs(this) do
    _ = this
    JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_size, [])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_document = LoggingInitInfo.jm_getDoc()
            throw({:jreturn, XmlDocumentHelper.jm_toString(l_document)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, "Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


