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

defmodule Advertisement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdvertisementInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setArtist), do: String
  def jparam_type(:jm_setArtistLink), do: String
  def jparam_type(:jm_setTitle), do: String
  def jparam_type(:jm_setDateAdded), do: String
  def jparam_type(:jm_setDirectory), do: String
  def jparam_type(:jm_setFramedLink), do: String
  def jparam_type(:jm_setListPrice), do: Money
  def jparam_type(:jm_setOurPrice), do: Money
  def jparam_type(:jm_setImage), do: AdvertisementImageInterface
  def jparam_type(:jm_setProduct), do: AdvertisementProductInterface
  def jparam_type(:jm_setThumbnail), do: AdvertisementThumbnailInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :artist, nil)
    JR.put(this, :artistLink, nil)
    JR.put(this, :title, nil)
    JR.put(this, :dateAdded, nil)
    JR.put(this, :directory, nil)
    JR.put(this, :framedLink, nil)
    JR.put(this, :rank, 0)
    JR.put(this, :listPrice, nil)
    JR.put(this, :ourPrice, nil)
    JR.put(this, :image, nil)
    JR.put(this, :product, nil)
    JR.put(this, :thumbnail, nil)
    JR.put(this, :displayInBrowserContraintsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        JR.rput(this, :displayInBrowserContraintsInterface, nil)
    end)
  end


  def jm_getArtist(this) do
    _ = this
    JR.get(this, :artist)
  end


  def jm_setArtist(this, p_artist) when (is_binary(p_artist) or is_nil(p_artist)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :artist, p_artist)
    end)
  end


  def jm_getArtistLink(this) do
    _ = this
    JR.get(this, :artistLink)
  end


  def jm_setArtistLink(this, p_artistLink) when (is_binary(p_artistLink) or is_nil(p_artistLink)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :artistLink, p_artistLink)
    end)
  end


  def jm_getTitle(this) do
    _ = this
    JR.get(this, :title)
  end


  def jm_setTitle(this, p_title) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :title, p_title)
    end)
  end


  def jm_getDateAdded(this) do
    _ = this
    JR.get(this, :dateAdded)
  end


  def jm_setDateAdded(this, p_dateAdded) when (is_binary(p_dateAdded) or is_nil(p_dateAdded)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :dateAdded, p_dateAdded)
    end)
  end


  def jm_getDirectory(this) do
    _ = this
    JR.get(this, :directory)
  end


  def jm_setDirectory(this, p_directory) when (is_binary(p_directory) or is_nil(p_directory)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :directory, p_directory)
    end)
  end


  def jm_getFramedLink(this) do
    _ = this
    JR.get(this, :framedLink)
  end


  def jm_setFramedLink(this, p_framedLink) when (is_binary(p_framedLink) or is_nil(p_framedLink)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :framedLink, p_framedLink)
    end)
  end


  def jm_getListPrice(this) do
    _ = this
    JR.get(this, :listPrice)
  end


  def jm_setListPrice(this, p_listPrice) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :listPrice, p_listPrice)
    end)
  end


  def jm_getOurPrice(this) do
    _ = this
    JR.get(this, :ourPrice)
  end


  def jm_setOurPrice(this, p_ourPrice) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ourPrice, p_ourPrice)
    end)
  end


  def jm_getRank(this) do
    _ = this
    JR.get(this, :rank)
  end


  def jm_setRank(this, p_rank) when is_integer(p_rank) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rank, p_rank)
    end)
  end


  def jm_getImage(this) do
    _ = this
    JR.get(this, :image)
  end


  def jm_setImage(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :image, p_image)
    end)
  end


  def jm_getProduct(this) do
    _ = this
    JR.get(this, :product)
  end


  def jm_setProduct(this, p_product) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :product, p_product)
    end)
  end


  def jm_getThumbnail(this) do
    _ = this
    JR.get(this, :thumbnail)
  end


  def jm_setThumbnail(this, p_thumbnail) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :thumbnail, p_thumbnail)
    end)
  end


  def jm_getDisplayInBrowserContraintsInterface(this) do
    _ = this
    JR.get(this, :displayInBrowserContraintsInterface)
  end
end


