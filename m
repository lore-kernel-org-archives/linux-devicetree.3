Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674290;
	b=H+3KpVlRL6uPtxDNco224NLLiHm4kIMDV8O7M0lnTJXmOGklYKPePONgH8W7WQjOyQTB
	 A728SmbkqEDuTG5jHjk3mdWDMo7MOEBp24suWt+vTgg1HIa/D7usSvnaTES/NMuMRZhHx
	 9vLNIUTKcwqww6EWRglku1ozWIU9qXTnXtWOAEE+zRKExH/F+pHjHJ9L2qTlTQ59rSWr+
	 fhCXbLnJuCb0WlHl4eXbDGCcTrYW0FAB4LSETvHBxWZzneB5042jIYRjyQmWjfvVvYDuQ
	 QYfIGOjaqVzVs3hcWqL7ksEjIU6/bbBpWYbpZ6ZJlsuPYVyu2AnfzYwKPtY23apCdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j3hHwvnorluLYI5YA2wzt1Nk85r3wCU9F+QAaph9Zoo=;
	b=VzUp7NLhhzLRa4xXefz/FwvuOVrIyoq5IG8E3bGiEFOCcHDnZdZaqi0c8BmUS0/YD737
	 zGfu5lxcI9BJmP2LeHZMA3Aklsc4Oi2+o6p4DZPLVS5eQoMlXQhho1EoZHbYwBuE/5Xs/
	 /ZLi9ClX1BXrf30Oa+b38caxD9WVr9wwHGx0iJKHTpWk/9OSLJI4Y97BbWrvfEsgOoo2X
	 EvtK6eUHP6rK5yd4UXcrqkuiRSEVM7Ejy/QScmDc13WpLtjXhJFYbQD00aBYxlAOZ1+EO
	 hNegA5tXfGcJbmJHeXCKgTLiuNcvM1lhB85UrkSs75z80Qx1pm4mdDnmslQfVoqVsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSz63vJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A004E606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSz63vJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F4A1F000DB;
	Sat, 19 Dec 2026 09:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674290;
	bh=j3hHwvnorluLYI5YA2wzt1Nk85r3wCU9F+QAaph9Zoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSz63vJe5p3wQsLwLytEhsXqggpIH3diupZ2ihrjRG01ka9xr3VwQWqmZKAvpTfjK
	 G2U8lZ24DqI5cNzP2WqzWIJrGDc2nT46mrI0r87mSHMqkBeC4KVGsM1UB2+/vkIRQC
	 75jx2CvipCclPScxB8GRTU8EsUM5qeuFiaPi1SfcJM1YRH6s4J61o+wRXn8GH61mPR
	 /odIEh6VzpN7tu54WYon0NzCGQ8YeXMddF2J2Lk6RxMUN6tldxK91gz2oCsK0h7BTV
	 gjUJTSLURlHk02QpQOx6UrhbZ/HqGMQ18PnD2ooyl/9dDHaT5jigqWTEF/ksFmSSxb
	 kDCjRqU/IjF0Q==
Message-ID: <sashiko-outbox-279309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
 <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:58:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] stmmac: qcom-ethqos: commit message contradicts v6 RGMII mode
  support
--

commit 489aa47496c86c09c9414953adfd46797ddbbf0c
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add Shikra EMAC support

This commit adds the qcom,shikra-ethqos compatible entry and shikra_data
descriptor with its NOC clocks, 36-bit DMA address width, and
phy_managed_delays enabled.

> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.

[Severity: Low]
Is this description still accurate after commit "net: stmmac: qcom-ethqos:
add DLL-bypass for PHY-managed RGMII delays"?

qcom_ethqos_probe() accepts all four RGMII modes without any warning.
With phy_managed_delays set in shikra_data, ethqos_fix_mac_speed_rgmii()
and ethqos_set_clk_tx_rate() apply the DLL-bypass configuration and clock
rates to all of them, not only RGMII_ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-shikra_eth=
ernet-v6-0-c0f7e076b0b3@oss.qualcomm.com?part=3D9
