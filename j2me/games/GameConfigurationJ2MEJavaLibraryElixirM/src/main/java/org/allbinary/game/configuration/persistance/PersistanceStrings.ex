# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.configuration.persistance

defmodule PersistanceStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PersistanceStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SAVING, nil)
    JR.put(this, :NUMBER_OF_RECORDS, nil)
    JR.put(this, :LOADING_ID, nil)
    JR.put(this, :LOAD_ALL, nil)
    JR.put(this, :DELETING_WITH_ID, nil)
    JR.put(this, :CLOSING_RECORDSTORE, nil)
    JR.put(this, :NOT_SAVING, nil)
    JR.put(this, :ERROR_LOADING, nil)
    JR.put(this, :ERROR_LOADING_ID, nil)
    JR.put(this, :ID, nil)
    JR.put(this, :GAME_ACTION_INPUT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SAVING, "Saving: ")
        JR.rput(this, :NUMBER_OF_RECORDS, "Number of records: ")
        JR.rput(this, :LOADING_ID, "Loading data with id: ")
        JR.rput(this, :LOAD_ALL, "loadAll")
        JR.rput(this, :DELETING_WITH_ID, "Deleting data with id: ")
        JR.rput(this, :CLOSING_RECORDSTORE, "Closing RecordStore")
        JR.rput(this, :NOT_SAVING, "Not Saving: ")
        JR.rput(this, :ERROR_LOADING, "Error Loading gameActionInput: ")
        JR.rput(this, :ERROR_LOADING_ID, "Error Loading id: ")
        JR.rput(this, :ID, " id: ")
        JR.rput(this, :GAME_ACTION_INPUT, " GameActionInput: ")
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
    PersistanceStrings.jstatic_instance()
  end
end


