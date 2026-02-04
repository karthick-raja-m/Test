// INVALID: Multiple JavaScript errors

const config = {
    apiUrl: "http://localhost:3000"
    debug: true,  // INVALID: missing comma above
};

function fetchData() {
    fetch(config.apiUrl + "/data"
        .then(response => response.json())  // INVALID: missing closing paren
        .then(data => {
            console.log(data);
        })
        .catch(error => {
            console.log(err);  // INVALID: wrong variable name
        });
}

async function loadUser(id) {
    const user = await getUser(id);  // INVALID: getUser not defined
    return user.name.first.toUppercase();  // INVALID: toUppercase doesn't exist
}

class User {
    constructor(name) {
        this.name = name;
    }
    
    greet() {
        console.log(`Hello, ${this.naem}`);  // INVALID: typo in property
    }
}

const arr = [1, 2, 3];
arr.foreach(x => console.log(x));  // INVALID: foreach should be forEach

document.getElementById("nonexistent").innerHTML = "test";  // INVALID: element doesn't exist

localStorage.setItem("data", {key: "value"});  // INVALID: object not stringified

const promise = new Promise((resolve, reject) => {
    // INVALID: neither resolve nor reject called
});

export default { config, fetchData, loadUser };
