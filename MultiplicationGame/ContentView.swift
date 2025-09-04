import SwiftUI

struct SubheaderText: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.largeTitle)
            .fontWeight(.semibold)
            .padding(.top, 20)
    }
}

struct CustomAlert: View {
    var title: String
    var message: String
    var onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(message)
                .font(.title2)
                .multilineTextAlignment(.center)

            Button(action: onDismiss) {
                Text("OK")
                    .font(.title2)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding(30)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(radius: 20)
        .padding()
    }
}


struct QuestionPicker: View {
    @Binding var selection: Int
    let options = [5, 10, 20]
    
    var body: some View {
        HStack(spacing: 12) {
            ForEach(options, id: \.self) { option in
                Button(action: {
                    selection = option
                }) {
                    Text("\(option)")
                        .font(.title2)
                        .fontWeight(.medium)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(selection == option ? Color.black : Color.gray.opacity(0.60))
                        .cornerRadius(8)
                }
                .foregroundColor(selection == option ? .white : .primary)
            }
        }
    }
}


struct ContentView: View {
    @State private var numberOfQuestions = 5
    @State private var firstMultiple = 1.0
    @State private var secondMultiple = 1.0
    @State private var firstNumber = 1
    @State private var secondNumber = 1
    @State private var correctAnswer = 1
    @State private var gameStarted = false
    @State private var gameEnd = false
    @State private var resetBanner = "| Game Over |"
    @State private var currentQuestion = 1
    @State private var correctAnswers = 0
    @State private var answers: [Int] = []

    var body: some View {
        if(!gameStarted){
            ZStack{
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.75, blue: 0.2),
                        Color(red: 1.0, green: 0.2, blue: 0),
                        Color(red: 1.0, green: 0.75, blue: 0.2)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                VStack{
                    VStack(alignment: .center, spacing: 15){
                        Text("MULTIPLICATION")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("GAME")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        SubheaderText(text: "Number of \nQuestions")
                        QuestionPicker(selection: $numberOfQuestions)
                        SubheaderText(text: "First Multiple")
                        Text("Value: \(Int(firstMultiple))").font(.system(size: 35))
                        Slider(value: $firstMultiple, in: 1...12, step: 1)
                        SubheaderText(text: "Second Multiple")
                        Text("Value: \(Int(secondMultiple))").font(.system(size: 35))
                        Slider(value: $secondMultiple, in: 1...12, step: 1)
                        Spacer()
                        Button(action: startGame) {
                            Text("Start Game")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(.ultraThinMaterial)
                                .cornerRadius(12)
                                .shadow(radius: 5)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(60)
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .ignoresSafeArea()
            }
        }
        else{
            ZStack{
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.75, blue: 0.2),
                        Color(red: 1.0, green: 0.2, blue: 0),
                        Color(red: 1.0, green: 0.75, blue: 0.2)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                VStack{
                    VStack(alignment: .center, spacing: 15){
                        Text("MULTIPLICATION")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("GAME")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        SubheaderText(text: "Question \(currentQuestion)/\(numberOfQuestions)")
                        SubheaderText(text: "What is \(firstNumber) * \(secondNumber)?")
                        VStack {
                            ForEach(answers, id: \.self) { answer in
                                Button(action: {
                                    selectedAnswer(input: answer)
                                }) {
                                    Text("\(answer)")
                                        .padding(30)
                                        .font(.title)
                                        .frame(maxWidth: .infinity)
                                        .background(Color.black.opacity(0.7))
                                        .foregroundColor(.white)
                                        .cornerRadius(8)
                                }
                            }
                        }

                    }
                    .padding(60)
                    .cornerRadius(16)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .ignoresSafeArea()
                }
                if gameEnd {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()

                    CustomAlert(
                        title: resetBanner,
                        message: "You got a score of \(correctAnswers)/\(numberOfQuestions)",
                        onDismiss: { resetGame() }
                    )
                }
            }
        }
    }
    
    func startGame() {
        gameStarted = true
        firstNumber = Int.random(in: 1...Int(firstMultiple))
        secondNumber = Int.random(in: 1...Int(secondMultiple))
        correctAnswer = firstNumber * secondNumber
        answers = generateAnswers(for: correctAnswer)
    }
    
    func resetGame() {
        firstMultiple = 1
        secondMultiple = 1
        currentQuestion = 1
        correctAnswers = 0
        gameStarted = false
        gameEnd = false
    }
    
    func selectedAnswer(input: Int){
        if(input == correctAnswer){
            correctAnswers += 1
        }
        print("Just did Question: \(currentQuestion)")
        if(currentQuestion == numberOfQuestions){
            print("Game Over")
            print("Score: \(correctAnswers)")
            gameEnd = true
        }
        else{
            currentQuestion += 1
            firstNumber = Int.random(in: 1...Int(firstMultiple))
            secondNumber = Int.random(in: 1...Int(secondMultiple))
            correctAnswer = firstNumber * secondNumber
            answers = generateAnswers(for: correctAnswer)
        }
    }
    
    func generateAnswers(for product: Int) -> [Int] {
        var set: Set<Int> = [product]
        while set.count < 4 {
            let wrong = product + Int.random(in: -5...5)
            if wrong != product && wrong > 0 {
                set.insert(wrong)
            }
        }
        return Array(set).shuffled()
    }
}

#Preview {
    ContentView()
}
