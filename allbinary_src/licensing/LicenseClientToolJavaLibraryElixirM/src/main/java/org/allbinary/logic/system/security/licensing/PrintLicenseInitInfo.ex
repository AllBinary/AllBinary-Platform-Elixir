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

defmodule PrintLicenseInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_PATH(), do: "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
  def jstatic_set_PATH(value), do: JR.static_put(__MODULE__, :PATH, value)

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
    end)
  end


  def jm_getLicenseInitInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_licenseInitInfoUtil = LicenseInitInfoUtil.jm_getInstance()
        if JR.call(FileFactory.jm_getInstance(), :jm_isFile, [JR.call(l_licenseInitInfoUtil, :jm_getFilePath, [])]) do
            throw({:jreturn, JR.call(l_licenseInitInfoUtil, :jm_read, [])})
        else
            IO.puts(JR.str("No Licence File at: " <> JR.str(JR.call(l_licenseInitInfoUtil, :jm_getFilePath, []))))
            throw({:jreturn, LicenseInitInfo.jnew()})
        end
    end)
  end


  def jm_printInitInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_licenseInitInfo = JR.call(this, :jm_getLicenseInitInfo, [])
            IO.puts(JR.str("License ID: " <> JR.str(JR.call(l_licenseInitInfo, :jm_getLicenseId, []))))
            l_list = JR.call(l_licenseInitInfo, :jm_getServerList, [])
            l_size = JR.call(l_list, :jm_size, [])
            (jloop_n68637 = fn jloop_n68637, l_index ->
              if (l_index < l_size) do
                IO.puts(JR.str("Lic Serv: " <> JR.str(JR.call(l_list, :jm_get, [l_index]))))
                jloop_n68637.(jloop_n68637, JR.int32(l_index + 1))
              end
            end
            jloop_n68637.(jloop_n68637, 0))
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
      _ = nil
        l_initInfo = PrintLicenseInitInfo.jnew(p_args)
        JR.call(l_initInfo, :jm_printInitInfo, [])
    end)
  end
end


