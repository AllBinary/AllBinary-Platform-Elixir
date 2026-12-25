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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

defmodule AuthorizeNetSimData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_X_FP_HASH(), do: "x_fp_hash"
  def jstatic_set_X_FP_HASH(value), do: JR.static_put(__MODULE__, :X_FP_HASH, value)
def jstatic_X_FP_SEQUENCE(), do: "x_fp_sequence"
  def jstatic_set_X_FP_SEQUENCE(value), do: JR.static_put(__MODULE__, :X_FP_SEQUENCE, value)
def jstatic_X_FP_TIMESTAMP(), do: "x_fp_timestamp"
  def jstatic_set_X_FP_TIMESTAMP(value), do: JR.static_put(__MODULE__, :X_FP_TIMESTAMP, value)
def jstatic_X_SHOW_FORM(), do: "x_show_form"
  def jstatic_set_X_SHOW_FORM(value), do: JR.static_put(__MODULE__, :X_SHOW_FORM, value)
def jstatic_X_HEADER_HTML_PAYMENT_FORM(), do: "x_header_html_payment_form"
  def jstatic_set_X_HEADER_HTML_PAYMENT_FORM(value), do: JR.static_put(__MODULE__, :X_HEADER_HTML_PAYMENT_FORM, value)
def jstatic_X_FOOTER_HTML_PAYMENT_FORM(), do: "x_footer_html_payment_form"
  def jstatic_set_X_FOOTER_HTML_PAYMENT_FORM(value), do: JR.static_put(__MODULE__, :X_FOOTER_HTML_PAYMENT_FORM, value)
def jstatic_X_HEADER_HTML_RECEIPT(), do: "x_header_html_receipt"
  def jstatic_set_X_HEADER_HTML_RECEIPT(value), do: JR.static_put(__MODULE__, :X_HEADER_HTML_RECEIPT, value)
def jstatic_X_FOOTER_HTML_RECEIPT(), do: "x_footer_html_receipt"
  def jstatic_set_X_FOOTER_HTML_RECEIPT(value), do: JR.static_put(__MODULE__, :X_FOOTER_HTML_RECEIPT, value)
def jstatic_X_RECEIPT_LINK_TEXT(), do: "x_receipt_link_text"
  def jstatic_set_X_RECEIPT_LINK_TEXT(value), do: JR.static_put(__MODULE__, :X_RECEIPT_LINK_TEXT, value)
def jstatic_X_RECEIPT_LINK_URL(), do: "x_receipt_link_url"
  def jstatic_set_X_RECEIPT_LINK_URL(value), do: JR.static_put(__MODULE__, :X_RECEIPT_LINK_URL, value)
def jstatic_X_LOGO_URL(), do: "x_logo_url"
  def jstatic_set_X_LOGO_URL(value), do: JR.static_put(__MODULE__, :X_LOGO_URL, value)
def jstatic_X_BACKGROUND_URL(), do: "x_background_url"
  def jstatic_set_X_BACKGROUND_URL(value), do: JR.static_put(__MODULE__, :X_BACKGROUND_URL, value)
def jstatic_X_COLOR_BACKGROUND(), do: "x_color_background"
  def jstatic_set_X_COLOR_BACKGROUND(value), do: JR.static_put(__MODULE__, :X_COLOR_BACKGROUND, value)
def jstatic_X_COLOR_LINK(), do: "x_color_link"
  def jstatic_set_X_COLOR_LINK(value), do: JR.static_put(__MODULE__, :X_COLOR_LINK, value)
def jstatic_X_COLOR_TEXT(), do: "x_color_text"
  def jstatic_set_X_COLOR_TEXT(value), do: JR.static_put(__MODULE__, :X_COLOR_TEXT, value)
def jstatic_X_RELAY_URL(), do: "x_relay_url"
  def jstatic_set_X_RELAY_URL(value), do: JR.static_put(__MODULE__, :X_RELAY_URL, value)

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
        nil
    end)
  end
end


