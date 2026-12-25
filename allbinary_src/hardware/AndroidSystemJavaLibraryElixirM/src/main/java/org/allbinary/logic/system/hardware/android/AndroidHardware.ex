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
# package org.allbinary.logic.system.hardware.android

defmodule AndroidHardware do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HardwareInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: String
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_compareTo), do: HardwareInterface
  def jparam_type(:jm_difference), do: HardwareInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :componentInterfaceVector, nil)
    JR.put(this, :PROC_BUS_INPUT_DIRECTORY, nil)
    JR.put(this, :DEVICES, nil)
    JR.put(this, :MINHARDWARE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :componentInterfaceVector, BasicArrayListD.jnew())
        JR.rput(this, :PROC_BUS_INPUT_DIRECTORY, "/proc/bus/input/")
        JR.rput(this, :DEVICES, JR.str(JR.get(this, :PROC_BUS_INPUT_DIRECTORY)) <> "devices/")
        JR.put(this, :MINHARDWARE, 3)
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
        __MODULE__.jm_init(this, JR.get(this, :DEVICES))
        l_size = JR.call(JR.get(this, :componentInterfaceVector), :jm_size, [])
        if (l_size < JR.get(this, :MINHARDWARE)) do
            throw({:jexception, JR.exception("Exception", "Not Enough Data For A Valid License On Linux")})
        end
    end)
  end


  def jm_init(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :lineNumberReader, NullCloseable.jstatic_NULL_CLOSEABLE())
        try do
            JR.lset(f, :lineNumberReader, __MODULE__.jm_get(this, p_filePath))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Hardware Data: " <> JR.str(JR.call(this, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            if (JR.lget(f, :lineNumberReader) != nil) do
                JR.call(JR.lget(f, :lineNumberReader), :jm_close, [])
            end
        end
    end)
  end


  def jm_get(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :componentInterfaceVector, BasicArrayListD.jnew())
        l_pciFile = FileReader.jnew(p_filePath)
        l_lineNumberReader = LineNumberReader.jnew(l_pciFile)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["File Found", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.lset(f, :nextLine, JR.call(l_lineNumberReader, :jm_readLine, []))
        JR.jwhile(fn -> (JR.lget(f, :nextLine) != nil) end, fn ->
            JR.lset(f, :nextLine, JR.call(l_lineNumberReader, :jm_readLine, []))
            if (JR.lget(f, :nextLine) != nil) do
                JR.call(JR.get(this, :componentInterfaceVector), :jm_add, [UnknownHardware.jnew(JR.lget(f, :nextLine))])
            end
        end)
        throw({:jreturn, l_lineNumberReader})
    end)
  end


  def jm_getComponent(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :componentInterfaceVector), :jm_get, [p_index])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuilder = StringMaker.jnew()
        l_size = JR.call(JR.get(this, :componentInterfaceVector), :jm_size, [])
        (jloop_n71004 = fn jloop_n71004, l_index ->
          if (l_index < l_size) do
            l_componentInterface = JR.call(JR.get(this, :componentInterfaceVector), :jm_get, [l_index])
            JR.call(l_stringBuilder, :jm_append, [JR.call(l_componentInterface, :jm_toString, [])])
            JR.call(l_stringBuilder, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
            jloop_n71004.(jloop_n71004, JR.int32(l_index + 1))
          end
        end
        jloop_n71004.(jloop_n71004, 0))
        throw({:jreturn, JR.call(l_stringBuilder, :jm_toString, [])})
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


