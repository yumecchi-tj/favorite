//
//  StartView.swift
//  favorite
//
//  Created by Codex on 2026/05/16.
//

import SwiftUI

struct StartView: View {
    @State private var showBook = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.86, green: 0.96, blue: 0.88),
                        Color(red: 0.73, green: 0.9, blue: 0.77),
                        Color(red: 0.94, green: 0.98, blue: 0.91)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                Circle()
                    .fill(Color.white.opacity(0.34))
                    .frame(width: 260, height: 260)
                    .offset(x: 130, y: -300)

                Circle()
                    .fill(Color(red: 0.54, green: 0.78, blue: 0.48).opacity(0.22))
                    .frame(width: 300, height: 300)
                    .offset(x: -150, y: 330)

                VStack(spacing: 22) {
                    Spacer()

                    VStack(spacing: 10) {
                        Text("ピクミン図鑑")
                            .font(.system(size: 42, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.15, green: 0.33, blue: 0.16))
                        Text("森の奥で出会える、小さな仲間たちの記録")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Color(red: 0.21, green: 0.4, blue: 0.23))
                    }

                    VStack(spacing: 12) {
                        HStack(spacing: 10) {
                            Label("タイプ別に特徴チェック", systemImage: "leaf.fill")
                            Spacer()
                        }
                        HStack(spacing: 10) {
                            Label("すみかや得意分野がひと目でわかる", systemImage: "tree.fill")
                            Spacer()
                        }
                    }
                    .font(.subheadline)
                    .foregroundStyle(Color(red: 0.23, green: 0.39, blue: 0.24))
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color.white.opacity(0.72))
                    )

                    Button {
                        showBook = true
                    } label: {
                        HStack(spacing: 8) {
                            Text("スタート")
                                .font(.headline.weight(.bold))
                            Image(systemName: "arrow.right.circle.fill")
                        }
                        .foregroundStyle(.white)
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.26, green: 0.64, blue: 0.3),
                                    Color(red: 0.18, green: 0.49, blue: 0.23)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                        )
                        .shadow(color: Color.black.opacity(0.12), radius: 8, y: 5)
                    }
                    .padding(.top, 6)

                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 28)
            }
            .navigationDestination(isPresented: $showBook) {
                ContentView()
                    .navigationBarBackButtonHidden(true)
            }
        }
    }
}

#Preview {
    StartView()
}
