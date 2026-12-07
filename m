Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670807;
	b=OOh+6OsFquy4A016sIpcMHrSAKjTNJ1TNsRN5Lu+d+UOFPx07SQOL0l8uGwYDgNdTkVc
	 HVbLk8qqyN6Xq0YJgDBFQFRxcifaQoe73dJES08niGDxQF+sJsqxGLI3nEDDcGbX+7+Iu
	 i3HUMN5tcMaacyZ8aHzl0/v8Tb4kHewC/HBc5FC0IbfMxSk/66clSKMnCv8fOGiNw5W3d
	 IOC+qcXoHnjnFSsYZVHGZq6iiwRRqq7FKSKNjsdDLRytjbcGihi+eiE3zTBW5UZ+FGnBl
	 kITxFQKYuyQ1cqe2qMSjBuyYCbG0E7Gb2PjsHgTMnE8syDTI2cyoMKpl2LwimahBDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=u1Emf0Oue3gnt+L0DhB0ZojZGwp/cZ5r0mi5/1Evzb0=;
	b=Qsna/kZZHM/vSjaRSFuuqU598ei0U0YJNZon3SEihhdr12vL9NjV+w3cSYTnxLz1UNkz
	 YXo+Vb6+nyrKF+8XFijF7S+cugXatIZiaGkJWXDFg6sR6rWsLIxH+4dgKoHlFPP7FbwR3
	 4/gnjrgSy/iuZBUG7QxkBppneqQ1WfNs34xuEeCj/diZZBjL2S/lbjxlVJzitChOAflNF
	 wluJ5BrZwG4P56Iu3ufaRtR14dfRLBuzOAt/aRZ6pvBqqNXLxvZqQHZUmLRxNsEkl5un+
	 QwIcQxiRgRZ1utN8ZfoYeKoBoScn/PWupxvt5OpkeTtsgLMEwlHw/Uo2Q0tOoNIas6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqTBmK7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3BD606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqTBmK7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622A71F00A06;
	Mon,  7 Dec 2026 19:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670806;
	bh=u1Emf0Oue3gnt+L0DhB0ZojZGwp/cZ5r0mi5/1Evzb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EqTBmK7ws31Srw7uotKB5mLIBkK0lEx53B/i/RFF7HlnPBvTrFw13Wt3xSg0LcwRz
	 DcG4H07llariAT4jJN3Z1fvqXRN1lEQNe0WrBLZSVgC63Y09NXD1TOLZEzn1rDqKcg
	 T+Wr6Upana4t/ztkuse+lqVGTyEtZvYEfrz9+9KiRzA5o9zNn4ulFYTLAmaQ894K8r
	 BNLR+k5WHPbSvbh56AxszfIgeqw4op8RIFosxdcVqDR3BuNSkXqN/SOsJi7JofcQL0
	 jTQ9E1XiCDaTdU3jluYXIFz/DVfiOYOdRuL36F7pW1aceA346ESg5NedoEr8ih/6JY
	 ZLOoEsPAmFsEw==
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [linux][PATCH] riscv: dts: microchip: update SEV kit memory map
Date: Mon,  7 Dec 2026 19:13:20 +0000
Message-ID: <179667079345.2763670.16549048946481523170.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207160040.115319-1-jamie.gibbons@microchip.com>
References: <20261207160040.115319-1-jamie.gibbons@microchip.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=712; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=YpAeiF1h5T/DcG7Oe6DSWO1ecHZysQWtqt8gT2gwfD4=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNnirAFi/Y/+nzlnvPTUWrPdH4wfvJlnH1V2ZG7L+cfdM 3e8jHf53FHKwiDGxSArpsiSeLuvRWr9H5cdzj1vYeawMoEMYeDiFICJdP5h+KeVqeXB55vVwrv+ lPHFkNPWxWdDsz7k/UiW0HqsMp8hdx3DPwUPt8k59o/PHT345ty2QyHvj+4SVVvozRlZcDyv7Vz cek4A
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

On Mon, 07 Dec 2026 16:00:40 +0000, Jamie Gibbons wrote:
> The DTS carries an outdated memory layout including a single memory node
> (ddrc_cache at 0x1000000000). Replace this with the current layout as
> described below.
> Describe the SEV kit's cached DDR as separate low and high memory
> regions, replacing the previous high-memory range.
> Remove the obsolete fabric buffer shared-DMA-pool reservations and
> reserve the 4 MiB HSS payload area at 0xbfc00000 with no-map so Linux
> does not use it as normal memory.
> 
> [...]

Applied to riscv-dt-for-next, thanks!

[1/1] riscv: dts: microchip: update SEV kit memory map
      https://git.kernel.org/conor/c/f93719510594

Thanks,
Conor.
