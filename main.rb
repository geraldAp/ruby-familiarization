
# Using puts to print with new more or less like 
puts "hello Gerald" 

p "Hi Gerald"

# # Using print to avoid new line
print "Greetings Gerald"
print "I am gonna stick on you"
puts ""  # Just to add a new line after print statements

# # variables and data types nb: unlike other languages you can simply type the var name and thats it 
name = "Gerald" #string
age = 25  #number
cond = true #bool


p "My name is #{name} I am #{age} years old."

# Getting info from the user by terminal 


print "Enter your name: "

name = gets.chomp 

print "Enter your age: "

age = gets.chomp.to_i # converting string to integer

p "Hello #{name} you are #{age} years old" #String interpolation #shows the qoutes "" 

#  STRINGS 

str1 = "Hello honestly just remembering ruby on rails again tbh"
str2 = "I really love programming and ruby feels so natural"

puts str1 
puts str2 

# Multiline Strings 

str3 = "This is 
a multiline 
string example waiiiiiii"

puts str3 

# String Methods 
str5 = "My base string"

puts str5.size #the string size 
puts str5.length #the string length 
puts str5.upcase #the string to uppercase 
puts str5.downcase #the string to lowercase 
puts str5.reverse #string reversal 
puts str5.upcase.reverse #chaining string methods
puts str5.include? "base" #finding a boolean 

# # string concatination 

puts "#{str5}" " and another base string"
puts str5 + " another way of doing this"
puts "Hello".concat(" How are you...")

Modifying strings and having constant vars 
str6 = "Constant"

# modifing and appending 
str6 = str6 << " Plus addition"

puts str6

# making a string a constant 

str7 = "My constant value"
str7.freeze  # by doing this we get a constant value 

# # comparison 
puts "hi" == "Hello"

# # picking and copying some parts of a string 
puts str6[0] # h 
puts str6[0, 4] # hello printing part of the string
puts str6[0..8] # hello str printing a range 
puts str6[-1]



# # Operators 
puts 1+1 
puts 2-1
puts 3*2
puts 4/2 
puts 6%4 
puts 2**3 #Exponential 

# # comparison 

puts (2 == 2) 
puts (3 != 2) 
puts (2 > 4)
puts (4 >= 3)
puts (2<4) 

# ternary operator 

baseVaule = 7 
outputFromCondition = baseVaule < 10 ? "Gerald is cool " : "Gerald is awesome"

# puts outputFromCondition



# # ARRAYS 

arr1 = [1,2,3,4,5] # could be instantiated as arr1 = []
arr2 = Array.new() # another way of creating an array

# # array methods 
puts arr1.size
puts arr2.size 
puts arr1.length

puts arr1.at(2)
# puts arr1.fetch(7) # this will throw an error since index 7 does not exist
puts arr1.fetch(2) # this will work fine

# # accessing first and last elements of the array
puts arr1.first
puts arr1.last
puts arr1.take(3) # take first 3 elements
arr1.push(6) # add element to the end
print arr1
puts
arr1.unshift(0) # add element to the beginning
print arr1
puts
arr1.pop # remove last element
print  arr1
# puts
arr1.shift # remove first element
arr1.insert(3, 3.5) # insert element at index 3)
puts
print arr1.drop(3) # drop first 3 elements
puts
arr = [1,2,2,3,4,4,5,5,5]
print arr.uniq # remove duplicates
print arr.delete(2) # delete all occurrences of 2


# HASHES 
# store information in key value pairs (objects in js or dicts in python)
hash1 = {"namee"=> "Gerald", "age"=> 25, "city"=> "Nairobi", "hobbies"=> ["coding", "gaming", "traveling"]} # can also be instantiated as hash1 = {}
# # another way of creating a hash
has2 = {name: "Gerald", age: 25, city: "Nairobi", hobbies: ["coding", "gaming", "traveling"]} # like this we can use symbols as keys more like the js way of doing but for this accessing we use hash2[:name] instead of hash2["name"] 

# # hash methods 
puts hash1.size 
puts has2.length

puts hash1["namee"]
puts has2[:name]

puts hash1.keys # get all keys
puts has2.values # get all values

hash1["country"] = "Kenya" # add new key value pair
has2[:country] = "Kenya" # add new key value pair

print hash1
puts 
print has2

puts 

hash1.delete("age") # delete a key value pair
has2.delete(:age) # delete a key value pair

