//
//  HomeViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 29/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class HomeViewModel: ObservableObject {
    @Published var recentStudySets: [StudySetModel] = []
    @Published var TipsForYouCardArray: [TipsForYouModel] = [
        TipsForYouModel(
            imageName: "professional1",
            title: "How to find a perfect job for you",
            bgColor: "blue",
            btnColor: "yellow",
            showButton: true,
            name: "John Doe",
            position: "Senior Software Engineer", desctiption: "Finding the perfect job starts with self-reflection. Take time to understand your interests, strengths, values, and personality. Think about the kind of work that excites you, the environment you thrive in, and what matters most to you—whether it’s creativity, stability, impact, or flexibility. Once you have a clear idea of what you're looking for, define your ideal role by identifying job titles, industries, preferred locations, and work setups (like remote or in-office). Next, build a strong resume, polish your LinkedIn profile, and prepare a portfolio if your field requires one. As you start your job search, use platforms like LinkedIn, Indeed, or niche job boards, and don’t hesitate to reach out to people for informational interviews to learn more about specific roles. Internships, freelance work, or part-time jobs can also help you explore different paths and gain clarity. The process may take time, but every step brings you closer to discovering a role that truly fits you. Stay curious, be patient, and trust that with consistency and self-awareness, you'll find a job that aligns with your goals and personality."
        ),
        
        TipsForYouModel(
            imageName: "professional2",
            title: "How to build the strong profile",
            bgColor: "yellow",
            btnColor: "blue",
            showButton: true,
            name: "Jack thouyt",
            position: "HR at Apple", desctiption: "Building a strong profile starts with clearly showcasing who you are and what you bring to the table. Begin with a professional summary that reflects your skills, goals, and passions. Highlight your most relevant experiences, accomplishments, and any projects that demonstrate your abilities—don’t just list what you did, explain the impact you made. Whether it’s a resume, LinkedIn, or a personal portfolio, tailor everything to the field you’re targeting. Use keywords from job descriptions to increase your visibility, especially online. Add any certifications, internships, or volunteer work that show your commitment to growth. Keep your profile clean, organized, and updated with a professional photo and a strong headline. Most importantly, let your personality and enthusiasm shine through—employers aren’t just looking for qualifications, they’re looking for someone who stands out."
        ),
        
        TipsForYouModel(
            imageName: "professional3",
            title: "Top 10 most searched skills",
            bgColor: "red",
            btnColor: "yellow",
            showButton: true,
            name: "amily tayle",
            position: "Resource Managemant Officer", desctiption: "In today’s competitive job market, building a strong profile involves mastering a mix of technical and interpersonal skills that are in high demand. Communication continues to top the list, as employers value individuals who can clearly and effectively share ideas, especially in hybrid work environments. Generative AI is another rapidly growing area, with tools like ChatGPT reshaping productivity and content creation. Project management remains crucial, with the ability to coordinate teams and deliver results efficiently. Data analysis is also highly valued, helping businesses make informed, strategic decisions. Customer service, backed by empathy and problem-solving skills, plays a key role in user satisfaction and retention. Leadership is more essential than ever, as companies seek professionals who can inspire and manage teams through change. Adaptability is critical too, reflecting the need to respond quickly to evolving technologies and markets. On the technical side, software development continues to thrive, especially skills in languages like Python and Java. UX design is gaining momentum, as businesses strive to deliver seamless digital experiences. Lastly, sustainability-focused knowledge is increasingly in demand, with companies aligning more closely with environmentally conscious goals. Mastering even a few of these top skills can significantly strengthen your profile and open up exciting career opportunities."
        )
    ]
    
    let db = Firestore.firestore()
    
    func fetchRecentStudySets() async {
        do {
            recentStudySets = await RecentItemService.shared.fetchStudySetFromRecent()
        } catch {
            print("Error while fetching recent study sets: \(error.localizedDescription)")
        }
        
    }
}
