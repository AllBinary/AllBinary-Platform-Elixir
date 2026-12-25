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
# package org.allbinary.logic.visual.transform

defmodule BasicTransformer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbTransformer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setEncryptedTemplateFileAsInputStream), do: AbFile
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :streamUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :streamUtil, StreamUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_abeClientInformation, p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbTransformer.jinit(this, p_transformInfoInterface)
        BasicTransformer.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        __MODULE__.jm_setTemplateAsInputStream(this)
    end)
  end


  def jm_setEncryptedTemplateFileAsInputStream(this, p_file) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :outputStream, nil)
        JR.lset(f, :inputStream, nil)
        try do
            JR.lset(f, :outputStream, J.ByteArrayOutputStream.jnew())
            JR.lset(f, :inputStream, AbFileInputStream.jm_createFromAbFile(p_file))
            JR.lset(f, :outputStream, JR.call(JR.get(this, :streamUtil), :jm_get, [JR.lget(f, :inputStream), JR.lget(f, :outputStream), JR.anew(16384, 0, "B")]))
            l_abCrypt = AbCrypt.jnew(KeySpecFactory.jstatic_DESEDE(), JR.call(AbKeys.jm_getInstance(), :jm_getKey, [JR.get(this, :abeClientInformation), JR.call(p_file, :jm_getAbsolutePath, [])]))
            l_decrypted = JR.call(l_abCrypt, :jm_decrypt, [JR.call(JR.lget(f, :outputStream), :jm_toByteArray, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Decrypted Template: \n" <> JR.str(JR.new_string(l_decrypted)), this, "setEncryptedTemplateFileAsInputStream(file)"])
            end
            JR.call(this, :jm_setInputStream, [ByteArrayInputStream.jnew(l_decrypted)])
            JR.call(this, :jm_setURIResolver, [BasicUriResolver.jnew(JR.get(TransformInfoTemplateData.jm_getInstance(), :ENCRYPTED_EXTENSION))])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Failed to get Encrypted File: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_file, :jm_getPath, [])])
                JR.call(l_stringBuffer, :jm_append, [" \nName:"])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_file, :jm_getName, [])])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, "setEncryptedTemplateFileAsInputStream()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :outputStream)])
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :inputStream)])
        end
    end)
  end


  def jm_setEncryptedTemplateAsInputStream(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :outputStream, nil)
        JR.lset(f, :inputStream, nil)
        try do
            JR.lset(f, :outputStream, J.ByteArrayOutputStream.jnew())
            JR.lset(f, :inputStream, ByteArrayInputStream.jnew(JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplate, []), :jm_getBytes, [])))
            JR.lset(f, :outputStream, JR.call(JR.get(this, :streamUtil), :jm_get, [JR.lget(f, :inputStream), JR.lget(f, :outputStream), JR.anew(16384, 0, "B")]))
            l_abCrypt = AbCrypt.jnew(KeySpecFactory.jstatic_DESEDE(), JR.call(AbKeys.jm_getInstance(), :jm_getKey, [JR.get(this, :abeClientInformation), JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getName, [])]))
            l_decrypted = JR.call(l_abCrypt, :jm_decrypt, [JR.call(JR.lget(f, :outputStream), :jm_toByteArray, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Decrypted Template: \n" <> JR.str(JR.call(l_decrypted, :jm_toString, [])), this, "setEncryptedTemplateAsInputStream()"])
            end
            JR.call(this, :jm_setInputStream, [ByteArrayInputStream.jnew(l_decrypted)])
            JR.call(this, :jm_setURIResolver, [BasicUriResolver.jnew(JR.get(TransformInfoTemplateData.jm_getInstance(), :ENCRYPTED_EXTENSION))])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to set with template: " <> JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, [])), this, "setEncryptedTemplateFileAsInputStream()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :outputStream)])
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :inputStream)])
        end
    end)
  end


  def jm_setTemplateAsInputStream(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :inputStream, nil)
        JR.lset(f, :outputStream, nil)
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_log, []), this, "setTemplateAsInputStream()"])
            end
            l_transformInfoTemplateData = TransformInfoTemplateData.jm_getInstance()
            l_pathUtil = PathUtil.jm_getInstance()
            if (JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, []) != nil) do
                l_extension = JR.call(l_pathUtil, :jm_getExtensionWithAbPath, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, [])])
                l_filePath = JR.call(l_pathUtil, :jm_getWithoutExtensionWithAbPath, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, [])])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_log, []), this, "setTemplateAsInputStream()"])
                end
                if (JR.call(l_extension, :jm_compareTo, [JR.get(l_transformInfoTemplateData, :UNCRYPTED_EXTENSION)]) == 0) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_filePath])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(l_transformInfoTemplateData, :ENCRYPTED_EXTENSION)])
                    l_encFile = AbFile.jm_createAbFile(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_log, []), this, "setTemplateAsInputStream()"])
                    end
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Encrypted Template File isFile="])
                        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(l_encFile, :jm_isFile, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["\nEncTemplateFilePath: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_encFile, :jm_getPath, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "setTemplateAsInputStream()"])
                    end
                    if JR.call(l_encFile, :jm_isFile, []) do
                        __MODULE__.jm_setEncryptedTemplateFileAsInputStream(this, l_encFile)
                        throw({:jreturn, nil})
                    else
                        JR.lset(f, :file, AbFile.jm_createAbFileFromAbPath(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, [])))
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_log, []), this, "setTemplateAsInputStream()"])
                        end
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Template File isFile=" <> JR.str(JR.call(JR.lget(f, :file), :jm_isFile, [])), this, "setTemplateAsInputStream()"])
                        end
                        if JR.call(JR.lget(f, :file), :jm_isFile, []) do
                            JR.lset(f, :inputStream, AbFileInputStream.jm_createFromAbFile(JR.lget(f, :file)))
                            JR.lset(f, :outputStream, J.ByteArrayOutputStream.jnew())
                            JR.lset(f, :outputStream, JR.call(JR.get(this, :streamUtil), :jm_get, [JR.lget(f, :inputStream), JR.lget(f, :outputStream), JR.anew(16384, 0, "B")]))
                            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORY)]) do
                                JR.call(JR.get(this, :logUtil), :jm_putF, ["Template: " <> JR.str(JR.call(JR.lget(f, :outputStream), :jm_toString, [])), this, "getTemplateAsInputStream()"])
                            end
                            JR.call(this, :jm_setInputStream, [ByteArrayInputStream.jnew(JR.call(JR.lget(f, :outputStream), :jm_toByteArray, []))])
                            JR.call(this, :jm_setURIResolver, [BasicUriResolver.jnew(JR.get(l_transformInfoTemplateData, :UNCRYPTED_EXTENSION))])
                            throw({:jreturn, nil})
                        end
                    end
                else
                    if (JR.call(l_extension, :jm_compareTo, [JR.get(l_transformInfoTemplateData, :ENCRYPTED_EXTENSION)]) == 0) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_filePath])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(l_transformInfoTemplateData, :ENCRYPTED_EXTENSION)])
                    JR.lset(f, :file, AbFile.jm_createAbFile(JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])))
                    if JR.call(JR.lget(f, :file), :jm_isFile, []) do
                        __MODULE__.jm_setEncryptedTemplateFileAsInputStream(this, JR.lget(f, :file))
                    end
                else
                    throw({:jexception, JR.exception("Exception", "View Template File Type Is Not Recognized: " <> JR.str(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getTemplateFilePath, [])))})
                end
                end
            else
                __MODULE__.jm_setEncryptedTemplateAsInputStream(this)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to get Template Data", this, "setTemplateAsInputStream()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :outputStream)])
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :inputStream)])
        end
        throw({:jexception, JR.exception("Exception", "Error setTemplateAsInputStream()")})
    end)
  end
end


