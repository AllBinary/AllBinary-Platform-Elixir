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
# package org.allbinary.logic.system.hardware.windows

defmodule WindowsHardware do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HardwareInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getComponentType), do: String
  def jparam_type(:jm_compareTo), do: HardwareInterface
  def jparam_type(:jm_difference), do: HardwareInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
    JR.put(this, :componentFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :NAME, "Windows Hardware Profile")
        JR.put(this, :MINHARDWARE, 0)
        JR.rput(this, :componentFactory, ComponentFactory.jm_getInstance())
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
            if (JR.call(JR.get(this, :componentInterfaceVector), :jm_size, []) < JR.get(this, :MINHARDWARE)) do
                throw({:jexception, JR.exception("Exception", "Not Enough Data For A Valid License On Windows")})
            end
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


  def jm_getComponentType(this, p_component) when (is_binary(p_component) or is_nil(p_component)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :ETHERNET), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :ETHERNET), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :BRIDGE), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :BRIDGE), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :IDE), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :IDE), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :MULTIMEDIA), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :MULTIMEDIA), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :SCSI), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :SCSI), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :USB), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :USB), :jm_toString, [])})
        else
            if (JR.index_of(p_component, JR.call(JR.get(JR.get(this, :componentFactory), :VGA), :jm_toString, [])) >= 0) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :componentFactory), :VGA), :jm_toString, [])})
        else
            throw({:jreturn, nil})
        end
        end
        end
        end
        end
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
        (jloop_n72169 = fn jloop_n72169, l_index ->
          if (l_index < l_size) do
            l_componentInterface = JR.call(JR.get(this, :componentInterfaceVector), :jm_get, [l_index])
            JR.call(l_hardwareBuffer, :jm_append, [JR.call(l_componentInterface, :jm_toString, [])])
            JR.call(l_hardwareBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
            jloop_n72169.(jloop_n72169, JR.int32(l_index + 1))
          end
        end
        jloop_n72169.(jloop_n72169, 0))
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
end


