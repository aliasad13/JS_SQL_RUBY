let arr = [1,2,3,4,5]
let mulArray = arr.map((val, index, arr) => {
    return [val*2, index]
})
console.log(mulArray)