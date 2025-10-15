# import Transaction hex
require 'dotenv/load'
require 'json'

TX_HEX = ENV['TX_HEX']&.strip

def hex_to_bytes(h); [h].pack("H*"); end
def u8(data, i); data.getbyte(i); end
def u32_le_hex(data, i); data[i,4].unpack1("H*"); end
def u64_le_hex(data, i); data[i,8].unpack1("H*"); end

def read_varint(data, i)
  v = data.getbyte(i)
  case v
  when 0...0xfd
    [v, i+1]
  when 0xfd
    [data[i+1,2].unpack1("v"), i+3]
  when 0xfe
    [data[i+1,4].unpack1("V"), i+5]
  else
    [data[i+1,8].unpack1("Q<"), i+9]
  end
end

def to_hex(bs); bs&.unpack1("H*") || ""; end
def rev_hex(bs); to_hex(bs.reverse); end

data = hex_to_bytes(TX_HEX)
i = 0

version_hex = to_hex(data[i,4]); i += 4
marker_hex  = to_hex(data[i,1]); i += 1
flag_hex    = to_hex(data[i,1]); i += 1

in_count, i = read_varint(data, i)
inputs = []
in_count.times do
  txid_raw = data[i,32]; i += 32
  txid_hex = rev_hex(txid_raw)
  vout_hex = to_hex(data[i,4]); i += 4
  script_len, i = read_varint(data, i)
  script_sig = to_hex(data[i, script_len]); i += script_len
  seq_hex = to_hex(data[i,4]); i += 4
  inputs << {
    "txid" => txid_hex,
    "vout" => vout_hex,
    "scriptsigsize" => "%02x" % script_len,
    "scriptsig" => script_sig,
    "sequence" => seq_hex
  }
end

out_count, i = read_varint(data, i)
outputs = []
out_count.times do
  amt_hex = to_hex(data[i,8]); i += 8
  script_len, i = read_varint(data, i)
  script_pub = to_hex(data[i, script_len]); i += script_len
  outputs << {
    "amount" => amt_hex,
    "scriptpubkeysize" => "%02x" % script_len,
    "scriptpubkey" => script_pub
  }
end

witnesses = []
in_count.times do
  wcount, i = read_varint(data, i)
  wobj = { "stackitems" => "%02x" % wcount }
  wcount.times do |j|
    item_len, i = read_varint(data, i)
    item_hex = to_hex(data[i, item_len]); i += item_len
    wobj[j.to_s] = { "size" => "%02x" % item_len, "item" => item_hex }
  end
  witnesses << wobj
end

locktime_hex = to_hex(data[i,4]); i += 4

decoded = {
  "version" => version_hex,
  "marker" => marker_hex,
  "flag" => flag_hex,
  "inputcount" => "%02x" % in_count,
  "inputs" => inputs,
  "outputcount" => "%02x" % out_count,
  "outputs" => outputs,
  "witness" => witnesses,
  "locktime" => locktime_hex
}

puts JSON.pretty_generate(decoded)
