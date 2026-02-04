// INVALID: React component with multiple issues

import React, { useState, useEffect } from 'react';

function UserProfile({ userId }) {
  const [user, setUser] = useState(null);
  
  // INVALID: useEffect with missing dependency
  useEffect(() => {
    fetch(`/api/users/${userId}`)
      .then(res => res.json())
      .then(data => setUser(data));
  }, []);  // INVALID: userId missing from deps
  
  // INVALID: XSS vulnerability
  const renderBio = () => {
    return <div dangerouslySetInnerHTML={{ __html: user.bio }} />;
  };
  
  // INVALID: Direct DOM manipulation in React
  const updateTitle = () => {
    document.getElementById('title').innerHTML = user.name;
  };
  
  // INVALID: setState in render
  if (user && user.premium) {
    setUser({ ...user, badge: 'premium' });  // INVALID: infinite loop
  }
  
  // INVALID: key using index
  const renderItems = () => {
    return user.items.map((item, index) => (
      <div key={index}>{item.name}</div>  // INVALID: index as key
    ));
  };
  
  // INVALID: Hardcoded API key in frontend
  const API_KEY = 'sk-live-1234567890';
  
  // INVALID: eval usage
  const processData = (code) => {
    return eval(code);  // INVALID: eval is dangerous
  };
  
  // INVALID: localStorage without try-catch
  localStorage.setItem('user', JSON.stringify(user));
  
  return (
    <div>
      {/* INVALID: Missing alt */}
      <img src={user?.avatar} />
      
      {/* INVALID: onClick with href */}
      <a href="#" onClick={() => doSomething()}>Click</a>
      
      {/* INVALID: Inline styles object recreated each render */}
      <div style={{ color: 'red', fontSize: '16px' }}>
        {user?.name}
      </div>
    </div>
  );
}

export default UserProfile;
