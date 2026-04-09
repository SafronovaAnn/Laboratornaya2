#include <iostream>
#include <string>

using namespace std;

string compress (string s){
    if (s == ""){
        return "";
    }
    string result ="";
    int count=1;
    for (int i=1; i < s.length(); i++){
        if (s[i]==s[i-1]){
            count++;
        }
        else{
            result = result + s[i-1]+ to_string(count);
            count =1;
        }
    }
    result = result + s[s.length()-1] + to_string(count);

    if (result.length()<s.length()){
        return result;
    }
    else{
        return s;
    }
}
int main(){
    setlocale(LC_ALL,"rus");
    string s;
    cout<<"Введите строку: ";
    cin>>s;
    cout<<"Результат: "<<compress(s)<<endl;
    return 0;
}