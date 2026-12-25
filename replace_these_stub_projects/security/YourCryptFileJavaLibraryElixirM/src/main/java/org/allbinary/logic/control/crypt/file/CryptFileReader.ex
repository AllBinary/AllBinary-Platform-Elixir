# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

defmodule CryptFileReader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: AbPath
  def jparam_type(:jm_getInputStream), do: AbPath
  def jparam_type(_), do: nil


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


  def jnew(p_decryptedExtension, p_encryptedExtension) when (is_binary(p_decryptedExtension) or is_nil(p_decryptedExtension)) and (is_binary(p_encryptedExtension) or is_nil(p_encryptedExtension)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_decryptedExtension, p_encryptedExtension)
    this
  end

  def jinit(this, p_decryptedExtension, p_encryptedExtension) when (is_binary(p_decryptedExtension) or is_nil(p_decryptedExtension)) and (is_binary(p_encryptedExtension) or is_nil(p_encryptedExtension)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_get(this, p_fileAbPath) do
    _ = this
    nil
  end


  def jm_getInputStream(this, p_fileAbPath) do
    _ = this
    nil
  end
end