puts hash1
puts has2

# # Using a loop to get the values of the hash 

hash1.each do |key , value| 
puts "This is the key #{key} with value #{value}"
end    


# CONDITIONALS 

# If 

puts "Enter your age:"
age = gets.chomp.to_i

if age < 18 
    puts "You are a child (minor)"
elsif age >= 18 && age < 65 
    puts "You are an adult" 
else 
    puts "Enter a valid age"
end        

# SWITCH CASE 
print "Enter the day of the week :) --->"
day =  gets.chomp.capitalize

# # notice the difference between js and ruby switch case syntax so instead of switch we use case and instead of break we just end the when block. 
case day 
when "Monday"
    puts "It's Monday, the start of the week!"
when "Wednesday"
    puts "It's Wednesday, we're halfway through!"
when "Friday"
    puts "It's Friday, the weekend is near!"
elseif 
    puts "It's just another day."
end    


# LOOPS 
# For loop

# # loop through a range 
for i in 1..5
    puts "This is iteration number #{i}"
end

# # or 
loopArray = [10,20,30,40,50]

for item in loopArray 
    puts "The item is #{item}"
end    


# # While loop
count = 6 

while count > -1 
    puts "The count is #{count}"
    count -= 2  # decrement by 2 or we will have an infinite loop
end    

#  DO while loop

loop do 
    puts "Enter a number greater than 10 to exit the loop:"
    number = gets.chomp.to_i
    if number > 10
        puts "You entered #{number}, exiting the loop."
        break  # this is what breaks the loop 
    end  
end

# until & unless 

# Until a condition is met the loop continues 
i = 1 
until i > 5 
    puts "The value of i is #{i}"
    i += 1 
end     

# Unless is like if not. so unless the condition is true the block runs the else nb: unliss is not commonly used and nb: its a conditional statement not a loop
x = 3 
unless x > 5 
    puts "x is not greater than 5"
else 
    puts "x is greater than 5"
end


#  Break and next. using next to skip an iteration in a loop , uisng break to exit a loop early

x = 1 
while x <= 10
  if x == 5
    break 
  end 
  puts x
  x += 1
end 


for i in 1..10 
  if i % 2 != 0 # if i is odd
  next  # skip the rest of the code and go to the next iteration
  end
  puts i
end   

# what would happen here if x is equal to 5 we will basically do not put value 5 but redo says if x is equal to 5 runthe block. at this point we do not check the condition. so this will result to 5 being printed.
x = 1 
while x < 5 
  puts x 
  x += 1
  redo if x==5 
end   

# retry 
#  What basically happens here is that we have a retry logicx to ensure we get the desire
attempts = 0

begin
  attempts += 1
  puts "Trying something risky... (Attempt #{attempts})"
  # Simulating a failure
  raise "Failed!" if attempts < 3
  puts "Success on attempt #{attempts} 🎉"
rescue => e
  puts "Error: #{e.message}"
  retry if attempts < 3
end


# METHODS / FUNCTIONS
#  A method or function is a reusable block of code with a set of instructs to perform a specific task. It can take in parameters and return a value or not return anything at all.

def hello(name)
    puts "Hi #{name}!"
end    

hello("User")

def validate_name(name)
    if name.length < 3 
        puts "Name must be at least 3 characters long."
    return false    
    else 
     return true
    end    
end

def validate_age(age)
    if age < 1 || age > 150
        puts "Age must be between 1 and 150."
    return false    
    else 
       return true
    end    
end

def get_user_name 
    loop do 
       puts "Enter your name:"
       name = gets.chomp
       if validate_name(name)
          return name
       end 
    end
end


def get_user_age
    loop do
       puts "Enter your age:"
       age = gets.chomp.to_i
       if validate_age(age)
          return age
       end     
    end
end 

name = get_user_name()
age = get_user_age()

puts "#{name} is of age #{age}"

# CLASSES AND OBJECTS / OOP

class Car 
    @name
    @model 
    @topSpeed
    # more or less like a constructure in other languages but in ruby we use the initialize method to set up our instance variables when we create a new object of the class
    def initialize(name, model, topSpeed)
        @name = name
        @model = model
        @topSpeed = topSpeed    
    end


    def getName()
        puts "This is a Car class with name #{@name}"
    end

    def setName(name)
        @name = name 
    end     
end     

car1 = Car.new("Toyota", "Camry", 120)
car1.getName()