# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

defmodule RemoteInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NEW_PLAYER_ID(), do: 0
  def jstatic_set_NEW_PLAYER_ID(value), do: JR.static_put(__MODULE__, :NEW_PLAYER_ID, value)
def jstatic_REMOTE_INFO(), do: JR.static_get(__MODULE__, :REMOTE_INFO, fn -> nil end)
  def jstatic_set_REMOTE_INFO(value), do: JR.static_put(__MODULE__, :REMOTE_INFO, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :REMOTE_INFO, fn -> jstatic_set_REMOTE_INFO(RemoteInfo.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), -1, -1, RemoteInfo.jstatic_NEW_PLAYER_ID())) end)
    end)
    nil
  end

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


  def jnew(p_username, p_actorSessionId, p_playerInputId, p_id) when (is_binary(p_username) or is_nil(p_username)) and is_integer(p_actorSessionId) and is_integer(p_playerInputId) and is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_username, p_actorSessionId, p_playerInputId, p_id)
    this
  end

  def jinit(this, p_username, p_actorSessionId, p_playerInputId, p_id) when (is_binary(p_username) or is_nil(p_username)) and is_integer(p_actorSessionId) and is_integer(p_playerInputId) and is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


