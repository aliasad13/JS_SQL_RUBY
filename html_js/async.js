////SetInterval

// let seconds = 1
// let maxSeconds = 5
//
// function updateTimer(){
//     console.log(seconds)
//     if(seconds >= maxSeconds){
//         clearInterval(timer);
//     }else{
//         seconds++
//     }
// }
//
// const timer = setInterval(updateTimer, 1000)


//setTimeout
//
// function hello(){
//     console.log('hello')
// }
//
// setTimeout(hello, 1000)
console.log("me now")
setTimeout(() => console.log('me after 1s'), 1000)

const abc = () => {
    console.log('Hello after 2 s')
}

setTimeout(abc, 2000)  // if we call abc() here, it is asking it to execute there itself,
// whenever a function is passed as  a callback, it should be a reference and not immediate execution.

