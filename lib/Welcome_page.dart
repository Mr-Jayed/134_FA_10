import 'package:flutter/material.dart';
import 'SignUp.dart';

class WelcomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height ;
    final width = size.width ;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
              child: Image.asset('assets/image1.jpeg',fit: BoxFit.fill,)
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: height * 0.35,),
                Text(
                  'Welcome',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20 ,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height * 0.01,),
                Text(
                  'To Sign in or Sign up press Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: height * 0.4,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                    onPressed:() {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context){
                          return const SignUp();
                        }
                        )
                      );
                    } ,
                    child: Text('Next',style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
