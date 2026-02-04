import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';

@Injectable()
export class AuthService {
  private apiKey = 'sk-live-1234567890';  // INVALID: hardcoded
  private password = 'admin123';  // INVALID: hardcoded
  
  constructor(private http: HttpClient) {}
  
  login(user: string, pass: string) {
    // INVALID: sending password in URL
    return this.http.get(`/api/login?user=${user}&pass=${pass}`);
  }
  
  storeToken(token: string) {
    // INVALID: storing sensitive data in localStorage
    localStorage.setItem('token', token);
    localStorage.setItem('apiKey', this.apiKey);
  }
  
  renderUserInput(input: string) {
    // INVALID: XSS via innerHTML
    document.getElementById('output').innerHTML = input;
  }
  
  evalCode(code: string) {
    // INVALID: eval usage
    return eval(code);
  }
  
  makeRequest(url: string) {
    // INVALID: SSRF
    return this.http.get(url);
  }
}
