Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685552;
	b=4A1LPDONhTd/3yJ3k8yE0SVtb+aklfVp7RYmrap4ETYez+zhIulYe1eaMoiZUdKdiXfd
	 0BXK8PeeKT+zZgtKqc1NRLa105AZFQXauVo0Bt/tw60WYCyVDoZxmGjXMT1mvHqevjlCt
	 DcwiDQjNkMvxjBilos1XdG9r+s4ZoRWd8RvkRW/xl2syCvOoeK4AOAZJvNqhJOD8X7ZeS
	 QVv2UFf1KSgK8Wov5AGYFgJt5LRgvuBs4ZzT6Rv0g7sORc2AlZ0r8v3ShPQO54NldBPZF
	 j7VOjR5zmog6+exEDWmVjnRnflYeaqElNMvIh7fF2liK/IYTIFBmovA+CqnKO4x6QnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bE+fVP9flBgRf/EnqtJ5+QD1753qeOC+3FyZwlzNtVc=;
	b=kksuNsPJ3twHralOMJBL2UIXFKaWP5U2CmN1Hl37WCHtl/wrkfm1cEYhnm8oBNdMfeAd
	 5k+3/4O+ci0GHX1gjXPz0PA0nglV+jFSedBTzIi5HVWS/Lay8DRUDjMHQDX64WIY9KpDC
	 xy0kPzApSZ/aXXLTp8F97U0IVyneD2qSSYo/RKUhWk062PCaygRIPxllT84eNUOddwG68
	 zhBfpEghu0AKlMTdr87C0BaQDHF4ri9nzA9PZW44GHjyJDDZr4eJhp/YdXma3EPPQ9jff
	 7qSWtZ15m76RXqR9y/eG7pR9jvTuBdoCFF4ohJBYPHaXqt2vt3XKnI8Nf/NijteTOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlW8R+n4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B84606A6B9;
	Mon,  7 Dec 2026 23:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlW8R+n4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79CC1F00A04;
	Mon,  7 Dec 2026 23:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685552;
	bh=bE+fVP9flBgRf/EnqtJ5+QD1753qeOC+3FyZwlzNtVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XlW8R+n4gkLUA9U9uOWBDHh6tX6mNG8TogC3elxIWoI1wIGR6loceWZgOAzVxcGs1
	 jOLSllxBtpF0eAnzeVA7WfJyMKBc2NPpTNH6blOkL/LNn541JIq2PRUex9V33fR31u
	 Pp2YZFa6uck9dro2aOF34G52jWMxVJ1T53zbNqC97HKauQp5Fkqb5V0jMlnFRuqCB8
	 8xVrYV/Ub8RC4podFCTlZ8ZQY6TPDJ51qLox3kqiEaSMw9gSZHw7eIeNbdwq/j6c2N
	 qsm7Bi2n3dzT2Z23YaamV5IuHGQkmDnXQu+4ezpLoR+Iv+R+5CWIlwny4Lc/FBlhsi
	 EWEw/wJYrNWSQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jason Pettit <jason.pettit@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use glymur-cob.dtsi
Date: Mon,  7 Dec 2026 17:18:46 -0600
Message-ID: <179668553329.339392.18354571619326486177.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
References: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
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


On Sat, 05 Dec 2026 10:59:47 -0800, Jason Pettit wrote:
> The OmniBook Ultra 14-kg0xxx uses the compute-on-board PMIC and
> regulator layout described by glymur-cob.dtsi. Include it instead of
> glymur.dtsi and the individual PMIC dtsi files, and drop the board's
> own copies of the regulators and of the PHY, eUSB2 repeater and TCSR
> supplies it provides. This also replaces the board-local
> vreg_<ldo>_eN_<voltage> labels with the vreg_<ldo><pmic><bus> names
> used by glymur-cob.dtsi and the other Glymur boards.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use glymur-cob.dtsi
      commit: 7a473a023bcbc2e581d266d4a9ab93c9f0e24383

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
