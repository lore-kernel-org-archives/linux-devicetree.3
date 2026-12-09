Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827551;
	b=k5y6nvgfQn4vIn61sXtLCKZTBxVMfmu/gdB7a0z4NaGZEUmbPP69uq53BlJtJi/gCvPR
	 Jn3YtDNaa5juvihAN3iW0crp9pLcgU7aru+BeDiGiyxg0GLtdAPz/20RXQxcAkHhEEHZh
	 DKDDAPtEJkvriuye+6ktjxYN0NjxoMxDWfKnAZ0EPzvzVciK0JvVQ40zsTgHkF1EIAXLO
	 tkaigu+/MpZVrOwpxXc9pMp3S+O/mOnyFcxmMDuKwYU3/d8g5acvxcaCeh79tlLPDDznW
	 k+rXpNOzsRbOsbSmt8zdHZyWXnRX15osDl5a7k5ZpSrFWogZzzPMTPkJJeOikrzo2dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827551;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zwKciyIl60vlEG/ZvFSB6yE/pVJubGI6SrXdU+PHq6w=;
	b=hz7lDWUi8GZKy/9rQ+mSVpS0vI19fIZPTyNU6S6bOfwjPpSYXL5qWFz26Htsi/D280Jj
	 4wSJAzoh1XZxxrxq+6ATfrisjU66EgD4jAEqzhikokV3GDp43RW6P//GsmE4+Xud1I34l
	 vYycpkGtwbmeN/kJJlsNvdU5XWfMKO8bxmUsF81OR9wcWBl5kXckZk0In7wYJ9CP4ROr/
	 bz0+3ZBJ9ekL3iNGxXQKjjsza04Ul1Q3pGMRcYfl1PQJzsGpsaJlTdiZ3iKH5npVvBBup
	 RXR7WnagDUkgy3WWn1G0ZiDBncIP11/OFOnxfVUEFxQVR+sMCip8ZUTDUKmBSWfuvUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=L20Bz4IN;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67069606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67069606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=L20Bz4IN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=zwKciyIl60vlEG/ZvFSB6yE/pVJubGI6SrXdU+PHq6w=; b=L20Bz4INnK2rBBD2vOlLg8Op8M
	77V/WbffTHsXH+B3PM5dHNuZAQRcZfajm5Jihq1WHBBKVbRRd8Hss7/HoA3M1fq/2tcWoncPrAWcE
	R4UA3ilDzy1DRwxrq4kHSsVO/78zFbQn3yFBdGNje1jxKxAU64LEBA7zkwOVNIqzytaWR3ESeiCna
	fSq82Irrhyxb1In+ecg8TVFEhAuFnupyZdKdNBYjHsEvzukxreefLGRJIJZCiEPd74/DsNWqq8OdI
	R27qD4rYjuxpEyJpIdq1EhZ1sgsQS7E5eECmP/lgLMlQwQCKoLl6t3AsrD+Y8AWuclb6f/qWR9VOb
	9CDXyFkg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Fabio Estevam <festevam@nabladev.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
Date: Wed,  9 Dec 2026 15:45:34 +0100
Message-ID: <179682753141.2610312.9688638368435577315.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208171510.1282508-1-weihong.guan@gmail.com>
References: <20261208171510.1282508-1-weihong.guan@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Tue, 08 Dec 2026 17:15:10 +0000, Weihong Guan wrote:
> The arch timer node lists only the secure and non-secure physical timer
> interrupts. Without the virtual one, a 32-bit kernel that isn't in hyp
> mode falls back to the secure physical timer, so its clocksource reads
> CNTPCT while the vDSO reads CNTVCT. The boot firmware leaves CNTVOFF
> nonzero: on an RV1106B EVB2, user space's clock ran 110.46 s ahead of
> the kernel's, and came back 110 s off each time ntpd stepped the
> kernel's clock.
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
      commit: 743ba54aef42bc937f304ec421e0dc8dd3368385

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
