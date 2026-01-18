// function newFunction(a){
//     return "ny name is " + a;
// }
//
// console.log(newFunction('jacob'))

// const myFunction = (name, place) => {
//     return ('My name is ' + name + ' and my place is ' + place)
// }
// console.log(myFunction('Jake','London'))

// create a function to  count the number of vowels in a word

// const vowels = ['a','e','i','o','u']
// let i = 0;
//
// const vowelChecker = word => {
//     let wordArray = word.split('');
//     wordArray.forEach(word => {
//         if (vowels.includes(word)){
//             i++
//         }
//     })
//     return i
//
// }
// console.log(vowelChecker("independence"))


// const vowels = ['a','e','i','o','u']
//
// function vowelCounter(parameter){
//     let count = 0
//     let modified_word = parameter.toLowerCase()
//     let word_array = modified_word.split('')
//     word_array.forEach((letter) => { // for each always takes in another function as the argument. so forEach is a higher order function
//         if (vowels.includes(letter)){
//             count += 1;
//         }
//     })
//     return count
// }
//
// console.log(vowelCounter('argument'))

(function hello(){
    console.log("hello")
})();

