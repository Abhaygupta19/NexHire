import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  final List<Map<String, dynamic>> notifications = [
    {
      "title": "New Job Match",
      "message":
      "A Flutter Developer position matches your profile.",
      "time": "5 min ago",
      "icon": Icons.work,
      "isRead": false,
    },
    {
      "title": "Application Update",
      "message":
      "Your application has been shortlisted.",
      "time": "2 hours ago",
      "icon": Icons.check_circle,
      "isRead": false,
    },
    {
      "title": "AI Recommendation",
      "message":
      "Learn System Design to improve your profile score.",
      "time": "Yesterday",
      "icon": Icons.auto_awesome,
      "isRead": true,
    },
    {
      "title": "New Course Available",
      "message":
      "Advanced Flutter Architecture course added.",
      "time": "2 days ago",
      "icon": Icons.school,
      "isRead": true,
    },
    {
      "title": "Profile Reminder",
      "message":
      "Complete your profile to increase visibility.",
      "time": "3 days ago",
      "icon": Icons.person,
      "isRead": true,
    },
  ];

  void markAllAsRead() {
    setState(() {
      for (var item in notifications) {
        item["isRead"] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "All notifications marked as read",
        ),
      ),
    );
  }

  void deleteNotification(int index) {
    setState(() {
      notifications.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {

    final unreadCount = notifications
        .where(
          (item) => item["isRead"] == false,
    )
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notifications",
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.done_all,
            ),
            tooltip: "Mark All Read",
            onPressed: markAllAsRead,
          ),
        ],
      ),

      body: Column(
        children: [

          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                  16,
                ),
                child: Row(
                  children: [

                    const Icon(
                      Icons.notifications,
                      size: 40,
                    ),

                    const SizedBox(
                      width: 15,
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [

                          const Text(
                            "Notification Center",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          Text(
                            "$unreadCount unread notifications",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: notifications.isEmpty
                ? const Center(
              child: Text(
                "No notifications available",
              ),
            )
                : ListView.builder(
              itemCount:
              notifications.length,
              itemBuilder:
                  (context, index) {

                final notification =
                notifications[index];

                return Dismissible(
                  key: Key(
                    "$index",
                  ),
                  background:
                  Container(
                    color:
                    Colors.red,
                    alignment:
                    Alignment
                        .centerRight,
                    padding:
                    const EdgeInsets
                        .only(
                      right: 20,
                    ),
                    child:
                    const Icon(
                      Icons.delete,
                      color:
                      Colors.white,
                    ),
                  ),
                  onDismissed:
                      (_) {
                    deleteNotification(
                      index,
                    );
                  },
                  child: Card(
                    margin:
                    const EdgeInsets
                        .symmetric(
                      horizontal:
                      12,
                      vertical: 6,
                    ),
                    child:
                    ListTile(
                      leading:
                      CircleAvatar(
                        child: Icon(
                          notification[
                          "icon"],
                        ),
                      ),

                      title: Text(
                        notification[
                        "title"],
                        style:
                        TextStyle(
                          fontWeight:
                          notification["isRead"]
                              ? FontWeight
                              .normal
                              : FontWeight
                              .bold,
                        ),
                      ),

                      subtitle:
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [

                          Text(
                            notification[
                            "message"],
                          ),

                          const SizedBox(
                            height:
                            4,
                          ),

                          Text(
                            notification[
                            "time"],
                            style:
                            const TextStyle(
                              fontSize:
                              12,
                            ),
                          ),
                        ],
                      ),

                      trailing:
                      notification[
                      "isRead"]
                          ? null
                          : const Icon(
                        Icons
                            .fiber_manual_record,
                        size:
                        12,
                      ),

                      onTap: () {
                        setState(() {
                          notification[
                          "isRead"] =
                          true;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}