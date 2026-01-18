// a = [1,2,3,4,5]
// a.push(7,8,9)
// console.log(a)
// b = a.pop()
// console.log(a) // removes last one => 9
// console.log(b) // 9
// console.log(a.toString()) // 9
// a.shift()
// console.log(a)
// a.unshift(9,7,6)
// console.log(a)

//
// let a = [1,2,3,4,5,6,7,8,9]
// let b = a
// a.splice(2,4, 4,9,0,4)
// b.splice(2,4)
// console.log(a)
// console.log(b)

// a = ['a','b','c','d','d','c','b','a']
// console.log(a.indexOf('b'))
// console.log(a.lastIndexOf('b'))
// console.log(a.includes('b'))

// a= [1,2]
// a = "good morning"
// // console.log(a.join(''))
// console.log(a.split(''))

let a = [1,2,3,4,5,6,7,8,9]
// let b = a.map((el) => {
//      return el*2  // dont forget that while using () => {} return must be used
// } )
// console.log(b)
let c = a.filter((el) => {
    return el !== 6
})
console.log(c)

let d = a.filter((val) => {
    return val !== 5
})
console.log(d)

// console.log(Array.isArray(a))

// function printNumbers(...numbers){
//     array = [5,4,5,6]
//     console.log([...numbers, ...array])
// }
// let n = 1
//
// printNumbers(1,2,3,4,5)

// let a = [1,2,3,4,5,2,4,5,6,6,7,8,9,8,8,7,1,2,9]
// // let b =[ ...new Set(a)]
// let c = a.filter((value, index, array) => array.indexOf(value) == index ) // index of provides the first index and last index of provides the last index. array.lastIndexOf
// // let c = a.map((value, index, array) => {
// //     if(array.indexOf(value) == index){
// //         return value
// //     }else{return ''}
// // } )
// // b = b.sort((c,d) => d-c)
// // console.log(b)
// // let e = a.filter((value, index, array) => a.indexOf(value) !== index)
// a.unshift(2)
// a.shift()
// console.log(a)
// console.log(c.sort((a,b) => b - a))

// a.sort().forEach((value, index, array) => {
//         if (array[index - 1] === array[index] || array[index + 1] === array[index]){
//             array.splice(index,1)
//         }
// })
// console.log("a", a)
// console.log()
// c = a.slice(0, 5)
// console.log("c",c)
// console.log("a afetr slice",a)
//
//
// console.log()
// b = a.splice(0, 5)
// console.log("b", b)
//
// console.log("a", a)
// console.log()

// let array = [1,2,3,4,5]
// // let result = 0
// // let newArray = array.reduce((result, next) => {
// //      console.log(`result: ${result} - next: ${next}`)
// //      return result + next
// // })
//
// // console.log(newArray)
//
// // let palindrome2 = array.join('').concat(array.slice(0, -1).reverse().join(''))
// // let palindrome = array.slice(0, 1) // [1]
// // let palindrome1 = array.slice(0, -1) // [1,2,3,4]
// // console.log(palindrome2)
// // console.log(palindrome)
// // console.log(palindrome1)
// // console.log(array)
//
// for(let element in array){
//     console.log(element) // 1,2,3,4,5 => indexes => in is used for objects and it gives the keys of the object, if we take the elements of an array as object, their index is the key and element is the value
// }
// for(let element in array){
//     console.log(element) // 1,2,3,4,5 => indexes => in is used for objects
// }


// let array = [{name: 'product1', productInfo: 'product1Info'}, {name: 'product2', productInfo: 'product2Info'}]
//
// function removeObject(elementName){
//     array.forEach((value, index, array) =>  {
//         if (value.name == elementName){
//             array.splice(index, 1)
//         }
//     })
//     return array
// }
//
// console.log(removeObject('product1'))

newArray = [1,2,3,4]
console.log(newArray.toString())
