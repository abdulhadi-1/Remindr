import 'package:flutter/material.dart';
import 'package:remindr/model/alarm_setup.dart';

class SetAlarmScreen extends StatefulWidget {
  const SetAlarmScreen({super.key});

  @override
  State<SetAlarmScreen> createState() => _SetAlarmScreenState();
}

class _SetAlarmScreenState extends State<SetAlarmScreen> {
  late FixedExtentScrollController hourController;
  late FixedExtentScrollController minController;
  late FixedExtentScrollController ampmController;

  int hourSelected = 0;
  int minSelected = 0;
  int ampmSelected = 0; // 0 = AM | 1 = PM

  @override
  void initState() {
    super.initState();
    hourController = FixedExtentScrollController(initialItem: hourSelected);
    minController = FixedExtentScrollController(initialItem: minSelected);
    ampmController = FixedExtentScrollController(initialItem: ampmSelected);
  }

  @override
  void dispose() {
    super.dispose();
    hourController.dispose();
    minController.dispose();
    ampmController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //final alarm = AlarmSetup(id: DateTime.now().microsecondsSinceEpoch, dateTime: dateTime, lable: lable, assetAudioPath: assetAudioPath, loopAudio: loopAudio, vibrate: vibrate, rintTonePath: rintTonePath, isActive: isActive)

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 57, 62, 70),
      appBar: AppBar(
        title: Text(
          'Set Alarm',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primaryContainer,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_sharp,
            color: Theme.of(context).colorScheme.primaryFixedDim,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 300,
                  width: 100,
                  child: ListWheelScrollView(
                    controller: hourController,
                    onSelectedItemChanged: (value) {
                      setState(() {
                        hourSelected = value;
                      });
                    },
                    diameterRatio: 1.5,
                    physics: FixedExtentScrollPhysics(),
                    itemExtent: 75,
                    children: List.generate(
                      12,
                      (index) => Container(
                        alignment: Alignment.center,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            fontSize: 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 300,
                  width: 100,
                  child: ListWheelScrollView(
                    controller: minController,
                    onSelectedItemChanged: (value) {
                      setState(() {
                        minSelected = value;
                      });
                    },
                    diameterRatio: 1.5,
                    physics: const FixedExtentScrollPhysics(),
                    itemExtent: 75,
                    children: List.generate(
                      60,
                      (index) => Container(
                        alignment: Alignment.center,
                        child: Text(
                          index < 10 ? '0$index' : '$index',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            fontSize: 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 300,
                  width: 100,
                  child: ListWheelScrollView(
                    controller: ampmController,
                    onSelectedItemChanged: (value) {
                      setState(() {
                        ampmSelected = value;
                      });
                    },
                    diameterRatio: 1.5,
                    physics: const FixedExtentScrollPhysics(),
                    itemExtent: 75,
                    children: [
                      Center(
                        child: Text(
                          'AM',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            fontSize: 40,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          'PM',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            fontSize: 40,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Text('Dates here'),
          const SizedBox(height: 300),

          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.surfaceDim,
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                    color: Theme.of(context).colorScheme.primary,
                    iconSize: 50,
                  ),
                ),

                const SizedBox(width: 220),
                IconButton(
                  onPressed: () {
                    /*alarm;*/
                  },
                  icon: Icon(Icons.check),
                  color: Theme.of(context).colorScheme.surface,
                  iconSize: 50,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
