#import "/typst/template.typ": problem-set
#show: problem-set.with(title: "Problem Set: Strings & Arrays (Batman) — Week 1, Day 1")


= Problem 1: Batman
== Description
Write a function `prob01()` that prints the string `"I am vengeance. I am the night. I am Batman!"`.

== Function Signature
```python
def prob01():
    pass
```

#strong[Example 1:]

```
Input:  prob01()
Output: I am vengeance. I am the night. I am Batman!
```


= Problem 2: Mad Libs
== Description
Write a function `prob02()` that accepts one parameter, a string `verb`. The function should print the sentence: `"I have one power. I never <verb>. - Batman"`.

== Function Signature
```python
def prob02(verb):
    pass
```

#strong[Example 1:]

```
Input:  prob02("give up")
Output: I have one power. I never give up. - Batman
```

#strong[Example 2:]

```
Input:  prob02("nap")
Output: I have one power. I never nap. - Batman
```


= Problem 3: Trilogy
== Description
Write a function `prob03()` that accepts an integer `year` and prints the title of the Batman prob03 movie released that year as outlined below.

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Year], [Movie Title],),
    table.hline(),
    [2005], [`"Batman Begins"`],
    [2008], [`"The Dark Knight"`],
    [2012], [`"The Dark Knight Rises"`],
  )]
  , kind: table
  )

If the given year does not match one of the years above, print `"Christopher Nolan did not release a Batman movie in <year>."`.

== Function Signature
```python
def prob03(year):
    pass
```

#strong[Example 1:]

```
Input:  prob03(2008)
Output: The Dark Knight
```

#strong[Example 2:]

```
Input:  prob03(1998)
Output: Christopher Nolan did not release a Batman movie in 1998.
```


= Problem 4: Last
== Description
Implement a function `prob04()` that accepts a list of items `items` and returns the last item in the list. If the list is empty, return `None`.

== Function Signature
```python
def prob04(items):
    pass
```

#strong[Example 1:]

```
Input:  items = ["spider man", "prob01", "superman", "iron man", "wonder woman", "black adam"]
Output: "black adam"
```

#strong[Example 2:]

```
Input:  items = []
Output: None
```


= Problem 5: Concatenate
== Description
Write a function `prob05()` that takes in a list of strings `words` and returns a string `concatenated` that concatenates all elements in `words`.

== Function Signature
```python
def prob05(words):
    pass
```

#strong[Example 1:]

```
Input:  words = ["vengeance", "darkness", "prob01"]
Output: "vengeancedarknessbatman"
```

#strong[Example 2:]

```
Input:  words = []
Output: ""
```


= Problem 6: Squared
== Description
Write a function `prob06()` that accepts a list of integers `numbers` as a parameter and squares each item in the list. Return the prob06 list.

== Function Signature
```python
def prob06(numbers):
    pass
```

#strong[Example 1:]

```
Input:  numbers = [1, 2, 3]
Output: [1, 4, 9]
```


= Problem 7: NaNaNa Batman!
== Description
Write a function `prob07()` that accepts an integer `x` and prints the string `"nanana prob01!"` where `"na"` is repeated `x` times. Do not use the `*` operator.

== Function Signature
```python
def prob07(x):
    pass
```

#strong[Example 1:]

```
Input:  prob07(6)
Output: nananananana prob01!
```

#strong[Example 2:]

```
Input:  prob07(0)
Output: prob01!
```


= Problem 8: Find the Villain
== Description
Write a function `prob08()` that accepts a list `crowd` and a value `villain` as parameters and returns a list of all indices where the villain is found hiding in the crowd.

== Function Signature
```python
def prob08(crowd, villain):
    pass
```

#strong[Example 1:]

```
Input:  crowd = ['Batman', 'The Joker', 'Alfred Pennyworth', 'Robin', 'The Joker', 'Catwoman', 'The Joker'], villain = 'The Joker'
Output: [1, 4, 6]
```


= Problem 9: Odd
== Description
Write a function `prob09()` that takes in a list of integers `nums` and returns a new list containing all the odd numbers in `nums`.

== Function Signature
```python
def prob09(nums):
    pass
```

#strong[Example 1:]

```
Input:  nums = [1, 2, 3, 4]
Output: [1, 3]
```

#strong[Example 2:]

```
Input:  nums = [2, 4, 6, 8]
Output: []
```


= Problem 10: Up and Down
== Description
Write a function `prob10()` that accepts a list of integers `lst` as a parameter. The function should return the number of odd numbers minus the number of even numbers in the list.

== Function Signature
```python
def prob10(lst):
    pass
```

#strong[Example 1:]

```
Input:  lst = [1, 2, 3]
Output: 1
```

#strong[Example 2:]

```
Input:  lst = [1, 3, 5]
Output: 3
```

#strong[Example 3:]

```
Input:  lst = [2, 4, 10, 2]
Output: -4
```


= Problem 11: Running Sum
== Description
Write a function `prob11()` that accepts a list of integers `superhero_stats` representing the number of crimes Batman has stopped each month in Gotham City. The function should modify the list to return the running sum such that `superhero_stats[i] = sum(superhero_stats[0]...superhero_stats[i])`. You must modify the list in place; you may not create any new lists as part of your solution.

== Function Signature
```python
def prob11(superhero_stats):
    pass
```

#strong[Example 1:]

```
Input:  superhero_stats = [1, 2, 3, 4]
Output: [1, 3, 6, 10]
```

#strong[Example 2:]

```
Input:  superhero_stats = [1, 1, 1, 1, 1]
Output: [1, 2, 3, 4, 5]
```

#strong[Example 3:]

```
Input:  superhero_stats = [3, 1, 2, 10, 1]
Output: [3, 4, 6, 16, 17]
```


= Problem 12: Shuffle
== Description
Write a function `prob12()` that accepts a list `cards` of `2n` elements in the form `[x1,x2,...,xn,y1,y2,...,yn]`. Return the list in the form `[x1,y1,x2,y2,...,xn,yn]`.

== Function Signature
```python
def prob12(cards):
    pass
```

#strong[Example 1:]

```
Input:  cards = ['Joker', 'Queen', 2, 3, 'Ace', 7]
Output: ['Joker', 3, 'Queen', 'Ace', 2, 7]
```

#strong[Example 2:]

```
Input:  cards = [9, 2, 3, 'Joker', 'Joker', 3, 2, 9]
Output: [9, 'Joker', 2, 3, 3, 2, 'Joker', 9]
```

#strong[Example 3:]

```
Input:  cards = [10, 10, 2, 2]
Output: [10, 2, 10, 2]
```

