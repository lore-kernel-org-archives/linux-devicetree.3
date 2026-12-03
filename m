Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295054;
	b=NS0/gSeREciKSN0SfJu9TJP6WR/iuV2bZx9+ona8BN1Uel5Qg1pY/6v70QEc4LdD4rGL
	 JQHwsdjXoEDXtMmtYAt4ycEfvnOKYNxy2px1zozzf5DH0sJQTk4d/WdVDrI0MHXfwXWa6
	 KfEitg//mpVwR0vpQ3ipdobEUzAFkjCHc4zKkrM2r8TcZCYUp8LAyQ/htcIRFFT+Q2WjF
	 YgDkE7/2OGv3jXrs2lugV30sk1F8i9jXh1aL4T5orRQJbHXhngN2bZzcxA5hlHYK8FjdT
	 DLcct4WgT7vQJqJ1vFLnlKdVw+kLEPb0hStNv60Rge2sXS9VA0IXrZLgWZdtyKxO9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZREXwA2ZU8S3IjP0eHT+FjWePf13obdhWyJFInwQubw=;
	b=TD58ZQWjWh8zyHFTSnAD53fXXVp/tE14iVPTmC9Gpd8u7trmAX+wsf9i7C8irCdgvQ0f
	 FLNIKWzYuapmBDts3VYctBClkaNHZppeIbSZRrqv6cCpjJARJt4nbRzZNLcGBC5H1mtK0
	 S6DkyS5r5GYEdCdJh2qQx+cgqCtbvX3cHcPVEFRpochKH0wBHr4rS+/cU60baYLvGOXLI
	 cYZ3pfV4dAvSoqUdkobEU8LJigZr3tl2bWhes8wHCDN2bi/VxyvYK7UxoDGbkSmKpZFKD
	 0DIaS95l2OH6k28Ri7V5ES//btBh9WjSWovjhCjk7jpMAspywIKuby1xmyOFRfUxKGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abDsMABU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEE9606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abDsMABU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FA71F00893;
	Thu,  3 Dec 2026 10:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295054;
	bh=ZREXwA2ZU8S3IjP0eHT+FjWePf13obdhWyJFInwQubw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=abDsMABUr3DtQgX9qVGwjtO9CUaXkdOL2TGIIBRoqBMTzGKiXBvnfz6xGxOjlcUcN
	 oTneuZn2SH91ukMN5RcxzadYLttcZA/i4gF6frx63VU3BRtMiqI5mpxJzhibNl6aGy
	 7eOKjmJzTrZOhCkmE2GWtKa69Web5AF0hBhUXSoV/uelOh1auVXaQkw434pMetxqmK
	 wHLS7z9O7TdkrzP8GPPyUCTYHhj2M72dkci1NPV3sGAkvtdHj1h54y55WQCGS92OXH
	 6+Lptmxy5WtLuCmJ0vy2tmbf2BD/A0IQ+X2eL0JxgR96v9RzaIuUvin0KGYluYc8Mv
	 IGdZi7ZMnqirw==
Message-ID: <sashiko-outbox-247613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:50:53 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dpu: inaccurate commit message failure mode and omitted
  enum update
--

commit 1cedbacc5a183cbc7a4819efa25680c948c5ad8b
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

> drm/msm/dpu: Add missing INTF_9/INTF_10 interrupts
>
> Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
> on all MDP_INTFn_INTR entries being sequential =E2=80=94 MDP_INTFn_INTR()=
 macro
> computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
> Appending INTF_9 and INTF_10 after the tear entries would break this
> assumption, causing DSI tear interrupts on existing platforms to map to
> wrong interrupt registers.
>
> Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before
> MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
> block intact. Add the corresponding register entries to
> dpu_intr_set_7xxx and dpu_intr_set_13xx.
>
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

[Severity: Low]
Is the commit message accurate about what breaks if MDP_INTF9_INTR and
MDP_INTF10_INTR are placed after the tear entries?

Existing platforms do not declare INTF_9 or INTF_10, and the interrupt
tables use designated initializers keyed by enum dpu_hw_intr_reg values,
so existing DSI tear interrupts would still map to the same registers.

Instead, platforms using INTF_9 or INTF_10 would break, because
MDP_INTFn_INTR() would resolve those interfaces to MDP_INTF1_TEAR_INTR
and MDP_INTF2_TEAR_INTR in dpu_hw_intr_init().

Framing this as "Fix this" for existing platforms also reads like a
regression fix rather than new-hardware enablement, and the changelog
omits the addition of INTF_9 and INTF_10 to enum dpu_intf in
drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D5
