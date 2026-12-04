Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413363;
	b=3+19E6lZBAGbcMMs+alOb0XgkWjxUaKRn+sLLLna6LsNFjhz4V6J+O6dk0/JTy036/hy
	 4rTtb8YhEyIc6XnuUtN2qv2yViCXGsAfCqUIO5MOdz6ub9bkN/ajKLAczC6WSXQmQvQdN
	 37iYgEXprJ0cGcJGCZODTd/fTlDoTsW8t6ViWzZOhZvqH9Jb1Oh3/fjVwp7EOBjm2+SV7
	 Z/Tn2Pn3gVJAZYgGTBRkg0AE+9o067RXs71v1f4EEjF1sIcnolXr+5NScHmqY8gksKrcC
	 EiCbzDcoT5LoSEGLZOcvhfr2cxVGBqeFg06xsccl8vqsYMrzLKmhjSFAkh622fTri5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1nkbCO1gprY8JCC7gn2Ue76V504ZmDg5PBLYwP+O7AA=;
	b=4IDxt8pIkkFmK7LDmLs+KqCDY0AGMU769PwxZLbkfYp0XG39bG7ESIUQ29qg/6jjfFiV
	 c1Z/sTXSdcnbB/AAw6DIcA83Rbis6wp0ZHLXMa6s6dBxc463AmLF5zXCbGPANA/EB4zCD
	 xyJmb0TqAI/Hgx9Fn/OWUgnPslIcE72zNNBvC2G2VG1FoR4ShD45AZFILSsEi5+gLBOTG
	 66rgvEfcBWGlw7u0ifHoe+rbxoM2JHXkEVL/IEVhOom1EknJGQ5XnbvJfpMHd4AiXeplh
	 909vB1HbZEtr6rH17ipxxtl4iIRlOw55Dib4MNzVa3meBSy2STYIM+oJw2OfjK8FK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSyRcWEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0824B606A338;
	Fri,  4 Dec 2026 19:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSyRcWEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 651691F01D67;
	Fri,  4 Dec 2026 19:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413362;
	bh=1nkbCO1gprY8JCC7gn2Ue76V504ZmDg5PBLYwP+O7AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iSyRcWEM6EWGsr8LY+LC38nS3fHAkGglqaLWu8/jvPrVEroO44Iyst2T6MB0NnjtN
	 eShQo5rQbwb1QSqgEcGexImE0XUmAtU68FxyP4XlgNSweZXih4PAv0aEDfhjVJ4tlE
	 ZBzxqw92KsOOOWuplpqtszylgvEORYvP2Xp+fSkPf44lYqxYDFOcSwsSqQOorryPJE
	 PCszpqtPqgHCis/ZsU+VkNbc2uo9n1RLPGoZXjQzbmaP0J/dsR3B7V5m0oQriojdmh
	 ev/TigF3/CLvWqIsuVoeHr6g8aQjzcYyQerCygh91yONQ5mwSbIZiagYFK/qPG31p5
	 b/zQ5who2FA7w==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	conor+dt@kernel.org,
	ShiTou Hong <redstone.dcity@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>
Subject: Re: [PATCH v3 0/6] arm64: dts: qcom: sm8250-hdk: Enable additional peripherals
Date: Fri,  4 Dec 2026 13:42:17 -0600
Message-ID: <179641334373.1124094.3630754729494064303.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030013135.158157-1-dc_redstone@outlook.com>
References: <20261030013135.158157-1-dc_redstone@outlook.com>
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


On Fri, 30 Oct 2026 09:31:29 +0800, ShiTou Hong wrote:
> This series enables additional peripherals on the Qualcomm SM8250 HDK.
> 
> It wires up the SDHC2 controller, the LT9611UXC HDMI bridge, the FSA4480
> USB-C protocol chip, the PCIe ports, QCA6390 Wi-Fi/BT support, and the
> PM8150B LEDs in the SM8250 HDK device tree.
> 
> 
> [...]

Applied, thanks!

[1/6] arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
      commit: 2acbb2fffe6296ab6edcda2727fce20550a76da9
[2/6] arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
      commit: 0195d8b4cc13923ee252970394feb0d0ea8a9bcb
[3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
      commit: 66ffddacc4b533b87fca0f6f88d06372eb18297b
[4/6] arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
      commit: 138135217f32991f601c2e8d806cf61e81d60b17
[5/6] arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
      commit: 7598083f0fddd4a594eee4c438e438e5fb1c9184
[6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs
      commit: 11b5ab1d7aebffacc049ac8e4677835682825f0f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
