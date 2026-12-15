Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C108606A321
	for <radiotap@archiver.kernel.org>; Tue, 15 Dec 2026 13:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=GEV3BHKn
Received: by mail.netbsd.org (Postfix, from userid 605)
	id 50B3B84DAE; Tue, 15 Dec 2026 13:03:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
	by mail.netbsd.org (Postfix) with ESMTP id 2E90784D07
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 13:03:21 +0000 (UTC)
X-Virus-Scanned: amavisd-new at netbsd.org
Authentication-Results: mail.netbsd.org (amavisd-new);
	dkim=pass (2048-bit key) header.d=sipsolutions.net
Received: from mail.netbsd.org ([127.0.0.1])
	by localhost (mail.netbsd.org [127.0.0.1]) (amavisd-new, port 10025)
	with ESMTP id 1aikwAiSQQys for <radiotap@radiotap.org>;
	Tue, 15 Dec 2026 13:03:20 +0000 (UTC)
X-Greylist: delayed 1603 seconds by postgrey-1.37 at homeworld.NetBSD.org; Tue, 15 Dec 2026 13:03:19 UTC
Received: from sipsolutions.net (s3.sipsolutions.net [IPv6:2a01:4f8:242:246e::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.netbsd.org (Postfix) with ESMTPS id CF82F84D37
	for <radiotap@radiotap.org>; Tue, 15 Dec 2026 13:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:To:From:Subject:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=2F0Ydo5NGaU7qhDrBCgD45QB9/xXRWGI96tV2B+wYpk=;
	t=1797339799; x=1798549399; b=GEV3BHKnH6jqSQLeLpeUHGtxryLaV2F0lLD1xQ3Q0+mGbu5
	OPvQELwVZpqtWYk0Nd1U+qNcqgw2cLEopSx1pwCX17/SZxjhZE8SMnGz2M+ULFscrVi/Pmr5bxFVQ
	cXHooR1bVrB+fzNPu8Tok0/6WYOifLJwcu8NFfFAOVcG7eSXANLY2OG1xBlTSurBl3EnDAIhDySTD
	dSiqSfy8Lc3aXAQ9bwHdmDz4wCAUux5lbaFvafkCwsEhU5o/az1blRfzm4EbEpZ8G2clbX8hQ+SfY
	WKRENwv1hVvTeDr+XQr+OIYbN1ehEwE4UidEYzdHiu58ZdLOoWzfxJKI+O4V46QQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdRle-00000006Pjx-2WF2
	for radiotap@radiotap.org;
	Tue, 15 Dec 2026 13:36:31 +0100
Message-ID: <b6bbca966a2c9fa48f17a3c9b46da57b0aa48b1e.camel@sipsolutions.net>
Subject: Re: [RFC v2 0/3] UHR additions
From: Johannes Berg <johannes@sipsolutions.net>
To: radiotap@radiotap.org
Date: Tue, 15 Dec 2026 13:36:29 +0100
In-Reply-To: <20260114120835.238489-1-johannes@sipsolutions.net> (sfid-20260114_130843_488698_92A0DCDE)
References: <20260114120835.238489-1-johannes@sipsolutions.net>
	 (sfid-20260114_130843_488698_92A0DCDE)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
Sender: radiotap-owner@radiotap.org
List-Id: <radiotap.NetBSD.org>
Precedence: bulk
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-01-14 at 13:07 +0100, Johannes Berg wrote:
> Add the necessary documentation/fields for UHR/WiFi8.
>=20
> We've reviewed this again carefully with a few people
> and the only changes made are what I just described
> in my other email.

We've been using this for WiFi8 testing, so I think we're good to adopt
it, any further comments?

johannes
