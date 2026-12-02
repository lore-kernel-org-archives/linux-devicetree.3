Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251665;
	b=26U792kXZ1590r/cHSfaEGeopMYi5u7RiLE4CGQMR/fIDxkEmXVIsx47uxTtS8Mz67MR
	 PW0j/pG2p2DU5USxf94EI+gjo/Bltvwfv9chnMC1DG/D0qCOfwGmKbrQLjTxgsoCntOrq
	 kDIte1Blqku7ZnqzklrDQO8DezJQoIsxdcdwbZNufQewfh8Mm8W6lxMEvoTGPlLs2Dq0Z
	 KVK0Ea4Yv9/ghiWcKbfZSNDYoSYOmTouArXWQmxsdmvKudFNdrY761HFSFH3ENWb5AyZf
	 SJp/ygYpeOUyt/Pcs+wzvWFekwwEiMRFvioOklGnS02KRtsnFUNzE/w/ZQ6FbB0KqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dUWS1g1WSEEL8pqDPPyOVTdSRg7t2stPFnHdPt69kgk=;
	b=FZl2q3VtKec9z9LVE+L+xzKyvQT/rm2Um1nDsQhwSKm76IB7ew6x2XRXPWj07YAiIHya
	 HE5jkOoCMVolM2p3YIsn5kGX0TjQqsALGihkbvxJcGfCPcCaZk1kOZEBS01TG19SJ3bWf
	 sanW6R88K4ZiJsBFniBhkheLYTQOJ/fdqiCSxZl2kmnVf7lUqrPM/uRwiPV+i5RbaD3yF
	 sUR5B4gyk/STzTvKxIAqEsw+uKsN689CwaP5HXjMV2uAs1L3y8Itf3re6au0Xcul+904y
	 g8VRZxlu8nA4NMp0sW45ylCwaB9nBs9fkf/3MXxSnabtQvsRi47omMvgs3WUszDg30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFMcxK2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6F460A2609;
	Wed,  2 Dec 2026 22:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFMcxK2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E641F1F00923;
	Wed,  2 Dec 2026 22:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251664;
	bh=dUWS1g1WSEEL8pqDPPyOVTdSRg7t2stPFnHdPt69kgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dFMcxK2X1Gv9IdMEgDl/Vy2BKfs8kul0Woe/BYmTAz4J9Ybo7deN3vbSbKzWiWDWU
	 YnuKJjTt5AnCxcnFMnaJm2/MAL0edDcIByH/wcJPs/j8mpknE6m4NQXfmYUH9V1S5o
	 2cXZWDKl82ki4e0nL8O+YdBeN0XdSqcMZqYm/pvXnDaFWvIOJTAG6Gfr21DeP1qIuz
	 67QHI1GS5X+OFzVg/i5cLwkq/aOkIOhdfreQQ8PQ03DM2ZeUGfyIq2JQ/+mGo316xN
	 zgxgxZ9zqnkaPGtco0FaBwkRQAp9K6isO6yxwDKPIies/L4d3RyTUJDsxxG11sm58g
	 BpF7Q0xckrQwQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?J=C3=A9r=C3=B4me=20de=20Bretagne?= <jerome.debretagne@gmail.com>,
	Dale Whinham <daleyo@gmail.com>,
	Tobias Heider <tobias.heider@canonical.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1-denali: Rename firmware to adsp/cdsp_dtbs.elf
Date: Wed,  2 Dec 2026 16:47:21 -0600
Message-ID: <179625164010.296460.4423803438476316973.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
References: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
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


On Sun, 29 Nov 2026 19:02:02 +0100, Tobias Heider wrote:
> Microsoft Denali currently uses a different remoteproc firmware name than
> all the other Snapdragon X based WoA laptops. Change it to match the
> Windows firmware name as we do for other devices in the tree, see commit
> 983833061d95 ("arm64: dts: qcom: x1e80100-romulus: Update firmware nodes")

Applied, thanks!

[1/1] arm64: dts: qcom: x1-denali: Rename firmware to adsp/cdsp_dtbs.elf
      commit: e977b26fde3f5fcdf617a32ec294697facce272e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
