# frozen_string_literal: true

# Week 1: self, super, method visibility, variables.

puts "== self in different contexts =="

class SelfSample
  puts "class body self: #{self}"

  def initialize(name)
    @name = name
  end

  def instance_method_self
    puts "instance method self: #{self}"
    puts "instance method self.class: #{self.class}"
  end

  def self.class_method_self
    puts "class method self: #{self}"
  end
end

sample = SelfSample.new("ruby")     
sample.instance_method_self 
SelfSample.class_method_self

puts
puts "== super vs super() =="

class Parent
  def greet(name = "anonymous")
    "Hello, #{name}"
  end
end

class ChildWithImplicitSuper < Parent
  def greet(name)
    super
  end
end

class ChildWithExplicitSuper < Parent
  def greet(_name)
    super()
  end
end

puts ChildWithImplicitSuper.new.greet("Ruby")
puts ChildWithExplicitSuper.new.greet("Ruby")

puts
puts "== private method call =="

class VisibilitySample
  def call_private
    secret
  end

  def call_private_with_self_receiver
    self.secret
  end

  def call_private_with_other_receiver(other)
    other.secret
  end

  private

  def secret
    "secret"
  end
end

visibility_sample = VisibilitySample.new
other_visibility_sample = VisibilitySample.new

puts visibility_sample.call_private
puts visibility_sample.call_private_with_self_receiver

begin
  puts visibility_sample.call_private_with_other_receiver(other_visibility_sample)
rescue NoMethodError => e
  puts "#{e.class}: #{e.message.lines.first.chomp}"
end

puts
puts "== class variable vs class instance variable =="

class CounterBase
  @@class_variable_count = 0
  @class_instance_count = 0

  def self.increment
    @@class_variable_count += 1
    @class_instance_count ||= 0
    @class_instance_count += 1
  end

  def self.counts
    {
      class_variable: @@class_variable_count,
      class_instance_variable: @class_instance_count
    }
  end
end

class CounterChild < CounterBase
end

CounterBase.increment
CounterChild.increment

p CounterBase.counts
p CounterChild.counts
