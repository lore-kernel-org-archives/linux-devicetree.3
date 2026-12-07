Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686913;
	b=sXuJ+oDhhDHAW2POewI761YKQqOUUnfmuB+hmqnutGQvAf4nbu+UK8p1P5326kFwEDHb
	 TwDmWseGY/4p15cTsiqdft5YPijKyzsMs7Sg09QpcNRT3SjnXcyBp1H3l7zzrmAbcqdQN
	 lQEG31Wuwcxf11vyqQEaAlKphZDUG4cijgMoDo0Phv9vQeS5JlTbXA4d5Fjx8bw4Ryldk
	 SA1oZavzn3apdHUc+8CcwY0a8g3xOU5M73f/3C/J/zdodNl2XHqTY7gF8vVx9SgHFuRUw
	 AT9nNsucPF83A7ioD0q6Ze0pyh6XV31e/jz5hmnkBYaKglfydcewUeC2Rv/qQNBTz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686913;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ATuuUr2CH50V48vMpWAzS7AXse0Z0oe8K1jUdPiRJ0s=;
	b=L110t99oy+NverqnPSTq8SLOpI47L4TBJ9ihc1MYnSSPXZzmd/OzyiIkPpWWMNYC5scj
	 UfZyk9QEFWKbGq4UQIS+W7rAbCGRXQ+3HA0pSM8LWqcYGMbEy0Uc1G9sSfqAQwZPbVFdU
	 XzpYNWt8dPvSOh+msav1CmZjeot0EkG1FSH2s6y7/CgmBlspuyRkhXodsLLPTBxOoC0au
	 iXYYWRC7EGyKBkCn+fvSd2E/t5988uRJe/ORriJXdn23sAaidDFEzs/mdM9QyHqYWfgGl
	 usaTWn5bDbBZCi4VoDONA+hmdEkP6lgcIoKYeorG8MEix1PNkPG0E8o9VvEA1OzkCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="nZGTp7/y";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FDE606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FDE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=nZGTp7/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ATuuUr2CH50V48vMpWAzS7AXse0Z0oe8K1jUdPiRJ0s=; b=nZGTp7/y+hLcMkMgS++yPNrOrg
	QGf2taTNQDUjTOxFSntNMM6GUqZpLx3W3ZAW8aMBti6LvQnOU7VQqEQl6GQfDWJFwQCXJuP1bY8Lv
	bvKvU7I4skzGuawlyI5VslFtfuisWg3E3eIiUln72BuxPMQTsiQKMrZ6J9SyKC6bQWraz1y9fkAOI
	P+fjgntJNTgQPZGNBf3SLEE/PgvyvmUgn4wNsIPunOkM2YWOY8LYrzB3FIClHZS6YwLBywWDGRlNw
	SMom/OzsVNRdR4kjAE2FdymNImn8K0xKISOScAoaAKEfK/TwJpmx/NyetIj2N0QACAaPGAsFdPzay
	i4lmhW0g==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dang Huynh <dang.huynh@mainlining.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
Date: Tue,  8 Dec 2026 00:41:23 +0100
Message-ID: <179668688569.2247511.3254978346642600890.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
References: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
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


On Thu, 03 Dec 2026 08:54:04 +0000, Dang Huynh wrote:
> CD GPIO is currently not defined in Orange Pi 5, this breaks
> SD card hotplugging.
> 
> The SDMMC_DET_L pin is connected to GPIO0_A4 on both OPi 5[0],
> OPi 5B[1] and OPi 5 Pro[2].
> 
> [0]: https://drive.google.com/file/d/1Wsp-Q7IyG0Ky_W-z1n5oXcFG4oqIbtOb/view?usp=sharing
> [1]: https://drive.google.com/file/d/19iPdpAXhA1vFkVOgG5Sz7L6cV8BB6004/view?usp=sharing
> [2]: https://drive.google.com/file/d/1qs1DratHuh7C6J6MEtQIwUsiSrg8qgTi/view?usp=sharing
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
      commit: 7bab0bd1c15f998ce3d51ba3fc8df4eaccb58dc1

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
