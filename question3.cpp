#include <iostream>
using namespace std;

int main(){
	int n;
	cout<<"enter the height of the triangle \n";
	cin>>n;
	
	for(int i=1; i<=n; i++){
		for(int j=1; j<=n-1; j++){
			cout<<" ";
		}
		for(int k=1; k<=i-1; k++){
			cout<<"*";
		}
		cout<<endl;
	}
	return 0;
}