class MyDuration 
{
  int? hours;
  int? minutes;
  int? seconds;
  int _milliseconds = 0;

  MyDuration(this.hours , this.minutes , this.seconds , this._milliseconds);

  static MyDuration fromHours(int newHours){
    int milliseconds = newHours * 60 * 60 * 1000;
    return MyDuration(newHours, 0, 0, milliseconds);
  }

  static MyDuration fromMinutes(int newMinutes){
    int milliseconds = newMinutes * 60 * 1000;
    return MyDuration(0, newMinutes, 0 , milliseconds);
  }

  static MyDuration fromSeconds(int newSeconds){
    int milliseconds = newSeconds * 1000;
    return MyDuration(0 , 0 , newSeconds , milliseconds);
  }

  @override
  bool operator > (MyDuration operator_duration) 
  {
      return this._milliseconds! > operator_duration._milliseconds!;
  }

  @override
  MyDuration operator +(MyDuration operator_duration) 
  {
    int newHours = this.hours! + operator_duration.hours!;
    int newMinutes = this.minutes! + operator_duration.minutes!;
    int newSeconds = this.seconds! + operator_duration.seconds!;
    int newMillisecond = (newHours * 60 * 60 * 1000) + (newMinutes * 60 * 1000) + (newSeconds * 1000);
    return MyDuration(newHours, newMinutes, newSeconds, newMillisecond);
  }

  @override
  MyDuration operator -(MyDuration operator_duration) 
  {
    if(this > operator_duration)
    {
      int newHours = this.hours! - operator_duration.hours!;
      int newMinutes = this.minutes! - operator_duration.minutes!;
      int newSeconds = this.seconds! - operator_duration.seconds!;
      int newMillisecond = (newHours * 60 * 60 * 1000) - (newMinutes * 60 * 1000) - (newSeconds * 1000);
      return MyDuration(newHours, newMinutes, newSeconds, newMillisecond);
    }
    else
    {
      throw Exception("Not Possible");
    }
  }
  // Display the duration in a readable format
  @override
  String toString() 
  {
    int seconds = (_milliseconds / 1000).round();
    int minutes = (seconds / 60).floor();
    seconds = seconds % 60;
    int hours = (minutes / 60).floor();
    minutes = minutes % 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }
}

void main() 
{
  MyDuration duration1 = MyDuration.fromHours(3); // 3 hours
  MyDuration duration2 = MyDuration.fromMinutes(45); // 45 minutes
  print(duration1 + duration2); // 3 hours, 45 minutes, 0 seconds
  print(duration1>duration2); //true

  try {
    print(duration2 - duration1); // This will throw an exception
  } catch (e) {
    print(e); 
  }
}