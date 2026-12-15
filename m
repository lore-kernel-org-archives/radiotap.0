Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18234606A31D
	for <radiotap@archiver.kernel.org>; Tue, 15 Dec 2026 14:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Q7eRLgSz
Received: by mail.netbsd.org (Postfix, from userid 605)
	id 7A6F684DD1; Tue, 15 Dec 2026 14:33:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
	by mail.netbsd.org (Postfix) with ESMTP id 57A0784DBE
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 14:33:24 +0000 (UTC)
X-Virus-Scanned: amavisd-new at netbsd.org
Authentication-Results: mail.netbsd.org (amavisd-new);
	dkim=pass (2048-bit key) header.d=sipsolutions.net
Received: from mail.netbsd.org ([127.0.0.1])
	by localhost (mail.netbsd.org [127.0.0.1]) (amavisd-new, port 10025)
	with ESMTP id gBD_KbLCrRlD for <radiotap@radiotap.org>;
	Tue, 15 Dec 2026 14:33:23 +0000 (UTC)
Received: from sipsolutions.net (s3.sipsolutions.net [IPv6:2a01:4f8:242:246e::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.netbsd.org (Postfix) with ESMTPS id 5707084D5E
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 14:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=8r2gzJKFp5FCMy4YB4fBm7pPmQO/saLkoLDnFDAYR5w=;
	t=1797345203; x=1798554803; b=Q7eRLgSzVlp4RRh8UIKrX96BzTZrtMB/JyzoWL7BNbkFxHZ
	6+/ZNw9f5U/E2YJg0+trznFnU9AfJBFdxuRO6TkyU8NI05RzdEEqQO+By7pD0GqhXeqq0u+Lenk5J
	LBnwA586DzmK29eK2UHZ3I5xxX1XR9dq5ojnpANiGHFSsALOWa6eV8rfazKsZrOCRXicPONkyHe0o
	6IguIeZVHzdtYtjOvxVspg0hejqjkHZcAqa+Rw845eRNzgrHVERNoANNHSIFUYMFRz9jIHKXPm/00
	5MQLLJ2mrvGVUF9Q5AnrxL7P8Z1vNXX4epgiXMKD7YVbBrw8fLsmaPJybfoMaOTg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <benjamin@sipsolutions.net>)
	id 1xdTLQ-00000007aiC-3NuK;
	Tue, 15 Dec 2026 15:17:33 +0100
From: Benjamin Berg <benjamin@sipsolutions.net>
To: radiotap@radiotap.org
Cc: Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH v2 2/2] add a new field for SERVICE field information
Date: Tue, 15 Dec 2026 15:16:21 +0100
Message-ID: <20261215141621.2053147-2-benjamin@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141621.2053147-1-benjamin@sipsolutions.net>
References: <20261215141621.2053147-1-benjamin@sipsolutions.net>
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

This can be used to report information used for bandwidth signalling.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>

---

v2:
- Update known flags and fix bitmask
---
 fields/SERVICE field.md | 43 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 fields/SERVICE field.md

diff --git a/fields/SERVICE field.md b/fields/SERVICE field.md
new file mode 100644
index 0000000..77f5f77
--- /dev/null
+++ b/fields/SERVICE field.md	
@@ -0,0 +1,43 @@
+---
+title: SERVICE field
+categories: [defined]
+type: 36
+---
+Type
+: 36
+
+Structure
+: u8 known
+: u8 flags
+: u16 service\_field
+: u8 ch\_bw\_in\_non\_ht
+
+Unit(s)
+: none
+
+For some frames, the scrambler and SERVICE field bits may be used to encode
+further information about the frame. This field exists to report related
+information when available.
+
+The `known` field indicates which information is known:
+
+| **flag** | **definition** | **notes** |
+| 0x01 | service field known | The service field bits in `service_field` are valid. |
+| 0x02 | scrambler init known | The lower bits in `service_field` represent the scrambler initialization value. |
+| 0x04 | dynamic BW in non-HT known | The corresponding bit in `flags` is valid. |
+| 0x08 | channel BW in non-HT known | `ch_bw_in_non_ht` is valid. |
+
+The `flags` field is any combination of the following:
+
+| **flag** | **definition** | **notes** |
+| 0x01 | dynamic BW in non-HT | Set if the dynamic BW in non-HT bit was set in the scrambler bits |
+| 0x02 | 11bit scrambler init | Set for frames that have 11 bit of scrambler initialization (e.g. EHT) |
+
+The `service_field` may contain both the scrambler initialization and the SERVICE field value
+that was received depending on the flags in `known`. The lower bits are used to store the
+scrambler initialization as the SERVICE field must be all zero there.
+The scrambler initialization may be 7 or 11 bit long depending on the PHY type of the frame.
+If it is 11 bit, then the corresponding bit is set in `flags`.
+
+The `ch_bw_in_non_ht` field contains the value of `CH_BANDWIDTH_IN_NON_HT` as defined in
+IEEE802.11REVmf-D1.0 Table 17-8 - "TXVECTOR parameter `CH_BANDWIDTH_IN_NON_HT` values".
-- 
2.56.1

