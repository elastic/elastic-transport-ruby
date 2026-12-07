# Elastic Transport
[![Run tests](https://github.com/elastic/elastic-transport-ruby/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/elastic/elastic-transport-ruby/actions/workflows/tests.yml)

This gem provides a low-level Ruby client for connecting to an [Elastic](http://elastic.co) cluster. It powers the [Elasticsearch client](https://github.com/elasticsearch/elasticsearch-ruby/) and other Elastic projects.

In the simplest form, connect to Elasticsearch running on `http://localhost:9200` without any configuration:

```ruby
require 'elastic/transport'

client = Elastic::Transport::Client.new
response = client.perform_request('GET', '_cluster/health')
# => #<Elastic::Transport::Transport::Response:0x007fc5d506ce38 @status=200, @body={ ... } >
```

**Refer to [the official documentation on Elastic Transport](https://www.elastic.co/docs/reference/elasticsearch/clients/ruby/transport).**

**Refer to [Advanced Configuration](https://www.elastic.co/docs/reference/elasticsearch/clients/ruby/advanced-config) to read about more configuration options.**

## Compatibility

This gem is compatible with maintained Ruby versions. See [Ruby Maintenance Branches](https://www.ruby-lang.org/en/downloads/branches/). We don't provide support to versions which have reached their end of life.

## Known Issues

### JRuby 9.4 and json gem incompatibility [ruby-jruby-json]

If you see a message like:

```
ArgumentError: wrong number of arguments (given 2, expected 1)
        .../json-3.1.0-java/lib/json/common.rb:291:in `parse'
        .../multi_json-1.19.1/lib/multi_json/adapters/json_gem.rb:33:in `load'
        .../multi_json-1.19.1/lib/multi_json/adapter.rb:56:in `load'
        .../multi_json-1.19.1/lib/multi_json.rb:158:in `load'
        lib/elastic/transport/transport/serializer/multi_json.rb:41:in `load'
```

Then you’re facing the problem with compatibility of JRuby 9.4 with `multi_json` that is used via `elastic-transport` gem. `multi_json` is trying to pick the best serializer for requests and responses. The version of `multi_json` that is used by `elasticsearch-ruby` contains a bug that prevents using it on JRuby 9.4 with the default `json` gem.

Exact incompatibility is:

* JRuby 9.4
* `multi_json` is older than `1.21.2`
* `json` is 3.0.0+

To work around it, upgrade to JRuby 10, or add another JSON library supported by `multi_json`, such as `oj` or `gson`, to your Gemfile. `multi_json` will use it instead of `json`.

## Development and Community

See [CONTRIBUTING](./CONTRIBUTING.md).

## License

This software is licensed under the [Apache 2 license](./LICENSE).
