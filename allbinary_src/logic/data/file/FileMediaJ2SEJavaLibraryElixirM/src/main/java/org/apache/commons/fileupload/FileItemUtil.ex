# Generated Code Do Not Modify
# package org.apache.commons.fileupload

defmodule FileItemUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getBytes), do: FileItemStream
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FileItemUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :DEFAULT_CHARSET, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :DEFAULT_CHARSET, "ISO-8859-1")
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
    FileItemUtil.jstatic_instance()
  end


  def jm_getString(this, p_byteArray) do
    cond do
      JR.is_array(p_byteArray) -> jm_getString___3B(this, p_byteArray)
      true -> jm_getString__LFileItemStream_2(this, p_byteArray)
    end
  end

  # Java overload getString(FileItemStream fileItem) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getString___3B(this, p_byteArray) do
    _ = this
    JR.from_chars(p_byteArray, JR.get(this, :DEFAULT_CHARSET))
  end

  def jm_getString__LFileItemStream_2(this, p_fileItem) do
    _ = this
    JR.from_chars(JR.call(this, :jm_getBytes, [p_fileItem]), JR.get(this, :DEFAULT_CHARSET))
  end



  def jm_getBytes(this, p_fileItem) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_streamUtil = StreamUtil.jm_getInstance()
        JR.lset(f, :inputStream, nil)
        JR.lset(f, :outputStream, nil)
        try do
            JR.lset(f, :inputStream, JR.call(p_fileItem, :jm_openStream, []))
            JR.lset(f, :outputStream, J.ByteArrayOutputStream.jnew())
            if JR.call(p_fileItem, :jm_isFormField, []) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["FileItemStream FieldName: " <> JR.str(JR.call(p_fileItem, :jm_getFieldName, [])), this, "write()"])
            else
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Uploaded File FieldName: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getFieldName, [])])
                JR.call(l_stringBuffer, :jm_append, [" name = "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getName, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "write()"])
            end
            JR.lset(f, :outputStream, JR.call(l_streamUtil, :jm_get, [JR.lget(f, :inputStream), JR.lget(f, :outputStream), JR.anew(16384, 0, "B")]))
            throw({:jreturn, JR.call(JR.lget(f, :outputStream), :jm_toByteArray, [])})
        after
            JR.call(l_streamUtil, :jm_close, [JR.lget(f, :outputStream)])
            JR.call(l_streamUtil, :jm_close, [JR.lget(f, :inputStream)])
        end
    end)
  end


  def jm_write(this, p_fileItem, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_fileItem, :jm_write, [AbFileNativeUtil.jm_get(p_file)])
    end)
  end
end


