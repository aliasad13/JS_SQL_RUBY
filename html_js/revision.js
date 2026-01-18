// function example(){
//     let success = true
//     if (success){
//         let j = 10;
//         var i = 1
//         var i = 2
//         console.log("from inside the block", i)
//     }
//     console.log("from outside the block", i)
//     console.log("let from outside the block", j) // j is not defined
//
// }
//
// example()

//  let i = [1,2,3,4,5,6]
//  let j = 1
//  let k = 'a'
//  let l = {
//     name: 'Johnas',
//      place: 'london',
//      age: 20
//  }
// console.log(typeof(i))
// console.log(typeof(j))
// console.log(typeof(k))
// console.log(typeof(l))

for(let i =1; i <= 10; i++){
    if(i % 3 === 0){
        console.log(i)
    }
}

// for (let i = 5; i >= 1; i--){
//     let output1 = ""
//     for (let j = 1; j <= i; j++){
//         output1 += String.fromCharCode(96 + j) + ' '
//
//     }
//     console.log(output1)
// }

// for (let i = 1; i <= 5; i++){
//     let output1 = ""
//     for (let j = 1; j <= i; j++){
//         output1 += j + " "
//
//     }
//     console.log(output1)
// }
// for (let i = 5; i >= 1; i--){
//     let output1 = ""
//     for (let j = 1; j <= i; j++){
//         output1 += j + " "
//
//     }
//     console.log(output1)
//
// }

//
// let string = "hello everyone"
// output = ""
// for (let letter of string){
//     output += letter + ","
// }
// console.log(output)


// let array = [1,2,3,4,5]
// let obj = {
//     name: 'abc',
//     place: 'NY',
//     age: 20
// }
//
// output = ""
// for (let element in obj){
//     output += element + ","
// }

// console.log(output)


let string = " hello sir,  how are you "
let stringArray = string.split('')
let a = stringArray.filter((value) => value !== ' ')
console.log(a.reverse().join(''))
console.log(string.replace(' ', ''))
console.log(string.slice(0,3))
a.splice(0,3, 2,3,4,5)
console.log(a)



// let string = 'hello'
// string.slice(0,1)
// console.log(string) //hello
// // string is immutable in JS
// //
//
// let array = [1,2,3,4,5,5,3,4]
// // array.push(12)
// // array.pop()
// // newArray = array.toString()
// // // array1 = [2,3,4]
// // // let newArray = array.concat(array1)
// // console.log(array)
// // console.log(newArray)
// let newArray = [...new Set(array)]
// console.log(newArray)

// //
// // console.log(string.length)
// // console.log(string[2])
// // console.log(string.trim())
// // console.log(string.toLowerCase())
//
// let split_array = string.split('')
// let a = ''
//      split_array.forEach((value, index, array) => {
//    if(value === 'o'){array[index] = 'a'}else if(value === ' '){array[index] = ''}
// })
// console.log(split_array.join(''))


//
// // remove white spaces and reverse
// let splitString = string.split(" ")
// console.log(splitString)
// let sentence = ""
// let trimmedWord = splitString.reverse().map((word) => {
//     if (word !== " "){sentence += word}
// })
// console.log("sentence ", sentence)
// console.log(trimmedWord.join(""))

// reverse every letter of the word

// let letters = string.split("")
// letters = letters.reverse()
//
// // let reversedWord = letters.filter((letter) => {
// //     return letter !== ' '
// // })
//
// let reversedWord = letters.filter(letter => letter !== " ").filter((letter) => letter != ",")
// console.log(reversedWord.join(""))




// SPLICE

// let array = [1,2,3,4,5]
// let string = "independence"
// // console.log(array.slice(0,3))
// // console.log(string.slice(0,3))
// //   string = string.split("").splice(0, 2)
// array1 = string.split("")
// console.log(array1) // noting happened to strnig => string is immutable
// a = array1.splice(2, 4, '1', '2', '3')
// console.log(array1)
// console.log(a)


// /Concat/
//
// string1 = "hello"
// REPLACE //

// string1 = 'hello hello hello'
//  console.log(string1.replace('h', 'for'))

// //replce e with x and d with x
// let string = 'independenceday'
//
// let stringArray = string.split("")
//
// // stringArray.forEach((letter, index, array) => {
// //     if (letter === 'e'){
// //         array[index] = "x"
// //     }else if(letter === 'd'){
// //         array[index] = 'o'
// //     }
// // })
//
// let index = 0;
// for (const letter of stringArray) {
//     console.log(letter, index, stringArray);
//     if (letter === 'e'){
//         stringArray[index] = "x"
//     }else if(letter === 'd'){
//         stringArray[index] = 'o'
//     }
//     index++;
// }
//
// console.log(stringArray.join(""))

// string = 'good morning'
// console.log(string.charAt(2))


