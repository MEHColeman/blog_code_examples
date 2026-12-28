Feature: the examples that posts link to

  Scenario: every linked file is still at its path
    Then these files exist:
      | pry_example/pry_example.rb                             |
      | ruby_2_7_notes/pattern_matching.rb                     |
      | ruby_2_7_notes/variable_pattern_matching.rb            |
      | ruby_2_7_notes/keyword_arguments_2_6.rb                |
      | ruby_2_7_notes/keyword_arguments_2_7.rb                |
      | ruby_concurrency/fork_example.rb                       |
      | ruby_concurrency/simple_counter_example.rb             |
      | ruby_concurrency/struct_counter_example.rb             |
      | ruby_concurrency/benchmarks.rb                         |
      | ruby_concurrency/unsafe_counter_example.rb             |
      | ruby_concurrency/safer_counter_example.rb              |
      | ruby_concurrency/io_simulation_counter_example.rb      |
