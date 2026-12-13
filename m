Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183605;
	b=154XRVoxU9N+o9tb2ep9ws2WzWCkiu6X1VIU0IoRdnQ9I13TS05UpKcx0QZqc/qnM+nr
	 dsF57lQZQDz9o3s3ku30lnt8wrs4CYLuYfbLoLnIhCp6YAWiRVh9VmIqQYIO6X6d+6Ay+
	 ysR5PfBXBGVf4tFHVe/Bos4SaPG6iRyI5KMWoShMIaPh2WVn4TWtvhapMShehbT938UOP
	 t3UvmWz0gxc7NvOP4zFbaf/l1LzuyE1O2q+o93eRoUlkjWBy7+b8os71xHcXby8x0RiUZ
	 17pxVlYnE555x6I2p4fysK4AAR1B48VMCoH6SrVAm6CfGkYvN6rwSWxgoUxvnTmsjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LC/G0P/Oap/RXDJMPPTnNbnj7/h5aea03eBgEHGyX20=;
	b=o41XHogrkfu/ZlwEOPJ59CfSFcMvdEKu9m2L75G+6Ld+4U5hmjr/jnjN9718Su6UniAy
	 t35WZDEAd51rZv0s82s++92rJ+hm2BkMCbeOs345yeGrRMp86QkU57+YhiDxcz8fJbJ82
	 QPGxZcSknC92gT6EvB4h3LW8mDTurYay7lYjpGY/6w7yTVn2I/4KSHUjU1RYqPw+za/+X
	 FFbrduEFW6ueGLtvTTN3Pp7W1QwZqWzVaul/11DXfmyZ7Z566ZbYbsUQITPPON+G8Y3Lb
	 eI8JqlIeICaWNr7p4BXVvjCPc2Nz20xCA9caXFOxkcJ7ikfx3xcx1arUvI/ROVOU3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMjWYRyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9275606A31D;
	Sun, 13 Dec 2026 17:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMjWYRyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1938F1F00936;
	Sun, 13 Dec 2026 17:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183605;
	bh=LC/G0P/Oap/RXDJMPPTnNbnj7/h5aea03eBgEHGyX20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMjWYRyP4nMgtUxdEanVzLIHQNuK9PhEwkO13kWFZxQfzRwE9TiPBZQn8XsYHYRZ8
	 TQRCQmYgugmdtUim0gGASkgzHsQOsWSauyIZbUZW1PFvm5Jdo7VWorib9AeS1MHo/j
	 U2aweAHYTMBL696RAbjsIMTiLKDXxOxzwjH8DKav4UPhnP2ExhjExW+i78wyRcSTfM
	 O7c2PPKjxjDJxeIge9VuwRXTTnlHnTJZ7uu+5+cJ89vrtZHMqOKizA5VfEXXm5U8Zz
	 CjNnpPV4OL3sKI8NgRXEhwnzgy+5CfJOHgPzFT3AgVXFZ9oRsCw/j2cM6NEvWowyaK
	 FdSbG1lqWAPAw==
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
Date: Sun, 13 Dec 2026 11:39:58 -0600
Message-ID: <179718359418.1284245.5580166958070244004.b4-ty@b4>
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
