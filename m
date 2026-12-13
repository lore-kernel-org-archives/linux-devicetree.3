Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178499;
	b=vcSqMCoL3JF/gIB0+Khu4+xRcB+Z5sXwgBy147UMRtECrisoCTkF68ijfxNehhXlJa7n
	 9No0TPz1cMsPfInK6DywvItTrgRtt0reZ+mKOG8ht9yuVdGPTVT6VPifIxaJOgSEd/Xge
	 ENIPRviUAl0xO77eraeKvK+xm/2YupJQxLO3psFB6CdmczEBJE3ogs2IS67UjBtLqKCN6
	 F3VN8cWSp25Ur3VLYllFsD3cuPw46BcubwBec62cv/4wK8pXfiMe7VIEBj7MWwA/1puGu
	 f2CfZUZ/Y3S9F1gDfbZKiFDNT1hZWth7BalGRADVpKexr1dTfa5EasFl2MvsNg6ZuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LC/G0P/Oap/RXDJMPPTnNbnj7/h5aea03eBgEHGyX20=;
	b=TL7UEdxXWKPkciSREi8JZqyJEexQffc1ijeNbb3S0yFjlcpBy2kJStgXNd1jSgBtrtk5
	 4sylH9ET7ItBFlI4Sjec1MBYjnZDCTsp0Phd0M2rx1NXzngrO3UVYTJMNY8LUN5OSUz0H
	 Wigk7w4hTbkpdv/WdQKxVJYYnWM/yutt8qyVRYgVtsJmOY1NxP/GV8lGQnriPMlSggcf5
	 rpHnyvFaOfC8czo4S5LzorHrBpTT/hXZeOp2Bv0eAelBAK9P3cYfT6n56Suqn7ZyhIcLx
	 rG7qh5yUpCFKrCC7wgI/gWyvWeJ29iczdMZST6h3Qau5Hnkvd8m5QnjxHpAeoExrc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETNPhT47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0B2606A336;
	Sun, 13 Dec 2026 16:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETNPhT47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9984C1F01567;
	Sun, 13 Dec 2026 16:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178499;
	bh=LC/G0P/Oap/RXDJMPPTnNbnj7/h5aea03eBgEHGyX20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ETNPhT47fdqx++37/ujyTvF0X+rDliPBVmOfRJnezEPXrEDPyRlSMuZ1nIZP+ymLq
	 /SqdXMAKM44CaORer1QAHhmkrMmqO4dCDw7TCgqnoUQ35FdesR5/frv+/Yg5FVjdBr
	 K3l5UlWeqIFjWkMbJsyJwdF5FYkFgbpGM6fy3f+0G46resv1cy/ixP1grY2ctA72dq
	 yxk5ueT1C/9xr/oZ4XnCgdAhiMxtQly3frQiTcwIqTnnOACz/Sz6oXHMEe4GPDRHzz
	 ppJSBnv2Yu7F3lQb5Ui73Ba4s58MU+OvUT2lw9QO1weDa5J4FROv518+QWvJrvmC69
	 KBX0IvZMxmrTQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/BT M.2 connector
Date: Sun, 13 Dec 2026 10:14:33 -0600
Message-ID: <179717849303.1234987.18230427487391233864.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
References: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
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


On Fri, 11 Dec 2026 16:02:52 +0200, Abel Vesa wrote:
> Like its X1E predecessor, the Lenovo ThinkPad T14s Gen 7 attaches its
> WiFi/BT through a soldered-down M.2 1620 LGA module, wired to PCIe4 and
> UART14. There is no M.2 Key E socket on the board: the module is a
> shielded ~16x20 mm can soldered directly to the mainboard.
> 
> Describe it the same way as on the X1E T14s, with a
> "qcom,pcie-m2-1620-lga-connector" node falling back to
> "pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
> LDOs as board regulators through the "qcom,wcn7850-pmu" power
> sequencer. The pcie-m2 power sequencing driver now drives the
> W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
> device based on the PCI ID of the WiFi function.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/BT M.2 connector
      commit: 48e524c4ed6236617a2cba2c5fabfeaee1aac834

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
