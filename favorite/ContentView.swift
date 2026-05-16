//
//  ContentView.swift
//  favorite
//
//  Created by machu on 2026/05/16.
//

import SwiftUI
import UIKit

struct ContentView: View {
    private let pikminList: [Pikmin] = [
        Pikmin(
            name: "赤ピクミン",
            icon: "flame.fill",
            imageName: "pikmin_red",
            color: Color(red: 0.9, green: 0.26, blue: 0.2),
            feature: "炎に強く、攻撃力が高い頼れるリーダー",
            habitat: "火山エリア / 暖かい草原",
            description: "炎の中でもひるまず進める、情熱タイプのピクミン。戦いの場面では先頭に立って活躍しやすく、ボス戦でも頼れる存在です。"
        ),
        Pikmin(
            name: "青ピクミン",
            icon: "drop.fill",
            imageName: "pikmin_blue",
            color: Color(red: 0.15, green: 0.45, blue: 0.92),
            feature: "水中でも行動できる、落ち着いた働き者",
            habitat: "川辺 / 雨の森",
            description: "水辺の探索で欠かせないピクミン。沈んだお宝の回収や水路の移動に強く、チーム全体の行動範囲をぐっと広げてくれます。"
        ),
        Pikmin(
            name: "黄ピクミン",
            icon: "bolt.fill",
            imageName: "pikmin_yellow",
            color: Color(red: 0.95, green: 0.78, blue: 0.08),
            feature: "高く投げやすく、電気に強いテクニカル担当",
            habitat: "花畑 / 岩場",
            description: "身軽さを活かした高所作業が得意。電気ギミックの解除にも強く、ルート開拓や仕掛け解きで活躍するテクニカルな仲間です。"
        ),
        Pikmin(
            name: "岩ピクミン",
            icon: "mountain.2.fill",
            imageName: "pikmin_rock",
            color: Color(red: 0.44, green: 0.47, blue: 0.52),
            feature: "硬い体でぶつかりに強く、ガラスや壁の突破が得意",
            habitat: "岩場 / 渓谷",
            description: "硬い体を活かして突進できる、突破力の高いピクミン。壊せる障害物に強く、行き止まりを切り開く場面で存在感を放ちます。"
        ),
        Pikmin(
            name: "白ピクミン",
            icon: "aqi.low",
            imageName: "pikmin_white",
            color: Color(red: 0.93, green: 0.95, blue: 0.93),
            feature: "小柄で素早く、毒にも強いクールな探索役",
            habitat: "湿地 / 日陰エリア",
            description: "素早い動きと毒への耐性を活かして、危険地帯の探索に向いているピクミン。先行調査やルート確認で特に活躍します。"
        ),
        Pikmin(
            name: "紫ピクミン",
            icon: "figure.strengthtraining.traditional",
            imageName: "pikmin_purple",
            color: Color(red: 0.47, green: 0.25, blue: 0.66),
            feature: "ずっしり重くてパワフル、運搬力も高い怪力担当",
            habitat: "洞窟 / 深い森",
            description: "小さな見た目からは想像できないほどのパワーを持つピクミン。重たいものの運搬や、敵への強い一撃でチームを支えます。"
        ),
        Pikmin(
            name: "氷ピクミン",
            icon: "snowflake",
            imageName: "pikmin_ice",
            color: Color(red: 0.63, green: 0.86, blue: 0.96),
            feature: "冷気で敵や水面を凍らせ、足場作りも得意",
            habitat: "雪原 / 冷たい洞窟",
            description: "ひんやりした力を持つ新しい仲間。敵の動きを止めたり、水面を一時的に凍らせたりと、探索の選択肢を増やしてくれます。"
        ),
        Pikmin(
            name: "ヒカリピクミン",
            icon: "sparkles",
            imageName: "pikmin_glow",
            color: Color(red: 0.62, green: 0.96, blue: 0.78),
            feature: "夜に輝く不思議な存在で、暗い場所の探索に心強い",
            habitat: "夜の原生林 / 光る地帯",
            description: "暗い場所でやさしく光る特別なピクミン。夜間の探索で安心感があり、視界の悪い環境でも進む勇気を与えてくれます。"
        )
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.83, green: 0.95, blue: 0.86),
                    Color(red: 0.73, green: 0.89, blue: 0.78),
                    Color(red: 0.91, green: 0.97, blue: 0.89)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.white.opacity(0.25))
                .frame(width: 220, height: 220)
                .offset(x: 120, y: -320)

            Circle()
                .fill(Color(red: 0.59, green: 0.78, blue: 0.5).opacity(0.25))
                .frame(width: 280, height: 280)
                .offset(x: -140, y: 330)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    favoritePoint

                    Text("ピクミン図鑑")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(Color(red: 0.17, green: 0.33, blue: 0.18))

                    ForEach(pikminList) { pikmin in
                        NavigationLink {
                            PikminDetailView(pikmin: pikmin)
                        } label: {
                            PikminCard(pikmin: pikmin)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(20)
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Pikmin Garden")
                .font(.system(size: 36, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.15, green: 0.3, blue: 0.16))
            Text("小さな仲間たちの情報を、やさしい森の中でチェックしよう。")
                .font(.subheadline)
                .foregroundStyle(Color(red: 0.22, green: 0.39, blue: 0.23).opacity(0.9))
        }
    }

    private var favoritePoint: some View {
        HStack(spacing: 12) {
            Image(systemName: "leaf.fill")
                .font(.title2)
                .foregroundStyle(Color(red: 0.18, green: 0.53, blue: 0.24))
                .padding(12)
                .background(Color.white.opacity(0.55), in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text("今日の推しポイント")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text("羽ピクミンは遠回りのルートでもサクッと運搬できて便利。")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color(red: 0.18, green: 0.3, blue: 0.2))
            }

            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.7))
        )
    }
}