// array = [1,2,3,4,5,6,7,8]
// array.push(9,10,11)
// array.pop()
// array.unshift('a', 'b', 'c' )
// array.shift()
// //shift * pop => smaller ones together
// //unshift * push => big ones together
//
// string = 'abc'
// string.concat('def')
// console.log(string)
//
// //strings are immutable, operations on string wont change the original string
//
//
// console.log(array)
//
// array1 = [1,2,3]
// array2 = [4,5,6]
// array3 = array1.concat(array2)
// array4 = [1,4,3,2,1,4,5,6,7,5]
// console.log ("array3 : ", array1.concat(array2))
// console.log ("indexOF : ", array4.indexOf(5))
// console.log ("lastindexOF : ", array4.lastIndexOf(5))
// console.log ("array4 : ", [...array1, ...array2]) // spread the elements of the array to this array


// array = [1,2,3,4,5,6]
// ar2 = array.map((el) => el*2)
// array.forEach((el, index) => {
//     array[index] = el*2
// })
// console.log("ar2 ", ar2)
// console.log("array ",array)


// SORT IN ARRAY

// array = [-1,-2, 1, 0, 4, -6]
//
// let array1 =  array.sort((a,b) => a-b)
// // -1 --2 = 1 => +ve implies -1 > -2 => -1 moves to right of -2
// // [-2, -1, 1, 0, 4, -6]
//
// // since there was a change, sorting starts from beginning, -2 < -1, so no change, onto next -1 and 1
//
// //-1 - 1 = -2 => -ve => -1 < 1 => -1 stays left of 1
// // [-2, -1, 1, 0, 4, -6]
//
// //0 - 1 = -1 => -ve => 1 > 0 => 1 moves to right of 0
// // [-2, -1, 0, 1, 4, -6]
//
// // 1 - 4 => -ve => 1 and 4 stays right there
// // [-2, -1, 0, 1, 4, -6]
//
//
// // 4 - (-6) = +ve => 4 moves to right of -6
// //     [-2, -1, 0, 1, -6, 4]
//
// //now the process continues from the start until -6 reaches left end and no more are left
//
//
// console.log(array1)
// console.log(Array.isArray(array1))


// const function1 = (a,b) => {
//     console.log('hello'+a+b)
// }
//
// function1('1', '2')


//Program to find the no. of vowels in a word
//
// const vowels = ['a', 'e', 'i', 'o', 'u',]
//
// const vowelCounter = (word) => {
//     let i = 0
//     let wordArray = word.split("")
//     wordArray.forEach((letter) => {
//         if(vowels.includes(letter)){
//             i++
//         }
//     })
//     return i;
// }
//
// const counter = (l) => {}
//
// console.log(vowelCounter('elephant'))


//
// const abc = () => {
//     return ('hello, how are you')
// }
//
// const greeting = (callBackFunction) => {
//     return callBackFunction() // this is the right way
// }
//
// console.log(greeting(abc))

// let array = [1,2,3,4,5,6]
// function printValue(a){
//     console.log(a)
// }
//
// array.forEach((element) => printValue(element))

// let array = [1,2,3,4,5,6]
// array.forEach(function printValue(a){
//     console.log(a)
// })

// right wway of call back

// function abc(){
//     return ('hello')
// }
//
// function def(callBack){
//     return callBack(); // right way, use () => execute => here, not in argument
// }
//
// console.log(def(abc))


//reduce
//  array = [1,2,3,4,5]
// let a = 0
// newArray = array.reduce((previousValue, currentValue) => {
//     // return previousValue + currentValue
//
//     a = previousValue > currentValue ? previousValue :currentValue
//     return a
// })
//
// console.log(newArray)

// fibonacci series
//0 1 1 2 3 5 8 13 21
// lets say 2 is the current no
// then 1 is prev number and 3 is next number
// nextNumber = prevNo + currentNo => 3

// in the next step, 3 is the current number => currentNumber = nextNo
// 2 is the prev number and 5 is the next number

// so prevNumber = CurrentNo
// CurrentNumber = nextNo


// let output = ''
// let currentNo = 1
// let prevNo = 0
// let nextNo = 0
//
// while(prevNo <= 21){
//     output += prevNo + " "
//     nextNo = currentNo + prevNo // 1
//     prevNo = currentNo
//     currentNo = nextNo          // 1
// }
// console.log(output)

// let checkBox = $('#checkbox')[0]
// console.log(checkbox.closest('div')) //div id="button" style="margin-top: 20px;">


// on clicking the button or pressing enter, add or remove a div with text ??? and also clicking on the check box, add or disable the button
// let button = $('#button1')[0]
// let box = $('#box')[0]
// let checkbox = $('#checkbox')[0]
// let childPresent = false
// let buttonEnabled = true
//
// checkbox.onclick = () => {
//     if (checkbox.checked){
//         buttonEnabled = false
//         button.disabled = true
//     }else{
//         buttonEnabled = true
//         button.disabled = false
//     }
// }
//
//
// const addRemoveChild = () => {
//     if(childPresent === false){
//         childPresent = true
//         let a = document.createElement('div')
//         a.id = 'newChild'
//         a.innerText = '????'
//         box.appendChild(a)
//         box.style.backgroundColor = 'red'
//     }else{
//         childPresent = false
//         let child = $('#newChild')[0]
//         if(child){box.removeChild(child)}
//         box.style.backgroundColor = 'green'
//
//     }
// }
// button.addEventListener('click', () => addRemoveChild())
// document.addEventListener('keypress', (e) => {
//     if (e.key === 'Enter'){
//         addRemoveChild()
//     }
// })



