import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';
import 'package:pocket_pay/widgets/dashboard_action_widget.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 335,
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
                    top: 125,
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
                ],
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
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
            SizedBox(
              height: 12,
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Color(0xFF2A61EE),
                  borderRadius: .circular(10),
                ),
                child: Padding(
                  padding: .fromLTRB(26, 30, 20, 10),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Row(
                                  children: [
                                    Logo(color: Colors.white, size: 25),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      "QR",
                                      style: TextStyle(
                                        fontSize: 25,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "Fund the wallet directly from your bank account and make digital payments instantly through your digital wallet app.",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.white,
                                    fontFamily: "Noto Sans",
                                  ),
                                ),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: .zero,
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    "Fund your wallet",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Noto Sans Medium",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Image.asset(
                            "assets/images/bank.png",
                            width: 100,
                            height: 100,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: .symmetric(horizontal: 30),
              child: Row(
                children: [
                  Text(
                    "In & Out",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color(0xFF454545),
                      fontFamily: "Noto Sans Bold",
                    ),
                  ),
                  Spacer(),
                  ClipOval(
                    child: Container(
                      width: 40,
                      height: 40,
                      color: Color(0xFFE0E0E0),
                      child: Padding(
                        padding: .all(5),
                        child: Image.asset(
                          "assets/icons/right_arrow.png",
                          width: 12,
                          height: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: Container(
                height: 220,
                decoration: BoxDecoration(
                  color: Color(0xFFFEFEFE),
                  borderRadius: .circular(10),
                ),
                child: Padding(
                  padding: .fromLTRB(20, 30, 20, 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "This month",
                            style: TextStyle(
                              fontSize: 18,
                              fontFamily: "Noto Sans SemiBold",
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Sun 1 Jan - Mon 31 Jan",
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: "Noto Sans SemiBold",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        width: double.infinity,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Color(0xFFF6F6F6),
                          borderRadius: .only(
                            topRight: .circular(30),
                            topLeft: .circular(2),
                            bottomLeft: .circular(2),
                            bottomRight: .circular(30),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 65,
                              height: 42,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Color(0xFFE1E1E1),
                                borderRadius: .only(
                                  topRight: .circular(30),
                                  topLeft: .circular(2),
                                  bottomLeft: .circular(2),
                                  bottomRight: .circular(30),
                                ),
                              ),
                              child: const Text(
                                "In",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Noto Sans Bold",
                                  color: Color(0xFF454545),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            const Text(
                              "NPR 0.00",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "Noto Sans SemiBold",
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        width: double.infinity,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Color(0xFFF6F6F6),
                          borderRadius: .only(
                            topRight: .circular(30),
                            topLeft: .circular(2),
                            bottomLeft: .circular(2),
                            bottomRight: .circular(30),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 65,
                              height: 42,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Color(0xFFE1E1E1),
                                borderRadius: .only(
                                  topRight: .circular(30),
                                  topLeft: .circular(2),
                                  bottomLeft: .circular(2),
                                  bottomRight: .circular(30),
                                ),
                              ),
                              child: const Text(
                                "Out",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Noto Sans Bold",
                                  color: Color(0xFF454545),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            const Text(
                              "NPR 0.00",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "Noto Sans SemiBold",
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: Color(0xFFCACACA),
                  strokeWidth: 3,
                  dashPattern: const [6, 5],
                  radius: .circular(10),
                ),
                child: Container(
                  width: double.infinity,
                  height: 175,
                  decoration: BoxDecoration(
                    color: Color(0xFFEAEAEA),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: .fromLTRB(23, 24, 20, 20),
                    child: Row(
                      mainAxisAlignment: .start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Start tracking your budget to see how much you have spent in a month, create a budget and have savings to eventually reach a goal",
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: .start,
                                children: [
                                  TextButton(
                                    style: TextButton.styleFrom(padding: .zero),
                                    onPressed: () {},
                                    child: Text(
                                      "Start Tracking",
                                      style: TextStyle(
                                        color: Color(0xFF2A61EE),
                                        fontFamily: "Noto Sans Medium",
                                      ),
                                    ),
                                  ),
                                  Image.asset(
                                    "assets/icons/circle_arrow.png",
                                    width: 25,
                                    height: 25,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Image.asset(
                          "assets/images/finance.png",
                          width: 90,
                          height: 90,
                          fit: .contain,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
}