private struct PikminCard: View {
    let pikmin: Pikmin

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: pikmin.icon)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(pikmin.color, in: RoundedRectangle(cornerRadius: 10))

                Text(pikmin.name)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color(red: 0.16, green: 0.31, blue: 0.17))

                Spacer()
            }

            Text(pikmin.feature)
                .font(.subheadline)
                .foregroundStyle(Color(red: 0.23, green: 0.36, blue: 0.23))

            HStack(spacing: 6) {
                Image(systemName: "tree.fill")
                    .font(.caption)
                Text(pikmin.habitat)
                    .font(.caption.weight(.medium))
            }
            .foregroundStyle(Color(red: 0.22, green: 0.42, blue: 0.25))
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.76))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(pikmin.color.opacity(0.25), lineWidth: 1.2)
        )
    }
}

private struct Pikmin: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let imageName: String
    let color: Color
    let feature: String
    let habitat: String
    let description: String
}

private struct PikminDetailView: View {
    let pikmin: Pikmin

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.88, green: 0.97, blue: 0.89),
                    Color(red: 0.8, green: 0.93, blue: 0.83),
                    Color(red: 0.94, green: 0.98, blue: 0.92)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    imageSection

                    VStack(alignment: .leading, spacing: 10) {
                        Text(pikmin.name)
                            .font(.title.weight(.bold))
                            .foregroundStyle(Color(red: 0.16, green: 0.31, blue: 0.17))

                        Text(pikmin.feature)
                            .font(.headline)
                            .foregroundStyle(Color(red: 0.22, green: 0.38, blue: 0.22))

                        Label(pikmin.habitat, systemImage: "tree.fill")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Color(red: 0.2, green: 0.42, blue: 0.24))
                    }

                    Text(pikmin.description)
                        .font(.body)
                        .foregroundStyle(Color(red: 0.23, green: 0.35, blue: 0.23))
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(Color.white.opacity(0.78))
                        )
                }
                .padding(20)
            }
        }
        .navigationTitle("ピクミン紹介")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var imageSection: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color.white)

            if hasImage(named: pikmin.imageName) {
                Image(pikmin.imageName)
                    .resizable()
                    .scaledToFit()
                    .padding(16)
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .fill(pikmin.color.opacity(0.2))
                    Image(systemName: pikmin.icon)
                        .font(.system(size: 68))
                        .foregroundStyle(pikmin.color)
                }
            }
        }
        .frame(height: 230)
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.white.opacity(0.8), lineWidth: 1.2)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 8, y: 5)
    }

    private func hasImage(named: String) -> Bool {
        UIImage(named: named) != nil
    }
}

#Preview {
    NavigationStack {
        ContentView()
    }
}
