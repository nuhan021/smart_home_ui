import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/utils/constants.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';

class CustomCart extends StatefulWidget {
  const CustomCart({
    required this.index,
    required this.pinKey,
    required this.pinValue,
    this.title = "Switch",
    this.subtitle = "Just a switch",
    super.key,
  });

  final int index;
  final String pinKey;
  final bool pinValue;
  final String? title;
  final String? subtitle;
  @override
  State<CustomCart> createState() => _CustomCartState();
}

class _CustomCartState extends State<CustomCart>{
  final TextEditingController _subtitleController = TextEditingController();

  final applianceMap = Constants.applianceMap;

  late String dropdownValue;
  late SharedPreferences prefs;
  String? access;
  String? refresh;
  late List<DropdownMenuEntry<String>> menuEntries;

  String? getIconByName(String name) {
    final item = applianceMap.firstWhere(
          (element) => element['name'] == name,
      orElse: () => {}, // fallback if not found
    );
    return item['icon'];
  }

  @override
  void dispose() {
    // _controller.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  void openEditPanel() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder:
          (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.8, // 90% of screen height
        minChildSize: 0.5,
        maxChildSize: 1.0, // Full screen when keyboard appears
        builder: (context, scrollController) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              top: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    'Select Appliance',
                    style: GoogleFonts.ubuntu(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Appliance name',
                  style: GoogleFonts.ubuntu(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: DropdownMenu<String>(
                        initialSelection: dropdownValue,
                        width: double.infinity,
                        menuHeight: MediaQuery.of(context).size.height * 0.4,
                        textStyle: GoogleFonts.ubuntu(
                          fontWeight: FontWeight.bold,
                        ),

                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onSelected: (String? value) {
                          dropdownValue = value!;
                        },
                        dropdownMenuEntries: menuEntries,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.read<AuthCubit>().updatePinDescription(
                          pinKey: widget.pinKey,
                          newValue: dropdownValue,
                          changeType: 'title',
                        );
                      },
                      icon: const Icon(Icons.check),
                    ),
                  ],
                ),

                //textfield
                const SizedBox(height: 30),

                Text(
                  'Appliance description',
                  style: GoogleFonts.ubuntu(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _subtitleController,

                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(width: 2),
                          ),

                          hintText: 'Enter appliance description',
                          hintStyle: GoogleFonts.ubuntu(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),

                          suffixIcon: const Icon(Icons.description_outlined),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.read<AuthCubit>().updatePinDescription(
                          pinKey: widget.pinKey,
                          newValue: _subtitleController.text.trim(),
                          changeType: 'subTitle',
                        );
                        _subtitleController.clear();
                      },
                      icon: const Icon(Icons.check),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    dropdownValue = widget.title.toString();
    menuEntries =
        applianceMap
            .map(
              (appliance) => DropdownMenuEntry(
                value: appliance['name'].toString(),
                label: appliance['name'].toString(),
                leadingIcon: Image.asset(
                  appliance['icon']!,
                  width: 24,
                  height: 24,
                ),
              ),
            )
            .toList();
    prefs = sl<SharedPreferences>();
    access = prefs.getString(kAccessKey);
    refresh = prefs.getString(kRefreshKey);


}

  @override
  Widget build(BuildContext context) {
    const cardColor = Color.fromARGB(220, 72, 130, 238);
    const thumbIcon = WidgetStateProperty<Icon>.fromMap(
      <WidgetStatesConstraint, Icon>{
        WidgetState.selected: Icon(Icons.check),
        WidgetState.any: Icon(Icons.close),
      },
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth;
        final itemHeight = itemWidth / 1;
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: widget.pinValue ? cardColor : Colors.white,
              border: Border.all(color: Colors.black.withOpacity(0.1)),
            ),

            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          getIconByName(widget.title.toString()).toString(),
                          width: 35,
                          color:
                              widget.pinValue ? Colors.white : Colors.black,
                        ),

                        Stack(
                          children: [
                            Switch(
                              value: widget.pinValue,
                              thumbIcon: thumbIcon,
                              onChanged: (value) {},
                              activeColor: Colors.white, // Thumb when ON
                              activeTrackColor: Colors.white.withOpacity(
                                0.4,
                              ), // Track when ON
                            ),

                            Container(
                              width: 60,
                              height: 50,
                              color: Colors.transparent,
                            ),
                          ],
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AutoSizeText(
                          widget.title == 'Switch'
                              ? '${widget.title} ${widget.index + 1}'
                              : widget.title.toString(),
                          maxLines: 1,
                          maxFontSize: 20,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.teko(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color:
                                widget.pinValue ? Colors.white : Colors.black,
                          ),
                        ),

                        Text(
                          widget.subtitle.toString(),
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.ubuntu(
                            fontSize: 11,
                            color:
                                widget.pinValue
                                    ? Colors.white.withOpacity(0.5)
                                    : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // more icon
                Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    onTap: openEditPanel,
                    child: Icon(
                      Icons.more_vert_outlined,
                      color: widget.pinValue ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),


          ),
        );
      },
    );
  }
}