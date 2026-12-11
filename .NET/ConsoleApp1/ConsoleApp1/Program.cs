using ConsoleApp1;

List<People> people = new List<People>();
People people1 = new People();
people1.Name = "Adam";
people1.Score = 52;
People people2 = new People();
people2.Name = "Adam";
people2.Score = 82;
People people3 = new People();
people3.Name = "John";
people3.Score = 82;
people.Add(people1);
people.Add(people2);
people.Add(people3);
Console.WriteLine(people1.Name + " - " + people1.Score);
Console.WriteLine(people2.Name + " - " + people2.Score);
Console.WriteLine(people3.Name + " - " + people3.Score);

var groupedPeople = people.GroupBy(p => p.Name);

Console.WriteLine("Where Adam");
var adamGroup = groupedPeople.First(group => group.Key == "Adam");
Console.WriteLine($"Name: {adamGroup.Key}, Scores: {string.Join(", ", adamGroup.Select(p => p.Score))}");

Console.WriteLine("In order");
var output = groupedPeople.Select(group =>
    $"Name: {group.Key}, Scores: {string.Join(", ", group.Select(p => p.Score))}");

Console.WriteLine(string.Join(Environment.NewLine, output));
Console.WriteLine("Reversed");

var outputR = groupedPeople.Select(group =>
    $"Name: {group.Key}, Scores: {string.Join(", ", group.Select(p => p.Score))}").Reverse();
Console.WriteLine(string.Join(Environment.NewLine, outputR));