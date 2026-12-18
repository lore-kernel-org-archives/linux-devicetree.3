Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598170;
	b=K5AczyrqYLA3JaBKJuhyuY5kz9SFWQ9X0X1tYNYmIcOnyE8kwrIhR8eGsN/2wu0V/Osk
	 0QVjGFJ3dhnh3ZsIbxPG7aXlQhJYhyDRo6UX8U47HoVZZdOP3z+GsNQ5QGTdnZeJI3FM6
	 mibZvUlHZSz2xMff+AB3DsJUwHJASceRPxL8C9JJWQ4fIIMaJ9ehFfmLyvDVqIaoSKNVC
	 cVH4Vi/4SR4TfsHNCyrTDETTBKQS2xwguZhYdSkIVRrPgGRTt51gLns5/+7/qxmPRremw
	 w89IsA7ZQK9MmH+1qlBUWyYkO9ld5Yjf2KmTwpd3OGo7pNW3WI7hmP01Ig3WvmbeqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YL76mkGWThdEeJyaAf3kz0zRpaqOJau/W6q4tC9MnGY=;
	b=pXW4gZkdqIPJbX0a7UqgM2wpmCvNzU2xmSRqBIFRSvkQ7guIPOUAxDdwwmYfG/BK+SHI
	 s2wuIlvZT6539DcMfx4aOQAxyKh36rcb5WVY23Ww+eKiMh0Y+kYVScjU6xi/CA3B0EoOe
	 8/xSd7etM5pp4R+cvMO4Jh+ilQ7eP4SGeSkzwm4WoPEHhxsRHHBnuM8QX70p5oy03aiJQ
	 NxDZvID0Egv4KmbxLczXmjmj4Oyyj+U9RZ8QqgP1R7ZcPRskj+awZA0mLt7WIFfc/KNiq
	 lCqEWcPW8VVYhZGKZL1xo+2WV+dcdDRAX3n/ZeaqO0QFa56npI4j2+5Qug2rwyl/fLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDlomSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C476606A6AA
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDlomSQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076471F000D9;
	Fri, 18 Dec 2026 12:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598170;
	bh=YL76mkGWThdEeJyaAf3kz0zRpaqOJau/W6q4tC9MnGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMDlomSQLnpf0Tm3SnUA4mYZaZ/TcWVrXz5BTH6alaAW46ylW2qNfqhWMF9E3BPLG
	 8mj6mti/euMEsvrA2vvzqJZlFC/ExvX8l07TmOIWbJzF3ciY80dLt1iwe5kXzN2T1Y
	 Q5KalxFtHZBwvyf21VrTtqCJ3f/eOvs6YZvO6/4fxjJ80V721tUCWZGpm8dY6lIz42
	 3YhIgfhZnKthlhopcZrTu0oStjWA7+WlTGMTscJafrBHHRFNckCs+r/qjYwrv+amUh
	 OCgxEUScm4uUB5TECBLA2guRuaQ+9gbPEzR/SD1tSXVhp/5pUETouj1LcviZeO+6ra
	 1vSqBZZTT5bTA==
Message-ID: <sashiko-outbox-277668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 12:49:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
  instead of INTR
--

commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: Add support for DPU 12.1 on Nord

This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
SoC and registers the qcom,nord-dpu compatible string in dpu_kms.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/driv=
ers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> new file mode 100644
> index 0000000000000..17dc873e959d9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h

[ ... ]

> +	}, {
> +		.name =3D "intf_9", .id =3D INTF_9,
> +		.base =3D 0x3d000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
> +	}, {
> +		.name =3D "intf_10", .id =3D INTF_10,
> +		.base =3D 0x3e000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
> +	},
> +};

[Severity: Medium]
As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?

All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
underruns and risking spurious underrun callbacks.

[1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v6-0-ee40272a9c80@oss.qualcomm.com?part=3D6
