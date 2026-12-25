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
# package org.allbinary.business.user.commerce.inventory.item

defmodule BasicItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ItemInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setId), do: String
  def jparam_type(:jm_setNumber), do: String
  def jparam_type(:jm_setInBaskets), do: String
  def jparam_type(:jm_setWeight), do: String
  def jparam_type(:jm_setNewOrUsed), do: String
  def jparam_type(:jm_setSummary), do: String
  def jparam_type(:jm_setDistributor), do: String
  def jparam_type(:jm_setIdUsedByDistributor), do: String
  def jparam_type(:jm_setProducedBy), do: String
  def jparam_type(:jm_setProductionDate), do: String
  def jparam_type(:jm_setStartProductionDate), do: String
  def jparam_type(:jm_setDescription), do: String
  def jparam_type(:jm_setKeywords), do: String
  def jparam_type(:jm_setCategory), do: String
  def jparam_type(:jm_setType), do: String
  def jparam_type(:jm_setSmallImage), do: String
  def jparam_type(:jm_setMediumImage), do: String
  def jparam_type(:jm_setLargeImage), do: String
  def jparam_type(:jm_setTimeEntered), do: String
  def jparam_type(:jm_setLastModified), do: String
  def jparam_type(:jm_setPrice), do: Money
  def jparam_type(:jm_setComment), do: String
  def jparam_type(:jm_setCustoms), do: String
  def jparam_type(:jm_setDownloads), do: String
  def jparam_type(:jm_setGroups), do: String
  def jparam_type(:jm_setOptions), do: String
  def jparam_type(:jm_setPermissions), do: String
  def jparam_type(:jm_setSpecials), do: String
  def jparam_type(:jm_setEnabled), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :itemId, nil)
    JR.put(this, :number, nil)
    JR.put(this, :inBaskets, nil)
    JR.put(this, :weight, nil)
    JR.put(this, :enabled, nil)
    JR.put(this, :newOrUsed, nil)
    JR.put(this, :summary, nil)
    JR.put(this, :distributor, nil)
    JR.put(this, :idUsedByDistributor, nil)
    JR.put(this, :producedBy, nil)
    JR.put(this, :productionDate, nil)
    JR.put(this, :startProductionDate, nil)
    JR.put(this, :description, nil)
    JR.put(this, :keywords, nil)
    JR.put(this, :category, nil)
    JR.put(this, :type, nil)
    JR.put(this, :smallImage, nil)
    JR.put(this, :mediumImage, nil)
    JR.put(this, :largeImage, nil)
    JR.put(this, :price, nil)
    JR.put(this, :comment, nil)
    JR.put(this, :customs, nil)
    JR.put(this, :downloads, nil)
    JR.put(this, :groups, nil)
    JR.put(this, :options, nil)
    JR.put(this, :permissions, nil)
    JR.put(this, :specials, nil)
    JR.put(this, :downloadable, false)
    JR.put(this, :timeEntered, nil)
    JR.put(this, :lastModified, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_itemHashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_itemHashMap)
    this
  end

  def jinit(this, p_itemHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "Constructor(HashMap)"])
        end
        JR.rput(this, :itemId, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :ID)]))
        JR.rput(this, :number, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :NUMBER)]))
        JR.rput(this, :inBaskets, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :INBASKETS)]))
        JR.rput(this, :weight, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :WEIGHT)]))
        JR.rput(this, :enabled, JR.call(p_itemHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENABLE)]))
        JR.rput(this, :newOrUsed, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :NEWORUSED)]))
        JR.rput(this, :summary, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :SUMMARY)]))
        JR.rput(this, :distributor, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :DISTRIBUTOR)]))
        JR.rput(this, :idUsedByDistributor, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :IDUSEDBYDISTRIBUTOR)]))
        JR.rput(this, :producedBy, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :PRODUCEDBY)]))
        JR.rput(this, :productionDate, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :PRODUCTIONDATE)]))
        JR.rput(this, :startProductionDate, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :STARTPRODUCTIONDATE)]))
        JR.rput(this, :description, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :DESCRIPTION)]))
        JR.rput(this, :keywords, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)]))
        JR.rput(this, :category, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :CATEGORY)]))
        JR.rput(this, :type, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :TYPE)]))
        JR.rput(this, :smallImage, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :SMALLIMAGE)]))
        JR.rput(this, :mediumImage, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :MEDIUMIMAGE)]))
        JR.rput(this, :largeImage, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :LARGEIMAGE)]))
        JR.rput(this, :timeEntered, JR.call(p_itemHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]))
        JR.rput(this, :lastModified, JR.call(p_itemHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]))
        JR.rput(this, :price, Money.jnew(JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :PRICE)])))
        JR.rput(this, :comment, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :COMMENT)]))
        JR.rput(this, :customs, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :CUSTOMS)]))
        JR.call(this, :jm_setDownloads, [JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :DOWNLOADS)])])
        JR.rput(this, :groups, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :GROUPS)]))
        JR.rput(this, :options, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :OPTIONS)]))
        JR.rput(this, :permissions, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :PERMISSIONS)]))
        JR.rput(this, :specials, JR.call(p_itemHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :SPECIALS)]))
    end)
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
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        l_EMPTY = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        JR.rput(this, :itemId, JR.call(ProductIdGenerator.jnew(), :jm_getNext, []))
        JR.rput(this, :number, JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO))
        JR.rput(this, :inBaskets, l_EMPTY)
        JR.rput(this, :weight, l_EMPTY)
        JR.rput(this, :enabled, l_EMPTY)
        JR.rput(this, :newOrUsed, l_EMPTY)
        JR.rput(this, :summary, l_EMPTY)
        JR.rput(this, :distributor, l_EMPTY)
        JR.rput(this, :idUsedByDistributor, l_EMPTY)
        JR.rput(this, :producedBy, l_EMPTY)
        JR.rput(this, :productionDate, l_EMPTY)
        JR.rput(this, :startProductionDate, l_EMPTY)
        JR.rput(this, :description, l_EMPTY)
        JR.rput(this, :keywords, l_EMPTY)
        JR.rput(this, :category, l_EMPTY)
        JR.rput(this, :type, l_EMPTY)
        JR.rput(this, :smallImage, l_EMPTY)
        JR.rput(this, :mediumImage, l_EMPTY)
        JR.rput(this, :largeImage, l_EMPTY)
        JR.rput(this, :timeEntered, l_EMPTY)
        JR.rput(this, :lastModified, l_EMPTY)
        JR.rput(this, :price, Money.jnew())
        JR.rput(this, :comment, l_EMPTY)
        JR.rput(this, :customs, l_EMPTY)
        JR.call(this, :jm_setDownloads, [l_EMPTY])
        JR.rput(this, :groups, l_EMPTY)
        JR.rput(this, :options, l_EMPTY)
        JR.rput(this, :permissions, l_EMPTY)
        JR.rput(this, :specials, l_EMPTY)
    end)
  end


  def jm_setId(this, p_itemId) when (is_binary(p_itemId) or is_nil(p_itemId)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :itemId, p_itemId)
    end)
  end


  def jm_setNumber(this, p_number) when (is_binary(p_number) or is_nil(p_number)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :number, p_number)
    end)
  end


  def jm_setInBaskets(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inBaskets, p_value)
    end)
  end


  def jm_setWeight(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :weight, p_value)
    end)
  end


  def jm_setNewOrUsed(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newOrUsed, p_value)
    end)
  end


  def jm_setSummary(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :summary, p_value)
    end)
  end


  def jm_setDistributor(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :distributor, p_value)
    end)
  end


  def jm_setIdUsedByDistributor(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :idUsedByDistributor, p_value)
    end)
  end


  def jm_setProducedBy(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :producedBy, p_value)
    end)
  end


  def jm_setProductionDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :productionDate, p_value)
    end)
  end


  def jm_setStartProductionDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :startProductionDate, p_value)
    end)
  end


  def jm_setDescription(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :description, p_value)
    end)
  end


  def jm_setKeywords(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :keywords, p_value)
    end)
  end


  def jm_setCategory(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :category, p_value)
    end)
  end


  def jm_setType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :type, p_value)
    end)
  end


  def jm_setSmallImage(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :smallImage, p_value)
    end)
  end


  def jm_setMediumImage(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mediumImage, p_value)
    end)
  end


  def jm_setLargeImage(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :largeImage, p_value)
    end)
  end


  def jm_setTimeEntered(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeEntered, p_value)
    end)
  end


  def jm_setLastModified(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastModified, p_value)
    end)
  end


  def jm_setPrice(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :price, p_value)
    end)
  end


  def jm_setComment(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :comment, p_value)
    end)
  end


  def jm_setCustoms(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :customs, p_value)
    end)
  end


  def jm_setDownloads(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :downloads, p_value)
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :downloads)]) do
            l_downloadInteger = JR.get(this, :downloads)
            if (JR.call(l_downloadInteger, :jm_intValue, []) != 0) do
                JR.call(this, :jm_setDownloadable, [true])
            end
        end
    end)
  end


  def jm_setGroups(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :groups, p_value)
    end)
  end


  def jm_setOptions(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :options, p_value)
    end)
  end


  def jm_setPermissions(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :permissions, p_value)
    end)
  end


  def jm_setSpecials(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :specials, p_value)
    end)
  end


  def jm_setEnabled(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :enabled, p_value)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :itemId)
  end


  def jm_getNumber(this) do
    _ = this
    JR.get(this, :number)
  end


  def jm_getInBaskets(this) do
    _ = this
    JR.get(this, :inBaskets)
  end


  def jm_getWeight(this) do
    _ = this
    JR.get(this, :weight)
  end


  def jm_getNewOrUsed(this) do
    _ = this
    JR.get(this, :newOrUsed)
  end


  def jm_getSummary(this) do
    _ = this
    JR.get(this, :summary)
  end


  def jm_getDistributor(this) do
    _ = this
    JR.get(this, :distributor)
  end


  def jm_getIdUsedByDistributor(this) do
    _ = this
    JR.get(this, :idUsedByDistributor)
  end


  def jm_getProducedBy(this) do
    _ = this
    JR.get(this, :producedBy)
  end


  def jm_getProductionDate(this) do
    _ = this
    JR.get(this, :productionDate)
  end


  def jm_getStartProductionDate(this) do
    _ = this
    JR.get(this, :startProductionDate)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
  end


  def jm_getKeywords(this) do
    _ = this
    JR.get(this, :keywords)
  end


  def jm_getCategory(this) do
    _ = this
    JR.get(this, :category)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_getSmallImage(this) do
    _ = this
    JR.get(this, :smallImage)
  end


  def jm_getMediumImage(this) do
    _ = this
    JR.get(this, :mediumImage)
  end


  def jm_getLargeImage(this) do
    _ = this
    JR.get(this, :largeImage)
  end


  def jm_getTimeEntered(this) do
    _ = this
    JR.get(this, :timeEntered)
  end


  def jm_getLastModified(this) do
    _ = this
    JR.get(this, :lastModified)
  end


  def jm_getPrice(this) do
    _ = this
    JR.get(this, :price)
  end


  def jm_getComment(this) do
    _ = this
    JR.get(this, :comment)
  end


  def jm_getCustoms(this) do
    _ = this
    JR.get(this, :customs)
  end


  def jm_getDownloads(this) do
    _ = this
    JR.get(this, :downloads)
  end


  def jm_getGroups(this) do
    _ = this
    JR.get(this, :groups)
  end


  def jm_getOptions(this) do
    _ = this
    JR.get(this, :options)
  end


  def jm_getPermissions(this) do
    _ = this
    JR.get(this, :permissions)
  end


  def jm_getSpecials(this) do
    _ = this
    JR.get(this, :specials)
  end


  def jm_setDownloadable(this, p_downloadable) when is_boolean(p_downloadable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :downloadable, p_downloadable)
    end)
  end


  def jm_isDownloadable(this) do
    _ = this
    JR.get(this, :downloadable)
  end


  def jm_getEnabled(this) do
    _ = this
    JR.get(this, :enabled)
  end


  def jm_getTotal(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemTotal = Money.jnew(JR.get(this, :price))
        JR.call(l_itemTotal, :jm_multiply, [JR.call(JR.get(this, :number), :jm_intValue, [])])
        throw({:jreturn, l_itemTotal})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "toHashMap"])
        end
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :ID), JR.get(this, :itemId)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :NUMBER), JR.get(this, :number)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :INBASKETS), JR.get(this, :inBaskets)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :WEIGHT), JR.get(this, :weight)])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enabled)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :NEWORUSED), JR.get(this, :newOrUsed)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :SUMMARY), JR.get(this, :summary)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :DISTRIBUTOR), JR.get(this, :distributor)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :IDUSEDBYDISTRIBUTOR), JR.get(this, :idUsedByDistributor)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :PRODUCEDBY), JR.get(this, :producedBy)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :PRODUCTIONDATE), JR.get(this, :productionDate)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :STARTPRODUCTIONDATE), JR.get(this, :startProductionDate)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :DESCRIPTION), JR.get(this, :description)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :KEYWORDS), JR.get(this, :keywords)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :CATEGORY), JR.get(this, :category)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :TYPE), JR.get(this, :type)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :SMALLIMAGE), JR.get(this, :smallImage)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :MEDIUMIMAGE), JR.get(this, :mediumImage)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :LARGEIMAGE), JR.get(this, :largeImage)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, [])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :PRICE), JR.call(JR.get(this, :price), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :COMMENT), JR.get(this, :comment)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :CUSTOMS), JR.get(this, :customs)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :DOWNLOADS), JR.call(this, :jm_getDownloads, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :GROUPS), JR.get(this, :groups)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :OPTIONS), JR.get(this, :options)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :PERMISSIONS), JR.get(this, :permissions)])
        JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :SPECIALS), JR.get(this, :specials)])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "toVector"])
        end
        l_values = BasicArrayListD.jnew()
        JR.call(l_values, :jm_add, [JR.get(this, :itemId)])
        JR.call(l_values, :jm_add, [JR.get(this, :number)])
        JR.call(l_values, :jm_add, [JR.get(this, :inBaskets)])
        JR.call(l_values, :jm_add, [JR.get(this, :weight)])
        JR.call(l_values, :jm_add, [JR.get(this, :enabled)])
        JR.call(l_values, :jm_add, [JR.get(this, :newOrUsed)])
        JR.call(l_values, :jm_add, [JR.get(this, :summary)])
        JR.call(l_values, :jm_add, [JR.get(this, :distributor)])
        JR.call(l_values, :jm_add, [JR.get(this, :idUsedByDistributor)])
        JR.call(l_values, :jm_add, [JR.get(this, :producedBy)])
        JR.call(l_values, :jm_add, [JR.get(this, :productionDate)])
        JR.call(l_values, :jm_add, [JR.get(this, :startProductionDate)])
        JR.call(l_values, :jm_add, [JR.get(this, :description)])
        JR.call(l_values, :jm_add, [JR.get(this, :keywords)])
        JR.call(l_values, :jm_add, [JR.get(this, :category)])
        JR.call(l_values, :jm_add, [JR.get(this, :type)])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getSmallImage, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getMediumImage, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getLargeImage, [])])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, [])
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [JR.call(JR.get(this, :price), :jm_toString, [])])
        JR.call(l_values, :jm_add, [JR.get(this, :comment)])
        JR.call(l_values, :jm_add, [JR.get(this, :customs)])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getDownloads, [])])
        JR.call(l_values, :jm_add, [JR.get(this, :groups)])
        JR.call(l_values, :jm_add, [JR.get(this, :options)])
        JR.call(l_values, :jm_add, [JR.get(this, :permissions)])
        JR.call(l_values, :jm_add, [JR.get(this, :specials)])
        throw({:jreturn, l_values})
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getId, [])
  end
end


