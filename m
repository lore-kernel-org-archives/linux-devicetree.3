Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125765;
	b=xPoMZVIyK+HvrOOv2UbhWme7rD+jhEAyHtokI49QgZe8GvJGFDsERpWzRlvbfUnlFoa3
	 xU1UDmlXsFQQo/ItyFTbYgNhrlHbFDKdIoUjp/0stiVXyjCK9xoHTQeYaPrO0ddcUQuOp
	 1n22GtLmf/PtqjfaWG8MoyKj6bbimPhlVkLsyLg2Fhe3hbwrg2D/lQl1nFfjx2+TG20Ku
	 DlnoIwOFJ5dYVKZ8Vae0zBBD9uyZGSYerJabo86KjGBLj6CSLzvZZcfNJ1dDl8hFBfBPS
	 Y1dkGbE7o1Cudc2WStqd9xvNX69MVxFdwciQRdQhsolZU9s5Bthu/ZkRzQfViVhxahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1sDXsn0DRIw9s+WBLlO70c0OEh2yFR+eFzti54aSJnk=;
	b=NayzZBLGdVfSdgt/NdueW1CEPxBR+gnEEqot6yRAjuCkhNxkrpvUdqEXhRm32aj/p1g6
	 pn8lykWWN4HeZUoYuO2wlu9ZbgGfqn9wSARYA085m70L6TpHftYMo03Sm6TpRXxsstvil
	 dDT6l+D/kresshVVKtJC8hadNcmpmxSqO/y8UVhGNNOKDSTD3Xr/+xNvThrQ7sug+nP+/
	 nOrCtpnBpmGJ3jb0Esd6IgAhhHl4yv49k4vJgq/C/hqGnxb1Br/1TSB25vvOPKycnbWDJ
	 dJtLuwm916WRo1x992SiXG+DFfixInN0g9PodzuMJnzLZ4A4ecLvW8zUk3C+V2bqNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB6M6Wpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B9E606A31A;
	Thu, 24 Dec 2026 15:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB6M6Wpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9E11F000D9;
	Thu, 24 Dec 2026 15:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125765;
	bh=1sDXsn0DRIw9s+WBLlO70c0OEh2yFR+eFzti54aSJnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NB6M6Wpygmd1JRY32U5MKLxe05R0l3wK9Rm10efIZc1NasV8K7kPAYRJT9suYMlr2
	 Ssq5NWfdNh4YqsGZD0pwIpSitYtLjlD+8zwIuZLCSthek2txf7TQG9hktkCDtetDfp
	 JnOfgnlhMQjv5dRrlRkzIRIxQ3DCHTBdYIrEY/U5/aZRBzppD5NZvfsQQxpf8Uqp4x
	 8lcnOziFO7uaV78+M+K8a8yAdp6quOOIkUp8pyNhhVjHy3z58liLuxjZCosTGvVOJB
	 hGl6beDuSLui37ziHXeUQKH+BKKBo9/9hPFsQDa7WnBL5V77XWlMULn/AQJQSvlTrt
	 HlV9NkDrDBXsQ==
Message-ID: <sashiko-outbox-287464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm630: Drop the bandwidth from
 the MDP OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-2-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
 <20261224-sdm630-mdp-opp-bandwidth-v1-2-1784b7bd0b46@gmail.com>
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
Date: Thu, 24 Dec 2026 15:22:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sdm630: missing Fixes trailer for commit
  b52555d590d1
--

commit fc9732ea0fbf2aa3f5db7bfcd2d1aa8b655be3ac
Author: Fabricio Akio <fabricioakio@gmail.com>

> arm64: dts: qcom: sdm630: Drop the bandwidth from the MDP OPP table
>
> mdp_opp_table ties a bandwidth on the MDP's three paths to each core
> clock rate, which no other Qualcomm MDP or DPU OPP table does. The DPU
> driver votes on the two memory paths itself, and the MDSS node now has
> the third, to the registers, as cpu-cfg.
>
> Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
> dev_pm_opp_set_rate(0)") the table's votes are not dropped when the
> display is off. A Motorola Moto X4 with the display off still requests
> 6400000 kBps on each memory path and 160000 kBps on the register path.
>
> Drop opp-peak-kBps from the table.
>
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

[Severity: Low]
This looks like a bug fix for the bandwidth votes in mdp_opp_table.  Should
this include:

  Fixes: b52555d590d1 ("arm64: dts: qcom: sdm630: Add MDSS nodes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-sdm630-mdp=
-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com?part=3D2
