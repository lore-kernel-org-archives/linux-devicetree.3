Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178505;
	b=23KA6jY9Mxa3ddHKXJcxSdSl0x8dvOkmO6MXAu7tG0aHyY1oSJs0BtHaibbUmXqcKmK5
	 h88fDerS32pEKzQmBQqrpPERzZEbBQ26VIumlu8UvAuOvXr9EUnbm2EDGD/zLlNg4iPMV
	 yOYcUMOX7LEoRnHP1mSiH0WWYgWG2PyHu4TkTQcvAGYEhBMcB1pWvuGEpk68JAZF1+Olc
	 SHIUKHnAwnF2nLmct17Avh3Dv2kp006U7Fnt1n1EHlNgs4ho4grF39lsku0eCO94y+lUG
	 CKS35SVSNjGcrFXabyN2G6Fn3X2+2zgy7/jzD36NqaZ/+M+1FPNBWqslMyfR2PCOOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mQOGIb4CVIGAQvet2PwQieIs4O894V9bz75D4A2qaBA=;
	b=ePIEodDxFOu3ithTkt6Q9X9FVSo+eZ/PEzkWFsjZiDagxzaPfl6X9+BKcWSM2QBVQn+m
	 cG2UySXQAqdD56X9EQSKFx0Kq2SFRYOCTuI4HxJWygAt8/sza8FXSHP9MC2dzn4HQYX5J
	 MvJE1ly4MBrbZvHIpipLbTLrnBayUiNcc5mF48AUwMGZw+O5d+l7ht74LFZ4k1GfPmSxL
	 S6CKyniykuYVoYCdUX7ShL0XQcZQR7zgGIBOgcJWtgERq25XpF9c9RXGFOU1FhqPirC53
	 c9FeQGsCQKMY3kuSBfiLL4CwE2UPTTTLluWRpUZD2kzkNEEFU2F1mletMJfzMIFoHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYTFcTwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42DA606A6A9;
	Sun, 13 Dec 2026 16:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYTFcTwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C992D1F0156C;
	Sun, 13 Dec 2026 16:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178504;
	bh=mQOGIb4CVIGAQvet2PwQieIs4O894V9bz75D4A2qaBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYTFcTwU9QiZmFBcCie8HpCN8Ha5gsQSQDbTO2qttEyukSyWwyXyoQJZDi9w6WQfb
	 CwVXzpIZ4UYYHIvY8B+UGGhs9kfya8k+bd2PDbwYzlsKPNx426RSBeiBoBgfPBOpSW
	 WTJOLxn5e7h0TGQ5FdVpPP4etIY8NuwD86yLdd95AnCx37qxrofburkHRrbMhCJlah
	 EH9R5B7N47XurSo71XwcdPe5tN2QPDAfzBG5onGE7I749+RqS27V55sAluIK2SAytD
	 C49OSf2aU+80CgPsHS4qTltZHMzU8z/VodSg8r08MhjtBOqql3pRGVZJVX6t9wbxPD
	 VgcSTVNn0x95g==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marko Zidaric <darkobas@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-lenovo-yoga-slim7x: Enable SMB2370_2
Date: Sun, 13 Dec 2026 10:14:38 -0600
Message-ID: <179717849267.1234987.13732260301441940827.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-yoga-slim7x-smb2370-v1-1-2656ec0226e7@gmail.com>
References: <20261124-yoga-slim7x-smb2370-v1-1-2656ec0226e7@gmail.com>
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


On Tue, 24 Nov 2026 22:51:11 +0100, Marko Zidaric wrote:
> The eUSB2 repeater of the third Type-C port sits on SMB2370_2, which is
> disabled by default. The board file only set status on the repeater
> child node, so usb_2 never probes.
> 
> Enable the PMIC node instead.
> 
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: glymur-lenovo-yoga-slim7x: Enable SMB2370_2
      commit: 6b47d66669c8214998bcfa0638963c43489abad0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
