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
# package org.allbinary.logic.io.path

defmodule AbPath do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createAbPath, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getSchema), do: String
  def jparam_type(:jm_getPathFromPath), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setPath), do: String
  def jparam_type(_), do: nil

def jstatic_NETWORK_SEP(), do: ":/"
  def jstatic_set_NETWORK_SEP(value), do: JR.static_put(__MODULE__, :NETWORK_SEP, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :abPathData, nil)
    JR.put(this, :abPathUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :schema, nil)
    JR.put(this, :path, nil)
    JR.put(this, :nameP, nil)
    JR.put(this, :hasSchemaP, false)
    JR.put(this, :numberOfSeps, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :abPathData, AbPathData.jm_getInstance())
        JR.rput(this, :abPathUtil, PathUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :schema, JR.get(this, :EMPTY_STRING))
        JR.rput(this, :path, JR.get(this, :EMPTY_STRING))
        JR.rput(this, :nameP, JR.get(this, :EMPTY_STRING))
        JR.put(this, :hasSchemaP, false)
        JR.put(this, :numberOfSeps, 0)
    nil
  end


  def jm_createAbPath() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            throw({:jreturn, AbPath.jnew(l_EMPTY_STRING, l_EMPTY_STRING)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :ex, jexception)
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_aPath, p_name) when (is_binary(p_aPath) or is_nil(p_aPath)) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aPath, p_name)
    this
  end

  def jinit(this, p_aPath, p_name) when (is_binary(p_aPath) or is_nil(p_aPath)) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isEmpty, [p_aPath]) do
            JR.rput(this, :schema, JR.call(this, :jm_getSchema, [p_aPath]))
            JR.rput(this, :nameP, p_name)
            JR.rput(this, :path, JR.call(JR.get(this, :abPathUtil), :jm_adjustEnd, [JR.call(JR.get(this, :abPathUtil), :jm_adjust, [JR.call(this, :jm_getPathFromPath, [p_aPath])])]))
        else
            __MODULE__.jm_init(this)
            if !JR.call(l_stringValidationUtil, :jm_isEmpty, [p_name]) do
                JR.rput(this, :nameP, p_name)
            end
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :schema, JR.get(this, :EMPTY_STRING))
        JR.call(this, :jm_setPath, [JR.get(JR.get(this, :abPathData), :SEPARATOR)])
        JR.rput(this, :nameP, JR.get(this, :EMPTY_STRING))
    end)
  end


  def jm_getSchema(this, p_aPath) when (is_binary(p_aPath) or is_nil(p_aPath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_beginIndex = JR.index_of(p_aPath, JR.get(JR.get(this, :commonSeps), :COLON))
        if (l_beginIndex >= 0) do
            JR.put(this, :hasSchemaP, true)
            throw({:jreturn, JR.substring(p_aPath, 0, l_beginIndex)})
        end
        JR.put(this, :hasSchemaP, false)
        throw({:jreturn, JR.get(this, :EMPTY_STRING)})
    end)
  end


  def jm_hasSchema(this) do
    _ = this
    JR.get(this, :hasSchemaP)
  end


  def jm_getPathFromPath(this, p_aPath) when (is_binary(p_aPath) or is_nil(p_aPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_filePathData = FilePathData.jm_getInstance()
        JR.lset(f, :tempPath, p_aPath)
        if !JR.call(this, :jm_hasSchema, []) do
            JR.lset(f, :tempPath, JR.call(JR.get(this, :abPathUtil), :jm_adjustStart, [JR.lget(f, :tempPath)]))
        else
            JR.lset(f, :beginIndex, JR.index_of(JR.lget(f, :tempPath), JR.get(JR.get(this, :commonSeps), :COLON)))
            if (JR.lget(f, :beginIndex) >= 0) do
                JR.lpostinc(f, :beginIndex, 1, :int32)
                JR.jwhile(fn -> ((JR.char_at(JR.lget(f, :tempPath), JR.lget(f, :beginIndex)) == JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)) || (JR.char_at(JR.lget(f, :tempPath), JR.lget(f, :beginIndex)) == JR.get(l_filePathData, :SEPARATORCHAR))) end, fn ->
                    JR.lpostinc(f, :beginIndex, 1, :int32)
                    JR.postinc(this, :numberOfSeps, 1, :int32)
                    if (JR.get(this, :numberOfSeps) > 2) do
                        throw({:jexception, JR.exception("Exception", "Should Not Have More Than Two Seps")})
                    end
                end)
                JR.lset(f, :tempPath, JR.substring(JR.lget(f, :tempPath), JR.lget(f, :beginIndex), JR.string_length(JR.lget(f, :tempPath))))
            end
        end
        throw({:jreturn, JR.lget(f, :tempPath)})
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :nameP, p_name)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :nameP)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if JR.call(this, :jm_hasSchema, []) do
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :schema)])
            JR.call(l_stringBuffer, :jm_append, [AbPath.jstatic_NETWORK_SEP()])
        end
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getPath, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :nameP)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_toFileSystemString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_hasSchema, []) do
            l_filePathData = FilePathData.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :schema)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(l_filePathData, :PATH_START)])
            JR.call(l_stringBuffer, :jm_append, [FilePathUtil.jm_adjust(JR.call(this, :jm_getPath, []))])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :nameP)])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, JR.str(FilePathUtil.jm_adjust(JR.call(this, :jm_getPath, []))) <> JR.str(JR.get(this, :nameP))})
        end
    end)
  end


  def jm_getPath(this) do
    _ = this
    JR.get(this, :path)
  end


  def jm_setPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :path, p_path)
    end)
  end
end


