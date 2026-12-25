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
# package org.allbinary.business.backup

defmodule BlisketBackupFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFileBasicArrayList), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BlisketBackupFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :directory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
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
    BlisketBackupFactory.jstatic_instance()
  end


  def jm_getFileBasicArrayList(this, p_pathString) when (is_binary(p_pathString) or is_nil(p_pathString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_path = AbPath.jnew(p_pathString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        l_file = AbFile.jm_createAbFileFromAbPath(l_path)
        throw({:jreturn, JR.call(JR.get(this, :directory), :jm_search, [l_file, true])})
    end)
  end


  def jm_backup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "backup()"])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH)])
            l_backupPath = JR.call(l_stringBuffer, :jm_toString, [])
            l_path = AbPath.jnew(l_backupPath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_fileBasicArrayList = __MODULE__.jm_getFileBasicArrayList(this, l_backupPath)
            JR.call(this, :jm_backup, [l_fileBasicArrayList, JR.str(JR.call(l_path, :jm_toFileSystemString, [])) <> "backup.zip"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backupViews(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "backupViews()"])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH)])
            l_backupPath = JR.call(l_stringBuffer, :jm_toString, [])
            l_path = AbPath.jnew(l_backupPath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_fileBasicArrayList = BasicArrayListD.jnew()
            l_storeFrontsEntity = JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, [])
            l_storeFrontNamesBasicArrayList = JR.call(l_storeFrontsEntity, :jm_getStoreFrontNames, [])
            l_size = JR.call(l_storeFrontNamesBasicArrayList, :jm_size, [])
            JR.lset(f, :nextStore, nil)
            JR.lset(f, :viewsPath, nil)
            (jloop_n75515 = fn jloop_n75515, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextStore, JR.call(l_storeFrontNamesBasicArrayList, :jm_get, [l_index]))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
                JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :VIEWS_PATH)])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :nextStore)])
                JR.lset(f, :viewsPath, JR.call(l_stringBuffer, :jm_toString, []))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Backup Store Views: "])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :nextStore)])
                JR.call(l_stringBuffer, :jm_append, [" from: "])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :viewsPath)])
                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, "backupViews()")
                JR.call(l_fileBasicArrayList, :jm_addAllList, [__MODULE__.jm_getFileBasicArrayList(this, JR.lget(f, :viewsPath))])
                jloop_n75515.(jloop_n75515, JR.int32(l_index + 1))
              end
            end
            jloop_n75515.(jloop_n75515, 0))
            JR.call(this, :jm_backup, [l_fileBasicArrayList, JR.str(JR.call(l_path, :jm_toFileSystemString, [])) <> "backupViews.zip"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backupViews()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backupResources(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "backupResources()"])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH)])
            l_backupPath = JR.call(l_stringBuffer, :jm_toString, [])
            l_path = AbPath.jnew(l_backupPath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_fileBasicArrayList = BasicArrayListD.jnew()
            l_storeFrontsEntity = JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, [])
            l_storeFrontNamesBasicArrayList = JR.call(l_storeFrontsEntity, :jm_getStoreFrontNames, [])
            l_size = JR.call(l_storeFrontNamesBasicArrayList, :jm_size, [])
            JR.lset(f, :nextStore, nil)
            JR.lset(f, :storeFrontInterface, nil)
            JR.lset(f, :resourcesPath, nil)
            (jloop_n76865 = fn jloop_n76865, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextStore, JR.call(l_storeFrontNamesBasicArrayList, :jm_get, [l_index]))
                JR.lset(f, :storeFrontInterface, JR.call(l_storeFrontsEntity, :jm_getStoreFrontInterface, [JR.lget(f, :nextStore)]))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :storeFrontInterface), :jm_getCurrentHostNamePath, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :storeFrontInterface), :jm_getCategoryPath, [])])
                JR.lset(f, :resourcesPath, JR.call(l_stringBuffer, :jm_toString, []))
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Backup Store Resrouces: "])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :nextStore)])
                JR.call(l_stringBuffer, :jm_append, [" from: "])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :resourcesPath)])
                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, "backupResources()")
                JR.call(l_fileBasicArrayList, :jm_addAllList, [__MODULE__.jm_getFileBasicArrayList(this, JR.lget(f, :resourcesPath))])
                jloop_n76865.(jloop_n76865, JR.int32(l_index + 1))
              end
            end
            jloop_n76865.(jloop_n76865, 0))
            JR.call(this, :jm_backup, [l_fileBasicArrayList, JR.str(JR.call(l_path, :jm_toFileSystemString, [])) <> "backupResources.zip"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backupResources()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backupJsps(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "backupJsps()"])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :BACKUP_PATH)])
            l_backupPath = JR.call(l_stringBuffer, :jm_toString, [])
            l_path = AbPath.jnew(l_backupPath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_fileBasicArrayList = BasicArrayListD.jnew()
            l_storeFrontsEntity = JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, [])
            l_storeFrontNamesBasicArrayList = JR.call(l_storeFrontsEntity, :jm_getStoreFrontNames, [])
            l_size = JR.call(l_storeFrontNamesBasicArrayList, :jm_size, [])
            JR.lset(f, :nextStore, nil)
            (jloop_n78205 = fn jloop_n78205, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextStore, JR.call(l_storeFrontNamesBasicArrayList, :jm_get, [l_index]))
                PreLogUtil.jm_put("Backup Store Jsps: " <> JR.str(JR.lget(f, :nextStore)), this, "backupJsps()")
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :nextStore)])
                JR.call(l_fileBasicArrayList, :jm_addAllList, [__MODULE__.jm_getFileBasicArrayList(this, JR.call(l_stringBuffer, :jm_toString, []))])
                jloop_n78205.(jloop_n78205, JR.int32(l_index + 1))
              end
            end
            jloop_n78205.(jloop_n78205, 0))
            JR.call(this, :jm_backup, [l_fileBasicArrayList, JR.str(JR.call(l_path, :jm_toFileSystemString, [])) <> "backupJsps.zip"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backupJsps()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backup(this, p_fileBasicArrayList, p_zipFile) when (is_binary(p_zipFile) or is_nil(p_zipFile)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["ZipFile: "])
            JR.call(l_stringBuffer, :jm_append, [p_zipFile])
            JR.call(l_stringBuffer, :jm_append, [" BasicArrayList: "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_fileBasicArrayList, :jm_size, [])])
            PreLogUtil.jm_put("Creating Backup Zip File: " <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, "backup()")
            JR.call(ZipFileUtil.jm_getInstance(), :jm_create, [p_zipFile, p_fileBasicArrayList])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Created Backup Zip File", this, "backup()"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


