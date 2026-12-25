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
# package org.allbinary.logic.system.hardware.components.linux

defmodule Cpu do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CpuInterface, HardwareComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :CPUFILE, nil)
    JR.put(this, :cpuHashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :CPUFILE, "/proc/cpuinfo")
        
    nil
  end


  def jnew(p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filePath)
    this
  end

  def jinit(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_init(this, p_filePath)
    end)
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
        __MODULE__.jm_init(this, JR.get(this, :CPUFILE))
    end)
  end


  def jm_init(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_lineNumberReader = nil
        try do
            __MODULE__.jm_init(this, l_lineNumberReader, p_filePath)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Cpu Data: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_init(this, p_lineNumberReader, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :lineNumberReader, p_lineNumberReader)
        try do
            l_fileReader = FileReader.jnew(p_filePath)
            JR.lset(f, :lineNumberReader, LineNumberReader.jnew(l_fileReader))
            JR.rput(this, :cpuHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            if (JR.lget(f, :lineNumberReader) == nil) do
                l_fileVector = JR.call(SubDirectory.jm_getInstance(), :jm_search, [p_filePath, AbFile.jm_createAbFile(JR.get(FilePathData.jm_getInstance(), :PATH_START))])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Cpu File BasicArrayList Size: "]), :jm_appendint, [JR.call(l_fileVector, :jm_size, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                end
                if !JR.call(l_fileVector, :jm_isEmpty, []) do
                    l_file = JR.call(l_fileVector, :jm_get, [0])
                    JR.lset(f, :lineNumberReader, LineNumberReader.jnew(FileReader.jnew(JR.call(l_file, :jm_getPath, []))))
                end
            end
            if (JR.lget(f, :lineNumberReader) != nil) do
                JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                JR.jwhile(fn -> (JR.lget(f, :nextLine) != nil) end, fn ->
                    l_index = JR.index_of(JR.lget(f, :nextLine), ?:)
                    if (l_index >= 0) do
                        l_key = JR.substring(JR.lget(f, :nextLine), 0, l_index)
                        l_valueIndex = JR.int32(l_index + 1)
                        l_value = JR.substring(JR.lget(f, :nextLine), l_valueIndex, JR.string_length(JR.lget(f, :nextLine)))
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_PROCESSOR(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_PROCESSOR(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_VENDORID(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_VENDORID(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_CPUFAMILY(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_CPUFAMILY(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_MODEL(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_MODEL(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_MODELNAME(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_MODELNAME(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_STEPPING(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_STEPPING(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_CPUMHZ(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_CPUMHZ(), l_value])
                        end
                        if (JR.index_of(l_key, JR.call(CpuInfo.jstatic_CACHESIZE(), :jm_toString, [])) >= 0) do
                            JR.call(JR.get(this, :cpuHashMap), :jm_put, [CpuInfo.jstatic_CACHESIZE(), l_value])
                        end
                    end
                    JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                end)
            end
        after
            if (JR.lget(f, :lineNumberReader) != nil) do
                JR.call(JR.lget(f, :lineNumberReader), :jm_close, [])
            end
        end
    end)
  end


  def jm_getProcessor(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_PROCESSOR()])
  end


  def jm_getVendorId(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_VENDORID()])
  end


  def jm_getCpuFamily(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_CPUFAMILY()])
  end


  def jm_getModel(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_MODEL()])
  end


  def jm_getModelName(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_MODELNAME()])
  end


  def jm_getStepping(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_STEPPING()])
  end


  def jm_getCpuSpeed(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_CPUMHZ()])
  end


  def jm_getCacheSize(this) do
    _ = this
    JR.call(JR.get(this, :cpuHashMap), :jm_get, [CpuInfo.jstatic_CACHESIZE()])
  end


  def jm_compareTo(this, p_cpuInterface) do
    cond do
      JR.instance_of(p_cpuInterface, CpuInterface) -> jm_compareTo__LCpuInterface_2(this, p_cpuInterface)
      true -> jm_compareTo__LHardwareComponentInterface_2(this, p_cpuInterface)
    end
  end

  # Java overload compareTo(HardwareComponentInterface componentInterface) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_compareTo__LCpuInterface_2(this, p_cpuInterface) do
    _ = this
    true
  end

  def jm_compareTo__LHardwareComponentInterface_2(this, p_componentInterface) do
    _ = this
    true
  end



  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonLabels = CommonLabels.jm_getInstance()
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringMaker = StringMaker.jnew()
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_PROCESSOR(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getProcessor, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_VENDORID(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getVendorId, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_CPUFAMILY(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getCpuFamily, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_MODEL(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getModel, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_MODELNAME(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getModelName, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_STEPPING(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getStepping, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_CPUMHZ(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getCpuSpeed, [])])
        JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.call(CpuInfo.jstatic_CACHESIZE(), :jm_toString, [])]), :jm_append, [JR.get(l_commonLabels, :COLON_SEP)]), :jm_append, [JR.call(this, :jm_getCacheSize, [])])
        throw({:jreturn, JR.call(l_stringMaker, :jm_toString, [])})
    end)
  end
end


