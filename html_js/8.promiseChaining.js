// / create 2 async functions that return promises
//
// function getData1() {
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             resolve('Success for getData1')
//         }, 2000)
//     })
// }
//
// function getData2() {
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             resolve('Success for getData2')
//         }, 2000)
//     })
// }
//
// // we want to get getData2 only after getData1,
//
// // getData1().then((response) => console.log('then ', response))
// // getData2().then((response) => console.log('then ', response))
//
// // if we write like this, then both will come at the same time, we can use the callback nesting like
//
// // getData1(() => {
// //     getData2()
// // })
//
// // and calling the getData2 in getData1
// //
// // function getData1(callBack) {
// //     return new Promise((resolve, reject) => {
// //         setTimeout(() => {
// //             console.log('getDAta1')
// //             resolve('Success for getData1')
// //             if (callBack){
// //                 callBack();
// //             }
// //         }, 2000)
// //     })
// // } = but we already know this is not a good practice, thats where we use promise chain
//
// console.log('getting data1...')
//
// getData1().then((response) => {
//     console.log('.then: ', response)
//     console.log('getting data2...')
//         getData2().then((response) => {
//             console.log('.then :', response)
//         })
// })
//
// // after resolving getData1, then getData2

//settled and unsettled states
//settled => fulfilled(resolved) or rejected  // unsettled => pending

// function endPoint1(success){
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success === 'success'){
//                 resolve('Response for end point 1')
//             }else{
//                 reject('faced some issue for endpoint 1')
//             }
//             }, 1000)
//     })
// }
//
// function endPoint2(success){ //fn > ret new promise > set timeout > if-else
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if(success === 'success'){
//                 resolve('Response for end point 2')
//             }else{
//                 reject('faced some issue for endpoint 2')
//             }
//         }, 1000)
//     })
// }
//
// endPoint1('success').then((response) => {
//         console.log(response)
//         endPoint2('success').then((response) => console.log(response)).catch((error) => console.log(error))
//     })
//     .catch((error) => console.log(error))

// async function fetchData(){
//     try{
//         console.log(await endPoint1('success'))
//         console.log(await endPoint2('success'))
//     }catch(error){}
// }
//
// fetchData();
//
// function endPoint(success){
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if(success){
//                 resolve("resolve for endpoint1")
//             } else{
//                 resolve("resolve for endpoint2")
//             }
//         }, 1000)
//     })
// }
//
// endPoint1('success').then((response) => {
//     console.log(response)
//     endPoint2('success').then(() => {
//         console.log(response)
//
//     }).catch((error) => {})
// })

// the response we get for a request is always a promise
// we can tell the program, wait, we will execute this part of code once we get the response. that's the beauty of asynchronosity

function endPoint1(success){
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            if (success){
                resolve("data for endPoint1")
            }else{
                reject("error found")
            }
        }, 1000)
    })
}

function endPoint2(success){
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            if(success){
                resolve("data for endPoint2")
            }else{
                reject("some error occurred, couldn't fetch data")
            }
        }, 1000)
    })
}

endPoint1(true).then(() => {
    endPoint2(true)
})


endPoint1(true).then((response) => {
    console.log(response)
    endPoint2(true).then((response) => {
        console.log(response)
    })
})

// any function can be made into a promise using async keyword
// await can be used only inside an async function, letting them know, this function will be asynchronous
// async function fetchData(){
//     console.log(await endPoint1(true))
//     console.log(await endPoint2(true))
// }
//
// (() =>{
//     console.log("hello")
// })();
//
// (function(){
//     console.log("hello2")
// })();