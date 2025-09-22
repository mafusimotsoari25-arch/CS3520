#include <iostream>
using namespace std;

void cattleWealth(int value){
	if(value <=5){
		cout<<"small herd! \n";
	    return;
	}
	
	else if(value<18){
		cout<<"Not enough for bohali. \n";
	}
	
	else{
		cout<<"wealthy cattle owner. \n";
	}
}

int main(){
	int value;
	cout<<"enter the number of cattle: \n";
	cin>>value;
	cattleWealth(value);
	return 0;
	
}