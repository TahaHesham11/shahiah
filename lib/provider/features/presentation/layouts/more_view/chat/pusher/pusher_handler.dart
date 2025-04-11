// import 'dart:developer';
//
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
//
// class PusherConfig {
//   late PusherChannelsFlutter _pusher;
//   String appId = '1961378';
//   String apiKey = '694a12651a756f5654d5';
//   String secret = 'b63a0716d6449d5dfdcf';
//   String apiCluster = 'eu';
//   Future<void> initPusher(Function(PusherEvent) onEvent, {String? channelName}) async {
//     _pusher = PusherChannelsFlutter.getInstance();
//
//     try {
//       await _pusher.init(
//         apiKey: apiKey,
//         cluster: apiCluster,
//         onConnectionStateChange: onConnectionStateChange,
//         onError: onError,
//         onSubscriptionSucceeded: onSubscriptionSucceeded,
//         onEvent: onEvent,
//         onSubscriptionError: onSubscriptionError,
//         onDecryptionFailure: onDecryptionFailure,
//         onMemberAdded: onMemberAdded,
//         onMemberRemoved: onMemberRemoved,
//         authEndpoint: 'https://api.shahiah.com/broadcasting/auth',
//         // onAuthorizer: onAuthorizer,
//       );
//
//       channelName ??= 'private-chat.{CacheHelper.getData(key: chat_id)}';
//       // log(CacheHelper.getData(key: 'chat_id'));
//       log('----------*******//////////');
//       // log("TTTTTTTTTTOOOOOOOOOOKKKKKKKKKKKKKKEEEEEEEEEENNNNNNNN: ${CacheHelper.getData(key: 'token')}");
//
//       try {
//         await _pusher.subscribe(
//           onEvent: (event) {
//             log('📩 Got channel event: $event');
//           },
//           channelName: channelName,
//         );
//         log('✅ Successfully subscribed to: $channelName');
//       } catch (e) {
//         log('❌ Subscription Error: ${e.toString()}');
//       }
//
//       await _pusher.connect();
//     } catch (e) {
//       log('❌ Error in initialization: $e');
//     }
//   }
//
//   void disconnect() {
//     _pusher.disconnect();
//   }
//
//   void onConnectionStateChange(dynamic currentState, dynamic previousState) {
//     log('connetion : $currentState');
//   }
//
//   void onError(String msg, int? code, dynamic e) {
//     log('onError : $msg  code :$code exception: $e');
//   }
//
//   void onEvent(PusherEvent event) {
//     event.eventName = 'NewMessageNotification';
//     log('onEvent: $event');
//   }
//
//   void onSubscriptionSucceeded(String channelName, dynamic data) {
//     log('onSubscriptionSucceeded: $channelName data: $data');
//     final me = _pusher.getChannel(channelName)?.me;
//     log('Me: $me');
//   }
//
//   void onSubscriptionError(String message, dynamic e) {
//     log('onSubscriptionError: $message Exception: $e');
//   }
//
//   void onDecryptionFailure(String event, String reason) {
//     log('onDecryptionFailure: $event reason: $reason');
//   }
//
//   void onMemberAdded(String channelName, PusherMember member) {
//     log('onMemberAdded: $channelName member: $member');
//   }
//
//   void onMemberRemoved(String channelName, PusherMember member) {
//     log('onMemberRemoved: $channelName member: $member');
//   }
//
//   // dynamic onAuthorizer(String channelName, String socketId, dynamic options) async {
//   //   log("Socket ID: $socketId");
//   //   log("Channel Name: $channelName");
//   //
//   //   try {
//   //     var response = await http.post(
//   //       Uri.parse("https://api.shahiah.com/broadcasting/auth"),
//   //       headers: {
//   //         'Content-Type': 'application/x-www-form-urlencoded',
//   //         'Authorization': 'Bearer ${CacheHelper.getData(key: 'token')}',
//   //       },
//   //       body: 'socket_id=$socketId&channel_name=$channelName',
//   //     );
//   //
//   //     log("Response: ${response.body}");
//   //     log("ggg: ${response.body}");
//   //
//   //     if (response.statusCode == 200) {
//   //       try {
//   //         var json = jsonDecode(response.body);
//   //
//   //
//   //
//   //         return json;
//   //       } catch (e) {
//   //         log("JSON Parsing Error: $e");
//   //         return {};
//   //       }
//   //     } else {
//   //       log("HTTP Error: ${response.statusCode} - ${response.body}");
//   //       return {};
//   //     }
//   //   } catch (e) {
//   //     log("Exception in onAuthorizer: $e");
//   //     return {};
//   //   }
//   // }
//
//   // dynamic onAuthorizer(String channelName, String socketId, dynamic options) async {
//   //   try {
//   //     var response = await http.post(
//   //       Uri.parse('https://api.shahiah.com/broadcasting/auth'),
//   //       headers: {
//   //         'Content-Type': 'application/x-www-form-urlencoded',
//   //         'Authorization': 'Bearer ${CacheHelper.getData(key: 'token')}',
//   //       },
//   //       body: 'socket_id=$socketId&channel_name=$channelName',
//   //     );
//   //
//   //     if (response.statusCode == 200) {
//   //       var json = jsonDecode(response.body);
//   //       log("Parsed JSON: $json");
//   //       return json; // يجب أن يحتوي على `auth` و `shared_secret`
//   //     } else {
//   //       log("HTTP Error: ${response.statusCode} - ${response.body}");
//   //       return {};
//   //     }
//   //   } catch (e) {
//   //     log("Exception in onAuthorizer: $e");
//   //     return {};
//   //   }
//   // }
// }
