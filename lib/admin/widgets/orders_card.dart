import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/notification_manager/notification_service.dart';
import '../../models/request_model.dart';
import '../../user/viewmodels/getToken.dart';
import '../../user/viewmodels/service_provider.dart';
import '../../user/viewmodels/timer_for_orders.dart';
import '../views/orders_screen.dart';

class OrderCard extends StatefulWidget {
  final RequestModel order;

  const OrderCard({super.key, required this.order});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> with TimerMixin {


  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.print)),
            Text("Order ID: ${widget.order.orderId}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text("Customer: ${widget.order.name}",
                style: TextStyle(fontSize: 16)),
            Text("Location: ${widget.order.address}",
                style: TextStyle(fontSize: 16)),
            Text("Total Price: \$${widget.order.total}",
                style: TextStyle(fontSize: 16, color: Colors.green)),
            SizedBox(height: 5),
            Text("Timer:$timer"),
            SizedBox(height: 5),
            Text("Order Time: $formattedTime",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
            SizedBox(height: 5),
            Text("Items:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...widget.order.foodList.map((item) => Text("- $item")),
            SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                    onPressed: () async {
                      context.read<ServiceProvider>().toggleIsReady(widget.order.orderId);
                      await NotificationService.sendNotification(
                      "ya29.c.c0AZ4bNpYOuBWZwTenicEP3eN8nS1Cfc_OMazXoCOKy8bsOWPUrG7W9pBKZGn4HDxUtACQcOwt1UaRx8EgW6g9--YP2NFVsjGsrZfXv5FeCPv9Oikqpoi7uRlE_hu1p8x5szpJWU0k-atRYSJ1h3WL-ypy7-dVsb-yyw4TPL2S-6P2EJRbrNcbxvABicVuTNN2KJC5u4nIJFo3qs3NQwXuO_C9BEYbPUX6Bl5kBWI9FsYL0xxodNC54kbxX9R-g4qzTz3w1YFwIOVtZ4hUYL0Td7ipUPQjm8n0XSpA_g3PC1ark-C64xdr4ZeWTpyCZWIlVvAKGlR3ED0PP2WdTjhmyPRR9i4dnUOoKngEd2LFyzowb-SsDEwdbQOCro8T388Ap_tlvfmsgJcQ2gk7h3IpjohuBS447uoj3fSfrwp3ez8Iczc3z_XO1hBuQ9geuQ63jf_sv8tu4UycqyaunvWSS4X7bZ75l3cgQ5UsUipw_cU8mIM5jWnOFR2VwgOlY_Fh-sZm-zI78nqkhu_lu1h7VemFB79liYYtjciit8hMZ4xeOJO6tu2Rnow5bQ4V86b2QhWS9erW34jMoMmlvoM-JBUFYho3SBUsa9hX0X9ayzl6mb5VFOlYSF4W04FwfBX7iz59d3eS6y9k63Uanorq0a-Rki20b_Is_sqhRfzI9XktyiIIeqreJI3rdb28_FuxM6ZVrI3vJkU27I-rpB_6v_Re8mqpwjI8kbO7wkfc1kjmZh86Rnf76J5n4u5cuu5vYl2Scw6cfYfxb8wB1yybW8vcozi2inWosgoUxmk7lhZolZqRQIVcXBg5ZZ55lsxdcz03oa-yWXVlqQdV_X4x5W-VIqw9lh-u6g66zQ0qZqpgitIab3h25zcc2o5n3cZahZzUiqQs3kMJwm3yW8ZkpIt_ovoi0kwXO9VnB-OweQ87pX5Zk31dI67yxU8up6SJXS99RduSmjfIQto-Bec1ZzinWx7",
                        "Hello Again ${widget.order.orderId} Order is Ready",
                        "Your order is On the way with Courier DIKO!",
                      );
                    },
                    icon: FaIcon(
                      FontAwesomeIcons.check,
                      color: widget.order.isReady ? Colors.green : Colors.red,
                    )),
                Text(widget.order.isReady
                    ? "Order is Ready"
                    : "Order is Not Ready"),
                Expanded(
                  child: SizedBox(
                    width: 120,
                    height: 150,
                    child: DropdownButtonFormField<PreparingMethod>(
                      initialValue: selectedMethod,
                      items: [
                        DropdownMenuItem(
                          value: PreparingMethod.pending,
                          child: Text(PreparingMethod.pending.displayText),
                        ),
                        DropdownMenuItem(
                            value: PreparingMethod.ready,
                            child: Text(PreparingMethod.ready.displayText)),
                      ],
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                      onChanged: (PreparingMethod? value) async {
                        selectedMethod = value!;
                        if (selectedMethod == PreparingMethod.pending) {
                          startTimer();
                          await NotificationService.sendNotification(
                            "ya29.c.c0AZ4bNpYOuBWZwTenicEP3eN8nS1Cfc_OMazXoCOKy8bsOWPUrG7W9pBKZGn4HDxUtACQcOwt1UaRx8EgW6g9--YP2NFVsjGsrZfXv5FeCPv9Oikqpoi7uRlE_hu1p8x5szpJWU0k-atRYSJ1h3WL-ypy7-dVsb-yyw4TPL2S-6P2EJRbrNcbxvABicVuTNN2KJC5u4nIJFo3qs3NQwXuO_C9BEYbPUX6Bl5kBWI9FsYL0xxodNC54kbxX9R-g4qzTz3w1YFwIOVtZ4hUYL0Td7ipUPQjm8n0XSpA_g3PC1ark-C64xdr4ZeWTpyCZWIlVvAKGlR3ED0PP2WdTjhmyPRR9i4dnUOoKngEd2LFyzowb-SsDEwdbQOCro8T388Ap_tlvfmsgJcQ2gk7h3IpjohuBS447uoj3fSfrwp3ez8Iczc3z_XO1hBuQ9geuQ63jf_sv8tu4UycqyaunvWSS4X7bZ75l3cgQ5UsUipw_cU8mIM5jWnOFR2VwgOlY_Fh-sZm-zI78nqkhu_lu1h7VemFB79liYYtjciit8hMZ4xeOJO6tu2Rnow5bQ4V86b2QhWS9erW34jMoMmlvoM-JBUFYho3SBUsa9hX0X9ayzl6mb5VFOlYSF4W04FwfBX7iz59d3eS6y9k63Uanorq0a-Rki20b_Is_sqhRfzI9XktyiIIeqreJI3rdb28_FuxM6ZVrI3vJkU27I-rpB_6v_Re8mqpwjI8kbO7wkfc1kjmZh86Rnf76J5n4u5cuu5vYl2Scw6cfYfxb8wB1yybW8vcozi2inWosgoUxmk7lhZolZqRQIVcXBg5ZZ55lsxdcz03oa-yWXVlqQdV_X4x5W-VIqw9lh-u6g66zQ0qZqpgitIab3h25zcc2o5n3cZahZzUiqQs3kMJwm3yW8ZkpIt_ovoi0kwXO9VnB-OweQ87pX5Zk31dI67yxU8up6SJXS99RduSmjfIQto-Bec1ZzinWx7",
                            "Your Order is now on Pending",
                            "We making Your order",
                          );
                        } else if (selectedMethod == PreparingMethod.ready) {
                          stopTimer();
                          await NotificationService.sendNotification(
                            "ya29.c.c0AZ4bNpYOuBWZwTenicEP3eN8nS1Cfc_OMazXoCOKy8bsOWPUrG7W9pBKZGn4HDxUtACQcOwt1UaRx8EgW6g9--YP2NFVsjGsrZfXv5FeCPv9Oikqpoi7uRlE_hu1p8x5szpJWU0k-atRYSJ1h3WL-ypy7-dVsb-yyw4TPL2S-6P2EJRbrNcbxvABicVuTNN2KJC5u4nIJFo3qs3NQwXuO_C9BEYbPUX6Bl5kBWI9FsYL0xxodNC54kbxX9R-g4qzTz3w1YFwIOVtZ4hUYL0Td7ipUPQjm8n0XSpA_g3PC1ark-C64xdr4ZeWTpyCZWIlVvAKGlR3ED0PP2WdTjhmyPRR9i4dnUOoKngEd2LFyzowb-SsDEwdbQOCro8T388Ap_tlvfmsgJcQ2gk7h3IpjohuBS447uoj3fSfrwp3ez8Iczc3z_XO1hBuQ9geuQ63jf_sv8tu4UycqyaunvWSS4X7bZ75l3cgQ5UsUipw_cU8mIM5jWnOFR2VwgOlY_Fh-sZm-zI78nqkhu_lu1h7VemFB79liYYtjciit8hMZ4xeOJO6tu2Rnow5bQ4V86b2QhWS9erW34jMoMmlvoM-JBUFYho3SBUsa9hX0X9ayzl6mb5VFOlYSF4W04FwfBX7iz59d3eS6y9k63Uanorq0a-Rki20b_Is_sqhRfzI9XktyiIIeqreJI3rdb28_FuxM6ZVrI3vJkU27I-rpB_6v_Re8mqpwjI8kbO7wkfc1kjmZh86Rnf76J5n4u5cuu5vYl2Scw6cfYfxb8wB1yybW8vcozi2inWosgoUxmk7lhZolZqRQIVcXBg5ZZ55lsxdcz03oa-yWXVlqQdV_X4x5W-VIqw9lh-u6g66zQ0qZqpgitIab3h25zcc2o5n3cZahZzUiqQs3kMJwm3yW8ZkpIt_ovoi0kwXO9VnB-OweQ87pX5Zk31dI67yxU8up6SJXS99RduSmjfIQto-Bec1ZzinWx7",
                            "Hello Again ${widget.order.orderId} Order is Ready",
                            "Your order is On the way with Courier DIKO!",
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedMethod == PreparingMethod.pending
                    ? Colors.red
                    : Colors.green,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: Text(
                selectedMethod?.toString().split('.').last ?? "Status",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: selectedMethod == PreparingMethod.pending
                      ? Colors.green
                      : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (widget.order.comment.isNotEmpty) ...[
              SizedBox(height: 10),
              Divider(),
              Text("User Comment:",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(widget.order.comment,
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
            ],
          ],
        ),
      ),
    );
  }
}