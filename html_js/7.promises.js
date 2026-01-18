// let promise = new Promise((resolve, reject) => {
//     setTimeout(() => {
//         let success = false; // success: true in api
//         if (success){
//             resolve("Operation completed successfully!");
//         }else{
//             reject("Operation Failed!");
//         }
//     }, 1000)
//
// })
//
// promise.then((result) => {
//     console.log(result)
// }).catch((error) => {
//     console.log(error)
// })


// usually the api returns a promise in practical programming, so we will creat a function that retuns a promise
function getData(successCode) {
 return new Promise((resolve, reject) => {
    setTimeout(() => {
        console.log(successCode)
        let success = successCode; // success: true in api
        if (success){
            resolve("Operation completed successfully!");
        } else {
            reject("Operation Failed!");
        }
    }, 3000)

})
}
//
// // goto console and call getData(true) first and after 5s, u can see initially its pending, after it is Operation completed successfully!
// // goto console and call getData(true) first and after 5s, u can see initially its pending, after it is Operation completed successfully!
// // then is used to do some operation on the promise after settling to fulfilled state and catch is used to do the same on rejected state
getData(true)
    .then((result) => console.log('result: ', result))
    .catch((error) => console.log('error: ', error))

//creating a promise


