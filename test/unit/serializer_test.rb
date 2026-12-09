# Licensed to Elasticsearch B.V. under one or more contributor
# license agreements. See the NOTICE file distributed with
# this work for additional information regarding copyright
# ownership. Elasticsearch B.V. licenses this file to you under
# the Apache License, Version 2.0 (the "License"); you may
# not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

require 'test_helper'

class Elastic::Transport::Transport::SerializerTest < Minitest::Test

  context "Serializer" do

    should "use JSON by default" do
      ::JSON.expects(:parse).with('{}')
      ::JSON.expects(:generate).with({})

      Elastic::Transport::Transport::Serializer::JSON.new.load('{}')
      Elastic::Transport::Transport::Serializer::JSON.new.dump({})
    end

    should "pass options to JSON.parse" do
      result = Elastic::Transport::Transport::Serializer::JSON.new.load('{"foo":"bar"}', symbolize_names: true)
      assert_equal({ foo: 'bar' }, result)
    end

    should "use JSON.pretty_generate when pretty option is true without mutating options" do
      options = { pretty: true }.freeze
      result = Elastic::Transport::Transport::Serializer::JSON.new.dump({ foo: 'bar' }, options)
      assert_equal("{\n  \"foo\": \"bar\"\n}", result)
    end

    should "pass extra options with pretty: true to JSON.pretty_generate" do
      options = { pretty: true, indent: '    ' }.freeze
      result = Elastic::Transport::Transport::Serializer::JSON.new.dump({ foo: 'bar' }, options)
      assert_equal("{\n    \"foo\": \"bar\"\n}", result)
    end

    should "use JSON.generate when pretty option is explicitly false" do
      options = { pretty: false }.freeze
      result = Elastic::Transport::Transport::Serializer::JSON.new.dump({ foo: 'bar' }, options)
      assert_equal('{"foo":"bar"}', result)
    end

  end

end
