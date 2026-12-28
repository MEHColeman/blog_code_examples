# Steps of features/examples.feature.

Then("these files exist:") do |table|
  missing = table.raw.flatten.reject { |path| File.file?(path) }
  raise "a post links to a file that is gone:\n#{missing.join("\n")}" unless missing.empty?
end