// class Car{
//     constructor(car, year) {
//         this.carName = car
//         this.year = year
//     }
//     engine(car){
//         if (car === 'Innova'){
//             return 'engine 1'
//         }else if(car === 'Fortuner'){
//             return 'engine 2'
//         }else{
//             return 'engine 3'
//         }
//     }
//
//     engine2(){
//         if (this.carName === 'Innova'){
//             return 'engine 1'
//         }else if(this.carName === 'Fortuner'){
//             return 'engine 2'
//         }else{
//             return 'engine 3'
//         }
//     }
//
//     carModel(){
//         return (this.carName + "-" + this.year)
//     }
// }
//
// let car1 = new Car('Innova', '2017')
// let car2 = new Car('Fortuner', '2024')


// class Toyota{
//     constructor(modelName) {
// this.toyotaModel = modelName
//     }
//
//     reliability(){
//
//     }
//
//     durability(name){
//         return name + " car has score 5 stars in safety"
//     }
//
//     resale(){
//
//     }
//
//     mileage(){
//         return "usually give good mileage"
//     }
// }
// let car1 = new Toyota()
//
// class Fortuner extends Toyota{
//
//     constructor(name, year) {
//         super(name + " " + year);
//         this.modelName = name + " " + year
//     }
//     performance(){
//         return "good performance"
//     }
//     mileage() {
//         return 'fortuner is an exception to mileage'
//     }
//     safety(){
//         return super.durability(this.modelName)
//     }
//
// }
//
// let car2 = new Fortuner('Fortuner','2023')


// create a timer for 30s

// let count = 0
// const maxCount = 30
//
// function counter(){
//     if(count >= maxCount){
//         clearInterval(timer)
//     }else{
//         count++
//     }
//     let timerDiv = document.createElement('div')
//     timerDiv.id = 'timer'
//     $('.container')[0].appendChild(timerDiv)
//     $('#timer')[0].innerText = count.toString()
// }
//     const timer = setInterval(counter, 1000)

//
// function getData(n, getNextData){
//     setTimeout(() => {
//         console.log(n)
//         if(getNextData){
//             getNextData()
//         }
//     }, 1000)
// }
//
// function hello(){
//     setTimeout(() => {
//         console.log('hello')
//     }, 1000)
// }
//
//
// // we want to execute each function 1s after the last one, so
//
// getData(1, () => {
//     getData(2, () => {
//         hello()
//     })
// })
// // this is called callback hell or nested callbacks



//Promises and promise chaining => a bit easier syntax, but we can use .then and .catch,. then and .catch waits for the response promise to settle
// let response_object = {
//     name: 'One Piece',
//     rating: 9.5,
//     writer: 'Eichiro Oda'
// }
// let response_object2 = {
//     name: 'Naruto',
//     rating: 9.5,
//     writer: 'Kishimoto'
// }
// let response_object3 = {
//     name: 'Attack On Titan',
//     rating: 9.5,
//     writer: 'Hajime Isayama'
// }
//
// function getData(){
//     let success = true
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success){
//                 resolve(response_object)
//             }else{
//                 reject("Anime not found")
//             }
//         }, 1000)
//     })
// }
//
// function getData2(n, getNextData){
//     let success = true
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success){
//                 resolve(response_object2)
//             }else{
//                 reject("Anime not found")
//             }
//         }, 1000)
//     })
// }
//
// getData(1)
//     .then((response) => {
//     console.log(response)
//         getData2()
//             .then((response1) => {
//                 console.log(response1)
//         }).catch((error1) => console.log(error1))
// }).catch((error) => console.log(error))



//ASYNC AWAIT

// function getData1(status){
//     let success = status
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success){
//                 resolve(response_object)
//             }else{
//                 reject("response couldn't be fetched")
//             }
//         },1000)
//     })
// }
//
// function getData2(status){
//     let success = status
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success){
//                 resolve(response_object2)
//             }else{
//                 reject("response couldn't be fetched")
//             }
//         },1000)
//     })
// }
//
// function getData3(status){
//     let success = status
//     return new Promise((resolve, reject) => {
//         setTimeout(() => {
//             if (success){
//                 resolve(response_object3)
//             }else{
//                 reject("response couldn't be fetched")
//             }
//         },1000)
//     })
// }
//
// async function processData(){
//     try {
//     console.log(await getData1(true))
//     console.log(await getData2(true))
//     console.log(await getData3(false))
// }catch(error){
//     console.log(error)
// }
// }
//
// processData()


// const hello = (function(){
//     console.log("Hello")
// })();