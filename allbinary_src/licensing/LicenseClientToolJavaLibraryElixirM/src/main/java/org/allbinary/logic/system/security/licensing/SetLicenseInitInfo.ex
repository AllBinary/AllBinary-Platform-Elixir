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
# package org.allbinary.logic.system.security.licensing

defmodule SetLicenseInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createNewLicenseInitInfo), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_stdinput(), do: JR.static_get(__MODULE__, :stdinput, fn -> nil end)
  def jstatic_set_stdinput(value), do: JR.static_put(__MODULE__, :stdinput, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :stdinput, fn -> jstatic_set_stdinput(BufferedReader.jnew(InputStreamReader.jnew(J.System.jstatic_in()))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :vector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :vector, BasicArrayListD.jnew())
    nil
  end


  def jnew(p_options) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_options)
    this
  end

  def jinit(this, p_options) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_setFilePath, [JR.str(PrintLicenseInitInfo.jstatic_PATH()) <> JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH))])
        (jloop_n70509 = fn jloop_n70509, l_index ->
          if (l_index < JR.alength(p_options)) do
            JR.call(JR.get(this, :vector), :jm_add, [JR.aget(p_options, l_index)])
            jloop_n70509.(jloop_n70509, JR.int32(l_index + 1))
          end
        end
        jloop_n70509.(jloop_n70509, 1))
    end)
  end


  def jm_getLicenseInitInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_licenseInitInfoUtil = LicenseInitInfoUtil.jm_getInstance()
        if JR.call(FileFactory.jm_getInstance(), :jm_isFile, [JR.get(l_licenseInitInfoUtil, :INITFILENAME)]) do
            throw({:jreturn, JR.call(l_licenseInitInfoUtil, :jm_read, [])})
        else
            throw({:jreturn, LicenseInitInfo.jnew()})
        end
    end)
  end


  def jm_createNewLicenseInitInfo(this, p_licenceServerVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_licenceServerVector == nil) do
                throw({:jexception, JR.exception("Exception", "null BasicArrayList Passed - Just Make Empty if you want")})
            end
            l_licenseInitInfo = JR.call(this, :jm_getLicenseInitInfo, [])
            IO.puts(JR.str("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php"))
            JR.call(l_licenseInitInfo, :jm_clearServers, [])
            l_file = J.File.jnew(JR.str(PrintLicenseInitInfo.jstatic_PATH()) <> "licenseservers.txt")
            l_reader = FileReader.jnew(l_file)
            l_lineNumberReader = LineNumberReader.jnew(l_reader)
            JR.jwhile(fn -> JR.call(l_lineNumberReader, :jm_ready, []) end, fn ->
                JR.call(l_licenseInitInfo, :jm_addServer, [JR.call(l_lineNumberReader, :jm_readLine, [])])
            end)
            JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_write, [l_licenseInitInfo])
            JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_read, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            IO.write(JR.str("Error: " <> JR.str(JR.lget(f, :e))))
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_initInfo = SetLicenseInitInfo.jnew(p_args)
        JR.call(l_initInfo, :jm_createNewLicenseInitInfo, [BasicArrayListD.jnew()])
    end)
  end
end


