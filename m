Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295226;
	b=a5cU/mnRwjlJZGPy4WSoIH/o2vTD72RgsUhlos/A+h4k4V8EZphqNdivh5sgA2hpfw3j
	 v9jPD44DhwFFNQU98e4WFSSc3+nJRkd3P+zsR2jADKTLPlUj2W9UUh9ifBemhuM0aKikq
	 KwTAIQqnetMtHfqjTImM99WDXhuFsyNB5U3rmBQh9QRWMOKioqUY/Fl1XIG3OHd0FfBtB
	 CG0Ipyolcmxod6TtNvSjLxVUJXZoDtNAh8Mu+josEewDgqiXxx/8cDV0waa07lmwwYoME
	 U3470AxZsw9Y8XIdEUXeGOYSQmny3JY121pYhXeMLGhv9H7+sA4LbkCLZ3+HKvd1VmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QKQQ1yENIj5mTzN+2ZffqpDNZFh2KNBG9L2ak02cbBg=;
	b=uOty2pT4SeYmzmVqYjCAkDsW/lDKEdjmScDGF16pjn+l8q5yrMplmJ49l1Ln4Eq4VcRB
	 Om0W1LEhlpDKxfQGqJyd02Xjo8/qIma/l9JC+GQlOj1kOlbBipIoMeVSeACjvA+K5UquJ
	 sLcECPqKtCvMyaN+PN0wsviOuvYJI9P6KzWUxOqKjSFvZ0bIoEa1QPkFSIhF2rvWiEjrL
	 fH0bvA8ggVZYbdih8c6c2p2ZFrqNnPAYxVjCcQ3h7UOk50PacjL2ddHpWhiOzMNY9qHkT
	 EnUp7r5DdbcKqcBzpbnX9F+cQkpf0AnxSPXWLVzIren4ah5NmWWKd3dNaOxBsvxM3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2I84BWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A578606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2I84BWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F061F00893;
	Thu,  3 Dec 2026 10:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295226;
	bh=QKQQ1yENIj5mTzN+2ZffqpDNZFh2KNBG9L2ak02cbBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2I84BWb90LZMwOMqAKoogRdNSvOM3IhkPrN997h/HusaQRHxFWjg4/s85RNcO6Em
	 Th2zQg4fQ55SQ9Gv1kCa6f9xHmpF7c7w2d7wNWWugD8qSIFjVqYxBjYuDF54qKFXUY
	 r4XgCGsjwZRtvZ4bIaVvDAfACb3StVP0NKst4IFowBsD8p72+6yLsZpel6z179zFJe
	 bGfE67B3BLRb1akRaX/tqO/AB3eyqL+ZIHYND96u9NRH3+6WwuTXMr9NnSagidS4v2
	 WmzeWuqNbRJTNXgISh6qQEHEX4AjVbjj9vqF5JBtqCGtlhzbunDalQNQedbCENc4e4
	 Nb1P4OfLBio8g==
Message-ID: <sashiko-outbox-247620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:53:45 +0000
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
- [Medium] drm/msm: unverified data_57k reg_bus_bw for Nord after v1
  review question
--

commit 4901eec0b9bf8f48fb8779e77da921fc26e6e867
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm: mdss: Add support for MDSS on Nord

This commit adds the qcom,nord-mdss compatible string to mdss_dt_match,
mapping it to data_57k.

> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index 259d362475c81..4ab77da69250a 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] =3D {
>  	{ .compatible =3D "qcom,kaanapali-mdss", .data =3D &data_57k },
>  	{ .compatible =3D "qcom,milos-mdss", .data =3D &data_14k },
>  	{ .compatible =3D "qcom,msm8998-mdss", .data =3D &data_76k8 },
> +	{ .compatible =3D "qcom,nord-mdss", .data =3D &data_57k },

[Severity: Medium]
Is data_57k (57000 kBps) the actual reg_bus_bw requirement for Nord?

msm_mdss_enable() votes reg_bus_bw as the peak bandwidth on the cpu-cfg
interconnect path.  If 57000 kBps under-votes Nord, MDSS register accesses
can stall or time out; if it over-votes, CNOC draws extra power while
display is active.

drivers/interconnect/qcom/nord.c has no BCM bandwidth table, and other
platforms vary (milos uses data_14k, while dual-MDSS siblings sa8775p and
qcs8300 use data_74k).  Confirming reg_bus_bw against Nord's vendor DT and
documenting why it applies would settle this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D7
