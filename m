Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566842;
	b=2RNKX1VfjX3Q32ArzVOMZkPxRYZvFiRNm/TSCmxn9TG/Gsqpg0d1LvuqewNJTbjXbfsw
	 HllQu/xGFnTCeowS9yVuWSfbxtQjX7ZhKU+gdGYjtJZaoQTAWYPixz891ddsoRRGCGYH2
	 Hicx32MSVIiDXmEFUDfCn2InSMiwjKu+MkFKNUvnKHZSi8wJgSv0JetaQ/MVOBhy8sPwh
	 iG/M32j9DJBFeij20CHUXi5vWsOQP1thtJ8ZGvOVtJed3a/NauU3kb8IGXfTdZ2zwHHUt
	 t8yYAITNA7fssnVUDFLQVhDu5ZlO3KUGjjCyBTZAzMOr3xLNPyruMR8XS0apyqGe5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mxa/PWKWmbFdSnD3lxiZk8iIM96rwnhX/ix6RfADWyo=;
	b=OZn0c9LdSHv//fk1xvJ/PECSn06X3WGr/7SWpxRHaCuGRbLev5qoQVtT8ZvN+rfdmwks
	 BoOh9nvtxr+qKsSmqQ8bKXw1gKY5u7vTFWX2FRitteyK9Mce5V+JaCsEgXybS38XwQUsB
	 sbir5G01cpiJX3XKUiNn0x8UIY8mA9ni/3JVBTGYPf9cSMMCoe7NhMYDn01uW/pEXtum9
	 9Dvlw0RDCOqjqpRNPCRVPwRuetfDTvyClhwoeqtvYPHqXGTyaV4uuES6a+DQ6ooHkSKAu
	 c8TEBCw32z310sngUnoNhn7c6Hkby+0F0NAltsh9y25PI2cJGsMUxN40jc4wYkHc4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nH7U7kjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5338606A683;
	Tue, 29 Dec 2026 17:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nH7U7kjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284491F000D9;
	Tue, 29 Dec 2026 17:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566842;
	bh=Mxa/PWKWmbFdSnD3lxiZk8iIM96rwnhX/ix6RfADWyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nH7U7kjbigSrLIxhSgtk4/WO5eyZg7YEOX70pvGF5i+hwIzLRe7r8N91MSt+JGSyU
	 5ybq8wlDES/rdfCkVpfv1dD8eklB14KdbahvPBOmylFt3hRGFRXwrKuHoWiI4jsytv
	 2V+SLCPUjRqAMiEl/yKQctnZ+UHUI7Gdp+7WgAjivhlw2oNgRAOLjXwaSmvy7r5XIa
	 YnvHd/5peSw3OHPB03GK2l0ws9CF8B1GnA4KK0y03hFF5ks195THqDHUKw7BOIqFot
	 knVY2Nf5Rd+JlZykcDhVmJyBc9cL2PctLWowBZDbNfBO0Lc0F5cegu6lV9MZFS0BSP
	 164Sqjbzxf91A==
Message-ID: <sashiko-outbox-291927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-msm8998-icc-v3-4-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
 <20261229-msm8998-icc-v3-4-2a9e88f2cf4c@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 17:54:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] interconnect: qcom: msm8998: missing link from slv_snoc_cfg
  to mas_snoc_cfg
--

commit c23f800b13be1b4ef4c0acfc93e746fecbd316e5
Author: Konrad Dybcio <konradybcio@kernel.org>

interconnect: qcom: add MSM8998 interconnect provider

This commit adds the Qualcomm MSM8998 SMD RPM interconnect provider driver,
defining its NoC nodes, links, QoS settings, and RPM clock resources.

> diff --git a/drivers/interconnect/qcom/msm8998.c b/drivers/interconnect/q=
com/msm8998.c
> new file mode 100644
> index 0000000000000..2b5e716b70f81
> --- /dev/null
> +++ b/drivers/interconnect/qcom/msm8998.c

[ ... ]

> +static struct qcom_icc_node slv_snoc_cfg =3D {
> +	.name =3D "slave_snoc_cfg",
> +	.id =3D MSM8998_SLAVE_SNOC_CFG,
> +	.buswidth =3D 4,
> +	.mas_rpm_id =3D -1,
> +	.slv_rpm_id =3D 70,
> +	.qos.ap_owned =3D true,
> +	.qos.qos_mode =3D NOC_QOS_MODE_INVALID,
> +};

[Severity: Medium]
Should slv_snoc_cfg link to MSM8998_MASTER_SNOC_CFG?

No node in msm8998.c links to MSM8998_MASTER_SNOC_CFG, leaving mas_snoc_cfg
and its sole target slv_srvc_snoc unreachable from the rest of the graph.
Any path lookup to SLAVE_SRVC_SNOC from outside SNOC (for example from
MASTER_APSS_PROC) will then fail in path_find() with -EPROBE_DEFER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-msm8998-ic=
c-v3-0-2a9e88f2cf4c@oss.qualcomm.com?part=3D4
