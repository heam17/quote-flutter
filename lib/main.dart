import 'package:flutter/material.dart';
import 'quotes.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(
  home: Quotelist(),
));

class Quotelist extends StatefulWidget {
  const Quotelist({super.key});

  @override
  State<Quotelist> createState() => _QuotelistState();
}

class _QuotelistState extends State<Quotelist> {

  List<Quote> quotes = [
    Quote(author: 'Mahatma Gandhi', text: 'Live as if you were to die tomorrow'),
    Quote(author: 'George Eliot', text: 'It is never too late to be what you might have been.'),
    Quote(author: 'Haruki Murakami', text: 'Pain is inevitable. Suffering is option'),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Awesome Quotes'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),body: Column(
      children: quotes.map((quote) =>  QuoteCard(
          quote : quote,
          delete : (){
            setState(() {
              quotes.remove(quote);
            },
            );
          }
      )).toList(),
    ),
    );
  }
}
