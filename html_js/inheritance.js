class Toyota{

    constructor(name) {
        this.modelName = 'Toyota' + name
    }

    reliability(){
        return 'this car is reliable'
    }

    safety(stars){
        return `${this.modelName} has a ${stars} star rating`
    }

    resaleValue(){
        return 'this car has high resale value'
    }

    resaleValue(){
        return 'overriden resale value'
    }

    mileage(){
        return 'the car has pretty good mileage'
    }
}

let innova1 = new Toyota();

class Fortuner extends Toyota{

    constructor(name) {
        super(name);
        this.carName = name
    }

    performance(){
        return 'the car id high performance'
    }

    suv(){
        return 'the car is an SUV'
    }

    mileage() {
        return 'mileage is not good for fortuner';
    }

    crashTest(stars){
        return super.safety(stars)
    }
}

let fortuner1 = new Fortuner(' fortuner 2021')