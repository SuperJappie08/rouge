# -*- coding: utf-8 -*- #

describe Rouge::Lexers::ROSMsg do
  let(:subject) { Rouge::Lexers::ROSMsg.new }

  describe 'guessing' do
    include Support::Guessing

    it 'guesses by filename' do
      assert_guess :filename => 'foo.msg'
      assert_guess :filename => 'foo.srv'
      assert_guess :filename => 'foo.action'
      deny_guess   :filename => 'foo.idl'
    end
  end
end
