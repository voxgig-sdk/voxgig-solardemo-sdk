# VoxgigSolardemo SDK result

require_relative '../utility/struct/voxgig_struct'

class VoxgigSolardemoResult
  attr_accessor :ok, :status, :status_text, :headers, :body, :text, :err, :resdata, :resmatch,
                :paging, :streaming, :stream

  def initialize(resmap = {})
    resmap ||= {}
    @ok = VoxgigSolardemoStruct.getprop(resmap, "ok") == true
    s = VoxgigSolardemoStruct.getprop(resmap, "status")
    @status = s.is_a?(Numeric) ? s.to_i : -1
    st = VoxgigSolardemoStruct.getprop(resmap, "statusText")
    @status_text = st.is_a?(String) ? st : ""
    h = VoxgigSolardemoStruct.getprop(resmap, "headers")
    @headers = h.is_a?(Hash) ? h : {}
    @body = VoxgigSolardemoStruct.getprop(resmap, "body")
    # The body verbatim, where the transport read it as text.
    @text = VoxgigSolardemoStruct.getprop(resmap, "text")
    @err = VoxgigSolardemoStruct.getprop(resmap, "err")
    @resdata = VoxgigSolardemoStruct.getprop(resmap, "resdata")
    rm = VoxgigSolardemoStruct.getprop(resmap, "resmatch")
    @resmatch = rm.is_a?(Hash) ? rm : nil
  end
end
