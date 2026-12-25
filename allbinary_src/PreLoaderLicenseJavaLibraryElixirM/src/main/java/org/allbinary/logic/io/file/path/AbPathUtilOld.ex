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
# package org.allbinary.logic.io.file.path

#Used to correct user input for paths
defmodule AbPathUtilOld do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: String
  def jparam_type(:jm_isValidStart), do: String
  def jparam_type(:jm_isValidEnd), do: String
  def jparam_type(:jm_adjustStart), do: String
  def jparam_type(:jm_adjustEnd), do: String
  def jparam_type(:jm_adjust), do: String
  def jparam_type(:jm_getNameFromPath), do: String
  def jparam_type(:jm_removeNameFromPath), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_MIN(), do: 4
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbPathUtilOld.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abPathData, nil)
    JR.put(this, :filePathData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abPathData, AbPathData.jm_getInstance())
        JR.rput(this, :filePathData, FilePathData.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbPathUtilOld.jstatic_instance()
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


  def jm_getExtension(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_filePath) < AbPathUtilOld.jstatic_MIN()) do
            throw({:jexception, JR.exception("Exception", "Could not be a file path since its less that 4 characters")})
        end
        l_beginIndex = JR.int32(JR.string_length(p_filePath) - AbPathUtilOld.jstatic_MIN())
        l_extension = JR.substring(p_filePath, JR.int32(l_beginIndex + 1))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["FileExtension: " <> JR.str(l_extension), this, "getExtension()"])
        end
        throw({:jreturn, l_extension})
    end)
  end

  def jm_getExtension(this, p_abFilePath) do
    cond do
      JR.instance_of(p_abFilePath, AbFilePath) -> jm_getExtension__LAbFilePath_2(this, p_abFilePath)
      true -> jm_getExtension__LAbPath_2(this, p_abFilePath)
    end
  end

  # Java overload getExtension(AbPath abPath) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getExtension__LAbFilePath_2(this, p_abFilePath) do
    _ = this
    JR.call(this, :jm_getExtension, [JR.call(p_abFilePath, :jm_toString, [])])
  end

  def jm_getExtension__LAbPath_2(this, p_abPath) do
    _ = this
    JR.call(this, :jm_getExtension, [JR.call(p_abPath, :jm_toString, [])])
  end

  def jm_getExtension__LString_2(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_filePath) < AbPathUtilOld.jstatic_MIN()) do
            throw({:jexception, JR.exception("Exception", "Could not be a file path since its less that 4 characters")})
        end
        l_beginIndex = JR.int32(JR.string_length(p_filePath) - AbPathUtilOld.jstatic_MIN())
        l_extension = JR.substring(p_filePath, JR.int32(l_beginIndex + 1))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["FileExtension: " <> JR.str(l_extension), this, "getExtension()"])
        end
        throw({:jreturn, l_extension})
    end)
  end




  def jm_getWithoutExtension(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_filePath) < AbPathUtilOld.jstatic_MIN()) do
            throw({:jexception, JR.exception("Exception", "Could not be a file path since its less that 4 characters")})
        end
        l_endIndex = JR.int32(JR.string_length(p_filePath) - AbPathUtilOld.jstatic_MIN())
        l_pathWithoutExtension = JR.substring(p_filePath, 0, l_endIndex)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["FileWithoutExtension: " <> JR.str(l_pathWithoutExtension), this, "getWithoutExtension()"])
        end
        throw({:jreturn, l_pathWithoutExtension})
    end)
  end

  def jm_getWithoutExtension(this, p_abFilePath) do
    cond do
      JR.instance_of(p_abFilePath, AbFilePath) -> jm_getWithoutExtension__LAbFilePath_2(this, p_abFilePath)
      true -> jm_getWithoutExtension__LAbPath_2(this, p_abFilePath)
    end
  end

  # Java overload getWithoutExtension(AbPath abPath) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getWithoutExtension__LAbFilePath_2(this, p_abFilePath) do
    _ = this
    JR.call(this, :jm_getWithoutExtension, [JR.call(p_abFilePath, :jm_toString, [])])
  end

  def jm_getWithoutExtension__LAbPath_2(this, p_abPath) do
    _ = this
    JR.call(this, :jm_getWithoutExtension, [JR.call(p_abPath, :jm_toString, [])])
  end

  def jm_getWithoutExtension__LString_2(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_filePath) < AbPathUtilOld.jstatic_MIN()) do
            throw({:jexception, JR.exception("Exception", "Could not be a file path since its less that 4 characters")})
        end
        l_endIndex = JR.int32(JR.string_length(p_filePath) - AbPathUtilOld.jstatic_MIN())
        l_pathWithoutExtension = JR.substring(p_filePath, 0, l_endIndex)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["FileWithoutExtension: " <> JR.str(l_pathWithoutExtension), this, "getWithoutExtension()"])
        end
        throw({:jreturn, l_pathWithoutExtension})
    end)
  end




  def jm_isValid(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_isValidStart(this, p_path) do
            if __MODULE__.jm_isValidEnd(this, p_path) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isValidStart(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.char_at(p_path, 0) == JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isValidEnd(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [p_path]) do
            throw({:jreturn, false})
        end
        if (JR.char_at(p_path, JR.int32(JR.string_length(p_path) - 1)) == JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_adjustStart(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        if !__MODULE__.jm_isValidStart(this, JR.lget(f, :path)) do
            JR.lset(f, :path, JR.str(JR.get(JR.get(this, :abPathData), :SEPARATOR)) <> JR.str(JR.lget(f, :path)))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_adjustEnd(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        if !__MODULE__.jm_isValidEnd(this, JR.lget(f, :path)) do
            JR.lset(f, :path, JR.str(JR.lget(f, :path)) <> JR.str(JR.get(JR.get(this, :abPathData), :SEPARATOR)))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_adjust(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.lget(f, :path)]) do
            throw({:jreturn, JR.get(JR.get(this, :abPathData), :SEPARATOR)})
        end
        if (JR.index_of(JR.lget(f, :path), "\\") >= 0) do
            JR.lset(f, :path, JR.call(JR.lget(f, :path), :jm_replace, [?\\, JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)]))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_getNameFromPath(this, p_categoryPath) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :endIndex, JR.call(p_categoryPath, :jm_lastIndexOf, [JR.get(JR.get(this, :abPathData), :SEPARATOR)]))
        if (JR.lget(f, :endIndex) < 0) do
            JR.lset(f, :endIndex, JR.call(p_categoryPath, :jm_lastIndexOf, [JR.get(JR.get(this, :filePathData), :SEPARATORCHAR)]))
        end
        if (JR.lget(f, :endIndex) < 0) do
            throw({:jreturn, p_categoryPath})
        end
        if (JR.string_length(p_categoryPath) == JR.int32(JR.lget(f, :endIndex) + 1)) do
            JR.lset(f, :categoryName, JR.substring(p_categoryPath, 0, JR.lget(f, :endIndex)))
            throw({:jreturn, JR.call(this, :jm_getNameFromPath, [JR.lget(f, :categoryName)])})
        else
            JR.lset(f, :categoryName, JR.substring(p_categoryPath, JR.int32(JR.lget(f, :endIndex) + 1)))
            throw({:jreturn, JR.lget(f, :categoryName)})
        end
    end)
  end


  def jm_removeNameFromPath(this, p_categoryPath) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :endIndex, JR.call(p_categoryPath, :jm_lastIndexOf, [JR.get(JR.get(this, :abPathData), :SEPARATOR)]))
        if (JR.lget(f, :endIndex) < 0) do
            JR.lset(f, :endIndex, JR.call(p_categoryPath, :jm_lastIndexOf, [JR.get(JR.get(this, :filePathData), :SEPARATORCHAR)]))
        end
        if (JR.lget(f, :endIndex) < 0) do
            throw({:jreturn, AbPath.jm_createAbPath()})
        end
        if (JR.string_length(p_categoryPath) == JR.int32(JR.lget(f, :endIndex) + 1)) do
            throw({:jreturn, JR.call(this, :jm_removeNameFromPath, [JR.substring(p_categoryPath, 0, JR.int32(JR.lget(f, :endIndex) - 1))])})
        else
            l_categoryName = JR.substring(p_categoryPath, 0, JR.lget(f, :endIndex))
            throw({:jreturn, AbPath.jnew(l_categoryName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))})
        end
    end)
  end
end


