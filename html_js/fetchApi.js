const URL = "https://cat-fact.herokuapp.com/facts"
const factPara = $('#cat-facts')[0]
const button = $('#get-facts')[0]


// async function getData(){
//
//     try {
//         console.log('gettingData................')
//         let response = await fetch(URL);
//         console.log('response', response)
//         let data = await response.json()
//         console.log(data[0].text)
//         let fact = data[0].text
//         console.log(factPara)
//         factPara.innerText = fact
//
//     }catch (error){
//         console.log(error)
//     }
//
// };

// function getFacts(){
//     fetch(URL)
//         .then((response) => {
//             return response.json();
//         })
//         .then((jsdata) => {
//             console.log(jsdata)
//             factPara.innerText = jsdata[2].text;
//         })
// }

// button.addEventListener('click', getFacts)
