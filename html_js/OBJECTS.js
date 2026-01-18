// let car = {
//     brand: 'Toyota',
//     model: 'Innova',
//     year: 2020,
//     specs: ['7 inch display', '120bhp', '1300cc', '15kmpl', 'Automatic'],
//     owner: {
//         name: 'Alice',
//         age: 35
//     },
//     start(){
//         console.log('the car has started')
//     },
//     firstService(){
//         return (this.year + 1)
//     },
//     afterYear: this.year + 1
//
// }

let car = {
    brand: "Toyota",
    model: "Innova",
    year: 2020,
    specs: ['7 inch display', '120bhp', '1300cc', '15kmpl', 'Automatic'],
    owner: {
        name: 'Alice',
        age: 35
    },
    getServiceYear(service_no){
        return (this.year + service_no)
    }
}
console.log(car.getServiceYear(3))

let obj = {
    name: 'Alice',
    getService(){
        return(this.name)
    }
}

let tax = {
    tax(){
        return 10;
    }
}
 car.__proto__ = tax // all the prototypes of tax is applied to car


//prototype itself is an object. It has the default methods that we can use on the object. if we check array we can see shift, unshift, push, pop
//
// let employee1 = {
//     tax(){
//         console.log('10% tax')
//     }
// }
//
// let employee2 = {
//     salary: 50000,
//     tax(){
//         console.log('20% tax')
//     }
// }
//
// employee2.__proto__ = employee1

// let obj = {
//     name: 'abc',
//     place: 'sadas'
// }
//
//
//
// obj1 = {}
// obj1[true] = 'hello'
// obj1[1] = 'hello'
// console.log(obj1)


//
// const obj = { a: 1, b: 2, c: 3 };
// let keys = Object.keys(obj)
// let values = Object.values(obj)
// let entries = Object.entries(obj)
//
// console.log("keys : ", keys)
// console.log("values : ", values)
// console.log("entries : ", entries)