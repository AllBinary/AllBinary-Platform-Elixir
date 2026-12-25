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
# package org.allbinary.logic.io.file

defmodule FileListFetcher do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFiles), do: String
  def jparam_type(:jm_getDirectories), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FileListFetcher.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :subDirectory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :subDirectory, SubDirectory.jm_getInstance())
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
    FileListFetcher.jstatic_instance()
  end


  def jm_getFiles(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_getFiles(this, p_path, p_includeExtension) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_includeExtension) or is_nil(p_includeExtension)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_includeExtensionBasicArrayList = BasicArrayListD.jnew()
            JR.call(l_includeExtensionBasicArrayList, :jm_add, [p_includeExtension])
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew(l_includeExtensionBasicArrayList))
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end

  def jm_getFiles(this, p_path, p_includeExtensions) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_includeExtensionBasicArrayList = BasicArrayListD.jnew()
            l_size = JR.alength(p_includeExtensions)
            (jloop_n69355 = fn jloop_n69355, l_index ->
              if (l_index < l_size) do
                JR.call(l_includeExtensionBasicArrayList, :jm_add, [JR.aget(p_includeExtensions, l_index)])
                jloop_n69355.(jloop_n69355, JR.int32(l_index + 1))
              end
            end
            jloop_n69355.(jloop_n69355, 0))
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew(l_includeExtensionBasicArrayList))
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end



  def jm_getFiles(this, p_path, p_pathIncludes, p_includeExtension) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_pathIncludes) or is_nil(p_pathIncludes)) and (is_binary(p_includeExtension) or is_nil(p_includeExtension)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_includeExtensionBasicArrayList = BasicArrayListD.jnew()
            JR.call(l_includeExtensionBasicArrayList, :jm_add, [p_includeExtension])
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew(l_includeExtensionBasicArrayList, p_pathIncludes))
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_getTrackedFiles(this, p_path, p_includeExtension) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_includeExtension) or is_nil(p_includeExtension)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_includeExtensionBasicArrayList = BasicArrayListD.jnew()
            JR.call(l_includeExtensionBasicArrayList, :jm_add, [p_includeExtension])
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew(l_includeExtensionBasicArrayList))
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end

  def jm_getTrackedFiles(this, p_path, p_includeExtensions) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_includeExtensionBasicArrayList = BasicArrayListD.jnew()
            l_size = JR.alength(p_includeExtensions)
            (jloop_n70964 = fn jloop_n70964, l_index ->
              if (l_index < l_size) do
                JR.call(l_includeExtensionBasicArrayList, :jm_add, [JR.aget(p_includeExtensions, l_index)])
                jloop_n70964.(jloop_n70964, JR.int32(l_index + 1))
              end
            end
            jloop_n70964.(jloop_n70964, 0))
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew(l_includeExtensionBasicArrayList))
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end



  def jm_getDirectories(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_visitorFileFilter = VisitorFileFilter.jnew(DirectoryBooleanFileVisitor.jnew())
            l_files = JR.call(JR.get(this, :subDirectory), :jm_search, [l_visitorFileFilter, AbFile.jm_createAbFile(p_path)])
            throw({:jreturn, l_files})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
            IO.puts(JR.str("Error: " <> JR.str(JR.lget(f, :e)) <> "\nMsg: " <> JR.str(JR.call(JR.lget(f, :e), :jm_getMessage, []))))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end
end


