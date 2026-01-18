// let arr = [1,2,3,4]
// let sum = arr.reduce((res, cur) => {
//     console.log("res" + res, "curr" + cur)
//     return res + cur
// })

// let arr = [1,10,30,25, 28, 13, 18, 40, 38, 25, 23]
// let currentLargest = arr[0]
// let largestNumber = arr.map((val, idx, arr) => {
//          if (val > currentLargest ){
//              currentLargest = val
//          }
//     return currentLargest
//
// })
// console.log(largestNumber[largestNumber.length-1])

// let largest = arr.reduce((prev, current) => {
//     return prev > current ? prev : current
// })
// console.log(largest)

// let arr = [-1, -20, -30, 1, 10, 30, 25, 28, 13, 18, 40, 38, 25, 23]
// let sortedArray = arr.sort()
// let largest = sortedArray[0]
// console.log(largest)
// console.log(sortedArray)


let count = 0
const timeFunction = () => {
    if(count <= 10){
        console.log(count)
        count++
    }else{
        clearInterval(timer)
    }
}
const timer = setInterval(timeFunction, 1000)