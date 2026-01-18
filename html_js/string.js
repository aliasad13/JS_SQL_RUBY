// str = "abcdef"
// l = str.length
// index = str[0]
// console.log(l)
// console.log(index)


// s = ' hello How Are you '
// // console.log(s.toUpperCase())
// // console.log(s.toLowerCase())
// // console.log(s.trim())
//
//
// //  1. remove white spaces of the text and reverse words
//      console.log(s.indexOf('H'))
// words = s.split(' ')
// console.log(words)
// filteredWord = words.filter(word => word !== '');
// filteredWord = filteredWord.reverse()
// console.log(filteredWord)
// filteredWord = filteredWord.reverse().join('')
// console.log(filteredWord)
//
// // 2. reverse entire text
//
// splitWord = filteredWord.split('')
// console.log(splitWord)
// reverseSplitWord = splitWord.reverse()
// console.log(reverseSplitWord.join(''))

// let str = 'helloHowAreYou'
//
// console.log(str.slice(0,4))
// console.log(str.slice(5))

// let numbers = [1, 2, 3, 4, 5];
//
// // Remove 2 elements starting from index 2
// numbers.splice(1, 2);
// console.log(numbers); // Output: [1, 2]
//
// // Insert elements starting from index 2
// numbers.splice(2, 1, 3, 4, 5);
// console.log(numbers); // Output: [1, 2, 3, 4, 5]
//
// // Replace 2 elements starting from index 2
// numbers.splice(2, 2, 'three', 'four');
// console.log(numbers);


// let numbers = [1,2,3,4,5,6,7]
// b= numbers.splice(2,5)
// console.log(numbers);
// console.log(b);
// numbers.splice(1,1, 7,8,9)
// console.log(numbers);

// string1 = "hello"
// string2 = "hi"
// string = string1.concat(string2)
// stringAdd = string1 + string2
// console.log(string);
// console.log(stringAdd);

// string = 'hello how are you'
// // newStr =  string.replace('h', 'hello')
// newStr = string.split('')
// console.log(newStr);
// // newStr.forEach((letter,index) => {
// //     if (letter === 'o'){
// //        newStr[index] = 'x'
// //     }
// // })
// for(i=0; i<=newStr.length; i++){
//     if(newStr[i] === ' '){
//         newStr[i] = ''
//     }else if(newStr[i] === 'o'){
//         newStr[i] = 'x'
//     }
// }
// console.log(newStr.join(''));

string = 'where are you?'
index = string.charAt(1)
console.log(index);