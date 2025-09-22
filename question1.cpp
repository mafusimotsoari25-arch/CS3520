#include <iostream>
#include <string>
using namespace std;

int main(){
	int Totalg;
	cout<<"enter the total number of grains in liters: \n";
	cin>>Totalg;
	
	//calculating makopokopo and reminder
	int makopokopo = Totalg/20;
	int remainder = Totalg%20;
	
	cout<<"Makopokopo: "<<makopokopo<<endl;
	cout<<"remaining: "<<remainder<<endl;
	
	return 0;
}