// function sum(a,b){
//     return a + b ;
// }
//
// function difference(a,b){
//     let c = a > b ? a - b : b - a
//     return c
// }
//
// function calculator( a, b, func){
//     return func(a, b)
// }
//
// console.log(calculator(1,  2, sum))  // when a function is passed as a callback, always make sure it is passed as a reference. sum() means, we are
//                                             // we are asking JS to execute the function and take the result, but the result is not the thing we
//                                             //should be passing into function calculator, we should be taking the function sum and hence we use sum instead of Sum


// callBack hell

// function getData(n, getNextData){
//      setTimeout(() => {
//           console.log(n)
//           if (getNextData){
//                getNextData();
//           }
//      }, 1000)
// }
//
// getData(1, () => {
//      getData(2)
// })

// function getData(n, getNextData){
//      console.log(n);
//      setTimeout(() => {
//           if (getNextData){
//                getNextData();
//           }
//      }, 1000)
// }
// getData("1", () => {
//      getData("2", () => {
//           getData("3")
//      })
// })


// function getData(n, nextFunction){
//     console.log(n)
//     setTimeout(() => {
//         if(nextFunction){
//             nextFunction();
//         }
//     }, 1000)
// }

// getData(1,() => {
//     getData(2, () => {
//         getData(3, () => {
//             4
//         })
//     })
// })


function getData(n, nextFunction){
    setTimeout(() => {
        console.log(n)
       if (nextFunction){
           nextFunction();
       }
    }, 1000)
}

getData(1, () => {
    getData(2, () => {
        getData(3)
    })
})
