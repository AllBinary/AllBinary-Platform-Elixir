# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.media.image

defmodule ImagePersistanceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImagePersistanceUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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
    ImagePersistanceUtil.jstatic_instance()
  end


  def jm_saveWithBatik(this, p_file, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_batikPNGImageWriter = PNGImageWriter.jnew()
        l_fileOutputStream = AbFileOutputStream.jm_createFromAbFile(p_file)
        try do
            JR.call(l_batikPNGImageWriter, :jm_writeImage, [p_bufferedImage, l_fileOutputStream])
        after
            JR.call(l_fileOutputStream, :jm_flush, [])
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_fileOutputStream])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Wrote Image: " <> JR.str(JR.call(p_file, :jm_getAbsolutePath, [])), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
    end)
  end


  def jm_saveWithImageIO(this, p_filePath, p_bufferedImage) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_saveWithImageIO, [J.File.jnew(p_filePath), p_bufferedImage])
    end)
  end

  def jm_saveWithImageIO(this, p_file, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :writer, nil)
        JR.lset(f, :ios, nil)
        try do
            l_iter = ImageIO.jm_getImageWritersByFormatName("jpeg")
            if !JR.call(l_iter, :jm_hasNext, []) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Unable to save image to jpeg file type.", this, JR.get(JR.get(this, :commonStrings), :SAVE)])
                throw({:jreturn, nil})
            end
            JR.lset(f, :writer, JR.call(l_iter, :jm_next, []))
            JR.lset(f, :ios, ImageIO.jm_createImageOutputStream(p_file))
            JR.call(JR.lget(f, :writer), :jm_setOutput, [JR.lget(f, :ios)])
            l_iwp = JR.call(JR.lget(f, :writer), :jm_getDefaultWriteParam, [])
            JR.call(l_iwp, :jm_setCompressionMode, [ImageWriteParam.jstatic_MODE_EXPLICIT()])
            JR.call(l_iwp, :jm_setCompressionQuality, [JR.f32(0.95)])
            JR.call(JR.lget(f, :writer), :jm_write, [nil, IIOImage.jnew(p_bufferedImage, nil, nil), l_iwp])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Wrote Image: " <> JR.str(JR.call(p_file, :jm_getAbsolutePath, [])), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :SAVE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        after
            try do
                if (JR.lget(f, :ios) != nil) do
                    JR.call(JR.lget(f, :ios), :jm_flush, [])
                    try do
                        if (JR.lget(f, :ios) != nil) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :ios), :jm_toString, []), JR.lget(f, :ios), JR.get(JR.get(this, :commonStrings), :CLOSE)])
                            JR.call(JR.lget(f, :ios), :jm_close, [])
                        end
                    catch
                        jkind, jreason ->
                            jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                            cond do
                                JR.exception_is(jexception, "Exception", J.Exception) ->
                                    JR.lset(f, :e, jexception)
                        JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.lget(f, :ios), JR.get(JR.get(this, :commonStrings), :CLOSE), JR.lget(f, :e)])
                                true -> throw({:jexception, jexception})
                            end
                    end
                end
                if (JR.lget(f, :writer) != nil) do
                    JR.call(JR.lget(f, :writer), :jm_dispose, [])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "IOException", J.IOException) ->
                            JR.lset(f, :e2, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :SAVE), JR.lget(f, :e2)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end

end


