import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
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
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/me.png",
                  width: 30,
                  height: 30,
                ),
                Column(
                  children: [
                    Text(
                      "9744378742",
                      style: GoogleFonts.notoSansSymbols(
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
                      style: GoogleFonts.notoSansSymbols(
                        fontSize: 22,
                        fontWeight: .w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                Image.asset(
                  "assets/icons/notification.png",
                  width: 30,
                  height: 30,
                ),
                Image.asset(
                  "assets/icons/mode.png",
                  width: 30,
                  height: 30,
                ),
              ],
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
                padding: .fromLTRB(40, 28, 40, 28),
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
                              "Your wallet Balance",
                              style: GoogleFonts.notoSansSymbols(
                                color: Color(0xFF454545),
                                fontSize: 18,
                                fontWeight: .w600,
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
                      style: GoogleFonts.notoSansSymbols(
                        color: Color(0xFF454545),
                        fontSize: 30,
                        fontWeight: .w600,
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
    );
  }
}
