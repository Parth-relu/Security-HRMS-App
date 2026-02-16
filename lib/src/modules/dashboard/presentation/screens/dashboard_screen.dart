import 'package:flutter/material.dart';
import 'package:security_hrms/src/core/constants/color_constants.dart';
import 'package:security_hrms/src/core/constants/image_constants.dart';
import 'package:security_hrms/src/core/constants/string_constants.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.darkBgColor,
      appBar: AppBar(
        backgroundColor: ColorConstant.darkBgColor,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: const AssetImage(ImageConstant.profileImage),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringConstant.officerName,
                    style: const TextStyle(
                      color: ColorConstant.primaryTextColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: ColorConstant.activeStatusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${StringConstant.activePatrol} • ${StringConstant.zone}',
                        style: const TextStyle(
                          color: ColorConstant.secondaryTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
              color: ColorConstant.primaryTextColor,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildShiftStatusCard(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildNextTaskCard()),
                const SizedBox(width: 16),
                Expanded(child: _buildDispatchedTasksCard()),
              ],
            ),
            const SizedBox(height: 16),
            _buildActionCardsGrid(),
            const SizedBox(height: 16),
            _buildPanicButton(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildShiftStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstant.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                StringConstant.shiftStatus,
                style: const TextStyle(
                  color: ColorConstant.primaryTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: ColorConstant.onDutyColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  StringConstant.onDuty,
                  style: const TextStyle(
                    color: ColorConstant.primaryTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  Icons.access_time,
                  StringConstant.shiftTime,
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  Icons.location_on,
                  StringConstant.placeName,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  Icons.person,
                  StringConstant.assignedGuard,
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  Icons.schedule,
                  StringConstant.timeClockAttendance,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: ColorConstant.secondaryTextColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: ColorConstant.primaryTextColor,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNextTaskCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstant.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                StringConstant.nextTask,
                style: const TextStyle(
                  color: ColorConstant.primaryTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: ColorConstant.warningColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  StringConstant.dueNow,
                  style: const TextStyle(
                    color: ColorConstant.primaryTextColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: ColorConstant.accentColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.security,
                  color: ColorConstant.primaryTextColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringConstant.northGateCheckpoint,
                      style: const TextStyle(
                        color: ColorConstant.primaryTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      StringConstant.sectorBPerimeterFence,
                      style: const TextStyle(
                        color: ColorConstant.secondaryTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDispatchedTasksCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstant.accentColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: ColorConstant.primaryTextColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.description,
                  color: ColorConstant.accentColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  StringConstant.dispatchedTasks,
                  style: const TextStyle(
                    color: ColorConstant.primaryTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            StringConstant.newAlerts,
            style: const TextStyle(
              color: ColorConstant.primaryTextColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCardsGrid() {
    final List<Map<String, dynamic>> cards = [
      {
        'icon': Icons.flashlight_on,
        'title': StringConstant.flashlight,
        'subtitle': StringConstant.statusOff,
        'color': ColorConstant.cardColor,
      },
      {
        'icon': Icons.videocam,
        'title': StringConstant.watchMode,
        'subtitle': StringConstant.recording,
        'color': ColorConstant.cardColor,
      },
      {
        'icon': Icons.bar_chart,
        'title': StringConstant.reports,
        'subtitle': StringConstant.available,
        'color': ColorConstant.cardColor,
      },
      {
        'icon': Icons.description,
        'title': StringConstant.postOrders,
        'subtitle': StringConstant.emergencyProtocols,
        'color': ColorConstant.cardColor,
      },
      {
        'icon': Icons.people,
        'title': StringConstant.emergencyContacts,
        'subtitle': StringConstant.viewAll,
        'color': ColorConstant.cardColor,
      },
      {
        'icon': Icons.location_on,
        'title': StringConstant.checkpoints,
        'subtitle': StringConstant.nextMainGate,
        'color': ColorConstant.cardColor,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: card['color'],
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ColorConstant.cardColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    card['icon'],
                    color: ColorConstant.primaryTextColor,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  card['title'],
                  style: const TextStyle(
                    color: ColorConstant.primaryTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  card['subtitle'],
                  style: const TextStyle(
                    color: ColorConstant.secondaryTextColor,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPanicButton() {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        color: ColorConstant.emergencyColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.location_on,
            color: ColorConstant.primaryTextColor,
            size: 24,
          ),
          const SizedBox(width: 12),
          Text(
            StringConstant.holdToPanic,
            style: const TextStyle(
              color: ColorConstant.primaryTextColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              StringConstant.dispatchesImmediateResponse,
              style: const TextStyle(
                color: ColorConstant.primaryTextColor,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: ColorConstant.cardColor, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        backgroundColor: ColorConstant.darkBgColor,
        selectedItemColor: ColorConstant.accentColor,
        unselectedItemColor: ColorConstant.secondaryTextColor,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: StringConstant.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.schedule),
            label: StringConstant.schedule,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bar_chart),
            label: StringConstant.reports,
          ),
          BottomNavigationBarItem(icon: const Icon(Icons.chat), label: 'Chat'),
        ],
      ),
    );
  }
}
