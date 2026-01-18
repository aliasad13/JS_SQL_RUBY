// // class carFactory{
// //
// //     constructor(name, country) {
// //         this.factoryName = name || 'No name given'
// //         this.countryOfOrigin = country || null
// //     }
// //
// //     engine(car){
// //         console.log(this.factoryName)
// //         if (car === 'innova') {
// //         return "v2 engine"
// //         }else if (car === 'fortuner'){
// //             return 'v3 engine'
// //         }else{
// //             return 'v engine'
// //         }
// //     }
// //
// //     paintJob(color){
// //         return "car has been painted " + color
// //     }
// //
// //     body(){
// //         return "creating car body"
// //     }
// //
// // }
// //
// // let innova = new carFactory('Toyota', 'Japan');
// // // in console call using innova.body()    => never forget () as we are calling functions
// // // innova.paintJob('blue') => 'car has been painted blue'
// //
// // let fortuner = new carFactory('Toyota', 'Japan');
// // let swift = new carFactory('Suzuki', 'Korea');
//
//
class CarFactory{
    constructor(name, country, year){ // def initialize
        this.factoryName = name  //this.factoryName is same as declaring attributes in a ruby class, ie, @factory_name = name
        this.countryOfOrigin = country
        this.builtYear = year
    }

    engine(){
        if (this === innova) {
        return "v2 engine"
        }else if (this === fortuner){
            return 'v3 engine'
        }else{
            return 'v engine'
        }
    }

    paintJob(color){
        return "car has been painted " + color
    }

    body(){
        return "creating car body"
    }

    carDetails(){
        return `${this.factoryName} - ${this.countryOfOrigin} - ${this.builtYear}`
    }

}

//
// class Suzuki extends CarFactory{
//     constructor() {
//         super();
//     }
//
//     paint(color){
//         return super.paintJob(color);
//     }
// }
//
// brezza = new Suzuki('a', 'b', 'c')
//
//
// class Toyota extends CarFactory{
//     constructor(year) {
//         super();
//         this.factoryName = "Toyota"  //this.variable => @variable => attributes of class
//         this.builtYear = year
//         this.countryOfOrigin = 'Japan'
//     }
//
//     body(){
//         return "building body for Toyota";
//     }
//
//     paintJob(color) {
//         return `Toyota ${super.paintJob(color)}`;
//     }
//
// }
//
innova = new CarFactory('Toyota', 'Japan', '1869')
console.log(innova)
// innova1 = new Toyota( '1869') //Toyota{factoryName: 'Toyota', countryOfOrigin: 'Japan', builtYear: '1869'} => attributes
// //innova1.carDetails() => 'Toyota - Japan - 1869'
//
