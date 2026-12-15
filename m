Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5232606A31D
	for <radiotap@archiver.kernel.org>; Tue, 15 Dec 2026 14:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=a9uQ/1NB
Received: by mail.netbsd.org (Postfix, from userid 605)
	id D94A884D93; Tue, 15 Dec 2026 14:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
	by mail.netbsd.org (Postfix) with ESMTP id B7A1484D8A
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 14:33:20 +0000 (UTC)
X-Virus-Scanned: amavisd-new at netbsd.org
Authentication-Results: mail.netbsd.org (amavisd-new);
	dkim=pass (2048-bit key) header.d=sipsolutions.net
Received: from mail.netbsd.org ([IPv6:::1])
	by localhost (mail.netbsd.org [IPv6:::1]) (amavisd-new, port 10025)
	with ESMTP id Vz3PCD9MajpN for <radiotap@radiotap.org>;
	Tue, 15 Dec 2026 14:33:20 +0000 (UTC)
X-Greylist: delayed 944 seconds by postgrey-1.37 at homeworld.NetBSD.org; Tue, 15 Dec 2026 14:33:19 UTC
Received: from sipsolutions.net (s3.sipsolutions.net [IPv6:2a01:4f8:242:246e::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.netbsd.org (Postfix) with ESMTPS id 975D884D5E
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 14:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=EMZbZKMHmPUQsRF4x1BDd2vNGtA3J6uE9UfOctsXFVs=; t=1797345199; x=1798554799; 
	b=a9uQ/1NBrHT2UaGmz82zSh+QflmI27ihkgSWxLyNNeONQQalXBssAGvlUpg4KGnDO7eNr8BwA3Y
	nru5VwBNMxL9IONc9xc/PPJrjy3bkXRoCz+a6lGJJ3qDrfJV0BaopivsmW297nVXqRAfq2Rp832lB
	MzlvP13aUHGAi64xSJYvODpO4lgEbvf0+gUR6wBzjEfsj439r/egnAfQSVhbZpl3pafiATzDcvIvJ
	DMREFXIXNej5Zh4J6ct/eRjqtQ0iwIl1ksSqu1txgTLZZjDywiFxFOwv5FSFAmB9ydGccgtqjrgGR
	eDO2Bs9AOu/eNemaCIiax1iW3nSDHqHOgKAg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <benjamin@sipsolutions.net>)
	id 1xdTLP-00000007aiC-30pF;
	Tue, 15 Dec 2026 15:17:31 +0100
From: Benjamin Berg <benjamin@sipsolutions.net>
To: radiotap@radiotap.org
Cc: Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH v2 1/2] add new observed energy field
Date: Tue, 15 Dec 2026 15:16:20 +0100
Message-ID: <20261215141621.2053147-1-benjamin@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: radiotap-owner@radiotap.org
List-Id: <radiotap.NetBSD.org>
Precedence: bulk
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Benjamin Berg <benjamin.berg@intel.com>

This adds a new "observed energy" field of type 35 that can be used to
report information about signal duplication.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
---
 fields/observed energy.md | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 fields/observed energy.md

diff --git a/fields/observed energy.md b/fields/observed energy.md
new file mode 100644
index 0000000..df8d48b
--- /dev/null
+++ b/fields/observed energy.md	
@@ -0,0 +1,27 @@
+---
+title: Observed energy
+categories: [defined]
+type: 35
+---
+Type
+: 35
+
+Structure
+: u16 known
+: u16 bw
+
+Unit(s)
+: none
+
+This field contains information related to the energy that was observed and
+likely belong to the same transmission. This may be larger than the required
+signal bandwidth if the transmission was duplicated over multiple channels.
+
+The `known` field indicates which information is known:
+
+| **flag** | **definition** | **notes** |
+| 0x0001 | observed energy bandwidth known | In `bw` part of the field |
+
+The `bw` field encodes the observed bandwidth in MHz. The reported bandwidth is
+sufficient to contain all subchannels where energy likely belonging to the
+same transmission was observed.
-- 
2.56.1

