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
# package org.allbinary.log

defmodule FileLog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createLogFile, 0), do: true
  def jstatic_method?(:jm_createLogFileBackup, 0), do: true
  def jstatic_method?(:jm_put, 3), do: true
  def jstatic_method?(:jm_put, 4), do: true
  def jstatic_method?(:jm_getFilePath, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_stringUtil(), do: JR.static_get(__MODULE__, :stringUtil, fn -> nil end)
  def jstatic_set_stringUtil(value), do: JR.static_put(__MODULE__, :stringUtil, value)
def jstatic_logLength(), do: 33000000
  def jstatic_set_logLength(value), do: JR.static_put(__MODULE__, :logLength, value)
def jstatic_logPath(), do: "g:\\log\\"
  def jstatic_set_logPath(value), do: JR.static_put(__MODULE__, :logPath, value)
def jstatic_extension(), do: JR.static_get(__MODULE__, :extension, fn -> nil end)
  def jstatic_set_extension(value), do: JR.static_put(__MODULE__, :extension, value)
def jstatic_fileName(), do: JR.static_get(__MODULE__, :fileName, fn -> nil end)
  def jstatic_set_fileName(value), do: JR.static_put(__MODULE__, :fileName, value)
def jstatic_backupFileName(), do: JR.static_get(__MODULE__, :backupFileName, fn -> nil end)
  def jstatic_set_backupFileName(value), do: JR.static_put(__MODULE__, :backupFileName, value)
def jstatic_ORG_ALLBINARY(), do: "org.allbinary: "
  def jstatic_set_ORG_ALLBINARY(value), do: JR.static_put(__MODULE__, :ORG_ALLBINARY, value)
def jstatic_firstTime(), do: JR.static_get(__MODULE__, :firstTime, fn -> true end)
  def jstatic_set_firstTime(value), do: JR.static_put(__MODULE__, :firstTime, value)
def jstatic_logFile(), do: JR.static_get(__MODULE__, :logFile, fn -> nil end)
  def jstatic_set_logFile(value), do: JR.static_put(__MODULE__, :logFile, value)
def jstatic_logFileBak(), do: JR.static_get(__MODULE__, :logFileBak, fn -> nil end)
  def jstatic_set_logFileBak(value), do: JR.static_put(__MODULE__, :logFileBak, value)
def jstatic_fileOut(), do: JR.static_get(__MODULE__, :fileOut, fn -> nil end)
  def jstatic_set_fileOut(value), do: JR.static_put(__MODULE__, :fileOut, value)
def jstatic_backupIndex(), do: JR.static_get(__MODULE__, :backupIndex, fn -> 0 end)
  def jstatic_set_backupIndex(value), do: JR.static_put(__MODULE__, :backupIndex, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :stringUtil, fn -> jstatic_set_stringUtil(StringUtil.jm_getInstance()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :extension, fn -> jstatic_set_extension(JR.new_string("dat")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :fileName, fn -> jstatic_set_fileName(JR.new_string("log." <> JR.str(FileLog.jstatic_extension()))) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :backupFileName, fn -> jstatic_set_backupFileName(JR.call(FileLog.jstatic_fileName(), :jm_concat, [".bak"])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :logFile, fn -> jstatic_set_logFile(J.File.jnew(FileLog.jstatic_logPath(), FileLog.jstatic_fileName())) end)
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


  def jm_createLogFile() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            FileLog.jstatic_set_logFile(J.File.jnew(FileLog.jstatic_logPath(), FileLog.jstatic_fileName()))
            if !FileLog.jstatic_firstTime() do
                FileLog.jstatic_set_fileOut(BufferedWriter.jnew(FileWriter.jnew(FileLog.jstatic_logFile())))
            else
                FileLog.jstatic_set_firstTime(false)
                l_raFile = RandomAccessFile.jnew(FileLog.jstatic_logFile(), "rw")
                JR.call(l_raFile, :jm_seek, [JR.call(l_raFile, :jm_length, [])])
                FileLog.jstatic_set_fileOut(BufferedWriter.jnew(FileWriter.jnew(JR.call(l_raFile, :jm_getFD, []))))
            end
            l_canWrite = JR.call(FileLog.jstatic_logFile(), :jm_canWrite, [])
            throw({:jreturn, l_canWrite})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            IO.puts(JR.str("Error Creating Log: " <> JR.str(JR.lget(f, :e))))
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createLogFileBackup() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            l_stringMaker = StringMaker.jnew()
            FileLog.jstatic_set_logFileBak(J.File.jnew(FileLog.jstatic_logPath(), JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [FileLog.jstatic_backupFileName()]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :PERIOD)]), :jm_appendint, [FileLog.jstatic_backupIndex()]), :jm_toString, [])))
            JR.jwhile(fn -> JR.call(FileLog.jstatic_logFileBak(), :jm_isFile, []) end, fn ->
                JR.postinc(FileLog, :backupIndex, 1, :int32)
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                FileLog.jstatic_set_logFileBak(J.File.jnew(FileLog.jstatic_logPath(), JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [FileLog.jstatic_backupFileName()]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :PERIOD)]), :jm_appendint, [FileLog.jstatic_backupIndex()]), :jm_toString, [])))
            end)
            JR.lset(f, :line, "")
            l_tmpOut = BufferedWriter.jnew(FileWriter.jnew(FileLog.jstatic_logFileBak()))
            l_tmpIn = BufferedReader.jnew(FileReader.jnew(FileLog.jstatic_logFile()))
            JR.jwhile(fn -> JR.call(l_tmpIn, :jm_ready, []) end, fn ->
                JR.lset(f, :line, JR.call(l_tmpIn, :jm_readLine, []))
                JR.call(l_tmpOut, :jm_write, [JR.lget(f, :line), 0, JR.string_length(JR.lget(f, :line))])
                JR.call(l_tmpOut, :jm_newLine, [])
            end)
            JR.call(l_tmpOut, :jm_flush, [])
            JR.call(l_tmpOut, :jm_close, [])
            JR.call(l_tmpIn, :jm_close, [])
            JR.call(FileLog.jstatic_logFile(), :jm_delete, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            IO.puts(JR.str("Error Creating Backup: " <> JR.str(JR.lget(f, :e))))
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_put(p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.class_init(__MODULE__)
    FileLog.jm_put(p_specialMessage, p_className, p_functionName, nil)
  end

  def jm_put(p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.class_init(__MODULE__)
    FileLog.jm_put(p_specialMessage, p_anyType, p_functionName, nil)
  end


  def jm_put(p_specialMessage, p_className, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
      JR.lset(f, :specialMessage, p_specialMessage)
      JR.lset(f, :functionName, p_functionName)
        try do
            if (FileLog.jstatic_firstTime() == true) do
                FileLog.jm_createLogFileBackup()
                if (FileLog.jm_createLogFile() == false) do
                    throw({:jreturn, JR.new_string("Log File Creation Error")})
                end
            end
            l_length = JR.call(FileLog.jstatic_logFile(), :jm_length, [])
            if (l_length > FileLog.jstatic_logLength()) do
                if (!(FileLog.jm_createLogFileBackup()) || (FileLog.jm_createLogFile() == false)) do
                    throw({:jreturn, JR.new_string("Couldn't Create a Backup file")})
                end
            end
            if (JR.lget(f, :functionName) == nil) do
                JR.lset(f, :functionName, JR.new_string(JR.get(FileLog.jstatic_stringUtil(), :NULL_STRING)))
            end
            if (JR.lget(f, :specialMessage) == nil) do
                JR.lset(f, :specialMessage, JR.new_string(JR.get(FileLog.jstatic_stringUtil(), :NULL_STRING)))
            end
            l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [p_className, JR.lget(f, :functionName), JR.lget(f, :specialMessage), p_exception])
            JR.call(FileLog.jstatic_fileOut(), :jm_write, [l_message, 0, JR.string_length(l_message)])
            JR.call(FileLog.jstatic_fileOut(), :jm_newLine, [])
            JR.call(FileLog.jstatic_fileOut(), :jm_flush, [])
            throw({:jreturn, JR.new_string(JR.str(FileLog.jstatic_ORG_ALLBINARY()) <> JR.str(l_message))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, JR.new_string("Error: " <> JR.str(JR.lget(f, :e)))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_put(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
      JR.lset(f, :specialMessage, p_specialMessage)
      JR.lset(f, :functionName, p_functionName)
        try do
            if (FileLog.jstatic_firstTime() == true) do
                FileLog.jm_createLogFileBackup()
                if (FileLog.jm_createLogFile() == false) do
                    throw({:jreturn, JR.new_string("Log File Creation Error")})
                end
            end
            l_length = JR.call(FileLog.jstatic_logFile(), :jm_length, [])
            if (l_length > FileLog.jstatic_logLength()) do
                if (!(FileLog.jm_createLogFileBackup()) || (FileLog.jm_createLogFile() == false)) do
                    throw({:jreturn, JR.new_string("Couldn't Create a Backup file")})
                end
            end
            JR.lset(f, :className, JR.new_string(JR.get(FileLog.jstatic_stringUtil(), :NULL_STRING)))
            if (JR.lget(f, :functionName) == nil) do
                JR.lset(f, :functionName, JR.new_string(JR.get(FileLog.jstatic_stringUtil(), :NULL_STRING)))
            end
            if (JR.lget(f, :specialMessage) == nil) do
                JR.lset(f, :specialMessage, JR.new_string(JR.get(FileLog.jstatic_stringUtil(), :NULL_STRING)))
            end
            if (JR.class_name(p_anyType) != nil) do
                JR.lset(f, :className, JR.new_string(JR.class_name(p_anyType)))
            end
            l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [JR.lget(f, :className), JR.lget(f, :functionName), JR.lget(f, :specialMessage), p_exception])
            JR.call(FileLog.jstatic_fileOut(), :jm_write, [l_message, 0, JR.string_length(l_message)])
            JR.call(FileLog.jstatic_fileOut(), :jm_newLine, [])
            JR.call(FileLog.jstatic_fileOut(), :jm_flush, [])
            throw({:jreturn, JR.new_string(JR.str(FileLog.jstatic_ORG_ALLBINARY()) <> JR.str(l_message))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, JR.new_string("Error: " <> JR.str(JR.lget(f, :e)))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end




  def jm_getFilePath() do
    JR.class_init(__MODULE__)
    JR.str(FileLog.jstatic_logPath()) <> JR.str(FileLog.jstatic_fileName())
  end
end


