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
# package org.allbinary.business.advertisement

defmodule AdvertisementInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setArtist), do: String
  def jparam_type(:jm_setArtistLink), do: String
  def jparam_type(:jm_setTitle), do: String
  def jparam_type(:jm_setDateAdded), do: String
  def jparam_type(:jm_setDirectory), do: String
  def jparam_type(:jm_setFramedLink), do: String
  def jparam_type(:jm_setImage), do: AdvertisementImageInterface
  def jparam_type(:jm_setProduct), do: AdvertisementProductInterface
  def jparam_type(:jm_setThumbnail), do: AdvertisementThumbnailInterface
  def jparam_type(_), do: nil



  def jm_getArtist(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getArtist")})
    end)
  end


  def jm_getArtistLink(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getArtistLink")})
    end)
  end


  def jm_getTitle(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTitle")})
    end)
  end


  def jm_getDateAdded(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getDateAdded")})
    end)
  end


  def jm_getDirectory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getDirectory")})
    end)
  end


  def jm_getFramedLink(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFramedLink")})
    end)
  end


  def jm_getListPrice(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getListPrice")})
    end)
  end


  def jm_getOurPrice(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOurPrice")})
    end)
  end


  def jm_getRank(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRank")})
    end)
  end


  def jm_getImage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getImage")})
    end)
  end


  def jm_getProduct(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getProduct")})
    end)
  end


  def jm_getThumbnail(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getThumbnail")})
    end)
  end


  def jm_getDisplayInBrowserContraintsInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getDisplayInBrowserContraintsInterface")})
    end)
  end


  def jm_setArtist(this, p_artist) when (is_binary(p_artist) or is_nil(p_artist)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setArtist")})
    end)
  end


  def jm_setArtistLink(this, p_artistLink) when (is_binary(p_artistLink) or is_nil(p_artistLink)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setArtistLink")})
    end)
  end


  def jm_setTitle(this, p_title) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTitle")})
    end)
  end


  def jm_setDateAdded(this, p_dateAdded) when (is_binary(p_dateAdded) or is_nil(p_dateAdded)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setDateAdded")})
    end)
  end


  def jm_setDirectory(this, p_directory) when (is_binary(p_directory) or is_nil(p_directory)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setDirectory")})
    end)
  end


  def jm_setFramedLink(this, p_framedLink) when (is_binary(p_framedLink) or is_nil(p_framedLink)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setFramedLink")})
    end)
  end


  def jm_setRank(this, p_rank) when is_integer(p_rank) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setRank")})
    end)
  end


  def jm_setImage(this, p_AdvertisementImageInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setImage")})
    end)
  end


  def jm_setProduct(this, p_AdvertisementProductInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setProduct")})
    end)
  end


  def jm_setThumbnail(this, p_AdvertisementThumbnailInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setThumbnail")})
    end)
  end
end


