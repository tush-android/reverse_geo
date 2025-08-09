import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:restart/basics/ApiResponse.dart';
import 'package:restart/basics/geoclass.dart';
import 'package:flutter/services.dart';

class Testapi extends StatefulWidget {
  const Testapi({super.key});

  @override
  State<Testapi> createState() => _TestapiState();
}

class _TestapiState extends State<Testapi> {
  final lat = TextEditingController();
  final lng = TextEditingController();
  String op = '';
  bool loading = false;
  /*Future<void> getLocation() async {
    final let = double.tryParse(lat.text);
    final lngt = double.tryParse(lng.text);
    if (lat == null || lngt == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter valid latitude and longitude')),
      );
      return;
    }
    setState(() {
      loading = true;
    });
      try {
        final data = await reverseGeocode(let!, lngt!);
        if (data.data.isNotEmpty) {
          final geo = data.data.first;
          setState(() {
            op =
                'City:${geo.region}, State:${geo.continent}, Country:${geo.Country}';
          });
        }
        setState(() {
          op = "No Data found";
        });
      } catch (e) {
        setState(() {
          op = 'Error: $e';
        });
      }
    }
  }*/
  Future<void> getLocation() async {
    final let = double.tryParse(lat.text);
    final lngt = double.tryParse(lng.text);

    if (let == null || lngt == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter valid latitude and longitude')),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final data = await reverseGeocode(let, lngt);
      if (data.data.isNotEmpty) {
        final geo = data.data.first;
        setState(() {
          op =
              'City: ${geo.county}\nState: ${geo.region}State Code code-:${geo.region_code}\nCountry: ${geo.Country}\nCountry code-:${geo.countryCode}\naddress:${geo.address_name}\n,pincode:${geo.postal_code}\nContinent-:${geo.continent}';
        });
      } else {
        setState(() {
          op = "No Data found";
        });
      }
    } catch (e) {
      setState(() {
        op = 'Error: $e';
      });
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reverce Geo"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: lat,
              decoration: InputDecoration(
                hintText: "Enter Latitude",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.orange),
                ),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                ///FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,}$')),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            TextField(
              controller: lng,
              decoration: InputDecoration(
                hintText: "Enter Longitude",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.orange),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
              onPressed: getLocation,
              child: Text("Get Location"),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: Text(
                op,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
