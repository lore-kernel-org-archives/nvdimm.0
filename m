Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969396;
	b=oFPm1uZaJDiIhELtHvy+ddhHKdXIdV0fMvx/gfFujChBXMSDEA7UyswO2Mn4CN1N34rB
	 mrtGJ8I9hQuj2b7Xxw1eCEYsSFZeST8MC+NRkfLIx97FefMTsFZHdd3ntzLeYbsWbBMCe
	 HLslYiJlGGx79nmHEh10o7rtc3qMtUMjRdPcnSj87yIcJ4ww6jA2THxEZRFrH6g/svpI9
	 XHiV2H+3TQo3GrJot8Il1k5dwmfW4MO2OP+4xl9e6yGBTHG0mHgJ3Yhew77PMGEQmFKEL
	 hpST3mXmfDbFOUNHEehnp5PTEoL+UCmDq5swPKuVGw78+PO/vAlgN84ZEmoTA/OqXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969396;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hz2p7Bx8HsyQvW0ElQxfdLd1BLoZ39FlmCIGRBWnQHE=;
	b=S/RZ44BtcD1k0w1CejhREta/xqjsvytQntrA2MGw2vpeM2tG3OtkBE8SDyDZHtXhpSio
	 /+RZZXUni/cBv97KcOQr6jB69NdKbGyI6fQAPWE2RErGNPNfHnv2+C+mEPFMLUn7nBem/
	 mHd0rHEqvuiLy9/nqx6ZLDLleS0i2W3pdda4p8+8TghKpZE6EGAuXzcW3ujcP1Ldf7tsd
	 vr5C5pQ+e6K9n1b65nP+GOr18Nc50M2tylXvdbdIOVw1I8f/iiq+eQDZv+U8tydoCrJID
	 EMhKKyj7E4/LZhKXwf+t4SeBHDgRrx2JP22Ixgogb4AvTGqSm6XgefwjXMYYyfq3KWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2KE7X4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADE5606A333;
	Tue, 22 Dec 2026 19:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2KE7X4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776861F000DC;
	Tue, 22 Dec 2026 19:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969396;
	bh=hz2p7Bx8HsyQvW0ElQxfdLd1BLoZ39FlmCIGRBWnQHE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=B2KE7X4bk4NI0hXKQ0+g7Pd/cstrKYE/KcDhOAGiL3hcn3AEGmzA8R5Xo0GzuapNv
	 JvYtpyg7C9sgjbIeTGsy+qCpH5qhJhdHZPeojRW9gCJTaBrTLUQGbOkSrc/VCcrZ/L
	 ce43V6A4otX6VWZupMADeSFEM06r9CSXSgoRtLamtM0QO/5UZEJ5ExiftrPRLFjyC6
	 ABr6zkfhfvjCBFMHcROYfo0YT5vW/22ZKV5npFjxTkX+sY/p7YFXDAE8PNtVPa+Sdr
	 QVLacOsqRPonSFu1MYddrySSnXwZtjvo0OjluHFngVvBqk8xyn7u7QoEvunR52mdny
	 d+GPUaqZM63iw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA883808236;
	Tue, 22 Dec 2026 19:56:36 +0000 (UTC)
Subject: Re: [GIT PULL] NVDIMM and DAX for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayWJAsZuB-KQ7kTx@aschofie-mobl2.lan>
References: <ayWJAsZuB-KQ7kTx@aschofie-mobl2.lan>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayWJAsZuB-KQ7kTx@aschofie-mobl2.lan>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/nvdimm/nvdimm.git tags/libnvdimm-for-7.5
X-PR-Tracked-Commit-Id: 01cd4a8c05a0be2830f0fb95d31b3bd0ed238319
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: fe170b1a7daad1432c56b296415ea9ddbea44ce7
Message-Id: <179796939521.1166485.17947754234368565220.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:35 +0000
To: Alison Schofield <alison.schofield@intel.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, dave.jiang@intel.com, linux-kernel@vger.kernel.org, nvdimm@lists.linux.dev, vishal.l.verma@intel.com
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 11:26:58 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/nvdimm/nvdimm.git tags/libnvdimm-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/fe170b1a7daad1432c56b296415ea9ddbea44ce7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
