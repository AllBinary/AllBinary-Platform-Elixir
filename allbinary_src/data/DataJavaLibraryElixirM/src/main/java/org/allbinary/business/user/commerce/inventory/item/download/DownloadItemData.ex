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
# package org.allbinary.business.user.commerce.inventory.item.download

defmodule DownloadItemData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NAME(), do: "DOWNLOADITEM_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_ID(), do: "DOWNLOADITEM_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_SYSTEM(), do: "DOWNLOADITEM_SYSTEM"
  def jstatic_set_SYSTEM(value), do: JR.static_put(__MODULE__, :SYSTEM, value)
def jstatic_PLATFORM(), do: "DOWNLOADITEM_PLATFORM"
  def jstatic_set_PLATFORM(value), do: JR.static_put(__MODULE__, :PLATFORM, value)
def jstatic_SPECIAL_NAME(), do: "DOWNLOADITEM_SPECIAL_NAME"
  def jstatic_set_SPECIAL_NAME(value), do: JR.static_put(__MODULE__, :SPECIAL_NAME, value)
def jstatic_VERSION(), do: "DOWNLOADITEM_VERSION"
  def jstatic_set_VERSION(value), do: JR.static_put(__MODULE__, :VERSION, value)
def jstatic_CHANGES(), do: "DOWNLOADITEM_CHANGES"
  def jstatic_set_CHANGES(value), do: JR.static_put(__MODULE__, :CHANGES, value)
def jstatic_LICENSE_FILE(), do: "DOWNLOADITEM_LICENSE_FILE"
  def jstatic_set_LICENSE_FILE(value), do: JR.static_put(__MODULE__, :LICENSE_FILE, value)
def jstatic_FILE(), do: "DOWNLOADITEM_FILE"
  def jstatic_set_FILE(value), do: JR.static_put(__MODULE__, :FILE, value)
def jstatic_EXTRA_FILES(), do: "DOWNLOADITEM_EXTRA_FILES"
  def jstatic_set_EXTRA_FILES(value), do: JR.static_put(__MODULE__, :EXTRA_FILES, value)
def jstatic_SIZE(), do: "DOWNLOADITEM_SIZE"
  def jstatic_set_SIZE(value), do: JR.static_put(__MODULE__, :SIZE, value)
def jstatic_VALID_TIME(), do: "DOWNLOADITEM_VALID_TIME"
  def jstatic_set_VALID_TIME(value), do: JR.static_put(__MODULE__, :VALID_TIME, value)
def jstatic_VALID_TIME_YEARS(), do: "DOWNLOADITEM_VALID_TIME_YEAR"
  def jstatic_set_VALID_TIME_YEARS(value), do: JR.static_put(__MODULE__, :VALID_TIME_YEARS, value)
def jstatic_VALID_TIME_MONTHS(), do: "DOWNLOADITEM_VALID_TIME_MONTH"
  def jstatic_set_VALID_TIME_MONTHS(value), do: JR.static_put(__MODULE__, :VALID_TIME_MONTHS, value)
def jstatic_VALID_TIME_DAYS(), do: "DOWNLOADITEM_VALID_TIME_DAY"
  def jstatic_set_VALID_TIME_DAYS(value), do: JR.static_put(__MODULE__, :VALID_TIME_DAYS, value)
def jstatic_VALID_TIME_HOURS(), do: "DOWNLOADITEM_VALID_TIME_HOUR"
  def jstatic_set_VALID_TIME_HOURS(value), do: JR.static_put(__MODULE__, :VALID_TIME_HOURS, value)
def jstatic_VALID_TIME_MINUTES(), do: "DOWNLOADITEM_VALID_TIME_MINUTES"
  def jstatic_set_VALID_TIME_MINUTES(value), do: JR.static_put(__MODULE__, :VALID_TIME_MINUTES, value)
def jstatic_VALID_TIME_SECONDS(), do: "DOWNLOADITEM_VALID_TIME_SECONDS"
  def jstatic_set_VALID_TIME_SECONDS(value), do: JR.static_put(__MODULE__, :VALID_TIME_SECONDS, value)
def jstatic_RETRIES(), do: "DOWNLOADITEM_RETRIES"
  def jstatic_set_RETRIES(value), do: JR.static_put(__MODULE__, :RETRIES, value)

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end
end


