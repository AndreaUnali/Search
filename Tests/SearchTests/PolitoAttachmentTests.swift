import Foundation
import XCTest
@testable import Search

final class PolitoAttachmentTests: XCTestCase {
    func testOnlyCoursePortalHandoffClosesTheSignInTab() {
        let course = URL(string: "https://didattica.polito.it/course")
        let signIn = URL(string: "https://idp.polito.it/idp/profile/SAML2/Redirect/SSO")
        let file = URL(string: "https://file.didattica.polito.it/attachment.pdf")

        XCTAssertTrue(Browser.isPolitoAttachment(source: course, signIn: signIn, attachment: file))
        XCTAssertFalse(Browser.isPolitoAttachment(source: nil, signIn: signIn, attachment: file))
        XCTAssertFalse(Browser.isPolitoAttachment(source: course, signIn: course, attachment: file))
        XCTAssertFalse(Browser.isPolitoAttachment(source: course, signIn: signIn, attachment: course))
        XCTAssertFalse(Browser.isPolitoAttachment(source: course, signIn: signIn, attachment: nil))
    }
}
