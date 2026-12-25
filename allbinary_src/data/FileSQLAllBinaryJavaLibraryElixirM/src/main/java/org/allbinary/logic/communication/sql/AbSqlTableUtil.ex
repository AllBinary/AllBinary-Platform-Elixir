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
# package org.allbinary.logic.communication.sql

defmodule AbSqlTableUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_convertNewLines), do: String
  def jparam_type(:jm_backupTable), do: AbSqlTable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbSqlTableUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :EXTENSION, nil)
    JR.put(this, :END, nil)
    JR.put(this, :SAVING_BACKUP_PATH, nil)
    JR.put(this, :FILE_LABEL, nil)
    JR.put(this, :METHOD_RESTORE_TABLE, nil)
    JR.put(this, :METHOD_BACKUP_TABLE, nil)
    JR.put(this, :METHOD_BACKUP_FILE, nil)
    JR.put(this, :METHOD_GET_OUTPUT_STREAM, nil)
    JR.put(this, :TABLE_CREATION_SUCCESS, nil)
    JR.put(this, :DROPPED_SUCCESS, nil)
    JR.put(this, :SAVING, nil)
    JR.put(this, :APPENDING, nil)
    JR.put(this, :TABLE_LABEL, nil)
    JR.put(this, :BACKUP_SUCCESS, nil)
    JR.put(this, :ERROR_CREATING, nil)
    JR.put(this, :TOTAL_LABEL, nil)
    JR.put(this, :SECTION_LABEL, nil)
    JR.put(this, :DASH, nil)
    JR.put(this, :PORTION_RESTORED, nil)
    JR.put(this, :specialCharArray, nil)
    JR.put(this, :NEW_LINE, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :sqlStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :EXTENSION, ".adb")
        JR.rput(this, :END, "')\n")
        JR.rput(this, :SAVING_BACKUP_PATH, "Saving Backup: Path: ")
        JR.rput(this, :FILE_LABEL, " File: ")
        JR.rput(this, :METHOD_RESTORE_TABLE, "restoreTable()")
        JR.rput(this, :METHOD_BACKUP_TABLE, "backupTable()")
        JR.rput(this, :METHOD_BACKUP_FILE, "backupFile()")
        JR.rput(this, :METHOD_GET_OUTPUT_STREAM, "getOutputStream()")
        JR.rput(this, :TABLE_CREATION_SUCCESS, "Table Creation Successful: ")
        JR.rput(this, :DROPPED_SUCCESS, " Dropped Successfully")
        JR.rput(this, :SAVING, "Saving: ")
        JR.rput(this, :APPENDING, "Appending: ")
        JR.rput(this, :TABLE_LABEL, "Table: ")
        JR.rput(this, :BACKUP_SUCCESS, " Backup Success")
        JR.rput(this, :ERROR_CREATING, "Error Creating: ")
        JR.rput(this, :TOTAL_LABEL, " Total: ")
        JR.rput(this, :SECTION_LABEL, " Section: ")
        JR.rput(this, :DASH, " - ")
        JR.rput(this, :PORTION_RESTORED, " Portion Restored")
        JR.rput(this, :specialCharArray, JR.afrom([?\n, ?\f, ?\r]))
        JR.rput(this, :NEW_LINE, "\\n")
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :sqlStrings, SqlStrings.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbSqlTableUtil.jstatic_instance()
  end


  def jm_getOutputStream(this, p_backupPath, p_tableName) when (is_binary(p_backupPath) or is_nil(p_backupPath)) and (is_binary(p_tableName) or is_nil(p_tableName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_fileName = JR.str(p_tableName) <> JR.str(JR.get(this, :EXTENSION))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SAVING)) <> JR.str(p_tableName), this, JR.get(this, :METHOD_GET_OUTPUT_STREAM)])
            end
            l_backupFilePath = AbPath.jnew(p_backupPath, l_fileName)
            l_backupFile = AbFile.jm_createAbFile(l_backupFilePath)
            if JR.call(l_backupFile, :jm_exists, []) do
                __MODULE__.jm_backupFile(this, l_backupFilePath, p_backupPath, p_tableName)
                JR.call(l_backupFile, :jm_delete, [])
            end
            JR.call(l_backupFile, :jm_createNewFile, [])
            l_outputStream = AbFileOutputStream.jnew(l_backupFile)
            throw({:jreturn, l_outputStream})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Create File", this, JR.get(this, :METHOD_GET_OUTPUT_STREAM), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backupFile(this, p_path, p_backupPath, p_tableName) when (is_binary(p_backupPath) or is_nil(p_backupPath)) and (is_binary(p_tableName) or is_nil(p_tableName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_timeLong = JR.call(l_calendar, :jm_getTimeInMillis, [])
            l_time = JR.call(l_timeLong, :jm_toString, [])
            l_stringBuffer = StringMaker.jnew()
            l_fileName = JR.str(p_tableName) <> JR.str(JR.get(this, :EXTENSION))
            JR.call(l_stringBuffer, :jm_append, [p_backupPath])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
            JR.call(l_stringBuffer, :jm_append, [l_time])
            l_backupAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SAVING_BACKUP_PATH)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_backupAbPath, :jm_toFileSystemString, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :FILE_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [l_fileName])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_BACKUP_FILE)])
            end
            Directory.jm_create(l_backupAbPath)
            l_backupFileBak = AbFile.jm_createAbFile(JR.call(l_backupAbPath, :jm_toFileSystemString, []))
            JR.call(l_backupFileBak, :jm_createNewFile, [])
            JR.call(FileUtil.jm_getInstance(), :jm_copy, [p_path, l_backupAbPath])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :METHOD_BACKUP_FILE), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_convertNewLines(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.lset(f, :index, 0)
        JR.lset(f, :lastIndex, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(p_value)) end, fn ->
            JR.lset(f, :index, JR.index_of(p_value, JR.aget(JR.get(this, :specialCharArray), 0)))
            if (JR.lget(f, :index) != -1) do
                l_nextLine = JR.substring(p_value, JR.lget(f, :lastIndex), JR.int32(JR.lget(f, :index) - 1))
                JR.call(l_stringBuffer, :jm_append, [l_nextLine])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NEW_LINE)])
                JR.lset(f, :lastIndex, JR.int32(JR.lget(f, :index) + 1))
            else
                throw(:jbreak)
            end
        end)
        if (JR.lget(f, :lastIndex) < JR.string_length(p_value)) do
            JR.call(l_stringBuffer, :jm_append, [JR.substring(p_value, JR.lget(f, :lastIndex), JR.string_length(p_value))])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_backupTable(this, p_abSqlTable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tableName = JR.call(p_abSqlTable, :jm_getTableName, [])
        try do
            l_count = 0
            l_sqlStatement = JR.str(JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)) <> JR.str(l_tableName)
            l_path = JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH))
            if !Directory.jm_create(AbPath.jnew(l_path)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ERROR_CREATING)) <> JR.str(l_path), this, JR.get(this, :METHOD_BACKUP_TABLE)])
                end
            end
            l_rset = JR.call(p_abSqlTable, :jm_executeSQLStatement, [l_sqlStatement])
            l_rsmd = JR.call(l_rset, :jm_getMetaData, [])
            l_colNum = JR.call(l_rsmd, :jm_getColumnCount, [])
            l_QUERY_START = JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [JR.get(JR.get(this, :sqlStrings), :INSERT_INTO)]), :jm_append, [l_tableName]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :VALUES)]), :jm_toString, [])
            l_stringBuffer = StringMaker.jnew()
            l_outputStream = __MODULE__.jm_getOutputStream(this, l_path, l_tableName)
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [l_QUERY_START])
                (jloop_n78445 = fn jloop_n78445, l_i ->
                  if (l_i < l_colNum) do
                    l_value = JR.call(l_rset, :jm_getString, [l_i])
                    JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_convertNewLines(this, l_value)])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SINGLE_QUOTE_COMMA_SEP)])
                    jloop_n78445.(jloop_n78445, JR.int32(l_i + 1))
                  end
                end
                jloop_n78445.(jloop_n78445, 1))
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_rset, :jm_getString, [l_colNum])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :END)])
                l_sqlStatementLine = JR.call(l_stringBuffer, :jm_toString, [])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :APPENDING)) <> JR.str(l_sqlStatementLine), this, JR.get(this, :METHOD_BACKUP_TABLE)])
                end
                JR.call(l_outputStream, :jm_write, [JR.call(l_sqlStatementLine, :jm_getBytes, [])])
            end)
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_outputStream])
            throw({:jreturn, JR.str(JR.get(this, :TABLE_LABEL)) <> JR.str(l_tableName) <> JR.str(JR.get(this, :BACKUP_SUCCESS))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Backup Table Failed\nSQL Statement", this, JR.get(this, :METHOD_BACKUP_TABLE), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(JR.get(this, :TABLE_LABEL)) <> JR.str(l_tableName) <> " Backup Failed"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_restoreTable(this, p_abSqlTable, p_portion) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tableName = JR.call(p_abSqlTable, :jm_getTableName, [])
        try do
            l_path = JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH))
            l_current = JR.call(JR.call(p_portion, :jm_getCurrent, []), :jm_intValue, [])
            if (l_current == 0) do
                if Directory.jm_create(AbPath.jnew(l_path)) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ERROR_CREATING)) <> JR.str(l_path), this, JR.get(this, :METHOD_RESTORE_TABLE)])
                    end
                end
            end
            l_backupFile = AbFile.jm_createAbFile(l_path, JR.str(l_tableName) <> JR.str(JR.get(this, :EXTENSION)))
            l_bufferedLineReader = BufferedLineReader.jnew(l_backupFile)
            l_size = JR.call(l_bufferedLineReader, :jm_getSize, [])
            l_section = JR.int64(JR.ldiv(l_size, JR.call(JR.call(p_portion, :jm_getTotal, []), :jm_intValue, [])) + 1)
            l_start = JR.int64(l_section * l_current)
            JR.lset(f, :end, JR.int64(l_start + l_section))
            if (JR.lget(f, :end) > l_size) do
                JR.lset(f, :end, l_size)
            end
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :TOTAL_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_size])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SECTION_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_start])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :DASH)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :end)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD_RESTORE_TABLE)])
            end
            JR.call(l_bufferedLineReader, :jm_readUpToLines, [l_start])
            JR.lset(f, :line, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            JR.jwhile(fn -> ((JR.call(l_bufferedLineReader, :jm_getCurrent, []) < JR.lget(f, :end)) && JR.call(l_bufferedLineReader, :jm_ready, [])) end, fn ->
                JR.lset(f, :line, JR.call(l_bufferedLineReader, :jm_readLine, []))
                if (JR.string_length(JR.lget(f, :line)) > 1) do
                    JR.call(p_abSqlTable, :jm_executeSQLStatement, [JR.lget(f, :line)])
                end
            end)
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :TABLE_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_tableName])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :PORTION_RESTORED)])
            throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Restore Table Failed\nSQL Statement", this, JR.get(this, :METHOD_RESTORE_TABLE), JR.lget(f, :e)])
            end
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :TABLE_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_tableName])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Restoration Failed"])
            throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


