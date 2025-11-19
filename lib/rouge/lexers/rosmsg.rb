# -*- coding: utf-8 -*- #
# frozen_string_literal: true

module Rouge
  module Lexers
    class ROSMsg < RegexLexer
      title "ROSMsg"
      desc "ROS Interface format"

      tag 'rosmsg'
      filenames '*.msg', '*.srv', '*.action'

      separator = /^---\s*$\n/
      # identifier =        /[[:alpha:]_][[:alnum:]_]*/

      type_ident = /[[:alpha:]_][[:alnum:]_]*/
      field_ident = /[[:alpha:]_][[:alnum:]_]*/

      def self.keywords_type
        @keywords_type ||= Set.new %w(
          bool byte char

          int int8 int16 int32 int64  
          uint uint8 uint16 uint32 uint64  
          
          float float32 float64
         
          string wstring 
          
          time duration
        )
      end

      def self.decorators
        @decorators ||= Set.new %w(
          @optional
        )
      end
        
      state :root do
        rule %r/\n+/m, Text
        # rule %r/\s+/, Text::Whitespace
        rule %r(#(.*)?$\n?), Comment::Single

        # Maybe convert to state
        rule %r/#{separator}/, Operator
        
        rule %r/(#{type_ident}\s+#{field_ident})(\s*)$\n?/m do |m|
          type_match = m[0]
          field_match = m[1]
          # groups Name::Property, Text::Whitespace, Punctuation
          if self.class.keywords_type.include? type_match
            groups Keyword::Type, Text::Whitespace, Name::Property
          end
          # push :value
        end
      end
    end
  end
end
