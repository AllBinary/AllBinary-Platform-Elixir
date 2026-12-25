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

defmodule LicenseClientAndServerTest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :vector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        (jloop_n69640 = fn jloop_n69640, l_index ->
          if (l_index < JR.alength(p_options)) do
            JR.call(JR.get(this, :vector), :jm_add, [JR.aget(p_options, l_index)])
            jloop_n69640.(jloop_n69640, JR.int32(l_index + 1))
          end
        end
        jloop_n69640.(jloop_n69640, 1))
        if (JR.alength(p_options) < 2) do
            l_file = J.File.jnew(JR.str(PrintLicenseInitInfo.jstatic_PATH()) <> "testlicenseservers.txt")
            l_reader = FileReader.jnew(l_file)
            l_lineNumberReader = LineNumberReader.jnew(l_reader)
            JR.jwhile(fn -> JR.call(l_lineNumberReader, :jm_ready, []) end, fn ->
                JR.call(JR.get(this, :vector), :jm_add, [JR.call(l_lineNumberReader, :jm_readLine, [])])
            end)
        end
    end)
  end


  def jm_test(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        try do
            l_list = BasicArrayListD.jnew()
            l_TESTING = "Testing with new licence:<br/>"
            l_PROCESSING = "Processing: <br/>"
            l_END = "<br/>End<br/>"
            l_RESULT = "Test Result: "
            l_size = JR.call(JR.get(this, :vector), :jm_size, [])
            (jloop_n70389 = fn jloop_n70389, l_index ->
              if (l_index < l_size) do
                JR.call(l_stringBuffer, :jm_append, [l_TESTING])
                l_serverName = JR.call(JR.get(this, :vector), :jm_get, [l_index])
                try do
                    l_licenseInitInfo = LicenseInitInfo.jnew()
                    JR.call(l_licenseInitInfo, :jm_addServer, [l_serverName])
                    JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_write, [l_licenseInitInfo])
                    l_abeClientInformation = AbeClientInformationInterfaceFactory.jm_getInstance()
                    l_xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.jnew(l_abeClientInformation)
                    l_abeLicenseInterface = JR.call(l_xmlRpcAbeLicenseClient, :jm_get, [nil])
                    if (l_abeLicenseInterface != nil) do
                        JR.call(l_stringBuffer, :jm_append, [l_PROCESSING])
                        JR.call(l_stringBuffer, :jm_append, [JR.call(l_abeLicenseInterface, :jm_toString, [])])
                    end
                    JR.call(l_stringBuffer, :jm_append, [l_END])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(l_RESULT) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, "test"])
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e, jexception)
                    JR.call(l_list, :jm_add, [l_serverName])
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Test Error: " <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, "test", JR.lget(f, :e)])
                            true -> throw({:jexception, jexception})
                        end
                end
                jloop_n70389.(jloop_n70389, JR.int32(l_index + 1))
              end
            end
            jloop_n70389.(jloop_n70389, 0))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Total Servers Failed: " <> JR.str(JR.call(l_list, :jm_size, [])) <> " Failed Servers: " <> JR.str(JR.call(l_list, :jm_toString, [])), this, "test"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Test Error: " <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, "test", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_licensingTest = LicenseClientAndServerTest.jnew(p_args)
            JR.call(l_licensingTest, :jm_test, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(CommonStrings.jm_getInstance(), :EXCEPTION), "main()", "main()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


