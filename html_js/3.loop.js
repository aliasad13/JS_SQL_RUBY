// // 1
// // 1 2
// // 1 2 3
// // 1 2 3 4
// // 1 2 3 4 5
//
// let output2 = '';
// console.log(output2)
//
// for(i = 1; i <= 5; i++){
//     output2 += i + ''
//     let output1 = '';
//     for (let j = 1; j <= i; j++) {
//         output1 += j + ' ';
//     }
//     console.log(output1);
// }
//
// // 1 2 3 4 5
// // 1 2 3 4
// // 1 2 3
// // 1 2
// // 1
//
//
// let output4 = '';
// console.log(output4)
// for(i = 5; i >= 1; i--){
//     output4 += i + ''
//     let output3 = '';
//     for (let j = 1; j <= i; j++) {
//         output3 += j + ' ';
//     }
//     console.log(output3);
// }

// i = 1
// do{
//     ++i
//     console.log(i)
// }while(i < 1)

// let str = 'Hello Guys'
// let out = '';
// for (let helloGuy of str) {
//     out = out + helloGuy +','
// }
// console.log(out)

// obj = {
//     name: 'James',
//     class: 4,
//     age: 10,
//     place: "NY"
// }
//
// let new_array = [1,2,3,4,5,6]
// for (let value of new_array){
//     console.log(value)
// }

// let another_array = []
// new_array.forEach((value, index, array) => {
//     another_array.push(value * 3)
//     return another_array
// })
// console.log(another_array)

// let new_string = "hello how are you"
// let new_string_array = new_string.split('')
// let ii = new_string_array.map((value, index, array) =>  {
//     if(value !== ' '){
//         return value
//     }
// })
// console.log(ii.join(''))

function stringReverse(string){
    let stringArray = string.split('')
    let reversedArray = []
    let forInArray = []
    for(let i = stringArray.length - 1; i >= 0; i--){
        reversedArray.push(stringArray[i])
    }
    for(let k in stringArray){
        forInArray.push(k)
    }
    return {
        reversedArray: reversedArray,
        reversedString: reversedArray.join(''),
        forInArray: forInArray
    }
}
console.log(stringReverse("sup bro..!"))


function reverseString(string) {
    let reversed_array = []
    stringArray = string.split('')
    for (let i = string.length - 1; i >= 0; i-- ) {
        reversed_array.push(stringArray[i])
    }
    return reversed_array
}
console.log(reverseString('hello'))


// for (let keyValue in obj) {
//     console.log("key:",keyValue, " value:", obj[`${keyValue}`])
// }

//
// for(let i = 1; i<=5; i++){
//     let output = ''
//     for(let j=1; j<=i; j++){
//         output += j
//     }
//     console.log(output)
// }

// for (let i = 5; i >= 1; i--){
//     let output = ''
//     for(let j = 1; j <= i; j++){
//         if (j === i) {
//             let output2 = ''
//             for (let k = j; k <= 5; k++){
//                 output2 += String.fromCharCode(96 + k) + ''
//             }
//             output += output2
//         } else{
//         output += ' '
//         }
//     }
//     console.log(output)
// }


// let str = 'good afternoon'
//
// let out = ''
// for(let letter of str){
//     out += letter + ' '
// }
//
// console.log(out)
// let str1 = 'hello'
// let array = str1.split('')
// for(let element of array){
//     console.log(element)
// }
// console.log(array)

// obj = {
//     name: 'James',
//     class: 4,
//     age: 10,
//     place: "NY"
// }
//
// for (let key in obj){
//     console.log(obj[key])
// }

// a = [1,2,3,4]
// console.log(typeof(a))

// 1 1 2 3 5 8 13 21
//
// let currentNumber = 1
// let prevNumber = 1
// let nextNumber = 0
// let out = ''
// while(prevNumber <= 21){
//     out += prevNumber + ' '
//     nextNumber = prevNumber + currentNumber
//     prevNumber = currentNumber
//     currentNumber = nextNumber
// }
// console.log(out)



// for(let i = 1; i <= 5; i++){
//     let output = ''
//     for(let j = 1; j<=i; j++){
//         output += j
//     }
//     console.log(output)
// }
//
// for(let i = 5; i>=1; i--){
//     let output = ''
//     for(let j = i; j >= 1; j--){
//         output += j
//     }
//     console.log(output)
// }

// for(let i = 5; i >= 1; i--){
//     let output = ''
//     for(let j = 1; j <= i; j++){
//         if(j == i){output += j} else {output += ' '}
//     }
//     console.log(output)
// }

// let array = [1,2,3,4,5,6,7]
//
// let string = "hello"
//
// let string_array = string.split('')
//
// console.log(string_array)
//
// let output = ''
// // for (let number of string_array){
// //     output+=number
// // }
// reversed_array = []
// for(let i = string_array.length - 2; i >= 0; i-- ){
//     reversed_array.push(string_array[i])
// }
//
// console.log((string_array.join('') + reversed_array.join('')))

// reversed and space trimmed string
// text = " hello how are you "
//
// text_array =  text.split('')
// trimmed_array = text_array.filter((value) => value != ' ')
// trimmed_string = trimmed_array.join('')
// console.log(trimmed_string)
//
// let reversed_array = []
// for(let i = trimmed_array.length - 1; i >= 0; i--){
//     reversed_array.push(trimmed_array[i])
// }
//
// reversed_trimmed_string = reversed_array.join('')
// console.log(reversed_trimmed_string)

//
// string = 'how are you'
//
// sliced_part = string.slice(1,2) //start indx and end index
// string_array = string.split('')
// spliced_part = string_array.splice(1,2) //start indx and delete count
// console.log(sliced_part)
// console.log(spliced_part)
//
// console.log(string_array.indexOf('o'))


// const vowel = ['a', 'e', 'i', 'o', 'u']
// function vowelCounter(string){
//     let stringArray = string.split('')
//     let counter = 0
//     stringArray.forEach((value) => {
//         if (vowel.includes(value)){
//             counter++
//         }
//     })
//     return counter
// }
//
// console.log(vowelCounter('independence'))
//
//
// let string = 'hello'
// let slice_array = string.split('')
//
// console.log(string.slice(0,4))
// console.log(string.slice(-1))
// console.log(slice_array.slice(-1))
// slice_array.splice(0,2,'6', '7')
// console.log(slice_array)
// console.log(slice_array.push('r','e'))
// console.log(slice_array.pop()) // in ruby we can give how many we have to pop
// console.log(slice_array.toString())