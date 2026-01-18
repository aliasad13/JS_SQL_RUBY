function hello(){
    return 'hello there'
}

async function helloAsync(){
    return 'hello there'
}

helloAsync().then((response) => response).catch((error) => error )



// lets conside a normal promise, created without promise

function endPoint(n) { // function we write to fetch a data from backend (in https.js)
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            resolve("Data fetched successfully for " + n);
        }, 2000);
    });
}

async function getData(){
    console.log(await endPoint('a'))
    console.log(await endPoint('b'))
    console.log(await endPoint('c'))
}
getData()

async function processData(){  //await is always written inside a an async function
    try {
        console.log(await fetchData(1))
        console.log(await fetchData(2))
        console.log(await fetchData(3))
    }catch (error){
        return error
    }

}

processData();

(function(){
    console.log('-------------------------------- hello -------------------------')
})();


