//  ContentView.swift
//  SpecialistApp
//  Created by Weeraphot Bumbaugh on 8/4/25.
import SwiftUI

// MARK: - Hex Color Extension
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Model
struct Specialist: Identifiable {
    let id = UUID()
    let name: String
    let speciality: String
    let salaryRange: String
    let rating: Double
    let imageName: String
}

// MARK: - View
struct ContentView: View {
    @State private var searchText: String = ""

    let purpleBackground = Color(hex: "8B3DFF")
    let darkCard = Color(hex: "280B31")
    let categoryColor = Color(hex: "8926D5")

    let categories = [
        ("eye", "Lashes"),
        ("hand.raised", "Nails"),
        ("eyebrow", "Brows"),
        ("wind", "Hair")
    ]

    let specialists = [
        Specialist(name: "Mike Tyson", speciality: "Lashes", salaryRange: "$50 - $100", rating: 4.8, imageName: "person.circle"),
        Specialist(name: "Dog Doggo", speciality: "Hair", salaryRange: "$60 - $120", rating: 4.6, imageName: "person.circle"),
        Specialist(name: "Asahi SuperDry", speciality: "Brows", salaryRange: "$70 - $110", rating: 4.7, imageName: "person.circle")
    ]

    var body: some View {
        ZStack(alignment: .top) {
            // MARK: - Full BG Layer
            purpleBackground
                .ignoresSafeArea()
                .frame(height: 500)

            ScrollView {
                VStack(spacing: 0) {
                    // MARK: - Header
                    VStack(spacing: 20) {
                        Text("Find Your\nBeauty Specialist!")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)

                        ZStack(alignment: .leading) {
                            if searchText.isEmpty {
                                Text("Find a speciality...")
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal, 16)
                            }
                            TextField("", text: $searchText)
                                .padding()
                                .foregroundColor(.white)
                        }
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(12)
                        .padding(.horizontal, 32)
                    }
                    .padding(.top, 60)
                    .padding(.bottom, 40)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)

                    // MARK: - Main Content Card
                    VStack(spacing: 24) {
                        // Categories
                        VStack {
                            HStack {
                                Text("Categories")
                                    .font(.headline)
                                    .foregroundColor(.white)

                                Spacer()

                                Text("See all")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                            .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(categories, id: \.1) { icon, title in
                                        CategoryView(icon: icon, title: title, color: categoryColor)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }

                        // Top Specialists
                        VStack(spacing: 12) {
                            HStack {
                                Text("Top Specialist")
                                    .font(.headline)
                                    .foregroundColor(.white)

                                Spacer()

                                Text("See all")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                            .padding(.horizontal)

                            VStack(spacing: 16) {
                                ForEach(specialists) { specialist in
                                    SpecialistCard(specialist: specialist, cardColor: categoryColor)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.top, 32)
                    .padding(.bottom, 80)
                    .background(darkCard)
                    .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
                    .padding(.top, -20)
                }
            }
        }
        .ignoresSafeArea()
    }
}

// MARK: - Category View
struct CategoryView: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        VStack {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .padding()
                .background(color)
                .clipShape(Circle())
                .foregroundColor(.white)

            Text(title)
                .foregroundColor(.white)
                .font(.subheadline)
        }
        .frame(width: 80)
    }
}

// MARK: - Specialist Card View
struct SpecialistCard: View {
    let specialist: Specialist
    let cardColor: Color

    var body: some View {
        HStack {
            Image(systemName: specialist.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
                .padding(12)
                .background(Color(hex: "8926D5"))
                .clipShape(Circle())
                .foregroundColor(.white)

            VStack(alignment: .leading, spacing: 4) {
                Text(specialist.name)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Text(specialist.speciality)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))

                Text(specialist.salaryRange)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }

            Spacer()

            VStack {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)

                    Text(String(format: "%.1f", specialist.rating))
                        .foregroundColor(.white)
                        .font(.caption)
                }

                Button("Book") {
                    // Action
                }
                .font(.subheadline)
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(cardColor)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    ContentView()
}
