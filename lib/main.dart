import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendar App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _currentMonth = DateTime.now();
  List<Note> _notes = [];
  final TextEditingController _dateController = TextEditingController();

  final List<String> _monthNames = [
    'Январь', 'Февраль', 'Март', 'Апрель', 'Май', 'Июнь',
    'Июль', 'Август', 'Сентябрь', 'Октябрь', 'Ноябрь', 'Декабрь'
  ];

  String _formatDate(DateTime date) {
    return '${date.day} ${_monthNames[date.month - 1]} ${date.year} года';
  }

  String _getMonthYear(DateTime date) {
    return '${_monthNames[date.month - 1]} (${date.year})';
  }

  List<Color> _getNoteColorsForDate(DateTime date) {
    final dayNotes = _notes.where((note) =>
    note.date.day == date.day &&
        note.date.month == date.month &&
        note.date.year == date.year
    ).toList();

    return dayNotes.take(3).map((note) => note.color).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 40),
          child: Column(
            children: [
              Container(
                width: 362,
                height: 465,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF000000).withOpacity(0.07),
                      blurRadius: 4,
                      spreadRadius: 6,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Container(
                      width: 294,
                      height: 32,
                      padding: EdgeInsets.symmetric(horizontal: 46),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDate = DateTime.now();
                                _currentMonth = DateTime.now();
                              });
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              child: SvgPicture.asset(
                                'assets/icons/return.svg',
                                width: 32,
                                height: 32,
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          Container(
                            width: 150,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFF50ADFF),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.only(bottom: 4),
                              ),
                              onPressed: () => _showDatePickerDialog(),
                              child: Text(
                                'Найти дату',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: 329,
                      height: 35,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: SvgPicture.asset(
                              'assets/icons/left.svg',
                              width: 35,
                              height: 35,
                            ),
                            onPressed: () {
                              setState(() {
                                _currentMonth = DateTime(
                                  _currentMonth.year,
                                  _currentMonth.month - 1,
                                );
                              });
                            },
                          ),
                          Text(
                            _getMonthYear(_currentMonth),
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: SvgPicture.asset(
                              'assets/icons/right.svg',
                              width: 35,
                              height: 35,
                            ),
                            onPressed: () {
                              setState(() {
                                _currentMonth = DateTime(
                                  _currentMonth.year,
                                  _currentMonth.month + 1,
                                );
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: 329,
                      height: 37,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс']
                            .map((day) => Text(
                          day,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ))
                            .toList(),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: 328.5,
                        padding: EdgeInsets.symmetric(vertical: 5),
                        child: _buildCalendar(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: 362,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withOpacity(0.07),
                        blurRadius: 4,
                        spreadRadius: 6,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Заметки (${_formatDate(_selectedDate)})',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            IconButton(
                              icon: SvgPicture.asset(
                                'assets/icons/add.svg',
                                width: 21,
                                height: 21,
                              ),
                              onPressed: () => _showAddNoteDialog(),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: _buildNotesList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    final firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0);

    int firstWeekday = firstDayOfMonth.weekday;
    firstWeekday = firstWeekday == 7 ? 0 : firstWeekday - 1;

    final daysInMonth = lastDayOfMonth.day;
    final totalDays = 42;

    List<Widget> dayRows = [];
    List<DateTime> displayDays = [];

    final previousMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    final lastDayPreviousMonth = DateTime(previousMonth.year, previousMonth.month + 1, 0).day;

    for (int i = firstWeekday - 1; i >= 0; i--) {
      displayDays.add(DateTime(previousMonth.year, previousMonth.month, lastDayPreviousMonth - i));
    }

    for (int day = 1; day <= daysInMonth; day++) {
      displayDays.add(DateTime(_currentMonth.year, _currentMonth.month, day));
    }

    final nextMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    int nextMonthDaysNeeded = totalDays - displayDays.length;
    for (int day = 1; day <= nextMonthDaysNeeded; day++) {
      displayDays.add(DateTime(nextMonth.year, nextMonth.month, day));
    }

    for (int week = 0; week < 6; week++) {
      List<Widget> weekDays = [];
      for (int day = 0; day < 7; day++) {
        final index = week * 7 + day;
        if (index < displayDays.length) {
          final currentDate = displayDays[index];
          final isCurrentMonth = currentDate.month == _currentMonth.month;
          final isToday = currentDate.day == DateTime.now().day &&
              currentDate.month == DateTime.now().month &&
              currentDate.year == DateTime.now().year;
          final isSelected = currentDate.day == _selectedDate.day &&
              currentDate.month == _selectedDate.month &&
              currentDate.year == _selectedDate.year;

          weekDays.add(_buildDayContainer(
            currentDate.day,
            currentDate: currentDate,
            isCurrentMonth: isCurrentMonth,
            isToday: isToday,
            isSelected: isSelected,
          ));
        }
      }

      dayRows.add(Container(
        width: 328.5,
        height: 40,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: weekDays,
        ),
      ));

      if (week < 5) {
        dayRows.add(SizedBox(height: 12));
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: dayRows,
    );
  }

  Widget _buildDayContainer(int day, {
    required DateTime currentDate,
    required bool isCurrentMonth,
    bool isToday = false,
    bool isSelected = false,
  }) {
    Color backgroundColor;

    if (!isCurrentMonth) {
      backgroundColor = Color(0xFFF3F3F3).withOpacity(0.3);
    } else if (isSelected) {
      backgroundColor = Color(0xFFA1A1A1);
    } else if (isToday) {
      backgroundColor = Color(0xFFD4D4D4);
    } else {
      backgroundColor = Color(0xFFF3F3F3);
    }

    final noteColors = _getNoteColorsForDate(currentDate);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDate = currentDate;
        });
      },
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              day.toString(),
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 2),
            Container(
              height: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < noteColors.length; i++)
                    Container(
                      width: 4,
                      height: 4,
                      margin: EdgeInsets.symmetric(horizontal: 1),
                      decoration: BoxDecoration(
                        color: noteColors[i],
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesList() {
    final dayNotes = _notes.where((note) =>
    note.date.day == _selectedDate.day &&
        note.date.month == _selectedDate.month &&
        note.date.year == _selectedDate.year
    ).toList();

    if (dayNotes.isEmpty) {
      return Center(
        child: Text(
          'Нет заметок для этой даты',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 10),
      itemCount: dayNotes.length,
      itemBuilder: (context, index) {
        final note = dayNotes[index];
        return Container(
          width: 342,
          height: 56,
          margin: EdgeInsets.only(bottom: 22),
          padding: EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: note.color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  note.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 10),
              IconButton(
                icon: SvgPicture.asset(
                  'assets/icons/edit.svg',
                  width: 40,
                  height: 45,
                ),
                onPressed: () => _showEditNoteDialog(note),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDatePickerDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          width: 333,
          height: 249,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Введите нужную дату (ДД.ММ.ГГГГ)',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _dateController,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    hintText: 'ДД.ММ.ГГГГ',
                    hintStyle: TextStyle(fontSize: 16),
                  ),
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDialogButton('Отмена', () => Navigator.pop(context)),
                  SizedBox(width: 19),
                  _buildDialogButton('Выбрать', () {
                    try {
                      final parts = _dateController.text.split('.');
                      if (parts.length == 3) {
                        final day = int.parse(parts[0]);
                        final month = int.parse(parts[1]);
                        final year = int.parse(parts[2]);
                        setState(() {
                          _selectedDate = DateTime(year, month, day);
                          _currentMonth = DateTime(year, month);
                        });
                        Navigator.pop(context);
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Неверный формат даты')),
                      );
                    }
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddNoteDialog() {
    showDialog(
      context: context,
      builder: (context) => NoteDialog(
        isEditing: false,
        onSave: (title, color) {
          setState(() {
            _notes.add(Note(
              title: title,
              color: color,
              date: _selectedDate,
            ));
          });
        },
      ),
    );
  }

  void _showEditNoteDialog(Note note) {
    showDialog(
      context: context,
      builder: (context) => NoteDialog(
        isEditing: true,
        initialTitle: note.title,
        initialColor: note.color,
        onSave: (title, color) {
          setState(() {
            note.title = title;
            note.color = color;
          });
        },
        onDelete: () {
          setState(() {
            _notes.remove(note);
          });
        },
      ),
    );
  }

  Widget _buildDialogButton(String text, VoidCallback onPressed) {
    return Container(
      width: text == 'Отмена' ? 117 : 133,
      height: 41,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.only(bottom: 1),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}

class NoteDialog extends StatefulWidget {
  final bool isEditing;
  final String? initialTitle;
  final Color? initialColor;
  final Function(String, Color) onSave;
  final VoidCallback? onDelete;

  const NoteDialog({
    required this.isEditing,
    this.initialTitle,
    this.initialColor,
    required this.onSave,
    this.onDelete,
  });

  @override
  _NoteDialogState createState() => _NoteDialogState();
}

class _NoteDialogState extends State<NoteDialog> {
  final TextEditingController _titleController = TextEditingController();
  Color _selectedColor = Colors.red;

  final List<Color> _availableColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
  ];

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.initialTitle ?? '';
    _selectedColor = widget.initialColor ?? Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 333,
        constraints: BoxConstraints(
          maxHeight: widget.isEditing ? 421 : 378,
        ),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 25),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.isEditing ? 'Изменить заметку' : 'Добавить заметку',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Название заметки',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
              SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: _selectedColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: TextField(
                  controller: _titleController,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Введите название',
                    hintStyle: TextStyle(color: Colors.white70, fontSize: 18),
                    contentPadding: EdgeInsets.zero,
                  ),
                  maxLines: 2,
                  minLines: 1,
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Цвет заметки',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
              SizedBox(height: 12),
              Container(
                width: 269,
                height: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _availableColors
                      .map((color) => _buildColorCircle(color))
                      .toList(),
                ),
              ),
              SizedBox(height: 25),
              if (widget.isEditing) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDialogButton('Отмена', () => Navigator.pop(context)),
                    SizedBox(width: 19),
                    _buildDialogButton('Изменить', () {
                      if (_titleController.text.isNotEmpty) {
                        widget.onSave(_titleController.text, _selectedColor);
                        Navigator.pop(context);
                      }
                    }),
                  ],
                ),
                SizedBox(height: 15),
                _buildDeleteButton(),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDialogButton('Отмена', () => Navigator.pop(context)),
                    SizedBox(width: 19),
                    _buildDialogButton('Добавить', () {
                      if (_titleController.text.isNotEmpty) {
                        widget.onSave(_titleController.text, _selectedColor);
                        Navigator.pop(context);
                      }
                    }),
                  ],
                ),
              ],
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorCircle(Color color) {
    return GestureDetector(
      onTap: () => setState(() => _selectedColor = color),
      child: Container(
        width: 25,
        height: 25,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: _selectedColor == color
              ? Border.all(color: Colors.white, width: 2)
              : Border.all(color: Colors.grey, width: 1),
        ),
      ),
    );
  }

  Widget _buildDialogButton(String text, VoidCallback onPressed) {
    return Container(
      width: text == 'Отмена' ? 117 : 133,
      height: 41,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.only(bottom: 2),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            height: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton() {
    return Container(
      width: 133,
      height: 41,
      decoration: BoxDecoration(
        color: Color(0xFFB80000),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.only(bottom: 2),
        ),
        onPressed: () {
          widget.onDelete?.call();
          Navigator.pop(context);
        },
        child: Text(
          'Удалить',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w500,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}

class Note {
  String title;
  Color color;
  DateTime date;

  Note({
    required this.title,
    required this.color,
    required this.date,
  });
}