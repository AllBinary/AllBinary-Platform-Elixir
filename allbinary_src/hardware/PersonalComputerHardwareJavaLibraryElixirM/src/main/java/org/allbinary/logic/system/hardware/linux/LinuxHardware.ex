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
# package org.allbinary.logic.system.hardware.linux

defmodule LinuxHardware do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HardwareInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: String
  def jparam_type(:jm_compareTo), do: HardwareInterface
  def jparam_type(:jm_difference), do: HardwareInterface
  def jparam_type(:jm_isNextHardware), do: String
  def jparam_type(_), do: nil

def jstatic_PCIFILE(), do: "/proc/pci"
  def jstatic_set_PCIFILE(value), do: JR.static_put(__MODULE__, :PCIFILE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :componentInterfaceVector, nil)
    JR.put(this, :videoInterfaceVector, nil)
    JR.put(this, :hardDriveControllerInterfaceVector, nil)
    JR.put(this, :cpuInterfaceVector, nil)
    JR.put(this, :usbInterfaceVector, nil)
    JR.put(this, :ethernetInterfaceVector, nil)
    JR.put(this, :multimediaInterfaceVector, nil)
    JR.put(this, :fireWireInterfaceVector, nil)
    JR.put(this, :bridgeInterfaceVector, nil)
    JR.put(this, :hardDriveInterfaceVector, nil)
    JR.put(this, :macInterfaceVector, nil)
    JR.put(this, :monitorInterfaceVector, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :MINHARDWARE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :NAME, "Linux Hardware Profile")
        JR.put(this, :MINHARDWARE, 5)
    nil
  end


  def jnew(p_path) when (is_binary(p_path) or is_nil(p_path)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_path)
    this
  end

  def jinit(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_init(this, p_path)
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
        __MODULE__.jm_init(this, LinuxHardware.jstatic_PCIFILE())
        if (JR.call(JR.get(this, :componentInterfaceVector), :jm_size, []) < JR.get(this, :MINHARDWARE)) do
            throw({:jexception, JR.exception("Exception", "Not Enough Data For A Valid License On Linux")})
        end
        l_cpu = Cpu.jnew()
        if (l_cpu != nil) do
            JR.call(JR.get(this, :cpuInterfaceVector), :jm_add, [l_cpu])
            JR.call(JR.get(this, :componentInterfaceVector), :jm_add, [l_cpu])
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Hardware Data: " <> JR.str(JR.call(this, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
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
                JR.call(JR.get(this, :logUtil), :jm_put, ["Hardware Data: " <> JR.str(JR.call(this, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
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
            JR.rput(this, :componentInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :videoInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :hardDriveControllerInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :cpuInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :usbInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :ethernetInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :multimediaInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :fireWireInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :bridgeInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :hardDriveInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :macInterfaceVector, BasicArrayListD.jnew())
            JR.rput(this, :monitorInterfaceVector, BasicArrayListD.jnew())
            l_pciFile = FileReader.jnew(p_filePath)
            JR.lset(f, :lineNumberReader, LineNumberReader.jnew(l_pciFile))
            if (JR.lget(f, :lineNumberReader) == nil) do
                l_fileVector = JR.call(SubDirectory.jm_getInstance(), :jm_search, [p_filePath, AbFile.jm_createAbFile(JR.get(FilePathData.jm_getInstance(), :PATH_START))])
                if !JR.call(l_fileVector, :jm_isEmpty, []) do
                    l_file = JR.call(l_fileVector, :jm_get, [0])
                    JR.lset(f, :lineNumberReader, LineNumberReader.jnew(FileReader.jnew(JR.call(l_file, :jm_getPath, []))))
                end
                if (JR.lget(f, :lineNumberReader) == nil) do
                    throw({:jexception, JR.exception("Exception", "No Linux File Data")})
                end
            end
            if (JR.lget(f, :lineNumberReader) != nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["PCI File Found", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                end
                JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                JR.jwhile(fn -> (JR.lget(f, :nextLine) != nil) end, fn ->
                    if JR.call(this, :jm_isNextHardware, [JR.lget(f, :nextLine)]) do
                        throw(:jbreak)
                    end
                    JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                end)
                JR.jwhile(fn -> JR.call(this, :jm_isNextHardware, [JR.lget(f, :nextLine)]) end, fn ->
                    l_componentData = StringMaker.jnew()
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Found Hardware Device: " <> JR.str(JR.call(JR.get(this, :componentInterfaceVector), :jm_size, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    end
                    JR.call(l_componentData, :jm_append, [JR.lget(f, :nextLine)])
                    JR.call(l_componentData, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
                    JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                    l_componentType = JR.call(PCComponentFactory.jm_getInstance(), :jm_getComponentType, [JR.lget(f, :nextLine)])
                    JR.jwhile(fn -> true end, fn ->
                        JR.call(l_componentData, :jm_append, [JR.lget(f, :nextLine)])
                        JR.call(l_componentData, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
                        JR.lset(f, :nextLine, JR.call(JR.lget(f, :lineNumberReader), :jm_readLine, []))
                        if ((JR.lget(f, :nextLine) == nil) || JR.call(this, :jm_isNextHardware, [JR.lget(f, :nextLine)])) do
                            throw(:jbreak)
                        end
                    end)
                    l_componentInterface = JR.call(PCComponentFactory.jm_getInstance(), :jm_getInstance, [l_componentType, JR.call(l_componentData, :jm_toString, [])])
                    if (l_componentInterface != nil) do
                        JR.call(JR.get(this, :componentInterfaceVector), :jm_add, [l_componentInterface])
                    end
                end)
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :OS)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Could not load PCI File", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                end
            end
            JR.call(JR.lget(f, :lineNumberReader), :jm_close, [])
        after
            if (JR.lget(f, :lineNumberReader) != nil) do
                JR.call(JR.lget(f, :lineNumberReader), :jm_close, [])
            end
        end
    end)
  end


  def jm_getMultimedia(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :multimediaInterfaceVector), :jm_get, [p_index])
  end


  def jm_getBridge(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :bridgeInterfaceVector), :jm_get, [p_index])
  end


  def jm_getCpu(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :cpuInterfaceVector), :jm_get, [p_index])
  end


  def jm_getEthernet(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :ethernetInterfaceVector), :jm_get, [p_index])
  end


  def jm_getFireWire(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :fireWireInterfaceVector), :jm_get, [p_index])
  end


  def jm_getHardDriveController(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :hardDriveControllerInterfaceVector), :jm_get, [p_index])
  end


  def jm_getHardDrive(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :hardDriveInterfaceVector), :jm_get, [p_index])
  end


  def jm_getMachineAccessControlAddress(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :macInterfaceVector), :jm_get, [p_index])
  end


  def jm_getMonitor(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :monitorInterfaceVector), :jm_get, [p_index])
  end


  def jm_getUsb(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :usbInterfaceVector), :jm_get, [p_index])
  end


  def jm_getVideo(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :videoInterfaceVector), :jm_get, [p_index])
  end


  def jm_getComponent(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :componentInterfaceVector), :jm_get, [p_index])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hardwareBuffer = StringMaker.jnew()
        l_size = JR.call(JR.get(this, :componentInterfaceVector), :jm_size, [])
        (jloop_n94788 = fn jloop_n94788, l_index ->
          if (l_index < l_size) do
            l_componentInterface = JR.call(JR.get(this, :componentInterfaceVector), :jm_get, [l_index])
            JR.call(l_hardwareBuffer, :jm_append, ["Component "])
            JR.call(l_hardwareBuffer, :jm_appendint, [l_index])
            JR.call(l_hardwareBuffer, :jm_append, [": \n"])
            JR.call(l_hardwareBuffer, :jm_append, [JR.call(l_componentInterface, :jm_toString, [])])
            JR.call(l_hardwareBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
            jloop_n94788.(jloop_n94788, JR.int32(l_index + 1))
          end
        end
        jloop_n94788.(jloop_n94788, 0))
        throw({:jreturn, JR.call(l_hardwareBuffer, :jm_toString, [])})
    end)
  end


  def jm_compareTo(this, p_hardwareInterface) do
    _ = this
    true
  end


  def jm_difference(this, p_hardwareInterface) do
    _ = this
    JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)
  end


  def jm_isNextHardware(this, p_nextLine) when (is_binary(p_nextLine) or is_nil(p_nextLine)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_nextLine != nil) do
            l_index = JR.index_of(p_nextLine, "Bus")
            if ((l_index >= 0) && (l_index < 4)) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end
end


