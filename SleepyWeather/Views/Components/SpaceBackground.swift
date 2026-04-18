import SwiftUI

struct StarData: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let size: CGFloat
    let baseOpacity: Double
    let twinkleSpeed: Double
    let twinklePhase: Double

    static func generate(count: Int = 180) -> [StarData] {
        (0..<count).map { _ in
            StarData(
                x: CGFloat.random(in: 0...1),
                y: CGFloat.random(in: 0...1),
                size: CGFloat.random(in: 1...2.8),
                baseOpacity: Double.random(in: 0.25...0.9),
                twinkleSpeed: Double.random(in: 0.4...1.8),
                twinklePhase: Double.random(in: 0...(2 * .pi))
            )
        }
    }
}

struct SpaceBackground: View {
    let stars: [StarData]

    var body: some View {
        ZStack {
            deepSpaceGradient
            nebula1
            nebula2
            nebula3
            starField
        }
        .ignoresSafeArea()
    }

    private var deepSpaceGradient: some View {
        LinearGradient(
            colors: [
                Color(red: 0.02, green: 0.02, blue: 0.09),
                Color(red: 0.04, green: 0.03, blue: 0.13),
                Color(red: 0.07, green: 0.04, blue: 0.19),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    private var nebula1: some View {
        RadialGradient(
            colors: [
                Color(red: 0.28, green: 0.06, blue: 0.48).opacity(0.40),
                .clear,
            ],
            center: UnitPoint(x: 0.15, y: 0.22),
            startRadius: 0,
            endRadius: 320
        )
    }

    private var nebula2: some View {
        RadialGradient(
            colors: [
                Color(red: 0.06, green: 0.16, blue: 0.58).opacity(0.28),
                .clear,
            ],
            center: UnitPoint(x: 0.82, y: 0.72),
            startRadius: 0,
            endRadius: 380
        )
    }

    private var nebula3: some View {
        RadialGradient(
            colors: [
                Color(red: 0.00, green: 0.32, blue: 0.42).opacity(0.16),
                .clear,
            ],
            center: UnitPoint(x: 0.60, y: 0.10),
            startRadius: 0,
            endRadius: 260
        )
    }

    private var starField: some View {
        TimelineView(.animation) { timeline in
            Canvas { context, size in
                let time = timeline.date.timeIntervalSinceReferenceDate
                for star in stars {
                    let twinkle = 0.45 + 0.55 * sin(time * star.twinkleSpeed + star.twinklePhase)
                    context.opacity = star.baseOpacity * twinkle
                    context.fill(
                        Path(ellipseIn: CGRect(
                            x: star.x * size.width - star.size / 2,
                            y: star.y * size.height - star.size / 2,
                            width: star.size,
                            height: star.size
                        )),
                        with: .color(.white)
                    )
                }
            }
        }
    }
}
