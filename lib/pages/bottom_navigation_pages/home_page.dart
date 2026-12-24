import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';
import 'package:pocket_pay/widgets/dashboard_action_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          CurvedAppBar(
            child: Padding(
              padding: .symmetric(horizontal: 18),
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  ClipRRect(
                    borderRadius: .circular(22),
                    child: Image.asset(
                      "assets/icons/me.png",
                      width: 40,
                      height: 40,
                      fit: .cover,
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Column(
                    mainAxisSize: .min,
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "9744378742",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: .w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Text(
                        "Suyal Sahukhal",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Image.asset(
                    "assets/icons/notification.png",
                    width: 30,
                    height: 30,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Image.asset(
                    "assets/icons/mode.png",
                    width: 30,
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: Container(
              height: 215,
              decoration: BoxDecoration(
                color: Color(0xFFFEFEFE),
                borderRadius: .circular(10),
              ),
              child: Padding(
                padding: .fromLTRB(40, 28, 40, 18),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/icons/wallet.png",
                              width: 30,
                              height: 30,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "Your wallet balance",
                              style: TextStyle(
                                color: Color(0xFF454545),
                                fontSize: 18,
                                fontFamily: "Noto Sans Medium",
                              ),
                            ),
                          ],
                        ),
                        Image.asset(
                          "assets/icons/scan_grey.png",
                          width: 35,
                          height: 35,
                        ),
                      ],
                    ),
                    Text(
                      "NPR 3,269.11",
                      style: TextStyle(
                        color: Color(0xFF454545),
                        fontSize: 30,
                        fontFamily: "Noto Sans SemiBold",
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        DashboardActionWidget(
                          text: "Load",
                          imageUrl: "assets/icons/load.png",
                        ),
                        SizedBox(
                          width: 1,
                        ),
                        DashboardActionWidget(
                          text: "Send",
                          imageUrl: "assets/icons/send_money.png",
                        ),
                        SizedBox(
                          width: 1,
                        ),
                        DashboardActionWidget(
                          text: "Request",
                          imageUrl: "assets/icons/request.png",
                        ),
                        DashboardActionWidget(
                          text: "Remittance",
                          imageUrl: "assets/icons/remittance.png",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 350,
            left: 20,
            right: 20,
            child: Container(
              height: 155,
              decoration: BoxDecoration(
                color: Color(0xFFFEFEFE),
                borderRadius: .circular(10),
              ),
              child: Padding(
                padding: .fromLTRB(20, 22, 20, 25),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Padding(
                      padding: .symmetric(horizontal: 15),
                      child: Text(
                        "Utility Payments",
                        style: TextStyle(
                          color: Color(0xFF454545),
                          fontSize: 18,
                          fontFamily: "Noto Sans Bold",
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: .spaceAround,
                      children: [
                        DashboardActionWidget(
                          text: "Topup",
                          imageUrl: "assets/icons/phone.png",
                        ),
                        DashboardActionWidget(
                          text: "Electricity",
                          imageUrl: "assets/icons/electricitybill.png",
                        ),
                        DashboardActionWidget(
                          text: "Khanepani",
                          imageUrl: "assets/icons/waterbill.png",
                        ),
                        DashboardActionWidget(
                          text: "Traffic fine",
                          imageUrl: "assets/icons/trafficfine.png",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
